/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Calculus.FDeriv.Defs
public import Mathlib.Topology.Homeomorph.Defs
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
import MLC.Centers.Motion

/-!
# Ring definition of planar quasiconformality

Use distortion of the moduli of finite annuli as the geometric
definition. This formulation makes sense with either orientation
of the homeomorphism. A quasicircle is an ambient quasiconformal
image of the unit circle, and a closed quasidisc is defined likewise.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Metric Set

namespace TopologyByExample

/-- A round annulus in the plane with inner radius one. -/
def unitAnnulus (R : ℝ) : Set ℂ := {z | 1 < ‖z‖ ∧ ‖z‖ < R}

/-- A plane homeomorphism with quasiconformal dilatation at most
`K`, defined by the two inequalities for the moduli of annuli in
conformal coordinates. -/
def IsRingQuasiconformal (K : ℝ) (e : ℂ ≃ₜ ℂ) : Prop :=
  1 ≤ K ∧ ∀ (R S : ℝ) (f g : ℂ → ℂ), 1 < R → 1 < S →
    DifferentiableOn ℂ f (unitAnnulus R) → InjOn f (unitAnnulus R) →
    DifferentiableOn ℂ g (unitAnnulus S) → InjOn g (unitAnnulus S) →
    e '' (f '' unitAnnulus R) = g '' unitAnnulus S →
      Real.log R ≤ K * Real.log S ∧ Real.log S ≤ K * Real.log R

/-- A quasiconformal image of the unit circle under a plane
homeomorphism. -/
def IsQuasicircle (S : Set ℂ) : Prop :=
  ∃ (K : ℝ) (e : ℂ ≃ₜ ℂ), IsRingQuasiconformal K e ∧ e '' sphere 0 1 = S

/-- A quasiconformal image of the closed unit disc under a plane
homeomorphism. -/
def IsClosedQuasidisc (S : Set ℂ) : Prop :=
  ∃ (K : ℝ) (e : ℂ ≃ₜ ℂ), IsRingQuasiconformal K e ∧ e '' closedBall 0 1 = S

variable {K L : ℝ} {e : ℂ ≃ₜ ℂ}

/-- Either orientation of the annulus comparison may be used. -/
theorem IsRingQuasiconformal.symm (he : IsRingQuasiconformal K e) :
    IsRingQuasiconformal K e.symm :=
  ⟨he.1, MLC.Centers.Qc.symm (h := e) he.2⟩

/-- Increasing the allowed dilatation preserves the condition. -/
theorem IsRingQuasiconformal.mono (he : IsRingQuasiconformal K e) (hl : K ≤ L) :
    IsRingQuasiconformal L e := by
  refine ⟨he.1.trans hl, ?_⟩
  intro R S f g hr hs hf hi hg hj h
  have hm := he.2 R S f g hr hs hf hi hg hj h
  exact ⟨hm.1.trans (mul_le_mul_of_nonneg_right hl (Real.log_pos hs).le),
    hm.2.trans (mul_le_mul_of_nonneg_right hl (Real.log_pos hr).le)⟩

/-- The frontier of a closed quasidisc is a quasicircle. -/
theorem IsClosedQuasidisc.isQuasicircle_frontier {S : Set ℂ} (h : IsClosedQuasidisc S) :
    IsQuasicircle (frontier S) := by
  obtain ⟨K, e, he, rfl⟩ := h
  exact ⟨K, e, he, by rw [← e.image_frontier, frontier_closedBall _ one_ne_zero]⟩

end TopologyByExample
