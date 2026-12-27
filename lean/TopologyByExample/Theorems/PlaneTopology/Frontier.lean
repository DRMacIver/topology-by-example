/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierDomains
public import TopologyByExample.Theorems.PlaneTopology.FrontierLanding
public import TopologyByExample.Theorems.PlaneTopology.FrontierPuncture
public import TopologyByExample.Theorems.PlaneTopology.FrontierRays
public import TopologyByExample.Theorems.PlaneTopology.FrontierRotation
public import TopologyByExample.Theorems.PlaneTopology.FrontierSectors
public import TopologyByExample.Theorems.PlaneTopology.FrontierUniformization

/-!
# Boundaries and exterior maps of planar continua

This interface combines Torhorst's theorem, exterior uniformisation and
uniform landing of rays. None of the results depends on complex dynamics.

* `locallyConnectedSpace_frontier_iff_closures` works in every proper real
  normed space. The frontier of any subset is locally connected precisely
  when the closures of both that subset and its complement are locally
  connected.
* `torhorst` gives connectedness and local connectedness of each
  complementary domain's frontier.
* `exists_continuous_exterior_uniformization` supplies an exterior map
  suitable for constructing retractions onto a full continuum. By
  `existsUnique_rotation_of_continuous_exterior_uniformizations`, any two
  such maps differ by one rotation, right up to the unit circle.
* `isPreconnected_sdiff_singleton_iff_existsUnique_external_ray` identifies
  the boundary points at which exactly one external ray lands. These are
  precisely the non-cut points of the compactum. The frontier detects
  cut points even without local connectedness by
  `isPreconnected_frontier_sdiff_singleton_iff_of_isPreconnected_compl`.
* `bijOn_connectedComponentIn_sphere_sdiff_preimage_of_exterior` identifies
  the components after deleting a boundary point with the sectors between
  directions landing at that point.
* `encard_connectedComponentIn_sdiff_singleton_eq_external_rays` counts
  the components after deletion by counting the directions of landing rays,
  with both counts infinite if either is infinite.
* `countable_setOf_two_lt_encard_external_rays` shows that only countably
  many points are the landing point of at least three external rays.
* `exists_periodic_landing_of_locallyConnectedSpace` gives a continuous
  angular parametrisation of the boundary, approached uniformly from the
  exterior. The final equivalence characterises local connectedness by the
  existence of this uniform limit.

The general frontier criterion uses lifting through the circle covering.
The planar arguments use the Tau Ceti formalisation of Janiszewski's plane
separation theorem, Riemann mapping and the length–area inequality. The use of a
larger locally connected set containing the frontier is also found in
formal work on Carathéodory extension in the projects `kirill-kondrashov/mlc`
and `KaarelKurik/mandelbrot-mlc`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Filter Metric Set Topology

namespace TopologyByExample

variable {K : Set ℂ}

/-- **Torhorst's theorem.** The boundary of any complementary domain of a
locally connected planar continuum is a locally connected continuum. -/
theorem torhorst
    (hK : IsCompact K) (hc : IsConnected K) [LocallyConnectedSpace K]
    {x : ℂ} (hx : x ∉ K) :
    IsConnected (frontier (connectedComponentIn Kᶜ x)) ∧
      LocallyConnectedSpace (frontier (connectedComponentIn Kᶜ x)) :=
  ⟨isConnected_frontier_connectedComponentIn_compl hc hx,
    locallyConnectedSpace_frontier_connectedComponentIn_compl hK hc.isPreconnected x⟩

/-- A nondegenerate full locally connected planar continuum admits a
conformal exterior parametrisation continuous up to the unit circle. -/
theorem exists_continuous_exterior_uniformization
    (hK : IsCompact K) (hc : IsPreconnected K) (hu : IsPreconnected Kᶜ)
    (hn : K.Nontrivial) [LocallyConnectedSpace K] :
    ∃ F : ℂ → ℂ, ContinuousOn F {z | 1 ≤ ‖z‖} ∧
      DifferentiableOn ℂ F {z | 1 < ‖z‖} ∧ BijOn F {z | 1 < ‖z‖} Kᶜ ∧
      Tendsto F (cobounded ℂ) (cobounded ℂ) ∧ F '' sphere 0 1 = frontier K := by
  obtain ⟨φ, hd, hb, ht⟩ := exists_exterior_uniformization hK hc hu hn
  obtain ⟨F, hF, he, hs⟩ := exists_continuousOn_exterior_eqOn_of_locallyConnectedSpace
    hK hd hb.injOn hb.image_eq ht
  obtain ⟨hdF, hbF, htF⟩ := exterior_uniformization_of_eqOn hd hb ht he
  exact ⟨F, hF, hdF, hbF, htF, hs⟩

/-- A nondegenerate full locally connected planar continuum has Jordan
boundary if and only if it has no cut points. -/
theorem isJordanCurve_frontier_iff_no_cut_points
    (hK : IsCompact K) (hc : IsPreconnected K) (hu : IsPreconnected Kᶜ)
    (hn : K.Nontrivial) [LocallyConnectedSpace K] :
    TauCeti.IsJordanCurve (frontier K) ↔ ∀ p ∈ K, IsPreconnected (K \ {p}) := by
  obtain ⟨F, hF, hd, hb, ht, -⟩ := exists_continuous_exterior_uniformization hK hc hu hn
  exact isJordanCurve_frontier_iff_no_cut_points_of_exterior hK.isClosed hF hd hb ht

end TopologyByExample
