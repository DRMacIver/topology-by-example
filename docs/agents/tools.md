# Tools

Part of the agent guide; start at [`AGENTS.md`](../../AGENTS.md). Read this before using or changing the scripts in `tools/` or the exploratory tools (`enumerate`, `frontier`, `remaining`).

## Scripts in `tools/`

Standalone PEP 723 scripts in `tools/`, run with `uv run tools/<script>.py`:

- `solution_witness_search.py --all-pairs --deeper 90 --exclude-ids FILE` checks every ordered
  pair of profiles (including self-pairs) under sum, product and wedge, and every
  implemented unary operator on each profile. The fingerprint contains signed property facts and
  side conditions. The second layer extends selected intermediates only. `--probe-instances`
  uses the built Lean library to fill missing nonempty and nontrivial instances in memory.
  With `--check-signatures`, Lean also checks each mined auxiliary lemma at its proposed canonical
  type, allowing unqualified type names that would otherwise be skipped.
  `near_misses` lists one or two unknown facts that would suffice for one or more targets.
  `independence_leads` identifies named cells with opposite verified branches. For each such
  lead, check a forcing certificate and the exact equivalence in Lean. Neither output establishes
  a catalogue resolution by itself. The exclusions file has one pending problem ID per line.
- `theory_pipeline.py update --strict --audit` builds the [theory engine](../theory-pipeline.md)
  snapshot, including unrecorded proofs, signed answers, study constructions and conditional
  counterexamples. Query it with `theory_guide.py --problem TBE-OP-5013`,
  `--answer '~TBE-OP-5003'`, `--rank conjectures`, `--rank obligations` or `--rank hubs`.
  `gen_problem_links.py` refreshes the published graph after a strict update.
- `problem_implications.py --verify --exclude-file FILE` compares Type A literature statements,
  checking candidate implications, incompatible pairs and exhaustive alternatives in Lean.
  It tries recorded solution declarations with the required polarity. Use `--verify --lean` for
  the checked Lean examples. With no verification flag it reports syntactic candidates only.
- `literature_index.py find --query 'property,~other property' [--text TERM]
  [--source ID] [--direct] [--format json]`: retrieve unformalised textbook
  reference leads across all π-Base properties. `check --complete` validates
  records and the declared screening scope; `stats` and `coverage` report the
  index. See [the index guide](../../notes/literature-index/README.md). This
  tool never changes canonical knowledge or proves a study classification.
- `reference_index.py`: builds and searches the [reference index](../../notes/reference-index/README.md) of the
  whole reference collection (`scan`, `extract`, `plan` prepare work under `work/reference-index/`;
  `check-ident`, `check-chunk`, `check-source` validate the indexing agents' outputs; `outline`, `assemble`,
  `check`; `find --text TERMS [--kind K] [--source ID]` and `stats` search it; `path ID` prints the local
  copy of a source from the untracked id-to-file map `references/SOURCES.json`).
