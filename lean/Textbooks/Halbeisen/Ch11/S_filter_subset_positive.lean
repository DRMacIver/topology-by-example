/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.S.filter_subset_positive: a filter is contained in its positive sets

The item observes that every member of a filter `F` on `ω` is a positive set, so `F ⊆ F⁺`. The family
`F` is `F.sets` and the positive sets are the glossary's `positiveSets F`. The glossary notion does not
carry the standing restriction that the filter lies in `[ω]^ω`, so the hypothesis `IsFilterInInfSubsets F`
is stated explicitly, as the book's standing convention requires. This hypothesis is also what makes `F`
a proper filter: without it the claim fails for the improper filter, whose positive sets are empty.
No degenerate-case hypothesis is added.

The item has no deferred parts. Its proof is short: if `z ∈ F` and `zᶜ ∈ F`, the intersection `∅` lies in
`F`, which is impossible for a filter of infinite sets; the Lean proof does exactly this step.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.S.filter_subset_positive. Every member of a filter on `ω` consisting of infinite sets
is a positive set of that filter, so the filter is contained in its family of positive sets. -/
theorem filter_subset_positiveSets {F : Filter ℕ} (hF : IsFilterInInfSubsets F) :
    F.sets ⊆ positiveSets F := by
  intro z hz
  show zᶜ ∉ F
  intro hzc
  have hempty : z ∩ zᶜ ∈ F := F.inter_mem hz hzc
  rw [Set.inter_compl_self] at hempty
  exact (hF _ hempty) Set.finite_empty

end Halbeisen
