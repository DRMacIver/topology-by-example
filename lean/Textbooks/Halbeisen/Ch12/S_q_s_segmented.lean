/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.q_s_segmented: the partitions Q_s of finite sets of positive integers

The item observes that, for every finite set `s` of positive integers, the family `Q_s` of intervals
`[k_i, k_{i+1})` is a segmented partition whose domain is the number `max(s)`. The statement is rendered
with the glossary notions `segmentFinitePartition`, `IsPartition`, `IsSegmentedPartition` and `omegaDot`,
and the domain `Dom(Q_s)` is `partitionDom`, compared with the number `max(s)` written as `Set.Iio`.

Two glossary conditions that the book relies on are restored explicitly. The first is the standing
assumption `s ⊆ ω̇` of the book's finite set `s`, which is the membership `s ∈ fin(ω̇)` (hypothesis
`hs`). The second is the partition property: `IsSegmentedPartition` does not require a partition, so
the statement also asserts `IsPartition`. The number `max(s)` is written `s.sup id`, the largest element
of `s` and `0` for the empty set; this is the book's own reading of `max(s)` as `⋃s` (Chapter 10), and with
it the claim also holds for `s = ∅` (then `Q_s` is empty and its domain is `0`), so no nonemptiness
hypothesis is needed.

The proof works with the boundary points `k_i` of the intervals. They are strictly increasing up to
the size of `s`, the point `k_{|s|}` is the largest element of `s`, and every block is a half-open
interval between two consecutive boundary points. Disjointness and the segmented ordering of two blocks
follow from the monotonicity of the boundary points, and the union of the blocks is `[0, k_{|s|})`,
found by taking the least boundary point above a given number.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- The finite set of positive integers `s`, viewed as a set with a finite set of elements, has a
finite `Nat.nth` enumeration whose length is `s.card`. -/
private lemma segK_finite_card (s : Finset ℕ) :
    ∃ hf : (Set.ofPred fun m => m ∈ (s : Set ℕ)).Finite, hf.toFinset.card = s.card :=
  ⟨s.finite_toSet, by
    congr 1
    ext m
    simp⟩

/-- The boundary sequence at index `0` is `0`. -/
private lemma segK_zero (x : Set ℕ) : segmentK x 0 = 0 := by
  simp [segmentK]

/-- The boundary sequence at a successor index enumerates the set. -/
private lemma segK_succ (x : Set ℕ) (i : ℕ) :
    segmentK x (i + 1) = Nat.nth (fun m => m ∈ x) i := by
  simp [segmentK]

