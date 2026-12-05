/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch21

/-!
# Halbeisen 21.16: a large family with a common kernel

The item takes a family `A` of countably infinite subsets of `ω₂` with `|A| = ω₂` such that, for each
`α < ω₂`, the traces `x ∩ α` for `x ∈ A` form fewer than `ω₂` sets. It concludes that some subfamily
`B ⊆ A` of size `ω₂` and some set `Δ` of countable size satisfy `x ∩ y = Δ` for all distinct `x, y ∈ B`.
The ordinal `ω₂` is `Ordinal.omega 2` (the least ordinal of cardinality `ℵ₂`), and the set of ordinals
below `α` is `Set.Iio α`. The family `[ω₂]^ω` is the glossary's `infSubsets`, which asks for countably
infinite subsets. The item is a generalisation of the Δ-system lemma of Chapter 14, which it cites in its
text; the statement here does not use that lemma.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 21.16. If a family `A` of countably infinite subsets of `ω₂` has size `ℵ₂` and every
initial segment of `ω₂` meets fewer than `ℵ₂` of its members in a trace, then there are a subfamily
`B` of size `ℵ₂` and a set `Δ` of ordinals below `ω₂`, of cardinality at most `ℵ₀`, such that any two
distinct members of `B` intersect exactly in `Δ`. -/
theorem exists_large_subfamily_with_countable_kernel
    (A : Set (Set Ordinal.{0}))
    (hA : A ⊆ infSubsets (Set.Iio (Ordinal.omega 2)))
    (hcard : Cardinal.mk ↥A = Cardinal.aleph 2)
    (htrace : ∀ α ∈ Set.Iio (Ordinal.omega 2),
      Cardinal.mk ↥((fun x : Set Ordinal.{0} => x ∩ Set.Iio α) '' A) < Cardinal.aleph 2) :
    ∃ B ⊆ A, Cardinal.mk ↥B = Cardinal.aleph 2 ∧
      ∃ Δ : Set Ordinal.{0}, Δ ⊆ Set.Iio (Ordinal.omega 2) ∧ Cardinal.mk ↥Δ ≤ Cardinal.aleph0 ∧
        ∀ x ∈ B, ∀ y ∈ B, x ≠ y → x ∩ y = Δ := by
  sorry

end Halbeisen
