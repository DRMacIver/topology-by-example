/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.CompactRadialSeqCompact

/-!
# TBE-OP-10736

A compact radial space is sequentially compact.

The lemmas are in `TopologyByExample.CompactRadialSeqCompact`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.CompactRadialSeqCompact

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10736

/-- `Curated100Frontier10736` is false: a compact radial space is sequentially compact. -/
theorem not_curated100Frontier10736 : ¬OpenProblems.FrontierMined.Curated100Frontier10736 := by
  rintro ⟨X, _, hC, hR, hS⟩
  exact hS seqCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp10736
