# Changelog — econark notation registry

Versioning: SemVer on `notation.yml`'s `meta.version`. MAJOR = change to an
existing rendering or meaning; MINOR = additions; PATCH = gloss/typo fixes.

## v15.14.0 — 2026-12-29

MINOR: descriptions, and rows for 38 shortcuts; nothing prints differently.
- **Five new fields** (README §schema): `description`, `also_called`, `others_write`, `not_to_confuse` and `example`,
  so that a reader can tell each object in a paper that writes other letters. 215 rows gain them, and 86 of those also a
  `define`, where the row had none. Examples are quoted only from public sources: the book (162), TractableBufferStock
  (7), econ-ark/method-of-moderation (4) and econ-ark/BufferStockTheory (42). NOTATION.md shows the new fields.
- **38 rows for macros of econark-shortcuts.sty that had none,** each printing what the shortcut prints (tests/
  check_shortcuts_agree.py): aggregate and individual levels (`\ALvl`, `\ANrm`, `\BLvl`, `\HLvl`, `\KLvl`, `\OLvl`,
  `\aLvl`, `\bLvl`, `\hLvl`, `\mLvl`, `\oLvl`, `\sLvl`, `\vLvl`, `\INrm`), functions in levels and bounds
  (`\cFuncLvl`, `\vFuncLvl`, `\cFuncAbove`, `\cFuncBelow`, `\KFunc`), the MPC's limits (`\MPCmaxmax`, `\MPCminmin`),
  realized and adjusted growth (`\PermGroFacRnd`, `\RNrmByGRnd`, `\PermGroFacAdj`), `\RPRte`, `\tranShkEmpMax`,
  `\erate`, the portfolio returns (`\Rport`, `\rport`), logs (`\lcNrm`, `\lmNrm`, `\lPtyAgg`), `\uP` and `\uPP`, and
  the operators and sets `\Mean`, `\TMap`, `\Nrml`, `\Reals`.
- **Not in this release:** new fields for ten rows whose descriptions wait on choices the owner has not made
  (wage-growth-shortfall, discount-factor-max-fhw, prudence-excess, permanent-shock, kapital-now, kapital-next, capital,
  mpc-max, wage-aggregate, labor), and rows for the other 76 shortcuts proposed: words and links, the stage marks, macros
  that print a formula, generic function letters, and macros whose meaning or name the owner has still to choose.
- The owner, in this repo's session, chose on 2026-12-29 at 22:35:20 EST "One release" (fields on the rows, plus rows for
  the new macros that are notation), "None of them" for the corrections to existing glosses, and "Yes, merge after CI".

## v15.13.0 — 2026-12-23

MINOR: `\cdf` and `\pdf` reach the papers; no macro's expansion changes.
- **`\cdf`'s scope adds BufferStockTheory and SolvingMicroDSOPs,** which write the distribution function today as the
  shortcuts' `\CDF` and `\FDist`, a calligraphic ℱ. Moving to `\cdf` changes their print to an upright F, the capital of
  `\pdf`'s f. Neither paper writes a production function, which keeps F where the two meet.
- **`\pdf`'s scope adds BufferStockTheory,** whose densities (Harmenberg's permanent-income-weighted density among them) are
  written today as a raw italic f and move to `\pdf`, an upright f.
- **Retired aliases:** econark-shortcuts.sty's `\CDF` and `\FDist` (of `\cdf`) and `\fDist` (of `\pdf`) stay defined with
  their prints unchanged, so an older copy prints as it did; a comment on each points to the registry's name.
- The owner, in this repo's session, typed 2026-12-22 19:49:25 EST: "I want CDF and PDF to be recognizable as capital and
  lower case versions of each other.  Does your proposal honor that preference."; 19:55:16 EST: "Yes, BufferStockTheory
  and SolvingMicroDSOPs should switch too -- they should respect the Registry"; and on 2026-12-23 at 08:55:41 EST chose
  "Keep, mark retired" for the old names and "Yes, switch to \pdf" for BufferStockTheory's densities.

## v15.12.0 — 2026-12-22

