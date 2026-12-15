/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.EnatDoubleArrow

/-!
# TBE-OP-9918

TBE-OP-9918: there is a linearly orderable space that is neither countable dense homogeneous nor
metrizable. The proof uses `TopologyByExample.Spaces.EnatDoubleArrow`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9918

/-- TBE-OP-9918: there is a linearly orderable space that is neither countable dense
homogeneous nor metrizable. -/
theorem curated100Frontier9918 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9918 :=
  ⟨EnatDoubleArrow.Space, inferInstance, ⟨inferInstance, inferInstance⟩,
    EnatDoubleArrow.not_countableDenseHomogeneousSpace, EnatDoubleArrow.not_metrizableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9918
