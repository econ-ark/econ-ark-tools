#!/bin/bash
# The update script lives in @resources/scripts/; this older copy only forwards to it (2026-12-10),
# so that the three copies cannot drift apart again. Its arguments are unchanged:
#   [destination_path] [dryrun]
# The script finds its default destination from its own path, so give it one without "..".
exec "$(cd "$(dirname "$0")/../scripts" && pwd)/@resources-update-from-remote.sh" "$@"