- `chart_images_2e.py [--pdf PATH]`: reads the `steen-seebach-2e` PDF (default path in the
  script; see `work/refs/FILES.md`). `prepare` extracts and deskews the chart pages,
  fits cell grids and cuts strips into `work/<source>/charts/` (needs
  poppler's `pdfimages`). `crop <chart> <space> <property>` crops one cell
  with context for re-examination. `classify` produces the template-matching
  reading.
- `assemble_charts.py [--source ID] [--check]` (default `steen-seebach-2e`):
  deterministically rebuilds `data/sources/<ID>/charts/*.csv` from
  `transcription/`. `--check` only verifies that they are up to date (the
  test suite runs it for every source with `transcription/`).
- `import_pibase.py [--clone work/pi-base/data] [--out data/sources/pi-base]
  [--import-date D] [--check]`: deterministically converts a local clone of
  `pi-base/data` (at its checked-out commit) into the `pi-base` layer. It only
  parses the clone and never executes anything from it. Refresh procedure:
  `data/sources/pi-base/README.md`.
- `gen_mathlib_crosswalk_check.py [--check]` and `gen_content_check.py [--check]`: generate
  (or verify) the Lean checks of the Mathlib crosswalk and of `content/` (see `data.md` and `content.md`).
- `lean_cache.py seed | build | status | prune | clean`: warm Lean builds across git worktrees.
  `seed` clones the `lean/.lake` of the closest compatible checkout into a worktree without one;
  `build` runs `lake build --wfail` through Lake's shared local artifact cache and publishes our
  modules to it only when that build passed (`lean.md`, "Warm builds in a new worktree").
  `lean_build_profile.py` (cold build and module profiles) and `prune_lean_cache.py` (CI's removal
  of artifacts whose source is gone) are described in `lean.md`.
- `new_space.py <id> --name "…" [--pibase S…] [--book N] [--lean-type "…"] [--construction "op(a, b)"]`,
  then `new_space.py <id> --check` and `--promote`: prepare a new space in `staging/spaces/<id>/` (outside
  `content/`, so the shared check passes meanwhile) with a Lean stub in `lean/TopologyByExample/Wip/`, check it
  on a copy of `content/`, and `git mv` it into `content/spaces/` when complete (`topology_by_example.staging`;
  workflow in `content/README.md`, "Adding a space"). `--family F --hypothesis c,d --witness X=… --example "…"` scaffolds a
  member of a family; `<id> --new-family --name "…"` a new family in `staging/families/<id>/`, which moves into
  `content/families/` with its first member.

## Enumeration and frontier tooling (exploratory)

`python -m topology_by_example.enumerate` projects pi-Base's theory onto a property set with a
SAT solver (dependency `python-sat`): which of the 2^n rows are consistent, a minimal clause set
with pi-Base citations, witnesses from pi-Base, open rows, and a sum/Horn analysis (AND-closure,
base rows). `--preset S1|A|A+|B|B+|C|C+|D|D-|E-<chart>` or `--properties P28,P27,...`;
`--summary` (table over presets), `--lattice` (sum structure only), `--count` (exact model
counts, via `topology_by_example.modelcount`, a small #SAT counter), `--format json`, `-o FILE`.
Outputs go under `work/enumerate/` (gitignored). Its sum/product preservation rules and its
Mathlib-space tiers are **unverified heuristics**; only `content/` is canonical (the slice check
cross-checks against the projection).

`python -m topology_by_example.frontier` maps what `content/` leaves unsettled, to choose what to import or
prove next. It enumerates, exactly up to `--max-size` literals (default 5), every **minimal unresolved
combination** of property values: consistent with the content's implication theorems (a SAT check over all
properties, main and secondary, side conditions as variables; status at least `--status`, default `lean`;
axioms only those `--assume`d, so ZFC by default) but realised by no known space, while every smaller
sub-combination is. Known spaces are the content's spaces and their closure under the recorded operators,
evaluated by the content's own derivation and kept only when not dominated (`--max-depth`, default to the
fixpoint; `--jobs N` worker processes). Each combination is annotated with the open problem or open cell that
asks it, whether π-Base's theorems refute it, which π-Base spaces and book examples have it (marking ours),
and whether it is witnessed under one more axiom through an independent value. The text report gives counts
by size and category (problem, pibase-theorem, source-space, under-axiom, residue), the spaces and π-Base
theorems to import ranked by how many combinations they settle (with a greedy cover), the residue (settled by
no source and asked by no problem: candidates for new open problems) and every combination; `--format json|csv`
gives the full lists. Construction candidates are streamed in the same size/text order as
the exhaustive list, so a node cap no longer requires allocating and sorting every
binary pair first. The number of pairs evaluated can still be quadratic.
Options: `--study ID` or `--properties p,q,...` (default: the main properties), `--also`,
`--no-sources`, `--top N`, `-o FILE`. Outputs go under `work/frontier/` (gitignored). Tests:
`tests/test_frontier.py` (synthetic content, plus a small run on the real data). It does not scale to 44
properties by brute force (its enumeration over 88 literals to size 6 grows about 60-fold, its construction
closure quadratically in spaces): run it per study or property group (`--study`, `--properties`).

