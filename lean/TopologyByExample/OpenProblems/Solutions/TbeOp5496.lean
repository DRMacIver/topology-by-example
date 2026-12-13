/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesOrderDim

/-!
# TBE-OP-5496: totally separated, no isolated point, not homogeneous, not linearly orderable Polish

We prove
`FrontierMined.PolishSpacesRowMUA4x145TotallySeparatedAndNotHasIsolatedPointAndNotHomogeH471DCD`
using `(ℕ → Bool) ⊕ CompleteErdos`. Both summands are totally separated Polish spaces with no
isolated points; `ℕ → Bool` is zero-dimensional while `CompleteErdos` is not, breaking homogeneity,
and `CompleteErdos` does not embed in `ℝ`, so the second-countable sum is not linearly orderable.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5496

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

/-- TBE-OP-5496: `(ℕ → Bool) ⊕ CompleteErdos` is a totally separated, non-homogeneous,
non-linearly-orderable Polish space with no isolated points. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x145TotallySeparatedAndNotHasIsolatedPointAndNotHomogeH471DCD :=
  by
  have _ : Nonempty CompleteErdos := ⟨⟨0, fun _ ↦ by simp [CompleteErdos.coordinates]⟩⟩
  refine ⟨(ℕ → Bool) ⊕ CompleteErdos, inferInstance, inferInstance, ?_,
    not_homogeneous_sum_zeroDim_notZeroDim CompleteErdos.not_zeroDimensionalSpace, ?_,
    inferInstance, totallySeparated_sum⟩
  · rw [sum_hasIsolatedPoint_iff]
    rintro (h | h)
    · exact cantor_not_hasIsolatedPoint h
    · exact completeErdos_not_hasIsolatedPoint h
  · rintro ⟨o, ho⟩
    have hemb : EmbeddableInRealLine ((ℕ → Bool) ⊕ CompleteErdos) :=
      secondCountable_linearlyOrderable_embeddableInRealLine ⟨o, ho⟩
    exact completeErdos_not_embeddableInRealLine (sum_embeddableInRealLine_iff.1 hemb).2

end TopologyByExample.OpenProblems.Solutions.TbeOp5496
