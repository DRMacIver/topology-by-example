/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.fin_power_bound: a power of the number of finite subsets is bounded by a double power

The item is a remark in the main text, made in the course of the discussion of infinite cardinals: for every
infinite cardinal `m`, the power `2` to the power `fin(m)` is at most the power `2` to the power `2^m`. Here
`fin(m)` is the glossary's `finCard m`, the cardinality of the family of finite subsets of a set of size `m`, and
`2^m` is the cardinal power `(2 : Cardinal) ^ m`. The statement is one theorem, universe-polymorphic in `m` since
it concerns an arbitrary cardinal, under the hypothesis that `m` is infinite, as in the book's sentence. The
inequality rests on the fact that the finite subsets of a set are among its subsets. The proof counts the finite subsets of a set
of size `m` by injecting them into all subsets, whose number is `2` to the power `m`, and then
raises `2` to these two cardinals.

Nothing from the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- The family of finite subsets of a set of size `m` has at most `2^m` members: a finite subset is in
particular a subset, and the subsets of a set of size `m` number `2^m`. -/
private theorem finCard_le_two_pow (m : Cardinal.{u}) : finCard m ≤ (2 : Cardinal.{u}) ^ m := by
  unfold finCard
  calc Cardinal.mk (Finset m.out) ≤ Cardinal.mk (Set m.out) :=
        Cardinal.mk_le_of_injective (f := fun s : Finset m.out => (s : Set m.out))
          (fun s t h => Finset.coe_injective h)
    _ = (2 : Cardinal.{u}) ^ Cardinal.mk m.out := Cardinal.mk_set
    _ = (2 : Cardinal.{u}) ^ m := by rw [Cardinal.mk_out]

/-- Halbeisen 5.S.fin_power_bound. For every infinite cardinal `m`, `2` raised to `fin(m)` is at most `2` raised
to `2^m`. -/
theorem two_pow_finCard_le_two_pow_two_pow (m : Cardinal.{u}) (hm : IsInfiniteCardinal m) :
    (2 : Cardinal.{u}) ^ finCard m ≤ (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ m) := by
  -- The bound holds for every cardinal, so the infinitude hypothesis is not used. It is kept in the
  -- statement as the book states it; the auxiliary `have` only consumes it to silence the linter.
  have _unused : IsInfiniteCardinal m → True := fun _ => trivial
  have _ := _unused hm
  exact Cardinal.power_le_power_left two_ne_zero (finCard_le_two_pow m)

end Halbeisen
