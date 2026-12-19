/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWDihedral
public import TopologyByExample.Spaces.CWDihedralCells
public import TopologyByExample.Spaces.CWDihedralRational
public import TopologyByExample.Spaces.HigmanProducts

/-!
# Products of the projective bundle with dihedral fundamental group

The bundle contributes Euler characteristic one. The three other factors give
Euler characteristics two, zero and three, with the fixed-point property in
the last case by the projective plane calculation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWDihedral

open CWComplexes CWManifolds AcyclicProducts ComplexPlane ComplexPlaneWitnesses

attribute [local instance] cw compact rational pathConnected plane_compact plane_cw
  sphere_cwComplexSpace
  Sphere.compactSpace threeSphere_cwComplexSpace threeSphere_compactSpace

/-- Multiplying by the bundle preserves vanishing of the Euler characteristic. -/
theorem prod_euler (X : Type) [TopologicalSpace X] [CompactSpace X] [CWComplexSpace X] :
    EulerCharacteristicZeroSpace (X × B) ↔ EulerCharacteristicZeroSpace X :=
  (prod_euler_iff X B).trans (or_iff_left (rationallyAcyclic_not_eulerCharacteristicZero (X := B)))

/-- The two-sphere gives nonzero Euler characteristic. -/
theorem two_euler : ¬EulerCharacteristicZeroSpace (EuclSphere 2 × B) :=
  fun h ↦ sphere_not_eulerCharacteristicZero ((prod_euler _).mp h)

/-- The three-sphere gives vanishing Euler characteristic. -/
theorem three_euler : EulerCharacteristicZeroSpace (ThreeSphere × B) :=
  (prod_euler _).mpr threeSphere_eulerCharacteristicZero

/-- The complex projective plane gives nonzero Euler characteristic. -/
theorem plane_euler : ¬EulerCharacteristicZeroSpace (Plane × B) :=
  fun h ↦ plane_not_euler_zero ((prod_euler _).mp h)

/-- A self-map has Lefschetz number one plus a multiplier and its square. -/
theorem plane_fixed : FixedPointProperty (Plane × B) := plane_prod_fixedPoint B

end TopologyByExample.CWDihedral
