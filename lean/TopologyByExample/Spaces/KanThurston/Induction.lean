/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KanThurston.Empty
public import TopologyByExample.Spaces.KanThurston.Omit
public import TopologyByExample.Spaces.KanThurston.Principal
public import TopologyByExample.Spaces.KanThurston.Retraction
import Mathlib.Order.Preorder.Finite

/-!
# Induction on the lower sets of a finite order

Process each element after all its strict predecessors. A single diagram
keeps track of all lower sets simultaneously. The final projection is
from a finite aspherical order and has acyclic inverse images of all
principal lower sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.KanThurston.Diagram

open Set

variable {P : Type} [PartialOrder P] {T : Diagram P} {L : Set P} {p : P} (D : Seed)

/-- Adding an element preserves all four conditions. -/
theorem Valid.adjoin (h : T.Valid L) (hL : IsLowerSet L) (hp : p ∉ L) :
    (T.adjoin p D).Valid (insert p L) where
  support := T.adjoin_support p D h
  envelope := by
    intro A hA
    by_cases ha : p ∈ A
    · exact h.envelope_include D hA ha
    · exact h.envelope_omit D hA ha
  retracts := by
    intro A hA
    by_cases ha : p ∈ A
    · exact h.retract_include D hA ha
    · exact h.retract_omit D hA ha
  principal x hx := by
    rcases mem_insert_iff.mp hx with rfl | hx
    · exact h.principal_include D hp
    · exact h.principal_omit D hL hp x hx

theorem Valid.adjoin_covers (h : T.Valid L) (hs : ∀ x ∈ L, ∃ t, T.q t = x) (p : P) :
    ∀ x ∈ insert p L, ∃ t, (T.adjoin p D).q t = x := by
  intro x hx
  rcases mem_insert_iff.mp hx with rfl | hx
  · have := (h.envelope (IsLowerSet.Iio x)).acyclic.pathConnected
    exact ⟨.right (Classical.arbitrary _), rfl⟩
  · obtain ⟨t, ht⟩ := hs x hx
    exact ⟨.left (.left t), ht⟩

variable [Finite P]

include D

/-- Finite aspherical replacements on all lower sets, with compatible
acyclic envelopes. -/
theorem exists_valid (L : Set P) (hL : IsLowerSet L) :
    ∃ T : Diagram P, T.Valid L ∧ ∀ x ∈ L, ∃ t, T.q t = x := by
  have : WellFoundedLT (Set P) :=
    WellFounded.wellFoundedLT_iff_exists_minimal.mpr fun S h ↦ S.toFinite.exists_minimal h
  revert hL
  refine wellFounded_lt.induction (C := fun A : Set P ↦
    IsLowerSet A → ∃ T : Diagram P, T.Valid A ∧ ∀ x ∈ A, ∃ t, T.q t = x) L fun A ih hA ↦ ?_
  rcases A.eq_empty_or_nonempty with rfl | h
  · exact ⟨empty P, valid_empty P, fun _ hx ↦ False.elim hx⟩
  obtain ⟨x, hx, hm⟩ := A.toFinite.exists_maximal h
  have hn : x ∉ A \ {x} := fun h ↦ h.2 rfl
  have hl : IsLowerSet (A \ {x}) := by
    intro a b hab hb
    refine ⟨hA hab hb.1, fun ha ↦ hb.2 ?_⟩
    obtain rfl := mem_singleton_iff.mp ha
    exact le_antisymm (hm hb.1 hab) hab
  obtain ⟨S, hs, hq⟩ := ih (A \ {x}) ⟨sdiff_subset, fun he ↦ hn (he hx)⟩ hl
  refine ⟨S.adjoin x D, ?_, ?_⟩
  · simpa only [insert_sdiff_singleton, insert_eq_of_mem hx] using hs.adjoin D hl hn
  · simpa only [insert_sdiff_singleton, insert_eq_of_mem hx] using hs.adjoin_covers D hq x

end TopologyByExample.KanThurston.Diagram
