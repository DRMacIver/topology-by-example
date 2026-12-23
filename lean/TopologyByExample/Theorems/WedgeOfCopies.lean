/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.WedgeOfCopies
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import Mathlib.SetTheory.Cardinal.Continuum
import TopologyByExample.Operators.CoreProductTransfers
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.SeparableProduct
import TopologyByExample.Theorems.CompactFactorMeta
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.Consolidated.Dimension
import TopologyByExample.Theorems.Consolidated.OkunevProduct
import TopologyByExample.Theorems.CountableProduct
import TopologyByExample.Theorems.EmbeddingHeredity
import TopologyByExample.Theorems.LevelConeTransfers
import TopologyByExample.Theorems.LocallyCompactCategory
import TopologyByExample.Theorems.LuzinSets
import TopologyByExample.Theorems.ProductFactors
import TopologyByExample.Theorems.TinyBundle003
import TopologyByExample.Theorems.TinyBundle008

/-!
# Transfer theorems for wedges of copies

A wedge of copies of `X` over `L` is a continuous image of `X × L`. It contains closed copies of `X`
and of `L`, and off its vertex it is an open subspace of the product. We derive the countability,
covering, category and connectedness properties of the wedge from those of `X` and `L`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.Copies

universe u v

/-- Countable tightness passes to subspaces. -/
theorem countablyTightSpace_of_isInducing {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    [hZ : CountablyTightSpace Z] {f : Y → Z} (hf : IsInducing f) : CountablyTightSpace Y := by
  refine ⟨fun A y hy ↦ ?_⟩
  rw [hf.closure_eq_preimage_closure_image] at hy
  obtain ⟨C, hCA, hC, hyC⟩ := hZ.out _ _ hy
  choose g hg hgf using fun z : C ↦ hCA z.property
  have := hC.to_subtype
  refine ⟨range g, range_subset_iff.2 hg, countable_range g, ?_⟩
  rw [hf.closure_eq_preimage_closure_image]
  refine closure_mono (fun z hz ↦ ?_) hyC
  exact ⟨g ⟨z, hz⟩, mem_range_self _, hgf ⟨z, hz⟩⟩

/-- Every compact subset stays finite on passing to a subspace. -/
theorem anticompactSpace_of_injective {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    [hZ : AnticompactSpace Z] {f : Y → Z} (hf : Continuous f) (hi : Function.Injective f) :
    AnticompactSpace Y :=
  ⟨fun _ hK ↦ (hZ.finite_of_isCompact _ (hK.image hf)).of_finite_image hi.injOn⟩

variable {X : Type u} {L : Type v} [TopologicalSpace X] [TopologicalSpace L] {x₀ : X}

/-! ### Continuous images of the product -/

theorem compactSpace [CompactSpace X] [CompactSpace L] : CompactSpace (Copies {x₀} L) :=
  (mk_surjective _).compactSpace (continuous_mk _)

theorem seqCompactSpace [SeqCompactSpace X] [SeqCompactSpace L] :
    SeqCompactSpace (Copies {x₀} L) := by
  refine ⟨fun z _ ↦ ?_⟩
  choose p hp using fun n ↦ mk_surjective {x₀} (z n)
  obtain ⟨a, φ, hφ, ha⟩ := SeqCompactSpace.tendsto_subseq fun n ↦ (p n).1
  obtain ⟨b, ψ, hψ, hb⟩ := SeqCompactSpace.tendsto_subseq fun n ↦ (p (φ n)).2
  refine ⟨mk _ (a, b), mem_univ _, φ ∘ ψ, hφ.comp hψ, ?_⟩
  have := ((continuous_mk {x₀}).tendsto (a, b)).comp
    ((ha.comp hψ.tendsto_atTop).prodMk_nhds hb)
  refine this.congr fun n ↦ ?_
  exact hp _

theorem countablyCompactSpace_of_prod [h : CountablyCompactSpace (X × L)] :
    CountablyCompactSpace (Copies {x₀} L) := by
  refine ⟨?_⟩
  have := h.isCountablyCompact_univ.image (continuous_mk {x₀})
  rwa [image_univ, (mk_surjective _).range_eq] at this

theorem separableSpace [SeparableSpace X] [SeparableSpace L] :
    SeparableSpace (Copies {x₀} L) :=
  (mk_surjective _).denseRange.separableSpace (continuous_mk _)

theorem lindelofSpace_of_prod [h : LindelofSpace (X × L)] : LindelofSpace (Copies {x₀} L) := by
  refine ⟨?_⟩
  have := h.isLindelof_univ.image (continuous_mk {x₀})
  rwa [image_univ, (mk_surjective _).range_eq] at this

theorem sigmaCompactSpace_of_prod [h : SigmaCompactSpace (X × L)] :
    SigmaCompactSpace (Copies {x₀} L) := by
  rw [← isSigmaCompact_univ_iff, ← (mk_surjective {x₀}).range_eq, ← image_univ]
  exact h.isSigmaCompact_univ.image (continuous_mk _)

/-- The countable chain condition passes to continuous images. -/
theorem ccc_image {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z] {f : Y → Z}
    (hf : Continuous f) (hs : Function.Surjective f)
    (h : ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) (S : Set (Set Z)) (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty)
    (hd : S.PairwiseDisjoint id) : S.Countable := by
  refine countable_of_injective_of_countable_image (f := preimage f)
    hs.preimage_injective.injOn (h _ ?_ ?_)
  · rintro _ ⟨s, hs', rfl⟩
    exact ⟨(hS s hs').1.preimage hf, (hS s hs').2.preimage hs⟩
  · rintro _ ⟨s, hs', rfl⟩ _ ⟨t, ht, rfl⟩ hst
    exact (hd hs' ht fun h ↦ hst (h ▸ rfl)).preimage f

/-! ### The projections -/

theorem isOpenMap_proj [Nonempty L] :
    IsOpenMap (proj x₀ : Copies {x₀} L → X) := by
  refine IsOpenMap.of_nhds_le fun z A hA ↦ ?_
  rcases vertex_or z with hz | ⟨p, rfl⟩
  · obtain ⟨V, hV, h⟩ := (mem_nhds_vertex hz).1 (mem_map.1 hA)
    rw [hz]
    refine mem_of_superset hV fun x hx ↦ ?_
    exact h (show slice x₀ (Classical.arbitrary L) x ∈ _ from hx)
  · have h := (continuous_mk (X := X) (L := L) {x₀}).continuousAt (x := p.val) (mem_map.1 hA)
    have := isOpenMap_fst.image_mem_nhds h
    refine mem_of_superset this ?_
    rintro _ ⟨q, hq, rfl⟩
    exact hq

theorem preconnectedSpace_iff [Nonempty L] :
    PreconnectedSpace (Copies {x₀} L) ↔ PreconnectedSpace X := by
  refine ⟨fun h ↦ ⟨by
      have := h.isPreconnected_univ.image _ (continuous_proj (x₀ := x₀) (L := L)).continuousOn
      rwa [image_univ, proj_surjective.range_eq] at this⟩,
    fun _ ↦ ⟨isPreconnected_of_forall (mk _ (x₀, Classical.arbitrary L)) fun z _ ↦ ?_⟩⟩
  obtain ⟨⟨x, l⟩, rfl⟩ := mk_surjective _ z
  exact ⟨range (slice x₀ l), subset_univ _, ⟨x₀, eq_of_proj rfl rfl⟩, ⟨x, rfl⟩,
    isPreconnected_range (continuous_slice l)⟩

theorem pathPreconnectedSpace_iff [Nonempty L] :
    PathPreconnectedSpace (Copies {x₀} L) ↔ PathPreconnectedSpace X := by
  refine ⟨fun h ↦ ⟨fun x y ↦ ?_⟩, fun h ↦ ⟨fun z w ↦ ?_⟩⟩
  · let l := Classical.arbitrary L
    exact (h.joined (slice x₀ l x) (slice x₀ l y)).map continuous_proj
  · obtain ⟨⟨x, l⟩, rfl⟩ := mk_surjective _ z
    obtain ⟨⟨y, m⟩, rfl⟩ := mk_surjective _ w
    have h₁ : Joined (slice x₀ l x) (slice x₀ l x₀) := (h.joined x x₀).map (continuous_slice l)
    have h₂ : Joined (slice x₀ m x₀) (slice x₀ m y) := (h.joined x₀ y).map (continuous_slice m)
    have : slice x₀ l x₀ = slice x₀ m x₀ := eq_of_proj rfl rfl
    exact h₁.trans (this ▸ h₂)

theorem stronglyConnectedSpace_iff [Nonempty L] :
    StronglyConnectedSpace (Copies {x₀} L) ↔ StronglyConnectedSpace X :=
  ⟨fun _ ↦ stronglyConnectedSpace_of_surjective (f := (proj x₀ : Copies {x₀} L → X))
      proj_surjective continuous_proj,
    fun _ ↦ stronglyConnectedSpace⟩

/-! ### Reflection to the first factor -/

section Off

variable [T1Space X]

/-- Off the vertex the wedge is a product. -/
def offHomeomorph (x₀ : X) (L : Type*) [TopologicalSpace L] :
    Off x₀ L ≃ₜ {x : X // x ≠ x₀} × L where
  toFun p := (⟨p.val.1, p.property⟩, p.val.2)
  invFun p := ⟨(p.1.val, p.2), p.1.property⟩
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

/-- The index of a point away from the vertex. -/
theorem isOpenMap_index : IsOpenMap fun p : Off x₀ L ↦ p.val.2 :=
  isOpenMap_snd.comp isOpen_off.isOpenMap_subtypeVal

omit [TopologicalSpace X] [TopologicalSpace L] [T1Space X] in
theorem index_surjective [Nontrivial X] : Function.Surjective fun p : Off x₀ L ↦ p.val.2 :=
  fun l ↦ ⟨⟨((exists_ne x₀).choose, l), (exists_ne x₀).choose_spec⟩, rfl⟩

omit [T1Space X] in
theorem continuous_index : Continuous fun p : Off x₀ L ↦ p.val.2 :=
  continuous_snd.comp continuous_subtypeVal

theorem separableSpace_iff [Nontrivial X] [Nonempty L] :
    SeparableSpace (Copies {x₀} L) ↔ SeparableSpace X ∧ SeparableSpace L := by
  refine ⟨fun _ ↦ ⟨(proj_surjective (x₀ := x₀) (L := L)).denseRange.separableSpace
      continuous_proj, ?_⟩,
    fun ⟨_, _⟩ ↦ separableSpace⟩
  have : SeparableSpace (Off x₀ L) := isOpenEmbedding_of.separableSpace
  exact index_surjective.denseRange.separableSpace (continuous_index (x₀ := x₀))

theorem locallyConnectedSpace_iff [Nontrivial X] [Nonempty L] :
    LocallyConnectedSpace (Copies {x₀} L) ↔ LocallyConnectedSpace X ∧ LocallyConnectedSpace L := by
  constructor
  · intro _
    have : LocallyConnectedSpace (Off x₀ L) := isOpenEmbedding_of.locallyConnectedSpace
    exact ⟨((isOpenMap_proj (x₀ := x₀) (L := L)).isQuotientMap continuous_proj
        proj_surjective).locallyConnectedSpace,
      ((isOpenMap_index (x₀ := x₀) (L := L)).isQuotientMap continuous_index
        index_surjective).locallyConnectedSpace⟩
  · rintro ⟨_, _⟩
    refine locallyConnectedSpace_iff_connected_subsets.2 fun z A hA ↦ ?_
    rcases vertex_or z with hz | ⟨p, rfl⟩
    · obtain ⟨V, hV, hVA⟩ := (mem_nhds_vertex hz).1 hA
      obtain ⟨C, hC, hCc, hCV⟩ := locallyConnectedSpace_iff_connected_subsets.1 ‹_› x₀ V hV
      refine ⟨_, (mem_nhds_vertex hz).2 ⟨C, hC, Subset.rfl⟩, ?_, (preimage_mono hCV).trans hVA⟩
      refine isPreconnected_of_forall z fun w hw ↦ ?_
      obtain ⟨⟨x, l⟩, rfl⟩ := mk_surjective _ w
      refine ⟨slice x₀ l '' C, ?_, ⟨x₀, mem_of_mem_nhds hC, eq_of_proj rfl hz⟩, ⟨x, hw, rfl⟩,
        hCc.image _ (continuous_slice l).continuousOn⟩
      rintro _ ⟨y, hy, rfl⟩
      exact hy
    · have : LocallyConnectedSpace (Off x₀ L) :=
        (isOpen_off (x₀ := x₀) (L := L)).isOpenEmbedding_subtypeVal.locallyConnectedSpace
      obtain ⟨C, hC, hCc, hCA⟩ := locallyConnectedSpace_iff_connected_subsets.1 this p _
        (isOpenEmbedding_of.continuous.continuousAt hA)
      exact ⟨_, isOpenEmbedding_of.image_mem_nhds.2 hC,
        hCc.image _ isOpenEmbedding_of.continuous.continuousOn, image_subset_iff.2 hCA⟩

theorem locallyPathConnectedSpace_iff [Nontrivial X] [Nonempty L] :
    LocallyPathConnectedSpace (Copies {x₀} L) ↔
      LocallyPathConnectedSpace X ∧ LocallyPathConnectedSpace L := by
  constructor
  · intro _
    have : LocallyPathConnectedSpace (Off x₀ L) := isOpenEmbedding_of.locallyPathConnectedSpace
    exact ⟨((isOpenMap_proj (x₀ := x₀) (L := L)).isQuotientMap continuous_proj
        proj_surjective).locallyPathConnectedSpace,
      ((isOpenMap_index (x₀ := x₀) (L := L)).isQuotientMap continuous_index
        index_surjective).locallyPathConnectedSpace⟩
  · rintro ⟨_, _⟩
    refine ⟨fun z ↦ hasBasis_self.2 fun A hA ↦ ?_⟩
    rcases vertex_or z with hz | ⟨p, rfl⟩
    · obtain ⟨V, hV, hVA⟩ := (mem_nhds_vertex hz).1 hA
      obtain ⟨C, hC, hCc, hCV⟩ :=
        hasBasis_self.1 (LocallyPathConnectedSpace.path_connected_basis x₀) V hV
      refine ⟨_, (mem_nhds_vertex hz).2 ⟨C, hC, Subset.rfl⟩, ?_, (preimage_mono hCV).trans hVA⟩
      have hx : x₀ ∈ C := mem_of_mem_nhds hC
      refine ⟨z, (congrArg (· ∈ C) hz).mpr hx, fun {w} hw ↦ ?_⟩
      obtain ⟨⟨x, l⟩, rfl⟩ := mk_surjective _ w
      have h := (hCc.joinedIn x₀ hx x hw).map
        (continuous_slice (x₀ := x₀) l).continuousOn
      have hzl : z = slice x₀ l x₀ := eq_of_proj hz rfl
      rw [hzl]
      exact h.mono (image_subset_iff.2 fun y hy ↦ hy)
    · have : LocallyPathConnectedSpace (Off x₀ L) :=
        (isOpen_off (x₀ := x₀) (L := L)).isOpenEmbedding_subtypeVal.locallyPathConnectedSpace
      obtain ⟨C, hC, hCc, hCA⟩ :=
        hasBasis_self.1 (LocallyPathConnectedSpace.path_connected_basis p) _
          (isOpenEmbedding_of.continuous.continuousAt hA)
      exact ⟨_, isOpenEmbedding_of.image_mem_nhds.2 hC,
        hCc.image isOpenEmbedding_of.continuous, image_subset_iff.2 hCA⟩

/-! ### Countability -/

theorem firstCountableTopology [FirstCountableTopology X] [FirstCountableTopology L] :
    FirstCountableTopology (Copies {x₀} L) := by
  refine ⟨fun z ↦ ?_⟩
  rcases vertex_or z with hz | ⟨p, rfl⟩
  · rw [nhds_vertex hz]
    infer_instance
  · have : FirstCountableTopology (Off x₀ L) :=
      IsEmbedding.subtypeVal.isInducing.firstCountableTopology
    rw [← isOpenEmbedding_of.map_nhds_eq]
    infer_instance

theorem secondCountableTopology [SecondCountableTopology X] [SecondCountableTopology L] :
    SecondCountableTopology (Copies {x₀} L) := by
  have hX := isBasis_countableBasis X
  have : SecondCountableTopology (Off x₀ L) :=
    IsEmbedding.subtypeVal.isInducing.secondCountableTopology
  have hO := isBasis_countableBasis (Off x₀ L)
  refine IsTopologicalBasis.secondCountableTopology
    (b := preimage (proj x₀) '' countableBasis X ∪ image of '' countableBasis (Off x₀ L))
    (isTopologicalBasis_of_isOpen_of_nhds ?_ fun z A hz hA ↦ ?_)
    (((countable_countableBasis X).image _).union ((countable_countableBasis _).image _))
  · rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
    · exact (hX.isOpen hU).preimage continuous_proj
    · exact isOpenEmbedding_of.isOpenMap _ (hO.isOpen hU)
  · rcases vertex_or z with hz' | ⟨p, rfl⟩
    · obtain ⟨V, hV, hVA⟩ := (mem_nhds_vertex hz').1 (hA.mem_nhds hz)
      obtain ⟨U, hU, hxU, hUV⟩ := hX.mem_nhds_iff.1 hV
      exact ⟨_, .inl ⟨U, hU, rfl⟩, (congrArg (· ∈ U) hz').mpr hxU, (preimage_mono hUV).trans hVA⟩
    · obtain ⟨U, hU, hpU, hUA⟩ := hO.mem_nhds_iff.1
        ((hA.preimage isOpenEmbedding_of.continuous).mem_nhds hz)
      exact ⟨_, .inr ⟨U, hU, rfl⟩, mem_image_of_mem _ hpU, image_subset_iff.2 hUA⟩

/-- A subset whose closure contains the vertex has a countable subset with this property, if its
projection has one. -/
theorem countablyTightSpace_of_off [hX : CountablyTightSpace X]
    [hO : CountablyTightSpace (Off x₀ L)] : CountablyTightSpace (Copies {x₀} L) := by
  refine ⟨fun A z hz ↦ ?_⟩
  rcases vertex_or z with hz' | ⟨p, rfl⟩
  · have h1 : x₀ ∈ closure (proj x₀ '' A) := by
      have := image_closure_subset_closure_image continuous_proj
        (mem_image_of_mem (proj x₀) hz)
      rwa [hz'] at this
    obtain ⟨C, hCA, hC, hx⟩ := hX.out _ _ h1
    have hCA' : ∀ x, ∃ z, x ∈ C → z ∈ A ∧ proj x₀ z = x := fun x ↦ by
      by_cases hx : x ∈ C
      · obtain ⟨z, hz⟩ := hCA hx
        exact ⟨z, fun _ ↦ hz⟩
      · exact ⟨z, fun h ↦ absurd h hx⟩
    choose g hg using hCA'
    refine ⟨g '' C, image_subset_iff.2 fun x hx ↦ (hg x hx).1, hC.image _,
      mem_closure_iff_nhds.2 fun N hN ↦ ?_⟩
    obtain ⟨V, hV, hVN⟩ := (mem_nhds_vertex hz').1 hN
    obtain ⟨x, hxV, hxC⟩ := mem_closure_iff_nhds.1 hx V hV
    exact ⟨g x, hVN (show proj x₀ (g x) ∈ V from (hg x hxC).2.symm ▸ hxV), mem_image_of_mem _ hxC⟩
  · have h1 : p ∈ closure (of ⁻¹' A) := by
      rw [← isOpenEmbedding_of.isOpenMap.preimage_closure_eq_closure_preimage
        isOpenEmbedding_of.continuous]
      exact hz
    obtain ⟨C, hCA, hC, hp⟩ := hO.out _ _ h1
    exact ⟨of '' C, image_subset_iff.2 hCA, hC.image _,
      image_closure_subset_closure_image isOpenEmbedding_of.continuous (mem_image_of_mem _ hp)⟩

theorem frechetUrysohnSpace_of_off [hX : FrechetUrysohnSpace X]
    [hO : FrechetUrysohnSpace (Off x₀ L)] : FrechetUrysohnSpace (Copies {x₀} L) := by
  refine ⟨fun A z hz ↦ ?_⟩
  rcases vertex_or z with hz' | ⟨p, rfl⟩
  · have h1 : x₀ ∈ closure (proj x₀ '' A) := by
      have := image_closure_subset_closure_image continuous_proj
        (mem_image_of_mem (proj x₀) hz)
      rwa [hz'] at this
    obtain ⟨u, hu, hux⟩ := mem_closure_iff_seq_limit.1 h1
    choose w hw hwu using hu
    refine ⟨w, hw, ?_⟩
    rw [nhds_vertex hz', tendsto_comap_iff]
    exact hux.congr fun n ↦ (hwu n).symm
  · have h1 : p ∈ closure (of ⁻¹' A) := by
      rw [← isOpenEmbedding_of.isOpenMap.preimage_closure_eq_closure_preimage
        isOpenEmbedding_of.continuous]
      exact hz
    obtain ⟨u, hu, hup⟩ := mem_closure_iff_seq_limit.1 h1
    exact ⟨of ∘ u, hu, (isOpenEmbedding_of.continuous.tendsto p).comp hup⟩

theorem countablyTightSpace [CountablyTightSpace X] [FirstCountableTopology L] :
    CountablyTightSpace (Copies {x₀} L) := by
  have : CountablyTightSpace (X × L) := ProductFactors.countablyTightSpace_prod
  have : CountablyTightSpace (Off x₀ L) :=
    countablyTightSpace_of_isInducing IsEmbedding.subtypeVal.isInducing
  exact countablyTightSpace_of_off

theorem countablyTightSpace' [FirstCountableTopology X] [CountablyTightSpace L] :
    CountablyTightSpace (Copies {x₀} L) := by
  have : CountablyTightSpace (X × L) := ProductFactors.countablyTightSpace_prod'
  have : CountablyTightSpace X := ⟨fun A x hx ↦ by
    obtain ⟨u, hu, hux⟩ := mem_closure_iff_seq_limit.1 hx
    exact ⟨range u, range_subset_iff.2 hu, countable_range u,
      mem_closure_of_tendsto hux (.of_forall mem_range_self)⟩⟩
  have : CountablyTightSpace (Off x₀ L) :=
    countablyTightSpace_of_isInducing IsEmbedding.subtypeVal.isInducing
  exact countablyTightSpace_of_off

theorem sequentiallyDiscreteSpace [hX : SequentiallyDiscreteSpace X]
    [hL : SequentiallyDiscreteSpace L] : SequentiallyDiscreteSpace (Copies {x₀} L) := by
  refine ⟨fun u z hu ↦ ?_⟩
  have h1 := hX.eventually_eq_of_tendsto _ _ ((continuous_proj.tendsto z).comp hu)
  rcases vertex_or z with hz | ⟨p, rfl⟩
  · filter_upwards [h1] with n hn
    exact eq_of_proj (hn.trans hz) hz
  · have h2 : ∀ᶠ n in atTop, u n ∈ range (of : Off x₀ L → Copies {x₀} L) :=
      hu (isOpenEmbedding_of.isOpen_range.mem_nhds (mem_range_self p))
    obtain ⟨v, hv⟩ : ∃ v : ℕ → Off x₀ L, ∀ᶠ n in atTop, of (v n) = u n := by
      have : ∀ n, ∃ q : Off x₀ L, u n ∈ range (of : Off x₀ L → Copies {x₀} L) → of q = u n :=
        fun n ↦ by
          by_cases h : u n ∈ range (of : Off x₀ L → Copies {x₀} L)
          · exact ⟨h.choose, fun _ ↦ h.choose_spec⟩
          · exact ⟨p, fun h' ↦ absurd h' h⟩
      choose v hv using this
      exact ⟨v, h2.mono fun n hn ↦ hv n hn⟩
    have h3 : Tendsto v atTop (𝓝 p) :=
      isOpenEmbedding_of.isInducing.tendsto_nhds_iff.2 (hu.congr' (hv.mono fun n hn ↦ hn.symm))
    have h4 := hL.eventually_eq_of_tendsto _ _ ((continuous_index.tendsto p).comp h3)
    filter_upwards [h1, h4, hv] with n h1 h4 hv
    rw [Function.comp_apply, ← hv] at h1
    rw [← hv]
    exact congrArg of (Subtype.ext (Prod.ext h1 h4))

theorem anticompactSpace [hX : AnticompactSpace X] [hL : AnticompactSpace L] :
    AnticompactSpace (Copies {x₀} L) := by
  refine ⟨fun K hK ↦ ?_⟩
  have h1 : (proj x₀ '' K).Finite :=
    hX.finite_of_isCompact _ (hK.image continuous_proj)
  refine (h1.biUnion (t := fun x ↦ K ∩ proj x₀ ⁻¹' {x}) fun x _ ↦ ?_).subset fun z hz ↦
    mem_biUnion (mem_image_of_mem _ hz) ⟨hz, rfl⟩
  by_cases hx : x = x₀
  · refine Subsingleton.finite fun z hz w hw ↦ eq_of_proj ?_ ?_
    · exact hz.2.trans hx
    · exact hw.2.trans hx
  · have h2 : IsCompact (fibre x₀ x ⁻¹' K : Set L) :=
      (isClosedEmbedding_fibre hx).isCompact_preimage hK
    refine ((hL.finite_of_isCompact _ h2).image (fibre x₀ x)).subset ?_
    rintro z ⟨hz, hzx⟩
    obtain ⟨⟨y, l⟩, rfl⟩ := mk_surjective _ z
    obtain rfl : y = x := hzx
    exact ⟨l, hz, rfl⟩

/-! ### Covering properties -/

/-- Refine a cover of the wedge from a refinement on the product. -/
private theorem exists_refinement [Nonempty L] {U : Set (Set (Copies {x₀} L))}
    (hUo : ∀ u ∈ U, IsOpen u) (hU : ⋃₀ U = univ)
    (h : ∃ V : Set (Set (X × L)), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
      (∀ x, {v : V | x ∈ (v : Set (X × L))}.Finite) ∧
      ∀ v ∈ V, ∃ u ∈ preimage (mk {x₀}) '' U, v ⊆ u) :
    ∃ V : Set (Set (Copies {x₀} L)), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
      (∀ x, {v : V | x ∈ (v : Set (Copies {x₀} L))}.Finite) ∧ ∀ v ∈ V, ∃ u ∈ U, v ⊆ u := by
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := h
  let a : Copies {x₀} L := mk _ (x₀, Classical.arbitrary L)
  obtain ⟨O, hO, haO⟩ := mem_sUnion.1 (hU ▸ mem_univ a)
  let t : Set (X × L) → Set (Copies {x₀} L) := fun v ↦ of '' (Subtype.val ⁻¹' v)
  refine ⟨insert O (t '' V), ?_, eq_univ_of_forall fun z ↦ ?_, fun z ↦ ?_, ?_⟩
  · rintro _ (rfl | ⟨v, hv, rfl⟩)
    · exact hUo _ hO
    · exact isOpenEmbedding_of.isOpenMap _ ((hVo v hv).preimage continuous_subtypeVal)
  · rcases vertex_or z with hz | ⟨p, rfl⟩
    · exact ⟨O, .inl rfl, (eq_of_proj hz rfl : z = a) ▸ haO⟩
    · obtain ⟨v, hv, hp⟩ := mem_sUnion.1 (hV ▸ mem_univ p.val)
      exact ⟨_, .inr ⟨v, hv, rfl⟩, mem_image_of_mem _ hp⟩
  · refine Finite.of_finite_image (f := Subtype.val) ?_ Subtype.val_injective.injOn
    rcases vertex_or z with hz | ⟨p, rfl⟩
    · refine (finite_singleton O).subset ?_
      rintro _ ⟨⟨_, rfl | ⟨v, hv, rfl⟩⟩, hz', rfl⟩
      · rfl
      · obtain ⟨p, -, rfl⟩ := hz'
        exact absurd hz p.property
    · refine ((Finite.image (fun v : V ↦ t v) (hVf p.val)).insert O).subset ?_
      rintro _ ⟨⟨_, rfl | ⟨v, hv, rfl⟩⟩, hz, rfl⟩
      · exact .inl rfl
      · exact .inr ⟨⟨v, hv⟩, of_injective.mem_set_image.1 hz, rfl⟩
  · rintro _ (rfl | ⟨v, hv, rfl⟩)
    · exact ⟨_, hO, Subset.rfl⟩
    · obtain ⟨_, ⟨u, hu, rfl⟩, h⟩ := hVU v hv
      exact ⟨u, hu, image_subset_iff.2 fun p hp ↦ h hp⟩

omit [TopologicalSpace X] [TopologicalSpace L] [T1Space X] in
private theorem sUnion_preimage {U : Set (Set (Copies {x₀} L))} (hU : ⋃₀ U = univ) :
    ⋃₀ (preimage (mk {x₀}) '' U) = (univ : Set (X × L)) := by
  rw [sUnion_image, ← preimage_iUnion₂, ← sUnion_eq_biUnion, hU, preimage_univ]

omit [T1Space X] in
private theorem isOpen_preimage {U : Set (Set (Copies {x₀} L))} (hUo : ∀ u ∈ U, IsOpen u) :
    ∀ u ∈ preimage (mk {x₀}) '' U, IsOpen (u : Set (X × L)) := by
  rintro _ ⟨u, hu, rfl⟩
  exact (hUo u hu).preimage (continuous_mk _)

theorem metacompactSpace_of_prod [Nonempty L] [MetacompactSpace (X × L)] :
    MetacompactSpace (Copies {x₀} L) :=
  ⟨fun _ hUo hU ↦ exists_refinement hUo hU
    (MetacompactSpace.pointFinite_refinement _ (isOpen_preimage hUo) (sUnion_preimage hU))⟩

theorem countablyMetacompactSpace_of_prod [Nonempty L] [CountablyMetacompactSpace (X × L)] :
    CountablyMetacompactSpace (Copies {x₀} L) :=
  ⟨fun _ hUc hUo hU ↦ exists_refinement hUo hU (CountablyMetacompactSpace.pointFinite_refinement _
    (hUc.image _) (isOpen_preimage hUo) (sUnion_preimage hU))⟩

theorem metacompactSpace_of_countable_index [Nonempty L] [T1Space L] [Countable L]
    [MetacompactSpace X] : MetacompactSpace (Copies {x₀} L) := by
  obtain ⟨O, ho, hf⟩ := exists_pointFinite_nhds_of_countable L
  have := metacompactSpace_prod_of_pointFinite_nhds (X := X) ho hf
  exact metacompactSpace_of_prod

theorem countablyMetacompactSpace_of_countable_index [Nonempty L] [T1Space L] [Countable L]
    [CountablyMetacompactSpace X] : CountablyMetacompactSpace (Copies {x₀} L) := by
  obtain ⟨O, ho, hf⟩ := exists_pointFinite_nhds_of_countable L
  have := countablyMetacompactSpace_prod_of_pointFinite_nhds (X := X) ho hf
  exact countablyMetacompactSpace_of_prod

theorem metacompactSpace_of_countable [Nonempty L] [Countable X] [MetacompactSpace L] :
    MetacompactSpace (Copies {x₀} L) := by
  obtain ⟨O, ho, hf⟩ := exists_pointFinite_nhds_of_countable X
  have := metacompactSpace_prod_of_pointFinite_nhds (X := L) ho hf
  have : MetacompactSpace (X × L) := (Homeomorph.prodComm X L).isClosedEmbedding.metacompactSpace
  exact metacompactSpace_of_prod

theorem countablyMetacompactSpace_of_countable [Nonempty L] [Countable X]
    [CountablyMetacompactSpace L] : CountablyMetacompactSpace (Copies {x₀} L) := by
  obtain ⟨O, ho, hf⟩ := exists_pointFinite_nhds_of_countable X
  have := countablyMetacompactSpace_prod_of_pointFinite_nhds (X := L) ho hf
  have : CountablyMetacompactSpace (X × L) :=
    (Homeomorph.prodComm X L).isClosedEmbedding.countablyMetacompactSpace
  exact countablyMetacompactSpace_of_prod

theorem metacompactSpace_of_compactSpace [Nonempty L] [CompactSpace X] [MetacompactSpace L] :
    MetacompactSpace (Copies {x₀} L) :=
  have : MetacompactSpace (X × L) := metacompactSpace_compact_prod
  metacompactSpace_of_prod

theorem metacompactSpace_of_compactSpace_index [Nonempty L] [MetacompactSpace X]
    [CompactSpace L] : MetacompactSpace (Copies {x₀} L) :=
  have : MetacompactSpace (X × L) := metacompactSpace_prod_compact
  metacompactSpace_of_prod

/-! ### Category -/

omit [T1Space X] in
theorem isMeagre_univ_of_left [Nonempty L] (h : IsMeagre (univ : Set X)) :
    IsMeagre (univ : Set (Copies {x₀} L)) :=
  h.preimage_of_isOpenMap continuous_proj isOpenMap_proj

theorem isNowhereDense_vertex [PreconnectedSpace X] [Nontrivial X] :
    IsNowhereDense (proj x₀ ⁻¹' {x₀} : Set (Copies {x₀} L)) := by
  have hc : IsClosed (proj x₀ ⁻¹' {x₀} : Set (Copies {x₀} L)) :=
    isClosed_singleton.preimage continuous_proj
  rw [IsNowhereDense, hc.closure_eq, eq_empty_iff_forall_notMem]
  intro z hz
  obtain ⟨⟨x, l⟩, rfl⟩ := mk_surjective _ z
  have ho := (isOpen_interior (s := (proj x₀ ⁻¹' {x₀} : Set (Copies {x₀} L)))).preimage
    (continuous_slice (x₀ := x₀) l)
  have he : slice x₀ l ⁻¹' interior (proj x₀ ⁻¹' {x₀}) = {x₀} :=
    Subset.antisymm (fun y hy ↦
        interior_subset (s := (proj x₀ ⁻¹' {x₀} : Set (Copies {x₀} L))) hy) (by
      have hx : x = x₀ := interior_subset hz
      subst hx
      exact singleton_subset_iff.2 hz)
  rw [he] at ho
  have := IsClopen.eq_univ ⟨isClosed_singleton, ho⟩ (singleton_nonempty x₀)
  obtain ⟨y, hy⟩ := exists_ne x₀
  exact hy (this.ge (mem_univ y))

theorem isMeagre_univ_of_right [PreconnectedSpace X] [Nontrivial X]
    (h : IsMeagre (univ : Set L)) : IsMeagre (univ : Set (Copies {x₀} L)) := by
  have h1 : IsMeagre (univ : Set (Off x₀ L)) :=
    h.preimage_of_isOpenMap (continuous_index (x₀ := x₀)) isOpenMap_index
  have h2 := (isNowhereDense_vertex (x₀ := x₀) (L := L)).isMeagre.union
    (isOpenEmbedding_of.isInducing.isMeagre_image h1)
  refine h2.mono fun z _ ↦ ?_
  rcases vertex_or z with hz | ⟨p, rfl⟩
  · exact .inl hz
  · exact .inr (mem_image_of_mem _ (mem_univ p))

theorem isMeagre_prod [PreconnectedSpace X] [Nontrivial X]
    (h : IsMeagre (univ : Set (Copies {x₀} L))) : IsMeagre (univ : Set (X × L)) := by
  have h1 : IsMeagre (univ : Set (Off x₀ L)) :=
    h.preimage_of_isOpenMap isOpenEmbedding_of.continuous isOpenEmbedding_of.isOpenMap
  have h2 := IsEmbedding.subtypeVal.isInducing.isMeagre_image h1
  have h3 : IsNowhereDense (Prod.fst ⁻¹' {x₀} : Set (X × L)) := by
    have hc : IsClosed (Prod.fst ⁻¹' {x₀} : Set (X × L)) :=
      isClosed_singleton.preimage continuous_fst
    rw [IsNowhereDense, hc.closure_eq, eq_empty_iff_forall_notMem]
    intro z hz
    have ho := isOpenMap_fst _ (isOpen_interior (s := (Prod.fst ⁻¹' {x₀} : Set (X × L))))
    have he : Prod.fst '' interior (Prod.fst ⁻¹' {x₀} : Set (X × L)) = {x₀} :=
      Subset.antisymm (image_subset_iff.2 interior_subset)
        (singleton_subset_iff.2 ⟨z, hz, interior_subset hz⟩)
    rw [he] at ho
    have := IsClopen.eq_univ ⟨isClosed_singleton, ho⟩ (singleton_nonempty x₀)
    obtain ⟨y, hy⟩ := exists_ne x₀
    exact hy (this.ge (mem_univ y))
  refine (h3.isMeagre.union h2).mono fun z _ ↦ ?_
  by_cases hz : z.1 = x₀
  · exact .inl hz
  · exact .inr ⟨⟨z, hz⟩, mem_univ _, rfl⟩

/-! ### Connected subsets -/

omit [T1Space X] in
theorem biconnectedSpace_left [Nonempty L] [hW : BiconnectedSpace (Copies {x₀} L)] :
    BiconnectedSpace X := by
  have : PreconnectedSpace X := preconnectedSpace_iff.1 hW.toPreconnectedSpace
  let l := Classical.arbitrary L
  have hi : Function.Injective (slice x₀ l) := (isEmbedding_slice l).injective
  refine ⟨fun s t hs ht hd _ ↦ ?_⟩
  rcases BiconnectedSpace.subsingleton_or_subsingleton
    (hs.image _ (continuous_slice (x₀ := x₀) l).continuousOn)
    (ht.image _ (continuous_slice (x₀ := x₀) l).continuousOn)
    ((disjoint_image_iff hi).2 hd) with h | h
  · exact .inl fun a ha b hb ↦ hi (h (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))
  · exact .inr fun a ha b hb ↦ hi (h (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))

/-- In a nondegenerate connected T₁ space there are two points different from a given one. -/
theorem exists_two_ne [PreconnectedSpace X] [Nontrivial X] (x₀ : X) :
    ∃ x y : X, x ≠ x₀ ∧ y ≠ x₀ ∧ x ≠ y := by
  obtain ⟨x, hx⟩ := exists_ne x₀
  by_contra! h
  have hs : (univ : Set X) = {x₀, x} := by
    refine (eq_univ_of_forall fun y ↦ ?_).symm
    by_cases hy : y = x₀
    · exact .inl hy
    · exact .inr (h x y hx hy).symm
  have : Finite X := finite_univ_iff.1 (hs ▸ (finite_singleton x).insert x₀)
  have ho : IsClopen ({x} : Set X) := ⟨isClosed_singleton, isOpen_discrete _⟩
  exact hx.symm ((ho.eq_univ (singleton_nonempty x)).ge (mem_univ x₀))

theorem totallyDisconnectedSpace_right [PreconnectedSpace X] [Nontrivial X]
    [BiconnectedSpace (Copies {x₀} L)] : TotallyDisconnectedSpace L := by
  obtain ⟨x, y, hx, hy, hxy⟩ := exists_two_ne x₀
  refine ⟨fun t _ ht a ha b hb ↦ ?_⟩
  rcases BiconnectedSpace.subsingleton_or_subsingleton
    (ht.image _ (continuous_fibre (x₀ := x₀) x).continuousOn)
    (ht.image _ (continuous_fibre (x₀ := x₀) y).continuousOn) (by
      rw [Set.disjoint_left]
      rintro _ ⟨a, -, rfl⟩ ⟨b, -, h⟩
      exact hxy (congrArg (proj x₀) h).symm) with h | h
  · exact (isClosedEmbedding_fibre hx).injective
      (h (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))
  · exact (isClosedEmbedding_fibre hy).injective
      (h (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))

theorem hasDispersionPoint [Nonempty L] [PreconnectedSpace X] [TotallyDisconnectedSpace L]
    (h : IsTotallyDisconnected ({x₀}ᶜ : Set X)) : HasDispersionPoint (Copies {x₀} L) := by
  have := (preconnectedSpace_iff (x₀ := x₀) (L := L)).2 ‹_›
  refine ⟨⟨mk _ (x₀, Classical.arbitrary L), ?_⟩⟩
  have hr : ({mk _ (x₀, Classical.arbitrary L)}ᶜ : Set (Copies {x₀} L)) = range of := by
    rw [range_of]
    ext z
    exact not_congr ⟨fun h ↦ h ▸ rfl, fun h ↦ eq_of_proj h rfl⟩
  have : TotallyDisconnectedSpace (Off x₀ L) := by
    refine ⟨fun t _ ht a ha b hb ↦ Subtype.ext (Prod.ext ?_ ?_)⟩
    · exact h _ (image_subset_iff.2 fun p _ ↦ p.property)
        (ht.image _ (continuous_fst.comp continuous_subtypeVal).continuousOn)
        (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)
    · exact (ht.image _ continuous_index.continuousOn).subsingleton
        (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)
  rw [hr]
  exact isOpenEmbedding_of.isEmbedding.isTotallyDisconnected_range.2 this

omit [T1Space X] in
theorem hasDispersionPoint_left [Nonempty L] [hW : HasDispersionPoint (Copies {x₀} L)] :
    HasDispersionPoint X := by
  have : PreconnectedSpace X := preconnectedSpace_iff.1 hW.toPreconnectedSpace
  obtain ⟨z, hz⟩ := hW.exists_point
  let l := Classical.arbitrary L
  refine ⟨⟨proj x₀ z, fun t ht htc a ha b hb ↦ (isEmbedding_slice (x₀ := x₀) l).injective ?_⟩⟩
  refine hz _ (image_subset_iff.2 fun x hx hxz ↦ ht hx ?_)
    (htc.image _ (continuous_slice l).continuousOn) (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)
  exact congrArg (proj x₀) hxz

omit [T1Space X] in
theorem hasCountableDispersionSet_left [Nonempty L] [HasCountableDispersionSet (Copies {x₀} L)] :
    HasCountableDispersionSet X :=
  hasCountableDispersionSet_of_injective
    (isEmbedding_slice (x₀ := x₀) (Classical.arbitrary L)).injective (continuous_slice _)

theorem hasCountableDispersionSet_right [Nontrivial X]
    [HasCountableDispersionSet (Copies {x₀} L)] : HasCountableDispersionSet L := by
  obtain ⟨x, hx⟩ := exists_ne x₀
  exact hasCountableDispersionSet_of_injective
    (isClosedEmbedding_fibre (x₀ := x₀) hx).injective (continuous_fibre _)

theorem totallyDisconnectedSpace_of_uncountable [Uncountable X]
    [hW : HasCountableDispersionSet (Copies {x₀} L)] : TotallyDisconnectedSpace L := by
  obtain ⟨D, hD, h⟩ := hW.exists_set
  obtain ⟨x, hx⟩ : ∃ x, x ∉ insert x₀ (proj x₀ '' D) := by
    by_contra! hn
    exact not_countable_univ (((hD.image (proj x₀)).insert x₀).mono fun x _ ↦ hn x)
  refine ⟨fun t _ ht a ha b hb ↦ ?_⟩
  refine (isClosedEmbedding_fibre fun h ↦ hx (.inl h)).injective (h _ (image_subset_iff.2
    fun l _ hl ↦ hx (.inr ⟨_, hl, rfl⟩)) (ht.image _ (continuous_fibre x).continuousOn)
    (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))

omit [T1Space X] in
theorem isTotallyDisconnected_compl [Uncountable L]
    [hW : HasCountableDispersionSet (Copies {x₀} L)] :
    IsTotallyDisconnected ({x₀}ᶜ : Set X) := by
  obtain ⟨D, hD, h⟩ := hW.exists_set
  obtain ⟨l, hl⟩ : ∃ l, l ∉ (fun p : Off x₀ L ↦ p.val.2) '' (of ⁻¹' D) := by
    by_contra! hn
    exact not_countable_univ (((hD.preimage of_injective).image _).mono fun x _ ↦ hn x)
  intro t ht htc a ha b hb
  refine (isEmbedding_slice (x₀ := x₀) l).injective (h _ (image_subset_iff.2 fun x hx hxD ↦ ?_)
    (htc.image _ (continuous_slice l).continuousOn) (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))
  exact hl ⟨⟨(x, l), ht hx⟩, hxD, rfl⟩

theorem hasCountableDispersionSet_of_countable [Countable X]
    [hL : HasCountableDispersionSet L] (hX : IsTotallyDisconnected ({x₀}ᶜ : Set X)) :
    HasCountableDispersionSet (Copies {x₀} L) := by
  obtain ⟨D, hD, h⟩ := hL.exists_set
  refine ⟨⟨proj x₀ ⁻¹' {x₀} ∪ mk _ '' (univ ×ˢ D), ?_, fun t ht htc a ha b hb ↦ ?_⟩⟩
  · exact (Subsingleton.countable fun a ha b hb ↦ eq_of_proj ha hb).union
      ((countable_univ.prod hD).image _)
  · have ht' : t ⊆ of '' {p : Off x₀ L | p.val.2 ∉ D} := fun z hz ↦ by
      rcases vertex_or z with hz' | ⟨p, rfl⟩
      · exact absurd (.inl hz') (ht hz)
      · exact ⟨p, fun hp ↦ ht hz (.inr ⟨p.val, ⟨mem_univ _, hp⟩, rfl⟩), rfl⟩
    obtain ⟨s, hs, rfl⟩ := subset_image_iff.1 ht'
    have hsc : IsPreconnected s := isOpenEmbedding_of.isInducing.isPreconnected_image.1 htc
    obtain ⟨p, hp, rfl⟩ := ha
    obtain ⟨q, hq, rfl⟩ := hb
    refine congrArg of (Subtype.ext (Prod.ext ?_ ?_))
    · exact hX _ (image_subset_iff.2 fun p _ ↦ p.property)
        (hsc.image _ (continuous_fst.comp continuous_subtypeVal).continuousOn)
        (mem_image_of_mem _ hp) (mem_image_of_mem _ hq)
    · exact h _ (image_subset_iff.2 fun p hp ↦ hs hp)
        (hsc.image _ continuous_index.continuousOn)
        (mem_image_of_mem _ hp) (mem_image_of_mem _ hq)

theorem hasCountableDispersionSet_of_countable_index [Countable L] [TotallyDisconnectedSpace L]
    [hX : HasCountableDispersionSet X] : HasCountableDispersionSet (Copies {x₀} L) := by
  obtain ⟨D, hD, h⟩ := hX.exists_set
  refine ⟨⟨mk _ '' (D ×ˢ univ), (hD.prod countable_univ).image _, fun t ht htc a ha b hb ↦ ?_⟩⟩
  have hp : proj x₀ a = proj x₀ b := by
    refine h _ (image_subset_iff.2 fun z hz hzD ↦ ht hz ?_)
      (htc.image _ continuous_proj.continuousOn) (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)
    obtain ⟨p, rfl⟩ := mk_surjective _ z
    exact ⟨p, ⟨hzD, mem_univ _⟩, rfl⟩
  by_cases hx : proj x₀ a = x₀
  · exact eq_of_proj hx (hp ▸ hx)
  · have ht' : t ⊆ of '' univ := fun z hz ↦ by
      rcases vertex_or z with hz' | ⟨p, rfl⟩
      · refine absurd ?_ hx
        refine Eq.trans ?_ hz'
        refine h _ (image_subset_iff.2 fun z hz hzD ↦ ht hz ?_)
          (htc.image _ continuous_proj.continuousOn) (mem_image_of_mem _ ha)
          (mem_image_of_mem _ hz)
        obtain ⟨p, rfl⟩ := mk_surjective _ z
        exact ⟨p, ⟨hzD, mem_univ _⟩, rfl⟩
      · exact mem_image_of_mem _ (mem_univ p)
    obtain ⟨s, -, rfl⟩ := subset_image_iff.1 ht'
    have hsc : IsPreconnected s := isOpenEmbedding_of.isInducing.isPreconnected_image.1 htc
    obtain ⟨p, hps, rfl⟩ := ha
    obtain ⟨q, hqs, rfl⟩ := hb
    exact congrArg of (Subtype.ext (Prod.ext hp ((hsc.image _
      continuous_index.continuousOn).subsingleton (mem_image_of_mem _ hps)
      (mem_image_of_mem _ hqs))))

theorem totallyPathDisconnectedSpace [TotallyPathDisconnectedSpace X]
    [TotallyPathDisconnectedSpace L] : TotallyPathDisconnectedSpace (Copies {x₀} L) := by
  refine ⟨fun z w ⟨γ⟩ ↦ ?_⟩
  have hc (t : unitInterval) : proj x₀ (γ t) = proj x₀ z :=
    (TotallyPathDisconnectedSpace.eq_of_joined _ _
      ⟨((γ.truncateOfLE t.property.1).map continuous_proj).cast (by simp) (by simp)⟩).symm
  have hw : proj x₀ w = proj x₀ z := by simpa using hc 1
  rcases vertex_or z with hz | ⟨p, rfl⟩
  · exact eq_of_proj hz (hw.trans hz)
  · have he := isClosedEmbedding_fibre (x₀ := x₀) (L := L) p.property
    have key (t) : ∃ l, fibre x₀ p.val.1 l = γ t := by
      have := hc t
      generalize γ t = v at this
      obtain ⟨⟨x, l⟩, rfl⟩ := mk_surjective _ v
      obtain rfl : x = p.val.1 := this
      exact ⟨l, rfl⟩
    choose f hf using key
    have hfc : Continuous f := he.isInducing.continuous_iff.2 (by
      convert γ.continuous using 1
      exact funext hf)
    let δ : Path (f 0) (f 1) := ⟨⟨f, hfc⟩, rfl, rfl⟩
    have h := TotallyPathDisconnectedSpace.eq_of_joined _ _ ⟨δ⟩
    calc of p = γ 0 := γ.source.symm
      _ = γ 1 := by rw [← hf, ← hf, h]
      _ = w := γ.target

end Off

end TopologyByExample.Copies
