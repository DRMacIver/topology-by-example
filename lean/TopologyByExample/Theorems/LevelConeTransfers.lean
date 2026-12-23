/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.LevelLines
public import TopologyByExample.Operators.SeparableProduct
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.StrongFanProducts
public import Mathlib.SetTheory.Cardinal.Continuum
import TopologyByExample.Operators.Product
import TopologyByExample.Theorems.CountableProduct
import TopologyByExample.Theorems.Consolidated.Dimension
import TopologyByExample.Theorems.Consolidated.OkunevProduct
import TopologyByExample.Theorems.DiscreteFamilyExpansions
import TopologyByExample.Theorems.LuzinSets
import TopologyByExample.Theorems.ProductFactors
import TopologyByExample.Theorems.TinyBundle003
import TopologyByExample.Theorems.TinyBundle008
import TopologyByExample.Theorems.BiconnectedObstructions
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.LeafBundle030
import TopologyByExample.Spaces.BaireSpace
import TopologyByExample.Theorems.Compactness

/-!
# Transfer theorems for cones along levels

The part of a cone `LevelCone L X` below its apex is the open subspace `X × L`, and the apex has a
countable neighbourhood base. So most properties of the cone are those of `X × L`. We treat the
countability, covering, category and connectedness properties, for general levels `L` and then
for the countable space `ThinLevels` and the Baire space `ThickLevels`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.LevelCone

open LevelledSpace

universe u

variable {L X : Type*} [TopologicalSpace L] [LevelledSpace L] [TopologicalSpace X]

instance (priority := 100) _root_.TopologyByExample.LevelledSpace.nonempty : Nonempty L :=
  ⟨(exists_level (L := L) 0).choose⟩

theorem exists_mem_tail {A : Set (LevelCone L X)} (h : apex ∈ closure A) (n : ℕ) :
    ∃ z ∈ A, z ∈ tail L X n := by
  obtain ⟨z, hz, hA⟩ := mem_closure_iff_nhds.1 h _ (tail_mem_nhds n)
  exact ⟨z, hA, hz⟩

theorem tendsto_apex {z : ℕ → LevelCone L X} (h : ∀ n, z n ∈ tail L X n) :
    Tendsto z atTop (𝓝 apex) :=
  hasBasis_nhds_apex.tendsto_right_iff.2 fun n _ ↦
    (eventually_ge_atTop n).mono fun m hm ↦ tail_anti hm (h m)

