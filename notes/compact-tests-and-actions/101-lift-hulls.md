# TBE-J-00101 claim map

Manuscript, abstract and web essay use the declarations below in
TopologyByExample.Spaces.LiftHull.* (namespace TopologyByExample.LiftHull).
The short names in this map refer to that namespace unless another is given.
Auxiliary project declarations are prefixed by TopologyByExample. The generic
part of the construction uses a local Family instance and assumes only
admissibility. From Section 7 through the main existence statements and in
Section 9 maximality is used. Section 8 is again uniform in the family.

- 1.1. Examples.maximalFamily and maximal instantiate exists_maximal from
  Maximal. For the selected family the T1Space instance in Basic, the
  CoreCompactSpace instance in Core, not_countable_of_mem_nhds in Core,
  compact_countable in Small, compact_of_subset in Coherent, coherent and
  no_compact_neighbourhood in Examples give every clause. The existence
  assertion is witnessed by the same fixed type throughout, with a leaf
  supplied by exists_height_between or the Nonempty instance in Local.
  The summary, abstract and website statements refer to these declarations,
  not to a general implication between the two compactness conditions.
  The attributed introductory results are CountableCoherentCore.locallyCompactSpace_of_t1Space,
  CoherentFirstLocal.locallyCompactSpace_of_dSpace,
  locallyCompactSpace_of_frechet_cube, dSpace_of_t1Space and
  locallyCompactSpace_of_wellFiltered_of_coreCompact. Examples.not_wellFilteredSpace
  specializes the last. Chen and Hofmann–Lawson are cited as background.
- 2.1. Basic.Height, Point, height, Valid, hull, desc, mem_hull, subset_hull,
  desc_subset_hull. In Hull use hull_subset_hull, hull_mono, hull_hull,
  desc_subset_desc, desc_mono, hull_union, desc_union, not_mem_desc_of_finite,
  hull_of_finite, desc_subset_of_finite_sdiff. The node predicate is independent
  of the root tag. Both clauses of 2.2 are hull_inter_subset and
  desc_inter_subset, with arbitrary sets and the one-sided finiteness hypothesis.
- 3.1–3.2. Basic.Gen, Gen.rank, Admissible, Family. In Local and Hull,
  Gen.level_nonneg and Gen.level_le_one are consequences of cofinite
  convergence, Gen.restrict supplies infinite restrictions, and
  Gen.lt_height_of_mem_desc proves strict height. Maximal.thin_of_lt,
  up_admissible and exists_maximal give the lower-level comparison, initial
  family and chain argument. Basic.basic, basis, open_basic, closed_hull
  and T1Space give the topology. 3.3 is Small.closed_hull_subset and
  disjoint_hull_of_disjoint. The cofinal sequence at the end of Section 3
  is Hull.exists_cofinal, including the case of maximum rank.
- 4.1. Theorems.WayBelowUltrafilter has WayBelowOpen.ultrafilter,
  WayBelowOpen.of_free_ultrafilter and wayBelowOpen_iff_ultrafilter, with
  arbitrary sets and a separate inclusion premise. For 4.2 see activeHulls,
  Gen.level_le_of_hull_mem and exists_lift_data in Core. The finite list
  argument is Core.finite_agreement and countable_agreement (private), with
  Hull.hull_inter_mem and the private removal lemma in Core. For 4.3 see
  Core.exists_limits and its private converges proof. For 4.4 see the private
  fresh_tag, wayBelowOpen_basic, exists_height_between and the CoreCompactSpace
  instance. These are the exact tests used for lifting in the website essay.
- 5.1. The count of ultrafilters and the finite trace proof are Mathlib's
  Cardinal.mk_ultrafilter_of_infinite and its interPair, interPairsFilter,
  interPairsFilter_neBot, interPairsFilter_pairwiseDisjoint proof in
  Mathlib.Order.Filter.Ultrafilter.Cardinality. The cardinality of Point is
  LiftHull.cardinality via the private labels_injective and mk_label_le in
  Spaces.LiftHull.Cardinality. For 5.2 use Small.uncountable_above with
  IsCompact.ultrafilter_le_nhds' and isClosed_iff_ultrafilter. The proof
  distinguishes all ultrafilters on the subtype. For 5.3 see finite_levels
  with the private injective_choices and countable_of_finite_levels, followed by
  compact_countable and not_subset_compact. This covers the height argument
  in the essay as well.
- 5.4. Local.countable_omitted (private), not_countable_of_isGδ,
  not_countablyGenerated, punctured_level, not_countablyTightSpace, plus
  Core.not_countable_of_mem_nhds and Examples.no_compact_neighbourhood.
  The latter specializes the argument to the chosen family. The uniform
  contradiction is also in Games.NowhereLocallyCompactSpace. For 5.5 see
  Gen.level_pos, Gen.eventually_miss_hull, exists_cutoff, tendsto_of_low,
  exists_universal_sequence, the SeparableSpace and PreirreducibleSpace
  instances and not_baireSpace in Local. The explicit positive real cutoffs
  in the text specialize arbitrary sequences tending to zero.
