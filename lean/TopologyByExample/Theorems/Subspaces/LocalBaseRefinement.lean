/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Subspaces.LocalBaseCuts
import all TopologyByExample.Theorems.Subspaces.LocalBaseCuts
import all TopologyByExample.Theorems.Subspaces.DiamondStar

/-!
# Locally countable refinements on a closed subspace under diamond-star

Given countably many open covers and a decreasing sequence of closed sets with
empty intersection, we find a closed subspace on which each cover has a
locally countable open refinement. The complement is covered by a sequence of
closed sets missing the corresponding terms of the decreasing sequence.
The closed subspace can depend on both the covers and the sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Order Topology TopologicalSpace

namespace TopologyByExample.Subspaces

open OrdinalCombinatorics LindelofPieces

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {Y : Type*} [TopologicalSpace Y] {B : Ω → Set Y} {F : ℕ → Set Y}

namespace LocalBase

private theorem numbered_cover [hm : MetaLindelofSpace Y]
    (hb : IsTopologicalBasis (range B)) {A : Set (Set Y)}
    (ho : ∀ T ∈ A, IsOpen T) (hcov : ⋃₀ A = univ) :
    ∃ U : Ω → Set Y, (∀ i, IsOpen (U i)) ∧ (∀ x, ∃ i, x ∈ U i) ∧
      (∀ x, {T ∈ range U | x ∈ T}.Countable) ∧
      ∀ i, (U i).Nonempty → ∃ T ∈ A, U i ⊆ T := by
  obtain ⟨R, hr, hp⟩ := hm.refineCover A ho hcov
  obtain ⟨U, hu⟩ := indexed_open hb (hr 0).isOpen hp
  have hmem (i) (hi : (U i).Nonempty) : U i ∈ R 0 :=
    (hu.subset (mem_range_self i)).resolve_left hi.ne_empty
  refine ⟨U, fun i ↦ ?_, fun x ↦ ?_, fun x ↦ ?_, fun i hi ↦ (hr 0).refines _ (hmem i hi)⟩
  · rcases hu.subset (mem_range_self i) with h | h
    · rw [h]
      exact isOpen_empty
    · exact (hr 0).isOpen _ h
  · obtain ⟨T, ht, hx⟩ := Refinements.member (hr 0).cover x
    obtain ⟨i, rfl⟩ := hu.symm.subset (show T ∈ insert ∅ (R 0) from .inr ht)
    exact ⟨i, hx⟩
  · refine (hp x).mono ?_
    rintro T ⟨⟨i, rfl⟩, hx⟩
    exact ⟨hmem i ⟨x, hx⟩, hx⟩

-- Given an earlier cut, a new cover can track its basic-open witnesses
-- on a club while still covering points outside the closed subspace.
private theorem numbered_portions [MetaLindelofSpace Y]
    (hb : IsTopologicalBasis (range B)) {H W : Set Y} (hH : IsClosed H)
    (hw : IsOpen W) (hs : H ⊆ W) :
    ∃ V : Ω → Set Y, (∀ i, IsOpen (V i)) ∧ (∀ x, ∃ i, x ∈ V i) ∧
      (∀ x, {T ∈ range V | x ∈ T}.Countable) ∧
      ∃ E : Set Ω, IsClub E ∧ ∀ a ∈ E, H ∩ initial V a ⊆ portion B W a := by
  let A := insert Hᶜ {T ∈ range B | T ⊆ W}
  have ho : ∀ T ∈ A, IsOpen T := by
    rintro T (rfl | h)
    · exact hH.isOpen_compl
    · exact hb.isOpen h.1
  have hcov : ⋃₀ A = univ := by
    refine eq_univ_of_forall fun x ↦ mem_sUnion.mpr ?_
    by_cases hx : x ∈ H
    · obtain ⟨T, ht, hxt, hsub⟩ := hb.isOpen_iff.mp hw x (hs hx)
      exact ⟨T, .inr ⟨ht, hsub⟩, hxt⟩
    · exact ⟨Hᶜ, .inl rfl, hx⟩
  obtain ⟨V, hv, hc, hp, hs⟩ := numbered_cover hb ho hcov
  have ex (i) : ∃ j, ∀ x ∈ H ∩ V i, B j ⊆ W ∧ x ∈ B j := by
    by_cases hi : (H ∩ V i).Nonempty
    · obtain ⟨x, hx, hxi⟩ := hi
      obtain ⟨T, hT, hsub⟩ := hs i ⟨x, hxi⟩
      rcases hT with rfl | ⟨⟨j, rfl⟩, hj⟩
      · exact (hsub hxi hx).elim
      · exact ⟨j, fun _ hy ↦ ⟨hj, hsub hy.2⟩⟩
    · exact ⟨Classical.arbitrary Ω, fun y hy ↦ (hi ⟨y, hy⟩).elim⟩
  choose j hj using ex
  refine ⟨V, hv, hc, hp, _, club_of_bounds (fun i ↦ {j i}) (fun i ↦ countable_singleton _),
    fun a ha x hx ↦ ?_⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx.2
  obtain ⟨ht, hxj⟩ := hj i x ⟨hx.1, hxi⟩
  exact mem_iUnion₂.mpr ⟨j i, ⟨ht, ha i hi (mem_singleton _)⟩, hxj⟩

