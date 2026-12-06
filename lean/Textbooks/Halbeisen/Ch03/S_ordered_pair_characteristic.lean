/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.ordered_pair_characteristic: the characteristic property of ordered pairs

Two ordered pairs are equal exactly when their first coordinates are equal and their second coordinates are equal.
The ordered pair `⟨x, y⟩` is the glossary's `ZFSet.pair x y` (the Kuratowski pair, Mathlib's `ZFSet.pair`), and the
statement quantifies over all pure sets, so it covers the degenerate case where `x` and `y` are equal, which the book
remarks on in the same paragraph. The statement is a set-level claim on `ZFSet.{u}`, universe polymorphic in `u`.
The book's sentence is a remark and is stated here as the single biconditional it asserts; no hypothesis is added.

This item is thin: the glossary already records the same biconditional as a bridge to Mathlib, and this file states
it again as its own theorem with no content beyond that restatement.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.ordered_pair_characteristic. For all sets `x, y, x', y'`, the ordered pairs `⟨x, y⟩` and
`⟨x', y'⟩` are equal if and only if `x = x'` and `y = y'`. The proof is Mathlib's `ZFSet.pair_inj`, which is
exactly this biconditional for Kuratowski pairs. -/
theorem ordered_pair_eq_iff_components (x y x' y' : ZFSet.{u}) :
    ZFSet.pair x y = ZFSet.pair x' y' ↔ x = x' ∧ y = y' := by
  exact ZFSet.pair_inj

end Halbeisen
