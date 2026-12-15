/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.Spaces.UltraLine

/-!
# A separable countable dense homogeneous space that is not radial (TBE-OP-9394)

The real line with the open sets of a free ultrafilter concentrated on the naturals,
`TopologyByExample.UltraLine`, is separable and countable dense homogeneous but not radial.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9394

/-- TBE-OP-9394: the real line with the topology of a free ultrafilter concentrated on the
natural numbers is separable and countable dense homogeneous but not radial. -/
theorem curated100Frontier9394 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9394 :=
  ⟨UltraLine, inferInstance, UltraLine.countableDenseHomogeneousSpace,
    UltraLine.separableSpace, UltraLine.not_radialSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9394
