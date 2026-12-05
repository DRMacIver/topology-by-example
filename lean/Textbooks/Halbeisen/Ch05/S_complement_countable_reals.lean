/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.complement_countable_reals: complements of countable sets of reals

The item states, as an exercise left to the reader, that removing a countable set of reals from the reals leaves a
set of the same cardinality as the reals. The Lean statement takes "countable" in the book's sense, finite or
countably infinite, as `Set.Countable`, and writes the complement as `Set.univ \ A`. Both cardinalities are
`Cardinal.mk` values in universe `0`. No proof is given here; the item's proof status is left to the reader.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 5.S.complement_countable_reals. For every countable set `A` of reals, the set of reals not in `A`
has the same cardinality as the set of all reals. -/
theorem complement_countable_reals_mk_eq (A : Set ℝ) (hA : A.Countable) :
    Cardinal.mk ↥(Set.univ \ A) = Cardinal.mk ℝ := by
  sorry

end Halbeisen
