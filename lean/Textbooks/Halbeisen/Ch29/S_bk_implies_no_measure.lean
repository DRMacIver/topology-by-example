/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch29

/-!
# Halbeisen 29.S.bk_implies_no_measure: a BK-Matrix excludes a measure on all subsets of the reals

The item says that the existence of a BK-Matrix rules out a measure on all subsets of `ℝ` that is finite,
σ-additive, zero on points and non-vanishing. The book gives no proof and refers to Banach and Kuratowski, so
the claim is stated as a cited proposition, `Halbeisen.Cited.bk_implies_no_measure`, and is not proved here.
The measure notions (`IsFiniteSigmaMeasure`, `IsZeroForPoints`, `VanishesIdentically`) and the matrix notion
(`IsBKMatrix`) are the glossary definitions of Chapter 29. "Non-vanishing" is rendered as
`¬ VanishesIdentically μ`. No hypothesis is added and no degenerate case is excluded.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 29.S.bk_implies_no_measure (cited, not proved in the book). If some infinite matrix of subsets
of `[0,1]` is a BK-Matrix, then there is no finite, σ-additive measure on all subsets of `ℝ` that is zero on
points and does not vanish identically. -/
def Cited.bk_implies_no_measure : Prop :=
  (∃ A : ℕ → ℕ → Set ℝ, IsBKMatrix A) →
    ¬ ∃ μ : Set ℝ → ENNReal, IsFiniteSigmaMeasure μ ∧ IsZeroForPoints μ ∧ ¬ VanishesIdentically μ

end Halbeisen
