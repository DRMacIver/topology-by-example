/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Spaces.LabelledOmegaOne

/-!
# A hereditarily separable, sequentially discrete space that is not Lindelöf (TBE-OP-8726)

The space `TopologyByExample.LabelledOmegaOne.Space` (initial segments of `ω₁` minus sets whose
Cantor-set labels have countable closure) is hereditarily separable and sequentially discrete
but not Lindelöf.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal Ordinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8726

open TopologyByExample.LabelledOmegaOne

/-- TBE-OP-8726 has a positive answer. -/
theorem curated100Frontier8726 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8726 :=
  ⟨Space, inferInstance, hereditarilySeparableSpace, sequentiallyDiscreteSpace,
    not_lindelofSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8726
