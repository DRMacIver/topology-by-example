/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Circle
public import Mathlib.Analysis.Normed.Module.Normalize
public import Mathlib.Topology.Homotopy.Basic
import Mathlib.Topology.Algebra.GroupWithZero

/-!
# Radial projection for continuous nonvanishing functions

The phase of a nonvanishing complex function varies continuously. A circle map
lying in the open right semicircle admits an explicit contraction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Metric NormedSpace

namespace TopologyByExample

/-- The phase of a nonzero complex number, as a point of the circle. -/
def circlePhase (z : ℂ) (hz : z ≠ 0) : Circle :=
  ⟨NormedSpace.normalize z, mem_sphere_zero_iff_norm.mpr (norm_normalize hz)⟩

/-- Radial projection is the identity on the circle. -/
theorem circlePhase_coe (w : Circle) : circlePhase w w.coe_ne_zero = w :=
  Circle.ext (normalize_eq_self_of_norm_eq_one w.norm_coe)

/-- Positive real part is preserved by taking the phase. -/
theorem circlePhase_re_pos {z : ℂ} (hz : z ≠ 0) (hr : 0 < z.re) :
    0 < (circlePhase z hz : ℂ).re := by
  rw [show (circlePhase z hz : ℂ) = ‖z‖⁻¹ • z from rfl, Complex.smul_re, smul_eq_mul]
  exact mul_pos (inv_pos.mpr (norm_pos_iff.mpr hz)) hr

variable {X : Type*} [TopologicalSpace X]

/-- Phases of a nonvanishing continuous family. -/
theorem continuous_circlePhase {f : X → ℂ} (hf : Continuous f) (hn : ∀ x, f x ≠ 0) :
    Continuous fun x ↦ circlePhase (f x) (hn x) :=
  ((hf.norm.inv₀ fun x ↦ norm_ne_zero_iff.mpr (hn x)).smul hf).subtype_mk _

/-- Circle maps with positive real part contract to one. -/
theorem circle_homotopic_const_of_re_pos (f : C(X, Circle))
    (h : ∀ x, 0 < (f x : ℂ).re) :
    f.Homotopic (ContinuousMap.const X (1 : Circle)) := by
  let g (p : unitInterval × X) := (1 - p.1.val) • (f p.2 : ℂ) + p.1.val • (1 : ℂ)
  have hg : Continuous g := by unfold g; fun_prop
  have hn (p : unitInterval × X) : g p ≠ 0 := by
    have hp : 0 < (g p).re := by
      simp only [g, Complex.add_re, Complex.smul_re, smul_eq_mul, Complex.one_re]
      rcases p.1.property.1.eq_or_lt with h₁ | h₁
      · rw [← h₁, sub_zero, one_mul, zero_mul, add_zero]
        exact h _
      exact add_pos_of_nonneg_of_pos
        (mul_nonneg (sub_nonneg.mpr p.1.property.2) (h _).le) (mul_pos h₁ one_pos)
    exact fun he ↦ by simp [he] at hp
  exact ⟨{
    toFun := fun p ↦ circlePhase (g p) (hn p)
    continuous_toFun := continuous_circlePhase hg hn
    map_zero_left := fun x ↦ Circle.ext (by
      change NormedSpace.normalize (g (0, x)) = _
      simp [g, normalize_eq_self_of_norm_eq_one])
    map_one_left := fun x ↦ Circle.ext (by
      change NormedSpace.normalize (g (1, x)) = _
      simp [g, NormedSpace.normalize])
  }⟩

end TopologyByExample
