/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Card.Arithmetic

/-!
# Uniform bounds on the size of finite unions

This file was written by Claude (Anthropic's AI model) and refactored by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing

/-- Bounds on the number of indices and on the size of each set give a product bound. -/
theorem encard_biUnion_le_mul {ι β : Type*} {T : Set ι} {a b : ℕ} (hT : T.encard ≤ a)
    {f : ι → Set β} (hf : ∀ x ∈ T, (f x).encard ≤ b) : (⋃ x ∈ T, f x).encard ≤ (a * b : ℕ) := by
  have hfin : T.Finite := Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top (ENat.natCast_ne_top _) hT)
  rw [hfin.encard_eq_coe_toFinset_card, Nat.cast_le] at hT
  have h1 : (⋃ x ∈ T, f x) = ⋃ x ∈ hfin.toFinset, f x := by simp
  rw [h1]
  refine (Finset.set_encard_biUnion_le _ _).trans ((Finset.sum_le_card_nsmul _ _ (b : ℕ∞)
    fun x hx ↦ hf x (hfin.mem_toFinset.mp hx)).trans ?_)
  rw [nsmul_eq_mul]
  exact_mod_cast Nat.mul_le_mul_right _ hT

end TopologyByExample.Forcing
