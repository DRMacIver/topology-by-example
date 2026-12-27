/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionCategory
public import TopologyByExample.Spaces.DeletionGDelta

/-!
# A closed countable set that cannot be a Gδ

For a Baire countable-deletion refinement of a separable space, a
countable dense set for the original topology can be closed with
every open neighbourhood dense.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

/-- A closed proper set with only dense open neighbourhoods cannot be
a Gδ in a Baire space. -/
theorem not_gdelta_of_dense_neighbourhoods {X : Type*} [TopologicalSpace X] [BaireSpace X]
    {D : Set X} (hc : IsClosed D) (hne : D ≠ univ)
    (ht : ∀ U : Set X, IsOpen U → D ⊆ U → Dense U) : ¬IsGδ D := by
  intro h
  obtain ⟨U, hu, he⟩ := h.eq_iInter_nat
  have hd : Dense D := he.symm ▸ dense_iInter_of_isOpen hu fun n ↦
    ht _ (hu n) (he ▸ iInter_subset U n)
  exact hne (hc.closure_eq.symm.trans hd.closure_eq)

variable {X : Type} [TopologicalSpace X] [T1Space X] [BaireSpace X]
  [HereditarilyLindelofSpace X] [Nonempty X] [SeparableSpace X]

omit [HereditarilyLindelofSpace X] [Nonempty X] in
/-- One countable set has all its open neighbourhoods dense. -/
theorem dense_neighbourhoods (hn : ¬HasIsolatedPoint X) :
    ∃ D : Set (CountableDeletion X), D.Countable ∧
      ∀ U : Set (CountableDeletion X), IsOpen U → (D \ U).Finite → Dense U :=
  dense_of_cofinite bijective_out (uncountable_open hn) fun _ h _ hx ↦ near_open h hx

/-- The refinement of a nonempty crowded separable hereditarily Lindelöf
Baire T₁ space is not a Gδ space. -/
theorem not_gdeltaSpace (hn : ¬HasIsolatedPoint X) : ¬GDeltaSpace (CountableDeletion X) := by
  intro h
  obtain ⟨D, hd, ht⟩ := dense_neighbourhoods hn
  have := baire hn
  have hne : D ≠ univ := by
    rintro rfl
    exact uncountable_open hn _ isOpen_univ univ_nonempty
      (countable_univ_iff.mpr (countable_univ_iff.mp hd))
  exact not_gdelta_of_dense_neighbourhoods (isClosedOfCountable hd) hne
    (fun U hu hs ↦ ht U hu (finite_empty.subset (sdiff_eq_empty.mpr hs).subset))
    (h.out (isClosedOfCountable hd))

end TopologyByExample.CountableDeletion
