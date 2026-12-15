/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.DoubledZeroLine

/-!
# TBE-OP-10890

A locally arc connected space with a countable dispersion set
that is not a d-space.

The witness and lemmas are in `TopologyByExample.DoubledZeroLine`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology unitInterval
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.DoubledZeroLine

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10890

/-- Resolution of `TBE-OP-10890`: a locally arc connected space with a countable dispersion set
that is not a d-space. -/
theorem curated100Frontier10890 : Curated100Frontier10890 :=
  ⟨GP, inferInstance, hasCountableDispersionSet, inferInstance, not_dSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10890
