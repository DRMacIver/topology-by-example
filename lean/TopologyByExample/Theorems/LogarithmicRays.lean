/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Topology.UniformSpace.UniformConvergence

/-!
# Logarithmic parametrisation of external rays

Logarithmic radius turns powers into dilations. Uniform convergence
as the logarithmic radius tends to zero gives uniform radial limits
on the circle. Both statements hold for a map into an arbitrary
metric space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Filter Topology

namespace TopologyByExample

variable {Y : Type*} {φ : ℂ → Y} {G : Y → Y} {d : ℕ} {z : ℂ} {t : ℝ}

/-- Parametrise the image of a ray by the logarithm of the modulus. -/
noncomputable def logarithmicRay (φ : ℂ → Y) (t : ℝ) (z : ℂ) : Y := φ (Real.exp t • z)

/-- The logarithmic radius of the point on a unit ray. -/
theorem log_norm_exp_smul (t : ℝ) (hz : z ∈ sphere (0 : ℂ) 1) :
    Real.log ‖Real.exp t • z‖ = t := by
  rw [norm_smul, Real.norm_eq_abs, abs_of_pos (Real.exp_pos _),
    mem_sphere_zero_iff_norm.mp hz, mul_one, Real.log_exp]

/-- Positive time parametrises the exterior of the closed unit disc. -/
theorem one_lt_norm_exp_smul (ht : 0 < t) (hz : z ∈ sphere (0 : ℂ) 1) :
    1 < ‖Real.exp t • z‖ := by
  rw [norm_smul, Real.norm_eq_abs, abs_of_pos (Real.exp_pos _),
    mem_sphere_zero_iff_norm.mp hz, mul_one]
  exact Real.one_lt_exp_iff.mpr ht

/-- A power map in exterior coordinates multiplies time by its degree. -/
theorem map_logarithmicRay (he : ∀ w : ℂ, 1 < ‖w‖ → G (φ w) = φ (w ^ d))
    (ht : 0 < t) (hz : z ∈ sphere (0 : ℂ) 1) :
    G (logarithmicRay φ t z) = logarithmicRay φ (d * t) (z ^ d) := by
  unfold logarithmicRay
  rw [he _ (one_lt_norm_exp_smul ht hz), Real.exp_natCast_mul, smul_pow]

/-- Uniform landing can be checked in logarithmic coordinates. -/
theorem tendstoUniformlyOn_radial_of_log [PseudoMetricSpace Y] {g : ℂ → Y}
    (hg : TendstoUniformlyOn (logarithmicRay φ) g (𝓝[>] 0) (sphere 0 1)) :
    TendstoUniformlyOn (fun r : ℝ ↦ fun z ↦ φ (r • z)) g (𝓝[>] 1) (sphere 0 1) := by
  have hl : Tendsto Real.log (𝓝[>] 1) (𝓝[>] 0) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩
    · simpa using (Real.continuousAt_log one_ne_zero).continuousWithinAt
        (s := Ioi (1 : ℝ)) |>.tendsto
    · exact eventually_mem_nhdsWithin.mono fun _ hr ↦ Real.log_pos hr
  refine Metric.tendstoUniformlyOn_iff.mpr fun ε hε ↦ ?_
  filter_upwards [hl.eventually (Metric.tendstoUniformlyOn_iff.mp hg ε hε),
    self_mem_nhdsWithin] with r hr hr'
  simpa only [logarithmicRay, Real.exp_log (zero_lt_one.trans hr')] using hr

end TopologyByExample
