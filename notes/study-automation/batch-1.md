# Study automation: first execution batch

The owner activated the study-first goal on 2 December 2026. This batch implements
milestone 1 of [the current plan](../../plans/unified-completion.md): one resumable
study update, before dispatching new mathematical constructions.

## Evidence and scope

Verified at the preceding checkpoints: 1,077 canonical candidates; 418 witnesses
in the historical merged certificate and six additional full-row witnesses whose
Lean proofs compile; 424 known patterns in total. At the start of this batch the
latest candidate cover and all 424 witnesses had not been checked together.
The full Python gate at `3d69c46d` passed 1,017 tests. Canonical Lean inputs have
not changed since the recorded clean build/lint at `a4311c9e`.

Existing components supply canonical projection, Lean-only construction closure,
strict recipe replay, atomic search checkpoints, proof export, sparse bundle
generation and verification. The historical full witness module is about 21 MB;
unchanged updates must reuse it. A generated or source-assisted claim cannot
become a checked outcome by changing a JSON status.

## Ownership and acceptance

- `study_update` owns `tools/study_update.py` and, if needed, the new
  `src/topology_by_example/study_runs.py` helper. Deliver one executable workflow
  with fixed study identity, current canonical projection, replayed seed inputs,
  bounded explicit search, durable artifacts, interruption handling and optional
  bundle verification. The initial certificate path is unconditional; unsupported
  conditional configuration must fail explicitly rather than lose assumptions.
- The coordinator owns `tests/test_study_update.py`, user documentation, real
  baseline execution, independent review, integration and global checks.
  No mathematical worker is assigned until measured obligations justify one.

Independent small fixtures check projection completeness despite incomplete or
source-filtered input inventories; current witness replay; changed-fact and
changed-spec invalidation; fixed-context isolation; explicit continued search;
checkpoint recovery; file locking; artifact tampering; and separation of
unverified generation from actual compiler success. Unchanged reruns must avoid
repeating SAT/search/rendering and must reuse only matching checked artifacts.

The real acceptance run uses the existing inventory as recipe suggestions and
the spec's durable recipe file, independently recomputes current candidates, and
checks the merged bundle. A second unchanged run measures reuse. If these expose
a regression, fix the responsible component and rerun the affected check. Run
one full Python gate after the batch is coherent; reuse unchanged library checks.
CI is observed asynchronously and never blocks subsequent work.

## Verified outcome

Implemented [the resumable workflow](../../docs/study-update.md) and independently
checked it with 20 focused tests. They exposed and fixed a stale-cache case:
after changed facts removed every complete witness, an old verified bundle could
otherwise have been reused. The workflow now withdraws that bundle's artifact
references and current verification evidence. Tests also cover tampering, failed
verification, explicit continuation, context changes, limits and concurrent use.

The real acceptance command was:

```sh
PYTHONPATH=src:tools python tools/study_update.py \
  --spec notes/connectedness-separation-study/study.yaml \
  --inventory work/unified-execution/batch5/study-inventory.json \
  --output-dir work/study-automation/batch1/run \
  --module-prefix TopologyByExample.Slices.ConnectednessSeparationCovering \
  --verify --progress
```

This checked the current **1,077-candidate, 424-witness** cover, shared witness
proofs and classification together, with warnings treated as errors and standard
axiom checks. All three compiler logs are empty. There are **653 unclassified
candidates**; no new mathematical row was claimed by this orchestration batch.
The six previously separate witnesses are now included in the merged certificate.
The study remains unpublished.

| Stage | First update | Unchanged update |
| --- | ---: | ---: |
| Fingerprinting | 0.253 s | 0.546 s |
| Load / projection | 1.560 / 0.047 s | Reused |
| Recipe replay | 18.705 s | Reused |
| Search bookkeeping, no expansion | 0.135 s | Reused |
| Materialization / proof generation | 0.191 / 4.112 s | Reused |
| Lean verification / dependency readiness | 690.941 s | 7.479 s |
| Complete subprocess wall time | **716.399 s** | **8.197 s** |

The first run retained 8,853 normalized recipes and reported 228 skipped recipe
entries. Skip counts include input audit entries and are not counts of distinct
spaces. The second invocation reused the inventory and exact compiled evidence;
it performed no new projection, replay, expansion or rendering. Input digest:
`66fb5868ccc3c5c22f46f907be3072ee262599913403d32ef3ce32c43dc95173`;
canonical mathematical digest:
`13c6742dae516edef2471b63065262756ad1ff884711441e8bbe234c82fb813e`.

The full Python gate passed **1,037 tests in 283.31 s**, including content,
generator freshness and both site modes. Its two site fixtures took 59.29 and
58.37 s; the real frontier invariant took 35.31 s. It overlapped the first Lean
certificate check, so these are workflow timings, not isolated performance
benchmarks. Unchanged canonical Lean inputs reuse the clean build/lint evidence
at `a4311c9e`; no Mathlib or library rebuild was run. Logs and acceptance records
remain under ignored `work/study-automation/batch1/`.

## Next measured work

An exploratory replay of 2,565 incomplete recipes took 8.76 s. Of these, 1,238
match at least one remaining study projection. One-fact completions involve 79
distinct remaining rows; bundles of at most three facts involve 247. These are
hypothetical alternatives, not gains: a fixed recipe can realize only one full
row, and missing assertions can be false or conflict with hidden properties.
The opportunity-report parcel will add full-context consistency checks, exact
statement IDs, row unions and explicit alternative-completion accounting.

The current small positive strata are metrizable 3, completely metrizable 1,
zero-dimensional 5, totally separated 14 and perfectly normal 19. Product arc
connectedness and covering properties provide concrete missing-fact clusters.
Do not start a theorem package until its precise obligations are inspected.

A further avoidable cost was identified for the next parcel: adding redundant
recipes can trigger rendering even when the selected generated proofs are
identical. Preserve matching verification evidence in that case. Any subsequent
proof-cache optimization must bind source bytes, dependencies and compiled
artifacts; never weaken the evidence boundary to save compilation time.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
