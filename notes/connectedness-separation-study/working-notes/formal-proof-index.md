# Formal proofs from the Conjecture 5 investigation

This index records completed proofs, rather than treating every historical
proposal as a theorem. File links below are relative to this directory.
The [research account](research-account.md) explains their mathematical role.

## General theorems from the two-core investigation

* [Infinite removal](../../../lean/TopologyByExample/Theorems/InfiniteRemoval.lean)
  proves `InfiniteRemoval.exists_infinite_stable_subset`,
  `exists_infinite_isPreconnected_compl` and the candidate version
  `exists_infinite_compl_polish_biconnected_not_dispersion`.
* [Polish graphs](../../../lean/TopologyByExample/Theorems/PolishGraph.lean)
  proves `isGδ_graphOn_of_tendsto_coordinates`,
  `polishSpace_graph_of_tendsto_coordinates` and
  `isTotallyDisconnected_preimage_iff_of_preconnected_lifts`.
  The [refinement](two-core-countable-graph.md) still needs its
  construction and connectedness proof.

## Published results and examples

* [Countable dispersion sets](../../../lean/TopologyByExample/Theorems/CountableDispersionSet.lean):
  `HasCountableDispersionSet` means that a countable set has totally
  disconnected complement. It is invariant under homeomorphism. Countable
  spaces, totally disconnected spaces, and spaces with a dispersion point
  have this property.
* [Polish biconnected dispersion](../../../lean/TopologyByExample/Theorems/PolishBiconnectedDispersion.lean):
  `exists_countable_dispersion_set_of_polishSpace_biconnected` and
  `hasCountableDispersionSet_of_polishSpace_biconnected` prove the published
  theorem. No set-theoretic hypothesis is added.
* [The CH counterexample](../../../lean/TopologyByExample/Spaces/CompleteMetricBiconnected.lean):
  `Conj5Complete.exists_counterexample` packages the actual complete metric
  nonseparable biconnected space with no dispersion point. Its finite
  complements are connected. CH is an explicit argument, not an axiom.
* [Separable subspaces of the CH example](../../../lean/TopologyByExample/Spaces/CompleteMetricBiconnectedSeparable.lean):
  `Conj5Complete.isTotallyDisconnected_of_isSeparable` and
  `Conj5Complete.isNonseparablyConnected`; the latter says explicitly that
  every separable preconnected subset has at most one point.
  `Conj5Complete.hasCountableDispersionSet` identifies the countable core
  as a dispersion set, despite the absence of a dispersion point.
* [Oscillatory graph](../../../lean/TopologyByExample/Spaces/OscillatoryGraph.lean):
  the actual uniformly convergent sum-of-sines graph is Polish, connected,
  punctiform and totally path disconnected. Every point is a cut point;
  two disjoint nondegenerate interval portions show it is not biconnected.
  The points over rational coordinates form a countable dispersion set.
  Three `Theorems/OscillatoryGraph*` modules supply the analytic and
  general graph-topology lemmas.
* [Compact clopen transversal](../../../lean/TopologyByExample/Spaces/ClopenTransversalSeed.lean):
  `ClopenTransversalSeed.exists_compact_cantor_transversal` constructs a
  proper compact Cantor subset meeting every nonempty clopen in the actual
  totally disconnected Polish completed-jump strip. The binary factorization
  and explicit continuous section are proved, not assumed.
* [Permutation amalgam](../../../lean/TopologyByExample/Theorems/ConnectedGluing/PermutationAmalgam.lean)
  proves connectedness and failure of biconnectedness for the gluing
  indexed by the finitely supported permutations of the transversal.
* [Deletion of two dense halves of a row](../../../lean/TopologyByExample/Theorems/ConnectedGluing/NonIdeal.lean)
  shows that the subsets of a countable closed discrete dispersion set
  with connected complement can fail to be closed under finite unions.
  This example uses CH and is nonseparable.
* [Countable carriers](../../../lean/TopologyByExample/Theorems/ConnectedGluing/Resolution.lean)
  gives a connected Polish light resolution for each nontrivial countable
  first-countable connected $T_1$ carrier and exhibits two disjoint
  nondegenerate connected subspaces of the resolution.
* [Dispersion-point double](../../../lean/TopologyByExample/Spaces/DispersionDouble.lean):
  two closed copies of the complete Erdős dispersion space, joined at their
  apex and one other point, form a Polish dispersion-point space.
  `DispersionDouble.circleMap_continuous_no_lift` proves that its explicit
  circle-valued map has no continuous real lift.
* [Clopen dispersion tree](../../../lean/TopologyByExample/Spaces/ClopenDispersionTree.lean):
  `ClopenDispersionTree.puncture_no_countable_clopen_pi_base` and
  `ClopenDispersionTree.polish_binary_function_group_puncture` concern the
  actual puncture of the constructed Polish dispersion-point space.
  `Theorems/ClopenDispersionTree*` constructs the uncollapsed tree and the
  locally finite clopen diagonal; `Theorems/ClopenFunctionSpace*` supplies
  compact-reflection and compatible-tuple proofs for its actual function
  spaces. `Theorems/ClosedSetMetricCollapse` proves completeness, continuity
  and the puncture homeomorphism, without asserting the quotient topology.
