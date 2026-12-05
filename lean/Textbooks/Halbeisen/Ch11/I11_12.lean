/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11
import Halbeisen.Ch11.I11_11

/-!
# Halbeisen 11.12: a characterisation of P-points by tails of countable families

The item says that for a free ultrafilter `U` on `ω` the following are equivalent: `U` is a P-point; and for
every indexed family of members of `U` there is a member `x` of `U` such that, for infinitely many `n`, the set
`x` with its first `n` elements removed is contained in the `n`-th member of the family. The book presents the
second condition as seemingly stronger than the almost-inclusion characterisation of Fact 11.11.

The statement uses the glossary notions: `IsFreeUltrafilter` and `IsPPointUltrafilter` for the two conditions.
The book's set `n` is `Set.Iio n`, so the book's `x \ n` is `x \ Set.Iio n`, and "for infinitely many `n`" is
stated as the set of such indices being infinite. The family is a function `ℕ → Set ℕ` whose values all lie in `U`.

The proof uses the equivalence of Fact 11.11, formalized in the earlier file as `isPPointUltrafilter_tfae_family`.
The direction from the family condition to the P-point condition replaces the family by its finite intersections
along initial segments and reads off almost inclusion. The direction from the P-point condition uses the truncation
form of Fact 11.11 to build a strictly increasing thinning `g` of the index set, splits `ω` into the pieces between
consecutive values of `g` by the parity of their index, and keeps the piece lying in the ultrafilter.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- The thinned sequence of a bounding function `f`: it starts at `0`, and each step is at least one more than the
previous value and at least `f` of the previous value. -/
private def thinSeq (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | j + 1 => max (thinSeq f j + 1) (f (thinSeq f j))

private lemma thinSeq_strictMono (f : ℕ → ℕ) : StrictMono (thinSeq f) := by
  refine strictMono_nat_of_lt_succ fun j => ?_
  show thinSeq f j < max (thinSeq f j + 1) (f (thinSeq f j))
  exact lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_left _ _)

private lemma le_thinSeq_succ (f : ℕ → ℕ) (j : ℕ) : f (thinSeq f j) ≤ thinSeq f (j + 1) :=
  le_max_right _ _

/-- The pieces of a thinning: `thinParity g p` is the union of the intervals `[g i, g (i+1))` with `i ≡ p` modulo
two. -/
private def thinParity (g : ℕ → ℕ) (p : ℕ) : Set ℕ :=
  {a | ∃ i, i % 2 = p ∧ g i ≤ a ∧ a < g (i + 1)}

/-- Every natural number lies in one interval `[g i, g (i+1))` of a strictly increasing thinning starting at `0`. -/
private lemma thin_cover {g : ℕ → ℕ} (hg : StrictMono g) (hg0 : g 0 = 0) (a : ℕ) :
    ∃ i, g i ≤ a ∧ a < g (i + 1) := by
  classical
  have hex : ∃ i, a < g i := ⟨a + 1, lt_of_lt_of_le (Nat.lt_succ_self a) (hg.id_le (a + 1) : a + 1 ≤ g (a + 1))⟩
  have hspec := Nat.find_spec hex
  have hmin : ∀ k < Nat.find hex, ¬ a < g k := fun k hk => Nat.find_min hex hk
  rcases hfind : Nat.find hex with _ | i'
  · rw [hfind, hg0] at hspec
    exact absurd hspec (Nat.not_lt_zero a)
  · refine ⟨i', not_lt.mp (hmin i' (by rw [hfind]; omega)), ?_⟩
    rw [hfind] at hspec
    exact hspec

/-- Intervals of a strictly increasing thinning are disjoint. -/
private lemma thin_interval_unique {g : ℕ → ℕ} (hg : StrictMono g) {i j a : ℕ}
    (hi1 : g i ≤ a) (hi2 : a < g (i + 1)) (hj1 : g j ≤ a) (hj2 : a < g (j + 1)) : i = j := by
  rcases lt_trichotomy i j with h | h | h
  · have : g (i + 1) ≤ g j := hg.monotone (Nat.succ_le_of_lt h)
    omega
  · exact h
  · have : g (j + 1) ≤ g i := hg.monotone (Nat.succ_le_of_lt h)
    omega

/-- The piece of a thinning with parity `p` meets each of its complementary intervals in the family, so
`(y ∩ thinParity g p)` is almost inside `x (g j)` beyond `g j` whenever `j` has the other parity. -/
private lemma thin_infinite (x : ℕ → Set ℕ) (y : Set ℕ) (g : ℕ → ℕ) (hg : StrictMono g)
    (hkey : ∀ j, y \ Iio (g (j + 1)) ⊆ x (g j)) (p : ℕ) :
    {n : ℕ | (y ∩ thinParity g p) \ Iio n ⊆ x n}.Infinite := by
  have hgood : ∀ j, j % 2 ≠ p → g j ∈ {n : ℕ | (y ∩ thinParity g p) \ Iio n ⊆ x n} := by
    intro j hjp b hb
    obtain ⟨⟨hby, hbA⟩, hbn⟩ := hb
    simp only [Set.mem_Iio, not_lt] at hbn
    by_cases hlt : b < g (j + 1)
    · exfalso
      obtain ⟨i, hi, hi1, hi2⟩ := hbA
      have hij : i = j := thin_interval_unique hg hi1 hi2 hbn hlt
      subst hij
      exact hjp hi
    · exact hkey j ⟨hby, hlt⟩
  refine Set.infinite_of_forall_exists_gt fun a => ?_
  refine ⟨g (2 * a + 1 + p), hgood _ (by omega), ?_⟩
  have h1 : 2 * a + 1 + p ≤ g (2 * a + 1 + p) := hg.id_le _
  omega

