/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Spaces.RationalSlopeFan

/-!
# TBE-OP-8488

TBE-OP-8488: there is a completely regular space with a dispersion point that is not of second
category. The proof uses `TopologyByExample.Spaces.RationalSlopeFan`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologyByExample.KnasterKuratowski

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8488

/-- TBE-OP-8488: there is a completely regular space with a dispersion point that is not of
second category. -/
theorem curated100Frontier8488 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8488 := by
  have := RationalSlopeFan.preconnectedSpace
  exact ⟨RationalSlopeFan.Space, inferInstance, inferInstance,
    { exists_point := ⟨RationalSlopeFan.apex, RationalSlopeFan.isTotallyDisconnected_compl_apex⟩ },
    not_not.2 RationalSlopeFan.isMeagre_univ⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8488
