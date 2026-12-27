/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin062
public import Mathlib.Topology.DiscreteSubset

/-!
# Greedy finite extensions of a family of centres

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.SparseCube

namespace Greedy

variable {X : Type*} (N : X → Set X)

/-- The open region assigned to a set of centres. -/
def covered (S : Set X) := ⋃ x ∈ S, N x

theorem mono : Monotone (covered N) := by
  intro A B h y hy
  obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.mp hy
  exact mem_iUnion₂.mpr ⟨x, h hx, hxy⟩

theorem opened [TopologicalSpace X] (ho : ∀ x, IsOpen (N x)) (D : Set X) : IsOpen (covered N D) :=
  isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦ ho x

/-- At each step cover the target if possible by adding finitely
many centres outside the region already covered. -/
theorem build (B : ℕ → Set X) :
    ∃ E : ℕ → Set X, Monotone E ∧ (∀ n, (E n).Finite) ∧
      (∀ n, E (n + 1) ⊆ E n ∪ (covered N (E n))ᶜ) ∧
      ∀ n (F : Set X), F.Finite → F ⊆ (covered N (E n))ᶜ →
        B n ⊆ covered N (E n ∪ F) → B n ⊆ covered N (E (n + 1)) := by
  classical
  have step (n : ℕ) (S : Set X) :
      ∃ A : Set X, A.Finite ∧ A ⊆ (covered N S)ᶜ ∧
        ∀ F : Set X, F.Finite → F ⊆ (covered N S)ᶜ →
          B n ⊆ covered N (S ∪ F) → B n ⊆ covered N (S ∪ A) := by
    by_cases h : ∃ F : Set X, F.Finite ∧ F ⊆ (covered N S)ᶜ ∧ B n ⊆ covered N (S ∪ F)
    · obtain ⟨F, hf, hs, hh⟩ := h
      exact ⟨F, hf, hs, fun _ _ _ _ ↦ hh⟩
    exact ⟨∅, finite_empty, empty_subset _, fun F hf hs hh ↦ (h ⟨F, hf, hs, hh⟩).elim⟩
  choose f hf hs ht using step
  let E : ℕ → Set X := Nat.rec ∅ (fun n S ↦ S ∪ f n S)
  refine ⟨E, monotone_nat_of_le_succ (fun n ↦ subset_union_left), ?_,
    fun n ↦ union_subset_union subset_rfl (hs n (E n)), fun n ↦ ht n (E n)⟩
  intro n
  induction n with
  | zero => exact finite_empty
  | succ n ih => exact ih.union (hf n (E n))

/-- Each region already covered meets the final set of centres
only in points selected up to that time. -/
theorem early {E : ℕ → Set X} (hm : Monotone E)
    (hs : ∀ n, E (n + 1) ⊆ E n ∪ (covered N (E n))ᶜ) (n : ℕ) :
    (⋃ i, E i) ∩ covered N (E n) ⊆ E n := by
  rintro x ⟨hx, hn⟩
  obtain ⟨m, hm'⟩ := mem_iUnion.mp hx
  induction m with
  | zero => exact hm (Nat.zero_le _) hm'
  | succ m ih =>
    by_cases h : m < n
    · exact hm (Nat.succ_le_of_lt h) hm'
    exact ih ((hs m hm').resolve_right (not_not_intro (mono N (hm (le_of_not_gt h)) hn)))

end Greedy

end TopologyByExample.SparseCube
