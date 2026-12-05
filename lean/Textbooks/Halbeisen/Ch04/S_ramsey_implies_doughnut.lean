/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.S.ramsey_implies_doughnut: the Ramsey property implies the doughnut property

The Ramsey property is at least as strong as the doughnut property: a family of infinite subsets of `ω`
that has the first has the second. The reason is one line: if `[b]^ω` lies inside the family or misses it,
then so does the doughnut `[∅, b]^ω`, which is the same set. The statement is recorded for families `𝒜 ⊆ [ω]^ω`, as
in the book's standing setting, through the chapter glossary's `HasRamseyProperty` and `HasDoughnutProperty`.
The standing hypothesis `𝒜 ⊆ [ω]^ω` is kept as an explicit, otherwise unused hypothesis, so the statement
is exactly the book's; the glossary's basic API lemma `HasRamseyProperty.hasDoughnutProperty` proves the
claim for all families and is not restated here.

No degenerate-case hypothesis is added. Nothing in this item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 4.S.ramsey_implies_doughnut. Every family `𝒜 ⊆ [ω]^ω` with the Ramsey property has the
doughnut property. -/
theorem ramsey_implies_doughnut (𝒜 : Set (Set ℕ)) (_hsub : 𝒜 ⊆ infSubsets (univ : Set ℕ))
    (h : HasRamseyProperty 𝒜) : HasDoughnutProperty 𝒜 :=
  h.hasDoughnutProperty

end Halbeisen
