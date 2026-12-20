# Review guide for TBE-J-00104

The public declarations appear in paper.yaml. All names below have root
`TopologyByExample`. In §§1–4 the default namespace is
`IndependentProjection`. Modules beginning with `ProjectionGroup` are
under `Theorems`. Private names identify steps within the checked proofs.
The compact-open topology throughout is induced by the map to continuous
maps. By `Homeomorph.mul_apply` the right factor acts first.

## Matching points and the stabiliser

* Definition 1.1 and Lemma 1.3 are `ClopenMatch` and `clopenMatch_iff`
  in `ProjectionGroupMatches`. The witnesses are two clopen sets with
  specified points and a homeomorphism between them taking one point
  to the other. The private `swap_matching_clopens` glues the two
  directions to the identity. For a clopen set and its disjoint
  homeomorphic image inside one space, see
  `OpenProblems.Solutions.ClopenTranslationSwap.clopenSwap` and its two
  application lemmas in `Theorems.SparseTwin042`.
* The stabiliser uses `exists_sumCongr_of_preserves` in
  `ProjectionGroupSizes` and `HomeoGroups.sumMapLeft`, `sumMapRight` with
  their injectivity lemmas in `Theorems.HomeomorphismGroupOperators`.
  Coordinatewise composition is checked on the two injections in
  `abelianHomeomorphismGroup_sum_iff_fixedCrossings`. Proposition 1.4 is
  `rigidSpace_sum_iff` in `ProjectionGroupMatches`. A nonempty clopen
  domain gives a match by taking any point and its image.
* Condition (1) and Lemma 2.1 are `FixedCrossings` and
  `FixedCrossings.square`, `.restrict`, `.pair` in
  `ProjectionGroupCrossing`. The three consecutive points are used
  in the private `not_two_steps`. The invariant set in `.restrict`
  is the displayed set of all points staying on their own side.
  The conclusion in `.pair` holds for every homeomorphism and every
  chosen move to the opposite side.
* Theorem 1.2 is `abelianHomeomorphismGroup_sum_iff` in
  `ProjectionGroupMatches`. The reduction to (1) uses
  `abelianHomeomorphismGroup_sum_iff_fixedCrossings`,
  `HomeoGroups.sum_abelian_reflects` and `FixedCrossings.abelian`.
  The orbit and square assertions use Lemma 2.1. Corollary 2.2 is
  `abelianHomeomorphismGroup_sum_of_rigid` and `square_eq_one_of_rigid`.
  None of these assumes either space is nonempty, connected or Hausdorff.
* Corollary 2.3 uses `ProjectionGroupOrbits`, `extend_restriction`,
  `fixedCrossings_of_abelian`, `orbit_pair_of_abelian`,
  `abelian_iff_pairs` and `involutive_of_totallySeparated`.
  The hypothesis is total separation. The historical comparison with
  van Mill also has formal support in `Spaces.VanMill.Construction`
  and `Spaces.VanMill.Main`. See `VanMill.boolean`, `translations`,
  `evaluation_iso`, `cardinality` and the instances for connectedness,
  abelianity and unique homogeneity. These parts use no continuum hypothesis.
* Theorem 2.4 uses `ProjectionGroupSupports`. The definitions are
  `leftSupport` and `matchingClopens`. The exact range and downward
  closure, `range_leftSupport` and `matchingClopens_mono`, hold
  unconditionally. `leftSupport_mul`, `matchingClopens_union` and
  `leftSupport_eq_empty_iff` use abelianity of the sum. Injectivity on
  rigid pairs and the full group description are `leftSupport_injective`
  and `rigid_sum_supports`. The isomorphism is expressed by injectivity,
  exact range and compatibility with the group law.

## Size, torsion and orbits

* In `ProjectionGroupSizes`, `summandTrace` uses the inverse image of the
  left summand. Proposition 3.1 uses `exists_surjection_of_traces`,
  `finiteHomeomorphismGroup_sum_iff_finite_traces` and
  `countableHomeomorphismGroup_sum_iff_countable_traces`. The at-most-countable
  and finite group reflection lemmas are in `HomeoGroups`. See also
  `finiteClopens_sum` in `ProjectionGroups`, `countableClopens_sum` and
  the corresponding two group equivalences under bounds on the families
  of clopen sets. The surjection needs a representative only for each
  realised trace.
