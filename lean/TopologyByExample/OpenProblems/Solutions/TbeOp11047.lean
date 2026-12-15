/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.IsolatedRationalsLine

/-!
# A submetrizable space that is neither CDH nor countably tight (TBE-OP-11047)

The real line with the rationals isolated and the countable sets of irrationals closed
(`TopologyByExample.IsolatedRationalsLine`) is submetrizable, not countable dense homogeneous
and not countably tight.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologyByExample.IsolatedRationalsLine

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11047

/-- `TBE-OP-11047` has a positive answer. -/
theorem curated100Frontier11047 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11047 :=
  ⟨IsolatedRationalsLine, inferInstance, submetrizableSpace, not_countableDenseHomogeneousSpace,
    not_countablyTightSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11047
