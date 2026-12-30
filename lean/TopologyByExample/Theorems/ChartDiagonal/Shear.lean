/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.Linarith

/-!
# Steepening a function by adding a multiple of a coordinate

A lower bound for increments, valid for short steps with an additive loss,
extends to the whole interval with the same loss after a linear adjustment.
Each full step of a subdivision pays for its own loss.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

/-- Make a local lower bound on increments hold globally, without
increasing the allowed additive error. The parameter `z` need only be
continuous and nondecreasing. -/
theorem steepen (z f : ℝ → ℝ) (hz : Continuous z) (hm : Monotone z)
    {S : Set ℝ} (hs : ∀ u ∈ S, ∀ v ∈ S, Icc u v ⊆ S)
    {N ε δ : ℝ} (he : 0 < ε) (hd : 0 < δ)
    (h : ∀ u ∈ S, ∀ v ∈ S, u ≤ v → z v - z u < δ → N * (v - u) - ε ≤ f v - f u)
    {C : ℝ} (hc : ε / (δ / 2) ≤ C) :
    ∀ u ∈ S, ∀ v ∈ S, u ≤ v → N * (v - u) - ε ≤ f v - f u + C * (z v - z u) := by
  have hp := half_pos hd
  have hl := (div_le_iff₀ hp).mp hc
  have hnn : 0 ≤ C := (div_pos he hp).le.trans hc
  intro u hu v hv huv
  obtain ⟨n, hn⟩ := exists_nat_ge ((z v - z u) / (δ / 2))
  replace hn := (div_le_iff₀ hp).mp hn
  induction n generalizing u with
  | zero =>
    have hlt : z v - z u < δ := hn.trans_lt (by simp [hd])
    exact (h u hu v hv huv hlt).trans (le_add_of_nonneg_right
      (mul_nonneg hnn (sub_nonneg.mpr (hm huv))))
  | succ n ih =>
    by_cases hlt : z v - z u < δ
    · exact (h u hu v hv huv hlt).trans (le_add_of_nonneg_right
        (mul_nonneg hnn (sub_nonneg.mpr (hm huv))))
    obtain ⟨w, hw, heq⟩ := intermediate_value_Icc huv hz.continuousOn
      (show z u + δ / 2 ∈ Icc (z u) (z v) from ⟨by linarith, by linarith⟩)
    have hw' := hs u hu v hv hw
    have h₁ := h u hu w hw' hw.1 (by linarith)
    have h₂ := ih w hw' hw.2 (by rw [Nat.cast_succ] at hn; linarith)
    have h₃ : ε ≤ C * (z w - z u) := by rwa [heq, add_sub_cancel_left]
    linarith

end TopologyByExample.ChartDiagonal
