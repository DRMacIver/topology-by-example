/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinCrossPairs
public import TopologyByExample.Spaces.BernsteinCrossSlots

/-!
# Simultaneous splitting by incomparable rational subspaces

Use unconstrained pairs on the optional slots. A witness for a closed
relation has first coordinate in every subspace and second coordinate
in none of them. The optional slots separate the subspaces by inclusion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace

namespace TopologyByExample.BernsteinCross

open CDHBernstein BernsteinGroup Submodule

variable (V : Type) [AddCommGroup V] [Module ℚ V] [TopologicalSpace V]
  [PolishSpace V] [PerfectSpace V]

/-- Schedule every eligible relation at a mandatory stage, leaving
unconstrained pairs at the optional stages. -/
theorem schedule :
    ∃ R : Stage → Set (V × V), (∀ i, Splittable (R i)) ∧
      (∀ T : Set (V × V), IsClosed T → Splittable T →
        ∃ i, R (enumerate (.inl i)) = T) ∧
      ∀ p, R (enumerate (.inr p)) = univ := by
  classical
  have : Nonempty V := ⟨0⟩
  obtain ⟨K, _, hu, -⟩ := inside (V := V) isOpen_univ univ_nonempty
  have hV := closed_card isClosed_univ (fun h ↦ hu (h.mono (subset_univ K)))
  rw [Cardinal.mk_univ] at hV
  obtain ⟨F, hf⟩ := list_closed (V := V × V)
  let S : Slot → Set (V × V)
    | .inl i => if Splittable (F i).val then (F i).val else univ
    | .inr _ => univ
  have hs (s : Slot) : Splittable (S s) := by
    cases s with
    | inl i =>
      simp only [S]
      split
      · assumption
      exact splittable_univ hV
    | inr p => exact splittable_univ hV
  refine ⟨fun i ↦ S (enumerate.symm i), fun i ↦ hs _, ?_, fun p ↦ by simp [S]⟩
  intro T ht hm
  obtain ⟨i, hi⟩ := hf ⟨T, ht⟩
  exact ⟨i, by simp [S, hi, hm]⟩

/-- Every eligible closed relation has a single witness for the whole
antichain of rational subspaces. -/
theorem subspaces :
    ∃ H : Index → Submodule ℚ V,
      (∀ T : Set (V × V), IsClosed T → Splittable T →
        ∃ p ∈ T, ∀ A, p.1 ∈ H A ∧ p.2 ∉ H A) ∧
      ∀ A B, A ≠ B → ¬ H A ≤ H B := by
  obtain ⟨R, hr, hs, -⟩ := schedule V
  obtain ⟨x, y, h, hp⟩ := free_pairs R hr
  let H (A : Index) := span ℚ (x '' retained A)
  have hx (A : Index) (i : Stage) (hi : i ∈ retained A) : x i ∈ H A :=
    subset_span (mem_image_of_mem _ hi)
  have hy (A : Index) (i : Stage) : y i ∉ H A := by
    intro hm
    apply excluded h i
    exact span_mono ((image_subset_range x (retained A)).trans subset_union_right) hm
  refine ⟨H, ?_, fun A B hn hab ↦ ?_⟩
  · intro T ht hm
    obtain ⟨j, rfl⟩ := hs T ht hm
    let i := enumerate (.inl j)
    exact ⟨(x i, y i), hp i, fun A ↦ ⟨hx A i (mandatory j A), hy A i⟩⟩
  obtain ⟨i, hi, hi'⟩ := separates hn
  exact h.omit_first hi' (hab (hx A i hi))

end TopologyByExample.BernsteinCross
