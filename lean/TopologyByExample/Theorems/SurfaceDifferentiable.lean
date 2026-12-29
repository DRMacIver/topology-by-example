/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceSmoothing
public import Mathlib.Geometry.Manifold.IsManifold.Basic
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The differentiable structure of a compact surface

Choose a chart at each point of the constructed atlas. Regularity
of the changes of coordinates supplies a real C² manifold structure
modelled on the complex plane.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

open scoped Manifold

variable {X : Type*} [TopologicalSpace X]

/-- The surface atlas gives a real C² manifold structure. -/
theorem Smoothed.isManifold (h : Smoothed (univ : Set X)) :
    ∃ _ : ChartedSpace ℂ X, IsManifold 𝓘(ℝ, ℂ) 2 X := by
  obtain ⟨A, ha⟩ := h
  have he (x : X) : ∃ e ∈ A.charts, x ∈ e.source := ha (mem_univ x)
  choose e hm hs using he
  let c : ChartedSpace ℂ X := ⟨A.charts, e, hs, hm⟩
  refine ⟨c, isManifold_of_contDiffOn _ _ _ ?_⟩
  intro d g hd hg z hz
  have hx : z ∈ d.target := hz.1.1
  have hy : d.symm z ∈ g.source := hz.1.2
  have h' := (A.fits d hd g hg _ (d.map_target hx) hy).change.smooth
  rw [d.right_inv hx] at h'
  exact h'.contDiffWithinAt

/-- A compact Hausdorff space locally homeomorphic to the plane has
a C² manifold structure modelled on the real plane. -/
theorem differentiable_surface [T2Space X] [CompactSpace X]
    (h : ∀ x : X, ∃ e : Chart X, x ∈ e.source) :
    ∃ _ : ChartedSpace ℂ X, IsManifold 𝓘(ℝ, ℂ) 2 X :=
  (compact_surface h).isManifold

assert_standard_axioms differentiable_surface

end TopologyByExample.FixedPointIndex.Surface
