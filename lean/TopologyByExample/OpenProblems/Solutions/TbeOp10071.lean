/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Theorems.CompactUltrafilterNotSober

/-!
# TBE-OP-10071

TBE-OP-10071 has a positive answer: `CompactUltrafilterDoubledCantor` is biconnected, not locally
connected and not sober. The proof uses `TopologyByExample.Theorems.CompactUltrafilterNotSober`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10071

open TopologyByExample.CompactUltrafilterDoubledCantor
open TopologyByExample.CompactUltrafilterNotSober

/-- TBE-OP-10071 has a positive answer: `CompactUltrafilterDoubledCantor` is biconnected, not
locally connected and not sober. -/
theorem curated100Frontier10071 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10071 :=
  ⟨CompactUltrafilterDoubledCantor, inferInstance, biconnectedSpace, not_locallyConnectedSpace,
    fun h ↦ not_quasiSober h.toQuasiSober⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10071
