/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UltrafilterRows.Supports
public import TopologyByExample.Theorems.Disconnectedness

/-!
# Well-founded arrays give scattered row topologies

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterRows

noncomputable section

variable {X : Type*} {f : X → ℕ × ℕ → X}

/-- A minimal point of the closure is isolated in that closure. -/
theorem Earlier.scattered (hw : Earlier f) : ScatteredSpace (Space f) := by
  refine scatteredSpace_iff_exists_isolated.mpr fun A ha ↦ ?_
  have hw' : WellFounded (fun y x : Space f ↦ y ≠ x ∧ ∃ p, f x p = y) := hw
  obtain ⟨x, hx, hm⟩ := hw'.has_min (closure A) (ha.mono subset_closure)
  let U : Set (Space f) := (closure A)ᶜ ∪ {x}
  have ho : IsOpen U := by
    refine (open_iff f U).mpr fun y hy i ↦ ?_
    rcases hy with hy | he
    · exact ((open_iff f _).mp isClosed_closure.isOpen_compl y hy i).mono
        fun _ h ↦ Or.inl h
    change y = x at he
    subst y
    refine Eventually.of_forall fun n ↦ ?_
    by_cases h : f x (i, n) = x
    · exact Or.inr h
    exact Or.inl fun hc ↦ hm _ hc ⟨h, _, rfl⟩
  have hu : x ∈ U := Or.inr rfl
  have hs : U ∩ A ⊆ {x} := fun _ h ↦ h.1.resolve_left (not_not.mpr (subset_closure h.2))
  obtain ⟨y, hy⟩ := mem_closure_iff.mp hx U ho hu
  have he : y = x := hs hy
  exact ⟨x, he ▸ hy.2, U, ho.mem_nhds hu, hs⟩

end

end TopologyByExample.UltrafilterRows
