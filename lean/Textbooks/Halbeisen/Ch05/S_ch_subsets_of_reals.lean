/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.ch_subsets_of_reals: the Continuum Hypothesis and subsets of the reals

The item observes that, provided the continuum `𝔠 = 2^ℵ₀` is an aleph, the Continuum Hypothesis `CH`
(`ℵ₁ = 𝔠`) is equivalent to the statement that every set of reals is either countable or has cardinality
`𝔠`. The Lean statement takes the hypothesis that `𝔠` is an aleph as an explicit assumption, takes
"countable" in the book's sense as `Set.Countable`, and writes cardinalities as `Cardinal.mk` in
universe `0`. The hypothesis is not used by the argument, since the statement is a ZFC fact in this
formalization. No proof is given yet; the item's proof status is left to a later stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 5.S.ch_subsets_of_reals. If the continuum is an aleph, then the Continuum Hypothesis holds
exactly when every set of reals is countable or has cardinality equal to the continuum. -/
theorem ch_iff_subsets_of_reals_countable_or_continuum
    (h : IsAleph Cardinal.continuum.{0}) :
    CH ↔ ∀ A : Set ℝ, A.Countable ∨ Cardinal.mk A = Cardinal.continuum.{0} := by
  sorry

end Halbeisen
