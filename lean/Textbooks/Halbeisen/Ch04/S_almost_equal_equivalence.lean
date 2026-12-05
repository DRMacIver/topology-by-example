/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.S.almost_equal_equivalence: almost equality is an equivalence relation on `[ω]^ω`

This item asserts, without proof, that the relation `x ∼ y` (the symmetric difference `x △ y` is finite) is
an equivalence relation on the infinite subsets of `ω`. The statement is formalized as reflexivity, symmetry
and transitivity on `[ω]^ω`, using the glossary's `IsEquivalenceOn`, `infSubsets` and `almostEqRel`. The
glossary already records the same claim as its basic API lemma `almostEqRel_isEquivalenceOn`; the item is
restated here under its own name.

No claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 4.S.almost_equal_equivalence. The relation `∼` of almost equality, where `x ∼ y` means that
`x △ y` is finite, is an equivalence relation on `[ω]^ω`, the family of infinite subsets of `ω`. -/
theorem almost_equal_isEquivalenceOn :
    IsEquivalenceOn (infSubsets (univ : Set ℕ)) almostEqRel := by
  sorry

end Halbeisen
