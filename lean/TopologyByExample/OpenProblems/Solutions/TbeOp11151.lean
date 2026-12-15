/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.SierpinskiSum

/-!
# TBE-OP-11151

A hereditarily paracompact scattered space with no countable
dispersion set.

The witness and lemmas are in `TopologyByExample.SierpinskiSum`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.SierpinskiSum

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11151

/-- Resolution of `TBE-OP-11151`: a hereditarily paracompact scattered space with no countable
dispersion set. -/
theorem curated100Frontier11151 : Curated100Frontier11151 :=
  ⟨SP, inferInstance, inferInstance, inferInstance, not_hasCountableDispersionSet⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11151
