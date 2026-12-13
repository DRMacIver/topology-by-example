/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
import TopologyByExample.OpenProblems.Solutions.TbeOp5269.Space

/-!
# TBE-OP-5269: a connected normal separable locally compact non-Lindelöf space

The witness is a ray compactification with an ordinally ordered remainder and
its last point removed. The dense ray supplies connectedness and separability.
The remainder has uncountably many coordinate cuts, giving an open cover
without a countable subcover.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5269

open RayCompactification

/-- A punctured ray compactification witnesses TBE-OP-5269. -/
theorem proved :
    OtherPropertiesRowMUA6x147RegularAndNormalAndConnectedAndSeparableAndNotLH006B3C :=
  ⟨Space, inferInstance, preconnectedSpace, not_lindelofSpace, normalSpace,
    inferInstance, separableSpace, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5269
