/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-!
# TBE-OP-5477: embeddable in `ℝ`, no isolated point, not linearly orderable Polish space

We prove
`FrontierMined.PolishSpacesRowMUA3x126NotHasIsolatedPointAndNotLinearlyOrderableAndEmbedH3BEF3F`
using `ℝ ⊕ (ℕ → Bool)`. Both summands are Polish, have no isolated points, and embed in `ℝ`,
while `ℝ ⊕ (ℕ → Bool)` admits no compatible linear order. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5477

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-- TBE-OP-5477: `ℝ ⊕ (ℕ → Bool)` is a Polish space without isolated points that embeds in `ℝ`
but is not linearly orderable. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA3x126NotHasIsolatedPointAndNotLinearlyOrderableAndEmbedH3BEF3F :=
  ⟨ℝ ⊕ (ℕ → Bool), inferInstance, inferInstance,
    sum_embeddableInRealLine_iff.2 ⟨realLine_embeddableInRealLine, cantorSet_embeddableInRealLine⟩,
    fun h ↦ (sum_hasIsolatedPoint_iff.1 h).elim real_not_hasIsolatedPoint
      cantor_not_hasIsolatedPoint,
    realSumCantor_not_linearlyOrderable, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5477