/-- The core of the P-point direction: a set `y` in the ultrafilter and a thinning `g` with
`y \ g (j+1) ⊆ x (g j)` yield a member of the ultrafilter with infinitely many good indices. -/
private lemma thin_core (U : Ultrafilter ℕ) (x : ℕ → Set ℕ) (y : Set ℕ) (hy : y ∈ U) (g : ℕ → ℕ)
    (hg : StrictMono g) (hg0 : g 0 = 0) (hkey : ∀ j, y \ Iio (g (j + 1)) ⊆ x (g j)) :
    ∃ y' ∈ U, {n : ℕ | y' \ Iio n ⊆ x n}.Infinite := by
  have hcov : ∀ a ∈ y, a ∈ y ∩ thinParity g 0 ∪ y ∩ thinParity g 1 := by
    intro a ha
    obtain ⟨i, hi1, hi2⟩ := thin_cover hg hg0 a
    rcases Nat.mod_two_eq_zero_or_one i with h | h
    · exact Or.inl ⟨ha, i, h, hi1, hi2⟩
    · exact Or.inr ⟨ha, i, h, hi1, hi2⟩
  have hsplit : y ∩ thinParity g 0 ∪ y ∩ thinParity g 1 ∈ U := by
    have heq : y ∩ thinParity g 0 ∪ y ∩ thinParity g 1 = y := by
      ext a
      constructor
      · rintro (h | h) <;> exact h.1
      · exact hcov a
    rw [heq]
    exact hy
  rcases Ultrafilter.union_mem_iff.mp hsplit with h0 | h1
  · exact ⟨_, h0, thin_infinite x y g hg hkey 0⟩
  · exact ⟨_, h1, thin_infinite x y g hg hkey 1⟩

/-- From a bounding function `f` with `y \ f n ⊆ x n` for all `n`, the thinned sequence gives the required set. -/
private lemma thin_of_bound (U : Ultrafilter ℕ) (x : ℕ → Set ℕ) (y : Set ℕ) (hy : y ∈ U) (f : ℕ → ℕ)
    (hf : ∀ n, y \ Iio (f n) ⊆ x n) :
    ∃ y' ∈ U, {n : ℕ | y' \ Iio n ⊆ x n}.Infinite := by
  refine thin_core U x y hy (thinSeq f) (thinSeq_strictMono f) rfl fun j a ha => ?_
  exact hf (thinSeq f j) ⟨ha.1, fun h => ha.2 (lt_of_lt_of_le h (le_thinSeq_succ f j))⟩

/-- Halbeisen 11.12. For a free ultrafilter `U` on `ω`, the following are equivalent: `U` is a P-point; and for
every indexed family `x` of members of `U` there is a member `y` of `U` such that the set of indices `n` with
`y \ n ⊆ x n` is infinite. -/
theorem isPPointUltrafilter_iff_family_infinitely_many_subset (U : Ultrafilter ℕ)
    (hU : IsFreeUltrafilter U) :
    IsPPointUltrafilter U ↔
      ∀ x : ℕ → Set ℕ, (∀ n, x n ∈ U) →
        ∃ y ∈ U, {n : ℕ | y \ Set.Iio n ⊆ x n}.Infinite := by
  constructor
  · intro hP x hx
    have H3 : ∀ x_fam : ℕ → Set ℕ, (∀ n, x_fam n ∈ U) →
        ∃ f : ℕ → ℕ, ∃ y ∈ U, ∀ n, y \ Set.Iio (f n) ⊆ x_fam n :=
      ((isPPointUltrafilter_tfae_family U hU).out 1 3).mp hP
    obtain ⟨f, y, hy, hf⟩ := H3 x hx
    exact thin_of_bound U x y hy f hf
  · intro H
    have H2 : ∀ x_fam : ℕ → Set ℕ, (∀ n, x_fam n ∈ U) →
        ∃ x ∈ U, ∀ n, AlmostSubset x (x_fam n) := by
      intro x_fam hfam
      have hzU : ∀ n, (⋂ k ∈ Set.Iic n, x_fam k) ∈ U := fun n =>
        (Filter.biInter_mem (Set.finite_Iic n)).2 fun k _ => hfam k
      obtain ⟨y, hy, hS⟩ := H (fun n => ⋂ k ∈ Set.Iic n, x_fam k) hzU
      refine ⟨y, hy, fun m => ?_⟩
      obtain ⟨n, hn, hmn⟩ := hS.exists_gt m
      have hn' : y \ Iio n ⊆ ⋂ k ∈ Set.Iic n, x_fam k := hn
      refine (Set.finite_Iio n).subset fun a ha => ?_
      rcases ha with ⟨hay, ham⟩
      by_contra hcon
      simp only [Set.mem_Iio, not_lt] at hcon
      have haz : a ∈ ⋂ k ∈ Set.Iic n, x_fam k := hn' ⟨hay, not_lt.mpr hcon⟩
      exact ham (Set.mem_iInter₂.mp haz m (Set.mem_Iic.mpr hmn.le))
    have H1 : IsPPointUltrafilter U := ((isPPointUltrafilter_tfae_family U hU).out 2 1).mp H2
    exact H1

end Halbeisen
