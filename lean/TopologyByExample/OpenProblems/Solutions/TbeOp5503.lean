/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-!
# TBE-OP-5503: CDH, embeddable in `ℝ`, locally compact, not locally connected, not TPD Polish space

We prove
`FrontierMined.PolishSpacesRowMUA5x152NotLocallyConnectedAndNotTotallyPathDisconnectedAnH7EB9B5`
using `ℝ ⊕ (ℕ → Bool)`. Both summands are locally compact, countable dense homogeneous, and
embeddable in `ℝ`; their sum is CDH since `ℝ` is connected nontrivial and `ℕ → Bool` is totally
disconnected, not locally connected (from the Cantor set), and not totally path-disconnected (from
`ℝ`). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5503

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-- TBE-OP-5503: `ℝ ⊕ (ℕ → Bool)` is a locally compact, countable dense homogeneous, not locally
connected, not totally path-disconnected Polish space embeddable in `ℝ`. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA5x152NotLocallyConnectedAndNotTotallyPathDisconnectedAnH7EB9B5 :=
  ⟨ℝ ⊕ (ℕ → Bool), inferInstance, inferInstance,
    (sum_cdh_iff_of_connected_nontrivial_totallyDisconnected (X := ℝ) (Y := ℕ → Bool)).2
      ⟨realLine_countableDenseHomogeneous, cantorSet_countableDenseHomogeneous⟩,
    sum_embeddableInRealLine_iff.2 ⟨realLine_embeddableInRealLine, cantorSet_embeddableInRealLine⟩,
    locallyCompact_sum, not_locallyConnected_sum_right cantor_not_locallyConnected, inferInstance,
    not_totallyPathDisconnected_sum_left real_not_totallyPathDisconnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5503
