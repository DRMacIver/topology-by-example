/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# Splitting integer charges into signed units

For every nonzero charge, use as many labels as its absolute value,
all with the sign of that charge.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.FixedPointIndex

theorem signed_units {ι : Type} [Finite ι] [DecidableEq ι] (v : ι → ℤ) :
    ∃ (κ : Type) (_ : Fintype κ) (target : κ → ι) (w : κ → ℤ),
      (∀ a, v (target a) ≠ 0) ∧ (∀ a, w a = 1 ∨ w a = -1) ∧
      ∀ i, (∑ a, if target a = i then w a else 0) = v i := by
  let := Fintype.ofFinite ι
  let κ := Σ i, Fin (v i).natAbs
  let w (a : κ) : ℤ := if 0 ≤ v a.1 then 1 else -1
  refine ⟨κ, inferInstance, Sigma.fst, w, ?_, ?_, ?_⟩
  · rintro ⟨i, a⟩
    change v i ≠ 0
    have := a.isLt
    omega
  · intro a
    unfold w
    split <;> simp
  intro i
  rw [Fintype.sum_sigma, Finset.sum_eq_single i]
  · change (∑ _ : Fin (v i).natAbs,
      if i = i then (if 0 ≤ v i then (1 : ℤ) else -1) else 0) = v i
    by_cases h : 0 ≤ v i <;> simp [h] <;> omega
  · intro j _ hj
    simp [hj]
  simp

end TopologyByExample.FixedPointIndex
