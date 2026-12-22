/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.Spaces.BernsteinLindelof

/-!
# Strategic Menger selections in a hereditarily separable extension

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

/-- TBE-OP-11286. The extra point leaves only countably many points to cover. -/
theorem separableStrategic : FrontierMined.RankedTriple0120 :=
  ⟨BernsteinLindelof.Space, inferInstance, inferInstance,
    BernsteinLindelof.not_sigmaRelative, BernsteinLindelof.strategic.finite⟩

end TopologyByExample.OpenProblems.Resolved
