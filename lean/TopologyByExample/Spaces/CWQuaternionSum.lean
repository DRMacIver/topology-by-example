/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWQuaternionPlane
public import TopologyByExample.Spaces.CWConnectedSumHandle
public import TopologyByExample.Spaces.CWConnectedSumCharts
import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# A simply connected closed eight-manifold separating the fixed-point properties

Form the connected sum of the quaternionic projective plane with
the product of a three-sphere and a five-sphere. Each self-map with a
homotopy left inverse has a fixed point by the odd Euler characteristic
criterion. Antipodes on the three-sphere retract yield a continuous
self-map without fixed points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CWConnectedSum.Quaternionic

open CWComplexes CWManifolds QuaternionPlane

attribute [local instance] plane_t2 plane_compact plane_homogeneous

/-- The connected sum of the quaternionic projective plane with the
product of the three-sphere and the five-sphere. -/
abbrev M := Space a (productAttach 3 5)

/-- The lower skeleta and the overlap are simply connected. -/
theorem simplyConnected : SimplyConnectedSpace M := by
  have : SimplyConnectedSpace A :=
    line.toHomotopyEquiv.simplyConnectedSpace_iff.mpr (euclSphere_simplyConnected 2)
  have := axes_simple 1 3
  exact simple_of_skeleta a (productAttach 3 5)

attribute [local instance] simplyConnected

theorem nonempty : Nonempty M := inferInstance

theorem connected : PreconnectedSpace M := inferInstance

theorem isCompact : CompactSpace M := compact a (productAttach 3 5)

/-- Seven cells in dimensions zero, zero, one, three, four, five and eight. -/
theorem cw : CWComplexSpace M :=
  cw_of_sphere_product (m := 3) (n := 4) a line (by decide) (by decide) (by decide)

/-- Each point has an eight-dimensional Euclidean chart. -/
theorem charts : LocalModels.Charts M (Fin 8 → ℝ) := by
  have := euclSphere_homogeneous 3
  have := euclSphere_homogeneous 5
  have : HomogeneousSpace (EuclSphere 3 × EuclSphere 5) := PolishSpaces.prod_homogeneous
  exact CWConnectedSum.charts a (productAttach 3 5)

theorem homogeneous : HomogeneousSpace M := by
  have := euclSphere_homogeneous 3
  have := euclSphere_homogeneous 5
  have : HomogeneousSpace (EuclSphere 3 × EuclSphere 5) := PolishSpaces.prod_homogeneous
  exact CWConnectedSum.homogeneous a (productAttach 3 5)

/-- The three-sphere is a retract. -/
theorem three_retract :
    ∃ (i : C(EuclSphere 3, M)) (r : C(M, EuclSphere 3)), Function.LeftInverse r i :=
  ⟨sectionMap (m := 3) (n := 5) a, projection (m := 3) (n := 5) a,
    projection_section (m := 3) (n := 5) a⟩

theorem noFixedPoint : ¬FixedPointProperty M :=
  no_fixed_product (m := 3) (n := 5) a

theorem notAspherical : ¬AsphericalSpace M :=
  not_aspherical_product (m := 3) (n := 5) a (by decide)

/-- The three classes from the two lower skeleta and the top class. -/
theorem homology (R : Type) [CommRing R] : RankOneHomology R M {8, 5, 4, 3} := by
  have hs := (RankOneHomology.sphere R (by decide : 0 < 4)).of_homotopyEquiv line.toHomotopyEquiv
  have ht := axes_homology R (by decide : 0 < 3) (by decide : 0 < 5) (by decide)
  have he : insert 8 ({4} ∪ {5, 3} : Finset ℕ) = {8, 5, 4, 3} := by decide
  rw [← he]
  exact homology_of_skeleta a (productAttach 3 5) hs ht (by decide) (by decide) (by decide)

theorem free : TorsionFreeHomologySpace M := (homology ℤ).torsionFree

theorem euler (K : Type) [Field K] : HasEulerOver K M 1 := by
  have h := (homology K).euler
  norm_num [Finset.sum_insert] at h
  exact h

theorem nonzero : ¬EulerCharacteristicZeroSpace M :=
  fun h ↦ one_ne_zero ((HasEulerOver.zero_iff (euler ℚ)).mp h)

attribute [local instance] isCompact cw

/-- Left invertibility up to homotopy suffices to force a fixed point. -/
theorem fixed_of_left_inverse (f g : C(M, M)) (h : (g.comp f).Homotopic (ContinuousMap.id M)) :
    ∃ x, f x = x :=
  fixedPoint_of_odd_euler (euler ℚ) odd_one (homology ℚ).rank_le f g h

/-- Every homeomorphism has a fixed point. -/
theorem fixedHomeomorphism : HomeomorphismFixedPointProperty M :=
  homeomorphismFixedPoint_of_odd_euler (euler ℚ) odd_one (homology ℚ).rank_le

end TopologyByExample.CWConnectedSum.Quaternionic
