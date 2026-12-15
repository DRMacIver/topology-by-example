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
public import TopologyByExample.Theorems.OrderTopology

/-!
# TBE-OP-5217: not comp reg, normal, path conn, not compact, cnt compact, not seq compact, WLC

We prove the row using `(WedgeAt ContinuumCube LongRay 0 ⊥) × Prop`. The wedge of `ContinuumCube`
and `LongRay` is normal, path connected, countably compact, weakly locally compact, noncompact, and
not sequentially compact (since `ContinuumCube` contains a copy of `βℕ`). Multiplying by `Prop`
destroys complete regularity while preserving all other properties. A short argument; not claimed
as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5217

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5217 holds: `(WedgeAt ContinuumCube LongRay (fun _ ↦ 0) ⊥) × Prop` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x086NotCompletelyRegularAndNormalAndPathConnectedAnH9B5FEB := by
  let p₀ : ContinuumCube := fun _ ↦ 0
  have : CompactSpace ContinuumCube := ContinuumCube.compactSpace
  have : T2Space ContinuumCube := ContinuumCube.t2Space
  have : InjectivelyPathConnectedSpace ContinuumCube := ContinuumCube.injectivelyPathConnectedSpace
  have : PathPreconnectedSpace ContinuumCube := inferInstance
  have : CompletelyNormalSpace LongRay := OrderTopology.completelyNormalSpace
  have : CountablyCompactSpace (WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay)) :=
    wedgeAt_countablyCompactSpace
  have : NormalSpace (WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay)) :=
    (WedgeAt.normalSpace_iff isClosed_singleton isClosed_singleton).2
      ⟨inferInstance, inferInstance⟩
  have : PathPreconnectedSpace (WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay)) :=
    WedgeAt.pathPreconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩
  have : WeaklyLocallyCompactSpace (WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay)) :=
    wedgeAt_weaklyLocallyCompactSpace isClosed_singleton isClosed_singleton
  have : PathPreconnectedSpace Prop := Sierpinski.pathPreconnectedSpace
  have hnotSeq : ¬SeqCompactSpace ContinuumCube := by
    have : ContainsBetaNat ContinuumCube := CompactHausdorff.continuumCube_containsBetaNat
    exact CompactHausdorff.containsBetaNat_t2_not_seqCompact
  refine ⟨WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay) × Prop, inferInstance,
    fun _ ↦ by
      have hK : IsCompact (Set.univ : Set (WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay))) := by
        have h := isCompact_univ.image
          (continuous_fst (X := WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay)) (Y := Prop))
        rwa [Set.image_univ, Prod.fst_surjective.range_eq] at h
      have : CompactSpace (WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay)) := ⟨hK⟩
      exact LongRay.not_compactSpace (wedgeAt_compactSpace_right
        (X := ContinuumCube) (Y := LongRay) (x₀ := p₀) (y₀ := ⊥)),
    not_completelyRegularSpace_prod_prop,
    countablyCompactSpace_prod_of_compactSpace_right,
    normalSpace_prod_prop,
    pathPreconnectedSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩,
    fun _ ↦ by
      have : SeqCompactSpace (WedgeAt ContinuumCube LongRay p₀ (⊥ : LongRay)) :=
        seqCompactSpace_of_prod_left (Y := Prop)
      exact hnotSeq (wedgeAt_seqCompactSpace_left
        (X := ContinuumCube) (Y := LongRay) (x₀ := p₀) (y₀ := ⊥)),
    weaklyLocallyCompactSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5217
