/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.Rat
public import Mathlib.Data.Rat.Denumerable
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# A rational enumeration with large downward jumps

Interleave the nonintegral rationals with pairs n and −n−1. The
first two positions of each block allow a path to move past any
prescribed compact interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Jumps

/-- The nonintegral rationals. -/
abbrev Noninteger := {q : ℚ // ∀ z : ℤ, q ≠ z}

theorem halves (n : ℕ) : ∀ z : ℤ, (n : ℚ) + 1 / 2 ≠ z := by
  intro z he
  have ha : (n : ℚ) < z := by linarith
  have hb : (z : ℚ) < (n : ℚ) + 1 := by linarith
  have : (n : ℤ) < z := by exact_mod_cast ha
  have : z < (n : ℤ) + 1 := by exact_mod_cast hb
  omega

/-- Enumerate all nonintegral rationals between our prescribed pairs. -/
def rest : ℕ ≃ Noninteger := by
  let f (n : ℕ) : Noninteger := ⟨n + 1 / 2, halves n⟩
  have hf : Injective f := fun _ _ h ↦ Nat.cast_injective (R := ℚ)
    (add_right_cancel (congrArg Subtype.val h))
  have : Infinite Noninteger := Infinite.of_injective f hf
  exact nonempty_equiv_of_countable.some

/-- The consecutive pair at positions 3n and 3n+1 straddles a large interval. -/
def q (m : ℕ) : ℚ :=
  if m % 3 = 0 then (m / 3 : ℕ)
  else if m % 3 = 1 then -((m / 3 : ℕ) : ℚ) - 1
  else rest (m / 3)

theorem first (n : ℕ) : q (3 * n) = n := by
  simp only [q, show 3 * n % 3 = 0 by omega, ite_true, show 3 * n / 3 = n by omega]

theorem second (n : ℕ) : q (3 * n + 1) = -(n : ℚ) - 1 := by
  simp only [q, show (3 * n + 1) % 3 = 1 by omega, one_ne_zero, ite_false, ite_true,
    show (3 * n + 1) / 3 = n by omega]

theorem third (n : ℕ) : q (3 * n + 2) = rest n := by
  simp only [q, show (3 * n + 2) % 3 = 2 by omega, show 2 ≠ (0 : ℕ) by omega,
    show 2 ≠ (1 : ℕ) by omega, ite_false, show (3 * n + 2) / 3 = n by omega]

theorem onto : Surjective q := by
  intro r
  by_cases h : ∀ z : ℤ, r ≠ z
  · exact ⟨_, (third (rest.symm ⟨r, h⟩)).trans
      (congrArg Subtype.val (rest.apply_symm_apply ⟨r, h⟩))⟩
  push Not at h
  obtain ⟨z, rfl⟩ := h
  cases z with
  | ofNat n => exact ⟨3 * n, by simpa using first n⟩
  | negSucc n =>
    refine ⟨3 * n + 1, ?_⟩
    rw [second, Int.cast_negSucc]
    push_cast
    ring

end Jumps

end TopologyByExample.LineBridges
