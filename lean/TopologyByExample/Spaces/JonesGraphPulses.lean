/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphDisplacements
public import Mathlib.Analysis.Calculus.Deriv.Support
public import Mathlib.Analysis.Calculus.ContDiff.Deriv
public import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct

/-!
# Local perturbation directions for drafts

A compactly supported C¹ function can be added independently to
the horizontal displacement or to either affine coefficient. Each
such change is continuous in its amplitude.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

noncomputable section

/-- A C¹ real function with compact support. -/
structure Pulse where
  /-- The perturbation profile. -/
  f : ℝ → ℝ
  smooth : ContDiff ℝ 1 f
  compact : HasCompactSupport f

namespace Pulse

variable (b : Pulse)

/-- The bounded function underlying the perturbation. -/
def value : BC := ofCompactSupport b.f b.smooth.continuous b.compact

/-- Its bounded derivative. -/
def slope : BC := ofCompactSupport (deriv b.f) b.smooth.continuous_deriv_one b.compact.deriv

/-- Displacement of the three coefficients by independent multiples of the pulse. -/
def direction (t : ℝ × ℝ × ℝ) : Displacement :=
  ⟨((t.1 • b.value, t.1 • b.slope), t.2.1 • b.value, t.2.2 • b.value),
    fun x ↦ (b.smooth.differentiable one_ne_zero x).hasDerivAt.const_mul _⟩

theorem continuous_direction : Continuous b.direction := by
  have hp : Continuous (fun t : ℝ × ℝ × ℝ ↦
      ((t.1 • b.value, t.1 • b.slope), t.2.1 • b.value, t.2.2 • b.value)) :=
    ((continuous_fst.smul continuous_const).prodMk (continuous_fst.smul continuous_const)).prodMk
      ((continuous_snd.fst.smul continuous_const).prodMk (continuous_snd.snd.smul continuous_const))
  exact hp.subtype_mk _

@[simp] theorem direction_zero : b.direction 0 = 0 := by
  apply Subtype.ext
  change (((0 : ℝ) • b.value, (0 : ℝ) • b.slope), (0 : ℝ) • b.value, (0 : ℝ) • b.value) =
    (0 : Data)
  simp

/-- A bump supported in a prescribed neighbourhood, constant one near its centre. -/
theorem at_point {x : ℝ} {U : Set ℝ} (hu : U ∈ 𝓝 x) :
    ∃ b : Pulse, tsupport b.f ⊆ U ∧ ∀ᶠ y in 𝓝 x, b.f y = 1 := by
  obtain ⟨ε, hε, hs⟩ := Metric.nhds_basis_closedBall.mem_iff.mp hu
  let c : ContDiffBump x := ⟨ε / 2, ε, half_pos hε, half_lt_self hε⟩
  refine ⟨⟨c, c.contDiff, c.hasCompactSupport⟩, ?_, c.eventuallyEq_one⟩
  exact c.tsupport_eq.subset.trans hs

end Pulse

end

end TopologyByExample.JonesGraph
