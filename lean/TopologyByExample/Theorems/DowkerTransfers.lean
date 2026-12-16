/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactCountablyCompact
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.RadialMore

/-!
# Disjoint sums with Dowker summands

A sum of normal Hausdorff spaces with a Dowker summand is Dowker. The
other summand can be used to rule out additional properties inherited by
closed subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Strong KC holds exactly when it holds on both summands. -/
theorem stronglyKC_sum_iff : StronglyKCSpace (X ⊕ Y) ↔
    StronglyKCSpace X ∧ StronglyKCSpace Y := by
  refine ⟨fun h ↦ ⟨stronglyKC_of_embedding (IsEmbedding.inl (X := X) (Y := Y)),
    stronglyKC_of_embedding (IsEmbedding.inr (X := X) (Y := Y))⟩, ?_⟩
  rintro ⟨hx, hy⟩
  exact ⟨fun A ha ↦ isClosed_sum_iff.mpr
    ⟨hx.out _ (isCountablyCompact_preimage_of_isProperMap ha IsClosedEmbedding.inl.isProperMap),
      hy.out _ (isCountablyCompact_preimage_of_isProperMap ha IsClosedEmbedding.inr.isProperMap)⟩⟩

/-- Restrict a complete uniformity to a closed subspace. -/
theorem DieudonneCompleteSpace.of_closedEmbedding [h : DieudonneCompleteSpace Y]
    {f : X → Y} (hf : IsClosedEmbedding f) : DieudonneCompleteSpace X := by
  obtain ⟨u, ht, hc⟩ := h.out
  cases ht
  let := u
  let := UniformSpace.comap f u
  have hi : IsUniformInducing f := ⟨rfl⟩
  exact ⟨_, hf.isEmbedding.eq_induced.symm, hi.completeSpace hf.isClosed_range.isComplete⟩

/-- Dieudonné completeness combines across a disjoint sum. -/
theorem dieudonneComplete_sum_iff : DieudonneCompleteSpace (X ⊕ Y) ↔
    DieudonneCompleteSpace X ∧ DieudonneCompleteSpace Y := by
  refine ⟨fun h ↦ ⟨.of_closedEmbedding (IsClosedEmbedding.inl (X := X) (Y := Y)),
    .of_closedEmbedding (IsClosedEmbedding.inr (X := X) (Y := Y))⟩, ?_⟩
  rintro ⟨⟨u, rfl, hu⟩, ⟨v, rfl, hv⟩⟩
  let := u
  let := v
  exact ⟨inferInstance, rfl, inferInstance⟩

/-- A radially closed set in a closed subspace is radially closed in the whole space. -/
theorem RadialMore.Pseudo.of_closedEmbedding [h : RadialMore.Pseudo Y]
    {f : X → Y} (hf : IsClosedEmbedding f) : RadialMore.Pseudo X := by
  constructor
  intro A ha
  have hs : RadialMore.ChainClosed (f '' A) := by
    intro S _ _ _ hS y ht
    choose g hg he using fun s : S ↦ show ∃ x ∈ A, f x = s.val from hS s.property
    obtain ⟨x, rfl⟩ := hf.isClosed_range.mem_of_tendsto ht
      (Eventually.of_forall fun s ↦ ⟨g s, he s⟩)
    exact mem_image_of_mem f (ha.mem hg (hf.tendsto_nhds_iff.mpr
      (ht.congr fun s ↦ (he s).symm)))
  simpa only [hf.injective.preimage_image] using (h.out _ hs).preimage hf.continuous

/-- Pseudoradiality combines across a disjoint sum. -/
theorem pseudoradial_sum_iff : RadialMore.Pseudo (X ⊕ Y) ↔
    RadialMore.Pseudo X ∧ RadialMore.Pseudo Y := by
  refine ⟨fun h ↦ ⟨.of_closedEmbedding (IsClosedEmbedding.inl (X := X) (Y := Y)),
    .of_closedEmbedding (IsClosedEmbedding.inr (X := X) (Y := Y))⟩, ?_⟩
  rintro ⟨hx, hy⟩
  exact ⟨fun A ha ↦ isClosed_sum_iff.mpr
    ⟨hx.out _ (ha.preimage continuous_inl), hy.out _ (ha.preimage continuous_inr)⟩⟩

