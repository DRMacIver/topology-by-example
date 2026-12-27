/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.ComplexPlane
import all TopologyByExample.Theorems.Consolidated.ComplexPlane
import all TopologyByExample.Spaces.CWPowerPlane
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# The projective plane as the symmetric square of the line

Multiplication of projective binary linear forms is onto, by the
quadratic formula including a separate linear case. Evaluating the
product on the kernel of each factor identifies its unordered pair
of projective factors, including the case of a double root.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.ComplexPlane

open Projectivization

/-- The product of two linear forms up to common scalar. -/
public def quadratic : C(Line × Line, Plane) := ⟨multiply, continuous_multiply⟩

/-- The coefficients of a binary quadratic form obtained as a product. -/
public theorem quadratic_mk (v w : Fin 2 → ℂ) (hv : v ≠ 0) (hw : w ≠ 0) :
    ∃ h, quadratic (mk ℂ v hv, mk ℂ w hw) =
      mk ℂ ![v 0 * w 0, v 0 * w 1 + v 1 * w 0, v 1 * w 1] h :=
  ⟨coeffs_ne hv hw, multiply_mk v w hv hw⟩

private theorem factor (z : Fin 3 → ℂ) :
    ∃ v w : Fin 2 → ℂ, coeffs v w = z := by
  by_cases h : z 0 = 0
  · exact ⟨![0, 1], ![z 1, z 2], funext fun i ↦ by fin_cases i <;> simp [coeffs, h]⟩
  obtain ⟨d, hd⟩ := IsAlgClosed.exists_pow_nat_eq (z 1 ^ 2 - 4 * z 0 * z 2) zero_lt_two
  refine ⟨![1, (z 1 + d) / (2 * z 0)], ![z 0, (z 1 - d) / 2], funext fun i ↦ ?_⟩
  fin_cases i
  · exact one_mul _
  · change 1 * ((z 1 - d) / 2) + (z 1 + d) / (2 * z 0) * z 0 = z 1
    field_simp
    ring
  · change (z 1 + d) / (2 * z 0) * ((z 1 - d) / 2) = z 2
    field_simp
    linear_combination -hd

/-- Every point of the plane is represented by a product. -/
public theorem quadratic_surjective : Function.Surjective quadratic := by
  intro t
  induction t using Projectivization.ind with
  | h z hz =>
    obtain ⟨v, w, rfl⟩ := factor z
    have hv : v ≠ 0 := by
      rintro rfl
      exact hz (funext fun i ↦ by fin_cases i <;> simp [coeffs])
    have hw : w ≠ 0 := by
      rintro rfl
      exact hz (funext fun i ↦ by fin_cases i <;> simp [coeffs])
    exact ⟨(mk ℂ v hv, mk ℂ w hw), multiply_mk _ _ hv hw⟩

private def det (v w : Fin 2 → ℂ) : ℂ := v 0 * w 1 - v 1 * w 0

private theorem eq_of_det (x y : Line) (h : det x.rep y.rep = 0) : x = y := by
  unfold det at h
  suffices e : ∃ a : ℂ, a • y.rep = x.rep by
    simpa only [mk_rep] using
      (mk_eq_mk_iff' ℂ _ _ x.rep_ne_zero y.rep_ne_zero).mpr e
  by_cases hy : y.rep 0 = 0
  · have h' : y.rep 1 ≠ 0 := by
      intro hn
      exact y.rep_ne_zero (funext fun i ↦ by fin_cases i <;> first | exact hy | exact hn)
    have hx : x.rep 0 = 0 :=
      (mul_eq_zero.mp (by simpa only [hy, mul_zero, sub_zero] using h)).resolve_right h'
    exact ⟨x.rep 1 / y.rep 1, funext fun i ↦ by
      fin_cases i <;> simp [hy, hx, div_mul_cancel₀ _ h']⟩
  · refine ⟨x.rep 0 / y.rep 0, funext fun i ↦ ?_⟩
    fin_cases i
    · exact div_mul_cancel₀ _ hy
    · change x.rep 0 / y.rep 0 * y.rep 1 = x.rep 1
      rw [div_mul_eq_mul_div, div_eq_iff hy]
      exact sub_eq_zero.mp h

private def evaluate (z : Fin 3 → ℂ) (v : Fin 2 → ℂ) : ℂ :=
  z 0 * v 1 ^ 2 - z 1 * v 0 * v 1 + z 2 * v 0 ^ 2

private theorem evaluate_factor (v w x : Fin 2 → ℂ) :
    evaluate (coeffs v w) x = det x v * det x w := by
  simp [evaluate, coeffs, det]
  ring

private theorem evaluate_smul (c : ℂ) (z : Fin 3 → ℂ) (v : Fin 2 → ℂ) :
    evaluate (c • z) v = c * evaluate z v := by
  simp [evaluate]
  ring

private theorem factors_mem {a b x y : Line} (h : quadratic (a, b) = quadratic (x, y)) :
    a = x ∨ a = y := by
  obtain ⟨c, hc⟩ := (mk_eq_mk_iff' ℂ _ _
    (coeffs_ne x.rep_ne_zero y.rep_ne_zero) (coeffs_ne a.rep_ne_zero b.rep_ne_zero)).mp h.symm
  have he : evaluate (coeffs x.rep y.rep) a.rep = 0 := by
    rw [← hc, evaluate_smul, evaluate_factor, show det a.rep a.rep = 0 by unfold det; ring,
      zero_mul, mul_zero]
  rw [evaluate_factor] at he
  exact (mul_eq_zero.mp he).imp (eq_of_det _ _) (eq_of_det _ _)

/-- Multiplication identifies exactly the pairs interchanged by the swap. -/
public theorem quadratic_eq_iff (u v : Line × Line) :
    quadratic u = quadratic v ↔ u = v ∨ u = v.swap := by
  obtain ⟨a, b⟩ := u
  obtain ⟨x, y⟩ := v
  have hs (a b : Line) : quadratic (a, b) = quadratic (b, a) := CWPower.multiply_swap a b
  constructor
  · intro h
    have ha := factors_mem h
    have hb := factors_mem ((hs b a).trans h)
    have hx := factors_mem h.symm
    have hy := factors_mem ((hs y x).trans h.symm)
    simp only [Prod.swap_prod_mk, Prod.mk.injEq]
    grind
  · rintro (h | h)
    · exact congrArg quadratic h
    · exact (congrArg quadratic h).trans (hs y x)

end TopologyByExample.ComplexPlane
