/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductCoverSummary
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Lindelöfness is determined on finite faces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Covers

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}

/-- A countable covering family. -/
def few {Y : Type} : Condition Y := fun {J} _ ↦ Countable J

theorem lift_lindelof (h : ∀ Q : Set I, Q.Finite → LindelofSpace (Face X Q)) :
    Liftable b few := by
  intro F W ho hz
  have := h F F.finite_toSet
  obtain ⟨S, hs, hc⟩ := isLindelof_univ.elim_countable_subcover W ho
    (fun z _ ↦ mem_iUnion.mpr ⟨z, hz z⟩)
  refine ⟨S, fun j ↦ W j, fun _ ↦ ho _, fun z ↦ ?_, fun j ↦ ⟨j, Subset.rfl⟩, hs.to_subtype⟩
  obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp (hc (mem_univ z))
  exact ⟨⟨i, hi⟩, hm⟩

theorem lindelof_iff [∀ i, T1Space (X i)] :
    LindelofSpace (Space b) ↔ ∀ Q : Set I, Q.Finite → LindelofSpace (Face X Q) := by
  refine ⟨fun _ _ hq ↦ (closed_fill b hq).LindelofSpace, fun h ↦ ?_⟩
  refine ⟨isLindelof_of_countable_subcover ?_⟩
  intro J V ho hc
  have hu : ⋃₀ range V = univ := by rw [sUnion_range]; exact eq_univ_of_univ_subset hc
  choose s hs using lift_step (lift_lindelof (b := b) h) (forall_mem_range.mpr ho) hu
  have hr : (refinement s).Countable := countable_iUnion fun n ↦ by
    have := level_countable s hs n ∅
    exact countable_range _
  choose f hf using fun v : refinement s ↦ show ∃ j, v.val ⊆ V j from by
    obtain ⟨_, ⟨j, rfl⟩, he⟩ := refinement_subset s _ v.property
    exact ⟨j, he⟩
  have := hr.to_subtype
  refine ⟨range f, countable_range _, fun x _ ↦ ?_⟩
  obtain ⟨v, hv, hx⟩ := mem_sUnion.mp ((refinement_cover s).symm ▸ mem_univ x)
  exact mem_iUnion₂.mpr ⟨_, mem_range_self (⟨v, hv⟩ : refinement s), hf ⟨v, hv⟩ hx⟩

end Covers

end TopologyByExample.WeakProduct
