/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointOffsets
public import TopologyByExample.Spaces.IdealPointClosure
public import TopologyByExample.Theorems.SparseCubeModel
public import TopologyByExample.Theorems.GDeltaProperties

/-!
# The pointwise function space as a space of countable supports

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.IdealPoint

namespace System

variable {D Y : Type} [TopologicalSpace Y] [AddGroup Y] [IsTopologicalAddGroup Y]
    (I : System D)

/-- Every finite set belongs to the ideal. -/
theorem small_finite {S : Set D} (hs : S.Finite) : I.Small S := by
  induction S, hs using Set.Finite.induction_on with
  | empty => exact I.empty
  | @insert a S _ _ ih =>
    rw [← singleton_union]
    exact I.union (I.single a) ih

/-- Finitely supported difference coordinates give continuous functions. -/
theorem offset_finite (y : I.Domain → Y) (hy : (support y).Finite) :
    y ∈ range I.offset := by
  apply (I.offset_mem y).mpr
  intro V _ hv
  apply I.small_finite
  refine (hy.preimage I.injective.injOn).subset ?_
  intro d hd
  exact fun h ↦ hd (h.symm ▸ hv)

/-- Distinct values at the isolated points can only differ from the limit
on a countable set of coordinates. -/
theorem offset_countable [FirstCountableTopology Y] [T1Space Y] (x : I.Functions Y) :
    (support (I.offset x)).Countable := by
  obtain ⟨U, ho, he⟩ := isGδ_iff_eq_iInter_nat.mp (gdeltaPoints_of_firstCountable (0 : Y))
  have hs (n) : 0 ∈ U n := mem_iInter.mp (he ▸ mem_singleton (0 : Y)) n
  have hc (n) := I.countable ((I.offset_mem (I.offset x)).mp (mem_range_self _) _
    (ho n) (hs n))
  refine (((countable_iUnion hc).image I.point).insert I.star).mono ?_
  rintro (_ | d) hd
  · exact Or.inl rfl
  refine Or.inr ⟨d, ?_, rfl⟩
  by_contra hn
  have hm : I.offset x (I.point d) ∈ ⋂ n, U n := mem_iInter.mpr fun n ↦
    by_contra fun h ↦ hn (mem_iUnion.mpr ⟨n, h⟩)
  exact hd (he.symm ▸ hm : I.offset x (I.point d) ∈ ({0} : Set Y))

/-- The difference coordinates place the function space between
the finite-support and countable-support subspaces. -/
def functionModel (Y : Type) [TopologicalSpace Y] [AddGroup Y] [IsTopologicalAddGroup Y]
    [T1Space Y] [FirstCountableTopology Y] : SparseCube.Model (I.Functions Y) I.Domain Y where
  f := I.offset
  embedding := I.embedding_offset
  small := I.offset_countable
  finite := I.offset_finite

end System

end TopologyByExample.IdealPoint
