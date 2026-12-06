/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OscillatoryGraphSeries

/-!
# Approaching the selected values of the oscillatory graph

The graph approaches each of its points from both horizontal directions.
At every rational pole a second sequence approaches a different vertical
limit, proving discontinuity there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OscillatoryGraph

/-- Positive displacements at which the singular sine vanishes. -/
def zeroStep (k : ℕ) : ℝ := (((k : ℝ) + 1) * Real.pi)⁻¹

/-- The displacements are strictly positive. -/
theorem zeroStep_pos (k : ℕ) : 0 < zeroStep k := by
  unfold zeroStep
  positivity

/-- The vanishing-sine displacements tend to zero. -/
theorem tendsto_zeroStep : Tendsto zeroStep atTop (𝓝 0) := by
  exact tendsto_inv_atTop_zero.comp
    ((tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds).atTop_mul_const Real.pi_pos)

/-- The singular summand vanishes on the right approach sequence. -/
theorem term_add_zeroStep (n k : ℕ) : term n (rational n + zeroStep k) = 0 := by
  simp only [term, add_sub_cancel_left, zeroStep, inv_inv]
  have h : (k : ℝ) + 1 = (k + 1 : ℕ) := by norm_cast
  rw [h, Real.sin_nat_mul_pi, mul_zero]

/-- The singular summand also vanishes on the left approach sequence. -/
theorem term_sub_zeroStep (n k : ℕ) : term n (rational n - zeroStep k) = 0 := by
  have he : rational n - zeroStep k - rational n = -zeroStep k := by ring
  rw [term, he, inv_neg, Real.sin_neg]
  simp only [zeroStep, inv_inv]
  have h : (k : ℝ) + 1 = (k + 1 : ℕ) := by norm_cast
  rw [h, Real.sin_nat_mul_pi, neg_zero, mul_zero]

/-- The graph approaches the selected value at a pole from the right. -/
theorem tendsto_oscillation_add_zeroStep (n : ℕ) :
    Tendsto (fun k ↦ oscillation (rational n + zeroStep k)) atTop
      (𝓝 (oscillation (rational n))) := by
  have hx : Tendsto (fun k ↦ rational n + zeroStep k) atTop (𝓝 (rational n)) := by
    simpa using tendsto_const_nhds.add tendsto_zeroStep
  have hr := (continuousAt_remainder n).tendsto.comp hx
  rw [← oscillation_at_pole] at hr
  exact hr.congr fun k ↦ by
    rw [oscillation_eq_term_add_remainder n, term_add_zeroStep, zero_add]
    rfl

/-- The graph approaches the selected value at a pole from the left. -/
theorem tendsto_oscillation_sub_zeroStep (n : ℕ) :
    Tendsto (fun k ↦ oscillation (rational n - zeroStep k)) atTop
      (𝓝 (oscillation (rational n))) := by
  have hx : Tendsto (fun k ↦ rational n - zeroStep k) atTop (𝓝 (rational n)) := by
    simpa using tendsto_const_nhds.sub tendsto_zeroStep
  have hr := (continuousAt_remainder n).tendsto.comp hx
  rw [← oscillation_at_pole] at hr
  exact hr.congr fun k ↦ by
    rw [oscillation_eq_term_add_remainder n, term_sub_zeroStep, zero_add]
    rfl

