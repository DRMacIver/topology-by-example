/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Equations.Normalizer
public import Mathlib.Topology.Semicontinuity.Basic

/-!
# Semicontinuity of kernels of normalized equations

A normalized real linear functional gives the distance from its
kernel by absolute evaluation, even if it fails to attain its norm.
This identifies lower hemicontinuity of a field of kernels with
upper semicontinuity of pointwise absolute evaluations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.Banach

variable {E X : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A ball meets the kernel of a normalized equation precisely when
its radius exceeds the absolute residual at the center. The same
test holds for the zero equation. -/
theorem abs_apply_lt_iff_exists_mem_ball {L : StrongDual ℝ E}
    (hL : L = 0 ∨ ‖L‖ = 1) (y : E) (r : ℝ) :
    |L y| < r ↔ ∃ z, L z = 0 ∧ z ∈ ball y r := by
  rcases hL with rfl | hL
  · simp only [zero_apply, abs_zero, true_and]
    exact ⟨fun h ↦ ⟨y, mem_ball_self h⟩, fun ⟨_, h⟩ ↦ dist_nonneg.trans_lt h⟩
  constructor
  · intro hr
    have hp := (abs_nonneg _).trans_lt hr
    have h : ∃ v, (|L y| / r) * ‖v‖ < |L v| := by
      by_contra! he
      have hl := L.opNorm_le_bound (div_nonneg (abs_nonneg (L y)) hp.le) fun v ↦ by
        rw [Real.norm_eq_abs]
        exact he v
      exact (div_lt_one hp |>.mpr hr).not_ge (hL.ge.trans hl)
    obtain ⟨v, hv⟩ := h
    have hpos := (mul_nonneg (div_nonneg (abs_nonneg _) hp.le) (norm_nonneg _)).trans_lt hv
    refine ⟨y - (L y / L v) • v, ?_, ?_⟩
    · rw [map_sub, map_smul, smul_eq_mul, div_mul_cancel₀ _ (abs_pos.mp hpos), sub_self]
    · rw [mem_ball, dist_eq_norm, sub_right_comm, sub_self, zero_sub, norm_neg, norm_smul,
        Real.norm_eq_abs, abs_div, div_mul_eq_mul_div, div_lt_iff₀ hpos]
      rw [div_mul_eq_mul_div, div_lt_iff₀ hp, mul_comm |L v|] at hv
      exact hv
  · rintro ⟨z, hz, hr⟩
    have h := L.le_opNorm (z - y)
    rw [map_sub, hz, zero_sub, norm_neg, Real.norm_eq_abs, hL, one_mul, ← dist_eq_norm] at h
    exact h.trans_lt hr

variable [TopologicalSpace X] {L : X → StrongDual ℝ E}

/-- Pointwise control close to each solution implies lower
hemicontinuity. It suffices to check the control on the kernels. -/
theorem lowerHemicontinuous_ker_of_small
    (hn : ∀ x, L x = 0 ∨ ‖L x‖ = 1)
    (he : ∀ x y, L x y = 0 → ∀ ε : ℝ, 0 < ε → ∀ᶠ z in 𝓝 x, |L z y| < ε) :
    LowerHemicontinuous (fun x ↦ {y | L x y = 0}) := by
  rw [lowerHemicontinuous_iff_isOpen_inter_nonempty]
  intro U ho
  apply isOpen_iff_mem_nhds.mpr
  rintro x ⟨y, hy, hu⟩
  obtain ⟨ε, hp, hs⟩ := Metric.isOpen_iff.mp ho y hu
  filter_upwards [he x y hy ε hp] with z hz
  obtain ⟨v, hv, hb⟩ := (abs_apply_lt_iff_exists_mem_ball (hn z) y ε).mp hz
  exact ⟨v, hv, hs hb⟩

/-- Equivalence for fields of equations of norm zero or one. -/
theorem lowerHemicontinuous_ker_iff (hn : ∀ x, L x = 0 ∨ ‖L x‖ = 1) :
    LowerHemicontinuous (fun x ↦ {y | L x y = 0}) ↔
      ∀ y, UpperSemicontinuous (fun x ↦ |L x y|) := by
  constructor
  · intro h y x r hr
    have ho := lowerHemicontinuous_iff_isOpen_inter_nonempty.mp h (ball y r) isOpen_ball
    filter_upwards [ho.mem_nhds (show x ∈ _ from
      (abs_apply_lt_iff_exists_mem_ball (hn x) y r).mp hr)] with z hz
    exact (abs_apply_lt_iff_exists_mem_ball (hn z) y r).mpr hz
  · intro h
    exact lowerHemicontinuous_ker_of_small hn fun x y hy ε hp ↦
      h y x ε (by simpa [hy] using hp)

end TopologyByExample.Banach
