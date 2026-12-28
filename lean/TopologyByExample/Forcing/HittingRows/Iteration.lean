/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.OmegaHitting
public import TopologyByExample.Forcing.ProperModels.Assembly

/-!
# Small `ω`-hitting subfamilies without Souslin trees

Alternate an iterand which preserves the sets meeting all infinite sets of a countable elementary
submodel, such as Laver forcing or Hechler forcing, with the poset destroying Souslin trees. Then
every `ω`-hitting family of the last model has an `ω`-hitting subfamily of size at most `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel RowHitting ProperIteration ProperPreservation

variable {M : CTM.{u}} {A : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- Alternate an iterand which preserves the sets meeting all infinite sets of a countable model
with the poset destroying Souslin trees. Then every `ω`-hitting family of the last model has an
`ω`-hitting subfamily of size at most `ℵ₁`. -/
theorem souslinFree_smallHittingIn (hCH : CHIn M.carrier)
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hrow : Supplies A fun N Q ↦ RowPreservingFor N.carrier Q tailRows)
    (hG : IsGeneric (csIterPoset M (souslinFree A) (ZFSet.mem_insert _ _)) G) :
    SmallHittingIn (M.extend _ hG).carrier := by
  refine (allPic_souslinFree hA).smallHittingIn hCH (fun γ hγ K hK ↦ ?_) hG
  by_cases he : γ ∈ evens (aleph2In M.carrier)
  · exact mix_of_mem (evens_mem aleph2In_mem) hrow hγ he hK
  · exact mix_of_notMem (evens_mem aleph2In_mem) ((supplies_treePoset_rowPreserving _ _).mono
      fun _ _ h ↦ h tailRows) hγ he hK

end TopologyByExample.Forcing