`python -m topology_by_example.remaining` is the worklist for adding a space and the grid phase's progress
report. For a space of `content/`, a staged one (`staging/spaces/<id>/`, loaded on top by
`content.load_staged_spaces`), or one not yet anywhere (`--pibase S…`, `--book N`, `--construction "op(a, b)"`;
`--assume p,~q` adds proposed values): the derived row with status; per main property the sources' values
(π-Base asserted or deduced, with the last theorem, its premises and the whole chain; the book's merged mark, through
the properties' cross-ids; "no π-Base property"/"no book column" where there is none), disagreements, and the
*prediction* where they agree; predicted values our theorems refute; a **greedy** suggested set of values (main or
secondary) from which our theorems (status at least `--status`, default `lean`) derive every predicted value; the
**necessarily direct** cells (no other predicted value gives them) and, among them, the theory gaps (π-Base deduces
them; the π-Base theorems none of ours cites, and the π-Base properties outside our vocabulary it starts from); what
a construction's transfer theorems give. New spaces are assumed `nonempty` (`--conditions`). `--all` reports every
content and staged space and every source space not yet ours (π-Base spaces, and book examples with no π-Base
counterpart); `--gaps [--properties p,P000022]` ranks the π-Base theorems inside our vocabulary (plus named π-Base
properties) by how many necessarily direct cells each alone would make derivable, lists those outside it that
π-Base's deductions use, and the single-property implications π-Base gives and our theorems do not refute
the negation of (printed with a caution: π-Base may bundle differently). For a member of a family it states the
hypothesis its row holds under and marks the values inherited from the family (`family value <family>/<id>`); staged
members and staged families (`staging/families/`) are loaded too. A source space not yet ours that the crosswalk
lists among the instances of a book example one of our members carries (`remaining.family_instance`) is flagged as
an instance of that family, with the members' hypotheses: if it satisfies one, that member's row covers it (once
the comparison agrees, add its id to the member's `cross_ids.pi-base` list; it then counts as imported and is no
longer listed), otherwise it needs a new member. Source values are predictions to verify;
the tool never writes `content/`. Tests: `tests/test_remaining.py`.

## Random-row sampling

`python -m topology_by_example.sampling` (needs the optional dependency `pycmsgen`: `uv sync --extra sampling`) is the frontier's sampling
counterpart, for the whole property set at once. It draws random rows (complete true/false assignments)
with CMSGen from the theory (the frontier's Lean-status ZFC implication clauses, plus the ledger's ZFC
theorems) and the **excluded** clauses (open problems' combinations, the ledger's open and independent
entries, and every ledger entry with `zfc: false`), and lists each row's minimal unwitnessed
sub-combinations up to `--max-size` (default 3). Witnesses are the content's ZFC spaces (conditional
recipes excluded), the ledger's ZFC spaces (`ledger:<id>`) and a construction closure:
`--closure partners` (default) applies every unary operator to every space and every binary operator to a
space and a partner (`--partners`, default the one-point, two-point indiscrete, Sierpiński, countable
discrete spaces and the rationals), `--depth` levels (default 1); `--closure full` is `frontier.closure`
(every pair; on the real content one level takes minutes and hits its node cap), `--closure none` recorded
spaces only. The witnesses are cached in `work/sampling/cache/` keyed by a fingerprint of the content's
mathematical records, the evaluator's sources and the options. Properties never seen both ways are dropped
(listed in the report).

- `sample -n N --seed S [-o DIR] [--max-size 3] [--gap-ratio 0.05] [--ledger FILE]` writes `report.json`
  and `report.md`: per-row counts; every distinct minimal combination ranked by how strongly the data
  says "impossible" (gap ratio `gap_spaces / (gap_spaces + min_support)`, then support; `gap_spaces`
  counts recorded spaces with every other literal and this one unknown); the **theorem candidates** (gap
  ratio at most `--gap-ratio`) and **data gaps** (the rest, aggregated by cell: per property and
  recorded space, how many combinations deciding that cell would witness); the **transfer gaps** (per
  operator and property, the combinations a constructed space of that root operator misses only through
  that unknown property: missing transfer theorems); and **clusters** of theorem candidates (triples
  sharing two literals, pairs one, greedily by the most common shared part).
- `query LIT...` (`p`, `not-p`, `~p`): consistency with the theory and with the excluded clauses, the
  recorded and constructed spaces with every literal, and per literal those with all the others and this
  one opposite or unknown.
- `briefs DIR [-o OUTDIR] [--top K] [--results-dir R]`: one solver brief per top cluster (a citation
  alone is not accepted, anything beyond ZFC is marked, no result is called new) and the referee
  instructions `CHECK.md`.
- `ingest RESULT.md [--skip i ...]`: the claims of `RESULT.md` that `RESULT.check.md` confirms or
  repairs go into the ledger (default `notes/sat-sampling/ledger.jsonl`), each with `zfc` from the
  referee; `prune [--with-content]` drops open entries a ZFC ledger space or theorem (or the content)
  settles since.
- `progress REPORT_DIR...`: every combination of a saved report classified against the current theory,
  ledger and witnesses (witnessed, impossible, excluded, unresolved), by stratum and size: the
  like-for-like progress measure, since new clauses change which rows are sampled.

Outputs go under `work/sampling/` (gitignored). Tests: `tests/test_sampling.py` (synthetic content).

## Study inventories and small frontiers

