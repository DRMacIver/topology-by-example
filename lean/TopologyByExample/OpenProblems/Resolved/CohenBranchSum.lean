/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenBranchZero
public import TopologyByExample.OpenProblems.Resolved.IntervalBranches.Profiles

/-!
# A disconnected sum in the Cohen model

Add the interval-branch example with an isolated point to the binary
product. One summand obstructs complete normality and the other
obstructs zero-dimensionality.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CohenProducts

open CompactHausdorff CompactProfiles Forcing.SmallSplitting

/-- TBE-OP-5927. A finite disjoint sum retains hereditary separability and
the absence of nontrivial convergent sequences. -/
theorem op5927 (h : CohenHypothesis) : CompactProfile0011011000100000001000000000 := by
  obtain ⟨X, _, _, _, hx, nx, hd, sx, _⟩ := op5929 h
  obtain ⟨Y, _, _, _, hy, ny, _, sy, hz, hp⟩ := IntervalSplitting.op5933 h
  have : Nonempty X := by
    by_contra! he
    exact hd inferInstance
  have : Nonempty Y := by
    by_contra! he
    exact hp inferInstance
  refine ⟨X ⊕ Y, inferInstance, inferInstance, inferInstance, ?_,
    fun e ↦ (hasNontrivialConvergentSequence_sum_iff.mp e).elim nx ny,
    fun e ↦ hd (completelyNormalSpace_sum_iff.mp e).1,
    hereditarilySeparableSpace_sum_iff.mpr ⟨sx, sy⟩,
    fun e ↦ hz (zeroDimensionalSpace_sum_iff.mp e).2, not_preconnectedSpace_sum⟩
  rw [mk_sum, lift_id, lift_id]
  exact add_le_of_le aleph0_le_continuum hx hy

end TopologyByExample.OpenProblems.Resolved.CohenProducts
