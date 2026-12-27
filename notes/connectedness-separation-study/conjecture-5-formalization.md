# Conjecture 5: Lean formalization

Completed 4 December 2026 at the owner's request. The final theorem is
[`TopologyByExample.Conj5Complete.exists_counterexample`](../../lean/TopologyByExample/Spaces/CompleteMetricBiconnected.lean).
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
This records the original formalization checkpoint. The CH construction has
since been integrated into the canonical library and published on the main
site; the links below now point to those canonical modules. The subsequent
separable investigation is organized in the
[working research account](working-notes/research-account.md), and the
[publication plan](publication/plan.md) records the examples and further
formalizations requested on 5 December.

## Construction and dependencies

| Component | Canonical modules (labels retain the original working names) |
| --- | --- |
| Relative Cantor extension and meager composant saturation | [`Conj5CantorExtension`](../../lean/TopologyByExample/Theorems/CompleteBiconnectedCantorExtension.lean), [`Conj5CantorRelations`](../../lean/TopologyByExample/Theorems/CompleteBiconnectedCantorRelations.lean) |
| Compact graph avoidance and fusion | [`Conj5CompactGraphCurves`](../../lean/TopologyByExample/Theorems/CompleteBiconnectedCompactGraphCurves.lean) |
| Actual transfinite CH carrier and its core intersection property | [`Conj5CHCarrier`](../../lean/TopologyByExample/Theorems/CompleteBiconnectedCHCarrier.lean) |
| Explicit strip with dense completed jumps | [`Conj5ThinSeedFormula`](../../lean/TopologyByExample/Theorems/CompleteBiconnectedThinSeedFormula.lean) |
| Polish, totally disconnected seed | [`Conj5ThinSeedPolish`](../../lean/TopologyByExample/Theorems/CompleteBiconnectedThinSeedPolish.lean), [`Conj5ThinSeedDisconnected`](../../lean/TopologyByExample/Theorems/CompleteBiconnectedThinSeedDisconnected.lean) |
| Finite-deletion crossing and port detection | [`Conj5ThinSeedCrossingRays`](../../lean/TopologyByExample/Theorems/CompleteBiconnectedThinSeedCrossingRays.lean), [`Conj5ThinSeedParametrizationTrace`](../../lean/TopologyByExample/Theorems/CompleteBiconnectedThinSeedParametrizationTrace.lean) |
| Cantor parametrizations obstructing every required coloring | [`Conj5CantorHomeomorph`](../../lean/TopologyByExample/Theorems/CompleteBiconnectedCantorHomeomorph.lean), [`Conj5ThinSeedParametrization`](../../lean/TopologyByExample/Theorems/CompleteBiconnectedThinSeedParametrization.lean) |
| Complete metric normalization and padding | [`Conj5CompletePieces`](../../lean/TopologyByExample/Theorems/CompleteBiconnectedCompletePieces.lean) |
| Complete common-core amalgam and connected finite punctures | [`Conj5MetricAmalgam`](../../lean/TopologyByExample/Theorems/CompleteBiconnectedMetricAmalgam.lean), [`Conj5MetricAmalgamConnected`](../../lean/TopologyByExample/Theorems/CompleteBiconnectedMetricAmalgamConnected.lean) |
| Actual obstruction family and final assembly | [`Conj5CompleteObstructions`](../../lean/TopologyByExample/Theorems/CompleteBiconnectedCompleteObstructions.lean), [`Conj5Complete`](../../lean/TopologyByExample/Spaces/CompleteMetricBiconnected.lean) |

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
[`Conj5CompleteNonseparablyConnected`](../../lean/TopologyByExample/Spaces/CompleteMetricBiconnectedSeparable.lean)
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
The [permutation construction](../../lean/TopologyByExample/Theorems/ConnectedGluing/PermutationAmalgam.lean)
and its obstruction are formalized in `ConnectedGluing.Permutation.profile`.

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
an ideal. The [formal proof](../../lean/TopologyByExample/Theorems/ConnectedGluing/NonIdeal.lean)
uses a retraction onto the exterior of the chosen piece.
`ConnectedGluing.Complete.fails_union` treats the nonseparable CH example.
The corresponding Polish question remains open.

