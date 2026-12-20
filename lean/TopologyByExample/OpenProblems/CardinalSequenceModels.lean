/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook

/-!
# Constant cardinal sequences in a single model of GCH

TBE-OP-3667 asks for an implication from GCH. Adding GCH as a conjunct requires
the constructions at all the specified heights to coexist with GCH.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.CardinalSequenceModels

/-- GCH holds and every nonzero height below ω₃ admits a locally compact scattered
Hausdorff space with exactly ℵ₁ points at every level below its height. -/
@[expose] public def constantAlephOneWithGCH : Prop :=
  EncyclopediaAndHandbook.GCH ∧
    CardinalInvariantsAndPartitions.LcsSpaceConstantAlephOneSequenceAllLtOmegaThreeUnderGch

end TopologyByExample.OpenProblems.CardinalSequenceModels
