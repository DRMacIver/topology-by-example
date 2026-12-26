# Updating a study

Use the resumable Python search to discover new recipes. The verification
step independently enumerates candidates and replays selected recipes.
Run the [catalogue checks](verification.md) after adding original evidence.

## Run the current study

From the repository root:

```sh
mkdir -p work/study-update
uv run python -c 'import json; m = json.load(open("content/certificates/connectedness-separation-covering/witnesses.json")); print("\n".join(w["recipe"] for w in m["witnesses"]))' \
  > work/study-update/certificate-recipes.txt
uv run tools/study_update.py \
  --spec notes/connectedness-separation-study/study.yaml \
  --recipes-file work/study-update/certificate-recipes.txt \
  --output-dir work/study-update/current \
  --verify --progress > work/study-update/result.json
```

The first command seeds the run with the canonical certificate's selected
recipes, one per line. The spec's `witness_file` is always included, resolved
relative to the spec; `--recipes-file FILE` adds another recipe file. A historical
inventory can also be passed with `--inventory FILE` as optional seed material;
its saved candidate list and source claims cannot exclude current canonical
candidates. Every accepted seed is replayed against current facts. The inventory
retains all verified recipes for a row.

Recipes can use a proved existence statement, either as a whole witness such
as `solution(tbe-op-0001)` or as an argument of a construction. The number here
is illustrative. The statement must describe a single space and have a full
positive resolution. Only its signed conclusions are available as initial
facts. Standalone proofs use the same unguarded implications as the installed
study checker. A construction may also use side conditions proved from the
facts of its arguments.

The run records the current statement and proof declaration for each requested
solution, including the absence of an eligible proof. Resume rechecks these
inputs before reusing results. A skipped, refuted or half-resolved problem
cannot supply a space.

## Reading the run

The output directory contains `run.json`, `candidates.json`, `inventory.json`,
`recipes.json`, `search.json` and `summary.txt`. The status `checked` records
successful SAT comparison and recipe replay. The directory is scratch space.
Run the command again with the same directory to resume. Use `--search-steps`,
`--max-evaluations`, `--max-states` and `--seconds` to bound additional search.
The candidate limit fails explicitly if the projection is too large.

## Publishing

Keep only selected unconditional recipe and pattern pairs in `witnesses.json`.
Store conditional recipes with their assumptions in the study record.
Follow the [sparse study guide](agents/sparse-studies.md) and rerun the
study replay. The full test suite also checks content, source differences
and site builds. A missing recipe stays unresolved unless a recorded
mathematical result decides it.

## Ambient hypotheses

For a study such as `notes/homeomorphism-groups-study/study.yaml`, the
`ambient: [t0]` requirement applies to every candidate and every witness.
The search can use a space outside the ambient class as an ingredient.
Only a construction with positive evidence for each ambient property
can witness a profile. Changing the ambient list requires a fresh output
directory, including when resuming a study run made before ambient support.
