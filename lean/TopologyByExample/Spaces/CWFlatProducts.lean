/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFlat
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Theorems.SparseTwin030
public import TopologyByExample.Theorems.SparseTwin031
public import TopologyByExample.Theorems.SparseTwin033

/-!
# A two-sphere times the cyclic torus bundle

The integral homology of the product splits into two copies of the homology of
the bundle, one shifted by two degrees. The Euler characteristic remains zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CWFlat

open CWComplexes CWManifolds

attribute [local instance] cw compact pathConnected homology sphere_cwComplexSpace
  Sphere.compactSpace

/-- Both summands in the sphere product splitting are torsion-free. -/
theorem two_homology : TorsionFreeHomologySpace (EuclSphere 2 × Space) :=
  SphereProd.torsionFree Space 2

/-- Multiplication by the Euler characteristic of the sphere preserves zero. -/
theorem two_euler : EulerCharacteristicZeroSpace (EuclSphere 2 × Space) :=
  (prod_euler_iff _ _).mpr (Or.inr euler)

/-- Torsion-freeness with the bundle as the first factor. -/
theorem sphere_homology : TorsionFreeHomologySpace (Space × EuclSphere 2) :=
  (torsionFreeHomologySpace_iff_of_homotopyEquiv
    (Homeomorph.prodComm _ _).toHomotopyEquiv).mpr two_homology

/-- Vanishing Euler characteristic with the bundle as the first factor. -/
theorem sphere_euler : EulerCharacteristicZeroSpace (Space × EuclSphere 2) :=
  (prod_euler_iff _ _).mpr (Or.inl euler)

end TopologyByExample.CWFlat
