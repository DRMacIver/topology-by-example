/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Spaces.CompactSuslinInterval
import TopologyByExample.Operators.WedgeBlowUpCovering
import TopologyByExample.Theorems.SparseTwin045
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.Category

/-!
# A Suslin interval with a rational cone

The cone supplies a meagre summand of the connected wedge.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SuslinRationalCone

open RationalCone

/-- The wedge under diamond gives the witness required by TBE-OP-11690. -/
public theorem op11690 (h : OrdinalCombinatorics.Diamond) :
    FrontierMined.GeneralObstructionRowMUA11690 := by
  let st := SetTheory.existsBinarySouslinTree_of_diamond h
  let I := SuslinProductCone.Interval st
  let C := Cone (0 : ℝ)
  have : Nonempty C := ⟨vertex (0 : ℝ)⟩
  have := hasClosedPoint_of_t1Space (X := I)
  have := hasClosedPoint_of_t1Space (X := C)
  have hs : SigmaCompactSpace C := by
    have : SigmaCompactSpace (ℝ × ℚ) :=
      sigmaCompactSpace_prod_iff.mpr ⟨inferInstance, sigmaCompactSpace_of_countable⟩
    apply sigmaCompactSpace_of_surjective (continuous_incl (0 : ℝ))
    intro z
    obtain ⟨q, hq⟩ := z.property
    exact ⟨(z.val.1, q), Subtype.ext (Prod.ext rfl hq.symm)⟩
  refine ⟨ClosedPointWedge I C, inferInstance,
    ClosedPointWedge.perfectlyNormalSpace_iff.mpr ⟨inferInstance, inferInstance⟩,
    ClosedPointWedge.preconnectedSpace_iff.mpr ⟨inferInstance, preconnectedSpace _⟩, ?_,
    fun hp ↦ SuslinProductCone.interval_not_separable st
      (ClosedPointWedge.separableSpace_iff.mp hp).1,
    ClosedPointWedge.sigmaCompactSpace_iff.mpr ⟨inferInstance, hs⟩, ?_⟩
  · intro hp
    obtain ⟨x, y, hxy⟩ := exists_pair_ne I
    exact hxy (TotallyPathDisconnectedSpace.eq_of_joined x y
      ((ClosedPointWedge.pathPreconnectedSpace_iff.mp hp).1.joined x y))
  · intro hl
    have := (ClosedPointWedge.weaklyLocallyCompactSpace_iff.mp hl).2
    exact not_isMeagre_univ_of_baireSpace (X := C) (isMeagre_univ (0 : ℝ))

end TopologyByExample.OpenProblems.Resolved.SuslinRationalCone
