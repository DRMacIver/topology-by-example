/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermSwaps

/-!
# Extending a finite permutation prescription

A finite restriction extends to a permutation supported on its domain
and range, moving only points moved by every member of its cylinder.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Equiv

variable {I : Type}

/-- Extend a finite restriction without moving anything outside its domain and range. -/
theorem extend (g : Perm I) (F : Finset I) :
    ∃ f : Perm I, (∀ x ∈ F, f x = g x) ∧ moved f ⊆ (F : Set I) ∪ g '' (F : Set I) := by
  classical
  induction F using Finset.induction_on with
  | empty => exact ⟨1, by simp, by simp⟩
  | @insert a F ha ih =>
    obtain ⟨f, hf, hs⟩ := ih
    refine ⟨swap (f a) (g a) * f, ?_, ?_⟩
    · intro x hx
      rcases Finset.mem_insert.mp hx with rfl | h
      · exact swap_apply_left _ _
      change swap (f a) (g a) (f x) = g x
      have hn : x ≠ a := fun he ↦ ha (he ▸ h)
      rw [swap_apply_of_ne_of_ne (f.injective.ne hn) (by rw [hf _ h]; exact g.injective.ne hn)]
      exact hf _ h
    have hsub : moved f ⊆ (↑(insert a F) : Set I) ∪ g '' (↑(insert a F) : Set I) := by
      rw [Finset.coe_insert]
      exact hs.trans (union_subset_union (subset_insert _ _) (image_mono (subset_insert _ _)))
    intro x hx
    rcases moved_mul _ _ hx with h | h
    · rcases eq_or_eq_of_swap_apply_ne_self h with rfl | rfl
      · by_cases he : f a = a
        · rw [he]
          exact Or.inl (Finset.mem_insert_self _ _)
        exact hsub (image_moved he)
      exact Or.inr ⟨a, Finset.mem_insert_self _ _, rfl⟩
    exact hsub h

/-- Inside a cylinder a permutation confined to its domain and range
has support contained in that of every other member. -/
theorem support_minimal {f g : Perm I} {F : Set I} (hf : moved f ⊆ F ∪ f '' F)
    (hg : ∀ x ∈ F, g x = f x) : moved f ⊆ moved g := by
  intro x hx he
  rcases hf hx with h | ⟨y, hy, rfl⟩
  · exact hx ((hg x h).symm.trans he)
  have hfix : y = f y := g.injective ((hg y hy).trans he.symm)
  exact hx (congrArg f hfix.symm)

end TopologyByExample.PointwisePerm
