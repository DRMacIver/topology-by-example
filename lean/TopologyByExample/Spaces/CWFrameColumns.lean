/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-!
# The four directions determined by the quadratic evaluations

Three coordinate squares and the square of their weighted sum are
independent. The only squares of linear forms in their span come from the
same four directions. For a vector of integral coordinates the scalar
in the corresponding direction is integral as well.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWFrame

/-- Values of a linear functional with coefficients a, b and c on the
four classes. The third is the negative of the weighted sum of the others. -/
def values (a b c : ℚ) : Fin 4 → ℚ := ![a, b, -a - b - 2 * c, c]

/-- The combination of squares with the specified coefficients. -/
def quad (r : Fin 4 → ℚ) (a b c : ℚ) : ℚ :=
  ∑ j, r j * (values a b c j) ^ 2

/-- The four summands written in the three independent coordinates. -/
theorem quad_eq (r : Fin 4 → ℚ) (a b c : ℚ) :
    quad r a b c = r 0 * a ^ 2 + r 1 * b ^ 2 + r 2 * (-a - b - 2 * c) ^ 2 + r 3 * c ^ 2 := by
  simp [quad, Fin.sum_univ_succ, values, add_assoc]

/-- Evaluate at the coordinate vectors and their pairwise sums. -/
private theorem coefficients (x y z : ℚ) (r : Fin 4 → ℚ)
    (h : ∀ a b c : ℚ, (a * x + b * y + c * z) ^ 2 = quad r a b c) :
    r 0 = x ^ 2 - r 2 ∧ r 1 = y ^ 2 - r 2 ∧ r 3 = z ^ 2 - 4 * r 2 ∧
    x * y = r 2 ∧ x * z = 2 * r 2 ∧ y * z = 2 * r 2 := by
  simp only [quad_eq] at h
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · linear_combination -h 1 0 0
  · linear_combination -h 0 1 0
  · linear_combination -h 0 0 1
  · linear_combination (h 1 1 0 - h 1 0 0 - h 0 1 0) / 2
  · linear_combination (h 1 0 1 - h 1 0 0 - h 0 0 1) / 2
  · linear_combination (h 0 1 1 - h 0 1 0 - h 0 0 1) / 2

/-- The four quadratic evaluations are linearly independent. -/
theorem quad_zero {r : Fin 4 → ℚ} (h : ∀ a b c, quad r a b c = 0) : r = 0 := by
  obtain ⟨h₀, h₁, h₃, h₂, -, -⟩ := coefficients 0 0 0 r (by simp [h])
  have ht : r 2 = 0 := by simpa using h₂.symm
  funext j
  fin_cases j <;> simp [h₀, h₁, h₃, ht]

/-- Each column of a map preserving the evaluations is supported on at most
one of the four directions. Its degree-four entries are the corresponding squares. -/
theorem column (x y z : ℤ) (r : Fin 4 → ℚ)
    (h : ∀ a b c : ℚ, (a * x + b * y + c * z) ^ 2 = quad r a b c) :
    ∃ d : Fin 4 → ℤ, (∀ j k, d j ≠ 0 → d k ≠ 0 → j = k) ∧
      x = d 0 - d 2 ∧ y = d 1 - d 2 ∧ z = d 3 - 2 * d 2 ∧ ∀ j, r j = (d j : ℚ) ^ 2 := by
  obtain ⟨h₀, h₁, h₃, hxy, hxz, hyz⟩ := coefficients x y z r h
  by_cases ht : r 2 = 0
  · have p : x = 0 ∨ y = 0 := by simpa [ht] using hxy
    have q : x = 0 ∨ z = 0 := by simpa [ht] using hxz
    have u : y = 0 ∨ z = 0 := by simpa [ht] using hyz
    refine ⟨![x, y, 0, z], ?_, by simp, by simp, by simp, ?_⟩
    · intro j k
      fin_cases j <;> fin_cases k <;> simp <;> grind
    · intro j
      fin_cases j <;> simp [h₀, h₁, h₃, ht]
  · have hx : (x : ℚ) ≠ 0 := left_ne_zero_of_mul (hxy ▸ ht : (x : ℚ) * y ≠ 0)
    have hy : (y : ℚ) ≠ 0 := right_ne_zero_of_mul (hxy ▸ ht : (x : ℚ) * y ≠ 0)
    have hz : (z : ℚ) = 2 * x := by
      apply mul_left_cancel₀ hy
      linear_combination hyz - 2 * hxy
    have he : (y : ℚ) = x := by
      apply mul_left_cancel₀ hx
      linear_combination hxy - hxz / 2 + x / 2 * hz
    have hy' : y = x := by exact_mod_cast he
    have hz' : z = 2 * x := by exact_mod_cast hz
    have ht' : r 2 = (x : ℚ) ^ 2 := by rw [← hxy, he, sq]
    refine ⟨![0, 0, -x, 0], ?_, by simp, by simpa using hy', by simpa using hz', ?_⟩
    · intro j k
      fin_cases j <;> fin_cases k <;> simp
    · intro j
      fin_cases j <;> simp [h₀, h₁, h₃, ht', he, hz]
      ring

end TopologyByExample.CWFrame
