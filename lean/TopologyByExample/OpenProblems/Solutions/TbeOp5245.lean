/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep30E1Ops
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Theorems.Compactness

/-!
# TBE-OP-5245: T0, not T1, normal, not conn, LC, not LPC, not sep, σ-compact, not WLC

We prove the row using `OnePoint OpenLongRay ⊕ (Butterfly × Prop)`. Both summands are T0, normal,
locally connected, and σ-compact. The first summand is neither separable nor locally path
connected, while the second is neither T1 nor weakly locally compact; the disjoint sum of two
nonempty spaces is not connected. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5245

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5245 holds: `OnePoint OpenLongRay ⊕ (Butterfly × Prop)` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA9x117T0AndNotT1AndNormalAndNotConnectedAndLocallyConHDCDDAD := by
  have : T2Space (OnePoint OpenLongRay) := t2Space_onePoint_iff.2 ⟨inferInstance, inferInstance⟩
  have : LocallyConnectedSpace (OnePoint OpenLongRay) := LongCircle.locallyConnectedSpace
  have : PerfectlyNormalSpace Butterfly :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  have : NormalSpace (Butterfly × Prop) := normalSpace_prod_prop
  have : LocallyPathConnectedSpace Prop := Sierpinski.locallyPathConnectedSpace
  have : LocallyConnectedSpace Prop := inferInstance
  have hnotSep : ¬TopologicalSpace.SeparableSpace (OnePoint OpenLongRay) := fun h ↦ by
    obtain ⟨D, hDcnt, hDdense⟩ := h.exists_countable_dense
    obtain ⟨b, hb⟩ := OpenLongRay.bddAbove_of_countable
      (hDcnt.preimage (OnePoint.coe_injective (X := OpenLongRay)))
    obtain ⟨z, hz, hzD⟩ := hDdense.inter_open_nonempty (((↑) : OpenLongRay → _) '' Set.Ioi b)
      (OnePoint.isOpenEmbedding_coe.isOpenMap _ isOpen_Ioi)
      ((Set.nonempty_Ioi (a := b)).image _)
    rcases hz with ⟨x, hx, rfl⟩
    exact (lt_irrefl b) (hx.trans_le (hb hzD))
  refine ⟨OnePoint OpenLongRay ⊕ (Butterfly × Prop), inferInstance,
    not_preconnectedSpace_sum,
    locallyConnectedSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ LongCircle.not_locallyPathConnectedSpace (locallyPathConnectedSpace_sum_iff.1 h).1,
    normalSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ hnotSep (TopologicalSpace.separableSpace_sum_iff.1 h).1,
    sigmaCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    t0Space_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ not_t1Space_prod_prop (X := Butterfly) (t1Space_sum_iff.1 h).2,
    fun h ↦ Butterfly.not_weaklyLocallyCompactSpace
      (weaklyLocallyCompactSpace_prod_iff.1 (weaklyLocallyCompactSpace_sum_iff.1 h).2).1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5245