Use `tools/study_update.py` for the resumable study workflow: current canonical
projection, replayed inventory/recipe seeds, explicit bounded construction
search, shared Lean export and optional certificate verification. Its default
does no new search expansion; an unchanged `--verify` run reuses exact checked
artifacts after checking dependency readiness. See the
[study-update guide](../study-update.md) for commands, evidence boundaries and
recovery. Tests: `tests/test_study_update.py`.

`tools/study_conditional.py` replays and optionally checks additional witness
patterns in separately cited consistent axiom contexts. It defaults to zero new
search expansion and validates an existing `--zfc-run` without compiling its
cover again. Counts distinguish replayed, generated, checked ZFC and checked
conditional evidence; SAT refutations remain unverified. See the
[conditional-study guide](../study-conditional.md).
Tests: `tests/test_study_conditional.py`.

`tools/study_opportunities.py --run-dir DIR --output FILE` ranks exact hypothetical
missing-fact bundles and obstruction targets from that current saved run. It
includes signed strata, all partial witnesses, hidden-property/condition
consistency checks and distinct row unions. `--query` selects a residual stratum;
`--task` reproduces one exact obligation. It performs no search expansion or
compilation. See the [opportunity-report guide](../study-opportunities.md).
Tests: `tests/test_study_opportunities.py`.

`tools/study_inventory.py --spec SPEC --output FILE --frontier-size 3` reports
minimal unresolved combinations using all partial witnesses from the requested
construction search and saved recipes. It separately intersects canonical SAT
models with verified witnesses, and combined-source models with source-supported
witnesses. Missing coordinates support neither truth value. Every immediate
proper subset must be witnessed for a combination to be minimal. Source evidence
for each canonical frontier item distinguishes source theorem exclusions from
named or constructed source-supported examples. The report is exact relative to
these supplied models and witnesses; it does not establish that the search has
exhausted spaces or that the questions are open in the literature.

## Sparse study certificates

`tools/study_certificate.py --spec SPEC --output FILE.lean --json-output FILE.json`
extracts unconditional canonical implication clauses, including induced clauses
and condition implications, enumerates their study projections with SAT, and
emits a chunked Lean candidate-cover certificate. All lookup tables and the proof
tree are generated together from the same payload. Balanced lookup trees and
small `decide +kernel` checks avoid the memory cost of a monolithic kernel check.
Branch selection gives greater weight to shorter residual clauses. Installed
bundles check the Boolean tree in `CandidateTable`, which imports only the generic
checker; `CandidateCoverage` connects it to the shared topology theory afterward.
Lake can therefore begin the finite check without waiting for topology proof providers.
Each chunk is checked by `Certificate.checkMask`, with the partial assignment at
its root written as two numeric bit masks (coordinates fixed true, fixed false);
clause satisfaction is proved by direct terms from `Sparse.Satisfies`'s lemmas.
Run the generated file with `lake env lean` from `lean/`.

The default coverage theorem assumes the encoded clauses. `--topology` additionally
emits named proofs from the canonical declarations, derives the signed clauses,
and connects them to the Boolean row of the actual property expressions. It
then applies coverage to that row. This does not certify witnesses or classify
remaining candidates.
Outputs belong under `work/` until that integration is implemented. The current
renderer requires nonempty variable, clause, coordinate and candidate tables;
the pure builder also handles contradictory theories. A node limit raises an
error rather than producing a partial certificate. Tests compare projections
and leaf semantics with independent exhaustive enumeration on small theories.

## Study witness certificates

`tools/study_witness_certificate.py --inventory FILE.json --output FILE.lean`
selects a recorded verified recipe for each witnessed pattern by the additional
proof nodes and carrier expressions it requires, accounting for already selected facts,
validates its operators and transitive axiom requirements, and rechecks its
signed properties with the current canonical evaluator. Contradictory rows,
unknown values and duplicate patterns are rejected. Recipe nodes are registered
only in a scratch content view. Output comments and optional `--manifest FILE`
use normalized recipes.

The existing conditional-proof engine reconstructs each fact with no extra
axioms assumed. Closed intermediate lemmas and repeated side-condition proofs
are shared across witnesses, and
each final signed-property conjunction has an `assert_standard_axioms` check.
The generated file must pass Lean before its witnesses are certified. Optional
`--rows` also emits row equalities and existence theorems for the ordered study
properties. It sorts the encoded words, checks their bounds and strict ordering
in Lean, and proves a lower bound on the number of realised rows. The bundle
below connects these bounds to the candidate cover; the standalone witness tool
does not classify unwitnessed rows. Outputs belong under `work/`. Tests cover stale claims,
contradictory evaluator results, invalid recipes, duplicate patterns and
multiline recipe normalization.