* [Clopen π-base obstruction](../../../lean/TopologyByExample/Theorems/ClopenPiBaseObstruction.lean):
  `exists_clopen_avoiding_countable_refinement` gives the locally finite
  diagonal argument. Its applications prove that the dyadic presentation
  $E_d$ of complete Erdős space,
  and the puncture of its dispersion-point extension, have no countable
  family of nonempty clopens refining every nonempty clopen.

## Auxiliary proofs retained outside the site

The [research entry point](../../../lean/TopologyByExample/Wip/Conjecture5Research.lean)
imports the following modules and their prerequisites without adding them
to the published library root.

* [Counterexample obstruction](../../../lean/TopologyByExample/Theorems/ConnectedCuts/Conj5CounterexampleObstruction.lean):
  the Polish-or-nonseparably-connected reduction, uniqueness of a dispersion
  point in the relevant setting, and
  `exists_compl_atMostOne_locallyTotallyDisconnected`.
* [Compact-countable obstructions](../../../lean/TopologyByExample/Wip/Conj5CompactSeparatorReduction.lean):
  in a nontrivial metrizable biconnected space without a dispersion point,
  removal of at most one point eliminates compact countable dispersion sets;
  in the Polish case it also eliminates compact countable separators.
  The underlying normal-space transversal and two-closed-set
  lemmas are in its prerequisites; the
  [earlier formalization record](../conjecture-5-formalization.md) lists them.
* [Polish intersections](../../../lean/TopologyByExample/Theorems/ConnectedCuts/Conj5IntersectionDispersion.lean):
  `exists_countable_dispersion_subset_inter_of_polish_biconnected` gives a
  countable subset of the intersection dispersing one of two connected
  Polish subspaces. The proof includes a robust-component reduction in
  `Conj5IntersectionDispersionRobust`.
* [Uniform connected scale](../../../lean/TopologyByExample/Wip/Conj5UniformConnectedScale.lean):
  `exists_uniform_connected_scale` shows that in a complete metric
  biconnected space with totally disconnected open neighbourhoods, connected
  sets whose pairwise distances are below one positive scale have at most one point.
  Combined with the at-most-one-puncture lemma, this is the diameter
  obstruction from impossibility-route §12. The pairwise-distance statement
  avoids conventions for the diameter of unbounded sets.
* [Restoration dichotomy](../../../lean/TopologyByExample/Theorems/ConnectedCuts/Conj5Restoration.lean):
  `two_cores_or_free_ultrafilter` proves the complete alternative of
  impossibility-route §17, including the actual connected Polish subspace
  with two disjoint countable dispersion sets, or the normalized exact
  restoration equivalence for a free ultrafilter. Further declarations give
  infinite common traces for finite families of nondegenerate connected subsets and
  exclude nontrivial dispersion-point subspaces in the normalized branch.
  The accompanying `Basic`, `Filter`, `Normalization`, and `Splitting`
  modules prove all required reductions.
* [Unsplittable subgroup](../../../lean/TopologyByExample/Theorems/ConnectedCuts/Conj5PolishCutSubgroup.lean):
  `exists_nat_finFree_nonsplittable_subgroup` constructs a subgroup of binary
  sequences containing no nonzero finite-support vector, for which every
  two-colouring admits a nonzero vector with monochromatic support.
  The assertion is algebraic: the name does not assert a Polish group
  topology on this subgroup.
* [Closed core from a real map](../../../lean/TopologyByExample/Wip/Conj5ClosedCoreMap.lean):
  `exists_closed_countable_dispersion_of_metrizable_countable_to_one_real_map`
  proves impossibility-route §13 for metrizable biconnected spaces, with a
  stronger endpoint for completely regular $T_1$ biconnected spaces.
  `Conj5ClosedCoreMapIntervals` supplies the common
  closure point and a compact countable real transversal to the family
  of nondegenerate image intervals. The preimage is closed and countable;
  no compactness of that preimage is asserted.
* [Perfect core](../../../lean/TopologyByExample/Wip/Conj5PerfectCore.lean):
  `exists_perfect_core_after_two_punctures` proves impossibility-route §14.
  A nontrivial Polish biconnected space without a dispersion point remains
  such a space after at most two deletions, and then has a dense countable
  dispersion set disjoint from a closed nowhere dense perfect totally
  disconnected dispersion set. Every nondegenerate connected subset meets
  the countable set infinitely and the perfect set uncountably. The
  separating bounded continuous function and real compact blocks are
  constructed in the accompanying modules; they are not hypotheses.
