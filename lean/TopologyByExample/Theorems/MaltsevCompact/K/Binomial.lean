/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Kernel
public import TopologyByExample.Theorems.MaltsevCompact.K.Polynomial
import Mathlib.Data.Nat.Choose.Sum

/-!
# A polynomial kernel on sequence inputs

Multiplication by the n-th power of the variable clears negative
powers in the n-th convolution kernel. The binomial expansion defines
the corresponding polynomial on sequences, including the transformation
law for character twists.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

namespace CircleMean

open MeasureTheory

open scoped ComplexConjugate

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℂ V]

theorem weight_formula (w : Circle) :
    (weight w : ℂ) = (w : ℂ) * ((w : ℂ)⁻¹ + 1) ^ 2 := by
  have e : conj (w : ℂ) = (w : ℂ)⁻¹ := w.coe_inv_eq_conj.symm
  rw [weight, Complex.ofReal_pow, ← Complex.mul_conj', map_add, map_one, e, add_comm 1
    ((w : ℂ)⁻¹), pow_two, ← mul_assoc, mul_add (w : ℂ),
     mul_inv_cancel₀ w.coe_ne_zero, mul_one]

/-- The input polynomial for a rotated kernel. -/
def mix (n : ℕ) (w : Circle) (u : ℕ → V) :=
  (w : ℂ) ^ n • ∑ i ∈ Finset.range (2 * n + 1),
    ((2 * n).choose i : ℂ) • ((w : ℂ)⁻¹ ^ i) • u i

theorem mix_add (n : ℕ) (w : Circle) (u v : ℕ → V) :
    mix n w (u+v) = mix n w u + mix n w v := by
  simp only [mix, Pi.add_apply, smul_add, Finset.sum_add_distrib]

theorem mix_smul (n : ℕ) (w : Circle) (c : ℂ) (u : ℕ → V) :
    mix n w (c • u) = c • mix n w u := by
  simp only [mix, Pi.smul_apply, smul_comm _ c, Finset.smul_sum]

theorem mix_cont (n : ℕ) : Continuous (fun p : Circle × (ℕ → V) ↦ mix n p.1 p.2) := by
  refine (continuous_fst.subtypeVal.pow n).smul (continuous_finsetSum _ fun i _ ↦ ?_)
  have hw : Continuous (fun p : Circle × (ℕ → V) ↦ (p.1 : ℂ)⁻¹) :=
    continuous_fst.subtypeVal.inv₀ fun p ↦ Circle.coe_ne_zero p.1
  exact continuous_const.smul ((hw.pow i).smul ((continuous_apply i).comp continuous_snd))

theorem mix_congr (n : ℕ) (w : Circle) (u v : ℕ → V) (e : ∀ i, i ≤ 2 * n → u i = v i) :
    mix n w u = mix n w v := by
  unfold mix
  refine congrArg (_ • ·) (Finset.sum_congr rfl fun i hi ↦ ?_)
  rw [e i (Nat.le_of_lt_succ (Finset.mem_range.mp hi))]

theorem mix_map (n : ℕ) (w : Circle) (u : ℕ → V) (A : V →L[ℂ] V) :
    A (mix n w u) = mix n w (fun i ↦ A (u i)) := by simp only [mix, map_smul, map_sum]

theorem mix_rotate (n : ℕ) (z w : Circle) (u : ℕ → V) :
    mix n (z*w) (fun i ↦ (z : ℂ)^i • u i) = (z : ℂ)^n • mix n w u := by
  unfold mix
  rw [Circle.coe_mul, mul_pow, mul_smul]
  refine congrArg (_ • ·) (congrArg (_ • ·) (Finset.sum_congr rfl fun i _ ↦ ?_))
  dsimp only
  rw [mul_inv_rev, mul_pow, mul_smul, inv_pow (z : ℂ), inv_smul_smul₀ (pow_ne_zero _ z.coe_ne_zero)]

theorem mix_constant (n : ℕ) (w : Circle) (v : V) :
    mix n w (fun _ ↦ v) = (weight w : ℂ)^n • v := by
  rw [weight_formula, mul_pow, mul_smul, ← pow_mul, add_pow, Finset.sum_smul]
  unfold mix
  refine congrArg (_ • ·) (Finset.sum_congr rfl fun i _ ↦ ?_)
  rw [one_pow, mul_one, mul_smul]
  exact smul_comm _ _ _

theorem mix_geometric (n : ℕ) (z w : Circle) (v : V) :
    mix n (z*w) (Poly.geom z v) = (z : ℂ)^n • (weight w : ℂ)^n • v := by
  rw [← mix_constant n w v]
  exact mix_rotate n z w (fun _ ↦ v)

end CircleMean

end TopologyByExample.MaltsevCompact.K
