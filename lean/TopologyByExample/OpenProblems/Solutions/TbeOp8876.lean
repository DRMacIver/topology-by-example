/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Spaces.SectionIdeal

/-!
# TBE-OP-8876

TBE-OP-8876: there is a separable, countable dense homogeneous space that is not countably
metacompact. The proof uses `TopologyByExample.Spaces.SectionIdeal`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8876

/-- TBE-OP-8876: there is a separable, countable dense homogeneous space that is not countably
metacompact. -/
theorem curated100Frontier8876 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8876 :=
  ⟨SectionIdeal.Space, inferInstance, SectionIdeal.countableDenseHomogeneousSpace,
    SectionIdeal.separableSpace, SectionIdeal.not_countablyMetacompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8876
