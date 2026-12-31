/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SphChart
public import TopologyByExample.Theorems.SevenSphere.Killing
import Mathlib.Analysis.Calculus.Deriv.Star

/-!
# The Killing form of a compact group with trivial centre

Let `σ` be a faithful unitary representation of a group `K`. The differential `B` of `σ` along a
one-parameter subgroup satisfies `B* = -B`, so that the real part of the trace of `B* * C` is an
inner product on the Lie algebra for which all maps `ad X` are skew. Hence the trace of `ad X ^ 2`
is negative unless `ad X = 0`, and the Killing form is nondegenerate if the centre of the Lie
algebra is trivial.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Codex (OpenAI's AI model) adapted it under the direction of David R. MacIver.
-/

public section

open Set Function Filter Topology Module
open TopologyByExample.OpenProblems.Solutions.TbeOp0322
open TopologyByExample.OpenProblems.Resolved.LieGroups
open scoped Matrix.Norms.L2Operator

namespace TopologyByExample.OpenProblems.Resolved.SevenSphere

variable {K : Type} [Group K] [TopologicalSpace K] [IsTopologicalGroup K] [T2Space K]
  {L : EscapeLength K} {D : Flat.Control L} {ι : Type} [Fintype ι] [DecidableEq ι]
  {σ : K →* Matrix ι ι ℂ}

omit [IsTopologicalGroup K] [T2Space K] in
/-- The differentials of a unitary representation are skew-adjoint. -/
theorem star_diff (hσ : Continuous σ) (hu : ∀ x, star (σ x) = σ x⁻¹) (X : Lie D) :
    star (Lie.diff hσ X) = -Lie.diff hσ X := by
  have h1 := (Lie.hasDerivAt_rep hσ X).star
  have h2 : HasDerivAt (fun t : ℝ ↦ σ (X (-t))) (-Lie.diff hσ X) 0 := by
    have h3 : HasDerivAt (fun t ↦ σ (X t)) (Lie.diff hσ X) (-0) := by
      rw [neg_zero]
      exact Lie.hasDerivAt_rep hσ X
    have h5 := h3.scomp 0 (hasDerivAt_neg (0 : ℝ))
    rw [neg_smul, one_smul] at h5
    exact h5
  refine h1.unique (h2.congr_of_eventuallyEq (Eventually.of_forall fun t ↦ ?_))
  change star (σ (X t)) = σ (X (-t))
  rw [hu, OneParam.map_neg X]

/-- The Killing form is nondegenerate if the centre is trivial. -/
theorem killingForm_nondegenerate (hσ : Continuous σ) (hi : Injective σ)
    (hu : ∀ x, star (σ x) = σ x⁻¹)
    (hc : ∀ X : Lie D, (∀ Y : Lie D, ⁅Y, X⁆ = 0) → X = 0) :
    (killingForm ℝ (Lie D)).Nondegenerate := by
  exact TopologyByExample.SevenSphere.killingForm_nondegenerate
    (Lie.diffL (D := D) hσ).toLinearMap (diff_injective hσ hi)
    (star_diff hσ hu) (Lie.diff_bracket hσ) hc

end TopologyByExample.OpenProblems.Resolved.SevenSphere
