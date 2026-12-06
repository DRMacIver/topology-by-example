/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.19: when the power set of a cardinal is at most its square

For every cardinal `𝔪`, if `2 ^ 𝔪 ≤ 𝔪 ^ 2` then `𝔪 ≤ 4`. The statement is about arbitrary cardinals
`Cardinal.{u}`, with cardinal exponentiation and squaring as in Mathlib. The hypothesis forces
the cardinal to be `2`, `3` or `4` by a finite calculation; the infinite case is excluded by Cantor's
theorem together with the absorption of an infinite cardinal by its square.

The formal proof does not follow the book's route for the infinite case, which builds an injection of
the class of ordinals into the set and appeals to Replacement and Hartogs' theorem. Instead it uses
Cantor's theorem directly: an infinite cardinal satisfies `𝔪 * 𝔪 = 𝔪`, so the hypothesis would give
`2 ^ 𝔪 ≤ 𝔪`, contradicting `𝔪 < 2 ^ 𝔪`. No Cited or Unproved proposition is taken.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- For `n ≥ 5` the square `n ^ 2` is strictly below `2 ^ n`. -/
private lemma sq_lt_two_pow_of_five_le (n : ℕ) (hn : 5 ≤ n) : n ^ 2 < 2 ^ n := by
  induction n, hn using Nat.le_induction with
  | base => norm_num
  | succ k hk ih =>
    have h2 : (k + 1) ^ 2 ≤ 2 * k ^ 2 := by nlinarith
    calc (k + 1) ^ 2 ≤ 2 * k ^ 2 := h2
      _ < 2 * 2 ^ k := by linarith
      _ = 2 ^ (k + 1) := (pow_succ' 2 k).symm

/-- A natural number with `2 ^ n ≤ n ^ 2` is at most `4`. -/
private lemma private_nat_le_four_of_two_pow_le_sq {n : ℕ} (h : 2 ^ n ≤ n ^ 2) : n ≤ 4 := by
  by_contra hc
  have h5 : 5 ≤ n := by omega
  exact absurd h (not_le.2 (sq_lt_two_pow_of_five_le n h5))

/-- Halbeisen 5.19. If the power set of a cardinal `𝔪` has cardinality at most `𝔪 ^ 2`, then `𝔪 ≤ 4`. -/
theorem le_four_of_two_pow_le_sq {m : Cardinal.{u}} (h : (2 : Cardinal.{u}) ^ m ≤ m ^ (2 : ℕ)) :
    m ≤ 4 := by
  rcases lt_or_ge m Cardinal.aleph0 with hm | hm
  · obtain ⟨n, rfl⟩ := Cardinal.lt_aleph0.1 hm
    rw [Cardinal.power_natCast] at h
    have hn : 2 ^ n ≤ n ^ 2 := by exact_mod_cast h
    have h4 : n ≤ 4 := private_nat_le_four_of_two_pow_le_sq hn
    exact_mod_cast h4
  · exfalso
    rw [pow_two, Cardinal.mul_eq_self hm] at h
    exact absurd h (not_le.2 (Cardinal.cantor m))

end Halbeisen
