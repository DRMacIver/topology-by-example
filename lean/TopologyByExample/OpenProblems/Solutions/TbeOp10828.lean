/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.PwoUpperSetTree

/-!
# TBE-OP-10828

TBE-OP-10828 holds: a locally compact space of cardinality `𝔠` need not have weight at most `𝔠`. The
proof uses `TopologyByExample.Spaces.PwoUpperSetTree`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10828

open TopologyByExample.PwoUpperSetTree

/-- TBE-OP-10828 holds: a locally compact space of cardinality `𝔠` need not have weight at most
`𝔠`. -/
theorem curated100Frontier10828 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10828 :=
  ⟨Node, inferInstance, mk_node, locallyCompactSpace, not_weightAtMostContinuum⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10828