theorem mem_closure_of {A : Set (LevelCone L X)} {p : X × L} (h : of p ∈ closure A) :
    p ∈ closure (of ⁻¹' A) := by
  rw [← isOpenEmbedding_of.isOpenMap.preimage_closure_eq_closure_preimage continuous_of]
  exact h

/-! ### Countability -/

theorem firstCountableTopology_iff [FirstCountableTopology L] :
    FirstCountableTopology (LevelCone L X) ↔ FirstCountableTopology X := by
  refine ⟨fun _ ↦ ?_, fun _ ↦ ⟨fun z ↦ ?_⟩⟩
  · have : FirstCountableTopology (X × L) :=
      (isOpenEmbedding_of (L := L) (X := X)).isInducing.firstCountableTopology
    exact (isEmbedding_prodMkLeft (Classical.arbitrary L)).isInducing.firstCountableTopology
  · cases z with
    | apex => exact hasBasis_nhds_apex.isCountablyGenerated
    | of p => rw [← isOpenEmbedding_of.map_nhds_eq]; infer_instance

theorem secondCountableTopology_iff [SecondCountableTopology L] :
    SecondCountableTopology (LevelCone L X) ↔ SecondCountableTopology X := by
  refine ⟨fun _ ↦ ?_, fun _ ↦ ?_⟩
  · have : SecondCountableTopology (X × L) :=
      (isOpenEmbedding_of (L := L) (X := X)).isInducing.secondCountableTopology
    exact (isEmbedding_prodMkLeft (Classical.arbitrary L)).isInducing.secondCountableTopology
  · refine (isTopologicalBasis_of_isOpen_of_nhds
      (s := image of '' countableBasis (X × L) ∪ range (tail L X)) ?_ ?_).secondCountableTopology
      (((countable_countableBasis _).image _).union (countable_range _))
    · rintro _ (⟨b, hb, rfl⟩ | ⟨n, rfl⟩)
      · exact isOpenEmbedding_of.isOpenMap _ (isOpen_of_mem_countableBasis hb)
      · exact isOpen_tail n
    · intro z U hz hU
      cases z with
      | apex =>
        obtain ⟨n, -, hn⟩ := hasBasis_nhds_apex.mem_iff.1 (hU.mem_nhds hz)
        exact ⟨_, .inr ⟨n, rfl⟩, apex_mem_tail n, hn⟩
      | of p =>
        obtain ⟨b, hb, hpb, hbU⟩ := (isBasis_countableBasis (X × L)).exists_subset_of_mem_open
          (show p ∈ of ⁻¹' U from hz) (hU.preimage continuous_of)
        exact ⟨_, .inl ⟨b, hb, rfl⟩, mem_image_of_mem _ hpb, image_subset_iff.2 hbU⟩

theorem countablyTightSpace_iff [FirstCountableTopology L] :
    CountablyTightSpace (LevelCone L X) ↔ CountablyTightSpace X := by
  refine ⟨fun h ↦ ⟨fun A x hx ↦ ?_⟩, fun _ ↦ ⟨fun A z hz ↦ ?_⟩⟩
  · have he : IsEmbedding fun x : X ↦ (of (x, Classical.arbitrary L) : LevelCone L X) :=
      isOpenEmbedding_of.isEmbedding.comp (isEmbedding_prodMkLeft _)
    obtain ⟨C, hCA, hC, hxC⟩ := h.out _ _ (image_closure_subset_closure_image he.continuous
      (mem_image_of_mem _ hx))
    obtain ⟨D, hDA, rfl⟩ := subset_image_iff.1 hCA
    refine ⟨D, hDA, countable_of_injective_of_countable_image he.injective.injOn hC, ?_⟩
    rwa [he.isInducing.closure_eq_preimage_closure_image]
  · cases z with
    | apex =>
      choose z hzA hz using exists_mem_tail hz
      exact ⟨range z, range_subset_iff.2 hzA, countable_range z,
        mem_closure_of_tendsto (tendsto_apex hz) (.of_forall mem_range_self)⟩
    | of p =>
      have := ProductFactors.countablyTightSpace_prod (X := X) (Y := L)
      obtain ⟨C, hCA, hC, hp⟩ := this.out _ _ (mem_closure_of hz)
      exact ⟨of '' C, image_subset_iff.2 hCA, hC.image _,
        image_closure_subset_closure_image continuous_of (mem_image_of_mem _ hp)⟩

theorem frechetUrysohnSpace [FirstCountableTopology L] [FrechetUrysohnSpace X]
    (hX : FanTightness .one X) : FrechetUrysohnSpace (LevelCone L X) := by
  refine ⟨fun A z hz ↦ ?_⟩
  cases z with
  | apex =>
    choose z hzA hz using exists_mem_tail hz
    exact ⟨z, hzA, tendsto_apex hz⟩
  | of p =>
    have := FanTightness.frechetUrysohnSpace_prod_left (X := L) hX
    obtain ⟨u, hu, hup⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ (mem_closure_of hz)
    exact ⟨of ∘ u, hu, (continuous_of.tendsto p).comp hup⟩

theorem frechetUrysohnSpace_of_cone [FrechetUrysohnSpace (LevelCone L X)] :
    FrechetUrysohnSpace X :=
  (isOpenEmbedding_of.isEmbedding.comp
    (isEmbedding_prodMkLeft (Classical.arbitrary L))).isInducing.frechetUrysohnSpace

omit [LevelledSpace L] in
/-- Countable strong fan tightness passes to products with first-countable spaces. -/
theorem fanTightness_prod [FirstCountableTopology L] (hX : FanTightness .one X) :
    FanTightness .one (X × L) := by
  refine ⟨fun ⟨x, l⟩ A hA ↦ ?_⟩
  obtain ⟨V, hV⟩ := (𝓝 l).exists_antitone_basis
  have hx (m k : ℕ) : x ∈ closure (Prod.fst '' (A (Nat.pair m k) ∩ Prod.snd ⁻¹' V m)) := by
    refine mem_closure_iff_nhds.2 fun U hU ↦ ?_
    obtain ⟨p, hp, hpA⟩ := mem_closure_iff_nhds.1 (hA (Nat.pair m k)) (U ×ˢ V m)
      (prod_mem_nhds hU (hV.mem m))
    exact ⟨p.1, hp.1, p, ⟨hpA, hp.2⟩, rfl⟩
  choose B hB hBs hxB using fun m ↦ hX.out x _ (hx m)
  choose a ha hab using fun m k (y : B m k) ↦ hB m k y.property
  refine ⟨fun n ↦ range (a n.unpair.1 n.unpair.2), fun n ↦ range_subset_iff.2 fun y ↦ ?_,
    fun n ↦ CoverGames.Size.allows_range (hBs _ _) _, mem_closure_iff_nhds.2 fun W hW ↦ ?_⟩
  · simpa using (ha n.unpair.1 n.unpair.2 y).1
  · obtain ⟨U, hU, T, hT, hUT⟩ := mem_nhds_prod_iff.1 hW
    obtain ⟨m, -, hm⟩ := hV.toHasBasis.mem_iff.1 hT
    obtain ⟨y, hyU, hy⟩ := mem_closure_iff_nhds.1 (hxB m) U hU
    obtain ⟨k, hk⟩ := mem_iUnion.1 hy
    refine ⟨a m k ⟨y, hk⟩, hUT ⟨?_, hm (ha m k _).2⟩, mem_iUnion.2 ⟨Nat.pair m k, ?_⟩⟩
    · exact mem_of_eq_of_mem (hab m k ⟨y, hk⟩) hyU
    · rw [Nat.unpair_pair]
      exact mem_range_self _

/-- A cone has countable strong fan tightness if and only if its base has. -/
theorem fanTightness_iff [FirstCountableTopology L] :
    FanTightness .one (LevelCone L X) ↔ FanTightness .one X := by
  refine ⟨FanTightness.of_isEmbedding (isOpenEmbedding_of.isEmbedding.comp
    (isEmbedding_prodMkLeft (Classical.arbitrary L))), fun hX ↦ ⟨fun z A hz ↦ ?_⟩⟩
  cases z with
  | apex =>
    choose a haA ha using fun n ↦ exists_mem_tail (hz n) n
    exact ⟨fun n ↦ {a n}, fun n ↦ singleton_subset_iff.2 (haA n),
      fun n ↦ CoverGames.Size.allows_singleton _ _,
      mem_closure_of_tendsto (tendsto_apex ha) (.of_forall fun n ↦ mem_iUnion.2 ⟨n, rfl⟩)⟩
  | of p =>
    obtain ⟨B, hB, hBs, hp⟩ :=
      (fanTightness_prod (L := L) hX).out p _ fun n ↦ mem_closure_of (hz n)
    refine ⟨fun n ↦ of '' B n, fun n ↦ image_subset_iff.2 (hB n),
      fun n ↦ CoverGames.Size.allows_image (hBs n) _, ?_⟩
    rw [← image_iUnion]
    exact image_closure_subset_closure_image continuous_of (mem_image_of_mem _ hp)

theorem not_sequentiallyDiscreteSpace [Nonempty X] : ¬SequentiallyDiscreteSpace (LevelCone L X) :=
  fun h ↦ by
  choose y hy using fun n ↦ exists_level (L := L) (2 * n)
  obtain ⟨n, hn⟩ := (h.eventually_eq_of_tendsto (fun n ↦ of (Classical.arbitrary X, y n)) apex
    (tendsto_apex fun n ↦ of_mem_tail.2 (hy n).ge)).exists
  exact of_ne_apex _ hn

theorem dense_range_of [Nonempty X] : DenseRange (of : X × L → LevelCone L X) := fun z ↦ by
  cases z with
  | apex =>
    choose y hy using fun n ↦ exists_level (L := L) (2 * n)
    exact mem_closure_of_tendsto (f := fun n ↦ of (Classical.arbitrary X, y n))
      (tendsto_apex fun n ↦ of_mem_tail.2 (hy n).ge) (.of_forall fun n ↦ mem_range_self _)
  | of p => exact subset_closure (mem_range_self p)

theorem separableSpace_iff [SeparableSpace L] [Nonempty X] :
    SeparableSpace (LevelCone L X) ↔ SeparableSpace X := by
  refine ⟨fun _ ↦ ?_, fun _ ↦ dense_range_of.separableSpace continuous_of⟩
  have : SeparableSpace (X × L) := isOpenEmbedding_of.separableSpace
  exact (Prod.fst_surjective (α := X) (β := L)).denseRange.separableSpace continuous_fst

theorem ccc_iff [SeparableSpace L] [Nonempty X] :
    (∀ S : Set (Set (LevelCone L X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) ↔
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  refine ⟨fun h ↦ ccc_of_ccc_prod_left (Y := L) fun S hS hd ↦ ?_, fun h S hS hd ↦ ?_⟩
  · refine countable_of_injective_of_countable_image (f := image of)
      (of_injective.image_injective.injOn) (h _ ?_ ?_)
    · rintro _ ⟨s, hs, rfl⟩
      exact ⟨isOpenEmbedding_of.isOpenMap _ (hS s hs).1, (hS s hs).2.image _⟩
    · rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ hst
      exact (disjoint_image_iff of_injective).2 (hd hs ht fun h ↦ hst (h ▸ rfl))
  · have hne : ∀ s ∈ S, (of ⁻¹' s).Nonempty := fun s hs ↦ by
      obtain ⟨_, hz, p, rfl⟩ := dense_range_of.inter_open_nonempty s (hS s hs).1 (hS s hs).2
      exact ⟨p, hz⟩
    refine countable_of_injective_of_countable_image (f := preimage of) (fun s hs t ht hst ↦ ?_)
      (ccc_prod_of_separable_right (X := X) (Y := L) h _ ?_ ?_)
    · by_contra hn
      obtain ⟨p, hp⟩ := hne s hs
      exact Set.disjoint_left.1 (hd hs ht hn) hp (show p ∈ of ⁻¹' t from hst ▸ hp)
    · rintro _ ⟨s, hs, rfl⟩
      exact ⟨(hS s hs).1.preimage continuous_of, hne s hs⟩
    · rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ hst
      exact (hd hs ht fun h ↦ hst (h ▸ rfl)).preimage of

theorem sigmaLocallyFiniteBase_iff [SecondCountableTopology L] :
    SigmaLocallyFiniteBase (LevelCone L X) ↔ SigmaLocallyFiniteBase X := by
  refine ⟨fun _ ↦ sigmaLocallyFiniteBase_of_isInducing (isOpenEmbedding_of.isEmbedding.comp
    (isEmbedding_prodMkLeft (Classical.arbitrary L))).isInducing, fun _ ↦ ?_⟩
  obtain ⟨B, hB, hf⟩ := (sigmaLocallyFiniteBase_prod (X := X) (Y := L)).exists_basis
  let low (m : ℕ) : Set (X × L) := {p | ¬2 * m + 1 ≤ level p.2}
  have hlow (m) : IsOpen (low m) := (isClosed_odd m).isOpen_compl.preimage continuous_snd
  let C (n : ℕ) : Set (Set (LevelCone L X)) :=
    insert (tail L X n.unpair.1) ((fun b ↦ of '' (b ∩ low n.unpair.2)) '' B n.unpair.1)
  refine ⟨C, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, fun n ↦ ?_⟩
  · intro s hs
    obtain ⟨n, rfl | ⟨b, hb, rfl⟩⟩ := mem_iUnion.1 hs
    · exact isOpen_tail _
    · exact isOpenEmbedding_of.isOpenMap _ ((hB.isOpen (mem_iUnion.2 ⟨_, hb⟩)).inter (hlow _))
  · intro z U hz hU
    cases z with
    | apex =>
      obtain ⟨n, -, hn⟩ := hasBasis_nhds_apex.mem_iff.1 (hU.mem_nhds hz)
      exact ⟨_, mem_iUnion.2 ⟨Nat.pair n 0, .inl rfl⟩, apex_mem_tail _, by simpa using hn⟩
    | of p =>
      obtain ⟨b, hb, hpb, hbU⟩ := hB.exists_subset_of_mem_open
        (show p ∈ of ⁻¹' U from hz) (hU.preimage continuous_of)
      obtain ⟨n, hb⟩ := mem_iUnion.1 hb
      refine ⟨of '' (b ∩ low (level p.2)), mem_iUnion.2 ⟨Nat.pair n (level p.2), .inr ⟨b, ?_, ?_⟩⟩,
        mem_image_of_mem _ ⟨hpb, ?_⟩, image_subset_iff.2 (inter_subset_left.trans hbU)⟩
      · simpa using hb
      · simp
      · simp only [low, mem_ofPred_eq]; omega
  · refine locallyFinite_subtype_iff.2 fun z ↦ ?_
    cases z with
    | apex =>
      refine ⟨_, tail_mem_nhds (n.unpair.2 + 1), (finite_singleton (tail L X n.unpair.1)).subset ?_⟩
      rintro s ⟨rfl | ⟨b, hb, rfl⟩, w, hw, hw'⟩
      · rfl
      · obtain ⟨q, hq, rfl⟩ := hw
        have h1 := of_mem_tail.1 hw'
        have h2 : ¬2 * n.unpair.2 + 1 ≤ level q.2 := hq.2
        omega
    | of p =>
      obtain ⟨V, hV, hVf⟩ := locallyFinite_subtype_iff.1 (hf n.unpair.1) p
      refine ⟨_, isOpenEmbedding_of.image_mem_nhds.2 hV,
        ((hVf.image fun b ↦ of '' (b ∩ low n.unpair.2)).insert (tail L X n.unpair.1)).subset ?_⟩
      rintro s ⟨rfl | ⟨b, hb, rfl⟩, w, hw, hw'⟩
      · exact .inl rfl
      · obtain ⟨q, hq, rfl⟩ := hw
        exact .inr ⟨b, ⟨hb, q, hq.1, of_injective.mem_set_image.1 hw'⟩, rfl⟩


/-! ### Coverings -/

omit [TopologicalSpace L] [LevelledSpace L] [TopologicalSpace X] in
private theorem univ_eq : (univ : Set (LevelCone L X)) = {apex} ∪ range of := by
  rw [range_of, union_compl_self]

private theorem lindelofSpace_of_prod [LindelofSpace (X × L)] : LindelofSpace (LevelCone L X) :=
  ⟨univ_eq (L := L) (X := X) ▸ isLindelof_singleton.union (isLindelof_range continuous_of)⟩

theorem lindelofSpace_iff [Countable L] [T1Space L] :
    LindelofSpace (LevelCone L X) ↔ LindelofSpace X := by
  refine ⟨fun _ ↦ (isClosedEmbedding_slice (L := L) (Classical.arbitrary L)).LindelofSpace,
    fun _ ↦ ?_⟩
  have : LindelofSpace (X × L) := lindelof_prod_countable
  exact lindelofSpace_of_prod

theorem lindelofSpace_of_sigmaCompactSpace [LindelofSpace L] [SigmaCompactSpace X] :
    LindelofSpace (LevelCone L X) := by
  have : LindelofSpace (L × X) := Dimension.lindelofSpace_prod_of_sigmaCompactSpace
  have : LindelofSpace (X × L) := (Homeomorph.prodComm L X).symm.isClosedEmbedding.LindelofSpace
  exact lindelofSpace_of_prod

theorem sigmaCompactSpace_iff [SigmaCompactSpace L] [T1Space L] :
    SigmaCompactSpace (LevelCone L X) ↔ SigmaCompactSpace X := by
  refine ⟨fun _ ↦ (isClosedEmbedding_slice (L := L) (Classical.arbitrary L)).sigmaCompactSpace,
    fun _ ↦ isSigmaCompact_univ_iff.1 ?_⟩
  rw [univ_eq, union_eq_iUnion]
  exact isSigmaCompact_iUnion _ fun b ↦ by
    cases b
    · exact isSigmaCompact_range continuous_of
    · exact isCompact_singleton.isSigmaCompact

/-- A sigma-compact cone has sigma-compact levels. -/
theorem sigmaCompactSpace_levels [Nonempty X] [SigmaCompactSpace (LevelCone L X)] :
    SigmaCompactSpace L := by
  let K (p : ℕ × ℕ) : Set L := Prod.snd '' (of (X := X) ⁻¹'
    (compactCovering (LevelCone L X) p.1 ∩ of '' {q | level q.2 < 2 * p.2}))
  have hK (p) : IsCompact (K p) := by
    refine IsCompact.image ?_ continuous_snd
    refine isOpenEmbedding_of.isInducing.isCompact_preimage' ?_ ?_
    · exact (isCompact_compactCovering _ _).inter_right (isClosed_lower _)
    · exact inter_subset_right.trans (image_subset_range _ _)
  refine ⟨isSigmaCompact_iUnion_of_isCompact K hK |>.of_isClosed_subset isClosed_univ fun y _ ↦ ?_⟩
  let x := Classical.arbitrary X
  obtain ⟨n, hn⟩ := exists_mem_compactCovering (of (x, y) : LevelCone L X)
  exact mem_iUnion.2 ⟨(n, level y + 1), (x, y), ⟨hn, (x, y), by simp only [mem_ofPred_eq]; omega,
    rfl⟩, rfl⟩

/-- A point-finite open refinement of the trace of a cover on the part below the apex gives one of
the cover. -/
private theorem exists_refinement {U : Set (Set (LevelCone L X))} (hUo : ∀ u ∈ U, IsOpen u)
    (hU : ⋃₀ U = univ) (h : ∃ V : Set (Set (X × L)), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
      (∀ x, {v : V | x ∈ (v : Set (X × L))}.Finite) ∧ ∀ v ∈ V, ∃ u ∈ preimage of '' U, v ⊆ u) :
    ∃ V : Set (Set (LevelCone L X)), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
      (∀ x, {v : V | x ∈ (v : Set (LevelCone L X))}.Finite) ∧ ∀ v ∈ V, ∃ u ∈ U, v ⊆ u := by
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := h
  obtain ⟨O, hO, haO⟩ := mem_sUnion.1 (hU ▸ mem_univ (apex : LevelCone L X))
  refine ⟨insert O (image of '' V), ?_, eq_univ_of_forall fun z ↦ ?_, fun z ↦ ?_, ?_⟩
  · rintro _ (rfl | ⟨v, hv, rfl⟩)
    · exact hUo _ hO
    · exact isOpenEmbedding_of.isOpenMap _ (hVo v hv)
  · cases z with
    | apex => exact ⟨O, .inl rfl, haO⟩
    | of p =>
      obtain ⟨v, hv, hp⟩ := mem_sUnion.1 (hV ▸ mem_univ p)
      exact ⟨_, .inr ⟨v, hv, rfl⟩, mem_image_of_mem _ hp⟩
  · refine Finite.of_finite_image (f := Subtype.val) ?_ Subtype.val_injective.injOn
    cases z with
    | apex =>
      refine (finite_singleton O).subset ?_
      rintro _ ⟨⟨_, rfl | ⟨v, hv, rfl⟩⟩, hz, rfl⟩
      · rfl
      · obtain ⟨p, -, hp⟩ := hz
        exact absurd hp (of_ne_apex p)
    | of p =>
      refine ((Finite.image (fun v : V ↦ of '' (v : Set (X × L))) (hVf p)).insert O).subset ?_
      rintro _ ⟨⟨_, rfl | ⟨v, hv, rfl⟩⟩, hz, rfl⟩
      · exact .inl rfl
      · exact .inr ⟨⟨v, hv⟩, of_injective.mem_set_image.1 hz, rfl⟩
  · rintro _ (rfl | ⟨v, hv, rfl⟩)
    · exact ⟨_, hO, Subset.rfl⟩
    · obtain ⟨_, ⟨u, hu, rfl⟩, h⟩ := hVU v hv
      exact ⟨u, hu, image_subset_iff.2 h⟩

omit [TopologicalSpace L] [LevelledSpace L] [TopologicalSpace X] in
private theorem sUnion_preimage {U : Set (Set (LevelCone L X))} (hU : ⋃₀ U = univ) :
    ⋃₀ (preimage of '' U) = (univ : Set (X × L)) := by
  rw [sUnion_image, ← preimage_iUnion₂, ← sUnion_eq_biUnion, hU, preimage_univ]

private theorem isOpen_preimage {U : Set (Set (LevelCone L X))} (hUo : ∀ u ∈ U, IsOpen u) :
    ∀ u ∈ preimage of '' U, IsOpen (u : Set (X × L)) := by
  rintro _ ⟨u, hu, rfl⟩
  exact (hUo u hu).preimage continuous_of

theorem metacompactSpace_of_prod [MetacompactSpace (X × L)] : MetacompactSpace (LevelCone L X) :=
  ⟨fun _ hUo hU ↦ exists_refinement hUo hU
    (MetacompactSpace.pointFinite_refinement _ (isOpen_preimage hUo) (sUnion_preimage hU))⟩

theorem countablyMetacompactSpace_of_prod [CountablyMetacompactSpace (X × L)] :
    CountablyMetacompactSpace (LevelCone L X) :=
  ⟨fun _ hUc hUo hU ↦ exists_refinement hUo hU (CountablyMetacompactSpace.pointFinite_refinement _
    (hUc.image _) (isOpen_preimage hUo) (sUnion_preimage hU))⟩

/-- Refine a cover of a product along slices, if the points of the second factor have open
neighbourhoods such that each point lies in finitely many of them. -/
private theorem exists_refinement_prod {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {O : Y → Set Y} (ho : ∀ y, IsOpen (O y) ∧ y ∈ O y) (hf : ∀ z, {y | z ∈ O y}.Finite)
    {U : Set (Set (X × Y))} (hUo : ∀ u ∈ U, IsOpen u) (h : ∀ y, ∃ V : Set (Set X),
      (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧ (∀ x, {v : V | x ∈ (v : Set X)}.Finite) ∧
      ∀ v ∈ V, ∃ u ∈ preimage (fun x ↦ (x, y)) '' U, v ⊆ u) :
    ∃ V : Set (Set (X × Y)), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
      (∀ x, {v : V | x ∈ (v : Set (X × Y))}.Finite) ∧ ∀ v ∈ V, ∃ u ∈ U, v ⊆ u := by
  choose V hVo hV hVf hVU using h
  have hVU' : ∀ y, ∀ v ∈ V y, ∃ u ∈ U, v ⊆ (fun x ↦ (x, y)) ⁻¹' u := fun y v hv ↦ by
    simpa using hVU y v hv
  choose! u hu hvu using hVU'
  refine ⟨⋃ y, (fun v ↦ v ×ˢ O y ∩ u y v) '' V y, ?_, eq_univ_of_forall fun ⟨x, y⟩ ↦ ?_,
    fun p ↦ ?_, ?_⟩
  · intro w hw
    obtain ⟨y, v, hv, rfl⟩ := mem_iUnion.1 hw
    exact ((hVo y v hv).prod (ho y).1).inter (hUo _ (hu y v hv))
  · obtain ⟨v, hv, hx⟩ := mem_sUnion.1 (hV y ▸ mem_univ x)
    exact ⟨_, mem_iUnion.2 ⟨y, v, hv, rfl⟩, ⟨hx, (ho y).2⟩, hvu y v hv hx⟩
  · refine Finite.of_finite_image (f := Subtype.val) ?_ Subtype.val_injective.injOn
    refine ((hf p.2).biUnion fun y _ ↦
      Finite.image (fun v : V y ↦ (v : Set X) ×ˢ O y ∩ u y v) (hVf y p.1)).subset ?_
    rintro _ ⟨⟨w, hw⟩, hp, rfl⟩
    obtain ⟨y, v, hv, rfl⟩ := mem_iUnion.1 hw
    exact mem_biUnion (x := y) hp.1.2 ⟨⟨v, hv⟩, hp.1.1, rfl⟩
  · intro w hw
    obtain ⟨y, v, hv, rfl⟩ := mem_iUnion.1 hw
    exact ⟨_, hu y v hv, inter_subset_right⟩

private theorem slice_cover {X Y : Type*} {U : Set (Set (X × Y))} (hU : ⋃₀ U = univ) (y : Y) :
    ⋃₀ (preimage (fun x ↦ (x, y)) '' U) = (univ : Set X) := by
  rw [sUnion_image, ← preimage_iUnion₂, ← sUnion_eq_biUnion, hU, preimage_univ]

private theorem slice_open {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {U : Set (Set (X × Y))} (hUo : ∀ u ∈ U, IsOpen u) (y : Y) :
    ∀ u ∈ preimage (fun x ↦ (x, y)) '' U, IsOpen (u : Set X) := by
  rintro _ ⟨u, hu, rfl⟩
  exact (hUo u hu).preimage (by fun_prop)

theorem _root_.TopologyByExample.metacompactSpace_prod_of_pointFinite_nhds {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [MetacompactSpace X] {O : Y → Set Y}
    (ho : ∀ y, IsOpen (O y) ∧ y ∈ O y) (hf : ∀ z, {y | z ∈ O y}.Finite) :
    MetacompactSpace (X × Y) :=
  ⟨fun _ hUo hU ↦ exists_refinement_prod ho hf hUo fun y ↦
    MetacompactSpace.pointFinite_refinement _ (slice_open hUo y) (slice_cover hU y)⟩

theorem _root_.TopologyByExample.countablyMetacompactSpace_prod_of_pointFinite_nhds {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [CountablyMetacompactSpace X] {O : Y → Set Y}
    (ho : ∀ y, IsOpen (O y) ∧ y ∈ O y) (hf : ∀ z, {y | z ∈ O y}.Finite) :
    CountablyMetacompactSpace (X × Y) :=
  ⟨fun _ hUc hUo hU ↦ exists_refinement_prod ho hf hUo fun y ↦
    CountablyMetacompactSpace.pointFinite_refinement _ (hUc.image _) (slice_open hUo y)
      (slice_cover hU y)⟩

/-- In a countable T₁ space the points have open neighbourhoods such that each point lies in
finitely many of them. -/
theorem _root_.TopologyByExample.exists_pointFinite_nhds_of_countable (Y : Type*)
    [TopologicalSpace Y] [T1Space Y] [Countable Y] :
    ∃ O : Y → Set Y, (∀ y, IsOpen (O y) ∧ y ∈ O y) ∧ ∀ z, {y | z ∈ O y}.Finite := by
  obtain ⟨e, he⟩ := exists_injective_nat Y
  have hfin (n : ℕ) : {z | e z < n}.Finite := (finite_lt_nat n).preimage he.injOn
  refine ⟨fun y ↦ {z | e z < e y}ᶜ, fun y ↦ ⟨(hfin _).isClosed.isOpen_compl, by simp⟩, fun z ↦ ?_⟩
  refine (hfin (e z + 1)).subset fun y hy ↦ ?_
  simp only [mem_ofPred_eq, mem_compl_iff] at hy ⊢
  omega

theorem metacompactSpace_iff [Countable L] [T1Space L] :
    MetacompactSpace (LevelCone L X) ↔ MetacompactSpace X := by
  refine ⟨fun _ ↦ (isClosedEmbedding_slice (L := L) (Classical.arbitrary L)).metacompactSpace,
    fun _ ↦ ?_⟩
  obtain ⟨O, ho, hf⟩ := exists_pointFinite_nhds_of_countable L
  have := metacompactSpace_prod_of_pointFinite_nhds (X := X) ho hf
  exact metacompactSpace_of_prod

theorem countablyMetacompactSpace_iff [Countable L] [T1Space L] :
    CountablyMetacompactSpace (LevelCone L X) ↔ CountablyMetacompactSpace X := by
  refine ⟨fun _ ↦
    (isClosedEmbedding_slice (L := L) (Classical.arbitrary L)).countablyMetacompactSpace,
    fun _ ↦ ?_⟩
  obtain ⟨O, ho, hf⟩ := exists_pointFinite_nhds_of_countable L
  have := countablyMetacompactSpace_prod_of_pointFinite_nhds (X := X) ho hf
  exact countablyMetacompactSpace_of_prod

/-- The cone over a space whose points have open neighbourhoods such that each point lies in
finitely many of them is metacompact if the levels form a metacompact space. -/
theorem metacompactSpace_of_pointFinite_nhds [MetacompactSpace L] {O : X → Set X}
    (ho : ∀ x, IsOpen (O x) ∧ x ∈ O x) (hf : ∀ z, {x | z ∈ O x}.Finite) :
    MetacompactSpace (LevelCone L X) := by
  have := metacompactSpace_prod_of_pointFinite_nhds (X := L) ho hf
  have : MetacompactSpace (X × L) :=
    (Homeomorph.prodComm L X).symm.isClosedEmbedding.metacompactSpace
  exact metacompactSpace_of_prod

section Closed

variable [T1Space L]

/-- A cone is Lindelöf only over a Lindelöf space. -/
theorem lindelofSpace_of_cone [LindelofSpace (LevelCone L X)] : LindelofSpace X :=
  (isClosedEmbedding_slice (L := L) (Classical.arbitrary L)).LindelofSpace

/-- A cone is metacompact only over a metacompact space. -/
theorem metacompactSpace_of_cone [MetacompactSpace (LevelCone L X)] : MetacompactSpace X :=
  (isClosedEmbedding_slice (L := L) (Classical.arbitrary L)).metacompactSpace

/-- A cone is countably metacompact only over a countably metacompact space. -/
theorem countablyMetacompactSpace_of_cone [CountablyMetacompactSpace (LevelCone L X)] :
    CountablyMetacompactSpace X :=
  (isClosedEmbedding_slice (L := L) (Classical.arbitrary L)).countablyMetacompactSpace

/-- A cone is sequential only over a sequential space. -/
theorem sequentialSpace_of_cone [SequentialSpace (LevelCone L X)] : SequentialSpace X :=
  ⟨fun s hs ↦ by
    have he := isClosedEmbedding_slice (L := L) (X := X) (Classical.arbitrary L)
    refine he.isClosed_iff_image_isClosed.2 (IsSeqClosed.isClosed ?_)
    intro u z hu hz
    choose v hv hvu using hu
    obtain ⟨x, rfl⟩ : z ∈ range fun x : X ↦ (of (x, Classical.arbitrary L) : LevelCone L X) :=
      he.isClosed_range.mem_of_tendsto hz (.of_forall fun n ↦ ⟨v n, hvu n⟩)
    refine mem_image_of_mem _ (hs hv (he.isInducing.tendsto_nhds_iff.2 ?_))
    exact hz.congr fun n ↦ (hvu n).symm⟩

end Closed

/-! ### Regularity and compactness fail -/

/-- No neighbourhood of a point of the lowest level has a closure within that level. -/
theorem not_regularSpace [Nonempty X] : ¬RegularSpace (LevelCone L X) := fun _ ↦ by
  obtain ⟨y, hy⟩ := exists_level (L := L) 0
  let x := Classical.arbitrary X
  have hopen : IsOpen {q : X × L | level q.2 < 1} := by
    convert (isClosed_odd (L := L) 0).isOpen_compl.preimage continuous_snd using 1
    ext; simp
  obtain ⟨V, hV, hVc, hVU⟩ := exists_mem_nhds_isClosed_subset
    (isOpenEmbedding_of.image_mem_nhds.2 (hopen.mem_nhds (x := (x, y)) (by simp [hy])) :
      of '' {q : X × L | level q.2 < 1} ∈ 𝓝 (of (x, y) : LevelCone L X))
  let i : L → LevelCone L X := fun y ↦ of (x, y)
  have hi : Continuous i := continuous_of.comp (by fun_prop)
  have h := link 0 y (by simpa using hy) (i ⁻¹' V)ᶜ (hVc.preimage hi).isOpen_compl fun z hz hzV ↦ by
    have := of_injective.mem_set_image.1 (hVU hzV)
    simp only [mem_ofPred_eq] at hz this
    omega
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff_nhds.1 h _ (hi.continuousAt hV)
  exact hz' hz

theorem not_countablyCompactSpace [SecondCountableTopology L] [T2Space L] [T2Space X]
    [Nonempty X] : ¬CountablyCompactSpace (LevelCone L X) := fun _ ↦ by
  let x := Classical.arbitrary X
  have hr : range (ray (L := L) x) = insert apex (of '' (Prod.fst ⁻¹' {x})) := by
    ext z
    constructor
    · rintro ⟨w, rfl⟩
      cases w <;> simp
    · rintro (rfl | ⟨⟨_, y⟩, rfl, rfl⟩)
      · exact ⟨apex, rfl⟩
      · exact ⟨of ((), y), rfl⟩
  have hc : IsClosed (range (ray (L := L) x)) := by
    have : range (ray (L := L) x) = (of '' (Prod.fst ⁻¹' {x})ᶜ)ᶜ := by
      rw [hr]
      ext z
      cases z <;> simp
    rw [this, isClosed_compl_iff]
    exact isOpenEmbedding_of.isOpenMap _ (isClosed_singleton.preimage continuous_fst).isOpen_compl
  have : CountablyCompactSpace (LevelCone L Unit) :=
    (IsClosedEmbedding.mk (isEmbedding_ray x) hc).countablyCompactSpace
  have : SecondCountableTopology (LevelCone L Unit) := secondCountableTopology_iff.2 inferInstance
  have : T2Space (LevelCone L Unit) := t2Space
  have : CompactSpace (LevelCone L Unit) :=
    ⟨CountablyCompactSpace.isCountablyCompact_univ.isCompact⟩
  exact not_regularSpace (L := L) (X := Unit) inferInstance

/-! ### Category -/

private theorem isMeagre_univ_of_prod [Nonempty X] (h : IsMeagre (univ : Set (X × L))) :
    IsMeagre (univ : Set (LevelCone L X)) := by
  have hc : IsClosed {(apex : LevelCone L X)} := by
    rw [← isOpen_compl_iff, ← range_of]
    exact isOpenEmbedding_of.isOpen_range
  have ha : IsNowhereDense {(apex : LevelCone L X)} := by
    rw [IsNowhereDense, hc.closure_eq, eq_empty_iff_forall_notMem]
    intro z hz
    obtain rfl := mem_singleton_iff.1 (interior_subset hz)
    obtain ⟨p, hp⟩ := dense_range_of.exists_mem_open isOpen_interior ⟨_, hz⟩
    exact of_ne_apex p (interior_subset hp)
  rw [univ_eq, ← image_univ]
  exact ha.isMeagre.union (isOpenEmbedding_of.isInducing.isMeagre_image h)

theorem isMeagre_univ_of_isMeagre [Nonempty X] (h : IsMeagre (univ : Set X)) :
    IsMeagre (univ : Set (LevelCone L X)) :=
  isMeagre_univ_of_prod (h.preimage_of_isOpenMap continuous_fst isOpenMap_fst)

theorem isMeagre_univ_of_levels [Nonempty X] (h : IsMeagre (univ : Set L)) :
    IsMeagre (univ : Set (LevelCone L X)) :=
  isMeagre_univ_of_prod (h.preimage_of_isOpenMap continuous_snd isOpenMap_snd)

theorem not_isMeagre_univ [CountablePiWeight L] (hL : ¬IsMeagre (univ : Set L))
    (h : ¬IsMeagre (univ : Set X)) : ¬IsMeagre (univ : Set (LevelCone L X)) := fun hm ↦ by
  have := hm.preimage_of_isOpenMap continuous_of isOpenEmbedding_of.isOpenMap
  rw [preimage_univ] at this
  exact (ProductFactors.meagre_or_meagre this).elim h hL

/-! ### Connected subsets -/

instance hasDispersionPoint [TotallyDisconnectedSpace L] [TotallyDisconnectedSpace X] :
    HasDispersionPoint (LevelCone L X) where
  exists_point := ⟨apex, range_of (L := L) (X := X) ▸
    isOpenEmbedding_of.isEmbedding.isTotallyDisconnected_range.2 inferInstance⟩

theorem totallyDisconnectedSpace_of_biconnectedSpace [BiconnectedSpace (LevelCone L X)] :
    TotallyDisconnectedSpace X := by
  refine ⟨fun t _ ht a ha b hb ↦ ?_⟩
  obtain ⟨y, hy⟩ := exists_level (L := L) 0
  obtain ⟨z, hz⟩ := exists_level (L := L) 1
  have hc (y : L) : IsPreconnected ((fun x ↦ (of (x, y) : LevelCone L X)) '' t) :=
    ht.image _ (continuous_of.comp (by fun_prop)).continuousOn
  have hi (y : L) : Function.Injective fun x : X ↦ (of (x, y) : LevelCone L X) := fun a b h ↦ by
    simpa using h
  rcases BiconnectedSpace.subsingleton_or_subsingleton (hc y) (hc z) (by
    rw [Set.disjoint_left]
    rintro _ ⟨a, -, rfl⟩ ⟨b, -, h⟩
    have : z = y := by simpa using congrArg Prod.snd (of_injective h)
    rw [this, hy] at hz
    omega) with h | h
  · exact hi y (h (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))
  · exact hi z (h (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))

theorem hasCountableDispersionSet_iff [Countable L] [TotallyDisconnectedSpace L] :
    HasCountableDispersionSet (LevelCone L X) ↔ HasCountableDispersionSet X := by
  constructor
  · rintro ⟨D, hD, h⟩
    let y := Classical.arbitrary L
    have he : IsEmbedding fun x : X ↦ (of (x, y) : LevelCone L X) :=
      isOpenEmbedding_of.isEmbedding.comp (isEmbedding_prodMkLeft _)
    refine ⟨_, hD.preimage he.injective, fun t ht htc a ha b hb ↦ he.injective ?_⟩
    exact h _ (image_subset_iff.2 ht) (htc.image _ he.continuous.continuousOn)
      (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)
  · rintro ⟨D, hD, h⟩
    refine ⟨insert apex (of '' (D ×ˢ univ)), ((hD.prod countable_univ).image _).insert _,
      fun t ht htc a ha b hb ↦ ?_⟩
    have ht' : t ⊆ of '' (Dᶜ ×ˢ univ) := fun z hz ↦ by
      have := ht hz
      cases z <;> simp_all
    obtain ⟨s, hs, rfl⟩ := subset_image_iff.1 ht'
    have hsc : IsPreconnected s := isOpenEmbedding_of.isInducing.isPreconnected_image.1 htc
    obtain ⟨p, hp, rfl⟩ := ha
    obtain ⟨q, hq, rfl⟩ := hb
    have h1 := h _ (image_subset_iff.2 fun p hp ↦ (hs hp).1)
      (hsc.image _ continuous_fst.continuousOn)
      (mem_image_of_mem Prod.fst hp) (mem_image_of_mem Prod.fst hq)
    have h2 := (hsc.image _ continuous_snd.continuousOn).subsingleton
      (mem_image_of_mem Prod.snd hp) (mem_image_of_mem Prod.snd hq)
    exact congrArg of (Prod.ext h1 h2)

/-- Over an uncountable space of levels only a totally disconnected space gives a cone with a
countable dispersion set. -/
theorem totallyDisconnectedSpace_of_hasCountableDispersionSet [Uncountable L]
    [HasCountableDispersionSet (LevelCone L X)] : TotallyDisconnectedSpace X := by
  obtain ⟨D, hD, h⟩ := HasCountableDispersionSet.exists_set (X := LevelCone L X)
  have : ∃ y : L, ∀ x : X, of (x, y) ∉ D := by
    by_contra! hn
    choose x hx using hn
    have := hD.to_subtype
    refine not_countable (α := L) (Function.Injective.countable
      (β := D) (f := fun y ↦ ⟨of (x y, y), hx y⟩) fun a b hab ↦ ?_)
    simpa using congrArg Prod.snd (of_injective (congrArg Subtype.val hab))
  obtain ⟨y, hy⟩ := this
  refine ⟨fun t _ ht a ha b hb ↦ ?_⟩
  have := h _ (image_subset_iff.2 fun x _ ↦ hy x)
    (ht.image _ (continuous_of.comp (by fun_prop : Continuous fun x : X ↦ (x, y))).continuousOn)
    (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)
  simpa using this

/-- A path in a cone stays at the apex or in one slice. -/
theorem proj_eq_of_path [T2Space L] [TotallyDisconnectedSpace L] {z w : LevelCone L X}
    (γ : Path z w) (t : unitInterval) : proj (γ t) = proj z := by
  have : TotallyPathDisconnectedSpace (LevelCone L Unit) :=
    have : T2Space (LevelCone L Unit) := t2Space
    BiconnectedSpace.totallyPathDisconnectedSpace
  exact (this.eq_of_joined _ _
    ⟨((γ.truncateOfLE t.property.1).map continuous_proj).cast (by simp) (by simp)⟩).symm

theorem not_pathPreconnectedSpace [T2Space L] [TotallyDisconnectedSpace L] [Nonempty X] :
    ¬PathPreconnectedSpace (LevelCone L X) := fun h ↦ by
  obtain ⟨γ⟩ := h.joined apex (of (Classical.arbitrary X, Classical.arbitrary L))
  have := proj_eq_of_path γ 1
  rw [γ.target] at this
  simp at this

theorem totallyPathDisconnectedSpace_iff [T2Space L] [TotallyDisconnectedSpace L] :
    TotallyPathDisconnectedSpace (LevelCone L X) ↔ TotallyPathDisconnectedSpace X := by
  have hs (y : L) : IsEmbedding fun x : X ↦ (of (x, y) : LevelCone L X) :=
    isOpenEmbedding_of.isEmbedding.comp (isEmbedding_prodMkLeft _)
  refine ⟨fun _ ↦ .of_injective (hs (Classical.arbitrary L)).injective (hs _).continuous,
    fun _ ↦ ⟨fun z w ⟨γ⟩ ↦ ?_⟩⟩
  have hp := proj_eq_of_path γ
  cases z with
  | apex =>
    have := hp 1
    rw [γ.target] at this
    cases w with
    | apex => rfl
    | of q => simp at this
  | of p =>
    have key (t) : ∃ x, of (x, p.2) = γ t := by
      have := hp t
      generalize γ t = w at this
      cases w with
      | apex => simp at this
      | of q => exact ⟨q.1, congrArg of (Prod.ext rfl (by simpa using this.symm))⟩
    choose f hf using key
    have hc : Continuous f := (hs p.2).isInducing.continuous_iff.2 (by
      convert γ.continuous using 1
      exact funext hf)
    let δ : Path (f 0) (f 1) := ⟨⟨f, hc⟩, rfl, rfl⟩
    have h := TotallyPathDisconnectedSpace.eq_of_joined _ _ ⟨δ⟩
    calc of p = γ 0 := γ.source.symm
      _ = γ 1 := by rw [← hf, ← hf, h]
      _ = w := γ.target

theorem not_locallyConnectedSpace [TotallyDisconnectedSpace L] [Nonempty X] :
    ¬LocallyConnectedSpace (LevelCone L X) := fun _ ↦ by
  have : LocallyConnectedSpace (X × L) := isOpenEmbedding_of.locallyConnectedSpace
  have : LocallyConnectedSpace L :=
    (IsOpenMap.isQuotientMap (f := (Prod.snd : X × L → L)) isOpenMap_snd continuous_snd
      Prod.snd_surjective).locallyConnectedSpace
  obtain ⟨y, hy⟩ := exists_level (L := L) 1
  have : DiscreteTopology L := discreteTopology_of_locallyConnectedSpace
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff_nhds.1 (climb 0 y hy) {y}
    ((isOpen_discrete _).mem_nhds rfl)
  rw [mem_singleton_iff.1 hz, mem_ofPred_eq] at hz'
  omega

/-! ### Size -/

instance _root_.TopologyByExample.LevelledSpace.infinite : Infinite L :=
  .of_surjective (level (L := L)) fun n ↦ exists_level n

open Cardinal in
theorem mk_eq (L : Type) (X : Type u) [TopologicalSpace L] [LevelledSpace L] [Nonempty X] :
    #(LevelCone L X) = max #X (lift.{u} #L) := by
  have h : ℵ₀ ≤ lift.{u} #L := aleph0_le_lift.2 (aleph0_le_mk L)
  rw [LevelCone, mk_option, mk_prod, lift_uzero, mul_eq_max_of_aleph0_le_right (mk_ne_zero X) h,
    add_one_eq (h.trans (le_max_right _ _))]

end TopologyByExample.LevelCone

namespace TopologyByExample

open Cardinal LevelCone

universe u

variable {X : Type u} [TopologicalSpace X]

/-! ### The countable space of levels -/

namespace ThinLevels

instance : Countable ThinLevels := inferInstanceAs (Countable EventuallyConstant)

instance : SecondCountableTopology ThinLevels := by
  have : SecondCountableTopology EventuallyConstant :=
    IsEmbedding.subtypeVal.isInducing.secondCountableTopology
  infer_instance

instance : SigmaCompactSpace ThinLevels := by
  rw [← isSigmaCompact_univ_iff, ← biUnion_of_singleton (univ : Set ThinLevels)]
  exact isSigmaCompact_biUnion countable_univ fun x _ ↦ isCompact_singleton.isSigmaCompact

theorem isMeagre_univ : IsMeagre (Set.univ : Set ThinLevels) := by
  have : PerfectSpace ThinLevels := perfectSpace_iff_forall_not_isolated.2 fun x ↦ by
    rw [neBot_iff, Ne, ← isOpen_singleton_iff_punctured_nhds]
    exact LevelLine.not_isOpen_singleton x
  exact RearrangementNumber.isMeagre_of_countable countable_univ

theorem isMeagre_cone [Nonempty X] : IsMeagre (Set.univ : Set (LevelCone ThinLevels X)) :=
  isMeagre_univ_of_levels isMeagre_univ

omit [TopologicalSpace X] in
theorem mk_cone [Nonempty X] : #(LevelCone ThinLevels X) = max #X ℵ₀ := by
  rw [mk_eq, mk_eq_aleph0 ThinLevels, lift_aleph0]

theorem countable_cone_iff : Countable (LevelCone ThinLevels X) ↔ Countable X :=
  ⟨fun _ ↦ (isOpenEmbedding_of.injective.comp
    (Prod.mk_left_injective (Classical.arbitrary ThinLevels))).countable,
    fun _ ↦ inferInstanceAs (Countable (Option (X × ThinLevels)))⟩

omit [TopologicalSpace X] in
theorem mk_cone_eq_continuum_iff [Nonempty X] : #(LevelCone ThinLevels X) = 𝔠 ↔ #X = 𝔠 := by
  rw [mk_cone]
  constructor
  · intro h
    rcases max_choice #X ℵ₀ with h' | h' <;> rw [h'] at h
    · exact h
    · exact absurd h aleph0_lt_continuum.ne
  · rintro h
    rw [h, max_eq_left aleph0_le_continuum]

omit [TopologicalSpace X] in
theorem mk_cone_lt_continuum_iff [Nonempty X] : #(LevelCone ThinLevels X) < 𝔠 ↔ #X < 𝔠 := by
  rw [mk_cone, max_lt_iff, and_iff_left aleph0_lt_continuum]

omit [TopologicalSpace X] in
theorem mk_cone_le_iff [Nonempty X] : #(LevelCone ThinLevels X) ≤ 2 ^ 𝔠 ↔ #X ≤ 2 ^ 𝔠 := by
  rw [mk_cone, max_le_iff, and_iff_left (aleph0_le_continuum.trans (cantor _).le)]

end ThinLevels

/-! ### The space of levels on all sequences -/

namespace ThickLevels

omit [TopologicalSpace X] in
theorem mk_cone [Nonempty X] : #(LevelCone ThickLevels X) = max #X 𝔠 := by
  have : #ThickLevels = 𝔠 := by
    change #(ℕ → ℕ) = 𝔠
    simp
  rw [mk_eq, this, lift_continuum]

omit [TopologicalSpace X] in
theorem mk_cone_eq_continuum_iff [Nonempty X] : #(LevelCone ThickLevels X) = 𝔠 ↔ #X ≤ 𝔠 := by
  rw [mk_cone, max_eq_right_iff]

omit [TopologicalSpace X] in
theorem mk_cone_le_iff [Nonempty X] : #(LevelCone ThickLevels X) ≤ 2 ^ 𝔠 ↔ #X ≤ 2 ^ 𝔠 := by
  rw [mk_cone, max_le_iff, and_iff_left (cantor _).le]

omit [TopologicalSpace X] in
theorem not_mk_cone_lt_continuum [Nonempty X] : ¬#(LevelCone ThickLevels X) < 𝔠 := by
  rw [mk_cone, not_lt]
  exact le_max_right _ _

instance : CountablePiWeight ThickLevels := .of_second

instance : Uncountable ThickLevels := by
  rw [← aleph0_lt_mk_iff]
  change ℵ₀ < #(ℕ → ℕ)
  simpa using cantor ℵ₀

theorem not_isMeagre_cone_iff [Nonempty X] :
    ¬IsMeagre (Set.univ : Set (LevelCone ThickLevels X)) ↔ ¬IsMeagre (Set.univ : Set X) :=
  ⟨mt isMeagre_univ_of_isMeagre, LevelCone.not_isMeagre_univ not_isMeagre_univ⟩

theorem not_sigmaCompactSpace_cone [Nonempty X] :
    ¬SigmaCompactSpace (LevelCone ThickLevels X) := fun _ ↦ by
  have := sigmaCompactSpace_levels (L := ThickLevels) (X := X)
  exact BaireSpace.not_sigmaCompactSpace
    (isSigmaCompact_univ_iff.1 (image_univ_of_surjective
      (f := (LevelLine.toBase : ThickLevels → ℕ → ℕ)) (fun x ↦ ⟨x, rfl⟩) ▸
      isSigmaCompact_univ.image LevelLine.continuous_toBase))

theorem metacompactSpace_cone_of_metrizableSpace [MetrizableSpace X] :
    MetacompactSpace (LevelCone ThickLevels X) := by
  have := LevelLine.metacompactSpace_prod (X := X) (ℓ := sequenceLevel)
  exact metacompactSpace_of_prod

instance : MetacompactSpace ThickLevels := by
  have := LevelLine.metacompactSpace_prod (X := Unit) (ℓ := sequenceLevel)
  exact (Homeomorph.punitProd ThickLevels).symm.isClosedEmbedding.metacompactSpace

theorem metacompactSpace_cone_of_countable [T1Space X] [Countable X] :
    MetacompactSpace (LevelCone ThickLevels X) := by
  obtain ⟨O, ho, hf⟩ := exists_pointFinite_nhds_of_countable X
  exact LevelCone.metacompactSpace_of_pointFinite_nhds ho hf

theorem hasCountableDispersionSet_cone_iff :
    HasCountableDispersionSet (LevelCone ThickLevels X) ↔ TotallyDisconnectedSpace X :=
  ⟨fun _ ↦ totallyDisconnectedSpace_of_hasCountableDispersionSet (L := ThickLevels), fun _ ↦
    ⟨{apex}, countable_singleton _, range_of (L := ThickLevels) (X := X) ▸
      isOpenEmbedding_of.isEmbedding.isTotallyDisconnected_range.2 inferInstance⟩⟩

end ThickLevels

end TopologyByExample