### Countable compact transversals

[`Conj5CompactCountableTransversal`](../../lean/TopologyByExample/Wip/Conj5CompactCountableTransversal.lean)
now proves `eq_univ_of_compact_countable_hits_clopen`: if a compact countable
subset K of a normal totally disconnected space meets every nonempty clopen
set, then K is the whole space. Completeness and separability are unnecessary.
Its companion theorem rules out a nontrivial connected normal space covered
by two closed totally disconnected sets with compact countable intersection.
Thus the compact countable variant of the earlier P1 question is impossible.

The proof evaluates points on all clopens. Compactness and the transversal
property make the image equal to the image of K, so this image is compact,
countable and zero-dimensional. If any evaluation fibers are nonsingletons,
scatteredness supplies one isolated among those fibers. Restrict to a clopen
neighborhood containing no other nonsingleton fiber. The selected closed
fiber has countable complement there. Normality extends any clopen split
of the fiber: use a real Urysohn function and a threshold outside its
countable range on the complement. Such a split would contradict the
definition of an evaluation fiber. The fiber is therefore connected,
contradicting total disconnectedness. Every fiber is a singleton, and
the transversal must be the whole space.

### Removing compact countable separators

The compact-transversal argument now gives a reduction of the full separable
question. If a nontrivial Polish biconnected space without a dispersion point
exists, removing at most one point produces another such space with **no
compact countable separator**. The stronger metric theorem eliminates every
compact countable dispersion set, where a dispersion set is a set whose
complement is totally disconnected. This reduction does not eliminate
noncompact countable closed separators or settle the separable question.

The proof first collapses finitely many disjoint compact countable sets.
A nondegenerate connected subset of the quotient has a preimage that is not
totally disconnected: otherwise finitely many fibers, adding an ordinary
singleton fiber when necessary, would provide a proper compact countable
clopen transversal. Consequently the quotient is
biconnected, and total disconnectedness transfers in both directions on
saturated subspaces. Every compact countable separator is then a dispersion
set, since its image in the quotient is a cut point and hence a dispersion
point.

Two disjoint compact countable dispersion sets would give two dispersion
points in one nontrivial connected T₁ quotient, which is impossible. Moreover, a finite
clopen partition of a compact countable dispersion set selects exactly one
cell which is itself a dispersion set. Compactness of these selected cells
gives a point p in every compact countable dispersion set. It cannot be
isolated in any such set: the partition into its singleton and the remainder
would make p a dispersion point. Deleting p therefore eliminates all compact
countable dispersion sets. Finite removal preserves connectedness,
biconnectedness and the absence of dispersion points, and the open subspace
is Polish. If no compact countable dispersion set existed initially, no
deletion is needed.

The two endpoints are
`exists_compl_atMostOne_no_compact_countable_dispersion_set` and
`exists_compl_atMostOne_no_compact_countable_separator` in
[`Conj5CompactSeparatorReduction.lean`](../../lean/TopologyByExample/Wip/Conj5CompactSeparatorReduction.lean).
Its four supporting modules have suffixes `Maps`, `Quotient`, `Compact`,
and `Point`. All five passed targeted warning-free build and environment
lint. An independent scratch assertion restated the Polish conclusion as
an open subspace with at most one omitted point and compiled successfully.
The two endpoints and the common-point theorem use only `propext`,
`Classical.choice`, and `Quot.sound`. The five source fingerprints are:

| Module suffix | SHA-256 |
| --- | --- |
| (endpoint) | `c8d2a179be0c55fa8d145a317c6e4576d87bec5b3092d41f32b0db9fcdfcc179` |
| `Compact` | `4d4a2e10d5758586060be1b9856c4654baf74272e3b74a0b1603f47ab4723b59` |
| `Maps` | `928fded8b243e9f410716db173fccce07d039299b937792ba667ba342da313fa` |
| `Point` | `e2be6a814f5f70a2ee18a85899bed1ff3fa4fe3779132513cf300aac59310058` |
| `Quotient` | `76cdf11124f3ffa9875db5676009d6138b9953b3e30a70d2e7acdb4192dda6bf` |

Existing dependencies are unchanged from `d7dcfd88`. Validation follows
the isolated-Wip row of the validation matrix. Further exploration is
informal, following the owner's request to defer additional formalization
until a result materially advances the main question.

