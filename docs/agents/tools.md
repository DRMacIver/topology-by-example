# Tools

Part of the agent guide; start at [`AGENTS.md`](../../AGENTS.md). Read this before using or changing the scripts in `tools/` or the exploratory tools (`enumerate`, `frontier`, `remaining`, `property_clamp`).

## Scripts in `tools/`

Standalone PEP 723 scripts in `tools/`, run with `uv run tools/<script>.py`:

- `forcing_discovery.py compare` compares conditional implications across the registered
  forcing models. Give two model numbers (`compare 12 B`) for the assignments excluded on
  one side and witnessed on the other. Only Lean-backed space facts, with all construction
  requirements met, can give a counterexample. Different proofs of the same clause count
  once. The output is a search result relative to known hypotheses and witnesses.
  `--format json` includes the SAT cores, source pages, all matching spaces and bounds on
  the number of examples needed. See [the comparison](../../notes/forcing/topological-extremes.md).
- `python -m topology_by_example.universes` counts and compares combinations of properties of
  universes of set theory, from the [classification](../../notes/forcing/universe-properties.yaml), the
  [principles](../../notes/forcing/universe-principles.yaml) and the
  [Lean theorems behind the rules](../../notes/forcing/universe-theorems.yaml). It never lists the
  combinations: exact numbers come from the projected model counter and single questions from a SAT
  solver. `--level lean` keeps to rules and models with a Lean theorem.
  - `count`, `remaining`, `undecided`, `targets`, `models`, `unproved` and `definitions` say what the rules
    allow, what the models realise and what is missing. See [the note](../../notes/forcing/universe-properties.md).
  - `coverage` checks that every allowed combination of the exact properties is
    [realised by a named theorem](../../notes/forcing/universe-combinations.md). After a Lean build,
    `python -m topology_by_example.catalogue universe-profiles` has the kernel compare each theorem with its
    combination. `table` shows the registered forcing models.
  - `check` compares the classification with the undecided ledger entries that have a consistency result,
    lists the entries which still wait for a class with the date on which they were listed, and compares the
    `kind` of each rule with the theorems. A rule is `lean` exactly if it follows from the named theorems,
    which the tests also check.
  - `implications` checks all [signed implications](../../notes/forcing/universe-implications.md) between
    the 27 properties. Use `--level lean` for single-model witnesses, `--further` to restrict both ends to
    the fourteen further properties, `--csv` for rule sets and witnesses in both directions of
    contraposition, and `--triples`, `--triple-table` or `--triple-gaps` for three properties.
  - `functions` searches for [Boolean equations](../../notes/forcing/universe-functions.md) between these
    properties. It requires a joint witness for each permitted input by default. Use `--csv` for individual
    witnesses, `--informative` to allow gaps with forced answers, `--include-partial` to enumerate possible
    answers in the gaps, and `--joint lean` or `--joint paper` to find the largest groups that fit the same
    model records together.
- `forcing_search.lean` (a Lean program, run from `lean/` with `lake env lean --run`) lists the proved
  forcing constructions which reach a given profile of a universe, with their hypotheses. It only
  prints. See [the guide](../../notes/forcing/boolean/search.md) for the build it needs, the options
  and the exit codes.
- `full_cubes.py --expanded --marked --frontier` searches for full ZFC projections by
  growing small finite-sum certificates. Use `--replay notes/full-cubes/ray24.json`
  to check a saved construction and add `--frontier --pairs` to bound its extensions.
  See the [search and counting notes](../../notes/full-cubes/README.md).
- `cube_bound.py --below 44 --warm 60 --common` finds the largest projection on which every sign
  pattern is consistent with the recorded theorems, an upper bound for full cubes. Pass `--state` with
  a `grow_cubes.py` checkpoint to bound its untried prefixes. By default the cube tools choose axes among
  the counted properties only (`Content.counted_properties`). A checkpoint from before a property was
  marked `counted: false` is refused.
  `--deny '+t0 -radial'` adds one model of ZFC without that pattern, which has to be justified separately.
  See the [method and results](../../notes/full-cubes/projection-bound.md).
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
- `theory_pipeline.py update --audit` checks incremental SAT results against cold solves.
  See [theory discovery](../theory-pipeline.md).
