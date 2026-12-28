/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.TsabanSelection.TowerScale
public import TopologyByExample.Spaces.PsiBranches

/-!
# Choosing branches with indexed γ selection

A family of branches of size 𝔱 can diagonalise sequences of open sets
that cover each branch eventually. If 𝔱 is small this follows by bounding
the thresholds. Otherwise take an unbounded tower with the finite sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Cardinal

namespace TopologyByExample.PsiPartitions

open ScaleSets CardinalCharacteristics SelectionPrinciples

/-- A set of branches of size 𝔱 with indexed eventual selection. -/
theorem exists_selecting_set : ∃ A : Set Bits, #A = towerNumber ∧ IsEventualSelectionSet A := by
  rcases towerNumber_le_boundingNumber.eq_or_lt with ht | ht
  · obtain ⟨f, hf, hu, hd⟩ := exists_unbounded_tower ht
    exact ⟨withFiniteSupport f, (cardinal_withFiniteSupport_of_unbounded hf hu).trans ht.symm,
      eventual_selection_of_tower hf hu fun a b h ↦ (hd a b h).1⟩
  have le : #towerLength.ToType ≤ #Bits := by
    rw [mk_toType_towerLength, show #Bits = 𝔠 by simp [Bits]]
    exact towerNumber_le_continuum
  obtain ⟨e⟩ := le
  have hc := (mk_range_eq e e.injective).trans mk_toType_towerLength
  refine ⟨range e, hc, fun G _ he ↦ ?_⟩
  choose f hf using fun x : range e ↦ fun n ↦ eventually_atTop.mp (he x x.property n)
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt
    (mk_range_le.trans_lt (hc.trans_lt ht) : #(range f) < boundingNumber)
  refine ⟨g, fun x hx ↦ ?_⟩
  exact (hg _ (mem_range_self ⟨x, hx⟩)).mono fun n hn ↦ hf ⟨x, hx⟩ n _ hn

/-- Fix one of the families given by the selection theorem. -/
noncomputable def selectingSet : Set Bits := exists_selecting_set.choose

/-- There are 𝔱 branches in the chosen family. -/
theorem selectingSet_size : #selectingSet = towerNumber := exists_selecting_set.choose_spec.1

/-- The family of branches is uncountable. -/
theorem selectingSet_uncountable : Uncountable selectingSet :=
  aleph0_lt_mk_iff.mp (aleph0_lt_towerNumber.trans_eq selectingSet_size.symm)

/-- The choices for each row can be made eventually good for all the branches. -/
theorem selectingSet_selection : IsEventualSelectionSet selectingSet :=
  exists_selecting_set.choose_spec.2

end TopologyByExample.PsiPartitions
