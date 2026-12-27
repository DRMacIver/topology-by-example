/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.IdealRefinement
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Nowhere dense deletions with a size bound

Refine a topology by the ideal of nowhere dense sets of size
at most an infinite cardinal. Taking the cardinal large enough
recovers the α-topology of Njåstad.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

/-- Nowhere dense sets with a common infinite cardinal bound. -/
noncomputable def ideal (X : Type) [TopologicalSpace X] (κ : Cardinal.{0}) :
    Order.Ideal (Set X) where
  carrier := {E | IsNowhereDense E ∧ #E ≤ max ℵ₀ κ}
  lower' := fun _ _ h ⟨hn, he⟩ ↦ ⟨hn.mono h, (mk_le_mk_of_subset h).trans he⟩
  nonempty' := ⟨∅, isNowhereDense_empty, by simp⟩
  directed' := fun E ⟨he, hc⟩ F ⟨hf, hd⟩ ↦
    ⟨E ∪ F, ⟨he.union hf, (mk_union_le E F).trans (Cardinal.add_le_of_le
      (le_max_left _ _) hc hd)⟩, subset_union_left, subset_union_right⟩

/-- The refinement obtained by these deletions. -/
abbrev Space (X : Type) [TopologicalSpace X] (κ : Cardinal.{0}) :=
  IdealRefinement (ideal X κ)

theorem mem_ideal {E : Set X} :
    E ∈ ideal X κ ↔ IsNowhereDense E ∧ #E ≤ max ℵ₀ κ := Iff.rfl

theorem countable_mem {E : Set X} (hn : IsNowhereDense E) (hc : E.Countable) :
    E ∈ ideal X κ :=
  ⟨hn, (le_aleph0_iff_set_countable.mpr hc).trans (le_max_left _ _)⟩

theorem open_piece {U E : Set X} (hu : IsOpen U) (hne : U.Nonempty) (he : IsNowhereDense E) :
    (U \ closure E).Nonempty := by
  by_contra! h
  have hsub : U ⊆ closure E := sdiff_eq_empty.mp h
  exact hne.ne_empty (eq_empty_of_subset_empty (he ▸ interior_maximal hsub hu))

theorem codense : Codense (ideal X κ) := by
  intro E he U hu hne
  obtain ⟨x, hx, h⟩ := open_piece hu hne (mem_ideal.mp he).1
  exact ⟨x, hx, fun hx' ↦ h (subset_closure hx')⟩

end TopologyByExample.ThinDeletion
