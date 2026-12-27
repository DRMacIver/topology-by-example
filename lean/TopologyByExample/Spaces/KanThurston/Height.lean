/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.OrderOfElement

/-!
# Numbering the orbits of an infinite-order translation

Choose a representative of each orbit. The signed exponent carrying
that representative to a given point is well defined by infinite order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.KanThurston

open Set

/-- Left multiplication by an element of infinite order admits a height
function increasing by one. -/
theorem exists_height {G : Type*} [Group G] {g : G} (hg : ¬ IsOfFinOrder g) :
    ∃ t : G → ℤ, ∀ x, t (g * x) = t x + 1 := by
  classical
  let O (x : G) := range fun n : ℤ ↦ g ^ n * x
  have orbit (x : G) : O (g * x) = O x := by
    apply Set.Subset.antisymm
    · rintro _ ⟨n, rfl⟩
      exact ⟨n + 1, by simp only [zpow_add, zpow_one, mul_assoc]⟩
    · rintro _ ⟨n, rfl⟩
      exact ⟨n - 1, by simp only [zpow_sub, zpow_one, mul_assoc, inv_mul_cancel_left]⟩
  let r (S : Set G) := if h : S.Nonempty then h.choose else 1
  have hr (x : G) : r (O x) ∈ O x := by
    have h : (O x).Nonempty := ⟨_, 0, rfl⟩
    unfold r
    rw [dite_eq_left h]
    exact h.choose_spec
  choose t ht using fun x ↦ show ∃ n : ℤ, g ^ n * x = r (O x) from hr x
  refine ⟨fun x ↦ -(t x), fun x ↦ ?_⟩
  have he : g ^ (t (g * x) + 1) * x = g ^ t x * x := by
    rw [zpow_add, zpow_one, mul_assoc, ht, ht, orbit]
  have h := injective_zpow_iff_not_isOfFinOrder.mpr hg (mul_right_cancel he)
  change -(t (g * x)) = -(t x) + 1
  omega

end TopologyByExample.KanThurston
