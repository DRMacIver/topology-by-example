/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Combinatorics.Hall.Finite

/-!
# Pairing the sides of a finite bipartition

Use Hall's theorem with a lower bound on the size of any set containing all neighbours
of a selected family. A perfect matching of two parts gives an involution of their union.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL.Matching

variable {α β : Type*}

/-- A convenient form of Hall's theorem for two sets of the same size. -/
theorem exists_equiv_of_hall {L : Finset α} {R : Finset β} (rel : α → β → Prop)
    (he : #L = #R)
    (hh : ∀ A ⊆ L, ∀ B ⊆ R, (∀ a ∈ A, ∀ b ∈ R, rel a b → b ∈ B) → #A ≤ #B) :
    ∃ e : L ≃ R, ∀ x : L, rel x.val (e x).val := by
  classical
  let t : L → Finset R := fun a ↦ univ.filter fun b ↦ rel a.val b.val
  have hu : ∀ s : Finset L, #s ≤ #(s.biUnion t) := by
    intro s
    rw [← card_image_of_injective s (Subtype.val_injective (p := (· ∈ L))),
      ← card_image_of_injective (s.biUnion t) (Subtype.val_injective (p := (· ∈ R)))]
    refine hh _ ?_ _ ?_ ?_
    · intro a ha
      obtain ⟨a, _, rfl⟩ := mem_image.mp ha
      exact a.property
    · intro b hb
      obtain ⟨b, _, rfl⟩ := mem_image.mp hb
      exact b.property
    · intro a ha b hb hab
      obtain ⟨a, has, rfl⟩ := mem_image.mp ha
      exact mem_image.mpr ⟨⟨b, hb⟩,
        mem_biUnion.mpr ⟨a, has, mem_filter.mpr ⟨mem_univ _, hab⟩⟩, rfl⟩
  obtain ⟨f, hf, hrel⟩ := (all_card_le_biUnion_card_iff_existsInjective' t).mp hu
  have hf' : Function.Bijective f := (Fintype.bijective_iff_injective_and_card f).mpr
    ⟨hf, by rw [Fintype.card_coe, Fintype.card_coe, he]⟩
  exact ⟨Equiv.ofBijective f hf', fun a ↦ (mem_filter.mp (hrel a)).2⟩

/-- An equivalence between two disjoint parts gives an involution pairing the parts. -/
theorem exists_involution_of_equiv {L R : Finset α} {S : Set α} (rel : α → α → Prop)
    (hpart : ∀ x, x ∈ S ↔ x ∈ L ∨ x ∈ R) (hd : Disjoint L R)
    (e : L ≃ R) (h : ∀ a : L, rel a.val (e a).val ∨ rel (e a).val a.val) :
    ∃ m : S → S, Function.Involutive m ∧
      ∀ x, rel x.val (m x).val ∨ rel (m x).val x.val := by
  classical
  let l : L → S := fun a ↦ ⟨a.val, (hpart _).mpr (.inl a.property)⟩
  let r : R → S := fun b ↦ ⟨b.val, (hpart _).mpr (.inr b.property)⟩
  let m : S → S := fun x ↦ if hx : x.val ∈ L then r (e ⟨x.val, hx⟩)
    else l (e.symm ⟨x.val, ((hpart _).mp x.property).resolve_left hx⟩)
  have ml (a : L) : m (l a) = r (e a) := by
    dsimp only [m, l]
    rw [dite_eq_left a.property]
  have mr (b : R) : m (r b) = l (e.symm b) := by
    have hn : b.val ∉ L := fun hb ↦ disjoint_left.mp hd hb b.property
    dsimp only [m, r]
    rw [dite_eq_right hn]
  have cover (x : S) : ∃ a : L, x = l a ∨ x = r (e a) := by
    rcases (hpart _).mp x.property with ha | hb
    · exact ⟨⟨x.val, ha⟩, .inl rfl⟩
    · refine ⟨e.symm ⟨x.val, hb⟩, .inr ?_⟩
      rw [e.apply_symm_apply]
  refine ⟨m, fun x ↦ ?_, fun x ↦ ?_⟩
  · obtain ⟨a, rfl | rfl⟩ := cover x
    · rw [ml, mr, e.symm_apply_apply]
    · rw [mr, e.symm_apply_apply, ml]
  · obtain ⟨a, rfl | rfl⟩ := cover x
    · rw [ml]
      exact h a
    · rw [mr, e.symm_apply_apply]
      exact (h a).symm

end TopologyByExample.PL.Matching
