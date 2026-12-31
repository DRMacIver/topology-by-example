/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceAtlas
import Mathlib.Tactic.NormNum

/-!
# Smooth scalar functions on part of a surface

These functions are defined and continuous everywhere. The second
derivative condition applies only on the domain of the atlas.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

namespace Atlas

variable {X : Type*} [TopologicalSpace X] (A : Atlas X)

/-- A continuous real function, twice continuously differentiable in the atlas. -/
structure Smooth (f : X → ℝ) : Prop where
  /-- Continuity, also outside the domain of the atlas. -/
  continuous : Continuous f
  /-- Smoothness in each chart. -/
  chart : ∀ e ∈ A.charts, ∀ z ∈ e.target, ContDiffAt ℝ 2 (f ∘ e.symm) z

/-- At a point of the level set at one, the derivative in some chart
must be nonzero. This condition is vacuous away from that level. -/
def Good (f : X → ℝ) (x : X) : Prop :=
  f x ≠ 1 ∨ ∃ e ∈ A.charts, x ∈ e.source ∧ fderiv ℝ (f ∘ e.symm) (e x) ≠ 0

variable {A} {f g : X → ℝ}

theorem Smooth.const (c : ℝ) : A.Smooth fun _ ↦ c :=
  ⟨continuous_const, fun _ _ _ _ ↦ contDiffAt_const⟩

theorem Smooth.add (hf : A.Smooth f) (hg : A.Smooth g) : A.Smooth fun x ↦ f x + g x :=
  ⟨hf.continuous.add hg.continuous, fun e he z hz ↦ (hf.chart e he z hz).add (hg.chart e he z hz)⟩

theorem Smooth.scale (hf : A.Smooth f) (c : ℝ) : A.Smooth fun x ↦ c * f x :=
  ⟨continuous_const.mul hf.continuous, fun e he z hz ↦
    contDiffAt_const.mul (hf.chart e he z hz)⟩

theorem Smooth.of_chart [T2Space X] {e : Chart X} (he : e ∈ A.charts)
    {S : Set X} (hs : IsCompact S) (heS : S ⊆ e.source) (h0 : ∀ x ∉ S, f x = 0)
    {u : ℂ → ℝ} (hu : ContDiff ℝ 2 u) (h : ∀ x ∈ e.source, f x = u (e x)) :
    A.Smooth f := by
  have hzero (x : X) (hx : x ∉ e.source) : f =ᶠ[𝓝 x] fun _ ↦ 0 := by
    filter_upwards [hs.isClosed.isOpen_compl.mem_nhds (mt (@heS x) hx)] with y hy
    exact h0 y hy
  constructor
  · refine continuous_iff_continuousAt.mpr fun x ↦ ?_
    by_cases hx : x ∈ e.source
    · refine (hu.continuous.continuousAt.comp (e.continuousAt hx)).congr ?_
      filter_upwards [e.open_source.mem_nhds hx] with y hy
      exact (h y hy).symm
    · exact continuousAt_const.congr (hzero x hx).symm
  intro d hd z hz
  by_cases hx : d.symm z ∈ e.source
  · have hr := (A.fits d hd e he (d.symm z) (d.map_target hz) hx).change
    rw [d.right_inv hz] at hr
    refine (hu.contDiffAt.comp z hr.smooth).congr_of_eventuallyEq ?_
    filter_upwards [(d.continuousAt_symm hz).eventually (e.open_source.mem_nhds hx)]
      with y hy
    exact h (d.symm y) hy
  · exact contDiffAt_const.congr_of_eventuallyEq
      ((d.continuousAt_symm hz).eventually (hzero (d.symm z) hx))

end Atlas

end TopologyByExample.FixedPointIndex.Surface