- `problem_implications.py`, `theorem_applications.py` and `literature_witness_search.py`
  return research candidates as JSON. Their matches are unverified.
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
- [Verification](../verification.md) covers the catalogue, Mathlib crosswalk, awards and study inputs.
- `lean_cache.py seed | build | status | prune | clean`: warm Lean builds across git worktrees or
  from prebuilt GitHub Releases. `seed` clones the `lean/.lake` of the closest compatible checkout
  into a worktree without one, or on Linux `x86_64` falls back to prebuilt subsystem tarballs
  published by `.github/workflows/lean-release.yml` via `tools/lean_release.py` (`--for`,
  `--subsystems`, `--from-release`); `build` runs `lake build --wfail` through Lake's shared local
  artifact cache and publishes our modules to it only when that build passed (`lean.md`, "Warm
  builds in a new worktree"). `lean_build_profile.py` (cold build and module profiles) and
  `prune_lean_cache.py` (removal of artifacts whose source is gone) are described in `lean.md`.
- `new_space.py <id> --name "…" [--pibase S…] [--book N] [--lean-type "…"] [--construction "op(a, b)"]`,
  then `new_space.py <id> --check` and `--promote`: prepare a new space in `staging/spaces/<id>/` (outside
  `content/`, so the shared check passes meanwhile), create any missing `Wip/` starter, check it
  on a copy of `content/`, and `git mv` it into `content/spaces/` when complete (`topology_by_example.staging`;
  workflow in `content/README.md`, "Adding a space"). `--family F --hypothesis c,d --witness X=… --example "…"` scaffolds a
  member of a family; `<id> --new-family --name "…"` a new family in `staging/families/<id>/`, which moves into
  `content/families/` with its first member.

## Unresolved-rows query engine (Rust + Python)

Use `python -m topology_by_example.rows` (or the Python API `topology_by_example.rows.open_engine`)
for **all** unresolved-row counts, per-property marginals, pairwise property-assignment breakdowns,
boolean slicing (`--where`), split ranking, minimal unwitnessed gaps, candidate implications,
SAT-simplifying pockets (`pockets`), what-if checks (`check`), axiom impact (`axioms`), frontier
analysis (`neighbors`, `witness-targets`, `generators`), timeout-bounded parallel Rust witness
discovery (`discover`, with optional `--axioms` and `--apply`), near-miss Lean obligation ranking
(`near-misses`), instant recipe evaluation (`eval`), and ad-hoc SAT projection / projected
`#SAT` counting. It is backed by the Rust crate `rust/tbe-rows/` (compiled via `maturin`/PyO3 into
`topology_by_example._query`) with an automatically invalidated binary cache under
`work/rows-index/snapshot.bin`, and tracks the exact 6-way resolution partition (`zfc_witness`,
`independent`, `cond_witness_only`, `cond_refuted_only`, `pending`, `unresolved`) plus orthogonal
`open_problem` tags. **Never** read `manifest.json` directly or write bespoke scripts to count
unresolved rows (which silently drops independence and conditional resolutions). Full guide:
[docs/rows-query-engine.md](../rows-query-engine.md). Tests: `tests/test_rows.py`,
`tests/test_rows_data.py`, and `cargo test --manifest-path rust/Cargo.toml -p tbe-rows`.

## Ambient surveys, redundant values and conditional row witnesses

Three small read-only tools, each a thin wrapper of a module in `src/topology_by_example/` whose
classification functions are pure (tested on synthetic data). Their output is a lead, never a result.

`tools/ambient_survey.py` (`topology_by_example.ambient_survey`) surveys the literals over an
*ambient*, a list of literals assumed of every space: `--slice ID` takes a slice's `ambient` list,
`--ambient [~]PROP` adds literals (repeatable). The *free* properties are those outside the ambient and
`--exclude PROP` with both literals consistent with it (SAT over the content's implications,
`frontier.Theory`, status at least `--status`, default `lean`). Witnesses are the content spaces with the
ambient, their rows derived under `axiom_closure` of `--assume AXIOM` (content axiom ids, also given to the
SAT theory), plus `OPID(space)` for every content space with `--operator OPID` (rows that fail or are
contradictory are skipped). Each free literal is witnessed (naming a witness), refuted or open; with
`--pairs`, so is each pair of literals of distinct free properties, and the report adds the *hubs* (the
literals in the most open pairs that no witness can fill, every witness refuting one of the two literals)
and the witnesses that could fill the most open pairs. `--json FILE` writes everything; `--targets DIR`
writes `targets-<witness>.txt` per witness (`--target-witness NAME` to restrict): its unknown free cells
ranked by how many open pairs (or, without `--pairs`, open units) settling that cell would close. On the
Lipham slice (excluding below-measurable, p-space, locally-orderable and countable-endomorphisms; assuming
diamond, gch, diamond-for-stationary-systems and vidnyanszky-coanalytic-induction; with
`--operator ultrafilter-attachment`) a units run takes about 7 s and a pairs run about 11 s (427 witnesses,
199 free properties, about 61,000 witnessed and 13,100 open pairs). Tests: `tests/test_ambient_survey.py`.

`tools/redundant_values.py` (`topology_by_example.redundant_values`) reports stored values that the rest
of the stored content derives. It is a report, not a gate: whether such a value stays is a content
decision (`content.md`). Candidates are the
true/false value files of the given spaces, of every space (`--all`), or added, modified or untracked under
`content/spaces/` relative to a git ref (`--changed-since REF`; `index.md`, `results/` and other values are
ignored). Each is removed from the loaded content, the space's row is derived again (ZFC plus the space's
own `requires`) and the value is reported, with the deriving theorem, when the derivation gives the same
value at a status at least as strong as the stored one. By default each value is tested alone, so two values
that derive each other are both listed; `--greedy` removes each redundant value before testing the next, so
the reported set can be deleted together (in space and property order). `--json FILE`; the exit status is
1 when anything is reported, for use in scripts. The tool never edits `content/`. Tests: `tests/test_redundant_values.py`.

