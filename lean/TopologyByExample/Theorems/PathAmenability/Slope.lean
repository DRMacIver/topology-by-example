/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathAmenability.Operators
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Module
import Mathlib.Tactic.Ring

/-!
# Interpolation between an orthogonal matrix and the identity

Interchange the coefficients of a linear combination of a vector and its isometric image.
The resulting combination has the same norm. Near the identity, the original combination
is invertible, so the exchange determines another orthogonal operator.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Function Set Topology

namespace TopologyByExample.PathAmenability

noncomputable section

variable {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-- The linear combination `(1+t)x + (1-t)Tx`. -/
def slope (T : E →L[ℝ] E) (t : ℝ) : E →ₗ[ℝ] E :=
  (1 + t) • LinearMap.id + (1 - t) • T.toLinearMap

omit [FiniteDimensional ℝ E] in
theorem slope_apply (T : E →L[ℝ] E) (t : ℝ) (x : E) :
    slope T t x = (1 + t) • x + (1 - t) • T x := rfl

omit [FiniteDimensional ℝ E] in
theorem slope_norm_eq (T : E →L[ℝ] E) (hT : ∀ x, ‖T x‖ = ‖x‖) (t : ℝ) (x : E) :
    ‖slope T (-t) x‖ = ‖slope T t x‖ := by
  apply (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
  simp only [slope_apply, ← sub_eq_add_neg, sub_neg_eq_add, norm_add_sq_real,
    real_inner_smul_left, real_inner_smul_right, norm_smul, hT]
  ring

omit [FiniteDimensional ℝ E] in
theorem slope_diff (T : E →L[ℝ] E) (s t : ℝ) (x : E) :
    ‖slope T s x - slope T t x‖ = |s - t| * ‖T x - x‖ := by
  have h : slope T s x - slope T t x = (t - s) • (T x - x) := by
    rw [slope_apply, slope_apply]
    module
  rw [h, norm_smul, Real.norm_eq_abs, abs_sub_comm]

namespace Model

variable {K : Type} [Group K] [MetricSpace K] (P : Model K E) {g : K}

omit [FiniteDimensional ℝ E] in
theorem displacement (g : K) (x : E) : ‖P.op g x - x‖ ≤ dist g 1 * ‖x‖ := by
  have h := (P.dist_le (a := g) (b := 1) dist_nonneg).mp le_rfl x
  rwa [P.one] at h

omit [FiniteDimensional ℝ E] in
theorem slope_lower (hg : dist g 1 ≤ 1) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) (x : E) :
    ‖x‖ ≤ ‖slope (P.op g) t x‖ := by
  have he : slope (P.op g) t x = (2 : ℝ) • x + (1 - t) • (P.op g x - x) := by
    rw [slope_apply]
    module
  have hdiff : ‖P.op g x - x‖ ≤ ‖x‖ :=
    (P.displacement _ _).trans (mul_le_of_le_one_left (norm_nonneg _) hg)
  have hsmul : ‖(1 - t) • (P.op g x - x)‖ ≤ ‖x‖ := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (sub_nonneg.mpr ht.2)]
    exact (mul_le_of_le_one_left (norm_nonneg _) (sub_le_self _ ht.1)).trans hdiff
  have h := norm_sub_le (slope (P.op g) t x) ((1 - t) • (P.op g x - x))
  rw [he, add_sub_cancel_right, norm_smul, Real.norm_eq_abs,
    abs_of_pos (by norm_num : (0 : ℝ) < 2)] at h
  rw [he]
  linarith

theorem slope_bijective (hg : dist g 1 ≤ 1) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    Bijective (slope (P.op g) t) := by
  have hi : Injective (slope (P.op g) t) := by
    intro x y hxy
    have h := P.slope_lower hg ht (x - y)
    rw [map_sub, hxy, sub_self, norm_zero] at h
    exact sub_eq_zero.mp (norm_eq_zero.mp (h.antisymm (norm_nonneg _)))
  exact ⟨hi, LinearMap.surjective_of_injective hi⟩

/-- Interchange the coefficients by an element of the group. -/
theorem exchange (hg : dist g 1 ≤ 1) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    ∃ a : K, ∀ x, P.op a (slope (P.op g) t x) = slope (P.op g) (-t) x := by
  let e := LinearEquiv.ofBijective _ (P.slope_bijective hg ht)
  let F := (slope (P.op g) (-t)).comp e.symm.toLinearMap
  have h (x : E) : ‖F x‖ = ‖x‖ := by
    obtain ⟨y, rfl⟩ := e.surjective x
    change ‖slope (P.op g) (-t) (e.symm (e y))‖ = _
    rw [e.symm_apply_apply]
    exact slope_norm_eq _ (P.orth _) _ _
  obtain ⟨a, ha⟩ := P.onto F.toContinuousLinearMap h
  refine ⟨a, fun x ↦ ?_⟩
  rw [ha]
  exact congrArg (slope (P.op g) (-t)) (e.symm_apply_apply x)

end Model

end

end TopologyByExample.PathAmenability
