# Cold Lean build performance

The measured five-study revision builds from scratch on the standard four-CPU
GitHub runner in 25m34s, compared with 52m10s before these changes. This is an
observed reduction of about 51%; the five-minute target was not reached.

## Changes

- Generate the common topology theory once, with proof-provider imports private.
  After integrating the sixth study, this shares 135 coordinates and 888 clauses.
- Share repeated intermediate facts for compound witness spaces between shards.
- Increase Boolean coverage-certificate chunks from 192 to 1,024 nodes, retaining
  kernel checking of every certificate.
- Replace the full library import in the open-problem definitions with targeted
  imports, and add explicit imports to their consumers.
- Restrict expensive arithmetic and simplification tactics to their relevant
  hypotheses. Use a faster Classic Six density test with a Lean proof of
  equivalence to the original test.
- Use synchronous proof elaboration during batch compilation while Lake builds
  independent modules in parallel. Keep asynchronous proofs in the editor.
  Two forcing proofs now use explicit equality transport instead of relying on
  a rewrite tactic's automatic goal closure.
- Add a reproducible build/profile command with local CPU selection, input
  fingerprints, process CPU times and preserved previous outputs. Cold CI runs
  upload its log and JSON results.

## Comparable cold measurements

The control is the five-study revision `d3cb86e8`; the optimized revisions retain
its mathematical inventories. Main gained another study during measurement.
The later six-study integration is a separate validation step, not part of this
cold comparison.

