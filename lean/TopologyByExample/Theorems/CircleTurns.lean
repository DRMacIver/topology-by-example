/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableRootsOfUnity
public import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Topology.Algebra.Order.Archimedean
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination

/-!
# Full turns and roots of unity

Represent a direction on the unit circle by a real number of full
turns. Power maps multiply turns, and rational turns give a countable
dense set of roots of unity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Complex Metric Set
open scoped Real

namespace TopologyByExample

/-- Unit direction with angle measured in full turns. -/
noncomputable def unitDirection (t : ℝ) : ℂ := exp (2 * π * I * t)

/-- Full turns parametrise the unit circle. -/
theorem range_unitDirection : range unitDirection = sphere 0 1 := by
  rw [← Complex.range_exp_mul_I]
  ext z
  refine ⟨?_, ?_⟩
  · rintro ⟨t, rfl⟩
    refine ⟨2 * π * t, ?_⟩
    simp only [unitDirection, ofReal_mul, ofReal_ofNat]
    congr 1
    ring
  · rintro ⟨t, rfl⟩
    refine ⟨t / (2 * π), ?_⟩
    simp only [unitDirection, ofReal_div, ofReal_mul, ofReal_ofNat]
    congr 1
    have hp : (π : ℂ) ≠ 0 := ofReal_ne_zero.mpr Real.pi_ne_zero
    field_simp

/-- Powering corresponds to multiplying angles, modulo whole turns. -/
theorem unitDirection_pow_eq_iff {t u : ℝ} {d : ℕ} :
    unitDirection t ^ d = unitDirection u ↔ ∃ a : ℤ, (d : ℝ) * t = u + a := by
  rw [unitDirection, unitDirection, ← exp_natCast_mul, exp_eq_exp_iff_exists_int]
  constructor
  · rintro ⟨a, ha⟩
    refine ⟨a, ofReal_injective (mul_left_cancel₀ two_pi_I_ne_zero ?_)⟩
    push_cast
    linear_combination ha
  · rintro ⟨a, ha⟩
    refine ⟨a, ?_⟩
    have h := congrArg ofReal ha
    push_cast at h
    linear_combination 2 * π * I * h

/-- Every rational angle is a root of unity. -/
theorem isOfFinOrder_unitDirection_rat (q : ℚ) : IsOfFinOrder (unitDirection q) := by
  rw [isOfFinOrder_iff_pow_eq_one]
  have h : unitDirection 0 = 1 := by simp [unitDirection]
  refine ⟨q.den, q.den_pos, ?_⟩
  rw [← h, unitDirection_pow_eq_iff]
  refine ⟨q.num, ?_⟩
  rw [zero_add]
  exact_mod_cast Rat.den_mul_eq_num q

/-- The roots of unity are dense in the unit circle. -/
theorem closure_setOf_isOfFinOrder_complex :
    closure {z : ℂ | IsOfFinOrder z} = sphere 0 1 := by
  refine Subset.antisymm (closure_minimal ?_ isClosed_sphere) ?_
  · intro z hz
    obtain ⟨n, hn, he⟩ := IsOfFinOrder.exists_pow_eq_one hz
    rw [mem_sphere_zero_iff_norm]
    exact norm_eq_one_of_pow_eq_one he hn.ne'
  · rw [← range_unitDirection]
    have hc : Continuous unitDirection := by unfold unitDirection; fun_prop
    have hd : DenseRange (fun q : ℚ ↦ (q : ℝ)) := Rat.denseRange_cast
    rintro _ ⟨t, rfl⟩
    refine closure_mono ?_ (image_closure_subset_closure_image hc (mem_image_of_mem _ (hd t)))
    rintro _ ⟨_, ⟨q, rfl⟩, rfl⟩
    exact isOfFinOrder_unitDirection_rat q

end TopologyByExample
