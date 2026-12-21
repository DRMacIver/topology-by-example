/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
public import TopologyByExample.Spaces.FiniteHistoryRay

/-!
# The finite-history ray answers TBE-OP-11560

The original solution was written by Codex (OpenAI's AI model) working under the
direction of Deklan Webster. The extraction into the main library and this wrapper
were written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.FiniteHistoryRay

-- Keep the names used by the dimension and semiregularity solutions.
export TopologyByExample.FiniteHistoryRay
  (Space basis chain fork lt_iff not_t1 open_cone slh)

/-- The countable tree has local motions and continuous compact-open operations. -/
theorem proved : FrontierMined.HomeomorphismObstructionRowMUA11560 :=
  ⟨Space ℚ, inferInstance, inferInstance, TopologyByExample.FiniteHistoryRay.compactOpen,
    TopologyByExample.FiniteHistoryRay.rational_slh, TopologyByExample.FiniteHistoryRay.not_cdh,
    not_t1⟩

end TopologyByExample.OpenProblems.Resolved.FiniteHistoryRay
