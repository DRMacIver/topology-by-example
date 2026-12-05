/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch29

/-!
# Halbeisen 29.S.banach_kuratowski: Theorem of Banach and Kuratowski

Under the Continuum Hypothesis, a BK-Matrix exists. The Lean statement uses the glossary predicate
`Halbeisen.IsBKMatrix` (29.D.bk_matrix), which carries the three clauses of the book's definition
(each set lies in the unit interval, the columns cover it, distinct columns are disjoint, and the
intersections over the rows are countable) together with the requirement that the matrix be indexed
by pairs of naturals. The hypothesis is `Halbeisen.CH` at universe `0`. The book's argument for this
theorem uses two results of the same chapter that are stated later in the book (29.S.ch_implies_l_omega1
and 29.0), so the proof is deferred until those are available; the statement itself does not depend on them.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 29.S.banach_kuratowski. If the Continuum Hypothesis holds, then there is a BK-Matrix. -/
theorem exists_isBKMatrix_of_ch (hCH : CH) : ∃ A : ℕ → ℕ → Set ℝ, IsBKMatrix A := by
  sorry

end Halbeisen
