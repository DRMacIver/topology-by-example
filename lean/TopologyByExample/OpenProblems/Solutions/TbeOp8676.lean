/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Theorems.StronglyConnectedPower

/-!
# TBE-OP-8676

A large power of a Hausdorff strongly connected space is
Hausdorff, strongly connected, and of cardinality above `2 ^ 𝔠`.

The witness and lemmas are in `TopologyByExample.StronglyConnectedPower`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Cardinal
open TopologyByExample.StronglyConnectedPower

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8676

/-- `Curated100Frontier8676` holds: a large power of a Hausdorff strongly connected space is
Hausdorff, strongly connected, and of cardinality above `2 ^ 𝔠`. -/
theorem curated100Frontier8676 : OpenProblems.FrontierMined.Curated100Frontier8676 := by
  have := HewittBernsteinTPD.stronglyConnectedSpace
  have := HewittBernsteinTPD.t2Space
  exact ⟨Power, inferInstance, stronglyConnectedSpace_pi, inferInstance,
    not_le.2 two_pow_continuum_lt_mk_power⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8676
