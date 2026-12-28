/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductLevelBounds

/-!
# Assembling the refinements on all levels

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Covers

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}
variable {U : Set (Set (Space b))} {F : Finset I}

theorem closed_fill [∀ i, T1Space (X i)] (b : ∀ i, X i) {Q : Set I} (hq : Q.Finite) :
    IsClosedEmbedding (fill b hq) := by
  constructor
  · apply IsEmbedding.of_comp (continuous_fill b hq) (continuous_project Q)
    have h : project Q ∘ fill b hq = id := by
      funext z i
      exact fill_in hq z i.property
    rw [h]
    exact IsEmbedding.id
  have h : range (fill b hq) = ⋂ i ∈ Qᶜ, {x : Space b | x.val i = b i} := by
    ext x
    refine ⟨?_, fun hx ↦ ⟨project Q x, Subtype.ext ?_⟩⟩
    · rintro ⟨z, rfl⟩
      exact mem_iInter₂.mpr fun i hi ↦ fill_out hq z hi
    funext i
    by_cases hi : i ∈ Q
    · exact fill_in hq _ hi
    exact (fill_out hq _ hi).trans (mem_iInter₂.mp hx i hi).symm
  rw [h]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
    isClosed_singleton.preimage (continuous_coord i)

theorem face_cover {Y : Type} (W : Y → Set Y) (h : ∀ z, z ∈ W z) :
    ⋃₀ range W = univ := by
  rw [sUnion_range]
  exact eq_univ_of_forall fun z ↦ mem_iUnion.mpr ⟨z, h z⟩

variable (s : ∀ F, Step b U F)

/-- The full refinement uses all levels, starting at the empty set of indices. -/
def refinement : Set (Set (Space b)) := ⋃ n, range (level s n ∅).sets

theorem refinement_open (ho : ∀ u ∈ U, IsOpen u) : ∀ v ∈ refinement s, IsOpen v := by
  intro v hv
  obtain ⟨n, i, rfl⟩ := mem_iUnion.mp hv
  exact level_open s ho n ∅ i

theorem refinement_cover : ⋃₀ refinement s = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨n, i, hx⟩ := level_covers s x ∅
  exact mem_sUnion.mpr ⟨_, mem_iUnion.mpr ⟨n, i, rfl⟩, hx⟩

theorem refinement_subset : ∀ v ∈ refinement s, ∃ u ∈ U, v ⊆ u := by
  intro v hv
  obtain ⟨n, i, rfl⟩ := mem_iUnion.mp hv
  exact level_refines s n ∅ i

end Covers

end TopologyByExample.WeakProduct
