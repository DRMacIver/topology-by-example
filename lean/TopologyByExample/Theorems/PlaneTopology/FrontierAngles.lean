/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierRadial
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleMap
import Mathlib.MeasureTheory.Integral.CircleIntegral

/-!
# Uniform radial convergence in angle coordinates

Uniform convergence of radial values over the unit circle is equivalent
to uniform convergence over all real angles in radians. A continuous
limiting trace on the circle thus gives a continuous periodic curve
traversing the entire trace in a single period.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Metric Set Topology
open scoped Real

namespace TopologyByExample

variable {Y : Type*} [MetricSpace Y] {f g : ℂ → Y} {l : Filter ℝ}

/-- Scaling a unit direction produces the point at that angle and radius. -/
theorem smul_circleMap_zero_one (r θ : ℝ) :
    r • circleMap 0 1 θ = circleMap 0 r θ := by
  rw [Complex.real_smul, circleMap_zero, circleMap_zero, Complex.ofReal_one, one_mul]

/-- Uniform radial convergence in all directions implies uniform convergence
over real angles to the same trace expressed in angle coordinates. -/
theorem tendstoUniformly_circleMap_of_tendstoUniformlyOn_radial
    (h : TendstoUniformlyOn (fun r : ℝ ↦ fun z ↦ f (r • z)) g l (sphere 0 1)) :
    TendstoUniformly (fun r θ ↦ f (circleMap 0 r θ)) (g ∘ circleMap 0 1) l := by
  rw [Metric.tendstoUniformly_iff]
  intro ε hε
  filter_upwards [Metric.tendstoUniformlyOn_iff.mp h ε hε] with r hr
  intro θ
  rw [Function.comp_apply, ← smul_circleMap_zero_one r θ]
  exact hr _ (circleMap_mem_sphere _ zero_le_one θ)

/-- The existence of a uniform radial limit is independent of the choice
between unit directions and angle coordinates. -/
theorem exists_tendstoUniformly_circleMap_iff_radial (f : ℂ → Y) (l : Filter ℝ) :
    (∃ γ : ℝ → Y, TendstoUniformly (fun r θ ↦ f (circleMap 0 r θ)) γ l) ↔
      ∃ g : ℂ → Y, TendstoUniformlyOn (fun r : ℝ ↦ fun z ↦ f (r • z)) g l (sphere 0 1) := by
  constructor
  · rintro ⟨γ, h⟩
    refine ⟨fun z ↦ γ z.arg, Metric.tendstoUniformlyOn_iff.mpr fun ε hε ↦ ?_⟩
    filter_upwards [Metric.tendstoUniformly_iff.mp h ε hε] with r hr
    intro z hz
    have he : circleMap 0 1 z.arg = z := by
      rw [← mem_sphere_zero_iff_norm.mp hz, circleMap_zero_norm_arg]
    have hv := hr z.arg
    rwa [← smul_circleMap_zero_one, he] at hv
  · rintro ⟨g, h⟩
    exact ⟨_, tendstoUniformly_circleMap_of_tendstoUniformlyOn_radial h⟩

/-- A continuous radial limit parametrises its image by a continuous
periodic curve obtained as a uniform limit over all angles. -/
theorem exists_periodic_curve_of_tendstoUniformlyOn_radial
    (hc : ContinuousOn g (sphere 0 1))
    (h : TendstoUniformlyOn (fun r : ℝ ↦ fun z ↦ f (r • z)) g l (sphere 0 1)) :
    ∃ γ : ℝ → Y, Continuous γ ∧ Function.Periodic γ (2 * π) ∧
      γ '' Icc 0 (2 * π) = g '' sphere 0 1 ∧
      TendstoUniformly (fun r θ ↦ f (circleMap 0 r θ)) γ l := by
  refine ⟨g ∘ circleMap 0 1,
    hc.comp_continuous (continuous_circleMap _ _) (circleMap_mem_sphere _ zero_le_one),
    (periodic_circleMap _ _).comp g, ?_, tendstoUniformly_circleMap_of_tendstoUniformlyOn_radial h⟩
  have him := (periodic_circleMap 0 1).image_Icc Real.two_pi_pos 0
  rw [zero_add, range_circleMap, abs_one] at him
  rw [image_comp, him]

end TopologyByExample