- 6.1. Sequence.compact_limit and thin_sequence, using
  CountableCoherentCore.exists_subsequence_converging_at_cluster_points
  from Theorems.SparseTwin047. In Lean the maps of indices need only tend
  to infinity. The choice in the paper by strictly later indices is
  obtained by Filter.strictMono_subseq_of_tendsto_atTop, preserving
  limits and avoidance. In compact_limit the chosen point lies in the
  subtype K. The proof of thin_sequence takes its limiting height from
  isCompact_Icc.tendsto_subseq on the closed unit interval. For 6.2 see Active.active, active_desc,
  active_level and missing_active. For 6.3 see Sequence.eventual_agreement
  including the disjoint odd and even families. It is the displayed
  implication, simultaneous over all subsets, that is used. For 6.4 see
  frequent_below, no_maximum, active_level_lt, active_subsequence and the
  local hit argument in Coherent.cluster_term.
- 7.1. Coherent.cluster_term constructs R, proves the dichotomy in its
  level, hit and miss subproofs and supplies both directions of thinness
  and the witnesses to Maximal.add_generator. Its hnew subproof establishes
  admissibility of the enlarged family, including all infinite restrictions.
  7.2 is cluster_term and compact_of_subset with coherentSpace the final
  application. The finite-subcover argument in the text is the countable
  Lindelöf plus countable compactness implication used in compact_of_subset.
- 8.1. In Games use the CountablePiWeight and SigmaRelative instances,
  markovMenger, not_kMenger and not_kOne. The k-cover diagonal specializes
  CoverGames.compact_bound_of_eventually_subset and
  CoverGames.compact_bound_of_finite_blocks, including their compact_blocks
  proof, to T1 singletons. CoverGames.markov_of_sigmaRelative provides the
  first strategy. The unrelated name CompactlyCoherentSpace in not_kOne is
  the test for closedness on all compact subspaces, not CoherentSpace.
- 9.1. In Operators.CofinitePoint and CofinitePointCompactTests use
  CofinitePoint.openEmbedding, compact_of_mem, compactSpace, t1Space_iff,
  coherent_iff_compact_subsets, coreCompactSpace_iff, locallyCompactSpace_iff,
  baireSpace_iff, reflectFirstCountable. Application to X is in
  LiftHull.compact_coherent and the compact_choice proof of Variants.
- 9.2. Operators.CofiniteLayer supplies the topology and T1Space instance,
  closed_old, compact_fresh, compact_iff, CoherentSpace instance,
  below_of_trace, CoreCompactSpace instance, baire, nonbaire and
  compactSpace_iff. The negative category assertion takes the layer to be ℕ.
  For implications used in 9.3 see not_locallyCompact,
  not_first, not_countable_ext, not_scott and not_wellFiltered.
- 9.3. Variants.prescribe and prescribe_non_t1 are the uniform constructions,
  including private compact_choice and chain_choice. For the T1 implications
  use dSpace_of_t1Space, tdSpace_of_t1Space, alexandrovDiscrete_of_tdSpace_of_scott.
  The chain proofs use OpenExtension Unit (the OpenExtension transfer
  instances and not_t1Space) and NatTopScottSpace (isOpen_iff, specLE_iff,
  instDSpace, instNoetherianSpace, not_tdSpace, not_t1Space and the compact,
  coherent, core-compact and Baire instances in Spaces.DomainTheorySpaces).
  The sum statements are tdSpace_sum_iff, dSpace_sum_iff, t1Space_sum_iff,
  coreCompactSpace_sum_iff, coherentSpace_sum_iff, locallyCompactSpace_sum_iff,
  scottTopologySpace_sum_iff, firstCountableTopology_sum_iff, countable_sum_iff,
  compactSpace_sum_iff and baireSpace_sum_iff.
- The twelve catalogue questions all have exact conjunctions. Theorems
  OpenProblems.Solutions.LiftHulls.op6106, op6158, op6162 and op6164 give
  the four representative cases, including the automatic failure
  of second countability and well-filteredness. Each of the remaining
  eight entries has its own exact opNNNN declaration in the same module.
  The proofs of 6107 and 6159 take the Baire choice in prescribe_non_t1.
  The six remaining proofs use the corresponding earlier equivalences
  from right to left. The
  uniform constructions give concrete examples directly. The earlier
  contributions concern the equivalences. The original proposers and
  profiles are named in notes/open-problems-survey/catalogue.json and the
  authors of the equivalence proofs are recorded in the eight award files.

## Checks and provenance

The thirteen modules in Spaces.LiftHull passed their targeted builds.
The independent reader checked all twelve conjunctions against the
corresponding compiled statements. The manuscript typeset
over three passes in eleven pages with no box or reference warnings.
The standard empty anchor warning comes from the masthead footnote.

The paper manifest records the theorem locations checked after the
OpenAlex search. Hofmann–Lawson was checked bibliographically via
Crossref. The direct journal PDF could not be fetched. The full text of
Shen et al. was checked for Corollary 4.11, Chen for Theorem 6.4,
Wang–Tang for Theorem 4.5 and the two comparison preprints for their
discussions. The project articles were checked locally. No priority
assertion is intended.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
