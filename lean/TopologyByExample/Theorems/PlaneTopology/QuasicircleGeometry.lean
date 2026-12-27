/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormedBoundedTurning
public import TopologyByExample.Theorems.PlaneTopology.QuasiconformalBounds
public import TauCetiPlane.Topology.JordanCurve.Basic
import TauCetiPlane.Analysis.Normed.Module.Ball.Exterior
import TopologyByExample.Theorems.RelativeDistance
import TopologyByExample.Theorems.NonseparatingFrontiers
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Bounded turning of quasicircles and closed quasidiscs

The relative distance estimate for the inverse of a plane
quasiconformal map controls arbitrary distance ratios for the
forward map. In particular, bounded turning is invariant under
quasiconformal changes of coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Metric Set TauCeti

namespace TopologyByExample

variable {K : ℝ} {e : ℂ ≃ₜ ℂ} {S : Set ℂ}

/-- Relative distance control at every scale for a quasiconformal
map of the plane. -/
theorem IsRingQuasiconformal.exists_scale (he : IsRingQuasiconformal K e)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ r > 0, ∀ a b z, dist z a ≤ r * dist b a →
      dist (e z) (e a) ≤ ε * dist (e b) (e a) := by
  obtain ⟨δ, hd, h⟩ := exists_relative_distance_bound he.1
  exact exists_dist_scale_of_halving hd.1 (h e he) hε

/-- Bounded distance ratios stay bounded. -/
theorem IsRingQuasiconformal.exists_ratio (he : IsRingQuasiconformal K e)
    {C : ℝ} (hc : 1 ≤ C) :
    ∃ D : ℝ, 1 ≤ D ∧ ∀ x y z, dist z x ≤ C * dist y x →
      dist (e z) (e x) ≤ D * dist (e y) (e x) := by
  obtain ⟨δ, hd, h⟩ := exists_relative_distance_bound he.1
  exact exists_dist_ratio_of_inverse_halving (e := e.toEquiv) hd.1 (h e.symm he.symm) hc

/-- Quasiconformal images of bounded turning sets have bounded turning. -/
theorem IsRingQuasiconformal.isBoundedTurning_image (he : IsRingQuasiconformal K e)
    (h : IsBoundedTurning S) : IsBoundedTurning (e '' S) := by
  apply h.image e.continuous.continuousOn
  intro C hc
  obtain ⟨D, hd, h⟩ := he.exists_ratio hc
  exact ⟨D, hd, fun x _ y _ z _ ↦ h x y z⟩

/-- Every quasicircle is a Jordan curve. -/
theorem IsQuasicircle.isJordanCurve (h : IsQuasicircle S) : IsJordanCurve S := by
  obtain ⟨_, e, -, rfl⟩ := h
  exact (isJordanCurve_sphere 0 one_pos).image_homeomorph e

/-- Every quasicircle has bounded turning. -/
theorem IsQuasicircle.isBoundedTurning (h : IsQuasicircle S) : IsBoundedTurning S := by
  obtain ⟨_, _, he, rfl⟩ := h
  exact he.isBoundedTurning_image (isBoundedTurning_unitSphere
    (by rw [Complex.rank_real_complex]; exact Cardinal.one_lt_two))

/-- Every closed quasidisc has bounded turning. -/
theorem IsClosedQuasidisc.isBoundedTurning (h : IsClosedQuasidisc S) : IsBoundedTurning S := by
  obtain ⟨_, _, he, rfl⟩ := h
  exact he.isBoundedTurning_image (isBoundedTurning_of_convex (convex_closedBall ..))

/-- A full compact subset of the plane with quasicircular frontier
is the corresponding closed quasidisc. -/
theorem IsQuasicircle.isClosedQuasidisc (h : IsQuasicircle (frontier S))
    (hs : IsCompact S) (hc : IsPreconnected Sᶜ) : IsClosedQuasidisc S := by
  obtain ⟨K, e, he, hf⟩ := h
  refine ⟨K, e, he, image_eq_of_image_frontier_eq_of_preconnected_compl
    (isCompact_closedBall ..) hs ?_ hc (by rwa [frontier_closedBall _ one_ne_zero])⟩
  exact (isPathConnected_compl_closedBall
    (by rw [Complex.rank_real_complex]; exact Cardinal.one_lt_two) _ _).isConnected.isPreconnected

end TopologyByExample
