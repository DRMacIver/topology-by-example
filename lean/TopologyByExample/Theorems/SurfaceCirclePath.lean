/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceCircleBlend
import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Topology.Order.IntermediateValue

/-!
# Deforming a circle homeomorphism to an isometry

Rotate to fix the pole, and use the monotonicity of the induced real
map to decide whether to interpolate to the identity or a reflection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Surface

private theorem increasing_path {f : Circle ≃ₜ Circle} (h : f 1 = 1)
    (hi : StrictMono (unroll f)) :
    ∃ F : I → Circle → Circle, Continuous (fun p : I × Circle ↦ F p.1 p.2) ∧
      (∀ t, Bijective (F t)) ∧ (∀ z, F 0 z = f z) ∧ ∀ z, F 1 z = z := by
  have hc := continuous_unroll h
  have hs := (bijective_unroll h).2
  refine ⟨_, continuous_circleBlend hc hi hs, bijective_circleBlend hc hi hs,
    fun z ↦ ?_, fun z ↦ ?_⟩
  · by_cases hz : z = 1
    · rw [hz, circleBlend_pole, h]
    rw [← cayley_pole hz, circleBlend_cayley]
    simpa [lineBlend] using unroll_apply h (pole z)
  · by_cases hz : z = 1
    · rw [hz, circleBlend_pole]
    rw [← cayley_pole hz, circleBlend_cayley]
    simp [lineBlend]

private theorem pole_path {f : Circle ≃ₜ Circle} (h : f 1 = 1) :
    ∃ F : I → Circle → Circle, Continuous (fun p : I × Circle ↦ F p.1 p.2) ∧
      (∀ t, Bijective (F t)) ∧ (∀ z, F 0 z = f z) ∧
      ((∀ z, F 1 z = z) ∨ ∀ z, F 1 z = z⁻¹) := by
  rcases (continuous_unroll h).strictMono_of_inj (bijective_unroll h).1 with h₁ | h₂
  · obtain ⟨F, hc, hb, hs, he⟩ := increasing_path h h₁
    exact ⟨F, hc, hb, hs, Or.inl he⟩
  let g := f.trans (Homeomorph.inv Circle)
  have hg : g 1 = 1 := by change (f 1)⁻¹ = 1; rw [h, inv_one]
  have hi : StrictMono (unroll g) := by
    have he (t : ℝ) : unroll g t = -unroll f t := by
      exact pole_inv (show f (cayley t) ≠ 1 by rw [← h]; exact f.injective.ne (cayley_ne t))
    intro x y hxy
    rw [he, he]
    exact neg_lt_neg (h₂ hxy)
  obtain ⟨F, hc, hb, hs, he⟩ := increasing_path hg hi
  refine ⟨fun t z ↦ (F t z)⁻¹, hc.inv, fun t ↦ (Homeomorph.inv Circle).bijective.comp
    (hb t), fun z ↦ ?_, Or.inr fun z ↦ by simp only [he]⟩
  simp only [hs]
  exact inv_inv (f z)

/-- Deform a circle homeomorphism through continuous bijections to a rotation
or to the composition of a rotation with conjugation. -/
theorem circle_path (f : Circle ≃ₜ Circle) :
    ∃ F : I → Circle → Circle, Continuous (fun p : I × Circle ↦ F p.1 p.2) ∧
      (∀ t, Bijective (F t)) ∧ (∀ z, F 0 z = f z) ∧
      ∃ a : Circle, (∀ z, F 1 z = a * z) ∨ ∀ z, F 1 z = a * z⁻¹ := by
  let a := f 1
  let g := f.trans (Homeomorph.mulLeft a⁻¹)
  have hg : g 1 = 1 := inv_mul_cancel a
  obtain ⟨F, hc, hb, hs, he⟩ := pole_path hg
  refine ⟨fun t z ↦ a * F t z, continuous_const.mul hc,
    fun t ↦ (Homeomorph.mulLeft a).bijective.comp (hb t), fun z ↦ ?_, a, ?_⟩
  · simp only [hs]
    exact mul_inv_cancel_left a (f z)
  exact he.imp (fun h z ↦ by simp only [h]) fun h z ↦ by simp only [h]

end TopologyByExample.FixedPointIndex.Surface
