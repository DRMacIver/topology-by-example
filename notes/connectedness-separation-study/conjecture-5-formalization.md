# Conjecture 5: Lean formalization

Completed 4 December 2026 at the owner's request. The final theorem is
[`TopologyByExample.Conj5Complete.exists_counterexample`](../../lean/TopologyByExample/Wip/Conj5Complete.lean).
Its sole hypothesis is `Cardinal.continuum.{0} = Cardinal.aleph 1`.
It constructs a type with a complete metric and proves nontriviality,
biconnectedness, absence of a dispersion point, nonseparability, and
connectedness of the complement of every finite set.

The actual type is `Conj5Complete.Space hCH`. Its metric and completeness are
instances; the principal property declarations are `biconnected_no_dispersion`,
`not_separableSpace`, and `isConnected_compl_finite`. The existence theorem
packages these without requiring any construction data as hypotheses.

The [mathematical construction note](conjecture-5-ch-counterexample.md)
explains the proof. Its final section describes the explicit analytic strip
and metric normalization used in Lean. The separable question is not settled.
All implementation remains under `Wip/`; canonical content, the published
study, and its recorded resolution counts are unchanged.

## Construction and dependencies

| Component | Main modules under `lean/TopologyByExample/Wip/` |
| --- | --- |
| Relative Cantor extension and meager composant saturation | [`Conj5CantorExtension`](../../lean/TopologyByExample/Wip/Conj5CantorExtension.lean), [`Conj5CantorRelations`](../../lean/TopologyByExample/Wip/Conj5CantorRelations.lean) |
| Compact graph avoidance and fusion | [`Conj5CompactGraphCurves`](../../lean/TopologyByExample/Wip/Conj5CompactGraphCurves.lean) |
| Actual transfinite CH carrier and its core intersection property | [`Conj5CHCarrier`](../../lean/TopologyByExample/Wip/Conj5CHCarrier.lean) |
| Explicit strip with dense completed jumps | [`Conj5ThinSeedFormula`](../../lean/TopologyByExample/Wip/Conj5ThinSeedFormula.lean) |
| Polish, totally disconnected seed | [`Conj5ThinSeedPolish`](../../lean/TopologyByExample/Wip/Conj5ThinSeedPolish.lean), [`Conj5ThinSeedDisconnected`](../../lean/TopologyByExample/Wip/Conj5ThinSeedDisconnected.lean) |
| Finite-deletion crossing and port detection | [`Conj5ThinSeedCrossingRays`](../../lean/TopologyByExample/Wip/Conj5ThinSeedCrossingRays.lean), [`Conj5ThinSeedParametrizationTrace`](../../lean/TopologyByExample/Wip/Conj5ThinSeedParametrizationTrace.lean) |
| Cantor parametrizations obstructing every required coloring | [`Conj5CantorHomeomorph`](../../lean/TopologyByExample/Wip/Conj5CantorHomeomorph.lean), [`Conj5ThinSeedParametrization`](../../lean/TopologyByExample/Wip/Conj5ThinSeedParametrization.lean) |
| Complete metric normalization and padding | [`Conj5CompletePieces`](../../lean/TopologyByExample/Wip/Conj5CompletePieces.lean) |
| Complete common-core amalgam and connected finite punctures | [`Conj5MetricAmalgam`](../../lean/TopologyByExample/Wip/Conj5MetricAmalgam.lean), [`Conj5MetricAmalgamConnected`](../../lean/TopologyByExample/Wip/Conj5MetricAmalgamConnected.lean) |
| Actual obstruction family and final assembly | [`Conj5CompleteObstructions`](../../lean/TopologyByExample/Wip/Conj5CompleteObstructions.lean), [`Conj5Complete`](../../lean/TopologyByExample/Wip/Conj5Complete.lean) |

The construction extends the existing Miller continuum and separator modules.
The two research-stage modules `Conj5P1Boundary` and
`Conj5StructureSequential` contain auxiliary results, not assumptions used to
supply the counterexample. No existence axiom, `sorry`, or `admit` was added.

## Independent review and validation

The paper construction received three independent mathematical checks.
During formalization, the Cantor and homeomorphism arguments, graph fusion,
analytic strip, metric amalgam, and final synthesis were written and reviewed
as separate parcels. A final independent review read the assembled dependency
chain, imported the compiled endpoint, and checked an independently restated
existence theorem against it.

The axiom audits of `exists_counterexample`, `isConnected_compl_finite`,
`biconnected_no_dispersion`, and `not_separableSpace` contain exactly
`propext`, `Classical.choice`, and `Quot.sound`. CH is an explicit theorem
parameter, not a new Lean axiom. The audit also checked that the actual strip,
trace laws, Cantor witnesses, and carrier are supplied internally.

All 68 new Lean modules pass `lake build --wfail`, including the two
research-stage auxiliaries. The final endpoint imports all 66 modules of the
counterexample construction. Its environment lint passes; the configured
linter checks declarations throughout the imported `TopologyByExample`
package, so this includes the construction's dependencies. The immediate
assembly helpers and both research-stage auxiliary modules were also linted
separately and passed.

Verification follows the isolated-`Wip` row of the
[validation matrix](../../plans/unified-completion.md#study-workflow-and-validation-budget):
endpoint builds and lint, plus an independent scratch assertion checking the
full existence statement. The canonical library and generated assertions were
not changed, so a clean canonical rebuild, full Python suite, and study
certificate refresh are not part of this isolated formalization checkpoint.

The verified input fingerprint is
`a61b4dcbce9c125aa579aeb00f0b609353e78a63ca492faf3957841eda4e8039`.
This is SHA-256 over sorted repository-relative paths and contents, each
followed by a NUL byte, for the 180 own-library modules in the new modules'
transitive import closure together with `lean/lakefile.toml`,
`lean/lake-manifest.json`, and `lean/lean-toolchain`.

Mathlib remains pinned at `d747d5237e0ed5c590edf2e8a9bf17702373c0a4`, with
Lean `v4.37.0-rc1`. No canonical content or generated assertions were changed.
No publication or updated study certificate is claimed by this formalization.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
