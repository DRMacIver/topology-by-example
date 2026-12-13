/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.OmegaBounded
public import TopologyByExample.Theorems.UniformConeCovering
public import TopologyByExample.OpenProblems.Solutions.Sweep30E1Ops
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.WedgeAt
public import TopologyByExample.Spaces.HausdorffNormalCompactParacompactSpaces
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.Paracompactness

/-!
# TBE-OP-5242: normal, not comp normal, conn, not path conn, LC, not Lind, not cnt comp, WLC

We prove the row using `(WedgeAt ℝ LongLexicographicRay 0 ⊥) × Prop`. The wedge of `ℝ` and
`LongLexicographicRay` is T1, normal, connected, locally connected, and weakly locally compact;
`ℝ` is not countably compact, and `LongLexicographicRay` is neither path connected nor Lindelöf.
Multiplying by `Prop` destroys complete normality while preserving all other properties. A short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5242

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5242 holds: `(WedgeAt ℝ LongLexicographicRay 0 ⊥) × Prop` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA8x114NormalAndNotCompletelyNormalAndConnectedAndNotPH727ABF := by
  have : Nonempty LongLexicographicRay := LongLexicographicRayProfile.nonempty
  have : Nontrivial LongLexicographicRay := LongLexicographicRayProfile.nontrivial
  have : PreconnectedSpace LongLexicographicRay := LongLexicographicRayProfile.preconnectedSpace
  have : LocallyConnectedSpace LongLexicographicRay := locallyConnectedSpace_of_orderTopology
  have : TotallyPathDisconnectedSpace LongLexicographicRay :=
    LongLexicographicRayProfile.totallyPathDisconnectedSpace
  have : CompletelyNormalSpace LongLexicographicRay := OrderTopology.completelyNormalSpace
  have : RegularSpace LongLexicographicRay := regularSpace_of_t1Space_of_normalSpace
  have : CountablyCompactSpace LongLexicographicRay :=
    countablyCompactSpace_of_omegaBounded LongLexicographicRayProfile.omegaBounded
  have : WeaklyLocallyCompactSpace LongLexicographicRay :=
    LongLexicographicRayProfile.weaklyLocallyCompactSpace
  let b₀ : LongLexicographicRay := Classical.arbitrary LongLexicographicRay
  have : T1Space (WedgeAt ℝ LongLexicographicRay (0 : ℝ) b₀) :=
    (WedgeAt.t1Space_iff isClosed_singleton isClosed_singleton).2 ⟨inferInstance, inferInstance⟩
  have : PreconnectedSpace (WedgeAt ℝ LongLexicographicRay (0 : ℝ) b₀) :=
    WedgeAt.preconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩
  have : LocallyConnectedSpace (WedgeAt ℝ LongLexicographicRay (0 : ℝ) b₀) :=
    (WedgeAt.locallyConnectedSpace_iff isClosed_singleton isClosed_singleton).2
      ⟨inferInstance, inferInstance⟩
  have : NormalSpace (WedgeAt ℝ LongLexicographicRay (0 : ℝ) b₀) :=
    (WedgeAt.normalSpace_iff isClosed_singleton isClosed_singleton).2
      ⟨inferInstance, inferInstance⟩
  have : WeaklyLocallyCompactSpace (WedgeAt ℝ LongLexicographicRay (0 : ℝ) b₀) :=
    wedgeAt_weaklyLocallyCompactSpace isClosed_singleton isClosed_singleton
  have : Nontrivial (WedgeAt ℝ LongLexicographicRay (0 : ℝ) b₀) :=
    ⟨⟨WedgeAt.inl 0, WedgeAt.inl 1, fun h ↦ by
      have : (0 : ℝ) = 1 := WedgeAt.inl_injective h
      norm_num at this⟩⟩
  have : PathPreconnectedSpace Prop := Sierpinski.pathPreconnectedSpace
  have : PreconnectedSpace Prop := inferInstance
  have : LocallyPathConnectedSpace Prop := Sierpinski.locallyPathConnectedSpace
  have : LocallyConnectedSpace Prop := inferInstance
  have hnotCC : ¬CountablyCompactSpace ℝ := fun _ ↦ by
    have : CompactSpace ℝ := compactSpace_of_paracompactSpace_of_countablyCompactSpace
    exact not_compactSpace_iff.2 ⟨NoncompactSpace.noncompact_univ⟩ this
  have hnotLind : ¬LindelofSpace LongLexicographicRay := fun _ ↦ by
    have : ParacompactSpace LongLexicographicRay :=
      paracompactSpace_of_regularSpace_of_lindelofSpace
    exact LongLexicographicRayProfile.not_compactSpace
      compactSpace_of_paracompactSpace_of_countablyCompactSpace
  have hnotPath : ¬PathPreconnectedSpace LongLexicographicRay := fun _ ↦ by
    obtain ⟨a, b, hab⟩ := exists_pair_ne LongLexicographicRay
    exact hab (TotallyPathDisconnectedSpace.eq_of_joined a b (PathPreconnectedSpace.joined a b))
  refine ⟨WedgeAt ℝ LongLexicographicRay (0 : ℝ) b₀ × Prop, inferInstance,
    not_completelyNormalSpace_prod_prop_of_t1_connected,
    inferInstance,
    fun _ ↦ by
      have : CountablyCompactSpace (WedgeAt ℝ LongLexicographicRay (0 : ℝ) b₀) :=
        countablyCompactSpace_of_prod_left (Y := Prop)
      exact hnotCC (wedgeAt_countablyCompactSpace_left
        (X := ℝ) (Y := LongLexicographicRay) (x₀ := 0) (y₀ := b₀)),
    fun _ ↦ by
      have : LindelofSpace (WedgeAt ℝ LongLexicographicRay (0 : ℝ) b₀) :=
        lindelofSpace_of_prod_left (Y := Prop)
      exact hnotLind (wedgeAt_lindelofSpace_right
        (X := ℝ) (Y := LongLexicographicRay) (x₀ := 0) (y₀ := b₀)),
    locallyConnectedSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩,
    normalSpace_prod_prop,
    fun h ↦ hnotPath (WedgeAt.pathPreconnectedSpace_iff.1
      (pathPreconnectedSpace_prod_iff.1 h).1).2,
    weaklyLocallyCompactSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5242
