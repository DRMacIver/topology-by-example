/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-!
# TBE-OP-5470: not compact, embeddable in `ℝ`, not locally connected, `σ`-compact, not TD

We prove
`FrontierMined.PolishSpacesRowMUA5x119NotLocallyConnectedAndNotTotallyDisconnectedAndNotH9EBDC3`
using `ℝ ⊕ (ℕ → Bool)`. Both summands are `σ`-compact Polish and embed in `ℝ`; `ℝ` is neither
compact nor totally disconnected, and the Cantor set `ℕ → Bool` is not locally connected.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5470

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-- TBE-OP-5470: `ℝ ⊕ (ℕ → Bool)` is a non-compact, `σ`-compact, not locally connected, not totally
disconnected Polish space embeddable in `ℝ`. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA5x119NotLocallyConnectedAndNotTotallyDisconnectedAndNotH9EBDC3 :=
  ⟨ℝ ⊕ (ℕ → Bool), inferInstance, not_compact_sum_left not_compactSpace_of_infinite_real,
    inferInstance, sum_embeddableInRealLine_iff.2
      ⟨realLine_embeddableInRealLine, cantorSet_embeddableInRealLine⟩,
    not_locallyConnected_sum_right cantor_not_locallyConnected, inferInstance, sigmaCompact_sum,
    not_totallyDisconnected_sum_left real_not_totallyDisconnected⟩
where
  not_compactSpace_of_infinite_real : ¬CompactSpace ℝ := fun h ↦ by
    have hb : Bornology.IsBounded (Set.univ : Set ℝ) := isCompact_univ.isBounded
    obtain ⟨C, hC⟩ := hb.subset_closedBall (0 : ℝ)
    have hmem : |C| + 1 ∈ Metric.closedBall (0 : ℝ) C := hC (Set.mem_univ _)
    rw [Metric.mem_closedBall, Real.dist_eq, sub_zero, abs_of_pos (by positivity)] at hmem
    linarith [le_abs_self C]

end TopologyByExample.OpenProblems.Solutions.TbeOp5470
