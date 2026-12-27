/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.Forcing.Cichon.Alephs.Indices
public import TopologyByExample.Forcing.Cichon.Thinning.Jump

/-!
# Preparing finite aleph targets before a collapse

An index of 1 calls for ℵ₁. For larger indices, start counting
successors above the old continuum. For the continuum itself the
first index will come from collapsing the old continuum to ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Cichon

universe u

open Cardinal Order Thinning

namespace Indices

/-- The successive regular levels, with 0 unused. -/
def level : ℕ → Cardinal.{u}
  | 0 => ℵ₁
  | 1 => ℵ₁
  | n + 2 => succ^[n + 1] 𝔠

theorem le_iterate (n : ℕ) : (𝔠 : Cardinal.{u}) ≤ succ^[n] 𝔠 := by
  induction n with
  | zero => exact le_rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    exact ih.trans (le_succ _)

theorem above (n : ℕ) : (𝔠 : Cardinal.{u}) < level (n + 2) := by
  rw [level, Function.iterate_succ_apply']
  exact (le_iterate n).trans_lt (lt_succ _)

theorem mono_level : Monotone level.{u} := by
  apply monotone_nat_of_le_succ
  rintro (_ | _ | n)
  · exact le_rfl
  · exact aleph_one_le_continuum.trans (above 0).le
  · rw [level, level]
    conv_rhs => rw [Function.iterate_succ_apply']
    exact le_succ _

theorem uncountable (n : ℕ) : ℵ₀ < level.{u} n := by
  refine lt_of_lt_of_le ?_ (mono_level (Nat.zero_le n))
  rw [level, ← succ_aleph0]
  exact lt_succ _

theorem regular (n : ℕ) : (level.{u} n).IsRegular := by
  match n with
  | 0 | 1 => exact isRegular_aleph_one
  | k + 2 =>
    rw [level, Function.iterate_succ_apply']
    exact isRegular_succ (aleph0_le_continuum.trans (le_iterate k))

theorem saturated (n : ℕ) :
    (succ^[n] (𝔠 : Cardinal.{u})) ^ ℵ₀ ≤ succ^[n] 𝔠 := by
  induction n with
  | zero =>
    rw [Function.iterate_zero_apply, ← two_power_aleph0, ← Cardinal.power_mul, mul_eq_self le_rfl]
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    have hu := aleph0_le_continuum.trans (le_iterate n)
    exact succ_power_bound hu hu ih

theorem power (n : ℕ) : max 𝔠 (level.{u} n) ^ ℵ₀ = max 𝔠 (level n) := by
  refine le_antisymm ?_ (self_le_power _ one_lt_aleph0.le)
  match n with
  | 0 | 1 =>
    rw [level, max_eq_left aleph_one_le_continuum]
    exact saturated 0
  | k + 2 =>
    rw [max_eq_right (above k).le]
    exact saturated (k + 1)

end Indices

end TopologyByExample.Forcing.Cichon
