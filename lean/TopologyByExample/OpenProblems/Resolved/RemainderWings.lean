/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RemainderWings.Split
public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer005

/-!
# The obstruction under CH to the splitting in TBE-OP-0785

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.RemainderWings

open Cardinal

/-- Already one of the two stipulated failures is impossible under CH. -/
theorem op0785 (hch : continuum.{0} = aleph 1) :
    ¬Opit2Ch38To55.KoszmiderConsistentOmegaStarOpenSplitNotHomeo := by
  rintro ⟨p, U, V, ho, _, hd, hi, hu, h, _⟩
  exact h (TopologyByExample.RemainderWings.split_side hch
    TbeOp2653.remainderHomeomorph ho hd hi hu)

end TopologyByExample.OpenProblems.Solutions.RemainderWings
