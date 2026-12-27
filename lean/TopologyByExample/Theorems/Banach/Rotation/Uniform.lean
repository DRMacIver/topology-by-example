/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rotation.Energy
public import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
public import Mathlib.Topology.UniformSpace.HeineCantor

/-!
# Uniform smallness of third differences

For bounded first and second arguments a third difference of a power of
the norm is uniformly small when its last argument is small.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Rotation

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

omit [NormedSpace ℝ E] in
theorem small_third {p : ℝ} (hp : 0 < p) {R : ℝ} (hR : 0 ≤ R) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ x y z : E, ‖x‖ ≤ R → ‖y‖ ≤ R → ‖z‖ < δ →
      |third (energy p) x y z| < ε := by
  have hk : IsCompact (Icc 0 (2 * R + 1)) := isCompact_Icc
  obtain ⟨d, hd, hc⟩ := Metric.uniformContinuousOn_iff.mp
    (hk.uniformContinuousOn_of_continuous (Real.continuous_rpow_const hp.le).continuousOn)
    (ε / 4) (by positivity)
  refine ⟨min d 1, lt_min hd zero_lt_one, fun x y z hx hy hz ↦ ?_⟩
  obtain ⟨hdz, h1⟩ := lt_min_iff.mp hz
  have h (u : E) (hu : ‖u‖ ≤ 2 * R) :
      -(ε / 4) < energy p (u + z) - energy p u ∧ energy p (u + z) - energy p u < ε / 4 := by
    have hs : ‖u + z‖ ∈ Icc 0 (2 * R + 1) :=
      ⟨norm_nonneg _, (norm_add_le _ _).trans (add_le_add hu h1.le)⟩
    have ht : ‖u‖ ∈ Icc 0 (2 * R + 1) := ⟨norm_nonneg _, by linarith⟩
    have hl : dist ‖u + z‖ ‖u‖ < d := by
      rw [Real.dist_eq]
      apply (abs_norm_sub_norm_le _ _).trans_lt
      rwa [add_sub_cancel_left]
    exact abs_lt.mp (by rw [← Real.dist_eq]; exact hc _ hs _ ht hl)
  have h₀ := h 0 (by rw [norm_zero]; positivity)
  rw [zero_add, energy_zero hp] at h₀
  have h₁ := h x (by linarith)
  have h₂ := h y (by linarith)
  have h₃ := h (x + y) (by linarith [norm_add_le x y])
  unfold third mixed
  rw [abs_lt]
  constructor <;> linarith

end TopologyByExample.Banach.Rotation
