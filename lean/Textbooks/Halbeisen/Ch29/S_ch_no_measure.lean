/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch29

/-!
# Halbeisen 29.S.ch_no_measure: no finite zero-for-points measure on all subsets of the reals under CH

The item says that Banach and Kuratowski showed that a non-vanishing, finite, σ-additive measure on all
subsets of `ℝ` that is zero for points does not exist when the Continuum Hypothesis holds. The Lean states
this as one theorem: under `CH`, there is no `μ : Set ℝ → ENNReal` with `IsFiniteSigmaMeasure μ`,
`IsZeroForPoints μ` and `¬ VanishesIdentically μ`. "Non-vanishing" is the negation of `VanishesIdentically`.

The book's argument passes through a BK-Matrix. Its two links are not proved in this item. The first, that
`CH` yields a BK-Matrix, is 29.S.banach_kuratowski, a later result of this chapter. The second, that a
BK-Matrix rules out such a measure, is the cited 29.S.bk_implies_no_measure. Following the convention for
cited results, the second link is taken as an explicit hypothesis `hBK`, in the form the cited item gives it:
the existence of a BK-Matrix excludes such a measure. The reduction to measures on `[0,1]` (29.S.measure_reduce_unit_interval)
is not used, since the cited form already concerns measures on all subsets of `ℝ`. The book's reading
of "such a measure" as a measure on all subsets of `ℝ` is the one used here.

No part of the item is deferred. The proof, to be given later, needs 29.S.banach_kuratowski.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 29.S.ch_no_measure. Under the Continuum Hypothesis there is no finite σ-additive measure on
all subsets of `ℝ`, zero for points and not vanishing identically. The hypothesis `hBK` is the cited
result 29.S.bk_implies_no_measure (assumed, not proved here). -/
theorem no_nonvanishing_finite_sigma_measure_of_ch (hCH : CH)
    (hBK : ∀ A : ℕ → ℕ → Set ℝ, IsBKMatrix A →
      ¬ ∃ μ : Set ℝ → ENNReal, IsFiniteSigmaMeasure μ ∧ IsZeroForPoints μ ∧ ¬ VanishesIdentically μ) :
    ¬ ∃ μ : Set ℝ → ENNReal, IsFiniteSigmaMeasure μ ∧ IsZeroForPoints μ ∧ ¬ VanishesIdentically μ := by
  sorry

end Halbeisen