`tools/gen_study_bundles.py --reselect-witnesses STUDY [STUDY ...]` additionally
compares installed recipes with fully proved named spaces in the specified
studies, preserving the requested rows and axioms. Review affected monograph
tables and prose before retaining new recipes: a published volume may teach a
fixed witness basis even when other spaces realise the same profiles.
Ordinary regeneration retains the recorded selected recipes. `--refresh-imports`
recomputes explicit import plans after changing import discovery. Both operations
produce unchecked sources until the Lean build and standard-axiom checks pass.

Large witness tables use `Slices.NatTable`: a balanced tree whose checked summary
proves its length, endpoint bounds and strict ordering in one traversal. Small
tables retain direct lookup functions. Every lookup and ordering certificate is
checked by Lean's kernel.

The common topology proof lives in `Generated.StudyTheory.topology_satisfies`.
Each `CandidateTable` repeats the literal clause data so the Boolean certificate
can build independently. Lean checks that the shared prefix agrees by definitional
equality. Only the ambient hypotheses need a study-specific proof in `CandidateCoverage`.

Keep witness proof indices in insertion order. Fill each shard once, then prefer
shards and groups already using the same spaces, subject to a size limit. Appending a row preserves earlier assignments.
Shared facts use names derived from their space and property. Each half of the shards
has its own `WitnessShared` module if needed, so a shared proof change can affect
at most half the shards through this import. The same fact can occur in both halves.

A large inventory is rendered by the bundle as `WitnessCore`, parallel `WitnessShardNN`
modules and an `AllWitnessRows` facade. In the shards each shared fact whose tactic
script has the engine's usual shape is rewritten as an equivalent term (other facts keep
the tactic proof), and the per-command style linters for hand-written source are off;
the facade proves `witnessRows_realised` by a balanced split on the index instead of
`fin_cases`, and does not disable `Elab.async`. Together these halved the shards' CPU
time; the statements are unchanged. The rewriting into terms is part of the proof engine
(`term_mode_declaration` and `SharedProof(term_mode=True)` in `construction_lean.py`), and
the conditional witness shards `Generated/SliceCheckConditional*` use it too. The list of
style linters switched off is `GENERATED_STYLE_LINTERS` in `content_lean.py`; every large
purely generated module switches them off (`CandidateCoverage`, `WitnessCore`, the witness
shards, `AllWitnessRows`, `Generated/ContentCheck.lean`, `Generated/SliceCheck.lean` and the
`Generated/SliceCheckConditional*` modules). The list includes Mathlib's whitespace linter
(`linter.style.whitespace`), the largest single per-command cost in these modules: the owner
approved switching it off in generated files on 2026-12-05, superseding on that point the
batch-7 generated-style preflight policy. Linters that catch real defects (`unusedVariables`,
`deprecated`, ...) are not on the list.

`tools/study_certificate_bundle.py --spec SPEC --inventory FILE --output-dir DIR`
combines the candidate cover and witness rows with a third Lean module proving
their row agreement, cardinality bounds and classifier correctness. Its manifest
records the exact candidate and witness index orders and SHA-256 digests of the
UTF-8 source bytes. The manifest remains `generated-unchecked`: generation does
not run Lean. Compile the candidate and witness modules before the classification
module, with their output directory on `LEAN_PATH`. The bundle currently requires
at least one witness. An unresolved classification means no listed witness
matches, not that the combination is impossible or open in the literature.

