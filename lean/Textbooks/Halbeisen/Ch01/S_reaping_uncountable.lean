/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch01

/-!
# Halbeisen 1.S.reaping_uncountable: reaping families are never countable

The item states that a reaping family cannot be countable. The reaping families of Chapter 1 are the
monochromatic ones, `IsMonochromaticReapingFamily`: families of infinite subsets of `ℕ` such that every
two-colouring of `ℕ` leaves some member monochromatic. "Countable" is `Set.Countable`, which includes the
finite families, so the statement covers every family that is not countable in that sense. No hypothesis
is added.

The proof goes as follows. A countable family is either empty, which is excluded at once by a constant
colouring, or the range of a sequence `f` of infinite sets. From `f` we build a strictly increasing
sequence `t` with `t k` in `f (k / 2)`, so each set contributes two points, one at an even index and one at
an odd index. Colour the points at even indices with one colour and every other point with the other colour.
Then every set of the family contains points of both colours, so none is monochromatic.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Given a sequence of infinite sets, some two-colouring of `ℕ` meets each of them in both colours. The
colouring gives colour `0` to the points at even positions of a strictly increasing choice sequence and
colour `1` to all other points. -/
private theorem exists_colouring_meets_both (f : ℕ → Set ℕ) (hf : ∀ i, (f i).Infinite) :
    ∃ c : ℕ → Fin 2, ∀ i, ∀ j : Fin 2, ∃ n ∈ f i, c n ≠ j := by
  classical
  -- For each position `k` and bound `N`, pick a point of `f (k / 2)` above `N`.
  have H : ∀ k N : ℕ, ∃ m, m ∈ f (k / 2) ∧ N < m := fun k N => by
    obtain ⟨m, hm, hlt⟩ := (hf (k / 2)).exists_gt N
    exact ⟨m, hm, hlt⟩
  choose g hgm hgN using H
  -- The choice sequence, defined by recursion on the position.
  obtain ⟨t, ht0, htS⟩ : ∃ t : ℕ → ℕ, t 0 = g 0 0 ∧ ∀ k, t (k + 1) = g (k + 1) (t k) :=
    ⟨fun k => Nat.rec (motive := fun _ => ℕ) (g 0 0) (fun k tk => g (k + 1) tk) k, rfl, fun k => rfl⟩
  have hmem : ∀ k, t k ∈ f (k / 2) := by
    intro k
    cases k with
    | zero => rw [ht0]; exact hgm 0 0
    | succ k => rw [htS]; exact hgm _ _
  have hmono : StrictMono t := by
    refine strictMono_nat_of_lt_succ fun k => ?_
    rw [htS]
    exact hgN _ _
  refine ⟨fun n => if n ∈ Set.range (fun j => t (2 * j)) then 0 else 1, fun i j => ?_⟩
  by_contra hcon
  have hall : ∀ n ∈ f i, (if n ∈ Set.range (fun j => t (2 * j)) then 0 else 1 : Fin 2) = j :=
    fun n hn => by_contra fun h => hcon ⟨n, hn, h⟩
  have hA : t (2 * i) ∈ f i := by
    have := hmem (2 * i)
    rwa [show 2 * i / 2 = i by omega] at this
  have hB : t (2 * i + 1) ∈ f i := by
    have := hmem (2 * i + 1)
    rwa [show (2 * i + 1) / 2 = i by omega] at this
  have hin : t (2 * i) ∈ Set.range (fun j => t (2 * j)) := ⟨i, rfl⟩
  have hout : t (2 * i + 1) ∉ Set.range (fun j => t (2 * j)) := by
    rintro ⟨k, hk⟩
    have := hmono.injective hk
    omega
  have h0 := hall _ hA
  have h1 := hall _ hB
  simp only [hin, hout, ↓reduceIte] at h0 h1
  exact absurd (h0.trans h1.symm) (by decide)

/-- Halbeisen 1.S.reaping_uncountable. No monochromatic reaping family of infinite subsets of `ℕ` is
countable. -/
theorem not_countable_of_isMonochromaticReapingFamily {R : Set (Set ℕ)}
    (hR : IsMonochromaticReapingFamily R) : ¬ R.Countable := by
  intro hcount
  by_cases hne : R.Nonempty
  · obtain ⟨f, hf⟩ := hcount.exists_eq_range hne
    have hfinf : ∀ i, (f i).Infinite := fun i =>
      hR.1 (f i) (by rw [hf]; exact Set.mem_range_self i)
    obtain ⟨c, hc⟩ := exists_colouring_meets_both f hfinf
    obtain ⟨y, hy, i, hi⟩ := hR.2 c
    rw [hf] at hy
    obtain ⟨k, rfl⟩ := hy
    obtain ⟨n, hn, hne'⟩ := hc k i
    exact hne' (hi n hn)
  · rw [Set.not_nonempty_iff_eq_empty] at hne
    subst hne
    obtain ⟨y, hy, _⟩ := hR.2 (fun _ => 0)
    simp at hy

end Halbeisen
