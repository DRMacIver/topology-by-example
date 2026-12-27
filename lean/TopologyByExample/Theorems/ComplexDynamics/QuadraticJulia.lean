/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements
import TauCetiPlane.Analysis.Normed.Module.DiamFrontier
import TopologyByExample.Theorems.PlaneTopology.FrontierCover
import Mathlib.Algebra.Ring.CharZero

/-!
# Connectivity and diameter of quadratic Julia sets

Fullness relates the connectivity of the filled set to that of the Julia set,
its frontier. Even when the critical point escapes, the two sets are nontrivial
and have the same diameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Bornology

namespace TopologyByExample

variable {c : ℂ}

/-- For each parameter the filled Julia set has at least two points. -/
theorem nontrivial_filledJuliaSet (c : ℂ) : (filledJuliaSet c).Nontrivial := by
  obtain ⟨z, hz⟩ := exists_quadraticMap_fixed c
  have hm : z ∈ filledJuliaSet c :=
    subset_boundedOrbitSet isBounded_singleton
      (show MapsTo (quadraticMap c) {z} {z} from mapsTo_singleton.mpr hz) (mem_singleton _)
  by_cases h : z = 0
  · subst z
    have hc : c = 0 := by simpa [quadraticMap, MLC.f] using hz
    subst c
    have one : MapsTo (quadraticMap 0) {1} {1} :=
      mapsTo_singleton.mpr (by simp [quadraticMap, MLC.f])
    exact ⟨_, hm, 1, subset_boundedOrbitSet isBounded_singleton one (mem_singleton _), zero_ne_one⟩
  exact ⟨-z, neg_mem_filledJuliaSet_iff.mpr hm, _, hm, mt CharZero.neg_eq_self_iff.mp h⟩

/-- The diameter of the Julia set equals that of the filled Julia set. -/
theorem diam_juliaSet (c : ℂ) : diam (juliaSet c) = diam (filledJuliaSet c) :=
  TauCeti.diam_frontier (isCompact_filledJuliaSet c).isBounded

/-- The diameter of the Julia set is always positive. -/
theorem diam_juliaSet_pos (c : ℂ) : 0 < diam (juliaSet c) := by
  rw [diam_juliaSet]
  exact diam_pos (nontrivial_filledJuliaSet c) (isCompact_filledJuliaSet c).isBounded

/-- The Julia set always has at least two points. -/
theorem nontrivial_juliaSet (c : ℂ) : (juliaSet c).Nontrivial :=
  Set.not_subsingleton_iff.mp fun h ↦ (diam_juliaSet_pos c).ne' (diam_subsingleton h)

/-- A quadratic has connected Julia set exactly when its filled Julia set
is connected. The exterior is connected for every parameter. -/
theorem isConnected_juliaSet_iff_filledJuliaSet :
    IsConnected (juliaSet c) ↔ IsConnected (filledJuliaSet c) := by
  have hk := isCompact_filledJuliaSet c
  exact ⟨fun h ↦ ⟨nonempty_filledJuliaSet c,
    isPreconnected_of_frontier_subset h.isPreconnected Subset.rfl hk.isClosed.frontier_subset⟩,
    fun h ↦ ⟨(nontrivial_juliaSet c).nonempty, isPreconnected_frontier_of_isPreconnected_compl hk
      h.isPreconnected (isConnected_compl_filledJuliaSet c).isPreconnected⟩⟩

/-- A bounded critical orbit implies connectedness of the Julia set. -/
theorem isConnected_juliaSet_of_mem (hc : c ∈ mandelbrotSet) : IsConnected (juliaSet c) :=
  isConnected_juliaSet_iff_filledJuliaSet.mpr (isConnected_filledJuliaSet_of_mem hc)

end TopologyByExample
