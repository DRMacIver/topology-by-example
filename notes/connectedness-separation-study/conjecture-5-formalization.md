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

## Separable continuation

The owner's next objective is to decide whether a nontrivial Polish
biconnected space without a dispersion point exists. This objective is still
unresolved.

The additional module
[`Conj5CompleteNonseparablyConnected`](../../lean/TopologyByExample/Wip/Conj5CompleteNonseparablyConnected.lean)
proves `Conj5Complete.isNonseparablyConnected hCH` and the direct corollary
`Conj5Complete.isTotallyDisconnected_of_isSeparable hCH`: every separable
subspace of the existing complete example is totally disconnected. A separable
subspace meets only countably many disjoint open bulk pieces. Its carrier image
lies in the countable core together with countably many compact Cantor images,
a sigma-compact subset of the biconnected carrier. Each component of that hull
is closed and sigma-compact, hence a singleton by the existing obstruction.
The coordinate map's totally disconnected fibers give the conclusion upstairs.
This rules out all nontrivial separable connected extractions from this example.

The new endpoint passes `lake build --wfail`, endpoint environment lint, and
an independently restated separable-subset assertion. Its three principal
theorem axiom reports contain exactly `propext`, `Classical.choice`, and
`Quot.sound`. The module's SHA-256 is
`e9e9a193fd5f2656b61d180f6387da1e99c870583af15c25bae99be9518f1a33`;
its pre-existing dependencies are unchanged from checkpoint `915774a5`.

A direct countable gluing attempt also has a definite obstruction. Let Z be
a crowded totally disconnected space with a countable closed discrete set D
meeting every nonempty clopen subset. Glue a copy of Z for every finitely
supported permutation of D, using the permutation to label its ports. This
amalgam is connected: a nonconstant core coloring and its pullback under a
transposition would give two clopens of Z whose port traces differ by a
nonempty finite set. Their symmetric difference is a nonempty clopen with a
finite clopen transversal, which would be finite, contradicting crowdedness.

It is nevertheless not biconnected. Choose disjoint nonempty clopens H₀,H₁
of Z, with infinite port sets A₀,A₁. For each i retain the Hᵢ parts of copies
indexed by permutations supported within Aᵢ, together with the core Aᵢ.
The same transposition argument makes this subspace connected. The two core
sets are disjoint; the permutation groups intersect only at the identity,
where H₀ and H₁ are disjoint. Hence the two subspaces are disjoint and
nontrivial. This argument needs only continuity of the slice inclusions and
also applies when these slices occur in a larger parameterized construction.
It received an independent mathematical check; it is not yet a Lean theorem.

The nonseparable example also excludes an attempted ideal argument without
the separability hypothesis. In one bulk piece, take the midpoint set S of
an internal row wholly above the boundary row. It is closed discrete and its
deletion separates the region above that row. Split S into two sets A,B whose
coordinates are both dense in the row. The crossing proof survives deletion
of either half: the other half supplies a midpoint in each required open
window. The modified piece retains its port-transversal property, and the
untouched obstruction copies make both X∖A and X∖B connected. Thus X∖(A∪B)
is disconnected although both separate deletions preserve connectedness.
Adding S to the original core gives a countable closed discrete dispersion
set K containing A and B. Hence even for a complete biconnected space without
a dispersion point, the subsets of K with connected complement need not form
an ideal. This argument received an independent mathematical check and is
not yet Lean-formalized; it uses the nonseparable CH example and does not
settle the corresponding Polish question.

The remaining construction question is whether a more restricted Polish
family of attachment rules can force connectedness while preventing such
disjoint connected subspaces. A separate possible obstruction would show that
a closed discrete countable set in a connected Polish space with no finite
separator always has an infinite subset whose deletion preserves connectedness.
Neither statement has been established, and neither is being substituted for
the full separable question.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
