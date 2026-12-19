/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWSurface
public import TopologyByExample.Spaces.HigmanProducts

/-!
# Products of the square surfaces with a sphere or a projective plane

Both surfaces have Euler characteristic minus two. Products with a sphere
keep the distinction in integral homology. The real projective plane adds
torsion in the fundamental group without making the Euler characteristic zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWSurface

open CWComplexes CWManifolds SphereGadgets

attribute [local instance] cw compact pathConnected sphere_cwComplexSpace Sphere.compactSpace
  RealProjectivePlane.compactSpace realProjectivePlane_cwComplexSpace
  realProjectivePlane_rationallyAcyclic

/-- The untwisted surface has torsion-free homology. -/
theorem untwisted_homology : TorsionFreeHomologySpace (Space false) :=
  (homology false).mpr (by decide)

/-- In the twisted case there is torsion in first homology. -/
theorem twisted_torsion : ¬TorsionFreeHomologySpace (Space true) :=
  fun h ↦ (homology true).mp h rfl

/-- Taking the product with a two-sphere preserves torsion-freeness. -/
theorem sphere_homology : TorsionFreeHomologySpace (Space false × EuclSphere 2) := by
  have := untwisted_homology
  exact torsionFreeHomology_prod_sphere (Homeomorph.refl _)

/-- The product of either surface and a two-sphere has Euler characteristic minus four. -/
theorem sphere_euler (b : Bool) : ¬EulerCharacteristicZeroSpace (Space b × EuclSphere 2) :=
  fun h ↦ ((prod_euler_iff ..).mp h).elim (euler b) sphere_not_eulerCharacteristicZero

/-- A real projective plane contributes a factor of one. -/
theorem projective_euler : ¬EulerCharacteristicZeroSpace (Space false × RealProjectivePlane) :=
  fun h ↦ ((prod_euler_iff ..).mp h).elim (euler false)
    (rationallyAcyclic_not_eulerCharacteristicZero (X := RealProjectivePlane))

end TopologyByExample.CWSurface