### An unsplittable subgroup

[`Conj5PolishCutSubgroup`](../../lean/TopologyByExample/Theorems/ConnectedCuts/Conj5PolishCutSubgroup.lean)
proves `Conj5PolishCutSubgroup.exists_nat_finFree_nonsplittable_subgroup`.
There is a subgroup H of the Boolean group indexed by the natural numbers
such that every nonzero member has infinite support, yet every two-coloring
of the coordinates has a nonzero member of H with monochromatic support.
Consequently the absence of nonzero finite supports cannot justify a
general splitting lemma for prospective cut groups.

Before reindexing, the coordinates are the nonzero vectors of the countable
direct sum of copies of the two-element field. H is generated by indicators
of infinite-dimensional subspaces. To exclude a nonempty finite support F,
choose a point a of F and a finite-dimensional subspace W which meets each
generator nontrivially while avoiding a and all differences between a and
other points of F. The coset a+W avoids zero and meets F only at a. Summing
the proposed function over that coset gives one, but each generator sums to zero: translation by
a nonzero vector in its intersection with W pairs its terms. This is a
contradiction. Hindman's theorem supplies an infinite independent sequence
whose nonempty finite sums have one color. Its span, excluding zero, is
monochromatic and its indicator belongs to H.

This is an algebraic theorem. No topological realization or counterexample
to the Polish conjecture is asserted. In particular, a cut realization must
also support products of continuous binary functions, which impose further
constraints beyond closure under addition.

Both new modules passed their targeted warning-free builds and endpoint
environment lint. An independent scratch assertion restated the subgroup
result as containment of a nonzero support in either side of an arbitrary
subset of the natural numbers, and the transversal result as the existence
of a nonempty clopen disjoint from any proper compact countable set. Both
assertions compiled. The principal endpoint axiom reports contain only
`propext`, `Classical.choice`, and `Quot.sound`.
The respective module SHA-256 values are
`c704d6c95938ecb529b3c7ecabc0430a19ca49345906ccbba9b9382889457747`
and `ff1d881ba0d0f7da46011bb66e3b7c337aa0ac2199316a8f82b5c0fc3c8e3a31`;
their pre-existing repository dependencies are unchanged from `80140d7d`.
Validation again follows the isolated-Wip row of the validation matrix.

### Remaining realization problem

There is a further obstruction to realizing these particular indicators as
continuous cuts. No sequence of distinct coordinate evaluations converges
pointwise on all infinite-subspace indicators. An independent subsequence
of the coordinate vectors exists, and the span of its alternating terms
makes the evaluations alternate. Thus, in a metrizable space of endpoints,
the labelled endpoint pairs of such a realization must form a closed
discrete subset of the product.

A direct argument also excludes a nontrivial connected metrizable quotient
of a zero-dimensional Polish space with finite fibers, only countably many
nonsingleton fibers, and a closed discrete off-diagonal relation. First
restrict to the closure of the singleton-fiber points. The quotient onto a
first-countable space is pseudo-open: if an open neighborhood of a fiber
had image containing no neighborhood, a sequence of images outside it
converging to that fiber's image would have a saturated closed preimage,
contradicting the quotient property. This implies the restricted map is
closed. Singleton-fiber images are co-countable and hence dense in a
nontrivial connected metric target, so the restriction is surjective and
perfect. Compact inverse images of convergent sequences then show that
the exceptional images are closed discrete. Clopen neighborhoods of the
finite fibers, chosen to meet no other exceptional fiber, descend to a
clopen basis downstairs, a contradiction. See the [metric quotient obstruction](../../lean/TopologyByExample/Theorems/ConnectedCuts/MetricQuotient.lean). It requires the actual quotient topology
to be metrizable; it does not exclude an intermediate nonmetrizable quotient.

Two subsequent direct results delimit this route further. The
[separable cut analysis](conjecture-5-separable-cut-algebras.md) proves that
no second-countable endpoint space has a cut group C containing the original
Hindman subgroup H and contained in its coset ring H+Fin, with only constant
functions having zero cut. A finite Fourier estimate excludes arbitrary
unions of an infinite disjoint family from that coset ring. A clopen-partition
dichotomy then makes both endpoint trace algebras countable, contradicting
the uncountability of H. The same note constructs an explicit Fσδ subgroup
containing H which escapes this obstruction; it has no nonzero finite
supports, but its required topological realization is still missing.