/-- The boundary sequence of a finite set of positive integers is strictly increasing up to its size. -/
private lemma segK_strict (s : Finset ℕ) (hs : (s : Set ℕ) ⊆ omegaDot) {i j : ℕ} (hij : i < j)
    (hj : j ≤ s.card) : segmentK (s : Set ℕ) i < segmentK (s : Set ℕ) j := by
  obtain ⟨hf, hc⟩ := segK_finite_card s
  obtain ⟨j', rfl⟩ : ∃ j', j = j' + 1 := ⟨j - 1, by omega⟩
  cases i with
  | zero =>
    rw [segK_zero, segK_succ]
    have hm := Nat.nth_mem_of_lt_card hf (n := j') (by rw [hc]; omega)
    have hne : Nat.nth (fun m => m ∈ (s : Set ℕ)) j' ≠ 0 := hs hm
    exact Nat.pos_of_ne_zero hne
  | succ i' =>
    rw [segK_succ, segK_succ]
    exact Nat.nth_lt_nth_of_lt_card hf (m := i') (n := j') (by omega) (by rw [hc]; omega)

/-- The boundary sequence is monotone up to the size of `s`. -/
private lemma segK_mono (s : Finset ℕ) (hs : (s : Set ℕ) ⊆ omegaDot) {i j : ℕ} (hij : i ≤ j)
    (hj : j ≤ s.card) : segmentK (s : Set ℕ) i ≤ segmentK (s : Set ℕ) j := by
  rcases hij.eq_or_lt with rfl | h
  · exact le_rfl
  · exact (segK_strict s hs h hj).le

/-- Each boundary point after `0` is an element of `s`. -/
private lemma segK_mem (s : Finset ℕ) {i : ℕ} (hi : i < s.card) :
    segmentK (s : Set ℕ) (i + 1) ∈ s := by
  obtain ⟨hf, hc⟩ := segK_finite_card s
  rw [segK_succ]
  have hm := Nat.nth_mem_of_lt_card hf (n := i) (by rw [hc]; exact hi)
  exact Finset.mem_coe.1 hm

/-- The largest boundary point is the largest element of `s`. -/
private lemma segK_sup (s : Finset ℕ) (hs : (s : Set ℕ) ⊆ omegaDot) :
    s.sup id = segmentK (s : Set ℕ) s.card := by
  rcases Nat.eq_zero_or_pos s.card with h0 | hpos
  · obtain rfl := Finset.card_eq_zero.1 h0
    simp [segK_zero]
  · obtain ⟨m, hm⟩ : ∃ m, s.card = m + 1 := ⟨s.card - 1, by omega⟩
    rw [hm]
    have hmem : segmentK (s : Set ℕ) (m + 1) ∈ s := segK_mem s (i := m) (by omega)
    apply le_antisymm
    · apply Finset.sup_le
      intro x hx
      obtain ⟨hf, hc⟩ := segK_finite_card s
      obtain ⟨j, hj, hjx⟩ := Nat.exists_lt_card_finite_nth_eq hf
        (Finset.mem_coe.2 hx)
      rw [hc] at hj
      show x ≤ _
      rw [segK_succ, ← hjx]
      exact Nat.nth_le_nth_of_lt_card hf (m := j) (n := m) (by omega) (by rw [hc]; omega)
    · exact Finset.le_sup (f := id) hmem

/-- Halbeisen 12.S.q_s_segmented. For a finite set `s` of positive integers, the family `Q_s` is a
partition, it is segmented, and its domain is the number `max(s)` (read as `⋃s`, so `0` for `s = ∅`). -/
theorem segmentFinitePartition_segmented (s : Finset ℕ) (hs : (s : Set ℕ) ⊆ omegaDot) :
    IsPartition (segmentFinitePartition s) ∧ IsSegmentedPartition (segmentFinitePartition s) ∧
      partitionDom (segmentFinitePartition s) = Set.Iio (s.sup id) := by
  have hblk : segmentFinitePartition s =
      (fun i => Set.Ico (segmentK (s : Set ℕ) i) (segmentK (s : Set ℕ) (i + 1))) '' Set.Iio s.card :=
    rfl
  have hlt : ∀ i, i < s.card → segmentK (s : Set ℕ) i < segmentK (s : Set ℕ) (i + 1) :=
    fun i hi => segK_strict s hs (Nat.lt_succ_self i) (by omega)
  have hdisj : ∀ i j, i < j → j < s.card →
      Disjoint (Set.Ico (segmentK (s : Set ℕ) i) (segmentK (s : Set ℕ) (i + 1)))
        (Set.Ico (segmentK (s : Set ℕ) j) (segmentK (s : Set ℕ) (j + 1))) := by
    intro i j hij hj
    have h2 : segmentK (s : Set ℕ) (i + 1) ≤ segmentK (s : Set ℕ) j :=
      segK_mono s hs (by omega) (by omega)
    refine Set.disjoint_left.2 fun x hx hy => ?_
    rw [Set.mem_Ico] at hx hy
    omega
  have hseg : ∀ i j, i < j → j < s.card →
      ∃ a, IsGreatest (Set.Ico (segmentK (s : Set ℕ) i) (segmentK (s : Set ℕ) (i + 1))) a ∧
        ∃ b, IsLeast (Set.Ico (segmentK (s : Set ℕ) j) (segmentK (s : Set ℕ) (j + 1))) b ∧ a < b := by
    intro i j hij hj
    have h1 := hlt i (by omega)
    have h2 : segmentK (s : Set ℕ) (i + 1) ≤ segmentK (s : Set ℕ) j :=
      segK_mono s hs (by omega) (by omega)
    have h3 := hlt j hj
    refine ⟨segmentK (s : Set ℕ) (i + 1) - 1, ⟨?_, ?_⟩, segmentK (s : Set ℕ) j, ⟨?_, ?_⟩, ?_⟩
    · rw [Set.mem_Ico]; omega
    · intro x hx
      rw [Set.mem_Ico] at hx
      omega
    · rw [Set.mem_Ico]; omega
    · intro x hx
      rw [Set.mem_Ico] at hx
      omega
    · omega
  rw [segK_sup s hs, hblk]
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
  · intro h
    obtain ⟨i, hi, he⟩ := h
    exact (Set.nonempty_Ico.2 (hlt i (Set.mem_Iio.1 hi))).ne_empty he
  · rintro _ ⟨i, hi, rfl⟩ _ ⟨j, hj, rfl⟩ hne
    rcases lt_trichotomy i j with h | rfl | h
    · exact hdisj i j h (Set.mem_Iio.1 hj)
    · exact absurd rfl hne
    · exact (hdisj j i h (Set.mem_Iio.1 hi)).symm
  · rintro _ ⟨i, hi, rfl⟩ _ ⟨j, hj, rfl⟩ hne
    rcases lt_trichotomy i j with h | rfl | h
    · exact Or.inl (hseg i j h (Set.mem_Iio.1 hj))
    · exact absurd rfl hne
    · exact Or.inr (hseg j i h (Set.mem_Iio.1 hi))
  · unfold partitionDom
    ext x
    constructor
    · rintro ⟨t, ⟨i, hi, rfl⟩, hx⟩
      rw [Set.mem_Ico] at hx
      exact lt_of_lt_of_le hx.2 (segK_mono s hs (by have := Set.mem_Iio.1 hi; omega) le_rfl)
    · intro hx
      have hx' : x < segmentK (s : Set ℕ) s.card := Set.mem_Iio.1 hx
      have hex : ∃ j, x < segmentK (s : Set ℕ) j := ⟨s.card, hx'⟩
      obtain ⟨j, hj, hmin, hjn⟩ : ∃ j, x < segmentK (s : Set ℕ) j ∧
          (∀ m < j, ¬ x < segmentK (s : Set ℕ) m) ∧ j ≤ s.card :=
        ⟨Nat.find hex, Nat.find_spec hex, fun m hm => Nat.find_min hex hm, Nat.find_min' hex hx'⟩
      have hj0 : j ≠ 0 := by
        rintro rfl
        rw [segK_zero] at hj
        exact absurd hj (Nat.not_lt_zero _)
      obtain ⟨i, rfl⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
      refine ⟨Set.Ico (segmentK (s : Set ℕ) i) (segmentK (s : Set ℕ) (i + 1)),
        ⟨i, Set.mem_Iio.2 (by omega), rfl⟩, ?_⟩
      exact Set.mem_Ico.2 ⟨not_lt.1 (hmin i (Nat.lt_succ_self i)), hj⟩

end Halbeisen