`tools/conditional_row_witnesses.py` (`topology_by_example.conditional_row_witnesses`) complements
`solution_witness_search.py`, which looks only for ZFC witnesses: for every generated row problem
(`reconstruction.generated_targets`) that is open or half solved (`open_problems.load_open_problems_catalogue`
states), it lists the content spaces (and `OPID(space)` with `--operator`) whose row has every literal of
the row, with the axioms each needs (`content.space_requirements`; with `--assume AXIOM` rows are also tried
under those axioms, and a witness found only so is marked as needing all of them). The report separates ZFC
witnesses (full-resolution candidates) from conditional ones (half-award candidates, which also need a
consistency certificate for the axioms), for open and for half-solved problems; half-solved problems with
only conditional witnesses (usually the half award's own witness) are counted, and listed with `--verbose`.
`--json FILE` writes every witness. The problem's Lean statement must still be proved. Tests:
`tests/test_conditional_row_witnesses.py`.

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

For a seeded sample across all properties, see the [frontier tour](../frontier-tour.md).
It freezes a finite witness inventory, gives named witnesses for every deletion,
and can check that a set of proposed exclusions is SAT-irredundant.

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

## Property clamping

`python -m topology_by_example.property_clamp` fixes one property as true or false and enumerates every full
profile (all main and secondary properties) that the ZFC theorems still allow. Without arguments it tries both
values of every property and reports those with at most `--limit` profiles (default 1000), the ones small enough
to settle completely; `discrete` or `~at-least-four-points` as arguments restricts it. An argument may be a
conjunction such as `partition-topology+homogeneous`. A class can have many profiles only because its properties depend
on the cardinality; `--at-fixed-size N` finds these by ranking the literals by the largest number of properties left
undetermined at a fixed cardinality. Each profile is `realised`,
`independent` (a space under one consistent set of axioms, an exclusion under another), `excluded`, `conditional` or
`open`; the last three are the work left. `--show N` lists up to N of them by the values in which the profiles
differ, and `--json` gives everything. An `excluded*` profile has an exclusion that uses only axioms whose negation has no
cited consistency proof, such as the absence of measurable cardinals: examples there belong in a `kind: general` theorem
that assumes a large cardinal (`content/theorems/existence-*-above-measurable.md`). Look first for general theorems
that the open profiles violate, add them, and only then construct spaces for what survives. Tests:
`tests/test_property_clamp.py`. Results so far: [`notes/property-clamping.md`](../../notes/property-clamping.md).

For the [full Artinian classification](../../notes/artinian/README.md),
use `python3 notes/artinian/classify.py` with optional signed properties or
`--key` for a complete assignment. This includes constructions beyond the
named spaces considered by `property_clamp`. The
[verification guide](../verification.md) gives the cross-check against the
row engine and the full construction replay.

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

## Sparse studies

See [sparse studies](sparse-studies.md) and the [study workflow](../study-update.md).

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

Use the [theory discovery tools](../theory-pipeline.md) for candidate implications
and constructions. Verify the original proof before adding a claim.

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

## Rust kernels

Several hot inner loops of the Python package run in Rust (`rust/tbe-kernels`, a pure Rust crate,
exposed through the PyO3 module `topology_by_example._query` built from `rust/tbe-query-py`; `uv
sync` rebuilds it when a Rust source changes, by `[tool.uv] cache-keys` in `pyproject.toml`). Each
reproduces a Python reference implementation exactly, which stays in the package, is selected by
a module flag, and is what the tests compare the kernel with:

- **Derivation propagation** (`content._combine`, flag `content.NATIVE_PROPAGATION`;
  reference `_implication_ground_with_est`, `_transfer_ground_with_est`, `_unit_propagate` and
  `_preferred_derivations`). `_query.TheoryTable` holds the theorems numbered once.
  `TheoryTable.ground(operator, argument roles, number of roles, induced)` numbers, for one kind
  of subject, every clause there can be (`_query.Grounding`, about 20,000 clauses for the real
  content, 3 ms to make): the clauses of a theorem that applies to every such subject are there
  always, and those of a theorem with axioms or side conditions, or of an induced implication
  that lists spaces, are *conditional*, absent unless a row says otherwise.
  `TheoryTable.present(grounding, axioms, established conditions, subject)` gives the conditional
  clauses that apply to a subject with their statuses (`_query.Present`, microseconds), and
  `Grounding.row(..., present=...)` derives a row: the clauses that are absent never take part,
  so the row is that of the clauses of the reference, in the same order. `_combine` keeps the
  groundings by kind and, in each, the `Present`s by axioms, established conditions and excluded
  characterisations. (Before 2026-12-20 a grounding was made for each such combination: the real
  build asked for 646, of 448 distinct ones that a cache of 64 kept dropping; it now makes 57.)
  The reference touches every occurrence of every key that gets a value (some hundred thousand
  a row); the kernel reaches the same clauses in the same order with a few thousand steps (the
  module comment of `tbe_kernels::propagate` has the argument). A run of consecutive clauses
  that differ in their last literal only, as a characterisation induces (most clauses), is one
  *block* whose shared literals are counted once; only the literals known false are walked, a
  clause being read when at most one of its literals is not false; and the preferred derivations
  are sought among the *supporting* clauses only (one literal true, a derived value, the others
  false), each waiting on one premise that has no derivation yet, the deferred ones only if their
  phase is reached. A `Present` holds the clauses' statuses and starting counts, resolved once.
  `Grounding.row` writes the derived `Derivation`s straight into the row's dict (`into`), building
  them through the class's slots and sharing the premise tuples of a row. A row of the real
  content takes about 0.11 ms in the kernel (0.24 before) and 0.29 ms in `_combine` (0.51), of
  which the rest is making the Python objects. `_query.ClauseSet`
  (picklable) is the same kernel over clauses numbered by the caller. `tests/test_native_propagation.py`
  compares kernel and reference on random clause sets made to tie often, on the toy content and
  (integration) on one row in fifteen of the real content.
  The reference keeps one clause set for each kind of subject too (`content._python_shared`: the
  clauses of the implications and their structures are made once for a set of axioms, a kind
  adds those of its operator's transfers), and a subject's clause set is that one with the few
  clauses it lacks never used and the few whose status its side conditions change restated
  (`content._python_clause_set`): under the profiler, the 34 clause sets of that test took 7.3 s
  to set up one by one and take 2 s. The test also checks some of them against the clauses grounded for the subject
  alone (`content._python_ground`).
  A row's derivations are made when first read (flag `content.LAZY_ROWS`; `Grounding.row_result`
  returns a `_query.RowResult` holding the row in Rust, and `Row.derivations` fills it into the
  270 or so `Derivation`s on first use, which most of the 7,000 expression rows of a build never
  need). Ask a row for a value with `Row.known`, `Row.known_each` or `Row.get`, and for the
  theorems it used with `Row.theorems` or `Row.derived_theorems`: none of them makes the
  derivations. A lazy row given as the argument of another is read in Rust. A row pickles and
  copies as its derivations. The closure of a set of axioms and the established conditions of a
  subject are remembered with the rows (`content._row_memo`, cleared with the `RowCache`). The
  same tests compare lazy and eager rows on the toy and (integration) the real content.
- **The cells of the grid and the facts** (`content.grid`, `content.facts`, flag
  `content.NATIVE_GRID`; references: the Python loops of the same functions and
  `content._row_cases`). `_query.row_cells` makes the `Cell`s of one space from its value files,
  the derivations of its row and its derived cases (the grid's, one per main property, or the
  facts', sorted by value); Python adds what the sources say for the spaces a source has.
  `content._space_cases` finds the derived cases of all the properties of a space at once: for
  each viable axiom, `RowResult.differs` gives the properties the rows under the axiom and under
  its negation decide differently (a handful of 300), and only those are looked at; they are
  kept under `(space, None)` in the content's derived-case cache, which is also what
  `derived_case_table` and `adopt_derived_cases` exchange. `content.theorem_bits` gives the
  theorems of several lazy rows as the kernel's set of bits (`RowResult.theorem_bits`,
  `TheoryTable.theorem_ids`), which is how the site finds the theorems an example uses without
  making a Python set per row; `_query.fact_closure` is the loop of `Site._compute_facts` over
  the premises of every cell's derivation. `tests/test_content.py` compares cells, facts and
  derived cases with the references on the fixture and (integration) on a sample of the real
  spaces.
- **Rows derived together** (`content.prefetch_rows`, flag `content.BATCH_ROWS`; reference:
  `content.evaluate`, one row at a time). The rows of a study's examples do not depend on one
  another, so `sparse_studies.check_sparse` first checks every recipe
  (`sparse_studies.prefetch_recipes`) and hands their expressions to `prefetch_rows`, which
  derives the operator nodes level by level: `_combine(..., defer=True)` returns what a row is
  derived from instead of deriving it, and `_query.derive_rows` propagates a level's rows on
  scoped threads (`std::thread::scope`, one per CPU, eight at most; `content.ROW_THREADS`) with
  the interpreter's lock released. The threads live for the call only, so a later `fork` is
  safe. The rows are kept in the `RowCache` in the order `evaluate` would keep them, and the
  check of each recipe then runs unchanged and finds its row; an expression whose row cannot be
  derived is left to `evaluate`, which raises as before. This shortens a build in one process
  (the kernel's part of the studies, 1.2 s, runs on all CPUs); it saves no CPU time, and little
  when the model's other processes already occupy the CPUs. `tests/test_content.py` compares
  prefetched rows with rows derived alone, on the fixture and (integration) on a sample of the
  real recipes. The rows of the spaces themselves are derived the same way
  (`content.prefetch_space_rows`, flag `content.ROW_FACTS`; reference: `content.space_row`):
  a job of `derive_rows` may carry the facts a row is given (a space's own values, as the four
  lists of `Grounding.row_result`), so the spaces built from no other are one batch, those
  built from them the next, and `space_row` then finds each row. The site's model does this
  before it starts its other processes (0.73 s → 0.38 s of wall time for the 1,515 rows in
  ZFC, measured with their derivations made).
- **The key of an expression's row** (`content._evaluation_key`) is kept with what else the
  rows are derived with (`content._row_memo`, emptied with the rows): the closure of its axioms
  with those its spaces require, and its text, which `evaluate` and `prefetch_rows` asked
  several times for each example of a study. `content.parse_expr` keeps what it parsed
  (`functools.lru_cache`).
- **The links of the content's bodies** (`_query.content_links`, `tbe_kernels::mdlinks`;
  reference: `Renderer.content_links`, `site/render.py`). The reference's fast path, the inline
  links of a text with no code, no reference link and no escaped bracket, whose targets are
  made relative to the content root (`posixpath.normpath`), is done for every body at once, on
  scoped threads; a body outside that path (or whose file is a symbolic link, or whose
  mathematics is malformed) is given back as None and read by the reference
  (`Site._body_links`). The expression of the reference is matched by hand (it has no part
  with a second way to match but the two the module notes); `cargo test -p tbe-kernels mdlinks`
  has its cases.
- **π-Base's deductions** (`PiBase.deduce`, `PiBase.refute`, flag `pibase.NATIVE_PROVER`;
  reference `pibase.Prover`). `_query.PiProver` (`tbe_kernels::piprover`) holds the theorems of a
  snapshot with their formulas numbered (`pibase._NativeProver`, made again when the snapshot's
  prover index is) and applies them as the reference does: the same queue order, forwards and
  by contraposition, the same supports, the same first contradiction; Python makes the
  `Deduction` from the steps. The 227 deductions of the grid take 0.07 s instead of 0.42 s.
  Theorems that share an id go to the reference (its queue takes them for one). The module-level
  `pibase.deduce`/`refute`, over any list of theorems, are the reference.
  `tests/test_native_pibase.py` compares the two on random theories and (integration) on the
  real snapshot.