| Revision | Configuration | Compiled project modules | Cold build time |
| --- | --- | ---: | ---: |
| [`d3cb86e8`](https://github.com/DRMacIver/topology-by-example/actions/runs/48194870987) | Unmodified control | 1,661 | 52m10s |
| [`f30b912d`](https://github.com/DRMacIver/topology-by-example/actions/runs/48195784262) | Shared proofs, imports and proof optimization | 1,662 | 36m13s |
| [`44f3054f`](https://github.com/DRMacIver/topology-by-example/actions/runs/48200991867) | Also synchronous batch elaboration | 1,662 | 25m34s |

Cold means no project build artifacts or project cache hits. Mathlib and the
toolchain are prebuilt, as required by this repository. The control log records
1,661 compiled modules and zero replayed project modules. The optimized runs
start without a project build directory and use `lake build --wfail --no-cache`.
The extra module contains the shared topology theory.

The control time comes from its build step. The optimized times come from the
measurement command; their complete workflow steps took 36m18s and 25m38s.
These are individual runs on the same standard four-CPU runner class, not
repeated trials on identical hardware: the intermediate and final runs used
Azure and AWS hosts respectively. Runner size and Mathlib pins were unchanged.

The final measured Lean input SHA-256 is
`139fc504686cd56375c503613950b8d5316133efee77c51e6492b0be4b7667ff`.
It was unchanged throughout both final cold measurements. CI used 5,550.6 user
CPU seconds and 374.4 system CPU seconds, averaging 3.86 busy CPUs out of four.
More scheduling parallelism on that runner offers little remaining capacity.

Locally, the intermediate revision passed a cold build in 10m59s using all 12
CPUs. The final revision passed in 15m10s while another 12-worker Lean build was
active. These timings include different contention and are not an isolated
comparison of scheduling options. The earlier four-thread baseline was 22m24s
on an older, smaller revision. Failed and cancelled experiments are excluded
from the successful measurements above.

A further audit found 6,296 potentially removable cross-study copies among
180,641 generated witness facts, about 3.5%. Sharing these globally would couple
the study builds for a relatively small reduction. The implemented sharing
already removes repeated compound facts within each study.

## Validation and reproduction

The measured Lean inputs passed a complete cold `lake build --wfail` and all 65
environment lint entry points in separate processes. At `6df39636`, with the
same Lean inputs and the profiler follow-up fix, 1,523 local tests passed (one
optional local pi-Base-clone check skipped). The five mathematical study
inventories match the control. Profiling also succeeds after temporary setup
files have been removed, as they are in CI's saved output.

The six-study integration at `bd3ce0a1`, based on main `6b505cca`, also preserves
all six mathematical inventories. It passed `lake build --wfail`, all 84
environment-lint entry points, and 1,524 tests (the same optional local clone
check skipped). Its Lean input SHA-256 is
`0feb0a7e8808d2cc1f26c2dac9a2357ab1084e120362455f81db77038580bd89`.
The integration build reused existing outputs and is not a cold measurement.

From the repository root:

```sh
python3 tools/lean_build_profile.py --cold --threads auto --output work/cold-local
python3 tools/lean_build_profile.py --cold --threads 4 --output work/cold-fixed
```

Choose a new output directory for each measurement. The command checks that
Mathlib is prebuilt and moves the previous project output aside. `--profile
TopologyByExample.Theorems.Example` profiles one module against built imports;
that is not a cold whole-project measurement. Incremental build and lint results
are validation evidence, not cold performance measurements.

## Second optimization pass

The follow-up starts at `2b3cbb49`, after the sixth study and the next Compact
Hausdorff theorem package landed. This is a larger library than the five-study
comparison above. Its mathematical property orders, ambient assumptions,
candidate rows and witnessed rows are preserved by the follow-up.

The retained changes are:

- Share closed side-condition proofs, including family prerequisites, within
  each generated proof module. Each lemma retains its own explicit axiom context.
- Select alternative witnesses by additional proof nodes and carrier-expression
  size, accounting for facts already selected. Comparing with fully proved named
  spaces replaces 18 recipes in the four WIP studies, without adding or removing
  any row. Regenerate their monograph tables and bump their minor versions.
- Give shorter residual clauses greater weight in certificate branching. This
  reduces the combined trees from 94,312 to 89,012 nodes (5.6%).
- Check large witness tables with `Slices.NatTable`. A single structural check
  proves the table's length, endpoint bounds and strict ordering; the kernel
  checks its soundness theorem and every generated certificate.
- Move the pure Boolean work into `CandidateTable`, importing only the generic
  checker. The small `CandidateCoverage` module links it to the shared topology
  theory. It no longer independently imports every general instance provider.
  Lake can schedule the finite checks before the topology proof chains finish.
- Follow indirect space-instance providers when discovering generated imports.
  New witness choices exposed a missing dependency on `LambdaMetacompactness`;
  the generated proofs now explicitly import the required provider.

In a focused 3,073-row experiment, the balanced-table ordering certificate took
2.34 CPU-seconds versus 10.34 for the previous chunked lookup check. This is a
module experiment against built imports, not a whole-project cold measurement.

The experiments also rejected several plausible changes:

| Experiment | Observed result |
| --- | --- |
| Cache topology instances for generated carrier aliases | 19.25 versus 17.86 CPU-seconds on the sampled shard |
| Chunked array lookup tables | 22.18 versus 10.34 CPU-seconds for the ordering experiment |
| `decide_cbv` on the finite ordering checks | Failed after roughly 66–73 CPU-seconds; retained `decide +kernel` |
| Elaborate private facts inside a batch command | 24.64 versus 13.60 CPU-seconds |
| Delay hidden-variable propagation until projection coordinates are assigned | Exceeded 300,000 nodes on a study whose existing certificate had 3,655 |

An unrestricted witness-selection experiment also changed 54 recipes in the
published separation volume. Those choices were Lean-verified, but expanded its
214-space basis to 267 spaces, contradicting the volume's fixed presentation.
They were discarded; the final build retains that volume's original recipes.
Reselection now requires explicit study identifiers so that this publication
constraint can be reviewed separately from proof cost.

An exposure audit found that the large pseudo-arc module's implementation
definitions were already private, while the forcing module's public construction
definitions are explicitly unfolded by `SuslinNSVModel`. Blanket removal of
`@[expose]` was not retained. The remaining handwritten profiles spread their
cost across many tactics and kernel checks; they did not identify another
single expensive tactic comparable to the previous pass's quick fixes.

The frozen baseline cold CI run is
[48270975444](https://github.com/DRMacIver/topology-by-example/actions/runs/48270975444).
Final cold comparisons and validation are recorded after the completed runs.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
