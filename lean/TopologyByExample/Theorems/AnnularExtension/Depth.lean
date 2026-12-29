/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Topology.Algebra.ConstMulAction
public import Mathlib.Order.Lattice.Nat
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Tactic.Linarith

/-!
# The first dilation reaching a prescribed annulus

Every nonzero point of the radius-six ball has a unique positive
iterate under dilation by three halves of norm at least six and less
than nine. Points already outside this ball require no dilation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Set

namespace TopologyByExample.FixedPointIndex.CollarFill

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {x : E} {n : ℕ}

/-- Expansion by three halves. -/
def dilate : E ≃ₜ E := Homeomorph.smulOfNeZero (3 / 2 : ℝ) (by norm_num)

theorem norm_dilate (x : E) : ‖dilate x‖ = 3 / 2 * ‖x‖ := by
  change ‖(3 / 2 : ℝ) • x‖ = _
  rw [norm_smul, Real.norm_eq_abs, abs_of_pos (by norm_num)]

theorem norm_dilate_iterate (x : E) (n : ℕ) :
    ‖dilate^[n] x‖ = (3 / 2) ^ n * ‖x‖ := by
  induction n with
  | zero => simp
  | succ n ih => rw [iterate_succ_apply', norm_dilate, ih, pow_succ', mul_assoc]

theorem dilate_mono (x : E) : Monotone fun n : ℕ ↦ ‖dilate^[n] x‖ := by
  apply monotone_nat_of_le_succ
  intro n
  rw [iterate_succ_apply', norm_dilate]
  linarith [norm_nonneg (dilate^[n] x)]

/-- The first iterate outside the open ball of radius six. -/
def depth (x : E) : ℕ := sInf {n | 6 ≤ ‖dilate^[n] x‖}

theorem depth_le (hx : 6 ≤ ‖dilate^[n] x‖) : depth x ≤ n := Nat.sInf_le hx

theorem depth_zero (hx : 6 ≤ ‖x‖) : depth x = 0 :=
  Nat.eq_zero_of_le_zero (depth_le hx)

theorem depth_lower (hx : x ≠ 0) : 6 ≤ ‖dilate^[depth x] x‖ := by
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (6 / ‖x‖) (show (1 : ℝ) < 3 / 2 by norm_num)
  have hn' : 6 ≤ ‖dilate^[n] x‖ := by
    rw [norm_dilate_iterate]
    exact ((div_lt_iff₀ (norm_pos_iff.mpr hx)).mp hn).le
  exact Nat.sInf_mem (s := {n | 6 ≤ ‖dilate^[n] x‖}) ⟨n, hn'⟩

theorem depth_upper (hd : 0 < depth x) : ‖dilate^[depth x] x‖ < 9 := by
  obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero hd.ne'
  have hl : ‖dilate^[m] x‖ < 6 :=
    lt_of_not_ge fun h ↦ Nat.not_succ_le_self m (hm ▸ depth_le h)
  rw [hm, iterate_succ_apply', norm_dilate]
  linarith

theorem depth_lt (hx : ‖x‖ < 10) : ‖dilate^[depth x] x‖ < 10 := by
  rcases (depth x).eq_zero_or_pos with hd | hd
  · rwa [hd, iterate_zero_apply]
  · exact (depth_upper hd).trans (by norm_num)

theorem depth_eq (hx : 6 ≤ ‖dilate^[n] x‖) (hx' : ‖dilate^[n] x‖ < 9) : depth x = n := by
  have hn : x ≠ 0 := by
    intro h
    rw [norm_dilate_iterate, h, norm_zero, mul_zero] at hx
    norm_num at hx
  apply (depth_le hx).antisymm
  by_contra! hlt
  have hl : ‖dilate^[(depth x).succ] x‖ < 9 :=
    (dilate_mono x (Nat.succ_le_of_lt hlt)).trans_lt hx'
  rw [iterate_succ_apply', norm_dilate] at hl
  linarith [depth_lower hn]

end TopologyByExample.FixedPointIndex.CollarFill