`study_update --verify` retains explicit import plans for unchanged proof bodies,
checks resolved dependency bytes before and after verification, and checks a
separate current-context interface before attaching reused proofs to a changed
catalogue. Standalone generation accepts `--stable-imports` and `--import-plan`.
See [the reuse contract](../study-update.md#resume-and-invalidate). The internal
`study_lean_imports.lean` helper runs the pinned Lean parser; it never builds a
library. New evidence needs one fresh baseline; old success records are not
upgraded by editing their hashes.

## Property-assignment construction queries

Use `python -m topology_by_example.construct --query 'connected,~path-connected'
--cache work/construction-search.json` for a reusable search over the canonical
spaces and all registered unary/binary operators. Partial and complete signed
assignments, batch JSON queries, explicit axiom contexts, saved recipes, budgets,
cache continuation and stale-input refresh are supported. Read the
[command guide](../construction-search.md) for exact result meanings.

`--study-inventory FILE` directly supplies the remaining candidate queries and
replayed recipes from an existing inventory. `--recipes-file FILE` adds one
recipe per line. `--progress` reports phases and expansion counters on stderr.
Use full-state dominance and the fair resumable agenda here instead of manually
assembling constructions or rerunning inventory generation for each attempt.

This is the preferred agent-facing construction query. It reports a recipe and
derivations, a labelled theorem refutation, exhausted recorded construction
rules, or a bounded incomplete search; those last two are not topological
nonexistence claims. Near misses distinguish missing facts from conflicts and
rank potential transfer-rule work across a query batch. Full property and
condition states are retained; lower-status facts are filtered before evaluation.
`--lean-output FILE.lean` automatically reconstructs the returned witnesses as
Lean proofs of their requested signed properties and existence of actual spaces.
It supports heterogeneous partial queries and explicit axiom hypotheses, shares
intermediate proofs, and optionally saves declaration mappings with
`--lean-manifest FILE.json`. Generation is unchecked: compile the batch once with
`lake env lean FILE.lean` before counting new verified results. Search runs no
Lean compilation per transition. Published study integration still uses the
study certificate pipeline.

## Search from open-problem solutions

Run `uv run tools/solution_witness_search.py --rounds 2 --max-nodes 1200 > work/candidates.json`
to look for unresolved `FrontierMined` existence statements and named-space questions.
Use `--rounds 0` to inspect the starting spaces alone. Repeat `--seed SPACE-ID` to
add canonical spaces, for instance `--seed hilbert-cube`.

The search recognises explicit named witnesses in solution tuples, matches resolved
space cells to their Lean statements and mines simple public theorem signatures.
It adds these leads to a separate in-memory copy of the profiles as assumptions.
The report lists the witness files, evidence by property, candidate recipes and
skipped statements. For existence problems it matches the entire conjunction,
including ambient assumptions. For named spaces it reports the proposed truth value.
Each round interleaves sums, products and closed-point wedges. When a round
reaches its share of the node budget, later rounds can still try nested constructions.

These are leads for Lean proofs. Text matching can miss aliases, implicit hypotheses
or names introduced by local notation. The default search excludes conditional seeds and uses textual signatures. Always check the underlying
declarations and prove the actual catalogue proposition before recording a solution.

### Mining the theory behind the catalogue

Start at the repository root with the Lean library built for this checkout. Put pending
solution IDs in `work/reserved.txt`, one per line. Use the changed-file lists of open PRs,
including every page. The searches read the solutions already present in the checkout.
For a worked run across six approaches, see the
[campaign report](../../notes/open-problems-survey/theory-mining.md).

**Constructions and missing theorems.** Enumerate all ordered pairs of base profiles,
including each profile paired with itself, then extend a bounded selection of
intermediate profiles. `--probe-instances` obtains side conditions in Lean.
`--check-signatures` elaborates candidate auxiliary facts against the concrete space types.

```sh
uv run tools/solution_witness_search.py --all-pairs --deeper 180 --near-limit 800 \
  --probe-instances --check-signatures --exclude-ids work/reserved.txt > work/profiles.json
```

The following replay uses every reported gap. For a shorter run, pass a profiles file with
a smaller `near_misses` array. The tool tries parameterized declarations with
each polarity and saves standalone Lean certificates for the successful applications.
The ranking uses the full list of recipe gaps and can also use these checked facts.

```sh
uv run tools/theorem_applications.py work/profiles.json --per-sign 8 \
  --exclude work/reserved.txt --probes work/Applications.lean \
  --certificates work/ApplicationCertificates.lean --output work/applications.json
uv run tools/rank_reuse.py work/profiles.json --applications work/applications.json > work/ranking.json
```

`row_progress` records the missing facts proved or refuted on each individual recipe.
A refutation eliminates that recipe for the indicated question. The ranking counts distinct
catalogue questions reachable with one rule or with a complementary pair. Its
`hypothetical` and `after_checked_facts` entries still need proofs of the proposed rules.

**Literature witnesses.** Try the registered function-space, group and continuum constructions
against one-carrier existence questions and universal implications. `--controls` replays the
source answers and writes their signed certificates and axiom lists. Use `--domain cp`,
`--domain group` or `--domain continuum` for a targeted replay.

```sh
uv run tools/literature_witness_search.py --controls --reserved work/reserved.txt --out work/literature
```

A `SPECIALIZED` line means the witness satisfies the initial premises of a universal
question. A `CONDITIONAL` line identifies an extra hypothesis that suffices for a witness.
`PROVED` and `REFUTED` results have separate, compilable catalogue statements.

**Relationships between questions.** Enable the canonical theory for implication search
and try single-premise bridges adjacent to an existing solution. The second command follows
the verified edges in both logical directions, including contraposition. It reports paths
from recorded answers and the additional questions each possible answer would decide.

```sh
uv run tools/problem_implications.py --verify --canonical-theory --bridge-records \
  --exclude-file work/reserved.txt > work/relations.json
uv run tools/problem_consequences.py work/relations.json > work/consequences.json
```

For generated existence rows, compare each recorded witness with the properties required
by unrecorded rows. This works even when the witness in Lean is an unnamed space obtained
from an existential theorem. A recorded impossibility also rules out any target implying
all its requirements.

```sh
uv run tools/row_transfers.py > work/row-transfers.json
```

The output gives the source, target and proposed sign. It uses the solution records in
the checkout. Check the targets against pending submissions and elaborate the full signed
statement in Lean before recording a transfer.

## Focused study witness search

`tools/study_witness_search.py --spec SPEC --output FILE --rounds N --max-nodes K`
searches constructions while retaining one representative per signed partial
study signature and side-condition set. This is a heuristic: discarded spaces
can differ on useful intermediate properties, so neither a quiet round nor the
node cap proves exhaustion. Seeds may be saved constructions; rounds count
expansion steps from those seeds, not expression depth. Full canonical rows
are used in every deduction, and every retained candidate is cross-checked
against the ordinary evaluator. Output recipes must be re-evaluated with
`tools/study_inventory.py` before being counted.

Both study tools validate recipe operator names, arities, stub status and
transitive axiom requirements. Frontier closure applies the same validation
before seed pruning, respecting its explicitly assumed axioms. The evaluator
alone is not an expression validator. Tests cover malformed recipes, conditional
named constructions, unknown values, caps and canonical re-evaluation.

## Tests

Use focused files or cases during development. `uv run pytest -m 'not integration'`
runs the broad synthetic suite; explicit `integration` markers select canonical/source
data, real frontier/report checks, certificate integration and real site builds.
`uv run pytest` still runs every test and is the integration/publication gate;
`-m integration` runs just the real-data group. Do not routinely run both the fast selector
and then the full suite. Use `--durations=20` when investigating iteration speed.

pytest runs in parallel by default: `addopts` in `pyproject.toml` passes
`-n auto --dist loadgroup` to pytest-xdist (one worker per CPU core), so pytest-xdist must be
installed (it is a dev dependency). Add `-n 0` to run serially in one process (for `--pdb`, to
rule out parallelism, or to run a single test or a small file without starting a worker per
core). To run with xdist not loaded at all, `-p no:xdist` also needs `-o addopts="-ra"` (or
other options without `-n`/`--dist`). `tests/conftest.py`
supplies the scheduler: each group of tests runs in one worker, a test's group is its file (so
a module-scoped fixture is built once), except that a few single slow tests get groups of
their own; the heavy groups start first. (`xdist_group` marks have no
effect: xdist 3.8 cannot tag pytest 9.2's node ids.)

The full suite includes one strict build of the published site (`tests/test_site_data.py`). The
build checks every page and link (the builder fails on any problem; `BuildResult.checked_pages`
is the number of pages its check resolved) and, with `scan_resources=True`, makes the
external-resource scan from the same parse. The draft mode is tested on the synthetic fixture
only. Site builds started from the tests use `$TBX_SITE_JOBS` processes; under xdist
`tests/conftest.py` sets it, unless set, to 1, because each render process holds its own copy
of the site (about 3 GB). The suite
also covers canonical validation, the grid, all study checks, pinned source
differences, and exact bytes for ContentCheck, SliceCheck and MathlibCheck. A passing full
run supplies those local gates without rerunning the equivalent standalone commands on
unchanged inputs. Compilation and lint remain separate Lean checks. Follow the
[change matrix](../../plans/unified-completion.md#study-workflow-and-validation-budget)
for their cadence, and record inputs and results before reusing evidence.

Constructed-expression rows share the per-content
cache with named spaces, under distinct keys and axiom hypotheses. Frontier candidates
are screened by compiled unit propagation, with full derivations and a cross-check for
every retained candidate. Measurements and correctness checks for the performance work,
including the 2026-12-01 follow-up, are in [the performance note](../../notes/python-performance.md).

`tests/test_data_integrity.py` runs over every `charts` layer in
`data/sources/` (and checks the index of layers). For each it checks validation,
that only known disagreements occur, and that
`assemble_charts.py --source <id> --check` passes. `tests/test_pibase_data.py`
validates the pi-Base snapshot and checks that deduction finds no contradiction
and that the counts match `snapshot.yaml`. When `work/pi-base/data` is present
at the recorded commit, it also checks that the importer reproduces the
snapshot exactly. It validates the crosswalk and checks the pinned
disagreements. `tests/test_content_data.py` checks the real `content/`: validity
against the sources and crosswalks, grid completeness, every slice check, the pinned source
differences, and that the generated `ContentCheck.lean` is up to date. `tests/test_site.py` (fixture) and
`tests/test_site_data.py` (the real site) test the site. Unit-test fixtures in `tests/fixtures/` (and the variants
built by `tests/study_fixtures.py`) are synthetic toy data, never book or π-Base data.

## Sparse study certificates

Use the [sparse-study guide](sparse-studies.md) for candidate-cover generation,
manifest installation and verification. The verifier refuses stale canonical
imports without rebuilding them, then checks the three generated modules in
dependency order. Prepare the library once per changed batch and reuse matching
verification evidence; do not run large certificates after prose-only edits.

## Knowledge, serendipity, and bulk textbook tools

Read [the knowledge-tooling guide](../knowledge-tooling.md) and [the textbook-imports guide](../textbook-imports.md) for full options:

- `tools/lean_index.py` (`topology_by_example.lean_index`): incremental Lean signature
  index across canonical, `Wip/`, and Tier-2 `lean/Textbooks/` modules (`build`, `search`,
  `digest`, `resolve`, `harvest`); plus `tools/lean_env_export.lean` for kernel-exact
  `.olean` exports.
- `tools/textbook_import.py` (`topology_by_example.textbook_import`): `audit`, `scaffold`,
  `check`, and `list` for Tier-2 raw textbook imports (`lean/Textbooks/<Book>/` with
  `manifest.yaml` and `Bridge.lean`).
- `tools/neighborhood.py` (`topology_by_example.neighborhood`): `nearest` (Hamming and
  rarity-weighted space neighbors), `what-if` (consistency, SAT redundancy, and impact of
  a hypothetical implication or transfer rule), and `cross-join` (target combination ×
  nearest spaces × 2,828-entry literature index × Lean index).
- `tools/sharpness.py` (`topology_by_example.sharpness`): automated hypothesis-necessity
  analysis across implication theorems (`sharp`, `redundant`, `sharp_via_source`,
  `candidate_sharpening`).
- `tools/mine_conjectures.py` (`topology_by_example.mine_conjectures`): Role-SAT transfer
  rule mining (`transfers`) and minimal implication mining (`implications`, with optional
  `--try-refute` construction search).
- `tools/gen_field_guides.py` (`topology_by_example.field_guides`): generates compact,
  token-efficient orientation cheat-sheets (`operator-matrix.md`, `space-taxonomy.md`,
  `property-atlas.md`, `gaps-and-serendipity.md`) in `work/field-guides/`.

## Replaying π-Base theorems

All 948 implications in the pinned snapshot have Lean proofs. The integration
test checks each implication in isolation, using its signed premises as input
and requiring its own source ID as the reason for the conclusion. When
refreshing the snapshot, use the missing-proof report to identify any new
obligations before integrating the update.

`uv run python -m topology_by_example.pibase_theory` lists every theorem of
the pinned snapshot in the canonical property vocabulary. Each entry includes
its signed hypotheses and conclusion and the canonical theorem IDs supporting
its Lean proof. Use `--missing` for queries without a proof. An empty support
list means that the search did not find a proof from the available rules.
It says nothing about the truth of the implication.

`uv run python -m topology_by_example.pibase_theory --deduce locally-countable p-space`
runs the canonical unit propagation engine restricted to the replayed implications.
Prefix a property with `~` to negate it, quoting the argument in the shell.
Assumptions are hypothetical. Each derived fact cites a π-Base theorem ID.
The ordinary space profiles continue to cite the underlying canonical results.

The generator translates property cross-ids with their signs, including the
reversal between meagreness and second category. It allows an explicit
nonemptiness hypothesis by translating it to the negation of emptiness.
It excludes other side conditions and additional axioms. A SAT solver selects
canonical implications. The proof generator specializes each one to the
same space, derives literals by contradiction and splits into cases when
propagation stalls. Lean checks each step. The source statements are never
used as proof premises.

After adding a canonical implication, regenerate with
`uv run tools/gen_content_check.py` and build the library. For example,
`TopologyByExample.Generated.ContentCheck.PiBase.T000186` proves the
implication from local countability to countable tightness. The source
statements are adapted from [π-Base/data](../../data/sources/pi-base/NOTICE.md)
under CC BY 4.0.