/-- Every graph point is approached from the right by other graph points. -/
theorem right_approach (x : ℝ) : ∃ u : ℕ → ℝ,
    (∀ n, x < u n) ∧ Tendsto u atTop (𝓝 x) ∧
      Tendsto (fun n ↦ oscillation (u n)) atTop (𝓝 (oscillation x)) := by
  by_cases hx : ∃ n, x = rational n
  · obtain ⟨n, rfl⟩ := hx
    refine ⟨fun k ↦ rational n + zeroStep k, fun k ↦ lt_add_of_pos_right _ (zeroStep_pos k),
      ?_, tendsto_oscillation_add_zeroStep n⟩
    simpa using tendsto_const_nhds.add tendsto_zeroStep
  · have hc := continuousAt_oscillation (not_exists.mp hx)
    have ht : Tendsto (fun k ↦ x + zeroStep k) atTop (𝓝 x) := by
      simpa using tendsto_const_nhds.add tendsto_zeroStep
    exact ⟨fun k ↦ x + zeroStep k, fun k ↦ lt_add_of_pos_right _ (zeroStep_pos k),
      ht, hc.tendsto.comp ht⟩

/-- Every graph point is approached from the left by other graph points. -/
theorem left_approach (x : ℝ) : ∃ u : ℕ → ℝ,
    (∀ n, u n < x) ∧ Tendsto u atTop (𝓝 x) ∧
      Tendsto (fun n ↦ oscillation (u n)) atTop (𝓝 (oscillation x)) := by
  by_cases hx : ∃ n, x = rational n
  · obtain ⟨n, rfl⟩ := hx
    refine ⟨fun k ↦ rational n - zeroStep k, fun k ↦ sub_lt_self _ (zeroStep_pos k),
      ?_, tendsto_oscillation_sub_zeroStep n⟩
    simpa using tendsto_const_nhds.sub tendsto_zeroStep
  · have hc := continuousAt_oscillation (not_exists.mp hx)
    have ht : Tendsto (fun k ↦ x - zeroStep k) atTop (𝓝 x) := by
      simpa using tendsto_const_nhds.sub tendsto_zeroStep
    exact ⟨fun k ↦ x - zeroStep k, fun k ↦ sub_lt_self _ (zeroStep_pos k),
      ht, hc.tendsto.comp ht⟩

/-- Positive displacements at which the singular sine takes the value one. -/
def highStep (k : ℕ) : ℝ := (Real.pi / 2 + (k : ℝ) * (2 * Real.pi))⁻¹

/-- The second approach sequence also tends to the pole. -/
theorem tendsto_highStep : Tendsto highStep atTop (𝓝 0) := by
  exact tendsto_inv_atTop_zero.comp
    (tendsto_const_nhds.add_atTop
      (tendsto_natCast_atTop_atTop.atTop_mul_const (by positivity)))

/-- The singular summand equals its positive weight on the second sequence. -/
theorem term_add_highStep (n k : ℕ) :
    term n (rational n + highStep k) = weight n := by
  simp [term, highStep, Real.sin_add_nat_mul_two_pi, Real.sin_pi_div_two]

/-- The second sequence has a different vertical limit. -/
theorem tendsto_oscillation_add_highStep (n : ℕ) :
    Tendsto (fun k ↦ oscillation (rational n + highStep k)) atTop
      (𝓝 (weight n + oscillation (rational n))) := by
  have hx : Tendsto (fun k ↦ rational n + highStep k) atTop (𝓝 (rational n)) := by
    simpa using tendsto_const_nhds.add tendsto_highStep
  have hr := (tendsto_const_nhds (x := weight n)).add
    ((continuousAt_remainder n).tendsto.comp hx)
  rw [← oscillation_at_pole] at hr
  exact hr.congr fun k ↦ by
    rw [oscillation_eq_term_add_remainder n, term_add_highStep]
    rfl

/-- The sum is discontinuous at every rational pole. -/
theorem not_continuousAt_oscillation_pole (n : ℕ) :
    ¬ContinuousAt oscillation (rational n) := by
  intro h
  have hx : Tendsto (fun k ↦ rational n + highStep k) atTop (𝓝 (rational n)) := by
    simpa using tendsto_const_nhds.add tendsto_highStep
  have he := tendsto_nhds_unique (h.tendsto.comp hx) (tendsto_oscillation_add_highStep n)
  have := weight_pos n
  linarith

end TopologyByExample.OscillatoryGraph
