/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.CWComplexProperties
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Theorems.BinaryCW
import TopologyByExample.Theorems.CWAspherical

/-!
# Maps of spheres into simply connected aspherical spaces

Apply the nullhomotopy theorem for CW sources to each sphere, including
the discrete zero-sphere. The target need not be a CW complex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.ForbiddenTriples

/-- Simple connectedness and asphericity suffice to contract every sphere map. -/
theorem weakContractible_of_simplyConnected_aspherical {X : Type*} [TopologicalSpace X]
    [SimplyConnectedSpace X] [AsphericalSpace X] : LocalHomotopy.WeakContractible X := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  refine ⟨⟨x⟩, fun n f ↦ ?_⟩
  have : CWComplexSpace (EuclSphere n) := by
    cases n with
    | zero =>
      have := euclSphereZeroHomeomorphBool.symm.discreteTopology
      exact CWComplexes.discrete_cwComplexSpace
    | succ m => exact CWManifolds.euclSphere_cwComplexSpace (m + 1) (Nat.succ_pos _)
  exact ⟨x, CWComplexes.cw_nullhomotopic_of_simplyConnected_aspherical f x⟩

end TopologyByExample.ForbiddenTriples
