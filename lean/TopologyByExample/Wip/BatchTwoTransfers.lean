/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.SeparationVariants

/-!
# Products with a discrete or an indiscrete factor, and the one-point compactification

**Disjoint sums of a family.** For an arbitrary family of spaces `X i`, the disjoint sum
`Σ i, X i` is normal, completely normal, perfectly normal, semiregular, paracompact or countably
paracompact when every `X i` is. (Mathlib has extremal disconnectedness.)

**A discrete factor.** If `D` is discrete, `X × D` is homeomorphic to the disjoint sum of `|D|`
copies of `X`, and when `D` is nonempty each copy is an open and closed subspace. So for each of
the seven properties above (with extremal disconnectedness), `X × D` and `D × X` have the property
if and only if `X` has it.

**An indiscrete factor.** If `Y` is indiscrete and nonempty, the first projection `X × Y → X` is a
surjective inducing map; normality passes to the domain of such a map, and complete and perfect
normality to the domain of any inducing map, so `X × Y` is normal, completely normal or perfectly
normal if and only if `X` is.

**The one-point compactification.** `OnePoint X` is countable if and only if `X` is; if it is
totally path disconnected, so is `X`; and if `X` is connected, then either `X` is compact or
`OnePoint X` is connected.

Final homes: the sums of families and the discrete-factor results go to
`Operators/ProductTransfers.lean` (the family sums possibly to `Operators/Sum.lean`), the
indiscrete-factor results to `Operators/ProductTransfers.lean`, and the one-point results to
`Operators/OnePoint.lean`.

## Main statements

* `TopologyByExample.SeparatedNhds.sigma` and the `Σ` instances;
* `TopologyByExample.Homeomorph.sigmaEquivProdOfDiscrete`: `(Σ _ : D, X) ≃ₜ D × X` for discrete
  `D`;
* `TopologyByExample.normalSpace_prod_iff_of_discreteTopology_right` and `_left`, and likewise for
  `completelyNormalSpace`, `perfectlyNormalSpace`, `semiregularSpace`, `extremallyDisconnected`,
  `paracompactSpace` and `countablyParacompactSpace`;
* `Topology.IsInducing.normalSpace_of_surjective` (Mathlib has the inducing-map results for
  complete and perfect normality);
* `TopologyByExample.normalSpace_prod_iff_of_indiscreteTopology`,
  `TopologyByExample.completelyNormalSpace_prod_iff_of_indiscreteTopology`,
  `TopologyByExample.perfectlyNormalSpace_prod_iff_of_indiscreteTopology`;
* `TopologyByExample.countable_onePoint_iff`,
  `TopologyByExample.totallyPathDisconnectedSpace_of_onePoint`,
  `TopologyByExample.compactSpace_or_preconnectedSpace_onePoint`.

## Tags

disjoint sum, product, discrete, indiscrete, normal, completely normal, perfectly normal,
semiregular, extremally disconnected, paracompact, countably paracompact, one-point
compactification, connected, countable, totally path disconnected

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function

/-! ### Sums of families -/

namespace TopologyByExample

section Sigma

variable {ι : Type*} {X : ι → Type*} [∀ i, TopologicalSpace (X i)]

/-- Two sets of a disjoint sum have disjoint open neighbourhoods if their traces on each summand
do. -/
theorem SeparatedNhds.sigma {s t : Set (Σ i, X i)}
    (h : ∀ i, SeparatedNhds (Sigma.mk i ⁻¹' s) (Sigma.mk i ⁻¹' t)) : SeparatedNhds s t := by
  choose U V hU hV hsU htV hUV using h
  refine ⟨{p | p.2 ∈ U p.1}, {p | p.2 ∈ V p.1}, isOpen_sigma_iff.2 hU, isOpen_sigma_iff.2 hV,
    fun ⟨i, x⟩ hx ↦ hsU i hx, fun ⟨i, x⟩ hx ↦ htV i hx, ?_⟩
  exact Set.disjoint_left.2 fun ⟨i, x⟩ hU' hV' ↦ Set.disjoint_left.1 (hUV i) hU' hV'

