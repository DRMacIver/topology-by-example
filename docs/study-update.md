# Resumable study updates

`tools/study_update.py` runs the existing candidate projection, construction
search, witness exporter and Lean certificate checker as one resumable job.
It writes research artifacts to a managed output directory. Publication and
changes to canonical content remain separate integration steps.

Before commissioning a new construction or obstruction proof, query the
[textbook result index](../notes/literature-index/README.md) with the unresolved
property combination and relevant construction names. Its unformalised claims
are research leads only: inspect the cited passage, check definitions and all
hypotheses, and include the entry ID and exact reference in the proof brief.
An empty result means the index found no lead, not that the combination is open
or impossible. Accepted mathematics enters the existing formal workflow after
proof checking; the index never supplies canonical premises.

## Run the current study

From the repository root:

```sh
mkdir -p work
uv run tools/study_update.py \
  --spec notes/connectedness-separation-study/study.yaml \
  --inventory work/unified-execution/batch5/study-inventory.json \
  --output-dir work/study-update/current \
  --module-prefix TopologyByExample.Slices.ConnectednessSeparationCovering \
  --verify --progress > work/study-update-result.json
```

The historical inventory is optional seed material: omit `--inventory` if it is
unavailable. Its saved candidate list and source claims cannot exclude current
canonical candidates. Every accepted seed is replayed against current facts.
The spec's `witness_file` is always included, resolved relative to the spec;
`--recipes-file FILE` adds another recipe file. Keep inputs outside the managed
output directory.

The default performs **no new search expansion**. It still loads and replays
inputs on the first run, derives the canonical candidate set, renders shared
proofs, and, with `--verify`, compiles them. Repeat the same command to reuse
matching artifacts. An unchanged verified run skips projection, seed replay and
proof rendering, checks that Lean dependencies remain ready, and reuses matching
compiled certificates. It does not rebuild Mathlib or the canonical library.
Adding recipes can require replay and rendering; if the selected generated
proofs and manifest are still identical, their checked evidence is retained too.

To request more search, add, for example:

```sh
--search-steps 2 --max-evaluations 100000 --seconds 45
```

Budgets apply to each additional step; loading, replay, rendering and checking
are outside the expansion time budget. The search preserves full property and
condition information, including useful incomplete witnesses. A step stops when
its budget is reached, all candidate queries have witnesses, or the recorded
construction calculus is exhausted. None of these is a claim that arbitrary
topological spaces have been exhausted. `--limit` bounds candidate enumeration
and fails rather than silently truncating it.

## Read the result

`--progress` writes phase messages to stderr; stdout contains the detailed JSON
run record. For a compact result read `summary.txt` in the output directory.

| Artifact | Purpose |
| --- | --- |
| `run.json` | Input digests, phase, timings, counts, artifact hashes and verification evidence. |
| `candidates.json` | Current canonical candidate projection, independently recomputed from Lean-status theory. |
| `inventory.json` | Replayed witnesses and remaining candidates, including incomplete recipes and rejected/stale seed diagnostics. |
| `recipes.json` | Normalized recipes, input provenance and generated-proof references. |
| `search.json` | The resumable full-state construction search. |
| `bundle/` | Shared witness proofs, candidate coverage, classification, manifests, compiler logs and checked output. |

Counts distinguish replayed witness patterns, generated proofs and checked
patterns. The legacy inventory field `verified_patterns` means current replay
using Lean-status declarations; **current compiler success is recorded by
`run.json`'s `checked_patterns` and verification evidence**. Generated manifests
remain `generated-unchecked`, even after the separate verification succeeds.

Without `--verify`, an invocation reports zero currently checked patterns. Any
earlier success is historical evidence, not a fresh assertion about dependency
readiness. With `--verify`, successful checking or valid checked-artifact reuse
sets the run status to `lean-verified`. Compilation failure cannot retain a
successful current status. No invocation marks the study published.

## Resume and invalidate

Use one output directory per study identity, ordered property list and Lean
module prefix. A concurrent writer is rejected. Files are installed atomically;
Ctrl-C checkpoints completed search progress. Repeat the command after a failure
to replay its safe checkpoint and retry unfinished stages. A hard process kill
can lose work since the last completed checkpoint.

Changed facts, recipes, implementation or Lean inputs invalidate affected reuse.
Changed source facts are replayed rather than inherited as claims. Hash-mismatched
artifacts are regenerated; a corrupt run manifest fails explicitly. Changing the
study identity, property order or module prefix requires a new output directory.
Do not edit generated artifacts or share this managed search file with another
running search command.

If verification reports stale dependencies, prepare the pinned cache and current
library once before retrying. Follow the repository's Lean rules: never change
the pin or compile Mathlib from source. A Python-only workflow change does not
itself require a clean library rebuild.

This workflow supports unconditional study certificates only; nonempty
spec assumptions are rejected. Use the [conditional study workflow](study-conditional.md)
to add separately checked assumption contexts without rebuilding this cover.
Conditional construction queries are also available through
[the construction search](construction-search.md). A study with no
complete witness is recorded as `discovered-unexported`, because the current
sparse bundle format requires at least one witness. Remaining candidates are
unclassified: search failure supplies neither nonexistence nor a literature-open
claim.
