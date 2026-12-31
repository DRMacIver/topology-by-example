/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.OpenPartialHomeomorph.Continuity
public import TauCetiPlane.Analysis.Complex.PlaneSeparation.Inside
import Mathlib.Analysis.Normed.Module.Convex

/-!
# The image of a closed disc under a plane chart

A chart defined on the whole closed disc sends it onto the filled hull
of the image circle. This identifies the complementary domain where an
extension can be constructed by conformal mapping.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric TauCeti Topology Filter

namespace TopologyByExample.FixedPointIndex.Surface

variable {e : OpenPartialHomeomorph ℂ ℂ}

theorem interior_chart_image {K : Set ℂ} (hk : K ⊆ e.source) :
    interior (e '' K) = e '' interior K := by
  refine Subset.antisymm ?_ (interior_maximal (image_mono interior_subset)
    (e.isOpen_image_of_subset_source isOpen_interior (interior_subset.trans hk)))
  intro y hy
  obtain ⟨x, hx, rfl⟩ := interior_subset hy
  have he := e.symm.image_mem_nhds (e.map_source (hk hx))
    (mem_interior_iff_mem_nhds.mp hy)
  rw [e.left_inv (hk hx)] at he
  refine ⟨x, mem_interior_iff_mem_nhds.mpr (mem_of_superset he ?_), rfl⟩
  rintro _ ⟨_, ⟨z, hz, rfl⟩, rfl⟩
  rwa [e.left_inv (hk hz)]

theorem disc_frontier (h : closedBall 0 1 ⊆ e.source) :
    frontier (e '' closedBall 0 1) = e '' sphere 0 1 := by
  have hc := (isCompact_closedBall _ _).image_of_continuousOn (e.continuousOn.mono h)
  rw [frontier, hc.isClosed.closure_eq, interior_chart_image h,
    interior_closedBall _ one_ne_zero,
    ← (e.injOn.mono h).image_sdiff_subset ball_subset_closedBall, closedBall_sdiff_ball]

theorem disc_filledHull (h : closedBall 0 1 ⊆ e.source) :
    filledHull (e '' sphere 0 1) = e '' closedBall 0 1 := by
  have hc := (isCompact_closedBall _ _).image_of_continuousOn (e.continuousOn.mono h)
  have hs := sphere_subset_closedBall.trans h
  have hj := (isJordanCurve_sphere (0 : ℂ) zero_lt_one).image
    (e.continuousOn.mono hs) (e.injOn.mono hs)
  rw [← disc_frontier h] at hj ⊢
  refine hj.filledHull_frontier_eq hc ?_
  rw [interior_chart_image h, interior_closedBall _ one_ne_zero]
  exact ⟨_, mem_image_of_mem _ (mem_ball_self zero_lt_one)⟩

end TopologyByExample.FixedPointIndex.Surface
