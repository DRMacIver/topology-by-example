/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.KCSquareSober

/-!
# TBE-OP-10858

A paracompact space with KC square is sober.

The lemmas are in `TopologyByExample.KCSquareSober`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter
open TopologyByExample.KCSquareSober

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10858

/-- `Curated100Frontier10858` is false: a paracompact space with KC square is sober. -/
theorem not_curated100Frontier10858 : ¬OpenProblems.FrontierMined.Curated100Frontier10858 := by
  rintro ⟨X, _, hK, hP, hS⟩
  exact hS soberSpace_of_paracompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp10858
