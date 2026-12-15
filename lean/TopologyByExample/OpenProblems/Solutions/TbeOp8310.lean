/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.Theorems.KCSquareSober

/-!
# TBE-OP-8310

A hereditarily paracompact space with KC square is
sober.

The lemmas are in `TopologyByExample.KCSquareSober`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter
open TopologyByExample.KCSquareSober

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8310

/-- `Curated100Frontier8310` is false: a hereditarily paracompact space with KC square is
sober. -/
theorem not_curated100Frontier8310 : ¬OpenProblems.FrontierMined.Curated100Frontier8310 := by
  rintro ⟨X, _, hP, hK, hS⟩
  exact hS soberSpace_of_hereditarilyParacompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp8310