/-- A closed subspace inherits the van Douwen D-space property. -/
theorem VanDouwenDSpace.of_closedEmbedding (h : VanDouwenDSpace Y)
    {f : X → Y} (hf : IsClosedEmbedding f) : VanDouwenDSpace X := by
  classical
  intro N hn
  choose V hv he using fun x ↦ hf.isEmbedding.isOpen_iff.mp (hn x).2
  let W (y : Y) := if h : y ∈ range f then V h.choose else (range f)ᶜ
  have hw (x : X) : W (f x) = V x := by
    unfold W
    rw [dite_eq_left (mem_range_self x), hf.injective (mem_range_self x).choose_spec]
  have ho (y : Y) : y ∈ W y ∧ IsOpen (W y) := by
    by_cases hy : y ∈ range f
    · obtain ⟨x, rfl⟩ := hy
      rw [hw]
      exact ⟨show x ∈ f ⁻¹' V x from (he x).symm ▸ (hn x).1, hv _⟩
    simp only [W, dite_eq_right hy]
    exact ⟨hy, hf.isClosed_range.isOpen_compl⟩
  obtain ⟨D, hc, hd, hu⟩ := h W ho
  refine ⟨f ⁻¹' D, hc.preimage hf.continuous,
    hd.preimage hf.continuous.continuousOn hf.injective, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨y, hy, hm⟩ := mem_iUnion₂.mp (hu.symm ▸ mem_univ (f x))
  by_cases e : y ∈ range f
  · obtain ⟨z, rfl⟩ := e
    rw [hw] at hm
    exact mem_iUnion₂.mpr ⟨z, hy, (he z) ▸ (show x ∈ f ⁻¹' V z from hm)⟩
  simp only [W, dite_eq_right e] at hm
  exact False.elim (hm (mem_range_self x))

/-- The union of the kernels on the two summands is a closed discrete kernel. -/
theorem vanDouwen_sum_iff : VanDouwenDSpace (X ⊕ Y) ↔
    VanDouwenDSpace X ∧ VanDouwenDSpace Y := by
  refine ⟨fun h ↦ ⟨h.of_closedEmbedding IsClosedEmbedding.inl,
    h.of_closedEmbedding IsClosedEmbedding.inr⟩, ?_⟩
  rintro ⟨hx, hy⟩ N hn
  obtain ⟨D, hc, hd, hu⟩ := hx (fun x ↦ Sum.inl ⁻¹' N (Sum.inl x)) fun x ↦
    ⟨(hn _).1, (hn _).2.preimage continuous_inl⟩
  obtain ⟨E, hc', hd', hu'⟩ := hy (fun y ↦ Sum.inr ⁻¹' N (Sum.inr y)) fun y ↦
    ⟨(hn _).1, (hn _).2.preimage continuous_inr⟩
  have hL : IsClosed ((Sum.inl : X → X ⊕ Y) '' D) := IsClosedEmbedding.inl.isClosedMap _ hc
  have hR : IsClosed ((Sum.inr : Y → X ⊕ Y) '' E) := IsClosedEmbedding.inr.isClosedMap _ hc'
  refine ⟨_, hL.union hR, (hd.image IsEmbedding.inl.isInducing).union
    (hd'.image IsEmbedding.inr.isInducing) hL hR, eq_univ_of_forall ?_⟩
  rintro (x | y)
  · obtain ⟨z, hz, hm⟩ := mem_iUnion₂.mp (hu.symm ▸ mem_univ x)
    exact mem_iUnion₂.mpr ⟨Sum.inl z, .inl (mem_image_of_mem _ hz), hm⟩
  obtain ⟨z, hz, hm⟩ := mem_iUnion₂.mp (hu'.symm ▸ mem_univ y)
  exact mem_iUnion₂.mpr ⟨Sum.inr z, .inr (mem_image_of_mem _ hz), hm⟩

end TopologyByExample
