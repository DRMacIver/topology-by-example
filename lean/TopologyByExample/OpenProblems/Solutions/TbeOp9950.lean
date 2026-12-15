/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.ThetaSpace

/-!
# TBE-OP-9950

A locally arc-connected space with a countable dispersion set that is not
sequential.

The witness and lemmas are in `TopologyByExample.ThetaSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology unitInterval
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.ThetaSpace TopologyByExample.ThetaSpace.TP

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9950

/-- `TBE-OP-9950`: a locally arc-connected space with a countable dispersion set that is not
sequential. -/
theorem curated100Frontier9950 : Curated100Frontier9950 :=
  ⟨TP (hyperfilter ℕ : Filter ℕ), inferInstance, hasCountableDispersionSet, inferInstance,
    not_sequentialSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9950
