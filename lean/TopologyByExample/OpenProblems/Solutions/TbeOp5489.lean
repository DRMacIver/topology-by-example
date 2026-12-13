/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses
public import TopologyByExample.Theorems.PolishSpacesClassic2

/-!
# TBE-OP-5489: totally disconnected, no isolated point, not NLC, not zero-dim Polish space

We prove
`FrontierMined.PolishSpacesRowMUA4x138TotallyDisconnectedAndNotZeroDimensionalAndNotNowhHEB808C`
using `(ℕ → Bool) ⊕ CompleteErdos`. Both summands are totally separated (hence totally disconnected)
Polish spaces with no isolated points; `ℕ → Bool` is compact (so the sum is not nowhere locally
compact), while `CompleteErdos` is not zero-dimensional.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5489

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Witnesses

private theorem cantor_not_nowhereLocallyCompact : ¬NowhereLocallyCompactSpace (ℕ → Bool) := by
  rw [nowhereLocallyCompactSpace_iff_no_compact_nhds]
  push Not
  exact ⟨fun _ ↦ false, Set.univ, Filter.univ_mem, isCompact_univ⟩

/-- TBE-OP-5489: `(ℕ → Bool) ⊕ CompleteErdos` is a totally disconnected Polish space with no
isolated points that is neither zero-dimensional nor nowhere locally compact. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x138TotallyDisconnectedAndNotZeroDimensionalAndNotNowhHEB808C :=
  by
  have _ : TotallySeparatedSpace ((ℕ → Bool) ⊕ CompleteErdos) := totallySeparated_sum
  refine ⟨(ℕ → Bool) ⊕ CompleteErdos, inferInstance, inferInstance, ?_, ?_, inferInstance,
    inferInstance, not_zeroDimensional_sum_right CompleteErdos.not_zeroDimensionalSpace⟩
  · rw [sum_hasIsolatedPoint_iff]
    rintro (h | h)
    · exact cantor_not_hasIsolatedPoint h
    · exact completeErdos_not_hasIsolatedPoint h
  · rw [sum_nowhereLocallyCompact_iff]
    exact fun h ↦ cantor_not_nowhereLocallyCompact h.1

end TopologyByExample.OpenProblems.Solutions.TbeOp5489
