/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.S.analytic_sets_completely_ramsey: analytic families are completely Ramsey

This item is a remark in the Notes of Chapter 10. It says that every analytic subset of `[ω]^ω` is completely
Ramsey, a fact that the book also derives from its Theorem 10.8. The statement is the glossary's
`IsCompletelyRamsey` applied to a family `A` that is analytic in the sense of `IsAnalyticSet`. The family is
required to lie in `[ω]^ω` (`infSubsets univ`), which is the chapter's standing restriction on families of this
kind; the glossary's `IsCompletelyRamsey` does not carry that restriction, so it is restored here as a
hypothesis (a restoration of a dropped condition, not an added degenerate-case hypothesis).

Not formalized: the remark that Ellentuck's paper aimed at a simpler proof of this fact, and the remarks on the
origin of the Ellentuck topology and of the proof of Theorem 10.8. These are historical notes with no formal
content (class `NO_FORMAL_CONTENT`). The book gives no proof here, so the theorem is stated with a placeholder
proof at this stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 10.S.analytic_sets_completely_ramsey. Every analytic family of infinite subsets of `ω` is
completely Ramsey. -/
theorem analytic_isCompletelyRamsey {A : Set (Set ℕ)} (hA : A ⊆ infSubsets (univ : Set ℕ))
    (hanal : IsAnalyticSet A) : IsCompletelyRamsey A := by
  sorry

end Halbeisen
