/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Spaces.CofiniteCube

/-!
# Local arc connectedness and sequential closure in a prespectral cube

The cofinite cube admits arcs in every basic open box, while finite
modifications of a constant function witness failure of sequential closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

/-- The cofinite cube witnesses TBE-OP-11465. -/
theorem op11465 : FrontierMined.RankedTriple0849 :=
  ⟨CofiniteCube.Space, inferInstance, CofiniteCube.prespectral,
    CofiniteCube.not_frechetUrysohn, CofiniteCube.locallyArcConnected⟩

end TopologyByExample.OpenProblems.Resolved
