/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ApproximatesLinearOn
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NoncommRing

/-!
# Homeomorphisms which move points along a connected set

Let `G` be an open subset of a Banach space and let `P` be a connected subset of `G`. For any two
points of `P` there is a homeomorphism of the space which sends the first point to the second and
is the identity outside `G`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Metric
open scoped NNReal

namespace TopologyByExample.SupportedMoves

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- The centre of a ball can be moved to any point of the ball. -/
theorem exists_push {c c' : E} {ρ : ℝ} (h : c' ∈ ball c ρ) :
    ∃ χ : E ≃ₜ E, χ c = c' ∧ ∀ y ∉ ball c ρ, χ y = y := by
  have hρ : 0 < ρ := pos_of_mem_ball h
  rw [mem_ball, dist_eq_norm] at h
  let k : ℝ≥0 := ⟨‖c' - c‖ / ρ, by positivity⟩
  have hk : k < 1 := by
    rw [← NNReal.coe_lt_coe]
    exact (div_lt_one hρ).mpr h
  let φ (y : E) : ℝ := max (1 - ‖y - c‖ / ρ) 0
  let f (y : E) : E := y + φ y • (c' - c)
  have hφ (x y : E) : |φ x - φ y| ≤ ‖x - y‖ / ρ := by
    refine (abs_max_sub_max_le_abs _ _ _).trans ?_
    rw [sub_sub_sub_cancel_left, ← sub_div, abs_div, abs_of_pos hρ, abs_sub_comm]
    refine div_le_div_of_nonneg_right ((abs_norm_sub_norm_le _ _).trans_eq ?_) hρ.le
    rw [sub_sub_sub_cancel_right]
  have hf : ApproximatesLinearOn f (ContinuousLinearEquiv.refl ℝ E : E →L[ℝ] E) univ k := by
    intro x _ y _
    have h1 : f x - f y - (ContinuousLinearEquiv.refl ℝ E : E →L[ℝ] E) (x - y) =
        (φ x - φ y) • (c' - c) := by
      simp only [f, ContinuousLinearEquiv.coe_refl, ContinuousLinearMap.id_apply, sub_smul]
      abel
    rw [h1, norm_smul, Real.norm_eq_abs]
    refine (mul_le_mul_of_nonneg_right (hφ x y) (norm_nonneg _)).trans_eq ?_
    change _ = ‖c' - c‖ / ρ * ‖x - y‖
    ring
  have hc : Subsingleton E ∨ k < ‖((ContinuousLinearEquiv.refl ℝ E).symm : E →L[ℝ] E)‖₊⁻¹ := by
    rcases subsingleton_or_nontrivial E with h1 | h1
    · exact .inl h1
    · refine .inr ?_
      have : ‖((ContinuousLinearEquiv.refl ℝ E).symm : E →L[ℝ] E)‖₊ = 1 :=
        ContinuousLinearMap.nnNorm_id
      rwa [this, inv_one]
  refine ⟨hf.toHomeomorph f hc, ?_, fun y hy ↦ ?_⟩
  · change c + max (1 - ‖c - c‖ / ρ) 0 • (c' - c) = c'
    rw [sub_self, norm_zero, zero_div, sub_zero, max_eq_left zero_le_one, one_smul,
      add_sub_cancel]
  · change y + max (1 - ‖y - c‖ / ρ) 0 • (c' - c) = y
    rw [mem_ball, dist_eq_norm, not_lt] at hy
    rw [max_eq_right, zero_smul, add_zero]
    rw [sub_nonpos, one_le_div hρ]
    exact hy

/-- Any two points of a connected subset of an open set are moved to each other by a homeomorphism
which is the identity outside the open set. -/
theorem exists_move {G P : Set E} (hG : IsOpen G) (hP : IsPreconnected P) (hPG : P ⊆ G) {p q : E}
    (hp : p ∈ P) (hq : q ∈ P) : ∃ χ : E ≃ₜ E, χ p = q ∧ ∀ y ∉ G, χ y = y := by
  let R : Set E := {y | ∃ χ : E ≃ₜ E, χ p = y ∧ ∀ y ∉ G, χ y = y}
  have key {y : E} (hy : y ∈ G) : ∀ᶠ y' in 𝓝 y, y' ∈ G ∧ (y ∈ R ↔ y' ∈ R) := by
    obtain ⟨ρ, hρ, hball⟩ := Metric.isOpen_iff.mp hG y hy
    filter_upwards [ball_mem_nhds y hρ] with y' hy'
    obtain ⟨χ, hχ, hout⟩ := exists_push hy'
    refine ⟨hball hy', fun ⟨θ, hθ, hθo⟩ ↦ ⟨θ.trans χ, ?_, fun z hz ↦ ?_⟩,
      fun ⟨θ, hθ, hθo⟩ ↦ ⟨θ.trans χ.symm, ?_, fun z hz ↦ ?_⟩⟩
    · rw [Homeomorph.trans_apply, hθ, hχ]
    · rw [Homeomorph.trans_apply, hθo z hz, hout z fun h ↦ hz (hball h)]
    · rw [Homeomorph.trans_apply, hθ, ← hχ, Homeomorph.symm_apply_apply]
    · rw [Homeomorph.trans_apply, hθo z hz, Homeomorph.symm_apply_eq,
        hout z fun h ↦ hz (hball h)]
  have h1 : IsOpen (G ∩ R) := isOpen_iff_mem_nhds.mpr fun y hy ↦ by
    filter_upwards [key hy.1] with y' hy'
    exact ⟨hy'.1, hy'.2.mp hy.2⟩
  have h2 : IsOpen (G ∩ Rᶜ) := isOpen_iff_mem_nhds.mpr fun y hy ↦ by
    filter_upwards [key hy.1] with y' hy'
    exact ⟨hy'.1, fun h ↦ hy.2 (hy'.2.mpr h)⟩
  by_contra hqR
  obtain ⟨y, -, hy, hy'⟩ := hP _ _ h1 h2 (fun y hy ↦ by
    by_cases h : y ∈ R
    · exact .inl ⟨hPG hy, h⟩
    · exact .inr ⟨hPG hy, h⟩) ⟨p, hp, hPG hp, Homeomorph.refl E, rfl, fun _ _ ↦ rfl⟩
    ⟨q, hq, hPG hq, hqR⟩
  exact hy'.2 hy.2

end TopologyByExample.SupportedMoves
