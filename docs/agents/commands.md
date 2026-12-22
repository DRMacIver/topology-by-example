# Command reference

Part of the agent guide; start at [`AGENTS.md`](../../AGENTS.md), which lists the everyday commands. This is the
full list; the tools themselves are described in [`tools.md`](tools.md), [`../knowledge-tooling.md`](../knowledge-tooling.md)
and [`../theory-pipeline.md`](../theory-pipeline.md).

```sh
uv sync
uv run pytest                                          # unit tests + data-integrity tests, in parallel (-n 0: serial, or one test)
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
uv run python -m topology_by_example.rows project --properties p1,p2,... [--ambient a1,...] [--count-only]  # ad-hoc Rust SAT projection / #SAT
uv run python -m topology_by_example.content grid [--format json]             # every space x property cell
uv run python -m topology_by_example.content space sorgenfrey-plane           # a derived row with derivations
uv run tools/gen_content_check.py [--check]            # regenerate (verify) the Lean checks of content/ and the slices
uv run tools/gen_mathlib_crosswalk_check.py [--check]  # regenerate (verify) the Lean check of the Mathlib crosswalk
uv run python -m topology_by_example.enumerate --preset S1 -o work/enumerate/S1.txt   # exploratory
uv run python -m topology_by_example.frontier --max-size 6 -o work/frontier/frontier-size6.txt   # minimal unresolved combinations
uv run python -m topology_by_example.sampling sample -n 20 --seed 1   # random rows: minimal unwitnessed combinations (also query, briefs, ingest, prune, progress)
uv run python -m topology_by_example.remaining --pibase S000063 [--book N] [--assume p,~q] [--format json]   # what remains for a space
uv run python -m topology_by_example.remaining <space-id>      # the same for a space in content/ or staged
uv run python -m topology_by_example.remaining --all           # progress report over every space and source space
uv run python -m topology_by_example.remaining --gaps [--properties p,P000022]   # π-Base theorems that would pay
uv run tools/lean_index.py build | search | digest | resolve | harvest   # Lean signature index, dialect lookup & theorem harvester
uv run tools/theory_pipeline.py update --audit         # recheck harvested rules, replay proofs and compare with cold SAT
uv run tools/theory_pipeline.py prove --from dyadic,radial --want metrizable
uv run tools/textbook_import.py audit | scaffold | check | list   # Tier-2 raw textbook imports under lean/Textbooks/
uv run tools/neighborhood.py nearest | what-if | cross-join       # space neighbors, impact oracle & literature/Lean cross-join
uv run tools/sharpness.py [--property P] [--search] [--sources]   # theorem sharpness & redundant-hypothesis miner
uv run tools/mine_conjectures.py transfers | implications [--try-refute]   # operator-transfer & implication conjecture miner
uv run tools/expand_open_problems.py mine | admit      # mine & admit triaged open-problem batches into FrontierMined/Admissions.lean + catalogue.json
uv run tools/pick_problem.py [--bias uniform|flagship|accessible|frontier|zfc|short] [--format text|json|prompt]   # pick random open problem(s)
uv run tools/gen_field_guides.py --out work/field-guides          # compact conceptual cheat-sheets (operator matrix, taxonomy, atlas, gaps)
uv run tools/new_space.py <id> --name "…" --pibase S…          # scaffold staging/spaces/<id>/ (+ Lean stub in Wip/)
uv run tools/new_space.py <id> --check | --promote             # check a staged space; move it into content/
uv run tools/new_space.py <id> --family F --hypothesis c --witness X=ℕ --example "the natural numbers"   # a member
uv run tools/new_space.py <id> --new-family --name "…"         # scaffold a new family in staging/families/<id>/
uv run python tests/big_fixture.py OUT_DIR                     # synthetic 230 x 44 x 600 tree (with families), for timings
uv run python -m topology_by_example.site build [--out DIR] [--strict] [--jobs N]   # the static site (default _site/); Lean-verified results only
uv run python -m topology_by_example.site build --drafts --out _site_drafts   # local review build, with unformalised material
uv run python -m topology_by_example.site serve [--build] [--port N]   # preview at http://127.0.0.1:8000/_site/index.html
(cd lean && lake exe cache get && lake build)          # build the Lean library (never Mathlib from source)
(cd lean && lake lint)                                 # environment linters (docBlame, simpNF, ...)
uv run tools/lean_cache.py seed [--from PATH] [--dry-run] [--copy-mode plain]   # warm lean/.lake for a new worktree, cloned from the closest checkout
uv run tools/lean_cache.py build [lake build args] [--no-publish]   # lake build --wfail via the shared artifact cache; publish our modules only if green
uv run tools/lean_cache.py status | prune | clean      # the shared Lake artifact cache: size, unlinked artifacts, delete
```