- **Cardinal-function deduction** (`cardinals.deduce`, flag `cardinals.NATIVE_CARDINALS`; reference
  `cardinals.deduce_reference`, that is `Order.add` and the fixed point `_close`). Python turns the
  premises into edges (`_premise_edges`, shared by both) and `_query.CardinalCalculus`
  (`tbe_kernels::cardinals`), which holds the base order, adds them and closes the order in the
  same sequence as the reference, so the trails agree item for item. The result stays in Rust
  (`_query.CardinalClosure`, picklable): Python gets the values of the functions and a table of
  relations for `compare`/`binary`, and a `NativeOrder` makes `paths`, `before` and `after` only
  when they are read. Where the reference raises (inconsistent bounds, a pseudocharacter
  computation without T₁) the kernel returns None and the reference is run for its error. About
  0.35 ms a context against 2.2 ms; the site's cardinal tables take 0.55 s instead of 3 s.
  `tests/test_cardinals_native.py` compares the two (paths in order of first relation, strictness,
  trails, values, errors, pickling) on random contexts and (integration) on every context the real
  content's validation and cardinal tables deduce from.
- **Page scan for the site check** (`site/check.scan_text`, flag `check.NATIVE_SCAN`; reference
  `html.parser` with `check._PageAndResources`). The scanner covers a conservative subset of
  HTML and returns None (the page is parsed by `html.parser`) wherever `html.parser`'s behaviour is
  subtle or differs between Python versions; character references are decoded by Python's own
  functions. `tests/test_site_scan.py` compares the two on snippets and random markup, and
  `tests/test_site_data.py` on a sample of the real site's pages (none may be handed back).

