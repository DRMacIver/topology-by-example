/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch01

/-!
# Halbeisen 1.S.ch_reaping_cardinality: reaping families under the Continuum Hypothesis

Under the Continuum Hypothesis, every monochromatic reaping family (Chapter 1's notion, with infinite members)
has cardinality `𝔠`. The book derives this from its observation that a reaping family is never countable,
together with the form of the Continuum Hypothesis that every subset of the reals is countable or of
cardinality `𝔠`; the Lean statement takes the Continuum Hypothesis in the glossary form `ℵ₁ = 𝔠`.
The companion sentence of the book, which concludes the same for Martin's Axiom,
is a separate item (1.S.ma_reaping_cardinality, which depends on Chapter 14) and is not formalized here.
The fact that reaping families are uncountable is proved below by a diagonal construction, in a private
lemma, so that this file does not depend on the separate item 1.S.reaping_uncountable.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal

/-- A recursively built finite set: at stage `k + 1` it adds the two points chosen at stage `k` by the
choice functions `a` and `b`. -/
private def greedySeq (a b : Finset ℕ → ℕ → ℕ) : ℕ → Finset ℕ
  | 0 => ∅
  | k + 1 => greedySeq a b k ∪ {a (greedySeq a b k) k, b (greedySeq a b k) k}

private lemma greedySeq_mono (a b : Finset ℕ → ℕ → ℕ) {k m : ℕ} (h : k ≤ m) :
    greedySeq a b k ⊆ greedySeq a b m := by
  induction m, h using Nat.le_induction with
  | base => exact le_refl _
  | succ m _ ih => exact ih.trans Finset.subset_union_left

/-- A monochromatic reaping family is never countable: given a countable family of infinite sets, a
diagonal construction picks two points of each set, one given colour `0` and one given colour `1`, so that
the colouring has no monochromatic member. -/
private lemma not_countable_aux {R : Set (Set ℕ)} (hR : IsMonochromaticReapingFamily R) : ¬ R.Countable := by
  classical
  intro hc
  obtain ⟨g, hg⟩ := Set.countable_iff_exists_subset_range.1 hc
  -- Replace each `g k` by an infinite set, so that every member has infinite enumeration entries.
  let f : ℕ → Set ℕ := fun k => if h : (g k).Infinite then g k else Set.univ
  have hfin : ∀ k, (f k).Infinite := by
    intro k
    by_cases h : (g k).Infinite
    · simp [f, h]
    · simp [f, h, Set.infinite_univ]
  have hfR : ∀ y ∈ R, ∃ k, y = f k := by
    intro y hy
    obtain ⟨k, rfl⟩ := hg hy
    have hinf : (g k).Infinite := hR.1 _ hy
    exact ⟨k, by simp [f, hinf]⟩
  have key : ∀ (S : Finset ℕ) (k : ℕ), ∃ a b : ℕ, a ∈ f k ∧ b ∈ f k ∧ a ∉ S ∧ b ∉ S ∧ a ≠ b := by
    intro S k
    obtain ⟨a, ha, haS⟩ := (hfin k).exists_notMem_finset S
    obtain ⟨b, hb, hbS⟩ := (hfin k).exists_notMem_finset (insert a S)
    have hba : b ≠ a := fun h => hbS (h ▸ Finset.mem_insert_self a S)
    exact ⟨a, b, ha, hb, haS, fun h => hbS (Finset.mem_insert_of_mem h), Ne.symm hba⟩
  choose a b ha hb haS hbS hab using key
  have hAmem : ∀ k, a (greedySeq a b k) k ∈ greedySeq a b (k + 1) := fun k =>
    Finset.mem_union_right _ (by simp)
  have hBmem : ∀ k, b (greedySeq a b k) k ∈ greedySeq a b (k + 1) := fun k =>
    Finset.mem_union_right _ (by simp)
  have hA_notin : ∀ k, a (greedySeq a b k) k ∉ greedySeq a b k := fun k => haS _ _
  have hB_notin : ∀ k, b (greedySeq a b k) k ∉ greedySeq a b k := fun k => hbS _ _
  have hAB : ∀ k, a (greedySeq a b k) k ≠ b (greedySeq a b k) k := fun k => hab _ _
  -- No chosen point of stage `k` is a chosen point of any stage.
  have hA_ne_B : ∀ j k, a (greedySeq a b k) k ≠ b (greedySeq a b j) j := by
    intro j k
    rcases lt_trichotomy j k with h | rfl | h
    · have hBj : b (greedySeq a b j) j ∈ greedySeq a b k :=
        greedySeq_mono a b (Nat.succ_le_of_lt h) (hBmem j)
      intro e
      apply hA_notin k
      rw [e]
      exact hBj
    · exact hAB j
    · have hAj : a (greedySeq a b k) k ∈ greedySeq a b j :=
        greedySeq_mono a b (Nat.succ_le_of_lt h) (hAmem k)
      intro e
      apply hB_notin j
      rw [← e]
      exact hAj
  let c : ℕ → Fin 2 := fun n => if ∃ j, b (greedySeq a b j) j = n then 1 else 0
  obtain ⟨y, hy, i, hi⟩ := hR.2 c
  obtain ⟨k, rfl⟩ := hfR y hy
  have h0 : c (a (greedySeq a b k) k) = 0 := by
    simp only [c]
    split_ifs with hex
    · obtain ⟨j, hj⟩ := hex
      exact (hA_ne_B j k hj.symm).elim
    · rfl
  have h1 : c (b (greedySeq a b k) k) = 1 := by
    simp only [c]
    split_ifs with hex
    · rfl
    · exact (hex ⟨k, rfl⟩).elim
  have e1 : c (a (greedySeq a b k) k) = i := hi _ (ha _ _)
  have e2 : c (b (greedySeq a b k) k) = i := hi _ (hb _ _)
  rw [h0] at e1
  rw [h1] at e2
  exact absurd (e1.trans e2.symm) (by decide)

/-- Halbeisen 1.S.ch_reaping_cardinality. Assuming the Continuum Hypothesis, every monochromatic reaping
family of infinite subsets of `ω` has cardinality `𝔠`. -/
theorem reaping_family_card_of_ch (hCH : CH) {R : Set (Set ℕ)} (hR : IsMonochromaticReapingFamily R) :
    Cardinal.mk R = Cardinal.continuum := by
  have hle : Cardinal.mk R ≤ Cardinal.continuum := by
    rw [← Cardinal.mk_set_nat]
    exact Cardinal.mk_set_le R
  have hgt : Cardinal.aleph0 < Cardinal.mk R :=
    not_le.mp fun h => not_countable_aux hR (Cardinal.le_aleph0_iff_set_countable.1 h)
  have hge : Cardinal.aleph 1 ≤ Cardinal.mk R := by
    rw [← Cardinal.succ_aleph0]
    exact Order.succ_le_of_lt hgt
  unfold CH at hCH
  rw [hCH] at hge
  exact le_antisymm hle hge

end Halbeisen
