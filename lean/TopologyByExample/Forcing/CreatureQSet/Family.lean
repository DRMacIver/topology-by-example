/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Creature
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Nat.Bitwise

/-!
# Small families realising all small patterns

The numbers below `2 ^ k` are separated by their `k` binary digits. At most `m + 1` numbers are
separated by some `m` of the digits. So the sets which are determined by `m` digits realise all
patterns on at most `m + 1` numbers below `2 ^ k`, and the number of these sets is polynomial in
`k`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.CreatureQSet

/-- At most `m + 1` numbers below `2 ^ k` are separated by some `m` binary digits. -/
private theorem exists_digits {k : ℕ} (hk : 0 < k) (m : ℕ) :
    ∀ s : Finset ℕ, s ⊆ Finset.range (2 ^ k) → s.card ≤ m + 1 →
      ∃ I : Fin m → Fin k, ∀ x ∈ s, ∀ y ∈ s, (∀ i, x.testBit (I i) = y.testBit (I i)) → x = y := by
  classical
  induction m with
  | zero => exact fun s _ hc ↦ ⟨Fin.elim0, fun x hx y hy _ ↦ Finset.card_le_one.mp hc x hx y hy⟩
  | succ m ih =>
    intro s hs hc
    rcases s.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
    · exact ⟨fun _ ↦ ⟨0, hk⟩, fun x hx ↦ by simp at hx⟩
    obtain ⟨I, hI⟩ := ih (s.erase a) ((Finset.erase_subset _ _).trans hs) (by
      rw [Finset.card_erase_of_mem ha]; omega)
    -- at most one other number agrees with `a` at the digits chosen so far
    obtain ⟨j, hj⟩ : ∃ j : Fin k, ∀ x ∈ s, (∀ i, x.testBit (I i) = a.testBit (I i)) →
        x.testBit j = a.testBit j → x = a := by
      by_cases h : ∃ b ∈ s, b ≠ a ∧ ∀ i, b.testBit (I i) = a.testBit (I i)
      · obtain ⟨b, hb, hba, h⟩ := h
        obtain ⟨j, hj⟩ : ∃ j, b.testBit j ≠ a.testBit j := by
          by_contra hne
          push Not at hne
          exact hba (Nat.eq_of_testBit_eq hne)
        have hjk : j < k := by
          by_contra hjk
          have hlt {x} (hx : x ∈ s) : x.testBit j = false :=
            Nat.testBit_lt_two_pow ((Finset.mem_range.mp (hs hx)).trans_le
              (Nat.pow_le_pow_right (by omega) (by omega)))
          exact hj ((hlt hb).trans (hlt ha).symm)
        refine ⟨⟨j, hjk⟩, fun x hx hxI hxj ↦ ?_⟩
        by_contra hxa
        have := hI x (Finset.mem_erase.mpr ⟨hxa, hx⟩) b (Finset.mem_erase.mpr ⟨hba, hb⟩)
          fun i ↦ (hxI i).trans (h i).symm
        exact hj (this ▸ hxj)
      · refine ⟨⟨0, hk⟩, fun x hx hxI _ ↦ ?_⟩
        by_contra hxa
        exact h ⟨x, hx, hxa, hxI⟩
    refine ⟨Fin.cons j I, fun x hx y hy h ↦ ?_⟩
    have h₀ := h 0
    have h₁ i := h (Fin.succ i)
    simp only [Fin.cons_zero, Fin.cons_succ] at h₀ h₁
    by_cases hxa : x = a
    · subst hxa
      exact (hj y hy (fun i ↦ (h₁ i).symm) h₀.symm).symm
    by_cases hya : y = a
    · subst hya
      exact hj x hx h₁ h₀
    exact hI x (Finset.mem_erase.mpr ⟨hxa, hx⟩) y (Finset.mem_erase.mpr ⟨hya, hy⟩) h₁

/-- There are `k ^ m * 2 ^ 2 ^ m` sets which realise all patterns on at most `m + 1` numbers below
`2 ^ k`. -/
theorem exists_family {k : ℕ} (hk : 0 < k) (m : ℕ) :
    ∃ r : ℕ → ℕ → Prop, RichOff (2 ^ k) r (m + 1) ∅ {d | d < k ^ m * 2 ^ 2 ^ m} := by
  classical
  let L := (Fin m → Fin k) × ((Fin m → Bool) → Bool)
  have hL : Fintype.card L = k ^ m * 2 ^ 2 ^ m := by simp [L]
  let e : L ≃ Fin (k ^ m * 2 ^ 2 ^ m) := Fintype.equivFinOfCardEq hL
  refine ⟨fun d p ↦ ∃ h : d < k ^ m * 2 ^ 2 ^ m,
    (e.symm ⟨d, h⟩).2 (fun i ↦ p.testBit ((e.symm ⟨d, h⟩).1 i)) = true, fun s hs _ hc σ ↦ ?_⟩
  obtain ⟨I, hI⟩ := exists_digits hk m s hs hc
  let g : (Fin m → Bool) → Bool := fun u ↦
    decide (∃ p ∈ s, σ p ∧ ∀ i, p.testBit (I i) = u i)
  refine ⟨e (I, g), (e (I, g)).isLt, fun p hp ↦ ?_⟩
  have he : e.symm ⟨e (I, g), (e (I, g)).isLt⟩ = (I, g) := e.symm_apply_apply _
  constructor
  · rintro ⟨h, hd⟩
    rw [he] at hd
    obtain ⟨q, hq, hσ, hqp⟩ := of_decide_eq_true hd
    exact hI q hq p hp hqp ▸ hσ
  · intro hσ
    refine ⟨(e (I, g)).isLt, ?_⟩
    rw [he]
    exact decide_eq_true ⟨p, hp, hσ, fun _ ↦ rfl⟩

end TopologyByExample.Forcing.CreatureQSet
