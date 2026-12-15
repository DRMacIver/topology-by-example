/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.ShadowCopy

/-!
# A locally arc connected rigid space that is not sober (TBE-OP-10760)

The shadow copy (`TopologyByExample.ShadowCopy`) of the component of a vertex of the rigid
CW-complex is locally arc connected and rigid but not sober.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal
open TopologyByExample.ShadowCopy

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10760

open NonseparableRigidCW RigidCW

/-- There is a locally arc connected rigid space that is not sober. -/
theorem curated100Frontier10760 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10760 := by
  have := cellData.component_connected root
  have := cellData.component_locallyArcConnected root
  have := cellData.component_rigid root
  have := cellData.component_nontrivial root
  have hR : 𝔠 ≤ #RootComponent := by
    have h := lt_of_not_ge not_mk_rootComponent_le
    exact ((cantor 𝔠).trans h).le
  have : Infinite RootComponent := Cardinal.infinite_iff.mpr (aleph0_le_continuum.trans hR)
  exact ⟨Space RootComponent, inferInstance, locallyArcConnectedSpace hR, rigidSpace,
    fun h ↦ not_quasiSober h.toQuasiSober⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10760
