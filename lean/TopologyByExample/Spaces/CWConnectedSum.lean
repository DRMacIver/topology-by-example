/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWConnectedSumCells
public import TopologyByExample.Spaces.CWConnectedSumCharts
public import TopologyByExample.Spaces.CWConnectedSumEuler
public import TopologyByExample.Spaces.CWConnectedSumGroup
public import TopologyByExample.Theorems.LefschetzParity
import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# A homogeneous finite complex separating the two fixed-point properties

The connected sum of the complex projective plane with the product of
the circle and three-sphere has infinite cyclic fundamental group. Each
self-map with a homotopy left inverse has odd Lefschetz number and fixes
a point. Rotation of the circle retract gives a fixed-point-free self-map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CWConnectedSum.Projective

open CWComplexes ComplexPlane

attribute [local instance] plane_t2 plane_compact plane_homogeneous isCompact cw path

/-- The connected sum is nonempty. -/
theorem nonempty : Nonempty M := path.nonempty

/-- The connected sum is connected. -/
theorem connected : PreconnectedSpace M := inferInstance

/-- Each point has a four-dimensional Euclidean chart. -/
theorem charts : LocalModels.Charts M (Fin 4 → ℝ) := by
  have := euclSphere_homogeneous 1
  have := euclSphere_homogeneous 3
  have : HomogeneousSpace (EuclSphere 1 × EuclSphere 3) := PolishSpaces.prod_homogeneous
  exact CWConnectedSum.charts a b

/-- Local Euclidean motions act transitively on the connected sum. -/
theorem homogeneous : HomogeneousSpace M := by
  have := euclSphere_homogeneous 1
  have := euclSphere_homogeneous 3
  have : HomogeneousSpace (EuclSphere 1 × EuclSphere 3) := PolishSpaces.prod_homogeneous
  exact CWConnectedSum.homogeneous a b

/-- Every continuous self-map with a homotopy left inverse has a fixed point. -/
theorem fixed_of_left_inverse (f g : C(M, M)) (h : (g.comp f).Homotopic (ContinuousMap.id M)) :
    ∃ x, f x = x :=
  fixedPoint_of_odd_euler (euler ℚ) odd_one (rank_le ℚ) f g h

/-- In particular every homeomorphism has a fixed point. -/
theorem fixedHomeomorphism : HomeomorphismFixedPointProperty M :=
  homeomorphismFixedPoint_of_odd_euler (euler ℚ) odd_one (rank_le ℚ)

/-- A homogeneous compact connected complex with infinite fundamental group
on which every homeomorphism has a fixed point. -/
theorem exists_infinite_fundamental_group :
    ∃ (X : Type) (_ : TopologicalSpace X), CWComplexSpace X ∧ PreconnectedSpace X ∧
      CompactSpace X ∧ ¬FiniteFundamentalGroupSpace X ∧ HomogeneousSpace X ∧
      HomeomorphismFixedPointProperty X :=
  ⟨M, inferInstance, cw, connected, isCompact, infinite, homogeneous, fixedHomeomorphism⟩

/-- A homogeneous compact connected complex on which fixed points are
unavoidable for homeomorphisms but avoidable for continuous self-maps. -/
theorem exists_separating_fixed_point_properties :
    ∃ (X : Type) (_ : TopologicalSpace X), CWComplexSpace X ∧ PreconnectedSpace X ∧
      CompactSpace X ∧ ¬FixedPointProperty X ∧ HomogeneousSpace X ∧
      HomeomorphismFixedPointProperty X :=
  ⟨M, inferInstance, cw, connected, isCompact, noFixedPoint, homogeneous, fixedHomeomorphism⟩

end TopologyByExample.CWConnectedSum.Projective