- **Front matter and other plain YAML** (`yaml_load.safe_load_yaml`, which every loader of
  `content/` uses; reference `yaml.safe_load`). `_query.yaml_subset` (`tbe_kernels::yamlsubset`)
  reads only documents written entirely in a short list of constructs (block mappings with plain
  keys, block sequences, one-line plain and quoted scalars, one-line flow collections, evenly
  indented `|`/`>` scalars; booleans, null and decimal integers resolved as PyYAML does) and
  returns `NotImplemented` for anything else (comments, multi-line scalars, tags, anchors, tabs,
  floats, dates, ...), which libyaml or PyYAML then parses as before. It reads about 95% of the
  content's files, eight times faster than libyaml with PyYAML's constructor.
  `tests/test_yaml_load.py` compares it with `yaml.safe_load` on real front matter and on random
  edits of it; widen the subset only with the same comparison run at length.
- **Reading the content's files** (`yaml_load.front_matter_tree`, used by `content.load_content`
  through `content._front_matter`; reference `content.split_front_matter` of `Path.read_text`,
  one file at a time). `_query.front_matter_tree` (`tbe_kernels::frontmatter`) walks the content
  root once and reads, splits and parses every `*.md` file under it (a few threads that live
  only for the call: no thread pool, since a process may fork after loading), returning
  `{str(path): (front matter, body)}`. It takes a file only when nothing is in doubt (valid
  UTF-8, no carriage return, both `---` lines, a front matter in the YAML subset that is a
  mapping) and leaves out every other one, which the loader then reads as before, so the errors
  and problem messages are the reference's own. The loader lists directories by name
  (`content._md_names`, `_scan`) instead of sorting `Path` objects. `tests/test_yaml_load.py`
  compares the reader with the reference on awkward files, generated ones and the whole content,
  and its whitespace with `str.isspace`; `tests/test_content.py` compares a load with and
  without it.