private theorem portion_cover (hb : IsTopologicalBasis (range B))
    {W : Set Y} (hw : IsOpen W) {C : Set Ω} (hC : IsClub C)
    {x : Y} (hx : x ∈ W) : ∃ a ∈ C, x ∈ portion B W a := by
  obtain ⟨_, ⟨i, rfl⟩, hi, his⟩ := hb.isOpen_iff.mp hw x hx
  obtain ⟨j, hj⟩ := exists_gt i
  obtain ⟨a, ha, hja⟩ := hC.isCofinal j
  exact ⟨a, ha, mem_iUnion₂.mpr ⟨i, ⟨his, hj.trans_le hja⟩, hi⟩⟩

-- At the first cut containing x, remove the closures of the preceding
-- portions of the second open set. That removal bounds the number of
-- resulting sets that can meet a neighborhood of x.
private theorem refinement_of_cuts (hb : IsTopologicalBasis (range B))
    {A : Set (Set Y)} {U : Ω → Set Y} (ho : ∀ i, IsOpen (U i))
    (hsub : ∀ i, (U i).Nonempty → ∃ T ∈ A, U i ⊆ T)
    {H W W' : Set Y} (hw : IsOpen W) (hw' : IsOpen W') (hs : H ⊆ W) (hs' : H ⊆ W')
    {C : Set Ω} (hC : IsClub C) (h₁ : ∀ a ∈ C, portion B W a ⊆ initial U a)
    (h₂ : ∀ a, H ∩ closure (earlier C B W' a) ⊆ earlier C B W a) :
    ∃ R : Set (Set H), OpenRefinement ((Set.preimage (Subtype.val : H → Y)) '' A) R ∧
      ∀ x : H, ∃ N ∈ 𝓝 x, {T ∈ R | (T ∩ N).Nonempty}.Countable := by
  let P (a) := portion B W a \ closure (earlier C B W' a)
  let L (a i) : Set H := Subtype.val ⁻¹' (P a ∩ U i)
  let S (a) := L a '' {i ∈ Iio a | (U i).Nonempty}
  let R := ⋃ a ∈ C, S a
  have hopen (V : Set Y) (a) : IsOpen (portion B V a) :=
    isOpen_biUnion fun i _ ↦ hb.isOpen (mem_range_self i)
  have hS (a) : (S a).Countable :=
    ((to_countable (Iio a)).mono (sep_subset _ _)).image _
  refine ⟨R, ⟨?_, ?_, ?_⟩, fun x ↦ ?_⟩
  · intro T ht
    obtain ⟨a, -, i, -, rfl⟩ := mem_iUnion₂.mp ht
    exact (((hopen W a).sdiff isClosed_closure).inter (ho i)).preimage continuous_subtypeVal
  · refine eq_univ_of_forall fun x ↦ ?_
    let M := {a ∈ C | x.val ∈ portion B W a}
    have hm : M.Nonempty := portion_cover hb hw hC (hs x.property)
    let a := wellFounded_lt.min M hm
    have hma : a ∈ M := wellFounded_lt.min_mem M hm
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (h₁ a hma.1 hma.2)
    refine mem_sUnion.mpr ⟨L a i, mem_iUnion₂.mpr
      ⟨a, hma.1, mem_image_of_mem _ ⟨hi, x, hxi⟩⟩, ⟨hma.2, fun h ↦ ?_⟩, hxi⟩
    obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.mp (h₂ a ⟨x.property, h⟩)
    exact wellFounded_lt.not_lt_min M ⟨hb.1, hxb⟩ hb.2
  · intro T ht
    obtain ⟨a, -, i, hi, rfl⟩ := mem_iUnion₂.mp ht
    obtain ⟨V, hv, hV⟩ := hsub i hi.2
    exact ⟨_, mem_image_of_mem _ hv, preimage_mono (inter_subset_right.trans hV)⟩
  · obtain ⟨a, ha, hx⟩ := portion_cover hb hw' hC (hs' x.property)
    refine ⟨Subtype.val ⁻¹' portion B W' a,
      ((hopen W' a).preimage continuous_subtypeVal).mem_nhds hx, ?_⟩
    obtain ⟨d, hd⟩ := exists_gt a
    apply ((to_countable (Iio d)).biUnion fun b _ ↦ hS b).mono
    rintro T ⟨ht, y, hy, hy'⟩
    obtain ⟨b, -, i, hi, rfl⟩ := mem_iUnion₂.mp ht
    have hba : b ≤ a := le_of_not_gt fun h ↦
      hy.1.2 (subset_closure (mem_iUnion₂.mpr ⟨a, ⟨ha, h⟩, hy'⟩))
    exact mem_iUnion₂.mpr ⟨b, hba.trans_lt hd, mem_image_of_mem _ hi⟩

private theorem refinement [T4Space Y] [MetaLindelofSpace Y]
    (hd : DiamondStar) (hb : IsTopologicalBasis (range B))
    (hL : ∀ S : Set Y, S.Countable → IsLindelof (closure S))
    {A : Set (Set Y)} (ho : ∀ T ∈ A, IsOpen T) (hcov : ⋃₀ A = univ)
    (hc : ∀ n, IsClosed (F n)) (ha : Antitone F) (he : ⋂ n, F n = ∅) :
    ∃ H : Set Y, IsClosed H ∧ Shrinks F Hᶜ ∧
      ∃ R : Set (Set H), OpenRefinement ((Set.preimage (Subtype.val : H → Y)) '' A) R ∧
        ∀ x : H, ∃ N ∈ 𝓝 x, {T ∈ R | (T ∩ N).Nonempty}.Countable := by
  obtain ⟨Q, hq, hqc, hqa, hqe, hzero⟩ := starts_at_univ hc ha he
  obtain ⟨U, hu, huc, hup, hsub⟩ := numbered_cover hb ho hcov
  obtain ⟨H, W, hH, hsh, hw, hs, C, hC, hcut⟩ :=
    cuts (U := fun _ ↦ U) hd hqc hqa hqe hL B (fun _ ↦ hu) (fun _ ↦ huc) (fun _ ↦ hup)
  obtain ⟨V, hv, hvc, hvp, D, hD, hV⟩ := numbered_portions hb hH hw hs
  obtain ⟨H', W', hH', hsh', hw', hs', E, hE, hcut'⟩ :=
    cuts (U := fun _ ↦ V) hd hqc hqa hqe hL B (fun _ ↦ hv) (fun _ ↦ hvc) (fun _ ↦ hvp)
  have hshr : Shrinks F (H ∩ H')ᶜ := by
    obtain ⟨K, hk, hK, hcov⟩ := shrinks_union hsh hsh'
    rw [compl_inter]
    exact ⟨K, hk, fun n ↦ (hK n).trans (compl_subset_compl.mpr (hq n)), hcov⟩
  let J := C ∩ D ∩ E
  have hJ : IsClub J := (hC.inter uncountable_cof hD).inter uncountable_cof hE
  refine ⟨H ∩ H', hH.inter hH', hshr, refinement_of_cuts hb hu hsub hw hw'
    (inter_subset_left.trans hs) (inter_subset_right.trans hs') hJ ?_ ?_⟩
  · intro a hja x hx
    exact hcut a hja.1.1 0 ⟨subset_closure hx, hzero.symm.subset (mem_univ x)⟩
  · intro a x hx
    have hu' := earlier_cut hJ (fun b hb ↦ hcut' b hb.2 0) a
      ⟨hx.2, hzero.symm.subset (mem_univ x)⟩
    obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.mp hu'
    exact mem_iUnion₂.mpr ⟨b, hb, hV b hb.1.1.2 ⟨hx.1.1, hxb⟩⟩

end LocalBase

/-- Assume diamond-star. Let Y be a normal Hausdorff space of weight at
most ℵ₁ embedded in a Corson compactum. For each open cover of Y and
each increasing open cover by complements of Fₙ, there is a closed
subspace H on which the first cover has a locally countable open
refinement. A closed shrinking of the second cover covers Y ∖ H. -/
public theorem exists_locallyCountableRefinement_of_diamondStar_corson
    {X : Type*} [TopologicalSpace X] [CorsonCompactSpace X] [T4Space Y]
    (hd : DiamondStar) (hb : IsTopologicalBasis (range B)) {f : Y → X} (hf : IsEmbedding f)
    {A : Set (Set Y)} (ho : ∀ T ∈ A, IsOpen T) (hcov : ⋃₀ A = univ)
    (hc : ∀ n, IsClosed (F n)) (ha : Antitone F) (he : ⋂ n, F n = ∅) :
    ∃ H : Set Y, IsClosed H ∧
      (∃ K : ℕ → Set Y, (∀ n, IsClosed (K n)) ∧ (∀ n, K n ⊆ (F n)ᶜ) ∧ Hᶜ ⊆ ⋃ n, K n) ∧
      ∃ R : Set (Set H), OpenRefinement ((Set.preimage (Subtype.val : H → Y)) '' A) R ∧
        ∀ x : H, ∃ N ∈ 𝓝 x, {T ∈ R | (T ∩ N).Nonempty}.Countable := by
  have := metaLindelof_of_corson hf
  refine LocalBase.refinement hd hb (fun S hs ↦ ?_) ho hcov hc ha he
  have := hs.to_subtype
  have h : IsDenseInducing (Set.inclusion (show S ⊆ closure S from subset_closure)) :=
    ⟨(IsEmbedding.inclusion subset_closure).isInducing,
      (denseRange_inclusion_iff subset_closure).mpr subset_rfl⟩
  have := h.separableSpace
  have hsub : IsEmbedding (Subtype.val : closure S → Y) := IsEmbedding.subtypeVal
  have := (metrizable_of_corson_separable (hf.comp hsub)).2
  exact IsLindelof.of_coe

/-- The same closed subspace works for a prescribed sequence of covers.
Intersect the individual closed subspaces and take a diagonal shrinking
on the union of their complements. -/
public theorem exists_locallyCountableRefinements_of_diamondStar_corson
    {X : Type*} [TopologicalSpace X] [CorsonCompactSpace X] [T4Space Y]
    (hd : DiamondStar) (hb : IsTopologicalBasis (range B)) {f : Y → X} (hf : IsEmbedding f)
    {A : ℕ → Set (Set Y)} (ho : ∀ i, ∀ T ∈ A i, IsOpen T) (hcov : ∀ i, ⋃₀ A i = univ)
    (hc : ∀ n, IsClosed (F n)) (ha : Antitone F) (he : ⋂ n, F n = ∅) :
    ∃ H : Set Y, IsClosed H ∧
      (∃ K : ℕ → Set Y, (∀ n, IsClosed (K n)) ∧ (∀ n, K n ⊆ (F n)ᶜ) ∧ Hᶜ ⊆ ⋃ n, K n) ∧
      ∀ i, ∃ R : Set (Set H), OpenRefinement ((Set.preimage (Subtype.val : H → Y)) '' A i) R ∧
        ∀ x : H, ∃ N ∈ 𝓝 x, {T ∈ R | (T ∩ N).Nonempty}.Countable := by
  choose H hH hK hR using fun i ↦
    exists_locallyCountableRefinement_of_diamondStar_corson hd hb hf (ho i) (hcov i) hc ha he
  refine ⟨⋂ i, H i, isClosed_iInter hH, ?_, fun i ↦ ?_⟩
  · choose K hk hs hcover using hK
    refine ⟨fun n ↦ ⋃ i ∈ Iic n, ⋃ j ∈ Iic n, K i j, fun n ↦
      (finite_Iic n).isClosed_biUnion fun i _ ↦ (finite_Iic n).isClosed_biUnion (fun j _ ↦ hk i j),
      fun n ↦ iUnion₂_subset fun i _ ↦ iUnion₂_subset fun j hj ↦
        (hs i j).trans (compl_subset_compl.mpr (ha hj)), ?_⟩
    rw [compl_iInter]
    refine iUnion_subset fun i ↦ (hcover i).trans (iUnion_subset fun j ↦ ?_)
    refine subset_iUnion_of_subset (max i j) ?_
    exact subset_iUnion₂_of_subset i (mem_Iic.mpr (le_max_left i j))
      (subset_iUnion₂_of_subset j (mem_Iic.mpr (le_max_right i j)) (Subset.refl _))
  · let g := Set.inclusion (iInter_subset H i)
    have hg : Continuous g := continuous_inclusion _
    obtain ⟨R, hr, hcount⟩ := hR i
    refine ⟨Set.preimage g '' R, ⟨?_, ?_, ?_⟩, fun x ↦ ?_⟩
    · rintro _ ⟨T, ht, rfl⟩
      exact (hr.isOpen T ht).preimage hg
    · refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨T, ht, hx⟩ := mem_sUnion.mp (hr.cover.symm.subset (mem_univ (g x)))
      exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ ht, hx⟩
    · rintro _ ⟨T, ht, rfl⟩
      obtain ⟨_, ⟨U, hu, rfl⟩, htu⟩ := hr.refines T ht
      exact ⟨_, mem_image_of_mem _ hu, preimage_mono (f := g) htu⟩
    · obtain ⟨N, hn, hnc⟩ := hcount (g x)
      refine ⟨g ⁻¹' N, hg.continuousAt.preimage_mem_nhds hn, (hnc.image (Set.preimage g)).mono ?_⟩
      rintro _ ⟨⟨T, ht, rfl⟩, y, hy, hyn⟩
      exact mem_image_of_mem _ ⟨ht, g y, hy, hyn⟩

end TopologyByExample.Subspaces
