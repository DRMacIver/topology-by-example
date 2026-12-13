/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.LongLexicographicOrder
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.OmegaBounded
public import TopologyByExample.OpenProblems.Solutions.Sweep30E1Ops
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Spaces.HausdorffNormalCompactParacompactSpaces
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.Paracompactness

/-!
# TBE-OP-5239: normal, not comp normal, connected, not path conn, loc conn, not Lindelöf, seq comp

We prove the row using `LongLexicographicRay × Prop`. The long lexicographic ray is connected,
locally connected, T₁, normal, not path connected, not Lindelöf, and sequentially compact;
multiplying by the Sierpiński space `Prop` destroys complete normality while preserving these
properties. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5239

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E1

/-- TBE-OP-5239 holds: `LongLexicographicRay × Prop` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA7x111NormalAndNotCompletelyNormalAndConnectedAndNotPHD5F8B6 := by
  have : Nonempty LongLexicographicRay := LongLexicographicRayProfile.nonempty
  have : Nontrivial LongLexicographicRay := LongLexicographicRayProfile.nontrivial
  have : PreconnectedSpace LongLexicographicRay := LongLexicographicRayProfile.preconnectedSpace
  have : TotallyPathDisconnectedSpace LongLexicographicRay :=
    LongLexicographicRayProfile.totallyPathDisconnectedSpace
  have : LocallyConnectedSpace LongLexicographicRay :=
    locallyConnectedSpace_of_exists_linearOrder LongLexicographicRayProfile.linearlyOrderable
  have : CompletelyNormalSpace LongLexicographicRay := OrderTopology.completelyNormalSpace
  have : RegularSpace LongLexicographicRay := regularSpace_of_t1Space_of_normalSpace
  have : CountablyCompactSpace LongLexicographicRay :=
    countablyCompactSpace_of_omegaBounded LongLexicographicRayProfile.omegaBounded
  have : NormalSpace (LongLexicographicRay × Prop) := normalSpace_prod_prop
  have : PathPreconnectedSpace Prop := Sierpinski.pathPreconnectedSpace
  have : LocallyPathConnectedSpace Prop := Sierpinski.locallyPathConnectedSpace
  have hnotPath : ¬PathPreconnectedSpace LongLexicographicRay := fun _ ↦ by
    obtain ⟨a, b, hab⟩ := exists_pair_ne LongLexicographicRay
    exact hab (TotallyPathDisconnectedSpace.eq_of_joined a b (PathPreconnectedSpace.joined a b))
  have hnotLind : ¬LindelofSpace LongLexicographicRay := fun _ ↦ by
    have : ParacompactSpace LongLexicographicRay :=
      paracompactSpace_of_regularSpace_of_lindelofSpace
    exact LongLexicographicRayProfile.not_compactSpace
      compactSpace_of_paracompactSpace_of_countablyCompactSpace
  refine ⟨LongLexicographicRay × Prop, inferInstance,
    not_completelyNormalSpace_prod_prop_of_t1_connected,
    inferInstance,
    fun h ↦ hnotLind (lindelofSpace_of_prod_left (Y := Prop)),
    inferInstance,
    inferInstance,
    fun h ↦ hnotPath (pathPreconnectedSpace_prod_iff.1 h).1,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5239