- **Candidates of the sparse studies** (`sparse_studies.enumerate_candidates`; reference the same
  function's loop over a SAT solver's models). The candidates are the projections of the models
  of the implication theory onto a study's properties, a set fixed by the clauses, listed in
  order. `_query.Projector` (`tbe_kernels::satproject`) is prepared once for a content
  (`candidate_projector`) and finds each study's set by a depth-first search over the study's
  variables with unit propagation, clause counters that tell when the remaining variables can
  all be false, and the clauses that differ in one literal kept as implications. It has no
  clause learning, so it stops at a budget of steps (`_PROJECTION_BUDGET`) and the solver is
  asked instead. The independent check of a manifest (`check_projection`) still uses a SAT
  solver. Rust unit tests compare it with brute force; `tests/test_content.py` with the solver
  on random theories, and `tests/test_content_data.py` on every study of the content.
- **Conditional refutations** (`sparse_studies.conditional_refutations`). The multi-step
  search uses the same ZFC implication clauses as projection, without the extra profile
  clauses. A selector for each conditional theorem enables it in the appropriate axiom
  contexts. First try all the selectors together. A model here witnesses satisfiability
  under every subset, even if the combined axioms have no joint consistency evidence.
  Any conflict at this stage simply puts the candidate in the next batch.
  `_query.Projector.inconsistent_rows` propagates each remaining candidate once, then
  tests its contexts independently, undoing the assumptions and search decisions after
  each test. The only pairs it skips are those admitting a model. PySAT still checks every
  possible contradiction and supplies the core used to identify theorems and assumptions.
  Both routes find the same conflicts, but after a different sequence of solves the solver
  may choose a different, equally valid core.
  If the search exhausts its budget, PySAT handles the full table. The Rust tests compare
  every pair with exhaustive truth tables on small formulas. `tests/test_sparse_studies.py`
  checks the replay, budget fallback and absence of a native extension.
- **Digest of the mathematical records** (`sparse_studies.input_digest`; reference
  `json_digest` of `_mathematical`). `_query.mathematical_json` writes the same JSON text
  (sorted keys, `json.dumps` escapes) in one pass over the records and returns `None` for any
  value outside the plain kinds (a float, a set, a key that is not a string, a subclass, ...),
  for which the reference runs. Compared in `tests/test_content.py` (random values and
  records) and `tests/test_content_data.py` (the content).
- **Operator edges by unit propagation** (`profile_dag.OperatorEngine.evaluate_edge_literals` and
  `evaluate_edge_literals_each`; reference `_edge_literals_reference`, PySAT's
  `Solver.propagate`). `_query.UnitPropagator` (`tbe_kernels::unitprop`) propagates assumptions
  over a clause set as a solver does that was only given the clauses (the literals the clauses
  give on their own are left out of the answer). One propagator serves every operator of an
  arity: the theory about the arguments and the result once, and each operator's own transfer
  clauses with a selecting literal that is *given*. An operator that already has a solver (the
  exact backbone and `compile_bitwise_sum` solve with it, and a solver also propagates what it
  learnt) is still answered by that solver. Compared in `tests/test_profile_dag.py` (random
  clause sets against Glucose; operators and rows of the content against fresh solvers).
