/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.Spaces.PuncturedBetaNat

/-!
# A sequentially discrete non-well-filtered space with the fixed-point property (TBE-OP-8998)

The space `TopologyByExample.PuncturedBetaNat.Pt`, `βℕ` minus a weak P-point whose proper closed
sets are the compact sets, has the fixed-point property, is sequentially discrete and is not
well-filtered.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8998

open PuncturedBetaNat in
/-- TBE-OP-8998: there is a space with the fixed-point property that is sequentially discrete and
not well-filtered. -/
theorem curated100Frontier8998 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8998 :=
  ⟨Pt, inferInstance, fixedPointProperty, sequentiallyDiscreteSpace, not_wellFilteredSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8998
