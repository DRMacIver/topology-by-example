/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.infinite_cardinals_limit: infinite cardinals are infinite limit ordinals

The item observes that every infinite cardinal, read as an ordinal through its initial ordinal, is an
infinite limit ordinal, so that the cofinality of an infinite cardinal is defined. The statement is at
the type level of the chapter: it concerns Mathlib's `Cardinal.{u}` and `Ordinal.{u}`, with the
glossary's `IsInfiniteCardinal` for the book's infinite cardinals and Mathlib's `Order.IsSuccLimit`
for the limit condition. Since the book's limit ordinals include `∅`, the infinite limit condition is
rendered as the conjunction of `ω ≤ κ.ord` (infinite) and `Order.IsSuccLimit κ.ord` (a non-zero limit).
The item is a remark whose proof the book omits as obvious; the statement is formalized in full and no
degenerate-case hypothesis is needed.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.infinite_cardinals_limit. Every infinite cardinal `κ`, taken as the ordinal `κ.ord`,
is an infinite limit ordinal: it is at least `ω` and is a non-zero limit. -/
theorem infinite_cardinal_ord_infinite_limit {κ : Cardinal.{u}} (hκ : IsInfiniteCardinal κ) :
    Ordinal.omega0 ≤ κ.ord ∧ Order.IsSuccLimit κ.ord := by
  have hle : Cardinal.aleph0 ≤ κ := (isInfiniteCardinal_iff κ).1 hκ
  exact ⟨Cardinal.omega0_le_ord.2 hle, Cardinal.isSuccLimit_ord hle⟩

end Halbeisen
