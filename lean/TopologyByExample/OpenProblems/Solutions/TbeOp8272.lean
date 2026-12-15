/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.Theorems.BiconnectedNonT0

/-!
# TBE-OP-8272

A biconnected space that is not `T₀` is extremally
disconnected.

The lemmas are in `TopologyByExample.BiconnectedNonT0`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology
open TopologyByExample.BiconnectedNonT0

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8272

/-- `Curated100Frontier8272` is false: a biconnected space that is not `T₀` is extremally
disconnected. -/
theorem not_curated100Frontier8272 :
    ¬OpenProblems.FrontierMined.Curated100Frontier8272 := by
  rintro ⟨X, _, hB, hE, hT⟩
  exact hE (extremallyDisconnected hT)

end TopologyByExample.OpenProblems.Solutions.TbeOp8272
