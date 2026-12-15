/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Theorems.AnticompactRadialPSpace

/-!
# Every anticompact radial space is a P-space (TBE-OP-9831)

A radial anticompact space is a P-space
(`TopologyByExample.AnticompactSpace.pSpace_of_radialSpace`), so none fails to be one.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9831

open TopologyByExample.OpenProblems.FrontierMined

/-- No anticompact radial space fails to be a P-space. -/
theorem not_curated100Frontier9831 : ¬Curated100Frontier9831 := by
  rintro ⟨X, _, hA, hR, hP⟩
  exact hP AnticompactSpace.pSpace_of_radialSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp9831
