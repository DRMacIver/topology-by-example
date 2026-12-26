/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpSquareBase
import Mathlib.Topology.MetricSpace.HausdorffAlexandroff
import Mathlib.Topology.Instances.CantorSet
import Mathlib.Topology.TietzeExtension
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse

/-!
# Continuous curves covering a ball and a vector space

The Cantor set maps onto a closed ball. Extend to the line, projecting
the extension back to that ball. For a curve covering the whole space,
run the first curve in each period of a logarithmic clock. Travelling
backwards through the same values closes up each period. The amplitude
tends to zero at zero and each vector has a preimage of comparable norm.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology Real

namespace TopologyByExample.OpenProblems.Resolved.CpSquare

variable (Y : Type) [NormedAddCommGroup Y] [NormedSpace ℝ Y] [ProperSpace Y]
  [TietzeExtension.{0} Y]

/-- A bounded continuous curve covering the closed unit ball on the unit interval. -/
public theorem curve :
    ∃ L : ℝ → Y, Continuous L ∧ (∀ t, ‖L t‖ ≤ 1) ∧
      ∀ y : Y, ‖y‖ ≤ 1 → ∃ t ∈ Icc (0 : ℝ) 1, L t = y := by
  let B := Metric.closedBall (0 : Y) 1
  have : CompactSpace B := isCompact_iff_compactSpace.mp (isCompact_closedBall _ _)
  have : Nonempty B := ⟨⟨0, Metric.mem_closedBall_self zero_le_one⟩⟩
  obtain ⟨f, hf, onto⟩ := exists_nat_bool_continuous_surjective_of_compact B
  let g : C(cantorSet, Y) := ⟨fun t ↦ (f (cantorSetHomeomorphNatToBool t)).val, by fun_prop⟩
  obtain ⟨u, hu⟩ := g.exists_restrict_eq isClosed_cantorSet
  refine ⟨fun t ↦ (max 1 ‖u t‖)⁻¹ • u t, ?_, ?_, ?_⟩
  · exact ((continuous_const.max u.continuous.norm).inv₀ fun t ↦
      (lt_of_lt_of_le zero_lt_one (le_max_left _ _)).ne').smul u.continuous
  · intro t
    have hp : 0 < max 1 ‖u t‖ := by positivity
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hp), inv_mul_le_iff₀ hp, mul_one]
    exact le_max_right _ _
  · intro y hy
    obtain ⟨a, ha⟩ := onto ⟨y, by simpa [B, Metric.mem_closedBall] using hy⟩
    obtain ⟨t, rfl⟩ := cantorSetHomeomorphNatToBool.surjective a
    have h : u t = y := (DFunLike.congr_fun hu t).trans (congrArg Subtype.val ha)
    exact ⟨_, cantorSet_subset_unitInterval t.property, by
      dsimp only
      rw [h, max_eq_left hy, inv_one, one_smul]⟩

/-- A continuous surjection with a right inverse continuous at the origin. -/
public theorem pointed_curve :
    ∃ (P : ℝ → Y) (J : Y → ℝ), Continuous P ∧ P 0 = 0 ∧ J 0 = 0 ∧
      ContinuousAt J 0 ∧ ∀ y, P (J y) = y := by
  obtain ⟨L, hc, hb, hs⟩ := curve Y
  let u (t : ℝ) := arccos (cos (log t))
  let P (t : ℝ) := (t * exp (-u t)) • L (u t)
  have p0 : P 0 = 0 := by simp [P]
  have cont : Continuous P := by
    refine continuous_iff_continuousAt.mpr fun t ↦ ?_
    by_cases ht : t = 0
    · subst t
      rw [ContinuousAt, p0]
      refine squeeze_zero_norm (fun x ↦ ?_) (show Filter.Tendsto (fun x : ℝ ↦ |x|)
        (𝓝 0) (𝓝 0) by simpa using (continuous_abs.tendsto (0 : ℝ)))
      dsimp [P]
      rw [norm_smul, Real.norm_eq_abs, abs_mul, abs_of_pos (exp_pos _)]
      exact (mul_le_of_le_one_right (by positivity) (hb _)).trans
        (mul_le_of_le_one_right (abs_nonneg _) (exp_le_one_iff.mpr
          (neg_nonpos.mpr (arccos_nonneg _))))
    · have hu : ContinuousAt u t :=
        continuous_arccos.continuousAt.comp (continuous_cos.continuousAt.comp (continuousAt_log ht))
      have ha : ContinuousAt (fun x ↦ exp (-u x)) t :=
        Real.continuous_exp.continuousAt.comp hu.neg
      unfold P
      fun_prop
  let M := exp (1 + 2 * π)
  have pre (y : Y) : ∃ t, P t = y ∧ |t| ≤ M * ‖y‖ := by
    by_cases hy : y = 0
    · exact ⟨0, hy ▸ p0, by simp [hy]⟩
    have hn := norm_pos_iff.mpr hy
    let m := ⌈log ‖y‖ / (2 * π)⌉
    let s := (m : ℝ) * (2 * π)
    have hπ : 0 < 2 * π := by positivity
    have h₁ : log ‖y‖ ≤ s := (div_le_iff₀ hπ).mp (Int.le_ceil _)
    have h₂ : s < log ‖y‖ + 2 * π := by
      have h := mul_lt_mul_of_pos_right (Int.ceil_lt_add_one (log ‖y‖ / (2 * π))) hπ
      rw [add_mul, div_mul_cancel₀ _ hπ.ne', one_mul] at h
      exact h
    have hb' : ‖(exp s)⁻¹ • y‖ ≤ 1 := by
      rw [norm_smul, Real.norm_eq_abs, abs_of_pos (by positivity),
        inv_mul_le_iff₀ (exp_pos s), mul_one]
      exact (log_le_iff_le_exp hn).mp h₁
    obtain ⟨a, ha, he⟩ := hs _ hb'
    refine ⟨exp (a + s), ?_, ?_⟩
    · have h : u (exp (a + s)) = a := by
        unfold u
        rw [log_exp, show s = (m : ℝ) * (2 * π) from rfl,
          cos_add_int_mul_two_pi, arccos_cos ha.1 (ha.2.trans (by linarith [two_le_pi]))]
      unfold P
      rw [h, he, ← exp_add, show a + s + -a = s by ring, smul_inv_smul₀ (exp_pos s).ne']
    · rw [abs_of_pos (exp_pos _)]
      calc
        _ ≤ exp (1 + 2 * π + log ‖y‖) := exp_le_exp.mpr (by linarith [ha.2])
        _ = M * ‖y‖ := by rw [exp_add, exp_log hn]
  choose J hJ bound using pre
  have j0 : J 0 = 0 := abs_nonpos_iff.mp (by simpa using bound 0)
  refine ⟨P, J, cont, p0, j0, ?_, hJ⟩
  rw [ContinuousAt, j0]
  exact squeeze_zero_norm bound (by
    have h : Continuous (fun y : Y ↦ M * ‖y‖) := by fun_prop
    simpa only [norm_zero, mul_zero] using h.tendsto 0)

end TopologyByExample.OpenProblems.Resolved.CpSquare
