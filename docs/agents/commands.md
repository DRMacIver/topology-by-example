# Command reference

Part of the agent guide; start at [`AGENTS.md`](../../AGENTS.md), which lists the everyday commands. This is the
full list; the tools themselves are described in [`tools.md`](tools.md), [`../knowledge-tooling.md`](../knowledge-tooling.md)
and [`../theory-pipeline.md`](../theory-pipeline.md).

```sh
uv sync
uv run pytest                                          # unit tests + data-integrity tests, in parallel (-n 0: serial, or one test)
uv run pytest --no-test-cache                          # ... including the tests that passed with the same inputs before
uv run pytest -m 'not integration'                      # broad synthetic development checks
uv run python -m topology_by_example.check             # validate steen-seebach-2e (the default)
uv run python -m topology_by_example.check --source pi-base   # validate the pi-Base snapshot + deduction
uv run python -m topology_by_example.compare_pibase [--format text|csv|json] [-o FILE]
uv run python -m topology_by_example.compare_pibase --write-disagreements   # re-pin after reviewing changes
uv run tools/import_pibase.py [--check --import-date D]   # (re)import pi-Base from work/pi-base/data
uv run python -m topology_by_example.check --source steen-seebach-2e --strict --fill-in
uv run python -m topology_by_example.export [--source ID] [--format csv|json] [-o FILE]
uv run python -m topology_by_example.compare A B [--format text|csv|json] [-o FILE]   # any two chart layers
uv run tools/assemble_charts.py --source ID [--check]  # rebuild (or verify) charts/*.csv
uv run python -m topology_by_example.content check     # validate content/, grid, slices, source differences
uv run python -m topology_by_example.content decide --slice s1 --row 101101   # or by literals, one per property:
uv run python -m topology_by_example.content decide --slice s1 --row first-countable,~second-countable,separable,lindelof,~metrizable,t2
uv run python -m topology_by_example.content table --slice s1 [--format json] # every row with its result
uv run python -m topology_by_example.content status --slice s1                # status roll-up (JSON)
uv run python -m topology_by_example.rows summary [--sparse-only] [--format table|json|csv|md]  # Rust-backed independence-aware unresolved counts across all studies
uv run python -m topology_by_example.rows marginals|pairs|group-by|splits|gaps|implications|list|axioms|neighbors|witness-targets|generators <study> [--status unresolved|zfc_open|...] [--where EXPR]
uv run python -m topology_by_example.rows pockets [<study>|--all] [--exclude-open-problems] [--max-rows 15]  # low-count SAT-simplifying pockets
uv run python -m topology_by_example.rows check (<study>|--all) EXPR              # what-if clause impact & witness counterexamples
uv run python -m topology_by_example.rows discover [<study>|--all] [--axioms ...] [--timeout-ms 5000] [--apply]  # parallel Rust witness discovery
uv run python -m topology_by_example.rows near-misses [<study>|--all] [--max-unknown 2] [--timeout-ms 5000]  # rank missing Lean lemmas by rows unlocked
uv run python -m topology_by_example.rows eval <study> <recipe> [--axioms ...]    # evaluate recipe & diff against nearest target row
uv run python -m topology_by_example.rows project --properties p1,p2,... [--ambient a1,...] [--count-only]  # ad-hoc Rust SAT projection / #SAT
uv run python -m topology_by_example.content grid [--format json]             # every space x property cell
uv run python -m topology_by_example.content space sorgenfrey-plane           # a derived row with derivations
uv run python -m topology_by_example.catalogue          # check claims against the compiled library
uv run python -m topology_by_example.catalogue universe-profiles   # ... only the theorems realising the combinations in universe-combinations.yaml
uv run python -m topology_by_example.study_replay       # compare SAT projections and replay recipes
uv run tools/check_awards.py [--orphans]              # check awards, or list possible omissions
uv run python -m topology_by_example.universes count | coverage | table | models | remaining | undecided | targets | unproved | definitions | implications | functions | check  # combinations of properties of ZFC universes
(cd lean && lake env lean --run ../tools/forcing_search.lean --help)   # search the proved forcing constructions for a universe profile; build the Search modules first (notes/forcing/boolean/search.md)
uv run tools/scoring.py check | leaderboard | diff | snapshot   # combinatorial bounds snapshots & row-resolution scoring
tools/bounds_gain.py implication | values | sum-rule | rank | free   # exact gain of a proposed result on the bounds (Python 3.13 + pyganak; invocation in its docstring)
uv run tools/check_solution_points.py --base origin/main        # verify awards, bonuses, and row awards against a base ref
uv run python -m topology_by_example.enumerate --preset S1 -o work/enumerate/S1.txt   # exploratory
uv run python -m topology_by_example.frontier --max-size 6 -o work/frontier/frontier-size6.txt   # minimal unresolved combinations
uv run python -m topology_by_example.sampling sample -n 20 --seed 1   # random rows: minimal unwitnessed combinations (also query, briefs, ingest, prune, progress)
uv run python -m topology_by_example.remaining --pibase S000063 [--book N] [--assume p,~q] [--format json]   # what remains for a space
uv run python -m topology_by_example.remaining <space-id>      # the same for a space in content/ or staged
uv run python -m topology_by_example.remaining --all           # progress report over every space and source space
uv run python -m topology_by_example.remaining --gaps [--properties p,P000022]   # π-Base theorems that would pay
uv run python -m topology_by_example.property_clamp [literal ...] [--limit 1000] [--show N] [--json]   # literals with few allowed profiles, and what is left to settle
uv run python -m topology_by_example.property_clamp compact+t2+almost-discrete        # the same for a conjunction of literals
uv run python -m topology_by_example.property_clamp --at-fixed-size N        # classes nearly determined by cardinality
uv run tools/lean_index.py build | search | digest | resolve | harvest   # Lean signature index, dialect lookup & theorem harvester
uv run tools/theory_pipeline.py update --audit         # recheck harvested rules, replay proofs and compare with cold SAT
uv run tools/theory_pipeline.py prove --from dyadic,radial --want metrizable
uv run python -m topology_by_example.implication_audit --properties notes/property-expansion/properties.txt --recipes notes/property-expansion/sat/recipes.txt --conditional-recipes notes/property-expansion/sat/conditional-recipes.tsv --split compact t2 --out work/recent-audit
uv run python -m topology_by_example.implication_audit --out work/recent-audit --example sigma-discrete-base '~para-lindelof'
uv run python -m topology_by_example.sat_projection --properties notes/property-expansion/properties.txt --split compact t2 --out work/recent-audit/projection.cnf
uv run tools/textbook_import.py audit | scaffold | check | list   # Tier-2 raw textbook imports under lean/Textbooks/
uv run tools/neighborhood.py nearest | what-if | cross-join       # space neighbors, impact oracle & literature/Lean cross-join
uv run tools/sharpness.py [--property P] [--search] [--sources]   # theorem sharpness & redundant-hypothesis miner
uv run tools/mine_conjectures.py transfers | implications [--try-refute]   # operator-transfer & implication conjecture miner
uv run tools/mine_quotient_exclusions.py [--patience N] [--write]   # suggest implications that hold without T0, for the profile theory
uv run tools/expand_open_problems.py mine | admit      # mine & admit triaged open-problem batches into FrontierMined/Admissions.lean + catalogue.json
uv run tools/ambient_survey.py --slice ID [--exclude P] [--assume AX] [--operator OP] [--pairs] [--json F] [--targets DIR]   # unit/pair literals over an ambient: witnessed, refuted, open
uv run tools/redundant_values.py [SPACE ...] [--all] [--changed-since REF] [--greedy] [--json F]   # stored values the rest derives (exit 1 if any)
uv run tools/conditional_row_witnesses.py [--operator OP] [--assume AX] [--verbose] [--json F]   # content spaces witnessing open/half row problems, ZFC or under axioms
uv run tools/pick_problem.py [--bias uniform|flagship|accessible|frontier|zfc|short] [--format text|json|prompt]   # pick random open problem(s)
uv run tools/gen_field_guides.py --out work/field-guides          # compact conceptual cheat-sheets (operator matrix, taxonomy, atlas, gaps)
uv run tools/new_space.py <id> --name "…" --pibase S…          # scaffold staging/spaces/<id>/
uv run tools/new_space.py <id> --check | --promote             # check a staged space; move it into content/
uv run tools/new_space.py <id> --family F --hypothesis c --witness X=ℕ --example "the natural numbers"   # a member
uv run tools/new_space.py <id> --new-family --name "…"         # scaffold a new family in staging/families/<id>/
uv run python tests/big_fixture.py OUT_DIR                     # synthetic 230 x 44 x 600 tree (with families), for timings
uv run python -m topology_by_example.site build [--out DIR] [--strict] [--jobs N]   # the static site (default _site/); Lean-verified results only
uv run python -m topology_by_example.site build --drafts --out _site_drafts   # local review build, with unformalised material
uv run python -m topology_by_example.site serve [--build] [--port N]   # preview at http://127.0.0.1:8000/_site/index.html
(cd lean && lake exe cache get && lake build)          # build the Lean library (never Mathlib from source)
(cd lean && lake lint -- --no-build <Module> ...)      # environment linters, on changed modules only (full lints are blocked)
uv run tools/lean_cache.py seed [--from PATH] [--from-release [TAG]] [--for TARGET] [--subsystems LIST] [--dry-run]   # warm lean/.lake from closest checkout or GitHub Releases
uv run tools/lean_cache.py build [lake build args] [--no-publish]   # lake build --wfail via the shared artifact cache; publish our modules only if green
uv run tools/lean_cache.py status | prune | clean      # the shared Lake artifact cache: size, unlinked artifacts, delete
```