/-- A disjoint sum of normal spaces is normal. -/
instance [∀ i, NormalSpace (X i)] : NormalSpace (Σ i, X i) where
  normal s t hs ht hst := by
    rw [isClosed_sigma_iff] at hs ht
    exact SeparatedNhds.sigma fun i ↦ normal_separation (hs i) (ht i) (hst.preimage _)

/-- A disjoint sum of completely normal spaces is completely normal. -/
instance [∀ i, CompletelyNormalSpace (X i)] : CompletelyNormalSpace (Σ i, X i) where
  completely_normal s t hst hts := by
    rw [← separatedNhds_iff_disjoint]
    refine SeparatedNhds.sigma fun i ↦ separatedNhds_iff_disjoint.2 (completely_normal ?_ ?_)
    · rw [← isOpenMap_sigmaMk.preimage_closure_eq_closure_preimage continuous_sigmaMk]
      exact hst.preimage _
    · rw [← isOpenMap_sigmaMk.preimage_closure_eq_closure_preimage continuous_sigmaMk]
      exact hts.preimage _

/-- A disjoint sum of perfectly normal spaces is perfectly normal: a closed set is the zero set of
the function that is, on each summand, a function whose zero set is its trace there. -/
instance [∀ i, PerfectlyNormalSpace (X i)] : PerfectlyNormalSpace (Σ i, X i) := by
  refine perfectlyNormalSpace_iff_forall_isClosed_preimage_zero.2 fun s hs ↦ ?_
  rw [isClosed_sigma_iff] at hs
  choose f hfs hf using fun i ↦
    perfectlyNormalSpace_iff_forall_isClosed_preimage_zero.1 inferInstance _ (hs i)
  refine ⟨⟨fun p ↦ f p.1 p.2, continuous_sigma fun i ↦ (f i).continuous⟩, ?_, ?_⟩
  · ext ⟨i, x⟩
    exact Set.ext_iff.1 (hfs i) x
  · exact fun ⟨i, x⟩ ↦ hf i x

