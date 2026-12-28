/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import Mathlib.Tactic

/-!
# The dimension of the components of a compact space

A compact metrizable space has covering dimension at most `n` if each of its components has covering
dimension at most `n`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.OrbitZeros

/-- A compact space has covering dimension at most `n` if each finite open cover has refinements of
order `n` on some clopen neighbourhood of each point. -/
private theorem coveringDimLe_of_clopen {X : Type} [TopologicalSpace X] [CompactSpace X] {n : ℕ}
    (h : ∀ (k : ℕ) (U : Fin k → Set X), (∀ i, IsOpen (U i)) → ⋃ i, U i = univ → ∀ x, ∃ C ∈ 𝓝 x,
      IsClopen C ∧ ∃ (κ : Type) (_ : Finite κ) (V : κ → Set X),
        (∀ j, IsOpen (V j) ∧ ∃ i, V j ⊆ U i) ∧ (⋃ j, V j) = C ∧
          ∀ x : X, {j : κ | x ∈ V j}.ncard ≤ n + 1) :
    OpenProblems.CoveringDimLe n X := by
  refine Solutions.TbeOp1242.coveringDimLe_of_finite_refinement fun k U hU hc ↦ ?_
  have h1 : ∃ C, univ ⊆ C ∧ IsClopen C ∧ ∃ (κ : Type) (_ : Finite κ) (V : κ → Set X),
      (∀ j, IsOpen (V j) ∧ ∃ i, V j ⊆ U i) ∧ (⋃ j, V j) = C ∧
        ∀ x : X, {j : κ | x ∈ V j}.ncard ≤ n + 1 := by
    refine isCompact_univ.induction_on ?_ ?_ ?_ ?_
    · exact ⟨∅, Subset.rfl, isClopen_empty, Empty, inferInstance, fun j ↦ j.elim,
        fun j ↦ j.elim, iUnion_of_empty _, fun x ↦ by
          rw [show {j : Empty | x ∈ (fun j ↦ j.elim : Empty → Set X) j} = ∅ from
            Set.eq_empty_of_isEmpty _, ncard_empty]
          exact Nat.zero_le _⟩
    · exact fun s t hst ⟨C, h1, h2⟩ ↦ ⟨C, hst.trans h1, h2⟩
    · rintro s t ⟨C, h1, h2, κ, _, V, h3, h4, h5⟩ ⟨C', h1', h2', κ', _, V', h3', h4', h5'⟩
      refine ⟨C ∪ C', union_subset_union h1 h1', h2.union h2', κ ⊕ κ', inferInstance,
        Sum.elim V fun j ↦ V' j \ C, ?_, ?_, fun x ↦ ?_⟩
      · rintro (j | j)
        · exact h3 j
        · exact ⟨(h3' j).1.sdiff h2.isClosed, (h3' j).2.imp fun i hi ↦ sdiff_subset.trans hi⟩
      · rw [iUnion_sum]
        simp only [Sum.elim_inl, Sum.elim_inr]
        rw [h4, ← iUnion_sdiff, h4', union_sdiff_self]
      · by_cases hx : x ∈ C
        · have : {j | x ∈ (Sum.elim V fun j ↦ V' j \ C) j} = Sum.inl '' {j | x ∈ V j} := by
            ext (j | j) <;> simp [hx]
          rw [this, ncard_image_of_injective _ Sum.inl_injective]
          exact h5 x
        · have h6 (j : κ) : x ∉ V j := fun h6 ↦ hx (h4 ▸ mem_iUnion.2 ⟨j, h6⟩)
          have : {j | x ∈ (Sum.elim V fun j ↦ V' j \ C) j} = Sum.inr '' {j | x ∈ V' j} := by
            ext (j | j) <;> simp [hx, h6]
          rw [this, ncard_image_of_injective _ Sum.inr_injective]
          exact h5' x
    · intro x _
      obtain ⟨C, h1, h2⟩ := h k U hU hc x
      exact ⟨C, mem_nhdsWithin_of_mem_nhds h1, C, Subset.rfl, h2⟩
  obtain ⟨C, h1, -, κ, h2, V, h3, h4, h5⟩ := h1
  exact ⟨κ, h2, V, h3, h4.trans (univ_subset_iff.1 h1), h5⟩

/-- A component of a compact space has small clopen neighbourhoods. -/
private theorem exists_isClopen {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    {x : X} {O : Set X} (hO : IsOpen O) (hx : connectedComponent x ⊆ O) :
    ∃ E, IsClopen E ∧ x ∈ E ∧ E ⊆ O := by
  rw [connectedComponent_eq_iInter_isClopen] at hx
  obtain ⟨u, hu⟩ := hO.isClosed_compl.isCompact.elim_finite_subfamily_closed
    (fun s : {s : Set X // IsClopen s ∧ x ∈ s} ↦ s.val) (fun s ↦ s.property.1.isClosed)
    (disjoint_compl_left_iff_subset.2 hx)
  exact ⟨⋂ i ∈ u, i.val, isClopen_biInter_finset fun s _ ↦ s.property.1,
    mem_iInter₂.2 fun s _ ↦ s.property.2,
    disjoint_compl_left_iff_subset.1 hu⟩

/-- The dimension of a compact space is bounded by the dimensions of its components. -/
theorem coveringDimLe_of_components {X : Type} [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] {n : ℕ} (h : ∀ x : X, CoveringDimLe n (connectedComponent x)) :
    CoveringDimLe n X := by
  let := metrizableSpaceMetric X
  refine coveringDimLe_of_clopen fun k U hU hc x ↦ ?_
  let C : Set X := connectedComponent x
  have hC : IsClosed C := isClosed_connectedComponent
  have : CompactSpace C := isCompact_iff_compactSpace.1 hC.isCompact
  obtain ⟨m, V, hV, hVc, hVn⟩ := h x k (fun i ↦ Subtype.val ⁻¹' U i)
    (fun i ↦ (hU i).preimage continuous_subtypeVal) (by rw [← preimage_iUnion, hc, preimage_univ])
  choose hVo i hi using hV
  obtain ⟨v, hvc, hv, hvV⟩ := exists_iUnion_eq_closed_subset hVo (fun _ ↦ toFinite _) hVc
  let F (j : Fin m) : Set X := Subtype.val '' v j
  have hF (j : Fin m) : IsClosed (F j) := hC.isClosedEmbedding_subtypeVal.isClosedMap _ (hv j)
  have hFn (z : X) : {j | z ∈ F j}.ncard ≤ n + 1 := by
    by_cases hz : z ∈ C
    · refine (ncard_le_ncard ?_ (toFinite _)).trans (hVn ⟨z, hz⟩)
      rintro j ⟨y, hy, rfl⟩
      exact hvV j hy
    · rw [show {j | z ∈ F j} = ∅ from eq_empty_of_forall_notMem fun j ⟨y, _, hy⟩ ↦
        hz (hy ▸ y.property), ncard_empty]
      exact Nat.zero_le _
  have hO (z : X) : IsOpen (⋂ j : {j | z ∉ F j}, (F j)ᶜ) :=
    isOpen_iInter_of_finite fun j ↦ (hF j).isOpen_compl
  obtain ⟨ε, hε, hball⟩ := lebesgue_number_lemma_of_metric isCompact_univ hO fun z _ ↦
    mem_iUnion.2 ⟨z, mem_iInter.2 fun j ↦ j.property⟩
  have hthick (y : X) : {j | y ∈ Metric.thickening ε (F j)}.ncard ≤ n + 1 := by
    obtain ⟨z, hz⟩ := hball y (mem_univ y)
    refine (ncard_le_ncard (fun j hj ↦ ?_) (toFinite _)).trans (hFn z)
    obtain ⟨p, hp, hyp⟩ := Metric.mem_thickening_iff.1 hj
    by_contra hzj
    exact mem_iInter.1 (hz (Metric.mem_ball'.2 hyp)) ⟨j, hzj⟩ hp
  let W (j : Fin m) : Set X := Metric.thickening ε (F j) ∩ U (i j)
  have hW (j : Fin m) : IsOpen (W j) := Metric.isOpen_thickening.inter (hU _)
  obtain ⟨E, hE, hxE, hEW⟩ := exists_isClopen (isOpen_iUnion hW) (x := x) fun y hy ↦ by
    obtain ⟨j, hj⟩ := mem_iUnion.1 (hvc.symm.subset (mem_univ (⟨y, hy⟩ : C)))
    exact mem_iUnion.2 ⟨j, Metric.self_subset_thickening hε _ ⟨_, hj, rfl⟩, hi j (hvV j hj)⟩
  refine ⟨E, hE.isOpen.mem_nhds hxE, hE, Fin m, inferInstance, fun j ↦ W j ∩ E, fun j ↦
    ⟨(hW j).inter hE.isOpen, i j, inter_subset_left.trans inter_subset_right⟩, ?_, fun y ↦ ?_⟩
  · rw [← iUnion_inter, inter_eq_right.2 hEW]
  · refine (ncard_le_ncard ?_ (toFinite _)).trans (hthick y)
    rintro j ⟨⟨hj, -⟩, -⟩
    exact hj

end TopologyByExample.OpenProblems.Resolved.OrbitZeros