* Theorem 3.2 is `torsionHomeomorphismGroup_sum_iff_returns`.
  For a bijection, preservation of a set is equivalent to having that
  set as its own preimage. The positive integer is quantified separately
  for each map. The finite-trace repetition and the finite-clopen case
  are in `torsionHomeomorphismGroup_sum_iff_of_finite_traces` and
  `torsionHomeomorphismGroup_sum_iff`. Return in two steps is
  `FixedCrossings.square` as used in `torsionHomeomorphismGroup_sum_of_abelian`.
* Theorem 3.3 is `localise_return` in `ProjectionGroupReturns`. The proof
  uses the private `invariant_of_return` in the first case and the clopen
  exchange in the second. The returned map fixes the complement pointwise.
  The abstract's formulation on the subspace is `orbit_of_return` for the
  inclusion. This gives one prescribed move at a time.
* For Corollary 3.4 apply `orbit_of_return` to the two summand embeddings.
  Extension in the other direction uses `HomeoGroups.sumMapLeft` and
  `sumMapRight`. The two finiteness implications are
  `finitelyManyOrbits_of_returns` (private `finitelyManyOrbits_of_returns_sum`
  treats both sides together) and `HomeoGroups.sum_finitelyManyOrbits`.
  The torsion and abelian cases have separate public declarations
  `finitelyManyOrbits_sum_of_torsion` and `finitelyManyOrbits_sum_of_abelian`.

## Group operations

* The subbasic tests for convergence and continuity of translations are
  the private `tendsto_iff`, `continuous_translate_left` and
  `continuous_translate_right` in `ProjectionGroups`. The reduction to
  convergence at the identity and Proposition 4.1 are
  `compactOpenHomeoGroup_of_tendsto_id` and
  `compactOpen_of_totallySeparated_abelian` in `ProjectionGroupOrbits`.
  The formal proofs work with arbitrary filters.
* Theorem 4.2 reflects to both sides by
  `sum_compactOpenHomeoGroup_reflects_left` and
  `sum_compactOpenHomeoGroup_reflects_right` in `Theorems.TinyBundle055`
  (private `sum_embedLeft_isInducing`). For finite clopens see
  `compactOpenHomeoGroup_sum_iff` in `ProjectionGroups`. The proof
  uses a point witnessing each incorrect clopen preimage in
  `eventually_stabilises`, followed by `restrict_tendsto`, `factors`
  and `sum_tendsto`. The other sufficient hypothesis is abelianity of
  the full sum group, in `compactOpen_sum_of_abelian` in
  `ProjectionGroupCompact`. Equation (2) and the modified nets are
  `eventually_preserves_on` and `patched_factors`. The proof compares
  the products and inverses separately on each fixed compact test set.
* Corollary 4.3 is `discreteTopology_sum_of_rigid` in
  `Operators.CofinitePointSwaps`. Only the left summand needs to be compact.

## Connected summand

* Lemma 5.1 and the double coset statement of Theorem 5.2 are in
  `ProjectionGroupConnected`. The condition `PreconnectedSpace`
  includes the empty space as in the text. The key declarations are
  `preserves_of_inter`, `correct_on_preconnected`,
  `sumCongr_on_same_side` and `two_double_cosets`. Interchange
  the summands first to put the connected one on the left.
* For (i) and (ii), `two_cosets_surjection` in that module covers
  the group by an image of the stabiliser and its square. For (iii)
  see `exists_return_of_connected`, with torsion needed only on the
  right, then Theorem 3.2. For (iv) the argument is
  `finite_orbits_of_restriction` applied to each injection.
  For (v), see `eventually_preserves_of_connected` and the private
  `factors_of_connected` in `ProjectionGroupConnectedOperations`.
  Each of the five properties has a public
  `_sum_iff_of_connected_left` theorem. Their symmetric forms in
  the latter module end in `_sum_iff_of_connected`.

