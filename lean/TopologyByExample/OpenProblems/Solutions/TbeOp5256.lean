/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep29E2Sums
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Theorems.Separation

/-!
# TBE-OP-5256: a disconnected space realising an open row, as a sum of three spaces

We prove that there is a space that is $T_0$, not Hausdorff, normal, not path connected, locally
connected, not locally path connected, not separable, σ-compact, not weakly locally compact. The
witness is the sum of the cone over the lexicographic square `ConeLexicographicSquare`, the
butterfly space `Butterfly` and the Sierpiński space `Prop`. Each of them is $T_0$, normal, locally
connected and σ-compact, and a finite sum has each of these properties when every summand has it.
Each forbidden property fails for some summand, and so for the sum, since each of these properties
passes from a sum to its summands: the Sierpiński space is not Hausdorff, the cone over the
lexicographic square is neither locally path connected nor separable and the butterfly space is not
weakly locally compact. A sum of two nonempty spaces is not path connected. A short argument from
properties proved in the library; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5256

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5256 holds: the sum of the cone over the lexicographic square, the butterfly space and
the Sierpiński space realises the row. -/
theorem proved :
    OtherPropertiesRowMUA9x128T0AndNotT2AndNormalAndNotPathConnectedAndLocallH4D295C := by
  have := ConeLexicographicSquare.not_locallyPathConnectedSpace
  have := ConeLexicographicSquare.not_separableSpace
  have := ConeLexicographicSquare.not_secondCountableTopology
  have := ConeLexicographicSquare.not_completelyNormalSpace
  have := Butterfly.not_secondCountableTopology
  have : PerfectlyNormalSpace Butterfly :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  have := Butterfly.not_weaklyLocallyCompactSpace
  have := Sierpinski.locallyPathConnectedSpace
  have := Sierpinski.not_t1Space
  have := Sierpinski.not_t2Space
  have := Solutions.Sweep29E2Sums.not_regularSpace
  have : ¬CompletelyRegularSpace Prop := fun _ ↦
    Solutions.Sweep29E2Sums.not_regularSpace inferInstance
  refine ⟨ConeLexicographicSquare ⊕ (Butterfly ⊕ Prop), inferInstance, ?_⟩
  sumWitnessTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5256
