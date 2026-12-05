/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.cardinal_bracket_bounds: bounds on the pair and finite-subset cardinals

The item records a chain of two inequalities for cardinals above two: the cardinal is at most its pair cardinal
`[𝔪]²`, and the pair cardinal is at most the finite-subset cardinal `fin(𝔪)`. Each inequality becomes one theorem
below, stated with the glossary operators `pairCard` and `finCard` (Chapter 5, `fin_cardinal_notation`), which are
defined through a representative of the cardinal. The hypothesis `2 < 𝔪` is the book's, and is kept in both
theorems. Nothing is added to the book's statement, and no degenerate case is excluded: the hypothesis is the book's
own. The book's remark that `ℵ₀ ≤ 𝔪²` implies `ℵ₀ ≤ 𝔪` in ZF, and the independence of the converse, belong to a
different item and are not formalized here.

The item is a one-line claim with its proof omitted as obvious. The proofs are not formalized in this stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 5.S.cardinal_bracket_bounds. For a cardinal `𝔪` above two, `𝔪` is at most its pair
cardinal `[𝔪]²`. -/
theorem le_pairCard_of_two_lt {m : Cardinal.{u}} (hm : 2 < m) : m ≤ pairCard m := by
  sorry

/-- Halbeisen 5.S.cardinal_bracket_bounds. For a cardinal `𝔪` above two, its pair cardinal `[𝔪]²` is at
most its finite-subset cardinal `fin(𝔪)`. -/
theorem pairCard_le_finCard_of_two_lt {m : Cardinal.{u}} (hm : 2 < m) : pairCard m ≤ finCard m := by
  sorry

end Halbeisen
