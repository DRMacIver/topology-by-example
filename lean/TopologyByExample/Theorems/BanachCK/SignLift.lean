/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Bessel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Bounded functions with prescribed Rademacher coefficients

For a finitely supported vector `a` of sufficiently small Euclidean norm,
use the imaginary part of the product of the functions `1 + i aⱼ rⱼ`.
The real and imaginary parts are tracked directly. The bound on their
squared magnitude follows by adding one factor at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BanachCK.RademacherSystem

variable {ι K : Type*} [TopologicalSpace K] [CompactSpace K]
  (R : RademacherSystem ι K)

private lemma two_squares {u v b r t : ℝ} (hr : |r| ≤ 1)
    (h : u ^ 2 + v ^ 2 ≤ 1 + 2 * t) (ht : t ≤ 1 / 2) :
    (u - b * (r * v)) ^ 2 + (v + b * (r * u)) ^ 2 ≤ 1 + 2 * (b ^ 2 + t) := by
  have hr' : r ^ 2 ≤ 1 := by
    simpa only [sq_abs, one_pow] using pow_le_pow_left₀ (abs_nonneg r) hr 2
  have hm : r ^ 2 * (u ^ 2 + v ^ 2) ≤ 2 := by
    exact (mul_le_of_le_one_left (by positivity) hr').trans (by linarith)
  calc
    _ = u ^ 2 + v ^ 2 + b ^ 2 * (r ^ 2 * (u ^ 2 + v ^ 2)) := by ring
    _ ≤ 1 + 2 * t + b ^ 2 * 2 := add_le_add h (mul_le_mul_of_nonneg_left hm (sq_nonneg _))
    _ = _ := by ring

private lemma coeff_mul_of_ne {i j : ι} (h : j ≠ i) {f : C(K, ℝ)}
    (hf : DependsOff R.r i f) : R.coeff j (R.r i * f) = 0 := by
  change R.mean (R.r j * (R.r i * f)) = 0
  rw [mul_left_comm]
  apply R.centered
  intro x y he
  exact congrArg₂ (· * ·) (he j h) (hf x y he)

private lemma exists_parts (a : ι → ℝ) (s : Finset ι)
    (hs : ∑ j ∈ s, a j ^ 2 ≤ 1 / 2) :
    ∃ u v : C(K, ℝ), R.mean u = 1 ∧
      (∀ j ∉ s, DependsOff R.r j u ∧ DependsOff R.r j v) ∧
      (∀ j ∈ s, R.coeff j v = a j) ∧
      ∀ x, u x ^ 2 + v x ^ 2 ≤ 1 + 2 * ∑ j ∈ s, a j ^ 2 := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    exact ⟨1, 0, R.one, fun _ _ ↦ ⟨fun _ _ _ ↦ rfl, fun _ _ _ ↦ rfl⟩,
      by simp, fun x ↦ by simp⟩
  | @insert i s hi ih =>
    rw [Finset.sum_insert hi] at hs
    have ht : ∑ j ∈ s, a j ^ 2 ≤ 1 / 2 :=
      (le_add_of_nonneg_left (sq_nonneg _)).trans hs
    obtain ⟨u, v, hu, huv, hv, hb⟩ := ih ht
    obtain ⟨hui, hvi⟩ := huv i hi
    refine ⟨u - a i • (R.r i * v), v + a i • (R.r i * u), ?_, ?_, ?_, ?_⟩
    · rw [map_sub, map_smul, hu, R.centered i v hvi, smul_zero, sub_zero]
    · intro j hj
      obtain ⟨hji, hjs⟩ := not_or.mp (mt Finset.mem_insert.mpr hj)
      obtain ⟨huj, hvj⟩ := huv j hjs
      constructor <;> intro x y he <;>
        simp only [ContinuousMap.sub_apply, ContinuousMap.add_apply, ContinuousMap.smul_apply,
          ContinuousMap.mul_apply, huj x y he, hvj x y he, he i (Ne.symm hji)]
    · intro j hj
      rw [map_add, map_smul]
      by_cases hji : j = i
      · subst j
        have hz : R.coeff i v = 0 := R.centered i v hvi
        have ho : R.coeff i (R.r i * u) = 1 := (R.mean_mul_twice i u).trans hu
        rw [hz, ho, zero_add, smul_eq_mul, mul_one]
      rw [R.coeff_mul_of_ne hji hui, smul_zero, add_zero]
      exact hv j ((Finset.mem_insert.mp hj).resolve_left hji)
    · intro x
      rw [Finset.sum_insert hi]
      exact two_squares (R.bound i x) (hb x) ht

/-- Exact lifts for finite coordinate vectors, with uniform norm control.
The prescribed vector need only have squared norm at most one half. -/
theorem exists_lift_small (s : Finset ι) (a : ι → ℝ)
    (hs : ∑ j ∈ s, a j ^ 2 ≤ 1 / 2) :
    ∃ f : C(K, ℝ), ‖f‖ ≤ 2 ∧ (∀ i ∈ s, R.coeff i f = a i) ∧
      ∀ i ∉ s, R.coeff i f = 0 := by
  obtain ⟨u, v, -, h, hv, hb⟩ := R.exists_parts a s hs
  refine ⟨v, (ContinuousMap.norm_le _ (by norm_num : (0 : ℝ) ≤ 2)).mpr fun x ↦ ?_, hv,
    fun i hi ↦ R.centered i v (h i hi).2⟩
  rw [Real.norm_eq_abs]
  refine le_of_sq_le_sq ?_ (by norm_num)
  rw [sq_abs]
  linarith only [sq_nonneg (u x), hb x, hs]

end TopologyByExample.BanachCK.RademacherSystem
