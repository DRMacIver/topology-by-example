/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep30E1Ops
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.WedgeAt
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.Paracompactness

/-!
# TBE-OP-5213: not regular, normal, connected, not Lindelöf, cnt compact, not seq compact, WLC

We prove the row using `(WedgeAt ContinuumCube LongRay 0 ⊥) × Prop`. The wedge of `ContinuumCube`
and `LongRay` is normal, connected, countably compact, and weakly locally compact; `ContinuumCube`
contains a copy of `βℕ` (so it is not sequentially compact) and `LongRay` is not Lindelöf.
Multiplying by `Prop` destroys regularity while preserving all other properties. A short argument;
not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5213

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5213 holds: `(WedgeAt ContinuumCube LongRay (fun _ ↦ 0) ⊥) × Prop` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x082NotRegularAndNormalAndConnectedAndNotLindelofAnHEA97E4 := by
  let p₀ : ContinuumCube := fun _ ↦ 0
  have : CompactSpace ContinuumCube := ContinuumCube.compactSpace
  have : T2Space ContinuumCube := ContinuumCube.t2Space
  have : InjectivelyPathConnectedSpace ContinuumCube := ContinuumCube.injectivelyPathConnectedSpace
  have : PathPreconnectedSpace ContinuumCube := inferInstance
  have : PreconnectedSpace ContinuumCube := inferInstance
  have : CompletelyNormalSpace LongRay := OrderTopology.completelyNormalSpace
  have : RegularSpace LongRay := regularSpace_of_t1Space_of_normalSpace
  have : CountablyCompactSpace (WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay)) :=
    wedgeAt_countablyCompactSpace
  have : NormalSpace (WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay)) :=
    (WedgeAt.normalSpace_iff isClosed_singleton isClosed_singleton).2
      ⟨inferInstance, inferInstance⟩
  have : PreconnectedSpace (WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay)) :=
    WedgeAt.preconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩
  have : WeaklyLocallyCompactSpace (WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay)) :=
    wedgeAt_weaklyLocallyCompactSpace isClosed_singleton isClosed_singleton
  have : PathPreconnectedSpace Prop := Sierpinski.pathPreconnectedSpace
  have : PreconnectedSpace Prop := inferInstance
  have hnotLind : ¬LindelofSpace LongRay := fun _ ↦ by
    have : ParacompactSpace LongRay := paracompactSpace_of_regularSpace_of_lindelofSpace
    exact LongRay.not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace
  have hnotSeq : ¬SeqCompactSpace ContinuumCube := by
    have : ContainsBetaNat ContinuumCube := CompactHausdorff.continuumCube_containsBetaNat
    exact CompactHausdorff.containsBetaNat_t2_not_seqCompact
  refine ⟨WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay) × Prop, inferInstance,
    inferInstance,
    countablyCompactSpace_prod_of_compactSpace_right,
    fun _ ↦ by
      have : LindelofSpace (WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay)) :=
        lindelofSpace_of_prod_left (Y := Prop)
      exact hnotLind (wedgeAt_lindelofSpace_right
        (X := ContinuumCube) (Y := LongRay) (x₀ := p₀) (y₀ := ⊥)),
    normalSpace_prod_prop,
    not_regularSpace_prod_prop,
    fun _ ↦ by
      have : SeqCompactSpace (WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay)) :=
        seqCompactSpace_of_prod_left (Y := Prop)
      exact hnotSeq (wedgeAt_seqCompactSpace_left
        (X := ContinuumCube) (Y := LongRay) (x₀ := p₀) (y₀ := ⊥)),
    weaklyLocallyCompactSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5213
