/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedTree.Candidates
public import TopologyByExample.Theorems.MarkedTree.Colour
import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Finite selections from the marked ladders

Use one eventual bound for the indices needed by the tips at each rank. Retain
the corresponding finite part of the list only when the prefix test is positive.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.MarkedTree.Labels

open Cardinal CardinalCharacteristics Set Filter

variable (T : Labels)

private theorem finite_lists (hb : ℵ₁ < boundingNumber) (R : Level → Set Tip)
    (hR : ∀ l, (R l).Countable) :
    ∃ L : Level → Set Tip, (∀ l, (L l).Finite) ∧ (∀ l, L l ⊆ R l) ∧
      ∀ a, ∃ k, ∀ l ∈ T.ladder a, k ≤ rank l →
        (∃ b ∈ R l, T.Prefix b.val a.val) → ∃ b ∈ L l, T.Prefix b.val a.val := by
  choose d hd using fun l ↦ countable_iff_exists_injOn.mp (hR l)
  let W (a : Tip) (l : Level) := ∃ b ∈ R l, T.Prefix b.val a.val
  have hex (a : Tip) (n : ℕ) : ∃ i, ∀ l ∈ T.ladder a, rank l = n → W a l →
      ∃ b ∈ R l, T.Prefix b.val a.val ∧ d l b = i := by
    by_cases h : ∃ l ∈ T.ladder a, rank l = n ∧ W a l
    · obtain ⟨l, hl, hr, b, hb, hp⟩ := h
      refine ⟨d l b, fun l' hl' hr' _ ↦ ?_⟩
      obtain rfl := T.ladder_inj a hl hl' (hr.trans hr'.symm)
      exact ⟨b, hb, hp, rfl⟩
    exact ⟨0, fun l hl hr hw ↦ (h ⟨l, hl, hr, hw⟩).elim⟩
  choose f hf using hex
  have ht : #Tip < boundingNumber :=
    (mk_le_of_injective (Subtype.val_injective (p := Order.IsSuccLimit))).trans_lt
      (card_height.trans_lt hb)
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt
    (mk_range_le.trans_lt ht : #(range f) < boundingNumber)
  refine ⟨fun l ↦ {b ∈ R l | d l b ≤ g (rank l)}, fun l ↦ ?_, fun _ _ h ↦ h.1, fun a ↦ ?_⟩
  · refine Set.Finite.of_finite_image (f := d l) ((finite_le_nat (g (rank l))).subset ?_)
      ((hd l).mono fun _ h ↦ h.1)
    rintro _ ⟨b, hb, rfl⟩
    exact hb.2
  · obtain ⟨k, hk⟩ := eventually_atTop.mp (hg _ (mem_range_self a))
    refine ⟨k, fun l hl hn hw ↦ ?_⟩
    obtain ⟨b, hb, hp, he⟩ := hf a _ l hl rfl hw
    exact ⟨b, ⟨hb, he.symm ▸ hk _ hn⟩, hp⟩

/-- The finite selections cover the tips in the given set and eventually vanish
on the ladders of the remaining tips. -/
theorem select (h : ∀ A, ∃ D, IsClub D ∧ T.Covers A D)
    (hp : ℵ₁ < pseudoIntersectionNumber) (S : Set Tip) :
    ∃ F : Level → Set Tip, (∀ l, (F l).Finite) ∧
      (∀ l, F l ⊆ {b | b ∈ S ∧ l ∈ T.ladder b}) ∧
      ∀ a, ∃ k, ∀ l ∈ T.ladder a, k ≤ rank l →
        (a ∈ S → ∃ b ∈ F l, T.Prefix b.val a.val) ∧ (a ∉ S → F l = ∅) := by
  classical
  obtain ⟨R, hR, hs, hr⟩ := T.exists_candidates h S
  obtain ⟨L, hL, hl, hf⟩ := T.finite_lists (hp.trans_le pseudoIntersectionNumber_le_boundingNumber)
    R hR
  obtain ⟨W, hw⟩ := T.exists_colour hp (Subtype.val '' S)
  let F (l : Level) := if l.2.2 ∈ W then L l else ∅
  have hFL (l) : F l ⊆ L l := by unfold F; split <;> simp
  refine ⟨F, fun l ↦ (hL l).subset (hFL l), fun l ↦ ((hFL l).trans (hl l)).trans (hs l),
    fun a ↦ ?_⟩
  obtain ⟨k, hk⟩ := hw a.val
  have he {l} (ha : l ∈ T.ladder a) (hn : k ≤ rank l) : l.2.2 ∈ W ↔ a ∈ S := by
    rw [ha.2, hk _ hn, Subtype.val_injective.mem_set_image]
  by_cases ha : a ∈ S
  · obtain ⟨i, hi⟩ := hr a ha
    obtain ⟨j, hj⟩ := hf a
    refine ⟨max k (max i j), fun l hla hn ↦ ⟨fun _ ↦ ?_, fun h' ↦ (h' ha).elim⟩⟩
    obtain ⟨hk', hn⟩ := max_le_iff.mp hn
    rw [show F l = L l from ite_eq_left ((he hla hk').mpr ha)]
    exact hj l hla (max_le_iff.mp hn).2 (hi l hla (max_le_iff.mp hn).1)
  exact ⟨k, fun _ hla hn ↦ ⟨fun h' ↦ (ha h').elim, fun _ ↦ ite_eq_right (mt (he hla hn).mp ha)⟩⟩

end TopologyByExample.MarkedTree.Labels