The [double-fan construction](conjecture-5-connected-quotient.md) supplies
a zero-dimensional Polish source with a nontrivial connected Hausdorff
quotient, countably many two-point fibers, and a closed discrete matching.
Its quotient is nonmetrizable. The constraints split into two independently
sufficient families, so it does not supply the required unsplittability or
a biconnected counterexample. Both follow-ups are now recorded in the [formal proof index](working-notes/formal-proof-index.md#connected-quotients-cut-algebras-and-closed-cores).

Further tests in §§6–7 of the cut analysis exclude the explicit norm
subgroup K for the usual port model when clopens separate distinct port
labels on each endpoint half. A locally finite parity construction
produces a clopen trace violating every finite norm condition. This does
not exclude models with clopen-indistinguishable ports. In the other
direction, a CH recursion now supplies an abstract Boolean cut algebra
containing H, with no nonzero finite supports and only constant zero-cut
functions. Its Stone space is separable compact and nonmetrizable. No
Polish realization of that algebra has been obtained. The obstruction and lift are formalised in the same group of modules.

Sections 9–10 of the cut analysis give two further formalised exclusions.
No subgroup between H and the norm hull K has a separable Baire group
topology with continuous coordinates: the finite norm kernels form a
countable closed cover, but each has uncountable index. For zero-dimensional
locally compact second-countable endpoint spaces, any closed discrete
matching realizes every binary cut, by extension along compact clopen
exhaustions. Since realizing H forces the matching to be closed discrete,
such an endpoint model necessarily has singleton cuts. This second
exclusion needs no norm upper bound. The non-locally-compact Polish case
remains outside these arguments.

The remaining construction question is whether a more restricted Polish
family of attachment rules can force connectedness while preventing such
disjoint connected subspaces. A separate possible obstruction would show that
a closed discrete countable set in a connected Polish space with no finite
separator always has an infinite subset whose deletion preserves connectedness.
Neither statement has been established, and neither is being substituted for
the full separable question.

The subsequent [countable-carrier analysis](conjecture-5-countable-carriers.md)
constructs a connected Polish light resolution of every nontrivial countable
first-countable connected T1 space. It also proves that this particular
resolution always has two disjoint nondegenerate connected subspaces, so
biconnectedness does not transfer by this construction. A separate compact
Cantor section of the unthinned seed is a proper compact clopen transversal;
thus countability cannot be dropped from the compact-countable transversal
theorem, even for a Polish ambient space. See the proofs of the
[light resolution](../../lean/TopologyByExample/Theorems/ConnectedGluing/Resolution.lean)
and the [Cantor transversal](../../lean/TopologyByExample/Spaces/ClopenTransversalSeed.lean).
The separable existence question remains open.

The owner redirected the active separable work toward a universal impossibility
proof on 5 December. The [impossibility-route note](conjecture-5-impossibility-route.md)
records the equivalent finite-deletion target and independently reviewed
countable-core reductions. Every Polish biconnected space has a countable
dispersion set. The shorter proof obtains a least closure of a nondegenerate
component among all countable deletions, then contradicts that leastness
using a countable separator. No closedness of the dispersion set is asserted.
Deleting at most one point eliminates finite core traces of nondegenerate
connected subsets, giving an increasing cover by co-countable totally disconnected Gδ Polish
subspaces. A Cantor–Bendixson argument gives an open version when a closed
countable dispersion set is available. In the discrete-core case a continuous
height gives a further
alternative between high dispersion levels and nested closed connected
subspaces with empty intersection. None of these limit alternatives has
been excluded. A further informal reduction shows that an inclusion-minimal
closed counterexample would become widely connected after at most one
puncture; the existence of such a minimal counterexample is not assumed.
The separable question remains unresolved.

### Verification of the universal countable dispersion theorem

[`PolishBiconnectedDispersion.lean`](../../lean/TopologyByExample/Theorems/PolishBiconnectedDispersion.lean)
proves `TopologyByExample.exists_countable_dispersion_set_of_polishSpace_biconnected`:
for every Polish biconnected X there exists a countable D with totally
disconnected complement. It assumes neither a dispersion point nor a closed
core. The proof uses two results beyond the compactness obstructions.

* [Miller (1937), Theorem 4](https://doi.org/10.4064/fm-29-1-123-135)
  gives the finite-removal result in [BiconnectedFiniteRemoval](../../lean/TopologyByExample/Theorems/BiconnectedFiniteRemoval.lean).
  Removing any finite subset from a nontrivial T₁ biconnected space without a
  dispersion point leaves a connected complement.
* For the existence of a countable closed separator in a nontrivial Polish
  biconnected space, see Lipham, [*Compactifications of indecomposable topological spaces*](https://etd.auburn.edu/bitstream/handle/10415/5638/dissertation.pdf?sequence=2#page=27)
  (2016), §2.2, p. 22. [PolishBiconnectedSeparators](../../lean/TopologyByExample/Theorems/PolishBiconnectedSeparators.lean)
  also proves that without a dispersion point there are uncountably many
  countably infinite closed separators.

The targeted warning-free endpoint build and endpoint environment lint pass.
An independent scratch assertion restated exactly the Polish/biconnected
hypotheses and the countable-dispersion conclusion and compiled successfully.
The endpoint uses only `propext`, `Classical.choice` and `Quot.sound`.
Its SHA-256 is
`1d7465c273187ee78f1b8ae49cbd0b85556ff8ffa53ffee8009cb458c67219b0`.
This follows the isolated-Wip row of the validation matrix; the library-root
imports, canonical content and study counts have not changed.

### Verification of the intersection dispersion theorem

Completed 5 December 2026. The theorem
[`TopologyByExample.exists_countable_dispersion_subset_inter_of_polish_biconnected`](../../lean/TopologyByExample/Theorems/ConnectedCuts/Conj5IntersectionDispersion.lean)
formalizes §16 of the [impossibility note](conjecture-5-impossibility-route.md).
For two connected Polish subspaces C₀,C₁ of a biconnected space X, it gives
a countable D⊂C₀∩C₁ such that C₀∖D or C₁∖D is totally disconnected.
The ambient space need not be Polish or satisfy any additional separation
axiom. The subspaces need not be closed, nondegenerate, or without
dispersion points.

The four modules now reside under `Theorems/ConnectedCuts/`:

* `Conj5IntersectionDispersionRobust` proves the least-closure extraction
  and its exact connectedness conclusion after all prescribed countable
  deletions.
* `Conj5IntersectionDispersionBernstein` supplies the cardinal recursion
  for disjoint sets meeting the required continuum-sized closed sets.
* `Conj5IntersectionDispersionPair` allocates the overlap and applies the
  closed-separator criterion to produce the contradictory pair of
  disjoint nondegenerate connected subsets.
* `Conj5IntersectionDispersion` assembles the set/subtype statement.

The targeted endpoint build with `--wfail` and endpoint environment lint
passed on the final files. Two separately restated signature checks
compiled, including an independent review of the proof and its hypotheses.
Axiom reports for the endpoint, the robust-subspace theorem and the
two-space contradiction contain exactly `propext`, `Classical.choice` and
`Quot.sound`. There is no additional set-theoretic hypothesis: the
Bernstein recursion uses neither CH nor regularity of the continuum.

The verified input fingerprint is
`708bf339220a29eeece12b38e78f9354dab47ab53afb18a1c8673449cf5af87a`.
It is SHA-256 over sorted repository-relative paths and contents, each
followed by a NUL byte, for the 16 own-library modules in the endpoint's
transitive import closure and `lean/lakefile.toml`,
`lean/lake-manifest.json`, and `lean/lean-toolchain`.

This is an isolated-Wip verification: library-root imports, canonical
content, generated assertions and study counts remain unchanged. A clean
canonical build and full Python suite were not rerun for this checkpoint.
Subsequent work on the separable reductions is recorded in the
[formal proof index](working-notes/formal-proof-index.md#connected-quotients-cut-algebras-and-closed-cores). The separable conjecture remains unresolved.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
The formalisation update was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
