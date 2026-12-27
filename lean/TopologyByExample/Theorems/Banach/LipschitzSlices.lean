/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.HomogeneousBiLipschitz

/-!
# Bi-Lipschitz matching of spheres and balls

A homogeneous bi-Lipschitz equivalence can be made norm preserving.
Consequently every subspace specified by a condition on the norm has
the same bi-Lipschitz type on the two sides.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Metric

namespace TopologyByExample.Banach.HomogeneousBiLipschitzEquivalent

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] (h : HomogeneousBiLipschitzEquivalent E F)

include h

/-- Match subspaces whenever membership is determined by the same radial criterion. -/
theorem subtype_of_norm_iff {P : E → Prop} {Q : F → Prop}
    (hp : ∀ x y, ‖y‖ = ‖x‖ → (P x ↔ Q y)) : BiLipschitzEquivalent (Subtype P) (Subtype Q) := by
  obtain ⟨e, -, hn, C, D, he, hi⟩ := h.exists_normPreserving
  let a : Subtype P ≃ₜ Subtype Q := e.subtype fun x ↦ hp x _ (hn x)
  exact ⟨a.toEquiv, C, D, LipschitzWith.of_dist_le_mul fun x y ↦ he.dist_le_mul x.val y.val,
    LipschitzWith.of_dist_le_mul fun x y ↦ hi.dist_le_mul x.val y.val⟩

/-- Spheres of the same radius are bi-Lipschitz equivalent. -/
theorem sphere (r : ℝ) :
    BiLipschitzEquivalent ↥(sphere (0 : E) r) ↥(sphere (0 : F) r) := by
  exact h.subtype_of_norm_iff (P := (· ∈ Metric.sphere (0 : E) r))
    (Q := (· ∈ Metric.sphere (0 : F) r))
    fun x y hy ↦ by rw [mem_sphere, mem_sphere, dist_zero_right, dist_zero_right, hy]

/-- Closed balls of the same radius are bi-Lipschitz equivalent. -/
theorem closedBall (r : ℝ) :
    BiLipschitzEquivalent ↥(closedBall (0 : E) r) ↥(closedBall (0 : F) r) := by
  exact h.subtype_of_norm_iff (P := (· ∈ Metric.closedBall (0 : E) r))
    (Q := (· ∈ Metric.closedBall (0 : F) r))
    fun x y hy ↦ by rw [mem_closedBall, mem_closedBall, dist_zero_right, dist_zero_right, hy]

/-- Open balls of the same radius are bi-Lipschitz equivalent. -/
theorem ball (r : ℝ) :
    BiLipschitzEquivalent ↥(ball (0 : E) r) ↥(ball (0 : F) r) := by
  exact h.subtype_of_norm_iff (P := (· ∈ Metric.ball (0 : E) r))
    (Q := (· ∈ Metric.ball (0 : F) r))
    fun x y hy ↦ by rw [mem_ball, mem_ball, dist_zero_right, dist_zero_right, hy]

end TopologyByExample.Banach.HomogeneousBiLipschitzEquivalent
