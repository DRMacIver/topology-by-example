/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.TaggedRowsStatement
public import TopologyByExample.Forcing.Examples.ThinBranchRelations
public import TopologyByExample.Spaces.PLots
public import TopologyByExample.Forcing.Ambient.Order
public import TopologyByExample.Forcing.Ambient.Ordinals

/-!
# Coding ordinal labels and the second uncountable cardinal

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.TaggedRows

open _root_.TopologyByExample.Forcing.ThinBranch

open Cardinal CohenSymmetry PLotsSpace

/-- Code the points of a well-ordered interval by their ordinal ranks. -/
def ord (o : Ordinal.{0}) : Coding o.ToType o.toZFSet where
  enc i := toZFSetOrderIso o i
  inj := Subtype.val_injective.comp (toZFSetOrderIso o).injective
  mem i := (toZFSetOrderIso o i).property
  onto _ h := exists_toZFSetOrderIso_eq h

theorem mem_ord {o : Ordinal.{0}} {i j : o.ToType} :
    (ord o).enc i ∈ (ord o).enc j ↔ i < j :=
  toZFSetOrderIso_mem_iff

theorem ord_segment {o : Ordinal.{0}} (i : o.ToType) :
    (ord o).image (Set.Iio i) = (ord o).enc i := by
  apply ZFSet.ext
  intro x
  rw [show (ord o).enc i = (toZFSetOrderIso o i : ZFSet.{0}) from rfl,
    mem_toZFSetOrderIso_iff]
  constructor
  · intro h
    obtain ⟨j, rfl⟩ := ((ord o).restrict _).onto _ h
    exact ⟨_, j.property, rfl⟩
  rintro ⟨j, hj, rfl⟩
  exact (ord o).mem_image.mpr hj

theorem first : Next Set.univ ZFSet.omega (Ordinal.omega.{0} 1).toZFSet := by
  rw [← aleph1In_univ]
  exact ⟨⟨isOrdinal_aleph1In, fun _ h ↦ isCountableIn_of_mem_aleph1In h⟩,
    not_isCountableIn_aleph1In⟩

theorem second_ord : ordTwo.toZFSet = aleph2In (Set.univ : Set ZFSet.{0}) := by
  rw [aleph2In_univ, ordTwo, succ_aleph, one_add_one_eq_two, ord_aleph]

theorem second : Next Set.univ (Ordinal.omega.{0} 1).toZFSet ordTwo.toZFSet := by
  rw [second_ord, ← aleph1In_univ]
  exact ⟨⟨isOrdinal_aleph2In, fun _ h ↦ hasInjectionIn_of_mem_cardSuccIn aleph1In_mem h⟩,
    not_hasInjectionIn_aleph2In_aleph1In⟩

theorem eq_second {C I : ZFSet.{0}} (hc : Next Set.univ ZFSet.omega C)
    (hi : Next Set.univ C I) : I = ordTwo.toZFSet := by
  have he := eq_aleph1In_of_char (Set.mem_univ C) hc.1.1 hc.2 hc.1.2
  rw [he] at hi
  rw [second_ord]
  exact eq_cardSuccIn_of_char aleph1In_mem hi.1.1 hi.2 hi.1.2

end TopologyByExample.Forcing.TaggedRows
