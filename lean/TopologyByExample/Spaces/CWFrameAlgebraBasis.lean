/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFrameVectors
public import TopologyByExample.Spaces.CWFrameColumns
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Choose

/-!
# From the four evaluations to a basis and a sparse integer matrix

Testing a relation on the degree-four classes gives a relation among four
independent quadratic forms. The classes therefore form a basis. Applying
the same tests to an image of a basis element gives a square of a linear
form, to which the calculation of a single column applies.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.CWFrame

variable {V W : Type} [AddCommGroup V] [Module ℚ V] [AddCommGroup W] [Module ℚ W]

private def test (e : V ≃ₗ[ℚ] (Fin 3 → ℚ)) (a b c : ℚ) : V →ₗ[ℚ] ℚ where
  toFun x := a * e x 0 + b * e x 1 + c * e x 2
  map_add' x y := by simp only [map_add, Pi.add_apply]; ring
  map_smul' r x := by
    simp only [map_smul, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]
    ring

private theorem test_values (e : V ≃ₗ[ℚ] (Fin 3 → ℚ)) (v : Fin 4 → V)
    (hv : ∀ i, e (v i) = vector i) (a b c : ℚ) (i : Fin 4) :
    test e a b c (v i) = values a b c i := by
  change a * e (v i) 0 + b * e (v i) 1 + c * e (v i) 2 = _
  rw [hv]
  fin_cases i <;> simp [vector, values]
  ring

private theorem independent (w : Fin 4 → W)
    (h : ∀ a b c, ∃ m : W →ₗ[ℚ] ℚ, ∀ r : Fin 4 → ℚ,
      m (∑ j, r j • w j) = 2 * quad r a b c) : LinearIndependent ℚ w := by
  apply Fintype.linearIndependent_iff.mpr
  intro r hr
  have hr' : r = 0 := by
    apply quad_zero
    intro a b c
    obtain ⟨m, hm⟩ := h a b c
    apply mul_left_cancel₀ (two_ne_zero : (2 : ℚ) ≠ 0)
    rw [← hm, hr, map_zero, mul_zero]
  exact fun i ↦ congrFun hr' i

/-- The four degree-four classes form a basis. In this basis the second map
has entries given by squaring each entry of the integer matrix for the first. -/
theorem basis_and_columns (e : V ≃ₗ[ℚ] (Fin 3 → ℚ)) (hd : Module.finrank ℚ W = 4)
    (A : V →ₗ[ℚ] V) (B : W →ₗ[ℚ] W) (v : Fin 4 → V) (w : Fin 4 → W)
    (hv : ∀ i, e (v i) = vector i)
    (hi : ∀ i j, ∃ z : ℤ, e (A (v i)) j = (z : ℚ))
    (he : ∀ l : V →ₗ[ℚ] ℚ, ∃ m : W →ₗ[ℚ] ℚ, (∀ i, m (w i) = 2 * l (v i) ^ 2) ∧
      (∀ i, m (B (w i)) = 2 * l (A (v i)) ^ 2)) :
    ∃ p : Module.Basis (Fin 4) ℚ W, (∀ i, p i = w i) ∧ ∃ D : Fin 4 → Fin 4 → ℤ,
      (∀ i j k, D j i ≠ 0 → D k i ≠ 0 → j = k) ∧
      (∀ i, e (A (v i)) = ![(D 0 i : ℚ) - D 2 i, (D 1 i : ℚ) - D 2 i,
        (D 3 i : ℚ) - 2 * D 2 i]) ∧
      (∀ i j, p.repr (B (p i)) j = (D j i : ℚ) ^ 2) := by
  have tests (a b c : ℚ) : ∃ m : W →ₗ[ℚ] ℚ,
      (∀ r : Fin 4 → ℚ, m (∑ j, r j • w j) = 2 * quad r a b c) ∧
      (∀ i, m (B (w i)) = 2 * (a * e (A (v i)) 0 + b * e (A (v i)) 1 +
        c * e (A (v i)) 2) ^ 2) := by
    obtain ⟨m, hm, hm'⟩ := he (test e a b c)
    refine ⟨m, fun r ↦ ?_, hm'⟩
    rw [map_sum, quad, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    rw [map_smul, smul_eq_mul, hm, test_values e v hv]
    ring
  have hw : LinearIndependent ℚ w := independent w fun a b c ↦ by
    obtain ⟨m, hm, -⟩ := tests a b c
    exact ⟨m, hm⟩
  let p := basisOfLinearIndependentOfCardEqFinrank hw (by rw [Fintype.card_fin, hd])
  have hp (i) : p i = w i := by simp [p]
  have each (i : Fin 4) : ∃ d : Fin 4 → ℤ,
      (∀ j k, d j ≠ 0 → d k ≠ 0 → j = k) ∧
      e (A (v i)) = ![(d 0 : ℚ) - d 2, (d 1 : ℚ) - d 2, (d 3 : ℚ) - 2 * d 2] ∧
      ∀ j, p.repr (B (p i)) j = (d j : ℚ) ^ 2 := by
    obtain ⟨x, hx⟩ := hi i 0
    obtain ⟨y, hy⟩ := hi i 1
    obtain ⟨z, hz⟩ := hi i 2
    let r : Fin 4 → ℚ := p.repr (B (p i))
    have hr : ∑ j, r j • w j = B (w i) := by
      simpa only [hp, r] using p.sum_repr (B (p i))
    have h (a b c : ℚ) : (a * x + b * y + c * z) ^ 2 = quad r a b c := by
      obtain ⟨m, hm, hm'⟩ := tests a b c
      apply mul_left_cancel₀ (two_ne_zero : (2 : ℚ) ≠ 0)
      rw [← hm, hr, hm', hx, hy, hz]
    obtain ⟨d, hs, dx, dy, dz, hd'⟩ := column x y z r h
    refine ⟨d, hs, ?_, hd'⟩
    funext j
    fin_cases j <;> simp [hx, hy, hz, dx, dy, dz]
  choose d hs ha hb using each
  exact ⟨p, hp, fun j i ↦ d i j, hs, ha, hb⟩

end TopologyByExample.CWFrame
