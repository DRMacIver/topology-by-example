/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlowUp.BlowSpace
public import Mathlib.RingTheory.Polynomial.Basic

/-!
# Multiplication in bounded degree over the complex numbers

Identify each coefficient vector with a polynomial. Multiplication is
continuous in the coefficients and never kills a pair of nonzero
vectors. Multiplication by a monomial prepends zeros.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BlowUp.CP

open Polynomial

variable {m n : ℕ}

/-- The polynomial represented by a coefficient vector. -/
def encode (n : ℕ) : E (n + 1) →ₗ[ℂ] ℂ[X] :=
  (degreeLT ℂ (n + 1)).subtype.comp (degreeLTEquiv ℂ (n + 1)).symm.toLinearMap

private theorem encode_le (v : E (n + 1)) : (encode n v).degree ≤ n := by
  have h : encode n v ∈ degreeLT ℂ (n + 1) := ((degreeLTEquiv ℂ (n + 1)).symm v).property
  rwa [degreeLT_succ_eq_degreeLE, mem_degreeLE] at h

theorem coeff_encode (v : E (n + 1)) (i : Fin (n + 1)) :
    (encode n v).coeff i = v i :=
  congrFun ((degreeLTEquiv ℂ (n + 1)).apply_symm_apply v) i

theorem encode_ne_zero {v : E (n + 1)} (hv : v ≠ 0) : encode n v ≠ 0 := by
  intro h
  exact hv (funext fun i ↦ by rw [← coeff_encode v i, h, coeff_zero]; rfl)

private theorem encode_coeff (p : ℂ[X]) (h : p.degree ≤ n) :
    encode n (fun i ↦ p.coeff i) = p := by
  have hp : p ∈ degreeLT ℂ (n + 1) := by
    rwa [degreeLT_succ_eq_degreeLE, mem_degreeLE]
  exact congrArg Subtype.val ((degreeLTEquiv ℂ (n + 1)).symm_apply_apply ⟨p, hp⟩)

/-- The vector representing the product. -/
def convolution (v : E (m + 1)) (w : E (n + 1)) : E (m + n + 1) :=
  fun i ↦ (encode m v * encode n w).coeff i

theorem encode_convolution (v : E (m + 1)) (w : E (n + 1)) :
    encode (m + n) (convolution v w) = encode m v * encode n w := by
  apply encode_coeff
  exact degree_mul_le _ _ |>.trans (add_le_add (encode_le v) (encode_le w))

theorem convolution_ne {v : E (m + 1)} {w : E (n + 1)} (hv : v ≠ 0) (hw : w ≠ 0) :
    convolution v w ≠ 0 := by
  intro h
  have he := encode_convolution v w
  rw [h, map_zero] at he
  exact mul_ne_zero (encode_ne_zero hv) (encode_ne_zero hw) he.symm

theorem convolution_smul (v : E (m + 1)) (w : E (n + 1)) (a b : ℂ) :
    convolution (a • v) (b • w) = (a * b) • convolution v w := by
  funext i
  simp only [convolution, map_smul, smul_mul_assoc, mul_smul_comm, smul_smul,
    AddMonoidAlgebra.coeff_smul_apply, Pi.smul_apply, mul_comm b a]

theorem continuous_convolution :
    Continuous (fun p : E (m + 1) × E (n + 1) ↦ convolution p.1 p.2) := by
  have h (k j : ℕ) : Continuous (fun v ↦ (encode k v).coeff j) :=
    ((lcoeff ℂ j).comp (encode k)).continuous_of_finiteDimensional
  apply continuous_pi
  intro i
  simp only [convolution, coeff_mul]
  exact continuous_finsetSum _ fun j _ ↦
    ((h m j.1).comp continuous_fst).mul ((h n j.2).comp continuous_snd)

/-- The monomial of highest allowed degree. -/
def last (n : ℕ) : E (n + 1) := fun i ↦ ((X : ℂ[X]) ^ n).coeff i

theorem encode_last (n : ℕ) : encode n (last n) = X ^ n := encode_coeff _ (degree_X_pow_le _)

theorem last_ne (n : ℕ) : last n ≠ 0 := by
  intro h
  have he := encode_last n
  rw [h, map_zero] at he
  exact pow_ne_zero _ X_ne_zero he.symm

theorem convolution_last_zero (v : E (m + 1)) : convolution v (last 0) = v := by
  funext i
  simp only [convolution, encode_last, pow_zero, mul_one, coeff_encode]

theorem convolution_last_succ (v : E (m + 1)) (n : ℕ) :
    convolution v (last (n + 1)) = vec 0 (convolution v (last n)) := by
  funext i
  cases i using Fin.cases with
  | zero => simp [convolution, encode_last, pow_succ, ← mul_assoc]
  | succ i => simp [convolution, encode_last, pow_succ, ← mul_assoc]

end TopologyByExample.BlowUp.CP
