/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWGSpace
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Theorems.CWHopf
public import TopologyByExample.Theorems.SparseTwin030

/-!
# The octonion automorphism group times a two-sphere

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CWGTwo

open CWComplexes CWManifolds

attribute [local instance] cw simply group sphere_cwComplexSpace Sphere.compactSpace

/-- The group factor has vanishing Euler characteristic. -/
theorem sphere_euler : EulerCharacteristicZeroSpace (G × EuclSphere 2) := by
  have : AdmitsHSpaceStructure G := admitsTopologicalGroupStructure_admitsHSpaceStructure
  apply (prod_euler_iff _ _).mpr
  apply Or.inl
  apply cw_compact_connected_hSpace_not_contractible_eulerZero
  intro _
  have : AcyclicSpace G := contractible_acyclic
  exact fifth_torsion acyclic_torsionFreeHomology

end TopologyByExample.CWGTwo