- **Knuth–Bendix normal forms and coset enumeration of the finite T₀ tools**
  (`tools/finite_t0_group_certificates.py`: `KnuthBendix.normal_form`, reference
  `normal_form_reference`; `tools/finite_t0_reduce.py`: `todd_coxeter`, reference
  `todd_coxeter_reference`; `tools/finite_t0_rules_groups.py`: `coset_enumerate`, reference
  `coset_enumerate_reference`). `_query.RewriteTrie` (`tbe_kernels::rewrite`) mirrors the rules
  of a system (the class tells it of each rule added, removed or rewritten) and computes normal
  forms; `_query.todd_coxeter` (`tbe_kernels::cosets`) is the HLT enumeration step for step, so
  it returns the same table. The tools import the kernels if the package's extension is
  importable and run the references otherwise (as standalone scripts do). A `time_limit` does
  not interrupt a kernel call; it ends right after it. Compared in
  `tests/test_finite_t0_group_certificates.py`, `tests/test_finite_t0_reduce.py` and
  `tests/test_finite_t0_rules_groups.py` on random presentations.

- **The query data and the site's data files** (`query_kb.compile_kb`, `Site.write_data`,
  `Site.grid_client_data`; flag: the environment variable `TBX_KB_REFERENCE=1` selects the
  references, `content_lean.kb_reference`). Four kernels, each of which declines what it cannot
  reproduce (the reference then answers):
  - `_query.LeanIndex` (`tbe_kernels::kbindex`) holds the index of the hand-written Lean
    library (`content_lean.native_index`: declarations, imports, instance modules, theorem
    signatures and companion space modules, each module scanned by `leanscan`) and answers
    `resolve` (the modules a Lean expression needs; reference `query_kb._python_mod_resolver`),
    `mods` and `sig` without Python tables being made; `content_lean._hand_written_index`
    builds its tables from it when a tool asks for them (reference `_scan_hand_written`). For
    the repository's own library each module's scan is kept in `work/site-cache/lean-index.bin`
    by the file's modification time and size, so a build reads only new and changed files
    (0.07 s instead of 0.9 s for 2,719 modules; without the cache the files are scanned on up
    to eight threads of the call's own). `resolve` returns None for a text with a letter or
    digit outside ASCII directly before a name, where Python's `\b` decides.
  - `_query.kb_row_props` is the loop over each row's derivations (the true and the false
    properties of a space); `_query.grid_rows` is the grid's loop over every cell (the letters
    of each space's row, its independent and its expected columns).
  - `_query.json_dumps` writes the text of `json.dumps` (key order, separators, escapes;
    `float.__repr__` for floats) for dicts with string keys, lists, tuples, strings, integers,
    finite floats, booleans and None, with the escapes of `site.build.json_script` on request,
    and returns None for anything else.
  The catalogue's statements are taken apart once (`query_kb._problem_shapes`: what of the
  profile extraction does not depend on the content; a content then only looks the parts up),
  and the shapes are kept in `work/query_kb_cache/shapes_<digest>.json`, named by a digest of
  the catalogue, the Lean files it names and `query_kb.py`. The solution files and the
  catalogue that `open_problems` has read are not read again when unchanged
  (`open_problems.solution_closes`, `read_catalogue_json_digest`). `TBX_SITE_CACHE=0` turns
  both kept files off. Compared in `tests/test_query_engine.py`: the full query data of the real
  content, bytes equal (`test_query_data_kernels_match_reference`), the index and `resolve` on
  a small library, the JSON writer against `json.dumps`, and the grid's rows on the fixture
  content.

The site's other native parts (Markdown, Lean highlighting, the catalogue's notation, the TeX
lint's acceptor, the page renderers) are described under "Native rendering" in
`docs/agents/site.md`; each has a Python reference or parser that a test compares it with.