* [Clopen boundaries](../../../lean/TopologyByExample/Wip/Conj5P1Boundary.lean):
  frontier and clopen-transversal restrictions, including the closed
  totally disconnected two-set cover when a widely connected space has an
  nonempty open set with proper closure and countable frontier.
* [Sequential carriers](../../../lean/TopologyByExample/Wip/Conj5StructureSequential.lean):
  continuous maps from sequential spaces into spaces where convergent
  sequences are eventually constant have clopen fibres; connectedness
  forces such maps to be constant.

## Connected quotients, cut algebras and closed cores

The [ConnectedCuts modules](../../../lean/TopologyByExample/Theorems/ConnectedCuts)
contain the following proofs. A cut is the difference of two endpoint
values of a continuous binary function.

* [Double fan](../../../lean/TopologyByExample/Theorems/ConnectedCuts/DoubleFan.lean). A zero-dimensional Polish space has a connected
  Hausdorff quotient with countably infinitely many double fibres, all other
  fibres singletons, and a closed discrete off-diagonal relation. Every
  continuous real function downstairs is constant. Either parity of columns
  already suffices. The [metric obstruction](../../../lean/TopologyByExample/Theorems/ConnectedCuts/MetricQuotient.lean) also applies
  to finite exceptional fibres under the given discreteness assumptions.
* [Coset obstruction](../../../lean/TopologyByExample/Theorems/ConnectedCuts/CosetObstruction.lean). The coset ring cannot contain all
  cuts in the second-countable model with constant kernel and all the
  prescribed subspace indicators. The [norm hull](../../../lean/TopologyByExample/Theorems/ConnectedCuts/NormObstruction.lean) escapes
  the algebraic restriction but admits no compatible Polish group topology.
  The proof uses a countable cover by closed subgroups of uncountable index.
  Separate tests treat [separated ports](../../../lean/TopologyByExample/Theorems/ConnectedCuts/PortObstruction.lean) and
  [locally compact matchings](../../../lean/TopologyByExample/Theorems/ConnectedCuts/TwoSpaces.lean).
* [Moment hull](../../../lean/TopologyByExample/Theorems/ConnectedCuts/SeriesGraph.lean). The graph of the moment expansion carries a
  complete separable group topology. The construction also works after
  puncturing at zero. The [characters](../../../lean/TopologyByExample/Theorems/ConnectedCuts/Characters.lean) give a nonsplittable
  family. The full hull [fails multiplicative closure](../../../lean/TopologyByExample/Theorems/ConnectedCuts/MomentProduct.lean).
* [Two copies of Baire space](../../../lean/TopologyByExample/Theorems/ConnectedCuts/LayerCuts.lean) give a closed discrete matching
  with the prescribed expansion properties. A [saturated open set](../../../lean/TopologyByExample/Theorems/ConnectedCuts/SeedProjection.lean)
  also witnesses failure of the quotient map test for the thin seed.
* [Boolean lift](../../../lean/TopologyByExample/Theorems/ConnectedCuts/CompactLift.lean). Under CH the lift gives a zero-dimensional
  compact Hausdorff space with a countable dense matching. The cut image
  contains all the prescribed indicators with no nonzero finite supports.
  The square of the space fails the Fréchet–Urysohn property.
* [Finite selections](../../../lean/TopologyByExample/Theorems/ConnectedCuts/EndpointForest.lean). In a Fréchet–Urysohn space
  carrying the prescribed cuts with constant kernel, a finite choice of
  components with dense union of endpoints yields a nonzero cut supported
  on at most two edges. This includes the [finite-component case](../../../lean/TopologyByExample/Theorems/ConnectedCuts/FiniteNetwork.lean)
  and requires no separate acyclicity hypothesis. The proof uses uniform
  annihilation and the limits of parity tests along paths.
* [Transfinite certificates](../../../lean/TopologyByExample/Theorems/ConnectedCuts/ComponentCertificate.lean) give countable codes
  for component separation. The [connected-fibre theorem](../../../lean/TopologyByExample/Theorems/ConnectedCuts/ConnectedFibers.lean)
  bounds the complexity by Π¹₂ for Borel families. In the
  [restoration alternative](../../../lean/TopologyByExample/Theorems/ConnectedCuts/RestorationComplexity.lean) the ultrafilter branch
  is Δ¹₂ and fails the Baire property. The sharpness assertion cited in
  the historical discussion is separate from these upper bounds.
* [Canonical closed core](../../../lean/TopologyByExample/Theorems/ConnectedCuts/CorePuncture.lean). The results include uncountability,
  inheritance and puncture lemmas from the impossibility route. The
  [descent argument](../../../lean/TopologyByExample/Theorems/ConnectedCuts/ClosedDescent.lean) applies to closed countable deletions.

The separable question remains open. Neither the Polishable group nor
the compact realization under CH supplies a Polish space with all the
required cuts and incidence properties.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
The formalisation update was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
