/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.JordanDiscs
import TauCetiPlane.Analysis.Complex.PlaneSeparation.JordanCurve
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Analysis.Convex.StrictConvexSpace
import Mathlib.Analysis.InnerProductSpace.Convex

/-!
# Joining boundary points through an open disc

In the plane, the image of an open disc under an ambient homeomorphism
admits a crosscut between any two distinct boundary points. A straight
chord in the original coordinates gives a compact connected set with
connected complement which meets the frontier only at its ends.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Topology

namespace TopologyByExample

variable {U : Set ℂ} {p q : ℂ}

/-- Join two distinct boundary points by a nonseparating continuum
whose other points all lie in the open disc. -/
theorem exists_full_crosscut_of_ball (e : ℂ ≃ₜ ℂ)
    (he : e '' ball 0 1 = U) (hp : p ∈ frontier U) (hq : q ∈ frontier U) (hne : p ≠ q) :
    ∃ A : Set ℂ, IsCompact A ∧ IsPreconnected A ∧ IsPreconnected Aᶜ ∧
      p ∈ A ∧ q ∈ A ∧ A ⊆ U ∪ {p, q} := by
  have hs : e '' sphere 0 1 = frontier U := by
    rw [← he, ← e.image_frontier, frontier_ball _ one_ne_zero]
  obtain ⟨x, hx, rfl⟩ := hs.ge hp
  obtain ⟨y, hy, rfl⟩ := hs.ge hq
  have hxy : x ≠ y := fun h ↦ hne (congrArg e h)
  let A := segment ℝ x y
  have hk : IsCompact A := by
    rw [show A = range (Path.segment x y) from (Path.range_segment _ _).symm]
    exact isCompact_range (Path.segment x y).continuous
  have hc : IsPreconnected A := (convex_segment x y).isPreconnected
  have hu : IsConnected Aᶜ := by
    rw [show A = range (Path.segment x y) from (Path.range_segment _ _).symm]
    exact (Path.segment x y).isConnected_compl_range_of_injective (Path.segment_injective_of_ne hxy)
  refine ⟨e '' A, hk.image e.continuous,
    hc.image _ e.continuous.continuousOn, ?_, mem_image_of_mem _ (left_mem_segment _ _ _),
    mem_image_of_mem _ (right_mem_segment _ _ _), ?_⟩
  · rw [← e.image_compl]
    exact hu.isPreconnected.image _ e.continuous.continuousOn
  rintro _ ⟨z, hz, rfl⟩
  by_cases hxz : x = z
  · exact Or.inr (Or.inl (congrArg e hxz.symm))
  by_cases hyz : y = z
  · exact Or.inr (Or.inr (congrArg e hyz.symm))
  have h : z ∈ ball (0 : ℂ) 1 :=
    openSegment_subset_ball_of_ne (sphere_subset_closedBall hx) (sphere_subset_closedBall hy)
      hxy (mem_openSegment_of_ne_left_right hxz hyz hz)
  exact Or.inl (he.le (mem_image_of_mem _ h))

end TopologyByExample