MINOR: one name for each object the upright f and F stand for; nothing prints differently.
- **The production functions, unscoped:** `\prodFunc` = f, a production function of one input (the growth chapters'
  intensive form, f(k) = F(k, 1), and the investment chapters' firm), and `\ProdFunc` = F, the aggregate production
  function F(K, L). texmf-local's two shortcut files already define both, with braces, which TeX prints the same.
- **Scoped, each to the pages that write it:** a density `\pdf` = f (Aggregation) and its distribution function
  `\cdf` = F (Aggregation, Equiprobable and Equiprobable-Returns), and the outer utility function `\uFuncOuter` = f
  (Habits and ConsAndLaborSupply). The unscoped production functions keep the letter where they meet (letter-locality);
  none of these pages writes one.
- **`\fFunc` and `\FFunc` stay in econark-shortcuts.sty** as the plain letters, with no row. The book writes them today
  for all five objects.
- **The papers' glyph for a distribution function differs:** econark-shortcuts.sty's `\CDF` and `\FDist` print a
  calligraphic ℱ, which BufferStockTheory and SolvingMicroDSOPs write; `\cdf`'s row records it. econark-shortcuts.sty's
  `\fDist` is a density printing the same upright f as `\pdf`.
- `\revNet`'s and `\fNrm`'s glosses now cite `\prodFunc` for the production function, and `\fNrm`'s conflicts note
  says this release names each object.
- The owner, in the cc_course-choice session, typed 2026-12-22 12:53:01 EST: "Use \pdf and \cdf rather than \pdfFunc and
  \cdfFunc; implement the other names" (checked here with claude-relay-check), answering that session's proposal of
  `\prodFunc`, `\ProdFunc`, `\pdfFunc`, `\cdfFunc` and `\uFuncOuter`, each printing the letter it prints today.

## v15.11.0 — 2026-12-22

MINOR: rows for dividends and the expectation of their power; nothing prints differently.
- **Dividends are `\dvdnd` = d** (new row dividend), the course's macro, scoped to the book's asset-pricing chapters that
  write them, LucasAssetPrice and Bubbles, with their notebooks and the questions on them. `\dvdndPrst` (v15.10.0) is
  named after it. Italic d is in no other row; `\Debt`'s D, which rule A would read as d's aggregate, is written in
  neither chapter. texmf-local's `{d}` prints the same as d.
- `\dvdndPrst`'s conflicts note now says `\dvdnd` has a row.
- **The expectation of a future dividend's power 1 − ϱ is `\edvdnd` = d̀** (new row dividend-power-expectation), the
  course's macro, `\grave{\dvdnd}`, scoped to LucasAssetPrice: d̀ ≡ 𝔼_t[d_{t+n}^{1−ϱ}], a constant when dividends are
  IID. The registry's only grave accent. It goes with `\dvdnd`; the owner was not asked about it by name.
- The owner, in the cc_course-choice session, typed 2026-12-22 12:09:25 EST: "give \dvdnd a row in the registry."
  (checked here with claude-relay-check), answering that session's recommendation to give it a row scoped to the
  asset-pricing chapters.

## v15.10.0 — 2026-12-21

MINOR: names for five letters the book's chapters write raw; no existing macro prints differently.
- **Four new names, each scoped to the chapter that writes the object,** and each printing what the chapter prints
  now:
  - the bubble in an asset's price, `\Bubble` = B (Bubbles, with its notebook): P_t = P\*_t + B_t,
    𝔼_t[B_{t+1}] = R B_t;
  - the accelerator, `\accel` = v (InvestmentNotes): I_t = v(C_t − C_{t−1}), Clark's and Samuelson's;
  - the persistence of dividends, `\dvdndPrst` = τ (LucasAssetPrice): the AR(1) coefficient of log dividends;
  - capital before depreciation, `\kapPreDepr` = z (the supplemental EntrepreneurPF): z_t ≡ k_{t+1}/ℸ = k_t + i_t.
- **A row for a macro econark-shortcuts.sty already defines,** which prints the same: output, `\fNrm` = f, the value
  of the production function f(k), scoped to the investment chapters beside `\jNrm`. The function `\fFunc` (upright
  f) gets no row: the book writes it for the production function in twelve chapters, but for a density in
  Aggregation and for a transform of utility in Habits and ConsAndLaborSupply.
- **Letters these rows share with unscoped rows,** which keep the letter wherever the two meet (letter-locality):
  B (`\labDisWgt`), v (`\vNrmE`, `\vTrgNrm`), τ (`\taxRte`) and z (`\leisure`). None of the four chapters writes
  the other object (the book's registry-rules branch at 5795109 and qmodel-names branch at b65192d).
- **`\deprAllow`'s scope now names `\kapPreDepr`** for EntrepreneurPF's z; what it covers is unchanged.
- **EntrepreneurPF's m (the firm's money) gets no row:** it is market resources, `\mNrm`, with the same law of
  motion, m_{t+1} = f_{t+1} + (m_t − i_t − j_t − c_t)R.
- The owner, in the cc_course-choice session, typed 2026-12-21 21:28:13 EST: "incorporate the names" (checked here
  with claude-relay-check), answering that session's table of the six objects and their proposed names; for z it
  had offered `\kapPreDepr` or writing k/ℸ out, and read his answer as the name. It rests on his words of 17:13:22
  EST: "you should make proposals for what the names in the registry should be".

## v15.9.0 — 2026-12-21

MINOR: the q chapter's objects, for the book's investment chapters; no existing macro prints differently.
- **Eleven new names**, each scoped to the book's investment chapters (qModel, HallJorgenson, iAndCashFlow,
  InvestmentNotes, DynanImperfCapMkts, and the supplemental EntrepreneurPF and qRamsey) with their handouts and
  questions. Each prints what the chapter prints now:
  - marginal q `\qMrg` = q and Tobin's average Q `\QAvg` = Q (the owner's names);
  - the price of capital goods `\kapPrice` = 𝖯, and that price after the investment tax credit `\kapPriceNet` = 𝒫
    (the registry's first `\mathscr`);
  - after-tax revenues `\revNet` = π, and after-tax spending on investment `\invSpendNet` = ξ;
  - the combined tax factor `\taxCombFac` = 𝒯, (1 − χ)/(1 − τ), whose inverse is written out;
  - the adjustment-cost parameter `\AdjCostPar` = ω (the owner's name, as he typed it);
  - the net investment rate `\netInvRte` = ι, and as a function of q `\netInvFunc` = bold ι (`\pmb`, as `\MPCFunc`);
  - Hall and Jorgenson's depreciation deductions `\deprAllow` = z, scoped to HallJorgenson and qModel only, since
    EntrepreneurPF writes z for k_{t+1}/ℸ.
- **Five rows for macros econark-shortcuts.sty already defines,** which print the same: the firm's value function
  `\eFunc` = upright e, adjustment costs `\jNrm` = j and their function `\jFunc` = upright j (scoped to the
  investment chapters), the depreciation factor `\DeprFac` = ℸ and investment `\iNrm` = i (both unscoped; Romer86
  also writes `\iNrm` for investment).
- **Letters these rows share with unscoped rows,** which keep the letter wherever the two meet (letter-locality):
  q (`\qHi`, `\qLo`), ξ (`\tranShkAll`), ω (`\weight`), upright e (`\EmpLbl`), z (`\leisure`) and j (the employment
  state). π is inflation by convention, so `\revNet` holds only where no inflation is written, as `\RiskPrem` does.
  At the book's main f2c9e74 no investment chapter writes any of the others.
- **`\Steady` (a bar) now covers the investment chapters too.** None of them writes a bar or an overline for
  anything else; their check (ǩ, q̌) came with the 2021 handout, not from the registry.
- **The course's own names go into the rows' aliases** as retired: `\q`, `\kPrice`, `\kPriceAfterITC`, `\rev`, `\xpend`,
  `\TaxComb`, `\TaxCombInv`, `\adjPar`, `\vFirm`, `\adj`. None of them is defined in a shared file; the book's
  `notation/course-local-math.yml` keeps them until their last use goes.
- **`econark-notation.sty` loads `eucal` for `\mathscr`** (`gen/gen_latex.py`), only where `\mathscr` is undefined, as
  econark-shortcuts.sty does, so a document that loads the registry alone compiles.
- The owner, in the cc_course-choice session, typed 2026-12-21 17:13:22 EST: "you should make proposals for what the
  names in the registry should be", and 17:53:53 EST: "I prefer '\qMrg' and '\QAvg' ; - \PtyAgg; Steady: follow the
  registry [...] ; \AdjCostPar; always always always take labels from the registry when possible" (both checked here
  with claude-relay-check). The other names are cc_course-choice's proposals, which he saw then and did not change.

## v15.8.0 — 2026-12-17

MINOR: two new rows for the book's chapter Uncertainty, Risk Aversion, and Prudence; no existing macro prints
differently.
- **The Pratt-Arrow risk premium is `\RiskPrem` = π\*** (new row risk-premium-pratt): u(c̄ − π\*) = 𝔼[u(c̄ + ε)],
  approximately absolute risk aversion times half the variance. Scoped to documents that write no inflation π, under
  the π convention (2026-11-05), as `\UpdatePrb` is.
- **Kimball's precautionary premium is `\PrecPrem` = μ\*** (new row precautionary-premium-kimball):
  u′(c̄ − μ\*) = 𝔼[u′(c̄ + ε)], approximately absolute prudence times half the variance. Scoped to documents that
  write no `\logmNrmEx` (bold μ), which keeps μ where the two meet (letter-locality).
- **Both are braced, star included** (`{\pi^{*}}`, `{\mu^{*}}`): they print as the chapter's `\pi^{*}` and `\mu^{*}` in
  each of its uses, and a power such as `\RiskPrem^{2}` compiles instead of stopping on a double superscript.
- The term: "precautionary premium" alone stays banned in the powerlaw corpus and buffer-stock expositions
  (terminology.yml); this row is Kimball's own premium, for pages outside that scope.
- The owner, in the cc_intertemporal-choice session, typed 2026-12-17 17:11:36 EST (checked here with
  claude-relay-check): "2. I think \RiskPrem and \PrecPrem should go in the registry, and nothing else from your table
  of 8". The glyphs are the chapter's, as that session proposed.

## v15.7.0 — 2026-12-16

MINOR: names in code for two of TractableBufferStock's objects; no existing macro prints differently.
- **G̊ (`\WGroFachFix`) gets the plain name `G_hfix`.**
- **℧ (`\urate`) gets a row** (new row unemployment-prob-permanent), scoped to TractableBufferStock, with the plain
  name `p_unemp`. ℘ (`\pZero`) is unchanged: in BST, the probability
  of an unemployment event that lasts one period.
- **`plain` also covers a glyph that code cannot read as a name** (README, the schema's note).

## v15.6.0 — 2026-12-10

MINOR: three new rows for labor supply, for the book's Consumption and Labor Supply and RBC-Prescott chapters; no
existing macro prints differently.
- **The Frisch elasticity is `\FrischElas` = η** (new row frisch-elasticity), scoped to documents that write no
  `\extElas`: η stays the externality elasticity wherever the two meet (letter-locality). Neither labor-supply page
  writes `\extElas`. ConsAndLaborSupply's other η, ζ/(1−ζ), is rewritten there with ζ (`\leiShare`), so it needs no row.
- **An occupation's wage growth relative to the average is `\WGroFacRel` = 𝛤** (new row wage-growth-relative, scoped
  to ConsAndLaborSupply): G_i = G𝛤_i, beside roman G (`\WGroFac`). Italic by rule C; the chapter wrote upright Γ.
- **The weight on the disutility of work is `\labDisWgt` = B** (new row labor-disutility-weight), in
  u = log c − B l^{1+1/η}/(1+1/η). It prints as the generic `\BNrm` does.
- The owner, in the cc_ConsAndLaborSupply session (as relayed by it), 2026-12-09 12:56:08 EST: "I think we need a
  registry entry for the Frisch elasticity, if we don't have one already -- make a suggestion"; 13:08:45 EST: "yes to
  all registry choices". The relayed draft wrote wage growth as 𝖦; the rows write roman G, as `\WGroFac` prints.
- Adopted in the econ-ark-tools session: the owner, typed 2026-12-10 before 12:52:26 EST, answering whether to commit,
  push and merge v15.6.0: "yes to 1, commit push and merge v15.6.0".

## v15.5.1 — 2026-12-02

PATCH: four retired aliases print again exactly as their old names did.
- **`\TaxLev`, `\TaxRte`, `\tax` and `\riskyELev` lose their braces:** `\TaxLev` = `\TaxLvl` (row
  lump-sum-tax-retired-name), and in econark-shortcuts.sty `\TaxRte` = `\tax` = `\taxRte`, `\riskyELev` = `\riskyELvl`.
  Written `{\TaxLvl}` and `{\taxRte}` (v15.4.0, v15.5.0), they moved a subscript right in KaTeX, and so on the web
  pages: a braced group gets no italic-correction tuck (T_t's t by 0.139 em, τ_t's by 0.113 em). TeX treats a braced
  single symbol as the symbol, so PDFs did not change, and `\riskyELev` (bold r) moved in neither. Before their
  retirement each was the bare symbol (T, τ, τ, bold r), which this restores.
- **README:** a retired alias of a one-symbol macro is written without braces; one of a longer macro keeps them
  (`\hNrmEnd`, `\vEndFunc`, `\cEndFunc`, `\CEndFunc`, braced since they were added).
- Found by the book session (cc_intertemporal-choice.github.io, mail 20261202-165442-ccarroll-d26a): 27 of the
  book's formulas put a subscript on `\TaxLev`; it wrote its 36 uses as `\TaxLvl` instead. Measured here in KaTeX
  0.16.11 and pdflatex.
- Adopted in the econ-ark-tools session: the owner, typed before 16:59:53 EST, answering whether to commit, push and merge
  v15.5.1: "yes".

## v15.5.0 — 2026-12-02

MINOR: new macros and rows for taxes and for Lucas (1988)'s broad capital; no existing macro prints differently.
- **The tax rate is `\taxRte` = τ** (new row tax-rate), lower case because τ is. The shortcuts' `\TaxRte` and `\tax`
  become retired aliases of it; all print as before.
- **`\taxFree` = `\cancel{\taxRte}`** (new row tax-free-share), the after-tax share 1 − τ, lower case like `\taxRte`;
  it prints as before. The registry has no `\TaxFree`; the course's and texmf-local's move to `\taxFree` in their own
  sessions.
- **`econark-notation.sty` now loads `cancel`** (`\RequirePackage{cancel}`), since `\taxFree` is the first row whose
  expansion needs a package beyond amsmath and amssymb; `gen/gen_latex.py` adds a package only when a row uses its
  command.
- **The lump-sum tax is a sans-serif pair:** `\TaxLump` = 𝖳, the total (row lump-sum-tax, revised), and `\taxLump` =
  𝗍, per capita (new row lump-sum-tax-per-capita), like 𝖱/𝗋 and 𝖶/𝗐. Not bold (the government's quantities stay
  capitals). Sans-serif keeps them apart from the period's t and T, so the row's scope note about `\prdT` goes.
- **`\TaxLvl` and `\TaxLev` are retired names that still print plain T** (rows lump-sum-tax-retired-name-lvl and
  lump-sum-tax-retired-name). They are not redirected to `\TaxLump`, since each use needs the choice of case; the book
  and the questions move them one by one. Removing them is a MAJOR.
- The owner, in the cc:course-choice session (as relayed by it), 2026-12-02 12:19:03 EST: "Let's just change \TaxLvl to \Tax so we don't break convention" (`\Tax` was
  taken: τ in the course-local block); 12:25:49 EST: "since \tau is a lower case variable, I think its macro should be \taxRte not \TaxRte.  And I like your suggestion of creating \TaxLump, but think it should be paired with a lower-case \taxLump for the normalized version, which raises the awkward question of what letter to use that has upper and lower-case manifiestations and is visually distinct from the regular roman t (which is reserved for time).  Propose a variant, probably not typewriter, to use for taxes that is visually distinct from the mathroman t we use for time now."; 12:28:09 EST: "Sans-serif", over Fraktur; 12:29:08 EST:
  "\TaxFree should also become \taxFree".
- **Lucas (1988)'s broad capital:** `\kBroad` = `\widehat{\kLvl}` (𝒌̂, new row broad-capital), physical and human
  capital per worker together, k^α 𝗁^{1−α}, and `\PtyBroad` = `\widehat{\PtyAgg}` (𝖠̂, new row productivity-broad),
  𝖠 l^{1−α}, so that y = 𝖠̂𝒌̂, Rebelo's 𝖠𝒌 form. Both are built on their base macros, so a change to `\kLvl` or
  `\PtyAgg` carries through. The wide hat is new to the registry and means only this; the plain hat keeps the
  target and, scoped, the estimate.
- **`\kLvl` = 𝒌 gets a row** (new row capital-level), printing as econark-shortcuts.sty already defines it, since
  `\kBroad` is built on it and every macro a row's expansion uses is itself a row.
- The owner, in the cc_LucasGrowth session (as relayed by it), 2026-12-02 14:47:09 EST: "Sorry, it shouldn't be $\hat{\kappa}$ it should be $\hat{\kLvl}$"; 15:12:12 EST: "let's use bold italic k, rather than the various other candidates we have considered -- you should use whatever macros the RebeloAK handout uses"; 15:23:27 EST:
  "\kLvl is now used for two different things in the LucasGrowth handout; that's forbidden.  Maybe we need to use $\hat{\kLvl}$?"; 15:37:42 EST: "What about a wide hat?  Does KaTeX handle that, and MyST?  Because "wide" and "broad" are nearly synonyms ..."; 15:41:43 EST: "OK, I accept your recommendations for adding two registry rows defining \kBroad and \PtyBroad, but want to use the widehat accent for both of them.  Will these be defined recursively, e.g., \newcommand{\PtyBroad}{\widehat{\PtyAgg}}?  Are there good reasons NOT to do that?  (If we do it, then I can globally change the letter A to the letter Z for aggregate productivity with complete consistency across the book just by changing \PtyAgg in one place."
- Adopted in the econ-ark-tools session: the owner, in the econ-ark-tools session, typed before 16:32:57 EST, answering whether to commit, push and
  merge v15.5.0 (the tax rows and Lucas's broad capital): "yes".

## v15.4.0 — 2026-12-02

MINOR: additions and two renames that keep the old names; nothing prints differently.
- **Plain aggregates** `\CNrm` C, `\KNrm` K, `\HNrm` H, `\YNrm` Y and `\LNrm` L get rows, each printing as
  econark-shortcuts.sty already defines it: italic, the level divided by its normalizer or a quantity nothing
  normalizes; before normalization the bold level (`\CLvl` 𝑪 …), rule B. A capital stands only where the individual's
  version shares the page (the course's growth-dsge-one-notation).
- **BlanchardFiniteHorizon** (corrects v15.3.0's line on it): nothing is bold, since its population is one and nothing
  grows; its capital is `\kNrm`, as in RamseyCassKoopmans; its aggregates C and H stay plain, beside the individual's
  c(s,t) and h(s,t). The owner, in the cc:course-choice session (as relayed by it), 2026-11-30 21:23:35 EST: "I'm
  confused by why you're confused.  Does the Blanchard model involve normalization?  The convention is that
  normalized variables are italic and the pre-normalization version is boldface."; 21:24:15 EST: "I want BFH's
  notation to be interchangeable with that of RCK -- I thought I said that before?"
- **Output and labor:** a raw Y that means output is `\YNrm`, a raw L that means labor `\LNrm`. The owner, in the
  cc:course-choice session (as relayed by it), 2026-11-30 22:50:07 EST: "Wherever you find output as raw Y, you
  should at a minimum replace it with \YNrm; similarly for raw L, as \LNrm".
- **No Lev names:** `\TaxLev` → `\TaxLvl` (row lump-sum-tax; still prints T, plain, like `\mBalLvl`), and the
  shortcuts' `\riskyELev` → `\riskyELvl` (still bold r; no row). The old names stay as retired aliases, `\TaxLev` with
  its own row, so documents that write them compile; removing them is a MAJOR. The owner, in the cc:course-choice
  session (as relayed by it), 2026-12-01 22:51:17 EST: "course-local registry should not use Lev but Lvl.  You
  understand me?"; 22:56:44 EST: "yes, and the registry's seven Lev names too". Of the seven, the registry defined
  only these two; `\MLev`, `\SLev`, `\ptyLev`, `\PtyLev` and `\lPtyLev` appear only in notes, which stay as history.
- **Rule A narrowed in the course's Growth and DSGE parts** (a new convention in `terminology.yml`): quantities are
  lower case, bold for a level and plain once normalized, and a capital stands only for an aggregate on a page that
  also has the individual's version; the government's X, T, D stay capitals. Scope: the Growth and DSGE parts and
  Aiyagari, with their handouts and questions; OLGModel, SocSecAndKAccum and GenAcctsAndGov are left out until
  reassessed; elsewhere rule A stands. The owner, in the cc:course-choice session (as relayed by it), 2026-11-28
  14:37:21 EST: "yes to all four, and extend to relevant questions and other handouts"; 14:45:16 EST: "Leave out
  OLGModel, SocSecAndKAccum, and GenAcctsAndGov for now, but make a todo to reassess them once the Growth and DSGE
  fixes are in."; 15:05:51 EST: "yes fix all eight, and keep X, T, D".
- Adopted in the econ-ark-tools session: the owner, in the econ-ark-tools session, typed before 11:18:02 EST, answering whether to commit, push and
  merge v15.4.0 and whether rule A should carry the growth narrowing: "yes to both". The scope of rule A's narrowing is his ruling's own.

## v15.3.0 — 2026-11-30

MINOR: additions only; nothing that already exists prints differently. From the course's BlanchardFiniteHorizon
handout and chapter, whose session proposed rows for the objects it writes that had none.
- **Eleven rows**, each printing as econark-shortcuts.sty already defined it: `\diePrb` 𝖽 (death rate), `\rfree` 𝗋
  (interest rate), `\deprRte` δ (depreciation rate), `\PDV` ℙ (present value), `\vFunc` and `\VFunc` (upright v and
  V, the value function), `\wage` 𝗐 and `\Wage` 𝖶 (the wage, a consumer's and aggregate), and `\cNrm` c, `\mNrm` m,
  `\kNrm` k (consumption, market resources, capital: italic numbers). `\vFunc` was added beside `\VFunc` by the
  econ-ark-tools session.
- **No rows for italic C, K, H** in this release. The owner, in the econ-ark-tools session, typed before 21:15:32 EST: "I
  want to abide by existing standards -- BFH should look typographically just like RCK or ther other growth
  handouts". (Corrected in v15.4.0: this line went on to say the chapter takes the bold `\CLvl`, `\KLvl`, `\HLvl`
  "as RamseyCassKoopmans writes its aggregates". That rested on an out-of-date copy of the book; RamseyCassKoopmans
  writes bold lower-case levels and plain normalized values, and the owner's ruling is in v15.4.0: nothing in
  BlanchardFiniteHorizon is bold.)
- **Retired names are recorded** (a rule in the README's schema section): when a document stops writing a name of its
  own and writes the registry's macro instead, the name goes into that row's `aliases`, with where it was written and
  when it was retired. Recorded now: `\pDies` (death-rate) and `\Alive` (survival-prob, still defined in
  econark-shortcuts.sty, where `\LivPrb` is defined through it).
- **survival-prob's gloss** adds the continuous-time use, ℒ_t^τ, the probability of surviving from t to τ.
- The owner, in the cc_BlanchardFiniteHorizon session (as relayed by cc:course-choice, which checked it against that
  transcript), 2026-11-30: 20:53:23 EST "Instead of having a crosswalk, you should see whether there are objects in
  the handout and chapter that already have references in the registry, and when such references exist you should
  substitute their macros for whatever BFH is using now."; 20:54:12 EST "If there isn't already a registry entry, you
  are permitted to suggest one."; 20:55:58 EST "When you retire a handout-specific macro and substitute a registry
  macro, do you keep a record somehow of the name of the retired macros that have been merged into the canonical one
  (like, even in the form of a comment)?  If not, you should make a global rule in the econ-ark-tools repo to do
  that." Adopted here: the owner, in the econ-ark-tools session, answering a menu before 21:15:01 EST: "Push and merge
  (Recommended)".

## v15.2.0 — 2026-11-30

MINOR: rule C (shape) stated strictly, as a new convention in `terminology.yml` and in the
`function-vs-quantity-convention` row's gloss. Nothing prints differently.
- **The rule:** the shape follows what the object is in the model, never how a page happens to write it. A function
  of the state is upright (or takes its letter's listed exception) and is written with its argument or (·); a
  number is italic. A function written without its argument is fixed by writing the argument, never by switching
  to a number's macro. A number's macro (`\vNrm`, `\vLvl`, `\VNrm`, `\VLvl`) is only for a value at a point, and
  the page says what it is the value of. When unsure, ask the owner; never guess toward italic.
- **The carve-out narrowed to Greek.** The row's sentence "A letter that names ONLY a function needs no upright form
  (the gap g, Greek functions)" now says a Latin letter naming a function is upright even when it names nothing
  else; a Greek one prints bold (rule C's exception: `\MPCFunc`, `\chiFunc`). Its Latin example, the gap g, left the
  registry in v5.0.0, and the owner's words name no Latin exception ("functions are upright Roman letters").
- **Why:** a critique of the course's BlanchardFiniteHorizon chapter, which writes its value function without an
  argument (`\VFunc_{t} = max{…}`), proposed the italic number `\VNrm_{t}`, and it was taken. The owner, in the
  cc:course-choice session (as relayed by it, from ccarroll), 2026-11-30 11:13:23 EST: "S3: Our universal
  notational convention is that functions are upright Roman letters, and quantities are italic.  Your change makes
  the value function render as a scalar quantity instead of a function.  Wherever that notational convention is
  set, reinforce the strictness with which we want to implement it, so this kind of mistake will be less likely in
  the future." Adopted here: the owner, in the econ-ark-tools session, typed before 12:09:30 EST, answering whether to
  commit, push and merge v15.2.0: "yes".

## v15.1.2 — 2026-11-30

PATCH: one gloss corrected. Nothing prints differently.
- **`\balGroEndog`, 𝗀.** Its gloss tied 𝗀 < 𝗋 to finite human wealth alone ("the perfect-foresight chapter's
  finite-human-wealth form"). The Rebelo 𝖠𝒌 model has no labor income, so no human wealth; there 𝗀 < 𝗋, with
  𝗀 = ϱ⁻¹(𝗋 − ϑ), is the return impatience condition (RIC), as the RebeloAK chapter names it. Where there is labor
  income, 𝗀 < 𝗋 is also the finite-human-wealth condition, which is why 𝗀 prints as `\PermGroRte` does. Found in
  the RebeloAK handout's revival (item A4 of its critique). The owner, in the cc:course-choice session (as relayed
  by it, from ccarroll), 2026-11-30 10:36:31 EST: "A4. good". The row's 2026-11-18 ruling stays as it is.

## v15.1.1 — 2026-11-28

PATCH: one gloss corrected. Nothing prints differently.
- **`\DiscFacMaxGICTBS`, β̄_TBS.** Its gloss said "below it the model has a solution", as if the bound were a
  condition for a solution. It is not: given the RIC, the employed consumer's consumption function exists where
  the GIC-TBS fails (β ≥ β̄_TBS), because G̊ < R there, so human wealth is finite even if income grew by G̊
  forever (TractableBufferStock's appendix, "The Δc^e = 0 Locus Exists Under the Weaker GIC-TBS"). The GIC-TBS
  is the condition for the Δc^e = 0 locus to exist and slope upward, and the gloss now says that. The owner, in
  the cc:course-choice session (as relayed by it), 2026-11-22 21:02:57 EST, choosing from a menu: "Fix the
  gloss; keep the label (Recommended)". The label, TractableBufferStock's `eq:GICExistsSoln`, keeps its name.
  As for capital-share's gloss in v14.2.0, the gloss says when it changed and the row's 2026-11-18 ruling stays.

## v15.1.0 — 2026-11-28

MINOR: the end-of-period macros take the stage notation's names, ending in Cntn. Nothing prints differently and
nothing is removed: the old names stay as retired aliases.
- **`\hNrmCntn`** (h_≻) is end-of-period human wealth's macro; `\hNrmEnd` is a retired alias.
- **`\vCntn`** (v_≻), the shortcuts' name already, is the end-of-period value function's macro; `\vEndFunc` is a
  retired alias.
- **New rows:** `\cCntn` (c_≻), the consumed function; `\CCntn` (C_≻) and `\VCntn` (V_≻), the capitals.
  `\cEndFunc` and `\CEndFunc` stay in `econark-shortcuts.sty` as retired aliases. No shared file defined
  `\VEndFunc`, so it has no alias.
- The …Cntn macros are unbraced, as `\vCntn` always was: `\cCntn^{a}` stacks the superscript over the mark, and a
  period index is written out, `\cFunc_{\cntn,t}`. The retired aliases are braced, so an older `\cEndFunc_{t}`
  still compiles. They go once no maintained document writes them (SolvingMicroDSOPs still does).

The owner, in the cc_econ-ark-tools session on ccarroll (as relayed), 15:25:07 EST: "we should retire \vEndFunc and
\CEndFunc and \VEndFunc and \cEndFunc in favor of \vCntn and \CCntn and \VCntn and \cCntn"; in this session,
19:15:36 EST, giving this session the work; 19:21:20 EST, choosing "Keep as aliases", "Rename to \hNrmCntn" and
"Push and merge on green".

## v15.0.0 — 2026-11-28

MAJOR: four existing prints change. End-of-period objects carry the subscript ≻ (`\succ`, the shortcuts'
continuation mark `\cntn`) instead of Fraktur:
- **`\hNrmEnd`**, end-of-period human wealth: h_≻ (was 𝔥).
- **`\vEndFunc`**, the end-of-period value function: v_≻ (was 𝔳), the print of the shortcuts' `\vCntn`.
- **`\cEndFunc`**, the consumed function, and its capital **`\CEndFunc`** (shortcuts only): c_≻ and C_≻ (were 𝔠
  and ℭ).
- `\vMultUnemp` (𝔳) loses its scope: 𝔳 no longer prints `\vEndFunc`.

The owner, in this session, 2026-11-27 21:15:06 EST: "Let's use $\hNrm_{>}$ for \hNrmEnd, except I want you to
use the curly version of $>$ which has a different meaning than raw $>$ (can't remember its name)."; 2026-11-28
14:57:11 EST: "all three, push and merge". The rule is in terminology.yml.

With a period index, the period joins the subscript last, by the time-index rule of 2026-10-22: h_{≻,t}, written
`\hNrm_{\succ,t}`. The macros are braced, so a document's older `\hNrmEnd_{t}` or `\cEndFunc_{t}` still compiles,
printing the mark with t after it, until it is rewritten. Documents that write these: the book's PerfForesightCRRA
page (`\hNrmEnd`, 3 of 5 uses with t) and UncertaintyRiskAversionAndPrudence page (`\vEndFunc`, 6), and
BufferStockTheory's solution-method appendix (`\cEndFunc`, 14, with t).

## v14.5.0 — 2026-11-25

MINOR: one addition; nothing prints differently.
- **`\Rnd` = tilde, random,** now a registry row: an object that includes its shock, written with its deterministic
  counterpart's macro inside (`\Rnd{\PermGroFac}` = 𝖦̃). `econark-shortcuts.sty` already defined it (`\tilde`), and
  the row prints the same. The owner, in this session, 14:11:17 EST, choosing from a menu: "Random keeps ~
  (Recommended)", after his request in the BufferStockTheory-Latest session (as relayed), 13:52:04 EST: "\Rnd is
  something that should go to the upstream registry". No scope, so under accent-locality a document that also
  writes the tilde for an object of its own gives that object another mark. BufferStockTheory does this for
  Harmenberg's measure and its log balanced-growth point.

## v14.4.0 — 2026-11-21

MINOR: one addition, and a note corrected.
- **`\age` = upright s,** age: periods since birth. An exception to rule C (a number, so italic), at the owner's
  request in the cc_TractableBufferStock session (as relayed), 13:26:23 EST: "Seek an appropriate upright
  (nonitalic) letter for age that not already being used for something else", and 13:53:02 EST: "yes, request the
  \age row". The exception is recorded beside X-B4 in terminology.yml. `\age` was italic z in texmf-local's
  handout shortcuts, whose `\providecommand` defers to this row; no document on jhu-dell writes it.
- The lump-sum tax's scope note: BlanchardFiniteHorizon writes no terminal T, so it is inside the scope.

## v14.3.0 — 2026-11-18

MINOR: additions, and two notes corrected. Thirty-four rows: TractableBufferStock's own objects, the end-of-period
value function `\vEndFunc` and the PIH MPC `\PIHMPC`. The owner, in the cc:course-choice session (as relayed
by it), 23:03:12 EST: "I accept all of your recommendations", whose item 18 is this batch.
- **The h-fixed ring family,** `\WGroFachFix` G̊, `\WGroRtehFix` g̊, `\GPFachFix` Þ_G̊, `\GPRtehFix` þ_g̊,
  `\FHWChFix`, `\GIChFix`, `\DiscFacMaxGIChFix`: scoped away from the survival ring (accent-locality).
- **The employment labels** `\EmpLbl` (e) and `\UnempLbl` (u), upright by rule C, and `\aNrmE`, `\bNrmE`,
  `\cNrmE`, `\cNrmU`, `\mNrmE`, `\mNrmU`, `\vNrmE`, `\MPCE`.
- **Targets** `\cTrgNrm` ĉ, `\bTrgNrm` b̂, `\vTrgNrm` v̂.
- **Conditions and bounds on β:** `\FHWCWGro`, `\GICWGro`, `\DiscFacMaxRIC`, `\DiscFacMaxGICTBS`,
  `\DiscFacMaxGICWGro`, `\DiscFacMaxGICWhenFHWCTBSHolds`. No bare `\FHWC` or `\GIC`: BufferStockTheory defines
  both itself with `\newcommand`.
- **The model's letters:** `\prudEx` 𝔭, `\cGap` ∇ (scoped from `\DiscFacSprd`), `\cLocusSlope` 𝔷,
  `\WGroShortfall` 𝔞, `\vMultUnemp` 𝔳 (scoped from `\vEndFunc`).
- **Siblings:** `\uPPP` u‴, `\vEndFunc` 𝔳, `\PIHMPC` ϰ (scoped from `\kapRent`).
- Notes: `\UpdatePrb`'s says TractableBufferStock writes Π (`\straight`) in its page and handout; the
  precautionary-saving row's alias gives `\psavFunc` as `\cancel{\cFunc}`.
- Not yet: `\straight`, `\GPRteAdj` and `\psavFunc`, which wait on the owner.

## v14.2.0 — 2026-11-18

MINOR: additions, and two notes clarified. Rows for the course's growth module. The owner, in the
cc:course-choice session (as relayed by it), 07:12:05 EST: "I want you to consult with jd_econ-ark-tools to add
any new notation you need to the global registry".
- **`\Knwl` = 𝒦,** the aggregate stock of knowledge (Romer 1986); 07:04:39 EST: "use the 𝒦 for it".
- **`\BalGroEndog` = 𝖦 and `\balGroEndog` = 𝗀,** the endogenous growth factor and rate, replacing γ
  (07:06:24 EST: "one of the variants of G/g we are already using"). They print as `\PermGroFac` and
  `\PermGroRte` on purpose (𝗀 < 𝗋 is the finite-human-wealth form), so they are scoped to documents that
  write neither (letter-locality).
- **`\hCap` = 𝗁 and `\hCapAvg` = 𝗁_a,** human capital per worker and its economy-wide average (Lucas 1988).
- **`\extElas` = η,** the elasticity of a firm's output with respect to an aggregate stock it takes as given.
- **`\hCapProd` = φ,** the productivity of study time, scoped to documents that write no `\eprem` (φ).
- **`\labShare` = ν,** labor's Cobb-Douglas exponent (its share only when α + ν = 1).
- **`\rfreeEff` = 𝗋̊, `\discRteEff` = ϑ̊, `\PDVEff` = ℙ̊,** Blanchard's survival-inclusive rates (𝗋 + 𝖽,
  ϑ + 𝖽) and the present value at 𝗋̊.
- **`\SLvl` = 𝑺,** aggregate saving, 𝒀 − 𝑪: a row for the existing generic macro; its rate is 𝗌 (`\savRte`).
- Glosses: `\kapShare`'s is capital's Cobb-Douglas exponent (its share only under constant returns); the
  `mpc-min` row's note on `\kap` now says the powerlaw pages' `\kap` is not the shared `\kap` (k); the
  `\VFuncCts` row's note says the book wrote the object as a raw 𝒱 until the book session converted it.

## v14.1.0 — 2026-11-17

MINOR: additions only. Seven rows for objects the course defined itself. The owner, in the
cc:course-choice session (as relayed by it), 22:41:19 EST: "6. make registry rows for these".
- **`\Ham` = ℋ,** the current-value Hamiltonian.
- **`\vk` = λ,** the costate on capital: the marginal value of a unit of capital.
- **`\kapRent` = ϰ,** the rental rate of capital, f′(k). The `\ADElas` row had passed over ϰ as too close to the
  MPC κ; the chapters that write `\kapRent` (HallJorgenson, DecentralizingRCK) write no κ.
- Four more of the course's own definitions, on the owner's word in this session, 22:55:52 EST: "yes, I approve of
  these additions to the registry":
  - **`\VFuncCts` = 𝒱,** the continuous-time value function;
  - **`\GovSpend` = X,** government spending;
  - **`\TaxLev` = T,** a lump-sum tax, scoped to documents that write no terminal period T (`\prdT`);
  - **`\Debt` = D,** government debt.

## v14.0.0 — 2026-11-17

MAJOR: the saving rate prints differently.
- **The saving rate `\savRte` prints sans-serif 𝗌** (was the word sav). The owner, in the questions session (as
  relayed by cc:course-choice for it), 17:16:42 EST, choosing from a menu: "𝗌, sans-serif s (Recommended)". It replaces
  his 2026-11-03 "The word sav". Sans serif is the registry's face for rates (𝗋, 𝗀); 𝗌 stays distinct from italic s
  (`\sNrm`). It shows in the questions repo's OLG-SavingAndGrowth and the book's LucasGrowth.
- `econark-shortcuts.sty`'s `\ProvidesPackage` line names the registry's release (v14.0.0). It had said v9.0.0 since
  2026-11-04; cc_texmf-local found it, and the course passed it on.
- `tests/check_sync.py` now fails when that line's version differs from `notation.yml`'s `meta.version`.

## v13.0.0 — 2026-11-17

MAJOR: a macro is renamed and the old name removed; nothing prints differently.
- **The natural log's macro is `\lnat`,** printing ℓ, renamed from `\logOp`, which is removed. The 104
  `\l<letter>Nrm`/`\l<letter>Lvl` macros, `\lPtyLab`, `\lPtyAgg` and `\PopnGroRte` (ℓ𝛯) are built on it. The owner,
  in the book session (as relayed by it), 20:48:12 EST: "I really hate '\logOp'.  Maybe $\ln$ is infeasible
  because $\ln$ is already a defined macro?  If so, can't we just use, say, \lnat?  If not, let's just use $\ln$".
  `\ln` is a built-in of LaTeX and KaTeX that prints "ln", so `\lnat`.
- No document outside this registry on jhu-dell writes `\logOp`; the book's nine uses switch when it syncs.

## v12.0.0 — 2026-11-17

MAJOR: two macros are removed.
- **`\PtyLev` (italic A) and `\lPtyLev` (ℓA) are retired** in favor of `\PtyAgg` (𝖠, sans-serif A) and `\lPtyAgg`
  (ℓ𝖠), which name the same object, the productivity that multiplies total output. The owner, 20:25:34 EST: "I
  don't see that we need both \PtyLev and \PtyAgg.  Unless you can give a good argument for why we should keep
  both, let's retire \PtyLev in favor of \PtyAgg".
- No document took `\PtyLev` from the registry; it was added in v11.1.0 the same day. The course, which defines its
  own `\PtyLev` = A, renames its uses to `\PtyAgg`.

## v11.2.0 — 2026-11-17

MINOR: additions only; nothing that already exists prints differently.
- **`\PtyAgg` = 𝖠 (sans-serif A),** productivity that multiplies total output, Y = 𝖠 F(K, L), with its log
  `\lPtyAgg` = ℓ𝖠. The owner, in the book session (as relayed by it), 20:16:27 EST: "OK, I want two alternatives:
  \PtyLab should be the Z that multiplies labor, and \PtyAgg should be the sans-serif A that multiplies total
  output." It names the same object as v11.1.0's `\PtyLev` (italic A), which is unchanged until the owner says
  whether it prints 𝖠 or goes.
- **Letter-locality** (terminology.yml): the accent-locality rule now holds for letters. A letter may name more than
  one object, each in a row scoped to the documents that use it, provided no document uses two; where one must, the
  row without a scope keeps the letter; π, r and R keep one meaning everywhere. The owner, 20:17:39 EST: "yes,
  extend the rule".
- **The course's local definitions** (terminology.yml) either adopt something from the registry or are proposed as
  new rows. The owner, 20:03:23 EST.
- **The registry always wins** (terminology.yml): where a document prints an object differently from the registry,
  the document takes the registry's print; a different print comes only from re-ruling the row for every document.
  The owner, 20:22:56 EST: "registry always wins".

## v11.1.0 — 2026-11-17

**Productivity, globalized:** two new rows, so every document defines the productivity parameters the same way. The
owner, in this session: 18:40:56 EST, "I'm particularly keen on globalizing the definitions of these productivity
technical change parameters."; 18:44:25 EST, "italic Z; start with the productivity rows". MINOR: additions only.
- **`\PtyLab` = Z,** labor-augmenting (Harrod-neutral) productivity, Y = F(K, Z L): italic by rule C, plain because it
  is a normalizer (rule B). It grows by `\PtyGroFac` (roman G). The course has printed it upright, through its own
  definition; its Z turns italic when it drops that definition.
- **`\PtyLev` = A,** total-factor (Hicks-neutral) productivity, Y = A F(K, L); with Cobb-Douglas, A = Z^(1−α).
- **Their logs,** `\lPtyLab` = ℓZ and `\lPtyLev` = ℓA, in `econark-shortcuts.sty`. The course's lower-case `\ptyLev` =
  a, where it means log A, gives way to `\lPtyLev` (no lower case for logs, 2026-11-15).
- Rule B's normalizer clause names `\PtyLab` instead of describing the course's upright Z.

## v11.0.0 — 2026-11-17

The owner's rulings of 2026-11-17 in this session, after a request relayed from the session for the course's
problem-set questions (15:55:31 EST) to free n for net worth. Adopted here at 17:02:11 EST ("merge it now"). MAJOR: five renderings change.
- **Labor is italic l:** `\labor` = l (was ℓ). 16:53:08 EST: "let's change labor to use the regular (computer modern)
  l.  Then we can use \ell for the natural log". TractableBufferStock (ten uses) and NARK's table print l; the leisure
  row's z = 1 − l follows.
- **ℓ is the natural log:** `\logOp` = ℓ (was log), so the 104 log macros print ℓc, ℓ𝒄, ℓ𝑲 (were log c, log 𝒄).
- **The population growth rate is ℓ𝛯,** the log of the factor 𝛯 (was n). 16:38:44 EST: "I want to use \varXi instead
  of \Xi for the growth factor for the population, and '\ell\varXi' for the growth rate (with an explanation for the
  notation when it is first introduced)." The factor has printed 𝛯 since v10.0.0. ξ is untouched.
- **Net worth is sans-serif:** `\netWorth` = 𝗇 and `\NetWorth` = 𝖭 (were s and S). 16:43:09 EST: "Net worth is the
  sans-serif upper and lower case n.  You should NOT attempt to replace all the counting n's, just leave them alone."
  Counting indices stay italic n, raw.

## v10.3.0 — 2026-11-17

**Net worth takes its own macros: `\netWorth` = s and `\NetWorth` = S.** v10.1.0's savings row wrote net worth with
NARK's generic `\sNrm`. The owner, in the Intertemporal Choice book's session, 2026-11-17 09:29:25 EST: "I don't want
to use \sNrm and \SNrm -- I want to use the new net-worth symbols from the registry"; he chose the names there from a
menu, "\netWorth, \NetWorth (Recommended)". The row is now `net-worth` (its gloss keeps his word "savings"), with
`\NetWorth` in a new row, `net-worth-aggregate`; both macros are also in econark-shortcuts.sty, beside `\savRte`.
`\sNrm` and `\SNrm` are generic shortcuts again. Nothing prints differently, and no consumer had taken v10.1.0's
`\sNrm` as net worth (the book and the course's handouts were at v10.0.0), so this is MINOR.

## v10.2.0 — 2026-11-17

Three requests from the owner of 2026-11-16, relayed by the Intertemporal Choice course's session (cc:course-choice).
The owner adopted them in this session on 2026-11-17 at 09:13:50 EST ("One PR, merge when CI green (Recommended)"), choosing there an italic 𝛱 ("Italic 𝛱 (Recommended)") and to include the tool as drafted ("Include it as drafted (Recommended)"). MINOR: one new row; nothing that prints changes. Merged after v10.1.0 (the savings row, #60), which took that number first.
- **Rule B's normalizer clause** (`terminology.yml`): bold marks a level that can be or will be divided by a
  normalizer; a normalizer itself is never bold. Labor-augmenting productivity Z, in k = 𝑲/(Z𝑳), is one; labor 𝑳,
  population 𝑵 and permanent income 𝒑 are levels and stay bold. The owner, 09:37:55 EST: "Variables are boldface only
  when they are levels THAT CAN BE OR WILL BE DIVIDED BY A NORMALIZER.  Z will never be divided by a normalizer.  It
  is, itself, a normalizer." Comments say so beside the level macros, at `\PtyGroFac` (the growth of Z), and in
  `econark-shortcuts-principles.md`. `\ZLvl` is a generic level Z, not productivity.
- **A new row, the probability of updating expectations:** `\UpdatePrb` = 𝛱 (HARK-style name UpdatePrb, as
  BufferStockStickyExp's and HAFiscal's code write it), italic by rule C. It is scoped to documents that write no
  inflation π, as the π convention requires. The owner chose "Registry row, prints Π" (20:02:01 EST).
- **`sst_notebook.py`**, beside `econark-math.yml`, with its guide `sst_notebook.md`: a notebook written with the
  registry's macros (`Name_SST.ipynb` or `.md`) generates the notebook people open, with every macro spelled out, and
  carries a hidden definitions cell so that it renders in Jupyter too. It was written and tested in the session for
  the course's problem-set questions; the owner placed it here ("econ-ark-tools, beside the registry", 20:13:29 EST).

## v10.1.0 — 2026-11-17

**New row: savings, s and S, net worth (assets minus debt).** The owner, in the Intertemporal Choice book's session,
2026-11-17 09:09:57 EST: "Let's revise the registry to allow "S" and "s" for aggregate and individual "savings" as a
measure of assets minus debt (net worth)." It replaces w, which he had chosen at 09:03:24 EST and withdrew because the
wage 𝖶 appears in many of the same equations. `\sNrm` = s for the individual; by rules A and B, `\SNrm` = S for the
aggregate and `\sLvl`, `\SLvl` for the levels, all already defined, without a meaning, in econark-shortcuts.sty.
"Savings" is the stock; "saving" stays the flow, whose rate is sav (`\savRte`). An addition: nothing prints
differently.

## v10.0.0 — 2026-11-15

**The owner's rulings of 2026-11-15 in the Intertemporal Choice course's session (cc:course-choice),** typed or
chosen from menus there between 10:45:09 and 12:07:32 EST, as relayed by that session; his words and times are in
each row's `ruling`. The owner adopted them in this session at 21:41:58 EST ("Adopt; PR, merge when CI green (Recommended)"), and chose there to make Φ and Ω italic too ("Italic, all five (Recommended)") and to print labor and population as bold italic levels ("Bold italic, as levels (Recommended)"). MAJOR: renderings change in every document that loads the shared files,
the papers included, which follow the registry at their next build (the owner, 11:51:29 EST: "Let them follow the
registry").

What prints differently:
- **Levels:** `\aLvl` … `\ZLvl`, `\PermLvlAgg` and `\permLvlInd` are `\boldsymbol{x}` (were
  `\boldsymbol{\mathit{x}}`). In LaTeX the letters change slightly, from bold text italic to bold math italic; in
  KaTeX they become bold (KaTeX 0.16.22 printed the old form unbolded, as the course session found).
- **Capital Greek numbers are italic,** by rule C (italic for a number, upright for a function): `\TranShkAgg` 𝛩,
  `\PermShkAgg` 𝛹 and `\PermShkAll` (bold 𝛹), `\PopnGroFac` and `\PopGroFac` 𝛯, `\prstShkAgg` 𝛷, `\ADElas` 𝛺
  (were upright). The ruling's question named Ξ, Θ and Ψ. HAFiscal prints 𝛺 in its model, parameterization,
  robustness appendix, calibration table and slides.
- **Labor and population are bold italic levels:** `\Labor` is `\LLvl` (was upright L) and `\PopnLvl` is `\NLvl`
  (was bold upright N). The owner, 10:45:09 EST, on labor's roman L: "if it is a quantity it should be italic
  roman"; rule B makes a level bold.
- **Productivity growth takes wage growth's letters:** `\PtyGroFac` = roman G and `\PtyGroRte` = roman g (were
  calligraphic 𝒢 and italic g, v9.0.0), as `\WGroFac` and `\WGroRte`; `\PermGroFacAgg`, its alias, follows. The
  owner, in the course's session at 14:45:52 EST: "Let's just use the same letters for ptyGro and PtyGro that we used
  for wGro and WGro"; asked here at 22:07 EST whether to add it to this release: "I think I've already done this in a
  different session ...". 𝒢 becomes free. NARK's notation table writes `\PtyGroFac`.

New:
- **Logs:** `\logOp` = log (a registry row), and in `econark-shortcuts.sty` a log macro for each letter's
  normalized and level macros, `\l<macro>` = `\logOp<macro>`: `\lcNrm` = log c, `\lcLvl` = log 𝒄, `\lKLvl` = log 𝑲,
  104 names. Switching the print to ln is one line, `\logOp`. Lower case for logs and a separate log return were
  rejected. This replaces the never-implemented sans-serif italic logs (`\CLog`, `\KLog`) that
  `econark-shortcuts-principles.md` described from 2026-03-12.
- **Estimates:** `\Est{x}` = x̂, a row scoped by accent-locality to documents that write no target m̂
  (`\mTrgNrm`).
- **Conventions** (`terminology.yml`): rules A to D for the models' variables (case, weight, shape, macros; rule D's
  reach is the course); where nothing is normalized, the plain macro with the normalizer 1; logs; and exception
  X-B4, under which a Greek letter may name a function, printed bold (`\MPCFunc`, `\chiFunc`, unchanged).

## v9.2.0 — 2026-11-09

**A new row: end-of-period human wealth `\hNrmEnd` = 𝔥**, with 𝔥_t = h_t − 1: human wealth from next period on,
current period's income excluded. The owner, in this session at 10:09:17 EST: "add the \hEnd row and merge it", then
at 10:16:29 EST: "rename it to \hNrmEnd and merge". The macro is also in `econark-shortcuts.sty`, beside `\cEndFunc`
= 𝔠. SolvingMicroDSOPs and TractableBufferStock define the old name `\hEnd` = 𝔥 locally, with this meaning; the old
name is not in the shared files. The row records his earlier words, and his answer on the 2026-07-14 ban on a "local
future-only h", as relayed by the cc_PerfForesightCRRA session. MINOR: an addition, and no existing rendering changes.

## v9.1.0 — 2026-11-05

**A convention: π is inflation** (`terminology.yml`). The owner, in this session at 18:15:19 EST: "It's always bet
to keep \pi as inflation; if you can't figure out why HAFiscal moved inflation off \pi, move HAFiscal back to
inflation as \pi." HAFiscal's HANK appendix had written inflation ϖ since 2026-10-22, to keep it apart from the
paper's transition probabilities π_eu, π_ue and Markov matrix Π. At 19:28:30 EST he chose to return inflation to π
and give those objects new letters ("1. inflation goes back"). HAFiscal's session proposes the letters. MINOR: no
rendering in the shared files changes.

Corrections in the matching block:
- **The `\matchElas` row's ϖ check** said ϖ was used nowhere, but it had not looked at the papers. HAFiscal wrote
  inflation ϖ in the same appendix, which the convention above resolves. BST declares a local `\lomdkPrbmm` = ϖ
  in its Harmenberg appendix, a different document.
- **The formulas** for matches, `\vacFillPrb` and `\jobFindPrb`, and the `\jobFindPrb` notes in the registry and
  the shortcuts, still wrote the elasticity as z. They now write ϖ.

## v9.0.0 — 2026-11-04

**The Intertemporal Choice course's notation, reconciled with the registry.** The owner ruled on the course's
conflicts with the registry on 2026-11-02 and 2026-11-03, in the course's session (cc:course-choice); his words and
times are in each row's `ruling`. That session drafted the rows, and the owner adopted them here on 2026-11-04 at
19:20:49 EST ("adopt them"). MAJOR: six renderings change.
- **Permanent-income growth is sans-serif:** `\PermGroFac` = 𝖦 and `\PermGroRte` = 𝗀 (were calligraphic 𝒢 and
  italic g, 2026-10-21), so 𝖦 = 1 + 𝗀 as 𝖱 = 1 + 𝗋. Everything built on them follows: Þ_𝖦 (`\GPFacRaw`), Þ̊_𝖦,
  ℒÞ̊_𝖦, þ_𝗀 (`\GPRte`), 𝖦̲ (`\PermGroFacAdj`).
- **Productivity growth takes the freed 𝒢 and g:** `\PtyGroFac` = 𝒢, `\PtyGroRte` = g (were sans-serif 𝖦 and 𝗀,
  2026-10-22). Aggregate permanent growth is the same object (HARK's PermGroFacAgg, checked by the HARK session
  on 2026-11-03), so `\PermGroFacAgg` becomes an alias and its script 𝒢 (`\mathscr{G}`) retires.
- **Time preference rate:** `\discRte` and `\DiscRte` = ϑ (were ν), with β = 1/(1+ϑ). A new row.
- **CARA:** `\CARA` = υ (was the word cara, 2026-10-22).
- **Matching elasticity:** `\matchElas` = ϖ (was z, 2026-08-30), so z can be leisure.
- **Population growth rate:** `\PopnGroRte` = n (was ln Ξ, 2026-10-22), in a new row of its own.

New rows: the stochastic discount factor `\SDF` = Ð and its log `\sdf` = ð, the thorn's sibling (M stays
market resources); wage growth `\WGroFac` = G and `\WGroRte` = g (macros the shortcuts already had); the steady
state `\Steady{k}` = k̄ and the golden rule `\GoldRule{k}` = k̿; leisure `\leisure` = z; the investment tax
credit `\itcRte` = χ (1 − χ written out); the saving rate `\savRte` = sav.

**A convention, accent-locality (2026-11-03 19:17:46 EST):** an accent may carry several meanings, each in its own
row with a `scope`, provided no single document (for a book, a page or chapter) uses two of them. The bar is the
first: an upper bound in BST and MoM, the steady state in the course's growth chapters. No tool checks it yet.

Schema: `latex.args` for macros that take arguments (the generators and `check_shortcuts_agree.py` handle them),
and `scope`. The Ð and ð glyphs come from T1 in `econark-shortcuts.sty`, as the thorns do, and the web map writes
them as Unicode. Two corrections to the course's draft: NARK's notation table writes `\CARA`, `\discRte`,
`\popGroRte` and `\PtyGroFac`, so it prints the new glyphs; and the population growth rate gets its own row, as
the ruling ("n, a new registry row") says.

## v8.0.0 — 2026-10-22

**Unemployment incomes are ξ_u and ξ_x (13:59:19).** The owner: "let's use _u and _x everywhere (note: 'x' for
'eXpired' here)". This settles a clash between the schemas' ξ_U, ξ_X and HAFiscal's ξ_{U,b}, ξ_{U,nb}. It
supersedes ξ_U, chosen 2026-10-21. MAJOR: `\IncUnemp`'s rendering changes.
- `\IncUnemp` = ξ_u: the income while unemployed, or, where benefits can expire, the income while they are
  paid. `\IncUnempBen`, HAFiscal's name for it, is an alias.
- New `\IncUnempNoBen` = ξ_x: the income once benefits have expired. The name is HAFiscal's, which already
  wrote it, so the shared definition now takes precedence over HAFiscal's local one.
- The registry's definitions write ξ_u. The dating example becomes ξ_{x,t}.

**The employment state is j (14:00:53).** The owner: "I like j". In the schemas, HAFiscal's design note wrote j
for the employment state, while the schemas wrote z, which is also the matching elasticity `\matchElas`. A new
gloss-only row, `employment-state`, claims j, and `\matchElas`'s note no longer says the schemas share z.

## v7.0.0 — 2026-10-22

**The compensated permanent shocks are power means (13:17:19 to 13:27:14).** The owner: "I want to replace
the decision in which we decided that this object should be replaced (in text) by its meaning.  We need some
shorthand for it, based on accenting or something.  Make some proposals". Of the proposals (an acute, an
under-tilde, a subscript H, a power-mean operator) he chose the power mean (13:22:19). He extended it to the
utility-compensated shock (13:22:38), and chose calligraphic ℳ over 𝕄 (13:27:14), because 𝕄 (`\Mean`) is the BST
paper's population mean. MAJOR: two renderings change.
- New operator `\PowMean` = ℳ, with ℳ_p[x] ≡ (𝔼[x^p])^{1/p}.
- `\InvEPermShkInv` = ℳ₋₁[ψ], the harmonic mean: the growth-compensated permanent shock (𝔼[ψ⁻¹])⁻¹. This
  replaces 08:31:10's written-out form. The BST calibration table's row now reads ℳ₋₁[ψ] ≡ (𝔼[ψ⁻¹])⁻¹ instead
  of an identity.
- `\uInvEuPermShk` = ℳ_{1−ϱ}[ψ], the utility-compensated permanent shock (𝔼[ψ^{1−ϱ}])^{1/(1−ϱ)}. Until now it was a
  double underline on ψ.
- Unchanged: the minimum ψ̲ (`\permShkIndMin`), 𝒢̲ (`\PermGroFacAdj`) and the double-underlined `\PermGroFacuAdj`
  and `\DiscAltuAdj`.
- New registry rows `power-mean` and `u-inv-e-u-perm-shk`.

## v6.0.0 — 2026-10-22

**Risk aversion is ϱ (10:58:30).** The owner, in the econ-ark-tools session: "I think we ought to designate
\CRRA as \varrho not as regular \rho so we can avoid conflicts". MAJOR: `\CRRA` changes rendering, from ρ to
ϱ, in both `econark-shortcuts.sty` and the registry. Every formula built on it follows (Þ = (Rβ)^{1/ϱ},
κ̄ = 1 − ℘^{1/ϱ}Þ_R, q_0 = ϱ). The registry gives plain ρ no meaning, so each paper may use it for its own
persistence or correlation parameters, declared locally. ϱ had no meaning in the shared files. The retired
econtexShortcuts' `\corr` = ϱ (correlation) is used by no paper's source.

Migration: a paper that types `\rho` (or ρ) for risk aversion, instead of `\CRRA`, now prints ρ beside the
shared ϱ until it switches. Today's rulings that move the BST paper and HAFiscal from γ "to ρ" mean to `\CRRA`,
which now prints ϱ. Those rulings are otherwise unchanged: HAFiscal's replacement rates still become ξ_{U,b}
and ξ_{U,nb}, and its Taylor-rule ρ_r still becomes φ_i. Ruling quotations elsewhere in the registry keep the
owner's words as typed.

**The survival-inclusive names follow HARK's (11:00:07, 11:17:23).** The owner: "GPFacLiv < 1 is the correct
version of the GIC-Liv", then "implement your recs". In v5.0.0 `\GPFacLiv` named the ring factor Þ̊_𝒢, but
HARK's GPFacLiv is ℒÞ̊_𝒢. The same name meant two numbers a factor ℒ apart, so a paper writing `\GPFacLiv < 1`
for the GIC-Liv would have printed the growth impatience condition instead. HARK's own patience factors
already include survival: its APFac is (Rfree·DiscFac·LivPrb)^(1/CRRA). So:
- The ring variants take HARK's suffix Eff, as in its DiscFacEff and the registry's `\RfreeEff`:
  - `\DiscFacEff` = β̊ (HARK's DiscFacEff). `\DiscFacLiv` stays in econark-shortcuts.sty as an alias, since
    the BST paper writes it.
  - `\APFacEff` = Þ̊ (HARK's APFac).
  - `\RPFacEff` = Þ̊_R (HARK's RPFac, and PatFac in two of its solvers).
  - `\GPFacEff` = Þ̊_𝒢 (HARK's GPFacRaw).
- `\GPFacLiv` = ℒÞ̊_𝒢, HARK's GPFacLiv, in a new row, `patience-growth-mortality-adj`. The GIC-Liv is
  `\GPFacLiv < 1`.
- `\APFacLiv` and `\RPFacLiv`, new in v5.0.0 and used by no paper, are retired.
- The survival-free rows (`\APFac`, `\RPFac`, `\GPFacRaw`, `\GPFacMod`) record in a `hark-python` dialect
  that HARK's same-named variable is the Eff form. HARK's GPFacMod is `\GPFacEff\EPermShkInv`.
- Row keys are unchanged.

## v5.0.0 — 2026-10-22

The owner's rulings of 2026-10-22, given in the econ-ark-tools session between 07:17 and 08:39 EDT
(times are of his answers), after a survey of every paper against v4.0.0. MAJOR: renderings change and
rows are removed. Both `econark-shortcuts.sty` and the registry change, and every name in both prints the
same (61 names, `tests/check_shortcuts_agree.py`).

**The single source (07:17:41: "Step 1 only").** `econark-shortcuts.sty` stays hand-edited; its copies are
generated. New `gen/gen_shortcuts.py` writes `econark-math.yml` (a KaTeX-safe MyST map of all 421 shared
macros) and `../markdown/econark-shortcuts.md` (the mirror BufferStockTheory-make reads, hand-edited and 91
macros behind until now). `check_sync` covers both; `check_shortcuts_agree.py` is new.

**Survival (07:22:54, 07:27:11).** "There should be two variants of \beta and \LivPrb, with and without an
accent. The variant without the accent should not incorporate the survival probability; the one with it
should." The accent is the ring, used nowhere before: `\DiscFacLiv` = β̊ = βℒ (was β̲); new `\APFacLiv` =
Þ̊, `\RPFacLiv` = Þ̊_R (HARK's PatFac), `\GPFacLiv` = Þ̊_𝒢. `\RfreeEff` (Blanchard, R/ℒ) is R̊ (08:13:40);
`\RBoro` keeps R̄.

**Probabilities (07:31:41).** ℘ (`\pZero`) is the probability of unemployment, HARK's UnempPrb, whatever ξ_U;
the row's key is now `unemployment-prob`. `\pWorst` maps to HARK's WorstIncPrb.

**Letters.**
- ζ stays with the leisure share (`\leiShare`); the Pareto (tail) exponent is ε, `\paretoExp` (07:35:28).
  `\unins` leaves the shared file for TractableBufferStock, which writes it λ (08:25:26, 08:26:39).
- Population growth: factor Ξ, rate ln Ξ (`\PopnGroRte`, `\popGroRte`); `\TranShkAll` retired (07:35:28).
- Productivity growth: sans-serif 𝖦 and 𝗀 (07:44:34). The script g printed nothing in PDF and KaTeX;
  `check_katex`'s only waiver goes.
- Θ is the aggregate of θ: `\TranShkAgg` canonical, `\TranShkEmp` its alias (08:06:54).
- α is the capital share; CARA is the word `\mathrm{cara}` (07:57:56, 08:18:06).
- ℓ is labor and φ the log equity premium; `\livPrb` and `\prstShk`/`\prstShkInd`, used by no paper,
  are retired (08:15:54). `\TaxAmt` is retired: T is only the terminal date (08:33:44).
- ψ̲ is ψ's minimum; `\InvEPermShkInv` is written out, (𝔼[ψ⁻¹])⁻¹ (08:15:54, 08:31:10).
- `\GPFacMod` takes BST's product form Þ_𝒢𝔼[ψ⁻¹] (08:00:19).
- ∇ for the spread of discount factors, `\DiscFacSprd` (08:33:44).

**Registry scope (08:36:22, 08:39:09).** Powerlaw-only definitions leave the registry for the powerlaw pages:
`\qtilde`, `\etaL`, `\etaR`, `\bufAdj`, `\bufAdjFunc`, `\wbarMax`, `\trvTime`, and the gap. Precautionary
saving stays a shared object without the powerlaw draft's x; its symbol is to be chosen, so the row has
no macro (and `\psavFunc`, `\psavNow`, `\psavNxt` go).

**Conventions (07:47:23; terminology.yml).** A time index joins an existing subscript, last (Þ_{R,t}); a paper
may give a claimed letter only to an object the shared files do not cover; the ring marks
survival-inclusive symbols; r and R name only returns (ruling of 2026-07-19, now recorded). Human wealth
includes this period's income (08:00:19); HARK's hNrm, BoroCnstNat and PermShk are declared code dialects.

**Rows added for shared objects** the registry had left to the shortcuts: `\Rfree`, `\DiscFac`, `\MPC`,
`\Ex`, `\EPermShkInv`, plus the rows above. `\RPFac` is now written through `\Rfree`, `\prdNxt` through
`\prdt`. HARK names: `mNrmTrg`, `mNrmStE`.

**Mechanical.** `econark-shortcuts.sty` declares itself (`\ProvidesPackage`) and what it needs; its thorns
work in any font encoding; `\shr` is defined (`\ShrBar` used it undefined); `\muFuncInv` is the inverse of
MARGINAL utility (it was drawn the same as `\uFuncInv`); `\cnstr` goes through `\ARKcommandParam`. TeX finds
`econark-notation.sty` through a symlink in `texmf-local/tex/latex/`. `@resources-update-from-remote.sh`: a
dry run no longer changes permissions, and the vendored copy is executable.

## v4.0.0 — 2026-10-21

- **MAJOR — econark-shortcuts and the registry agree on every shared name.** Owner, in an
  earlier econ-ark-tools session at about 16:48 EDT: "OK, implement your recs" (branch
  `notation-patience-factor-forms`, commit b23e5668, never merged); then, in this session at
  22:40:21 EDT: "I want to reconcile and merge all the branches on which we have been trying
  already to reconcile notation". This re-applies that branch on top of v3.0.0.
  - `\RPFac`, `\GPFacRaw`, `\GPFacMod`: econark-shortcuts writes the subscript forms
    `\APFac_{\Rfree}`, `\APFac_{\PermGroFac}`, `\APFac_{\PermGroFacAdj}`, not the ratios
    Þ/R, Þ/𝒢 that define them. `\GPFac` is now `\GPFacRaw`, not a separate copy.
  - The registry's `\RPFac` takes the sans-serif R of `\Rfree` (`\APFac_{\mathsf{R}}`; it was an
    italic R), and `\GPFacRaw` is `\APFac_{\PermGroFac}`.
  - `\RNrmByG`, `\RNrmByGRnd`: calligraphic `\mathcal{R}` in econark-shortcuts (was
    `\mathscr{R}`), as in the registry and shortcuts' own `\Rnorm`.
  - In print, documents that load econark-shortcuts change: the BST paper's 342 `\RPFac` and
    187 `\GPFacRaw` read Þ_R and Þ_𝒢, not Þ/R and Þ/𝒢, and its 77 `\RNrmByG` turn
    calligraphic. `BufferStockTheory.tex:76-89` records the coauthor (AS) objecting to a stacked
    `\frac` and accepting the inline ratio Þ/R; he has not seen the subscript forms, so this is a
    new change to his paper.

## v3.0.0 — 2026-10-21

- **MAJOR — the return region's upper edge is ō, not ζ** (owner: "OK, o-bar sounds great
  implement that", 22:07:59 EDT). The `return-region` row now has a macro, `\wbarMax` = `\bar{o}`:
  ō = C₀/(1 − Þ_𝒢), the fixed point of o ↦ Þ_𝒢 o + C₀, which anchors the travel time
  n(o) = ln(o/ō)/(−þ_g). o is the object's own letter (total wealth) and the bar is the registry's
  mark for an upper bound (κ̄, h̄, ḡ). This ends the registry's one remaining overlap with
  econark-shortcuts (ζ is its `\leiShare` and `\unins`) and leaves ζ to the powerlaw draft's ζ*,
  the Pareto exponent, for which ζ is the literature's letter. The draft's ζ is recorded as a NOT
  SANCTIONED `powerlaw-pages` dialect.
- The same row wrote the powerlaw pages' θ for the transitory shock: its gloss now says ξ has
  bounded support, and C₀'s θ_max is ξ̄ (`\tranShkMax`).

## v2.1.1 — 2026-10-21

- **econark-shortcuts' `\APFac` bolds the thorn once** (owner: "yes, it should be a single \textbf
  not double"). It was `\text{\pmb{\Thorn}}`, and with BufferStockTheory's `\Thorn` = `\pmb{\TH}`
  (and v2.1.0's copy of it here) the thorn was bolded twice and looked smeared. Now `\Thorn` is
  the plain glyph `\text{\TH}` and `\APFac` is `\textbf{\Thorn}`, the registry's rendering, so
  `\APFac` leaves the README's list of macros that render differently. BST's
  `\providecommand{\Thorn}{\pmb{\TH}}` (local.sty, the slides) becomes a no-op whichever loads
  first, since shortcuts' `\ARKcommand` overwrites; its tikz `\Pat` = `\textbf{\Thorn}` is
  single-bold too. `\RPFac` and `\GPFacRaw` keep their ratio forms.

## v2.1.0 — 2026-10-21

Requested by the buffer-stock schemas' session (llorracc/sce-wg-1-dev), item 5 of its notation
batch; the owner approved the batch there: "all five as written" (20:43:30 EDT).

- **Rows for the schemas' symbols (MINOR).** θ, the employed draw (`\tranShkEmp`); ξ_U, income
  while unemployed (`\IncUnemp`, python `IncUnemp`); the minima ξ̲, θ̲, ψ̲ (`\tranShkMin`,
  `\tranShkEmpMin`, `\permShkIndMin`); the borrowing constraints a̲_Art, a̲_Nat and the one in force,
  a̲ (`\BoroCnstArt`, `\BoroCnstNat`, `\aMin`); the lowest market resources m̲ (`\mNrmMin`); survival
  ℒ (`\LivPrb`); and the probability of the worst income, p_worst (`\pWorst`). Seven reuse
  econark-shortcuts' macros with the same rendering; `\BoroCnstArt`, `\BoroCnstNat`, `\pWorst` and
  `\mNrmMin` are new, named for HARK where HARK has a name.
- **`\IncUnemp` is ξ_U in econark-shortcuts.sty**, not μ, which is this registry's log excess
  resources. Owner, in the sce-wg-1-dev session: "fix \IncUnemp's erroneous expansion" (19:59:01
  EDT), after choosing ξ_U there at 19:25.
- **econark-shortcuts.sty defines `\Thorn` and `\thorn`** (owner: "yes", 2026-10-21, to adding
  the definition). Its `\APFac` and its rates `\APRte`, `\RPRte`, `\GPRte` used them without
  defining them, so a document that loaded the file without its own definitions failed. `\Thorn`
  is BufferStockTheory's `\pmb{\TH}` (in `\text`), so BST's output does not change; `\thorn` is a
  plain `\th`. Both need T1 encoding, as the registry's `\text{Þ}` does.
- **`mpc-min`'s define is κ̲ = max(0, 1 − Þ_R)**, so it covers a failing RIC, where the limiting
  MPC is 0. The schemas write R(1 − κ̲) for min(Þ, R), which needs that reading.
- **A `plain` field beside `unicode`**, for terminals and code where a combining underline
  misdraws: `κ_min`, `h_min` and every new underlined row. NOTATION.md's table gains a Plain column.

## v2.0.0 — 2026-10-21

- **MAJOR — the patience factors are bold (owner ruling, 2026-10-21):** "yes, factor rows
  should change to bold". `\APFac` = `\textbf{Þ}`, `\RPFac` = `\textbf{Þ}_{R}`,
  `\GPFacRaw` = `\textbf{Þ}_{\PermGroFac}`; they were plain `\text{Þ}`. This brings the
  registry into line with the owner's standing rule of 2026-10-04: a factor, a number compared
  with 1, takes a bold capital thorn; a rate, its log, a small thorn (`\thorn`, unchanged). The
  registry had contradicted that rule while nothing recorded the question as open.
  econark-shortcuts' `\APFac` was already bold, by `\pmb`. Unicode has no bold thorn, so the
  `unicode` and `define` fields still write Þ.
- **The powerlaw draft takes its notation from `@resources` (owner ruling, 2026-10-21):** "the
  powerlaw work needs to use the same @resources/econ-ark-tools approach as the other papers;
  that way it does not have many things to define, except mathematical objects absent from the
  other wor[k]". Its pages define about 60 macros in their own `myst.yml`; they are to take the
  shared ones from `@resources/` and define only objects absent from the other papers. The
  `powerlaw-pages` dialect entries (Γ for the growth factor, θ for the transitory shock, plain Þ
  for the factors) are now marked NOT SANCTIONED: they record what the pages' own macros still
  write, until they switch. Taking the shared macros settles the transitory shock's direction,
  which ruling 4 had left open (ξ, not θ), and the excess-resources unification, which had been
  "candidate, NOT ruled" (m̈, `\mNrmEx`, not mᵉ); the constraint-end exponent's definition here
  now writes m̈. The `bst-paper` (γ for ρ) and `hark-python` (h − 1) dialects are not the
  powerlaw draft and are unchanged.

## v1.0.0 — 2026-07-16

Owner rulings from the powerlaw editorial pass (reactions round, 2026-07-16):

- **MAJOR — `precautionary-saving` re-ruled:** `\pcsNrm`/'s' → **`\psav`/'x'**
  ("the eXtra saving induced by precaution"); replaces BOTH former symbols
  s(m) and g(w̄) — one object, one symbol, the coordinate shows in the argument.
- `\GPRte` (þ_g = ln Þ_Γ, NEGATIVE under GIC) adopted corpus-wide; the missing
  lowercase `\thorn` glyph is provisioned (`\text{þ}`, KaTeX/LaTeX-safe); the
  powerlaw corpus' positive alias Λ := ln(1/Þ_Γ) is RETIRED (Λ = −þ_g).
- `\trvTime` (n(w̄), the log-clock travel time) frees T for the terminal date.
  Ruled τ on 2026-07-16; changed to n on 2026-10-21 (below).
- `\etaL`/`\etaR` (η_L, η_R) replace the Lemma-5.1 remainders r_L/r_R.
- `\KimPrem` (J) names the Kimball precautionary premium.
- Time-pair convention: bare symbol = current period; `*Nxt` macros render
  `_{t+1}` (`\cNrmNxt`, `\mNrmNxt`, `\aNrmNxt`, `\wbarNxt`, `\psavNxt`,
  `\tranShkNxt`, `\permShkNxt`, via `\prdNxt`); flip the corpus back to
  primes by renewing only the `*Nxt` macros.

- **Merged with v0.6.0 on 2026-10-21.** Version order is not ruling order: these rulings
  date from July, the v0.3.0–v0.6.0 rulings from August, and v1.0.0 is numbered after them
  because it merges after them. The q_∞/q_0 subscripts in the KPP / q-subscripts / kapital
  amendment had already reached master as v0.2.0 (#37), so the `\qHi`/`\qLo` rows keep
  v0.2.0's wording.
- **`period-now` row added (2026-10-21): `\prdt` = t.** `\Now` expands to `_{\prdt}`, but
  `\prdt` was defined only in `econark-shortcuts.sty`, so `\Now` and every `*Now` macro were
  undefined with `econark-notation.sty` loaded alone and on every MyST/KaTeX page using
  `notation-math.yml` (KaTeX 0.16.11: 8 of 54 macros failed; all 65 render now).
- **`\trvTime` = n, not τ (owner ruling, 2026-10-21).** τ is econark-shortcuts' `\TaxRte` /
  `\tax` and HAFiscal's tax rate; the July case for reusing it (disjoint corpora) ended when
  HAFiscal took its notation from this registry. n is free in both specs and stays italic,
  since it names only a function. BufferStockTheory also writes n for the periods before T
  (`\cFunc_{T-n}`), an overlap accepted with the ruling.
- **Total wealth is o, not w̄ (owner ruling, 2026-10-21):** "I've reconsidered and think total
  wealth (human + nonhuman) should be just the roman letter o, not \omicron." That reverses his
  omicron ruling of minutes earlier. `\wbar` keeps its name and now expands to `o`;
  `\wbarNow`/`\wbarNxt` follow. Every gloss and formula that wrote w̄ now writes o.
- **`\tranShkAll` and `\tranShkInd` are one shock (owner ruling, 2026-10-21):** "identical,
  not distinct". econark-shortcuts.sty now defines `\tranShkAll` as `\tranShkInd` (it was
  bold ξ), and marks ξ for population growth (`\PopnGroRte`, `\popGroRte`) DEPRECATED, with
  no replacement ruled yet.
- **The growth factor is 𝒢 and its rate g ≈ ln 𝒢 (owner rulings, 2026-10-21).** "The registry
  defines g = ln Γ": "It shouldn't do that; at best it should be either g \approx ln G or \gamma
  \approx ln \Gamma." He chose the first: the rate keeps g, as in econark-shortcuts and the BST
  paper, and the factor becomes their calligraphic 𝒢, not Γ (Roman G is shortcuts' productivity
  growth factor). γ was passed over because both published papers write it for risk aversion.
  The relation is approximate because the rate is arithmetic: 𝒢 = 1 + g, as R = 1 + r.
  `\GPFacRaw` is now Þ_𝒢, and every formula that wrote Γ writes 𝒢; Γ stays as the powerlaw
  pages' declared dialect.
- **`\tranShkNxt` is ξ_{t+1}, not θ_{t+1}.** #38 had carried the powerlaw pages' θ into the base
  form; θ is econark-shortcuts' employed-state shock, and the shock is ξ.

**Amended in-PR 2026-07-17 (ruling 9 v2 — guise + the \Now/\Nxt dating layer):**
- **`\Now`/`\Nxt` suffix macros** (owner-proposed): the dialect flip point is the
  two suffix definitions; `\*Now`/`\*Nxt` families defined THROUGH them (the old
  per-macro `_{\prdNxt}` hardcoding removed — flip was seven edits, now two).
  Verified trap warnings recorded: `\Now` must be `'{}'` in the prime dialect
  (never the empty string — mystmd drops empty macros) and `\Nxt` the literal
  apostrophe (never `'^{\prime}'` — double superscript on `\cNrmNxt^{-\rho}`).
- **Guise convention** (ruling 9 v2): values italic (bare letters = `*Nrm`),
  functions upright (`*Func`, matching econark-shortcuts `\cFunc = \mathrm{c}`);
  Greek carve-out; primes = differentiation only. New first-class rows:
  `consumption-function`, `utility-function`, `precautionary-saving-function`,
  `buffer-adjustment-function`, `guise-convention`, the `*-now` family, and the
  previously missing `bank-balances-next`.
- **buffer-adjustment ruling corrected**: the buffer stock is END-OF-PERIOD
  ASSETS `a` (a level, not a wealth-cushion deviation; target `â = m̂ − c(m̂)`);
  "financing" retired as x's narrative name (owner, 2026-07-17).
- **`\wbarFunc` + w̄-is-a-function caution (owner, 2026-07-17):** bars tempt a
  constant/mean reading; w̄(m) := b + h = m − 1 + h is a function of the state
  (the bar is MoM's optimist mark). New row `wealth-total-pf-function`
  (`\wbarFunc` = `\bar{\mathrm{w}}`, guise convention); `wealth-total-pf` gloss
  and define now function-explicit.
- **The gap g revived + prohibitions (owner, 2026-07-17 PM):** the Q4 s/g→x
  merger PARTIALLY REVERTED — x takes the state m only (`\psavFunc(m)`); the
  w̄-coordinate function is again the gap `g(w̄) := κ̲w̄ − c(m(w̄))`, a bare
  italic letter (new `gap` row), with g(w̄(m)) = x(m). `\wbarFunc` retired
  same-PR (w̄(m) stays italic-explicit). `guise-convention` key renamed
  `function-vs-quantity-convention` and de-jargoned. NEW BANS in
  terminology.yml: `\mathfrak{b}` (write RβΓ^{−ρ} / Þ_Γ^ρ) and the
  "dual-guise" coinage.
- **KPP restored + q-subscripts + kapital (owner, 2026-07-17 evening):** J's
  textual name is again the Kimball Precautionary Premium (KPP) — a scoped
  exception to the premium ban ("the adjustment" survives only for the signed
  buffer-stock-motion concept). Display exponents q↑/q↓ → `q_∞`/`q_0`
  (subscript ruling; `\qHi`/`\qLo` expansions updated; HARK `q_star` API
  unchanged; frozen figures may carry arrows — bridge declared). New
  `kapital-now`/`kapital-next` rows (BST's k_{t+1} = a_t). MoM
  "optimist/pessimist" language retired from the powerlaw corpus.

## v0.6.0 — 2026-08-30

- **The matching block's five parameters (owner rulings, 2026-08-30):** four
  words and one letter. `\matchEff` = eff (was χ), `\vacFillPrb` = fill (was φ),
  `\jobFindPrb` = find (was η), `\tightness` = tgt (was Θ), and `\matchElas` =
  `z` (was α). The elasticity keeps a single letter because it is an exponent,
  where a word crowds (e^{els}, tgt^{1−els}); `\mathrm{els}`, `\varkappa`,
  `\upsilon` and `\iota` were each rejected before z, which is unclaimed in both
  registry lineages.
- **`ad-elasticity` row added (2026-10-21)** for `\ADElas` = Ω, ruled in
  v0.5.0 but recorded then only in `econark-shortcuts.sty`, so the registry
  showed Ω as free.
- **Corrections to the SAM rows (2026-10-21):** the matching formulas write the
  exponent as z, not the rejected els; the separation rate's law of motion adds
  filled vacancies, `fill_t · v_t` (it read `jobFind · v_t`); the tightness key
  is `labor-market-tightness` (American spelling; no released version carried
  the old key).

## v0.5.0 — 2026-08-30

- **Words for the search-and-matching block (owner rulings, 2026-08-30).**
  Convention (1): the SAM model's own quantities are upright words. Convention
  (2), a fallback no current parameter uses: a SAM parameter with a genuine claim
  on a taken Greek letter takes a tilde. `\sepRte` = sep, `\vacCost` = cst (not κ,
  the MPC), `\ADElas` = Ω (a capital, because the AD elasticity governs an
  economy-wide externality).
- **`\fDist` = `\mathrm{f}`** in `econark-shortcuts.sty`: the density is a
  function, and `\mathcal{f}` rendered as a plain f in KaTeX.
- **KaTeX font gate:** `tests/check_katex.py` rejects a lowercase argument to
  KaTeX's uppercase-only fonts (`\mathcal`, `\mathscr`, `\mathbb`), which KaTeX
  silently renders as ordinary italic. `\PtyGroRte` = `\mathscr{g}` is waived
  pending a ruling on its pair.

## v0.4.0 — 2026-08-30

- **`\splurge` = ℷ (gimel)** (owner ruling, 2026-08-30): HAFiscal's paper wrote
  the splurge as ς, which is NARK's `\riskyshare`; ς stays with the risky share.

## v0.3.0 — 2026-08-30

- **`weight` row: `\weight` = ω** (owner ruling, 2026-08-30). Not a new
  assignment: `econark-shortcuts.sty` already defined it, and the registry's
  silence led a downstream consumer to believe ω was free.

## v0.2.0 — 2026-07-16

- **Exponent notation (owner ruling, 2026-07-16):** the two decay exponents move
  from arrows to subscript-limit notation — `\qHi` = `q_{\infty}` (high-wealth,
  m→∞) and `\qLo` = `q_{0}` (constraint end, mᵉ→0). This **supersedes** the
  2026-07-14 arrow forms `q↑`/`q↓` (kept as aliases). Rationale: name each
  exponent by the limit it governs and avoid the vector-notation reading of
  arrow accents. **Macro names `\qHi`/`\qLo` are unchanged**, so downstream prose
  that uses the macros needs no edits — only each consumer's vendored
  `@resources` (regenerated `notation-math.yml`, `econark-notation.sty`, …) is
  refreshed via `@resources-update-from-remote.sh`.

## v0.1.0 — 2026-07-14

Initial registry. Seeded from the 2026-07-13/14 notation & terminology rulings
of the powerlaw-decay / BufferStockTheory / MethodOfModeration thread (owner
feedback, verbatim provenance in each `ruling:` field).

- **Registry created** at `econ-ark-tools/@resources/notation/`: schema +
  `notation.yml` (25 symbols) + `terminology.yml` (3 banned, 1 defined, 3
  conventions) + four generators + `tests/check_sync.py` + governance docs.
- **Exponent notation (owner ruling, 2026-07-14):** the two decay exponents are
  written with arrows — `\qHi` = `q{\uparrow}` (high-wealth) and `\qLo` =
  `q{\downarrow}` (constraint-end). This **supersedes** the earlier `q*`
  (`\qstar`) / `q°` (`\qcirc`) notation; both are recorded as aliases. Semantic
  keys renamed to name the object: `high-wealth-exponent`,
  `constraint-end-exponent`, `compensation-exponent` (was `q-star`/`q-circ`/
  `q-tilde`). PROVEN `q↓ = ρ` (2026-07-13 constraint-end theorem).
- **`*Lvl` drift fix (owner ruling 2):** the single-letter `\aLvl … \zLvl`,
  `\ALvl … \ZLvl` family in `@resources/markdown/econark-shortcuts.md` fixed to
  `\boldsymbol{\mathit{x}}` (matching the `.sty`) with the stray trailing brace
  removed (51 macros; `\lLvl` was absent from the mirror). See
  `DRIFT-AUDIT-2026-07.md`.
- **Declared MIGRATION-PENDING dialects** (single-dialect ruling 4; all
  owner-gated): HARK `hNrm` = h − 1 (semantic); BST-paper γ/𝒢 vs registry ρ/Γ;
  powerlaw θ vs registry ξ for the atom-inclusive transitory shock.
- **Recorded aliases** mapping the powerlaw pages' macro names to the registry:
  `\Thorn`/`\ThornR`/`\ThornG`/`\kap`/`\Rcal`/`\qstar` → `\APFac`/`\RPFac`/
  `\GPFacRaw`/`\MPCmin`/`\RNrmByG`/`\qHi`.

Gates at seed time: G0-1 (check_sync + idempotent) PASS; G0-2 (LaTeX no-clash)
structurally PASS (all `\providecommand`; compile fixture committed — no TeX
engine in the build environment); G0-3 (`.md` `*Lvl` clean) PASS; G0-4
(KaTeX/MyST `--strict` render of every macro) PASS; G0-5 (lint catches planted
bans, passes clean, honors waivers) PASS.
