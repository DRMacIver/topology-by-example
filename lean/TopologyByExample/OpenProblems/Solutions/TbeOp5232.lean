/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.UniformConeCovering
public import TopologyByExample.OpenProblems.Solutions.Sweep30E1Ops
public import TopologyByExample.OpenProblems.Solutions.Sweep30E1Witnesses
public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.Paracompactness

/-!
# TBE-OP-5232: regular, not normal, path connected, not LPC, not countably compact, WLC

We prove the row using `(LongRay × OnePoint OpenLongRay) × ℝ`. All three factors are regular, path
connected, and weakly locally compact. The product contains `LongRay × OnePoint OpenLongRay` as a
closed non-normal subspace, `OnePoint OpenLongRay` is not locally path connected, and `ℝ` is not
countably compact. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5232

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5232 holds: `(LongRay × OnePoint OpenLongRay) × ℝ` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA6x104RegularAndNotNormalAndPathConnectedAndNotLocallHCE0D66 := by
  have : T2Space (OnePoint OpenLongRay) := t2Space_onePoint_iff.2 ⟨inferInstance, inferInstance⟩
  have : PathPreconnectedSpace (OnePoint OpenLongRay) := LongCircle.pathPreconnectedSpace
  have : CompletelyNormalSpace LongRay := OrderTopology.completelyNormalSpace
  have : RegularSpace LongRay := regularSpace_of_t1Space_of_normalSpace
  have : PathPreconnectedSpace (LongRay × OnePoint OpenLongRay) :=
    pathPreconnectedSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩
  have : WeaklyLocallyCompactSpace (LongRay × OnePoint OpenLongRay) :=
    weaklyLocallyCompactSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩
  have hnotCC : ¬CountablyCompactSpace ℝ := fun _ ↦ by
    have : CompactSpace ℝ := compactSpace_of_paracompactSpace_of_countablyCompactSpace
    exact not_compactSpace_iff.2 ⟨NoncompactSpace.noncompact_univ⟩ this
  have hce : Topology.IsClosedEmbedding
      (fun p : LongRay × OnePoint OpenLongRay ↦ (p, (0 : ℝ))) := by
    refine ⟨⟨⟨?_⟩, fun _ _ h ↦ (Prod.mk.inj h).1⟩, ?_⟩
    · symm
      rw [instTopologicalSpaceProd, induced_inf, induced_compose, induced_compose]
      change TopologicalSpace.induced id _ ⊓ TopologicalSpace.induced (fun _ ↦ (0 : ℝ)) _ = _
      rw [induced_id, induced_const, inf_top_eq]
    · have : Set.range (fun p : LongRay × OnePoint OpenLongRay ↦ (p, (0 : ℝ))) =
          Set.univ ×ˢ {(0 : ℝ)} := by ext ⟨p, r⟩; simp [eq_comm]
      rw [this]
      exact isClosed_univ.prod isClosed_singleton
  refine ⟨(LongRay × OnePoint OpenLongRay) × ℝ, inferInstance,
    fun _ ↦ hnotCC (countablyCompactSpace_of_prod_right (X := LongRay × OnePoint OpenLongRay)),
    fun h ↦ LongCircle.not_locallyPathConnectedSpace
      (locallyPathConnectedSpace_prod_iff.1 (locallyPathConnectedSpace_prod_iff.1 h).1).2,
    fun _ ↦ not_normalSpace_longRay_prod_onePoint_openLongRay hce.normalSpace,
    pathPreconnectedSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩,
    inferInstance,
    weaklyLocallyCompactSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5232