A change to either must keep the reference and the kernel in step (`cargo test -p tbe-kernels`
for the Rust unit tests).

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
their own and that `tests/test_sparse_study_data.py` shares the group of
`tests/test_content_data.py` (`_WITH`); the heavy groups start first. The tests of
`tests/test_site_data.py` that read only the pages of the built site (its fixture `site_pages`,
listed in `_SITE_PAGES`) are a group of their own, so that the longest chain of the suite, the
real build and the tests of its model, is shorter: the building worker (fixture `built`) records
the result of its build in a directory of the run's temporary directory, the scheduler offers
the group to the next free worker once a test of the builder has finished (`_AFTER`; before
that it is last in the order), and `site_pages` waits for that record, failing if the build
failed, if its process died or after `$TBX_SITE_WAIT` seconds (900). There is still one build:
in a single process, or when only those tests are selected, `site_pages` uses `built` itself.
(`xdist_group` marks have no
effect: xdist 3.8 cannot tag pytest 9.2's node ids.) The two files of that shared group read the
session fixture `real_content` (the real content, loaded once per worker process), so the
second finds on it the rows the first derived. Other files whose tests only read the real
content use the same fixture and share it when they land in the same worker; a test that
changes the content or must see its rows derived (`tests/test_native_propagation.py`) loads its
own. (Measured 2026-12-20 on 4 cores: the fixture is loaded in three workers, 0.6 to 1.1 s each,
the fourth holding the site; the four workers finish within 2 s of each other, the site's
worker running nothing else. One group of every file that reads `real_content` would save two
loads and make a second chain as long as the site's, so the groups are left as they are.)

`tests/conftest.py` raises the cyclic collector's threshold for the test processes
(`gc.set_threshold(100_000, 20, 100)`): a worker holds millions of live objects (the real
content and its rows, the site's model), and with the interpreter's thresholds a fifth of the
time of the real-content tests went to collections that found nothing (4.7 s of 23 s for four
such files in one process, 1.5 to 2 s after; the same peak memory).

**Tests that already passed are not run again** (`tests/result_cache.py`, local runs only). Each
passed test is remembered under a content digest of its inputs, and a later run deselects the
tests whose digest is unchanged ("N test(s) not run" in the summary). A test module's inputs are
the Python modules it imports, directly or through others, plus the base every test shares (the
project files, the Rust sources and built extension, `tests/` data, templates and other non-Python
files of `src/` and `tools/`); a module seen (by an audit hook) to read other code is keyed on all
the code, one that reads `content/`, `data/`, `lean/`, `notes/`, `monographs/`, `journal/` or
`staging/` (or has `integration` tests) is keyed on the data as well, one that starts another
program or forks (the hook does not see what a child reads) is keyed on everything, and one that reads other untracked files under `work/` or
`references/` is never cached. Results live in `work/test-cache/` for at most a week, the last
four passing input states of each test, so undoing an edit does not run its tests again. `--no-test-cache` or `TBX_TEST_CACHE=0` runs everything;
continuous integration (`CI` set) always does. So after an edit, `uv run pytest` runs what the
edit can affect: nothing changed is a few seconds, a content edit reruns the data-dependent
tests, an edit to one tool reruns the tests that import it.

The real-site tests build into `work/test-site/` with the incremental site cache
(`tests/conftest.py::real_site_dir`), so the strict build is made again only when a build input
changed (`TBX_SITE_CACHE=0` builds into a temporary directory from scratch; when such a run
passes, `tests/conftest.py::pytest_sessionfinish` removes the sites from the temporary directory
in a process it does not wait for. pytest keeps the temporary directories of the last three runs
and removes the one before them as a run finishes: left there, a real site, 25,000 files and
2 GB, added about 10 s to the end of the third run after it and held 2 GB of disk until then).

The full suite includes one strict build of the published site (`tests/test_site_data.py`). The
build checks every page and link (the builder fails on any problem; `BuildResult.checked_pages`
is the number of pages its check resolved) and, with `scan_resources=True`, makes the
external-resource scan from the same parse. The draft mode is tested on the synthetic fixture
only. Site builds started from the tests use `$TBX_SITE_JOBS` processes; under xdist
`tests/conftest.py` sets it, unless set, to 1, because each render process holds its own copy
of the site (about 3 GB). The suite
also covers canonical validation, the grid, all study checks, pinned source
differences, SAT projections and witness replay. A passing full
run supplies those local gates without rerunning the equivalent standalone commands on
unchanged inputs. Compilation, lint and the [compiled catalogue checks](../verification.md) run separately. Follow the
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
differences and study projections. `tests/test_site.py` (fixture) and
`tests/test_site_data.py` (the real site) test the site. Unit-test fixtures in `tests/fixtures/` (and the variants
built by `tests/study_fixtures.py`) are synthetic toy data, never book or π-Base data.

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

All 948 implications in the pinned snapshot follow from Lean-checked catalogue
rules. The integration test checks each implication in isolation, using its signed premises as input
and requiring its own source ID as the reason for the conclusion. When
refreshing the snapshot, use the missing-proof report to identify any new
obligations before integrating the update.

`uv run python -m topology_by_example.pibase_theory` lists every theorem of
the pinned snapshot in the canonical property vocabulary. Each entry includes
its signed hypotheses and conclusion and the canonical theorem IDs supporting
its deduction. Use `--missing` for queries without a proof. An empty support
list means that the search did not find a proof from the available rules.
It says nothing about the truth of the implication.

`uv run python -m topology_by_example.pibase_theory --deduce locally-countable p-space`
runs the canonical unit propagation engine restricted to the replayed implications.
Prefix a property with `~` to negate it, quoting the argument in the shell.
Assumptions are hypothetical. Each derived fact cites a π-Base theorem ID.
The ordinary space profiles continue to cite the underlying canonical results.

The replay translates property cross-ids with their signs, including the
reversal between meagreness and second category. It allows an explicit
nonemptiness hypothesis by translating it to the negation of emptiness.
It excludes other side conditions and additional axioms. A SAT solver selects
canonical implications. Lean checks the original implications as part of the
[catalogue check](../verification.md). An independent Python test uses only
the selected rules to rule out a counterexample to each source statement.
It propagates forced literals and checks both cases when propagation stalls.

For example, `T000186` follows from these rules and takes local countability
to countable tightness. The source
statements are adapted from [π-Base/data](../../data/sources/pi-base/NOTICE.md)
under CC BY 4.0.
