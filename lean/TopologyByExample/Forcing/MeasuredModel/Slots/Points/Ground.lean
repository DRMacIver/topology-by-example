/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.Slots.Points.Code
public import TopologyByExample.Forcing.MeasuredQSet.Free

/-!
# Ground points avoiding narrow lists

A string of the prescribed length codes at most one final digit. For each string
in a narrow list, test the tags obtained by putting this digit in every possible
slot. The resulting list is still narrow. In the ground model, freeness makes
these lists eventually lie inside the record's slalom. Since the slalom omits
the true tag, the initial segment of the point cannot be among the strings.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.MeasuredModel.Slots

open CreatureQSet MeasuredQSet PartitionTight PointKept RandomGuess Filter Encodable

variable {q d e a : ℕ} {s : Str} {𝒩 : Set (Set ℕ)} {G A : Set ℕ}

/-- The last block determines the digit. -/
theorem EndsWithDigit.unique (hd : EndsWithDigit q s d) (he : EndsWithDigit q s e) :
    d = e := by
  have h₁ : Num.prev q < Num.C q := Nat.lt_two_pow_self.trans_le (Num.two_pow_prev_le q)
  have h₂ : 8 * (Num.C q + Num.m q) + 16 < height q (Num.prev q) := Nat.lt_two_pow_self
  have h₃ : height q (Num.prev q) < Num.k q := Num.k_eq q ▸ Nat.lt_two_pow_self
  refine Nat.eq_of_testBit_eq fun i ↦ ?_
  by_cases hi : i < Num.k q / 4 / (q + 2)
  · have := Nat.div_le_self (Num.k q / 4) (q + 2)
    have hi' : Num.prev q + i < Num.k q := by omega
    have h := (hd.2.2 _ (Nat.le_add_right _ _) hi').symm.trans
      (he.2.2 _ (Nat.le_add_right _ _) hi')
    simpa only [Nat.add_sub_cancel_left] using Bool.eq_iff_iff.mpr h
  · have hb : radix q ≤ 2 ^ i := Nat.pow_le_pow_right two_pos (not_lt.mp hi)
    rw [Nat.testBit_lt_two_pow (hd.2.1.trans_le hb), Nat.testBit_lt_two_pow (he.2.1.trans_le hb)]

/-- All possible tags obtained from a list of strings at `q`. -/
private def tags (q a : ℕ) : Set ℕ :=
  {v | ∃ s ∈ listSet a, ∃ d, EndsWithDigit q s d ∧ ∃ i ≤ q, v = radix q * i + d}

private theorem tags_lt {v : ℕ} (h : v ∈ tags q a) : v < Num.P q := by
  obtain ⟨_, _, d, hd, i, hi, rfl⟩ := h
  refine lt_of_lt_of_le ?_ (tag_bound q)
  calc
    _ < radix q * i + radix q := Nat.add_lt_add_left hd.2.1 _
    _ = (i + 1) * radix q := by rw [Nat.succ_mul, mul_comm i]
    _ ≤ _ := Nat.mul_le_mul_right _ (Nat.succ_le_succ hi)

private theorem tags_bound (ht : IsTest Num.k e q a) :
    (tags q a).encard ≤ (maxWidth e q * (q + 1) : ℕ) := by
  classical
  obtain ⟨t, ht, -, -, hw⟩ := ht
  have hT : (listSet a).encard ≤ maxWidth e q := by
    have hs : listSet a ⊆ (t.toFinset : Set Str) := by
      rintro s ⟨u, hu, hs⟩
      obtain rfl := encode_injective (hu.trans ht.symm)
      exact List.mem_toFinset.mpr hs
    refine (Set.encard_le_encard hs).trans ?_
    rw [Set.encard_coe_eq_coe_finsetCard, Nat.cast_le]
    exact (List.toFinset_card_le t).trans (le_maxWidth hw)
  let f (s : Str) := {v | ∃ d, EndsWithDigit q s d ∧ ∃ i ≤ q, v = radix q * i + d}
  have hs : tags q a ⊆ ⋃ s ∈ listSet a, f s := by
    rintro _ ⟨s, hs, hw⟩
    exact Set.mem_iUnion₂.mpr ⟨s, hs, hw⟩
  refine (Set.encard_le_encard hs).trans (encard_biUnion_le_mul hT fun s _ ↦ ?_)
  by_cases h : ∃ d, EndsWithDigit q s d
  · obtain ⟨d, hd⟩ := h
    have hs : f s ⊆ (fun i ↦ radix q * i + d) '' {i | i < q + 1} := by
      rintro v ⟨e, he, i, hi, rfl⟩
      exact ⟨i, Nat.lt_succ_of_le hi, by rw [hd.unique he]⟩
    exact (Set.encard_le_encard hs).trans ((Set.encard_image_le _ _).trans_eq
      (Set.Nat.encard_range _))
  · have he : f s = ∅ := Set.eq_empty_of_forall_notMem fun _ ⟨d, hd, _⟩ ↦ h ⟨d, hd⟩
    simp [he]

private theorem ar_tags (ha : ArithClosed 𝒩) {a : ℕ → ℕ}
    (h : Ar 𝒩 fun p : ℕ × ℕ ↦ a p.1 = p.2) :
    Ar 𝒩 fun p : ℕ × ℕ × Str × ℕ ↦ p.2.2.2 ∈ tags p.2.1 (a p.2.1) := by
  obtain ⟨E, hE, he⟩ : ∃ E : ℕ × ℕ → Prop, Ar 𝒩 E ∧ ∀ m n, a m = n ↔ E (m, n) :=
    ⟨_, h, fun _ _ ↦ Iff.rfl⟩
  have hl (q : ℕ) (s : Str) : s ∈ listSet (a q) ↔ ∃ t : List Str, E (q, encode t) ∧ s ∈ t := by
    simp [listSet, ← he, eq_comm]
  simp only [tags, Set.mem_ofPred_eq, hl, EndsWithDigit, Nat.testBit_eq_decide_div_mod_eq,
    decide_eq_true_iff, iff_def]
  arith ha [hE, primrec_radix, primrec_prev, Num.primrec_k', Num.primrec_pow, Primrec.nat_sub,
    Primrec.nat_div, Primrec.nat_mod, Primrec.nat_mul]

/-- Freeness for a record implies avoidance of the narrow point tests. -/
theorem Record.covers_digitPoint (h : Record G A) (ha : ArithClosed 𝒩)
    {y : ℕ → Bool} (hf : Free 𝒩 y (slalom A)) : Covers 𝒩 Num.k (digitPoint A) := by
  intro e a har ht
  obtain ⟨i, hi⟩ := (hf.eventually_subset ha (H := fun _ q _ ↦ tags q (a q)) (ar_tags ha har)
    (fun _ _ _ _ ↦ tags_lt) (fun _ _ _ _ _ ↦ Set.Subset.rfl)
    (fun _ _ ↦ ⟨0, fun _ ↦ Set.Subset.rfl⟩) ((narrow_maxWidth e).mul narrow_succ)
    (.of_forall fun q _ _ ↦ tags_bound (ht q))).exists
  filter_upwards [eventually_ge_atTop i] with q hq hh
  obtain ⟨t, ht, _, hlen, _⟩ := ht q
  rw [← ht, hits_iff hlen] at hh
  obtain ⟨d, hd⟩ := h.reports q
  have hw := hi q hq 0 (show radix q * slot (row A 3) q + d ∈ tags q (a q) from
    ⟨_, ⟨t, ht, hh⟩, d, endsWithDigit_seg hd, _, slot_le _ _, rfl⟩)
  exact (covered_iff hd).mp ((h.cover q _).mp hw) (.inl rfl)

end TopologyByExample.Forcing.MeasuredModel.Slots
