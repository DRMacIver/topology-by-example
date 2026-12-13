/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.OpenProblems.Solutions.Sweep30E1Ops
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesCore

/-!
# TBE-OP-5244: not reg, normal, not comp normal, not conn, LC, not LPC, not 1st cnt, Lind, not σ-c

We prove the row using `(ℕ → ℝ) ⊕ (OnePoint OpenLongRay × Prop)`. Both summands are normal,
locally connected, and Lindelöf. The first summand is not σ-compact, while the second is not
regular, not completely normal, not first countable, and not locally path connected; the disjoint
sum of two nonempty spaces is not connected. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5244

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5244 holds: `(ℕ → ℝ) ⊕ (OnePoint OpenLongRay × Prop)` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA9x116NotRegularAndNormalAndNotCompletelyNormalAndNotHD80E38 := by
  have : T2Space (OnePoint OpenLongRay) := t2Space_onePoint_iff.2 ⟨inferInstance, inferInstance⟩
  have : PathPreconnectedSpace (OnePoint OpenLongRay) := LongCircle.pathPreconnectedSpace
  have : PreconnectedSpace (OnePoint OpenLongRay) := inferInstance
  have : LocallyConnectedSpace (OnePoint OpenLongRay) := LongCircle.locallyConnectedSpace
  obtain ⟨x₀⟩ := (inferInstance : Nonempty OpenLongRay)
  have : Nontrivial (OnePoint OpenLongRay) := ⟨⟨OnePoint.infty, x₀, OnePoint.infty_ne_coe x₀⟩⟩
  have : NormalSpace (OnePoint OpenLongRay × Prop) := normalSpace_prod_prop
  have : LocallyPathConnectedSpace Prop := Sierpinski.locallyPathConnectedSpace
  have : LocallyConnectedSpace Prop := inferInstance
  have hnotSigma : ¬SigmaCompactSpace (ℕ → ℝ) := fun _ ↦ by
    have : NowhereLocallyCompactSpace (ℕ → ℝ) := PolishSpaces.realPower_nowhereLocallyCompact
    have hE : IsEmpty (ℕ → ℝ) := PolishSpaces.sigmaCompact_t2_baire_nowhereLocallyCompact_isEmpty
    exact hE.false (fun _ ↦ (0 : ℝ))
  have hnotFC : ¬FirstCountableTopology (OnePoint OpenLongRay) := fun _ ↦
    LongCircle.not_sequentialSpace inferInstance
  refine ⟨(ℕ → ℝ) ⊕ (OnePoint OpenLongRay × Prop), inferInstance,
    fun h ↦ not_completelyNormalSpace_prod_prop_of_t1_connected (X := OnePoint OpenLongRay)
      (completelyNormalSpace_sum_iff.1 h).2,
    not_preconnectedSpace_sum,
    fun h ↦ hnotFC (firstCountableTopology_prod_iff.1 (firstCountableTopology_sum_iff.1 h).2).1,
    lindelofSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    locallyConnectedSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ LongCircle.not_locallyPathConnectedSpace
      (locallyPathConnectedSpace_prod_iff.1 (locallyPathConnectedSpace_sum_iff.1 h).2).1,
    normalSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ not_regularSpace_prod_prop (X := OnePoint OpenLongRay)
      (regularSpace_sum_iff.1 h).2,
    fun h ↦ hnotSigma (sigmaCompactSpace_sum_iff.1 h).1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5244
