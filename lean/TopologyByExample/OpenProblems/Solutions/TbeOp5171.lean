/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.Solutions.TbeOp5264

/-!
# A perfectly normal, locally connected space that fails local path connectedness

The metrizable witness for TBE-OP-5264 is perfectly normal. It is also σ-compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5171

open FrontierMined

/-- The witness from TBE-OP-5264 satisfies the four requirements of TBE-OP-5171. -/
public theorem proved :
    OtherPropertiesRowMUA4x027PerfectlyNormalAndLocallyConnectedAndNotLocallyH3B335A := by
  obtain ⟨X, t, hc, hp, hm, hs⟩ := TbeOp5264.proved
  exact ⟨X, t, hc, hp, inferInstance, hs⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5171
