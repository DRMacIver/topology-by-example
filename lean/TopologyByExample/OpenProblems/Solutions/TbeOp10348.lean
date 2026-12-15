/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.HewittCondensedComb
public import TopologyByExample.Theorems.StronglyConnectedPower
public import TopologyByExample.Theorems.PowerWeightContinuum

/-!
# A strongly connected Urysohn space of weight above `𝔠` (TBE-OP-10348)

A power of a strongly connected space is strongly connected
(`TopologyByExample.StronglyConnectedPower.stronglyConnectedSpace_pi`), and a power of a
nontrivial `T₁` space indexed by `Set ℝ` has weight above `𝔠`
(`TopologyByExample.PowerWeightContinuum.notWeightAtMostContinuumPi`).
The power of Hewitt's regular condensed comb indexed by `Set ℝ` is therefore regular
Hausdorff (so Urysohn), strongly connected, and of weight above `𝔠`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10348

/-- TBE-OP-10348 has a positive answer. -/
theorem curated100Frontier10348 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10348 := by
  have := HewittCondensedComb.regularSpace
  have := HewittCondensedComb.t2Space
  have := HewittCondensedComb.stronglyConnectedSpace
  have := HewittCondensedComb.nontrivial
  exact ⟨Set ℝ → HewittCondensedComb, inferInstance,
    StronglyConnectedPower.stronglyConnectedSpace_pi, inferInstance,
    PowerWeightContinuum.notWeightAtMostContinuumPi⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10348