/-- A set of a disjoint sum is regular open if and only if its traces on all summands are. -/
theorem isRegularOpen_sigma_iff {s : Set (Σ i, X i)} :
    IsRegularOpen s ↔ ∀ i, IsRegularOpen (Sigma.mk i ⁻¹' s) := by
  simp only [IsRegularOpen, ← isOpenMap_sigmaMk.preimage_closure_eq_closure_preimage
    continuous_sigmaMk, ← isOpenMap_sigmaMk.preimage_interior_eq_interior_preimage
    continuous_sigmaMk]
  refine ⟨fun h i ↦ by rw [h], fun h ↦ ?_⟩
  ext ⟨i, x⟩
  exact Set.ext_iff.1 (h i) x

/-- A disjoint sum of semiregular spaces is semiregular. -/
instance [∀ i, SemiregularSpace (X i)] : SemiregularSpace (Σ i, X i) := by
  rw [semiregularSpace_iff_isRegularOpen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ IsRegularOpen.isOpen hs) ?_
  rintro ⟨i, x⟩ U hx hU
  obtain ⟨V, hV, hxV, hVU⟩ :=
    (semiregularSpace_iff_isRegularOpen.1 inferInstance).exists_subset_of_mem_open
      (show x ∈ Sigma.mk i ⁻¹' U from hx) (hU.preimage continuous_sigmaMk)
  refine ⟨Sigma.mk i '' V, isRegularOpen_sigma_iff.2 fun j ↦ ?_, mem_image_of_mem _ hxV,
    image_subset_iff.2 hVU⟩
  by_cases h : j = i
  · subst h
    rwa [preimage_image_eq _ sigma_mk_injective]
  · have h' : Sigma.mk j ⁻¹' (Sigma.mk i '' V) = ∅ := eq_empty_of_forall_notMem fun y hy ↦ by
      obtain ⟨z, -, hzy⟩ := hy
      exact h (congrArg Sigma.fst hzy).symm
    rw [h']
    exact isRegularOpen_empty

/-- Locally finite open refinements of the traces of a cover on each summand give one of the cover
of the disjoint sum. -/
private theorem exists_refinement_sigma {U : Set (Set (Σ i, X i))} (V : ∀ i, Set (Set (X i)))
    (hVo : ∀ i, ∀ v ∈ V i, IsOpen v) (hV : ∀ i, ⋃₀ V i = univ)
    (hVf : ∀ i, LocallyFinite (fun v : V i ↦ (v : Set (X i))))
    (hVU : ∀ i, ∀ v ∈ V i, ∃ u ∈ preimage (Sigma.mk i) '' U, v ⊆ u) :
    ∃ W : Set (Set (Σ i, X i)), (∀ w ∈ W, IsOpen w) ∧ ⋃₀ W = univ ∧
      LocallyFinite (fun w : W ↦ (w : Set (Σ i, X i))) ∧ ∀ w ∈ W, ∃ u ∈ U, w ⊆ u := by
  refine ⟨⋃ i, image (Sigma.mk i) '' V i, ?_, ?_, ?_, ?_⟩
  · simp only [mem_iUnion, mem_image]
    rintro _ ⟨i, v, hv, rfl⟩
    exact isOpenMap_sigmaMk v (hVo i v hv)
  · refine eq_univ_of_forall fun ⟨i, x⟩ ↦ ?_
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 ((hV i).symm ▸ mem_univ x : x ∈ ⋃₀ V i)
    exact mem_sUnion.2 ⟨Sigma.mk i '' v, mem_iUnion.2 ⟨i, v, hv, rfl⟩, mem_image_of_mem _ hxv⟩
  · refine locallyFinite_subtype_iff.2 fun ⟨i, x⟩ ↦ ?_
    obtain ⟨t, ht, htf⟩ := locallyFinite_subtype_iff.1 (hVf i) x
    refine ⟨Sigma.mk i '' t, isOpenMap_sigmaMk.image_mem_nhds ht,
      (htf.image (image (Sigma.mk i))).subset ?_⟩
    rintro w ⟨hw, z, hzw, hzt⟩
    obtain ⟨j, v, hv, rfl⟩ := mem_iUnion.1 hw
    obtain ⟨a, ha, rfl⟩ := hzw
    obtain ⟨b, hb, hba⟩ := hzt
    obtain ⟨rfl, hab⟩ := Sigma.mk.inj_iff.1 hba
    exact ⟨v, ⟨hv, a, ha, eq_of_heq hab ▸ hb⟩, rfl⟩
  · simp only [mem_iUnion, mem_image]
    rintro _ ⟨i, v, hv, rfl⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVU i v hv
    exact ⟨u, hu, image_subset_iff.2 hvu⟩

omit [∀ i, TopologicalSpace (X i)] in
/-- The traces of a cover of a disjoint sum on a summand cover it. -/
private theorem sUnion_preimage_sigmaMk {U : Set (Set (Σ i, X i))} (hU : ⋃₀ U = univ) (i : ι) :
    ⋃₀ (preimage (Sigma.mk i) '' U) = univ := by
  rw [sUnion_image, ← preimage_iUnion₂, ← sUnion_eq_biUnion, hU, preimage_univ]

/-- A disjoint sum of paracompact spaces is paracompact. -/
instance [∀ i, ParacompactSpace (X i)] : ParacompactSpace (Σ i, X i) := by
  refine paracompactSpace_iff_sets.2 fun U hUo hU ↦ ?_
  choose V hVo hV hVf hVU using fun i ↦ paracompactSpace_iff_sets.1 (inferInstance :
    ParacompactSpace (X i)) (preimage (Sigma.mk i) '' U)
    (forall_mem_image.2 fun u hu ↦ (hUo u hu).preimage continuous_sigmaMk)
    (sUnion_preimage_sigmaMk hU i)
  exact exists_refinement_sigma V hVo hV hVf hVU

/-- A disjoint sum of countably paracompact spaces is countably paracompact. -/
instance [∀ i, CountablyParacompactSpace (X i)] : CountablyParacompactSpace (Σ i, X i) := by
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  choose V hVo hV hVf hVU using fun i ↦ CountablyParacompactSpace.locallyFinite_refinement
    (preimage (Sigma.mk i) '' U) (hUc.image _)
    (forall_mem_image.2 fun u hu ↦ (hUo u hu).preimage continuous_sigmaMk)
    (sUnion_preimage_sigmaMk hU i)
  exact exists_refinement_sigma V hVo hV hVf hVU

end Sigma

/-! ### Products with a discrete factor -/

namespace Homeomorph

/-- If `D` is discrete, the disjoint sum of copies of `X` indexed by `D` is homeomorphic to
`D × X`. -/
def sigmaEquivProdOfDiscrete (D X : Type*) [TopologicalSpace D] [DiscreteTopology D]
    [TopologicalSpace X] : (Σ _ : D, X) ≃ₜ D × X where
  toEquiv := Equiv.sigmaEquivProd D X
  continuous_toFun := continuous_sigma fun _ ↦ continuous_const.prodMk continuous_id
  continuous_invFun := continuous_prod_of_discrete_left.2 fun d ↦ by
    exact continuous_sigmaMk (σ := fun _ : D ↦ X) (i := d)

end Homeomorph

section Discrete

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- If `Y` is discrete, `X × Y` is homeomorphic to the disjoint sum of copies of `X` indexed by
`Y`. -/
private def prodHomeomorphSigmaRight [DiscreteTopology Y] : X × Y ≃ₜ Σ _ : Y, X :=
  (_root_.Homeomorph.prodComm X Y).trans (Homeomorph.sigmaEquivProdOfDiscrete Y X).symm

/-- If `X` is discrete, `X × Y` is homeomorphic to the disjoint sum of copies of `Y` indexed by
`X`. -/
private def prodHomeomorphSigmaLeft [DiscreteTopology X] : X × Y ≃ₜ Σ _ : X, Y :=
  (Homeomorph.sigmaEquivProdOfDiscrete X Y).symm

/-- If `Y` is discrete and nonempty, `X × Y` is normal if and only if `X` is. -/
theorem normalSpace_prod_iff_of_discreteTopology_right [DiscreteTopology Y] [Nonempty Y] :
    NormalSpace (X × Y) ↔ NormalSpace X := by
  rw [Homeomorph.normalSpace_iff prodHomeomorphSigmaRight]
  exact ⟨fun _ ↦ (IsClosedEmbedding.sigmaMk (σ := fun _ : Y ↦ X)
    (i := Classical.arbitrary Y)).normalSpace, fun _ ↦ inferInstance⟩

/-- If `X` is discrete and nonempty, `X × Y` is normal if and only if `Y` is. -/
theorem normalSpace_prod_iff_of_discreteTopology_left [DiscreteTopology X] [Nonempty X] :
    NormalSpace (X × Y) ↔ NormalSpace Y := by
  rw [Homeomorph.normalSpace_iff prodHomeomorphSigmaLeft]
  exact ⟨fun _ ↦ (IsClosedEmbedding.sigmaMk (σ := fun _ : X ↦ Y)
    (i := Classical.arbitrary X)).normalSpace, fun _ ↦ inferInstance⟩

/-- If `Y` is discrete and nonempty, `X × Y` is completely normal if and only if `X` is. -/
theorem completelyNormalSpace_prod_iff_of_discreteTopology_right [DiscreteTopology Y]
    [Nonempty Y] : CompletelyNormalSpace (X × Y) ↔ CompletelyNormalSpace X := by
  rw [Homeomorph.completelyNormalSpace_iff prodHomeomorphSigmaRight]
  exact ⟨fun _ ↦ (IsEmbedding.sigmaMk (σ := fun _ : Y ↦ X)
    (i := Classical.arbitrary Y)).isInducing.completelyNormalSpace, fun _ ↦ inferInstance⟩

/-- If `X` is discrete and nonempty, `X × Y` is completely normal if and only if `Y` is. -/
theorem completelyNormalSpace_prod_iff_of_discreteTopology_left [DiscreteTopology X]
    [Nonempty X] : CompletelyNormalSpace (X × Y) ↔ CompletelyNormalSpace Y := by
  rw [Homeomorph.completelyNormalSpace_iff prodHomeomorphSigmaLeft]
  exact ⟨fun _ ↦ (IsEmbedding.sigmaMk (σ := fun _ : X ↦ Y)
    (i := Classical.arbitrary X)).isInducing.completelyNormalSpace, fun _ ↦ inferInstance⟩

/-- If `Y` is discrete and nonempty, `X × Y` is perfectly normal if and only if `X` is. -/
theorem perfectlyNormalSpace_prod_iff_of_discreteTopology_right [DiscreteTopology Y]
    [Nonempty Y] : PerfectlyNormalSpace (X × Y) ↔ PerfectlyNormalSpace X := by
  rw [Homeomorph.perfectlyNormalSpace_iff prodHomeomorphSigmaRight]
  exact ⟨fun _ ↦ (IsEmbedding.sigmaMk (σ := fun _ : Y ↦ X)
    (i := Classical.arbitrary Y)).isInducing.perfectlyNormalSpace, fun _ ↦ inferInstance⟩

/-- If `X` is discrete and nonempty, `X × Y` is perfectly normal if and only if `Y` is. -/
theorem perfectlyNormalSpace_prod_iff_of_discreteTopology_left [DiscreteTopology X]
    [Nonempty X] : PerfectlyNormalSpace (X × Y) ↔ PerfectlyNormalSpace Y := by
  rw [Homeomorph.perfectlyNormalSpace_iff prodHomeomorphSigmaLeft]
  exact ⟨fun _ ↦ (IsEmbedding.sigmaMk (σ := fun _ : X ↦ Y)
    (i := Classical.arbitrary X)).isInducing.perfectlyNormalSpace, fun _ ↦ inferInstance⟩

/-- If `Y` is discrete and nonempty, `X × Y` is semiregular if and only if `X` is. -/
theorem semiregularSpace_prod_iff_of_discreteTopology_right [DiscreteTopology Y] [Nonempty Y] :
    SemiregularSpace (X × Y) ↔ SemiregularSpace X := by
  rw [Homeomorph.semiregularSpace_iff prodHomeomorphSigmaRight]
  exact ⟨fun _ ↦ .of_isOpenEmbedding (IsOpenEmbedding.sigmaMk (σ := fun _ : Y ↦ X)
    (i := Classical.arbitrary Y)), fun _ ↦ inferInstance⟩

/-- If `X` is discrete and nonempty, `X × Y` is semiregular if and only if `Y` is. -/
theorem semiregularSpace_prod_iff_of_discreteTopology_left [DiscreteTopology X] [Nonempty X] :
    SemiregularSpace (X × Y) ↔ SemiregularSpace Y := by
  rw [Homeomorph.semiregularSpace_iff prodHomeomorphSigmaLeft]
  exact ⟨fun _ ↦ .of_isOpenEmbedding (IsOpenEmbedding.sigmaMk (σ := fun _ : X ↦ Y)
    (i := Classical.arbitrary X)), fun _ ↦ inferInstance⟩

/-- If `Y` is discrete and nonempty, `X × Y` is extremally disconnected if and only if `X` is. -/
theorem extremallyDisconnected_prod_iff_of_discreteTopology_right [DiscreteTopology Y]
    [Nonempty Y] : ExtremallyDisconnected (X × Y) ↔ ExtremallyDisconnected X := by
  rw [Homeomorph.extremallyDisconnected_iff prodHomeomorphSigmaRight]
  exact ⟨fun _ ↦ ExtremallyDisconnected.of_isOpenEmbedding (IsOpenEmbedding.sigmaMk
    (σ := fun _ : Y ↦ X) (i := Classical.arbitrary Y)), fun _ ↦ inferInstance⟩

/-- If `X` is discrete and nonempty, `X × Y` is extremally disconnected if and only if `Y` is. -/
theorem extremallyDisconnected_prod_iff_of_discreteTopology_left [DiscreteTopology X]
    [Nonempty X] : ExtremallyDisconnected (X × Y) ↔ ExtremallyDisconnected Y := by
  rw [Homeomorph.extremallyDisconnected_iff prodHomeomorphSigmaLeft]
  exact ⟨fun _ ↦ ExtremallyDisconnected.of_isOpenEmbedding (IsOpenEmbedding.sigmaMk
    (σ := fun _ : X ↦ Y) (i := Classical.arbitrary X)), fun _ ↦ inferInstance⟩

/-- If `Y` is discrete and nonempty, `X × Y` is paracompact if and only if `X` is. -/
theorem paracompactSpace_prod_iff_of_discreteTopology_right [DiscreteTopology Y] [Nonempty Y] :
    ParacompactSpace (X × Y) ↔ ParacompactSpace X := by
  rw [Homeomorph.paracompactSpace_iff prodHomeomorphSigmaRight]
  exact ⟨fun _ ↦ (IsClosedEmbedding.sigmaMk (σ := fun _ : Y ↦ X)
    (i := Classical.arbitrary Y)).paracompactSpace, fun _ ↦ inferInstance⟩

/-- If `X` is discrete and nonempty, `X × Y` is paracompact if and only if `Y` is. -/
theorem paracompactSpace_prod_iff_of_discreteTopology_left [DiscreteTopology X] [Nonempty X] :
    ParacompactSpace (X × Y) ↔ ParacompactSpace Y := by
  rw [Homeomorph.paracompactSpace_iff prodHomeomorphSigmaLeft]
  exact ⟨fun _ ↦ (IsClosedEmbedding.sigmaMk (σ := fun _ : X ↦ Y)
    (i := Classical.arbitrary X)).paracompactSpace, fun _ ↦ inferInstance⟩

/-- If `Y` is discrete and nonempty, `X × Y` is countably paracompact if and only if `X` is. -/
theorem countablyParacompactSpace_prod_iff_of_discreteTopology_right [DiscreteTopology Y]
    [Nonempty Y] : CountablyParacompactSpace (X × Y) ↔ CountablyParacompactSpace X := by
  rw [Homeomorph.countablyParacompactSpace_iff prodHomeomorphSigmaRight]
  exact ⟨fun _ ↦ (IsClosedEmbedding.sigmaMk (σ := fun _ : Y ↦ X)
    (i := Classical.arbitrary Y)).countablyParacompactSpace, fun _ ↦ inferInstance⟩

/-- If `X` is discrete and nonempty, `X × Y` is countably paracompact if and only if `Y` is. -/
theorem countablyParacompactSpace_prod_iff_of_discreteTopology_left [DiscreteTopology X]
    [Nonempty X] : CountablyParacompactSpace (X × Y) ↔ CountablyParacompactSpace Y := by
  rw [Homeomorph.countablyParacompactSpace_iff prodHomeomorphSigmaLeft]
  exact ⟨fun _ ↦ (IsClosedEmbedding.sigmaMk (σ := fun _ : X ↦ Y)
    (i := Classical.arbitrary X)).countablyParacompactSpace, fun _ ↦ inferInstance⟩

end Discrete

end TopologyByExample

/-! ### Normality along surjective inducing maps -/

namespace Topology.IsInducing

variable {X' X : Type*} [TopologicalSpace X'] [TopologicalSpace X] {f : X' → X}

/-- The domain of a surjective inducing map into a normal space is normal. -/
theorem normalSpace_of_surjective [NormalSpace X] (hf : IsInducing f) (hs : Surjective f) :
    NormalSpace X' where
  normal s t hs' ht' hst := by
    obtain ⟨s₀, hs₀, rfl⟩ := hf.isClosed_iff.1 hs'
    obtain ⟨t₀, ht₀, rfl⟩ := hf.isClosed_iff.1 ht'
    exact (normal_separation hs₀ ht₀ (hst.of_preimage hs)).preimage hf.continuous

end Topology.IsInducing

/-! ### Products with an indiscrete factor -/

namespace TopologyByExample

section Indiscrete

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [IndiscreteTopology Y]

/-- If `Y` is indiscrete and nonempty, `X × Y` is normal if and only if `X` is. -/
theorem normalSpace_prod_iff_of_indiscreteTopology [Nonempty Y] :
    NormalSpace (X × Y) ↔ NormalSpace X :=
  ⟨fun _ ↦ normalSpace_of_normalSpace_prod_left (Y := Y), fun _ ↦
    isInducing_fst_of_indiscreteTopology.normalSpace_of_surjective Prod.fst_surjective⟩

/-- If `Y` is indiscrete and nonempty, `X × Y` is completely normal if and only if `X` is. -/
theorem completelyNormalSpace_prod_iff_of_indiscreteTopology [Nonempty Y] :
    CompletelyNormalSpace (X × Y) ↔ CompletelyNormalSpace X :=
  ⟨fun _ ↦ completelyNormalSpace_of_completelyNormalSpace_prod_left (Y := Y), fun _ ↦
    isInducing_fst_of_indiscreteTopology.completelyNormalSpace⟩

/-- If `Y` is indiscrete and nonempty, `X × Y` is perfectly normal if and only if `X` is. -/
theorem perfectlyNormalSpace_prod_iff_of_indiscreteTopology [Nonempty Y] :
    PerfectlyNormalSpace (X × Y) ↔ PerfectlyNormalSpace X :=
  ⟨fun _ ↦ perfectlyNormalSpace_of_perfectlyNormalSpace_prod_left (Y := Y), fun _ ↦
    isInducing_fst_of_indiscreteTopology.perfectlyNormalSpace⟩

end Indiscrete

/-! ### The one-point compactification -/

section OnePoint

variable {X : Type*} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- The one-point compactification of `X` is countable if and only if `X` is. -/
theorem countable_onePoint_iff : Countable (OnePoint X) ↔ Countable X :=
  Option.countable_iff

/-- If the one-point compactification of `X` is totally path disconnected, so is `X`. -/
theorem totallyPathDisconnectedSpace_of_onePoint
    [TotallyPathDisconnectedSpace (OnePoint X)] : TotallyPathDisconnectedSpace X :=
  .of_injective OnePoint.coe_injective OnePoint.continuous_coe

/-- If `X` is connected, then `X` is compact or its one-point compactification is connected: when
`X` is not compact it is dense in `OnePoint X`, and the closure of a connected set is connected. -/
theorem compactSpace_or_preconnectedSpace_onePoint [PreconnectedSpace X] :
    CompactSpace X ∨ PreconnectedSpace (OnePoint X) := by
  by_cases h : CompactSpace X
  · exact Or.inl h
  · have := not_compactSpace_iff.1 h
    exact Or.inr inferInstance

end OnePoint

end TopologyByExample
