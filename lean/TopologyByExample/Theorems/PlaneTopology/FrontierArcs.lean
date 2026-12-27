/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.InnerProductSpace.Basic
public import TauCetiPlane.Analysis.Complex.Conformal.Crosscut.Basic
import TauCetiPlane.Topology.Circle.Metric

/-!
# Arcs cut out by the exterior of a ball

On a sphere centred at a boundary point of a ball, the part outside the
closed ball is also the part inside a second open ball. Its centre is the
reflection of the first centre through the boundary point. In the complex
plane this gives an angular parametrisation of arcs between points of an
exterior crosscut.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Metric Real Set

namespace TopologyByExample

/-- The part of a sphere outside a closed ball can be cut out by an open
ball centred at the reflected centre. -/
theorem compl_closedBall_inter_sphere_eq_ball_inter_sphere
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {c ζ : E} {r : ℝ} (hζ : ζ ∈ sphere c r) (ρ : ℝ) :
    (closedBall c r)ᶜ ∩ sphere ζ ρ =
      ball (ζ + (ζ - c)) (√(r ^ 2 + 2 * ρ ^ 2)) ∩ sphere ζ ρ := by
  ext z
  by_cases hz : z ∈ sphere ζ ρ
  · have h := parallelogram_law_with_norm ℝ (z - ζ) (ζ - c)
    rw [sub_add_sub_cancel, ← sub_add_eq_sub_sub, ← dist_eq_norm, ← dist_eq_norm,
      ← dist_eq_norm, ← dist_eq_norm, mem_sphere.mp hz, mem_sphere.mp hζ] at h
    simp only [mem_inter_iff, hz, and_true, mem_compl_iff, mem_closedBall, mem_ball,
      not_le, Real.lt_sqrt dist_nonneg, ← sq_lt_sq₀ (nonneg_of_mem_sphere hζ) dist_nonneg]
    constructor <;> intro hlt <;> linarith
  · simp only [mem_inter_iff, hz, and_false]

variable {c ζ z w : ℂ} {ρ r : ℝ}

/-- Two points of the intersection of a circle with a disc can be joined
by a closed arc inside that intersection, in one of the two orientations. -/
theorem exists_arc_in_ball_inter_sphere
    (hz : z ∈ ball c r ∩ sphere ζ ρ) (hw : w ∈ ball c r ∩ sphere ζ ρ) :
    ∃ a b : ℝ, a ≤ b ∧ MapsTo (circleMap ζ ρ) (Icc a b) (ball c r ∩ sphere ζ ρ) ∧
      ((circleMap ζ ρ a = z ∧ circleMap ζ ρ b = w) ∨
       (circleMap ζ ρ a = w ∧ circleMap ζ ρ b = z)) := by
  let α := (c - ζ).arg
  have hρ := nonneg_of_mem_sphere hz.2
  have arc (a b : ℝ) (ha : a ∈ Icc (-π) π) (hb : b ∈ Icc (-π) π)
      (h₁ : circleMap ζ ρ (α + a) ∈ ball c r) (h₂ : circleMap ζ ρ (α + b) ∈ ball c r) :
      MapsTo (circleMap ζ ρ) (Icc (α + a) (α + b)) (ball c r ∩ sphere ζ ρ) := by
    intro θ hθ
    exact ⟨TauCeti.circleMap_mem_ball_of_mem_Icc hρ
      (by rw [add_sub_cancel_left]; exact ha.1) (by rw [add_sub_cancel_left]; exact hb.2)
      hθ h₁ h₂, circleMap_mem_sphere ζ hρ θ⟩
  obtain ⟨a, ha, rfl⟩ := TauCeti.exists_mem_Icc_circleMap_eq α hz.2
  obtain ⟨b, hb, rfl⟩ := TauCeti.exists_mem_Icc_circleMap_eq α hw.2
  rcases le_total a b with h | h
  · exact ⟨_, _, add_le_add_right h α, arc a b ha hb hz.1 hw.1, Or.inl ⟨rfl, rfl⟩⟩
  · exact ⟨_, _, add_le_add_right h α, arc b a hb ha hw.1 hz.1, Or.inr ⟨rfl, rfl⟩⟩

/-- Angular parametrisation of an arc in the part of a circle outside a
closed disc, when its centre lies on the boundary of that disc. -/
theorem exists_arc_in_compl_closedBall_inter_sphere
    (hζ : ζ ∈ sphere c r) (hz : z ∈ (closedBall c r)ᶜ ∩ sphere ζ ρ)
    (hw : w ∈ (closedBall c r)ᶜ ∩ sphere ζ ρ) :
    ∃ a b : ℝ, a ≤ b ∧ MapsTo (circleMap ζ ρ) (Icc a b) ((closedBall c r)ᶜ ∩ sphere ζ ρ) ∧
      ((circleMap ζ ρ a = z ∧ circleMap ζ ρ b = w) ∨
       (circleMap ζ ρ a = w ∧ circleMap ζ ρ b = z)) := by
  rw [compl_closedBall_inter_sphere_eq_ball_inter_sphere hζ] at hz hw ⊢
  exact exists_arc_in_ball_inter_sphere hz hw

end TopologyByExample
