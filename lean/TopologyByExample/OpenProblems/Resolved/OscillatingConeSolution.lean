/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
import TopologyByExample.Spaces.OscillatingCone

/-!
# A submetacompact non-D space with the fixed-point property

The cone on oscillating supports answers TBE-OP-11342 in ZFC.
Deklan Webster's earlier solution under CH used the cone on the
hereditarily Lindelöf example available under that hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.OscillatingConeSolution

/-- TBE-OP-11342. The cone can be taken hereditarily Lindelöf and paracompact. -/
theorem op11342 : FrontierMined.RankedTriple0397 :=
  ⟨OscillatingCone.Space, inferInstance, OscillatingCone.fixedPointProperty,
    OscillatingCone.submetacompact, OscillatingCone.not_vanDouwenDSpace⟩

end TopologyByExample.OpenProblems.Resolved.OscillatingConeSolution
