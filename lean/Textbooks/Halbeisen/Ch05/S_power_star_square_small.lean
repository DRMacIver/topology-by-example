/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.power_star_square_small: a small power is star-bounded by a square

The item records that, for cardinals up to four, the power `2 ^ m` is at most `m ^ 2` in the star order
`≤*` (the relation `CardStarLE`), and remarks that it is open whether this bound forces `m ≤ 4` in ZF.
The first claim is formalized below as one theorem. The open question is Related Result 20 and carries no
formal claim, so it is not formalized here.

The book's statement places no lower bound on `m`, but read literally it is false for `m = 0` and `m = 1`:
then `2 ^ m` is `1` or `2` while `m ^ 2` is `0` or `1`, and no set of size `m ^ 2` maps onto a non-empty set of
size `2 ^ m`. The book plainly has the cardinals `2`, `3` and `4` in mind, where the claim reads `4 ≤* 4`,
`8 ≤* 9` and `16 ≤* 16`. We therefore assume `2 ≤ m` in addition to the book's `m ≤ 4`.

The statement is universe-polymorphic, since it concerns arbitrary cardinals.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.S.power_star_square_small. For a cardinal `m` with `2 ≤ m ≤ 4`, the cardinal `2 ^ m` is at
most `m ^ 2` in the star order. The book omits the lower bound `2 ≤ m`, without which the claim fails at
`m = 0` and `m = 1`; see the module docstring. -/
theorem cardStarLE_two_pow_le_sq_of_le_four {m : Cardinal.{u}} (hm₂ : 2 ≤ m) (hm : m ≤ 4) :
    CardStarLE ((2 : Cardinal.{u}) ^ m) (m ^ (2 : Cardinal.{u})) := by
  rw [cardStarLE_iff_le]
  have h4lt : (4 : Cardinal.{u}) < Cardinal.aleph0 := Cardinal.lt_aleph0.2 ⟨4, by norm_num⟩
  obtain ⟨n, rfl⟩ := Cardinal.lt_aleph0.1 (lt_of_le_of_lt hm h4lt)
  have h2 : 2 ≤ n := by exact_mod_cast hm₂
  have h4 : n ≤ 4 := by exact_mod_cast hm
  have e : ((n : ℕ) : Cardinal.{u}) ^ (2 : Cardinal.{u}) = ((n : ℕ) : Cardinal.{u}) ^ (2 : ℕ) := by
    rw [← Cardinal.power_natCast]
    norm_num
  rw [e, Cardinal.power_natCast]
  have key : 2 ^ n ≤ n ^ 2 := by
    interval_cases n <;> norm_num
  exact_mod_cast key

end Halbeisen