## Examples, abstract and web essay

* For Theorem 6.1 the namespace is `CofinitePoint`. Its topology and
  compactness are in `Operators.CofinitePoint`, with the definitional
  unfolding `isOpen_iff'` in `Operators.CofinitePointHomeoTransfers`.
  In `Operators.CofinitePointSwaps`, `FiniteClopenCover` requires a
  finite clopen neighbourhood at each point. The extra point and
  rigidity are treated by `apply_point_of_finiteClopenCover` and
  `rigid_of_finiteClopenCover`. The clopen copies and the two-point
  orbits use `isClopen_base_image_of_finite`, `match_finite_clopen`,
  `swap_cases`, `swap_fixes_point` and `swap_apply`.
  The isomorphism is expressed concretely by
  `swapSupport_classification`, giving injectivity, exact range and
  symmetric difference for multiplication. Its proof uses
  `swapSupport_finite`, `swapSupport_clopen`, `exists_swapSupport`,
  `range_swapSupport`, `swapSupport_injective` and `swapSupport_mul`.
  The size conclusions are `not_finiteHomeomorphismGroup_sum` and
  `countableHomeomorphismGroup_sum`.
* Example 6.2 is `ChainSwaps.classification` in
  `Spaces.CofinitePointSwapChains`. The order and components used in the
  rigidity proof come from `UpperSetSigma` in
  `Spaces.CuratedPruningPass2Spaces`, particularly `mem_open_iff_le`,
  `connectedComponent_eq_fiber` and `homeo_eq_id`. The chain indexed
  by n has n+1 points by `ChainSwaps.fibre_ncard`. See `cover`,
  `rigid_Y`, `rigid_X`, `not_compact_Y` and `compact_X`. The exact
  coordinates for the group are `clopen_indices`, `support_indices`,
  `indices_injective`, `range_indices` and `indices_mul`.
  Countably infinitely many traces is `traces`. The return bound is
  Corollary 2.2 on these two rigid spaces.
* Example 6.3 uses `HomeoGroups.discrete_compactOpenHomeoGroup`
  and `compact_t2_compactOpenHomeoGroup` in
  `Theorems.HomeomorphismGroupCore`. For compact Hausdorff composition
  the latter invokes Mathlib's `ContinuousMap.continuous_comp'`.
  In `Theorems.SparseTwin075` the section for
  `SpaceProperties.OpcSumNatHomeo.not_compactOpenHomeoGroup` uses
  the displayed `shift`, `tendsToIdentity` and `inversion_fails`.
  The proof contradicts continuity of inversion itself at the identity.
  The recorded resolution of TBE-OP-4940 is
  `OpenProblems.Solutions.TbeOp4940.disproved` in
  `OpenProblems.Resolved.FrontierMinedImplications`.
* The summary and abstract use Theorems 1.2 and 2.4, Proposition 1.4,
  §3, Theorems 4.2 and 5.2 and Example 6.2. The introduction and web essay use
  Examples 6.2 and 6.3 and the cofinite neighbourhood criterion
  of `CofinitePoint.isOpen_iff'`. The argument with a hypothetical predecessor
  in one row specialises Lemma 2.1 to a trivial stabiliser. The web
  criterion is Theorem 1.2 under its first condition.

## Literature and credit

The remarks on Arens, Dijkstra, Matui, Monk, Simon, van Mill, YCor
and the earlier finite-copy paper are attributed background. Israel's
answer of 17 March 2011 gives the final example with an exponential
indexing of the isolated points. The article supplies the full proof.
The formal solution of TBE-OP-4940 was directed by Lucas Wiman,
as was the exchange used in the proof of Lemma 2.1. The award credits
GPT-6.2 Astra for the shift argument, with checking by Claude. The
finite-chain construction, general results on sums and supporting
compact-open work were directed by David R. MacIver. The draft and
general sum proofs are by GPT-6. Earlier proofs also use Claude, Gemini
and Google and OpenAI models whose versions were not recorded.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
