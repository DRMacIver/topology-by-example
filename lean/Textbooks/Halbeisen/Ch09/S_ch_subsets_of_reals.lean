/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.S.ch_subsets_of_reals: subsets of the reals under the Continuum Hypothesis

The item is a remark in the opening section of Chapter 9, on the cardinals `ω₁` and `𝔠`. It says that the
Continuum Hypothesis is equivalent to the statement that every set of reals is either countable or
equinumerous with the reals. The statement is formalized as one equivalence: `CH` (Basic's `ℵ₁ = 𝔠`) holds
exactly when every subset `A` of `ℝ` satisfies that `A` is countable (`Set.Countable`, that is finite or
countably infinite, as the book uses the word) or `Cardinal.mk A = Cardinal.mk ℝ`. No hypothesis is added and no
degenerate case arises. The statement is about all subsets of `ℝ`, not only Borel sets.

The item has no deferred parts. The book's proof is omitted as obvious; the proof stage will prove the
equivalence from Mathlib's cardinal arithmetic.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 9.S.ch_subsets_of_reals. The Continuum Hypothesis holds exactly when every set of reals is
either countable or has the same cardinality as the reals. -/
theorem continuum_hypothesis_iff_subsets_of_reals :
    CH ↔ ∀ A : Set ℝ, A.Countable ∨ Cardinal.mk A = Cardinal.mk ℝ := by
  sorry

end Halbeisen
