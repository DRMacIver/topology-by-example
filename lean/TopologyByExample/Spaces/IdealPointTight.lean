/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointClosure
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Lindelöfness of the ideal gives countable tightness

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IdealPoint

namespace System

variable {D : Type} (I : System D)

/-- A positive set contains a countable positive subset when the ideal,
as a space of characteristic functions, is Lindelöf. -/
theorem countable_positive (hl : LindelofSpace I.bits) {A : Set D} (h : ¬ I.Small A) :
    ∃ B ⊆ A, B.Countable ∧ ¬ I.Small B := by
  let F := (fun d : D ↦ ({d} : Set D)) '' A
  have hf : ∀ T ∈ F, T.Finite := by
    rintro _ ⟨d, _, rfl⟩
    exact finite_singleton _
  obtain ⟨C, hc, he⟩ := I.avoidance hl F hf
  refine ⟨A ∩ C, inter_subset_left, hc.mono inter_subset_right, fun ha ↦ ?_⟩
  apply h
  refine I.mono ?_ ha
  intro d hd
  refine ⟨hd, ?_⟩
  by_contra hn
  obtain ⟨_, ⟨i, hi, rfl⟩, hu, hv⟩ := he {d} (mem_image_of_mem _ hd)
    (disjoint_singleton_left.mpr hn) _ ha
  exact disjoint_singleton_left.mp hv ⟨hi, singleton_subset_iff.mp hu⟩

theorem tight (hl : LindelofSpace I.bits) : CountablyTightSpace I.Domain := by
  refine ⟨fun A x hx ↦ ?_⟩
  by_cases h : x ∈ A
  · exact ⟨{x}, singleton_subset_iff.mpr h, countable_singleton _,
      subset_closure (mem_singleton _)⟩
  cases x with
  | some d =>
    obtain ⟨y, (rfl : y = I.point d), hy⟩ :=
      mem_closure_iff.mp hx _ (I.isOpen_point d) rfl
    exact (h hy).elim
  | none =>
    let S := I.point ⁻¹' A
    have he : I.point '' S = A := by
      refine Subset.antisymm (image_preimage_subset _ _) ?_
      rintro (_ | d) hd
      · exact (h hd).elim
      exact ⟨d, hd, rfl⟩
    obtain ⟨B, hb, hc, ht⟩ := I.countable_positive hl
      (I.accumulates.mp (he.symm ▸ hx : I.star ∈ closure (I.point '' S)))
    exact ⟨I.point '' B, image_subset_iff.mpr hb, hc.image _, I.accumulates.mpr ht⟩

end System

end TopologyByExample.IdealPoint
