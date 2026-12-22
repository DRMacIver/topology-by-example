/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWGMVTwo
public import TopologyByExample.Spaces.CWGSimply
public import TopologyByExample.Spaces.CWGBundle
public import TopologyByExample.Spaces.CWGCharts
public import TopologyByExample.Spaces.CWGTwoFrames
public import TopologyByExample.Spaces.CWCircleBase

/-!
# Successive bundles over spheres for the compact octonion automorphism group

The last stabilizer is a three-sphere. The two open trivializations at each
stage prove simple connectivity, while lifting characteristic maps gives a
finite CW decomposition of the group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWGTwo

open CWManifolds CWComplexes CWGBundle

/-- The final stabilizer is a three-sphere. -/
def lastSphere : K ≃ₜ EuclSphere 3 :=
  KHomeo.trans (sphereHomeo (n := 3) finrank_V3)

/-- The two stabilizer bundles yield eight cells. -/
theorem cw : CWComplexSpace G :=
  letI : MulAction six.H S5 := (show MulAction H S5 from inferInstance)
  letI : ContinuousSMul six.H S5 := (show ContinuousSMul H S5 from inferInstance)
  Data.cw_six six finrank_V6 five finrank_V5 lastSphere

/-- Compactness follows from the closed frame conditions. -/
theorem compact : CompactSpace G := inferInstance

/-- The stabilizer of one imaginary unit is simply connected. -/
theorem simplyH : SimplyConnectedSpace H := by
  have : SimplyConnectedSpace (EuclSphere 3) := euclSphere_simplyConnected 1
  have : SimplyConnectedSpace five.H := lastSphere.toHomotopyEquiv.simplyConnectedSpace
  exact five.simply finrank_V5 (by decide)

/-- A second application of the open cover argument gives simple connectivity. -/
theorem simply : SimplyConnectedSpace G := by
  have : SimplyConnectedSpace six.H := simplyH
  exact six.simply finrank_V6 (by decide)

theorem connected : PreconnectedSpace G := by
  have := simply
  infer_instance

theorem group : AdmitsTopologicalGroupStructure G :=
  topologicalGroup_admitsTopologicalGroupStructure _

theorem circle_group : AdmitsTopologicalGroupStructure (Circle × G) :=
  topologicalGroup_admitsTopologicalGroupStructure _

end TopologyByExample.CWGTwo
