/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactOrbitTraps
public import TopologyByExample.Theorems.OrbitClosures
public import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Topology.Maps.Basic

/-!
# Orbit closures in attracting basins

A return with derivative of norm less than one leaves a small ball
invariant. In a proper normed field the entire ball has bounded orbit.
If the map is open, the closure of every orbit attracted to this
cycle lies in the interior of the bounded-orbit locus.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Metric Topology

namespace TopologyByExample

/-- The interior of the bounded-orbit locus of a continuous open map
is completely invariant. -/
theorem map_mem_interior_boundedOrbitSet_iff {X : Type*} [TopologicalSpace X] [Bornology X]
    {f : X → X} (hf : Continuous f) (ho : IsOpenMap f) {x : X} :
    f x ∈ interior (boundedOrbitSet f) ↔ x ∈ interior (boundedOrbitSet f) := by
  have he : f ⁻¹' boundedOrbitSet f = boundedOrbitSet f :=
    Set.ext fun _ ↦ map_mem_boundedOrbitSet_iff
  change x ∈ f ⁻¹' interior (boundedOrbitSet f) ↔ _
  rw [ho.preimage_interior_eq_interior_preimage hf, he]

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜] {f : 𝕜 → 𝕜} {x y d : 𝕜} {p j : ℕ}

/-- An attracting fixed point has a neighbourhood on which distance
to the fixed point decreases strictly off the point itself. -/
theorem eventually_dist_lt_of_attracting (hf : HasDerivAt f d y) (hy : f y = y) (hd : ‖d‖ < 1) :
    ∀ᶠ z in 𝓝[≠] y, dist (f z) y < dist z y := by
  filter_upwards [hf.tendsto_slope.norm.eventually (gt_mem_nhds hd), self_mem_nhdsWithin]
    with z hz hzy
  rw [slope_def_field, hy, norm_div, div_lt_iff₀ (norm_sub_pos_iff.mpr hzy), one_mul] at hz
  rwa [dist_eq_norm, dist_eq_norm]

variable [ProperSpace 𝕜]

/-- An attracting periodic point is an interior point of the bounded-orbit locus. -/
theorem mem_interior_boundedOrbitSet_of_attracting (hf : Continuous f) (hp : 0 < p)
    (hy : f^[p] y = y) (h : HasDerivAt (f^[p]) d y) (hd : ‖d‖ < 1) :
    y ∈ interior (boundedOrbitSet f) := by
  have he := eventually_nhdsWithin_iff.mp (eventually_dist_lt_of_attracting h hy hd)
  obtain ⟨r, hr, hs⟩ := nhds_basis_closedBall.mem_iff.mp he
  have hm : MapsTo (f^[p]) (closedBall y r) (closedBall y r) := by
    intro z hz
    by_cases hzy : z = y
    · rw [hzy, hy]
      exact mem_closedBall_self hr.le
    exact mem_closedBall.mpr ((hs hz hzy).le.trans (mem_closedBall.mp hz))
  exact mem_interior_iff_mem_nhds.mpr (mem_of_superset (closedBall_mem_nhds y hr)
    (subset_boundedOrbitSet_of_mapsTo_iterate hf hp (isCompact_closedBall _ _) hm))

/-- An orbit attracted along a progression to an attracting cycle stays
away from the boundary even after taking its closure. -/
theorem closure_range_iterate_subset_interior_of_attracting (hf : Continuous f)
    (ho : IsOpenMap f) (hp : 0 < p) (hy : f^[p] y = y)
    (h : HasDerivAt (f^[p]) d y) (hd : ‖d‖ < 1)
    (ht : Tendsto (fun n : ℕ ↦ f^[p * n + j] x) atTop (𝓝 y)) :
    closure (range fun n : ℕ ↦ f^[n] x) ⊆ interior (boundedOrbitSet f) :=
  closure_range_iterate_subset_of_tendsto hf isOpen_interior
    (fun _ ↦ map_mem_interior_boundedOrbitSet_iff hf ho) hp
    (mem_interior_boundedOrbitSet_of_attracting hf hp hy h hd) ht

end TopologyByExample
