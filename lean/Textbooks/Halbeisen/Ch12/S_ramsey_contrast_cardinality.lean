/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.ramsey_contrast_cardinality: why the partition counterexample does not transfer to Ramsey's theorem

The item contrasts two cardinality facts that explain why the partition-based counterexample to a
Ramsey-type statement cannot be copied for Ramsey's theorem itself. For an infinite partition `X` of `ω`,
the family of two-block partitions coarser than `X` has the cardinality of the continuum. For an infinite
set `x` of natural numbers and any `n`, the family of `n`-element subsets of `x` is countable. The Lean
renders the first family as `xNBlocks X 2` (the book's `(X)^2`) and the second as `finSubsets x n` (the
book's `[x]^n`).

Hypotheses are the book's own: `X ∈ (ω)^ω` is the infinite-partition hypothesis of `xNBlocks`, and
`x ∈ [ω]^ω` is the infinite-subset hypothesis. No hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 12.S.ramsey_contrast_cardinality (first fact). For an infinite partition `X` of `ω`, the
two-block partitions of `ω` that are coarser than `X` form a set of cardinality `𝔠`. -/
theorem xNBlocks_two_mk_eq_continuum {X : Set (Set ℕ)} (hX : X ∈ omegaInfPartitions) :
    Cardinal.mk (xNBlocks X 2) = Cardinal.continuum := by
  sorry

/-- Halbeisen 12.S.ramsey_contrast_cardinality (second fact). For an infinite set `x` of natural numbers
and any `n`, the set of `n`-element subsets of `x` is countable. -/
theorem finSubsets_countable_of_infSubset {x : Set ℕ} (hx : x ∈ infSubsets (Set.univ : Set ℕ)) (n : ℕ) :
    (finSubsets x n).Countable := by
  sorry

end Halbeisen
