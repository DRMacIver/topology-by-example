/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen, Related Result 22: the cardinality of the set of permutations

The related result records a ZFC computation of the number of permutations of an infinite set: for an infinite
cardinal `m`, the set of permutations of a set of size `m` has cardinality `2 ^ m`. Only this claim is stated here.
The book's further remarks (comparisons of the permutation count with `2 ^ m`, transfinite-case inequalities
involving `seq(m)` and `[m]²`, and the ZF consistency statements) are deferred, and the book's finite-support
variant `𝒮_fin` is defined there but used by no claim of this item. The permutation count is written
`permutationCard`, the cardinality of the type of permutations of a representative of the cardinal, following the
chapter's convention for cardinal-valued operators (compare `finCard`). Like the rest of the chapter, the statement
is read with the Axiom of Choice available, as Lean provides it.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

-- LOCAL DEF
/-- Halbeisen, Related Result 22 (local). For a cardinal `κ`, `permutationCard κ` is the cardinality of the
set of all permutations of a set of cardinality `κ`, computed on a representative `κ.out`. -/
noncomputable def permutationCard (κ : Cardinal.{u}) : Cardinal.{u} :=
  Cardinal.mk (Equiv.Perm κ.out)

/-- Halbeisen, Related Result 22. In ZFC, for every infinite cardinal `m`, the set of permutations of a set of
cardinality `m` has cardinality `2 ^ m`. Stated on Chapter 5's glossary: `IsInfiniteCardinal` is the book's
infinite cardinal and `permutationCard` the book's `𝒮(𝔪)`; Chapter 5 identifies the transfinite cardinals with
the infinite ones. -/
def RelatedResult.permutationCard_eq_two_pow : Prop :=
  ∀ κ : Cardinal.{u}, IsInfiniteCardinal κ → permutationCard κ = (2 : Cardinal.{u}) ^ κ

end Halbeisen
