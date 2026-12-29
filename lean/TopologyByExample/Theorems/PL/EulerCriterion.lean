/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.ClosedThree
import all TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.TinyBundle042
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The Euler obstruction to an isotopy in all dimensions

The remaining dimension in the topological argument admits a triangulation.
This completes the isotopy criterion and rules out the homeomorphism
fixed-point property for homogeneous compact CW complexes with Euler
characteristic zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [CWComplexSpace X]

namespace FixedPointIndex

/-- On a nonempty connected closed topological manifold with a CW structure,
the identity is isotopic to a fixed-point-free homeomorphism exactly when
the Euler characteristic vanishes. -/
theorem isotopy_iff_eulerCharacteristicZero_of_manifold [ConnectedSpace X]
    (h : LocalModels.Manifold false X) :
    (∃ H : Isotopy X, ∀ x, H.map 1 x ≠ x) ↔ EulerCharacteristicZeroSpace X := by
  have := h.2.1
  obtain ⟨d, hd⟩ := h.1.out
  change ∀ x : X, LocalModels.At x (Fin d → ℝ) at hd
  by_cases he : d = 3
  · subst d
    exact (PL.finitelyTriangulable_of_three hd).isotopy_iff_eulerCharacteristicZero hd
  exact isotopy_iff_eulerCharacteristicZero_of_ne_three he hd

/-- For a connected homogeneous compact CW complex the same criterion
holds without any atlas as input. -/
theorem isotopy_iff_eulerCharacteristicZero_of_homogeneous [ConnectedSpace X]
    [HomogeneousSpace X] :
    (∃ H : Isotopy X, ∀ x, H.map 1 x ≠ x) ↔ EulerCharacteristicZeroSpace X :=
  isotopy_iff_eulerCharacteristicZero_of_manifold CWComplexes.cw_compact_homogeneous_manifold

assert_standard_axioms isotopy_iff_eulerCharacteristicZero_of_manifold
assert_standard_axioms isotopy_iff_eulerCharacteristicZero_of_homogeneous

end FixedPointIndex

/-- A homogeneous compact CW complex of Euler characteristic zero has a
fixed-point-free homeomorphism, with no connectedness assumption. -/
theorem CWComplexes.cw_compact_homogeneous_eulerCharacteristicZero_not_hfpp
    [HomogeneousSpace X] [hχ : EulerCharacteristicZeroSpace X] :
    ¬HomeomorphismFixedPointProperty X := by
  intro hF
  obtain ⟨x, -⟩ := hF.out (.refl X)
  have : PreconnectedSpace X :=
    HomeoGroups.preconnectedSpace_of_compact_homogeneous_homeomorphismFixedPointProperty
  have : ConnectedSpace X := ⟨⟨x⟩⟩
  obtain ⟨H, hH⟩ := FixedPointIndex.isotopy_iff_eulerCharacteristicZero_of_homogeneous.mpr hχ
  obtain ⟨y, hy⟩ := hF.out (H.map 1)
  exact hH y hy

assert_standard_axioms
  CWComplexes.cw_compact_homogeneous_eulerCharacteristicZero_not_hfpp

end TopologyByExample
