/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.LongLexicographicOrder
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.Solutions.Sweep30E1Ops
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Spaces.HausdorffNormalCompactParacompactSpaces
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.OrderTopology

/-!
# TBE-OP-5253: not regular, normal, connected, not path conn, not sep, not compact, seq compact

We prove the row using `LongLexicographicRay × Prop`. The long lexicographic ray is normal,
connected, not path connected, ω-bounded noncompact (hence not separable), and sequentially
compact; multiplying by the Sierpiński space `Prop` destroys regularity while preserving these
properties. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5253

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5253 holds: `LongLexicographicRay × Prop` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x125NotRegularAndNormalAndConnectedAndNotPathConnecH1897A8 := by
  have : Nonempty LongLexicographicRay := LongLexicographicRayProfile.nonempty
  have : Nontrivial LongLexicographicRay := LongLexicographicRayProfile.nontrivial
  have : PreconnectedSpace LongLexicographicRay := LongLexicographicRayProfile.preconnectedSpace
  have : TotallyPathDisconnectedSpace LongLexicographicRay :=
    LongLexicographicRayProfile.totallyPathDisconnectedSpace
  have : CompletelyNormalSpace LongLexicographicRay := OrderTopology.completelyNormalSpace
  have : NormalSpace (LongLexicographicRay × Prop) := normalSpace_prod_prop
  have : PathPreconnectedSpace Prop := Sierpinski.pathPreconnectedSpace
  have hnotPath : ¬PathPreconnectedSpace LongLexicographicRay := fun _ ↦ by
    obtain ⟨a, b, hab⟩ := exists_pair_ne LongLexicographicRay
    exact hab (TotallyPathDisconnectedSpace.eq_of_joined a b (PathPreconnectedSpace.joined a b))
  have hnotSep : ¬TopologicalSpace.SeparableSpace LongLexicographicRay := fun _ ↦
    LongLexicographicRayProfile.not_compactSpace
      (compactSpace_of_separableSpace_of_omegaBounded LongLexicographicRayProfile.omegaBounded)
  refine ⟨LongLexicographicRay × Prop, inferInstance,
    fun h ↦ LongLexicographicRayProfile.not_compactSpace (compactSpace_prod_iff.1 h).1,
    inferInstance,
    inferInstance,
    fun h ↦ hnotPath (pathPreconnectedSpace_prod_iff.1 h).1,
    not_regularSpace_prod_prop,
    fun h ↦ hnotSep (separableSpace_of_prod_left (Y := Prop)),
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5253
