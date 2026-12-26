/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.PairAction.Topology

/-!
# A countably infinite doubly transitive homeomorphism group

The finite-colour topology separates points by singleton colours. The
closure pattern of finite sets forces a homeomorphism to be determined
by its values at six specified points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved

/-- TBE-OP-11653 has an affirmative answer in ZFC. -/
public theorem op11653 : FrontierMined.HomeomorphismObstructionRowMUA11653 := by
  let _ : PairAction.Config := ⟨false⟩
  let _ := PairAction.topology
  have : T2Space PairAction.X := PairAction.hausdorff
  exact ⟨PairAction.X, PairAction.topology, inferInstance, PairAction.not_finite_homeomorphisms,
    PairAction.countable_homeomorphisms, PairAction.strongly_two_homogeneous, this⟩

end TopologyByExample.OpenProblems.Resolved
