/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.CornerCube
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A locally arc connected fixed-point space for TBE-OP-11129

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Solutions.CornerCubeSolution

/-- Restricting neighbourhoods at one corner of the cube preserves the fixed-point
property and local arc connectedness while preventing an arc to the opposite corner. -/
public theorem op11129 : FrontierMined.Curated100Frontier11129 :=
  ⟨CornerCube.Space, inferInstance, CornerCube.fixedPointProperty,
    CornerCube.locallyArcConnectedSpace, CornerCube.not_arcConnectedSpace⟩

assert_standard_axioms op11129

end TopologyByExample.OpenProblems.Solutions.CornerCubeSolution
