#!/bin/bash
# pull the latest @resources and replace local files
# with the same names.  Leave alone any existing files
# that do not have a counterpart in in the upstream

# written by CDC with help of Claude

# Function to print usage information
usage() {
    echo "Usage: $0 [destination_path] [dryrun]"
    echo "  destination_path: Path to update @resources"
    echo "  dryrun: Optional. If set to 'dryrun', perform a dry run without making changes"
    echo
    echo "Example:"
    echo "$0 /Volumes/Data/Papers/BufferStockTheory/BufferStockTheory-Latest [dryrun]"
    exit 1
}

# Portable realpath function
realpath() {
    [[ $1 = /* ]] && echo "$1" || echo "$PWD/${1#./}"
}

# Script initialization
bash_src="$(realpath "$(dirname "$0")")"
root_src="$(dirname "$bash_src")"
dest_path="$(dirname "$root_src")"
base_name="$(basename "$dest_path")"

# An explicitly-passed destination ALWAYS wins. It used to be honoured only when
# the script's grandparent directory happened to be named econ-ark-tools or bin;
# called from anywhere else, an explicit destination argument was silently
# ignored and the script synced its OWN checkout instead -- a no-op that reads
# as success ("No file(s) changed").
if [ $# -gt 0 ]; then
    dest_path="$1"
elif [[ "$base_name" == "econ-ark-tools" ]] || [[ "$base_name" == "bin" ]]; then
    echo
    echo "Script executed directly from econ-ark-tools/"
    echo "or from an interactive shell"
    echo "requires a destination directory as an argument."
    echo
    usage
fi

echo "dest_path=$dest_path"

# GitHub repository URL
repo_url="https://github.com/econ-ark/econ-ark-tools"

# Create and manage temporary directory
tmpdir=$(mktemp -d) || { echo "Failed to create temp dir"; exit 1; }
trap 'rm -rf -- "$tmpdir"' EXIT

# Clone the repository
pushd "$tmpdir" > /dev/null || { echo "Failed to change to temp directory"; exit 1; }
orig_path="$tmpdir/econ-ark-tools"
[[ -d "$orig_path" ]] && rm -rf "$orig_path"
echo "Cloning repository..."
git clone --depth 1 "$repo_url" || { echo "Failed to clone repository"; exit 1; }
popd > /dev/null || { echo "Failed to return to original directory"; exit 1; }
# Name the commit copied, so that the consuming repo's commit can cite it (2026-12-10)
src_commit="$(git -C "$orig_path" rev-parse HEAD)" || { echo "Failed to read the cloned commit"; exit 1; }
echo "Copying @resources from econ-ark-tools commit $src_commit"

# Resolve symlinks into a staging copy, so rsync never has to follow one (2026-12-10). macOS's own
# rsync (openrsync) exits 23 under --copy-links --checksum on a good symlink ("hash_file_by_path:
# Too many levels of symbolic links"), e.g. texmf-local/tex/latex/econark-notation.sty. tar -h
# follows links with GNU and BSD tar alike, and fails loudly on a dangling one.
src_path="$tmpdir/stage"
mkdir "$src_path" || { echo "Failed to create the staging directory"; exit 1; }
( cd "$orig_path/@resources" && tar -chf - . ) | ( cd "$src_path" && tar -xf - )
stage_rc=("${PIPESTATUS[@]}")
if [[ ${stage_rc[0]} -ne 0 || ${stage_rc[1]} -ne 0 ]]; then
    echo "ERROR: could not copy @resources with its symlinks resolved (a dangling symlink?). Aborting without touching $dest_path." >&2
    exit 1
fi

# Prepare destination
[[ ! -d "$dest_path/@resources" ]] && mkdir  "$dest_path/@resources" 
# Handle dry run mode
dryrun=''
if [[ $# == 2 ]]; then # second argument
    if [[ $2 == "dryrun" ]]; then
        dryrun='--dry-run' && echo "Running in '--dry-run' mode - no changes will be made" && echo
    fi
fi
# A dry run changes nothing, permissions included (2026-10-22: it used to leave @resources read-only)
if [[ -z "$dryrun" ]]; then
    chmod -Rf u+w "$dest_path/@resources" || { echo "Failed to set write permissions"; exit 1; }
fi


# rsync options
opts=(
    --recursive --owner --group --human-readable --verbose
    --exclude="'old'" --exclude="'.DS_Store'" --exclude="'auto'" --exclude="'*~'"
    --exclude="*.tmp" 
    --checksum --delete --itemize-changes --out-format="'%i %n%L'"
)

# Check for deletions
cmd_dryrun="rsync --dry-run ${opts[*]} $src_path/ $dest_path/@resources/"
echo 'cmd_dryrun='"$cmd_dryrun"

# Capture rsync's own exit status: a failure here must not be swallowed by the
# pipeline, or the run reports success having transferred nothing.
dryrun_out="$(eval "$cmd_dryrun")" || {
    echo "ERROR: rsync dry-run failed (exit $?). Aborting without touching $dest_path." >&2
    [[ -z "$dryrun" ]] && chmod -Rf u-w "$dest_path/@resources"
    exit 1
}
deletions="$(printf '%s\n' "$dryrun_out" | grep -i deleting)"

if [[ -n "$deletions" ]]; then
    echo -e "\nThe following files would be deleted:\n$deletions\n"
    if [[ -z "$dryrun" ]]; then
        # With no terminal, read gets end-of-file; that is not a yes (2026-12-10). Before, the deletions went ahead.
        if ! read -p "Hit return to continue, Ctrl-C to abort" -r; then
            echo >&2
            echo "No answer (standard input is not a terminal): not deleting. Aborting without touching $dest_path." >&2
            echo "To confirm without a terminal, pipe in a newline: printf '\n' | $0 $*" >&2
            chmod -Rf u-w "$dest_path/@resources"
            exit 1
        fi
    fi
fi

# Perform rsync
cmd="rsync $dryrun ${opts[*]} $src_path/ $dest_path/@resources/"
echo "$cmd"
eval "$cmd" | grep '^>f.*c' | tee >(awk 'BEGIN {printf "\n"}; END { if (NR == 0) printf "\nNo file(s) changed\n\n"; else printf "\nSome file(s) changed\n\n"}')
# PIPESTATUS[0] is rsync's status; the pipeline's own status is grep's, which is
# 1 whenever no file changed and would mask a genuine rsync failure.
rsync_rc=${PIPESTATUS[0]}

# Change target to read-only to remind self that edits should be done upstream
[[ -z "$dryrun" ]] && chmod -Rf u-w "$dest_path/@resources"

# Report the failure only after the destination has been left in a sane state.
if [[ $rsync_rc -ne 0 ]]; then
    echo >&2
    echo "ERROR: rsync exited $rsync_rc -- $dest_path/@resources may be incompletely updated." >&2
    echo "       (code 23 = some files/attrs not transferred.)" >&2
    exit "$rsync_rc"
fi

if [[ -z "$dryrun" ]]; then
    echo "@resources now matches econ-ark-tools commit $src_commit"
fi
