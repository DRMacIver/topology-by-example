/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Universal.Heisenberg
public import Mathlib.Analysis.Normed.Module.HahnBanach
import Mathlib.Tactic.Linarith

/-!
# Length functions on the Heisenberg group

Every continuous symmetric subadditive length function positive at
the central unit controls the norm topology on the vector subgroup.
A fixed multiple of each vector outside a prescribed ball pairs to
one with a small functional. The commutator realizes the central unit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Metric Multiplicative
open scoped commutatorElement

namespace TopologyByExample.Banach.Heisenberg

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A fixed integer multiple of every vector outside a prescribed ball
pairs to one with a functional in an arbitrarily small ball. -/
theorem exists_power_pairing (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    {ε δ : ℝ} (hε : 0 < ε) (hδ : 0 < δ) :
    ∃ n : ℕ, 0 < (n : ℝ) ∧ ∀ x : E, ε ≤ ‖x‖ →
      ∃ f : StrongDual ℝ E, ‖f‖ < δ ∧ f (n • x) = 1 := by
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / (δ * ε))
  have hp := lt_trans (by positivity : 0 < 1 / (δ * ε)) hn
  refine ⟨n, hp, fun x hx ↦ ?_⟩
  have hl : 1 < δ * ‖n • x‖ := by
    rw [← Nat.cast_smul_eq_nsmul ℝ, norm_smul, Real.norm_natCast]
    have he := (div_lt_iff₀ (mul_pos hδ hε)).mp hn
    exact he.trans_le (by
      rw [← mul_assoc, mul_comm (n : ℝ), mul_assoc]
      exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hx hp.le) hδ.le)
  have hz : 0 < ‖n • x‖ := pos_of_mul_pos_right (zero_lt_one.trans hl) hδ.le
  obtain ⟨g, hg, he⟩ := exists_dual_vector ℝ (n • x) hz.ne'
  refine ⟨‖n • x‖⁻¹ • g, ?_, ?_⟩
  · rw [norm_smul, hg, mul_one, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hz),
      inv_eq_one_div, div_lt_iff₀ hz]
    exact hl
  · rw [smul_apply, he, smul_eq_mul]
    exact inv_mul_cancel₀ hz.ne'

/-- A length separating the central unit gives arbitrarily small norm
neighbourhoods on the vector subgroup. -/
theorem norm_control {L : Heisenberg E → ℝ} (hL : Continuous L) (h₁ : L 1 = 0)
    (hm : ∀ a b, L (a * b) ≤ L a + L b) (hi : ∀ a, L a⁻¹ = L a)
    (hc : 0 < L (central 1)) {ε : ℝ} (hε : 0 < ε) :
    ∃ η > 0, ∀ x : E, L (left (ofAdd x)) < η → ‖x‖ < ε := by
  have hp (g : Heisenberg E) (n : ℕ) : L (g ^ n) ≤ n * L g := by
    induction n with
    | zero => simp [h₁]
    | succ n ih =>
      rw [pow_succ, Nat.cast_succ, add_mul, one_mul]
      exact (hm _ _).trans (add_le_add_left ih _)
  have hb (a b : Heisenberg E) : L ⁅a, b⁆ ≤ 2 * (L a + L b) := by
    rw [commutatorElement_def]
    linarith [hm (a * b * a⁻¹) b⁻¹, hm (a * b) a⁻¹, hm a b, hi a, hi b]
  have hd : ∀ᶠ f : StrongDual ℝ E in nhds 0, L (right f) < L (central 1) / 4 :=
    (hL.comp continuous_right).continuousAt.eventually
      (gt_mem_nhds (by change L 1 < _; rw [h₁]; positivity))
  obtain ⟨δ, hδ, hd⟩ := Metric.mem_nhds_iff.mp hd
  obtain ⟨n, hn, he⟩ := exists_power_pairing E hε hδ
  refine ⟨L (central 1) / 4 / n, by positivity, fun x hx ↦ ?_⟩
  by_contra! h
  obtain ⟨f, hf, he⟩ := he x h
  have hl : L (right f) < L (central 1) / 4 := hd (mem_ball_zero_iff.mpr hf)
  have hu := hb (right f) (left (ofAdd (n • x)))
  rw [commutator, he, ofAdd_nsmul, map_pow] at hu
  have hx' := (lt_div_iff₀ hn).mp hx
  linarith [hp (left (ofAdd x)) n]

end TopologyByExample.Banach.Heisenberg
