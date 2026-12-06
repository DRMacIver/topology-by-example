/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.S.splitting_sets_infinite: a set that splits an infinite set is infinite

This item is a remark about the splitting relation. Whenever a subset `x` of `ω` splits an infinite set
`y ∈ [ω]^ω`, the set `x` must itself be infinite, since it contains the infinite set `y ∩ x`. The Lean
statement uses the glossary's `Splits` on `Set ℕ` with `ω` as `Set.univ` and `[ω]^ω` as `infSubsets univ`.
Because every `x : Set ℕ` is a subset of `ω`, the book's phrase "`x ⊆ ω`" needs no separate hypothesis. The
hypothesis that `y` is infinite is kept as the book states it, although the splitting relation already forces
it. The item has no deferred parts and adds no hypothesis.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 9.S.splitting_sets_infinite. If a set of natural numbers splits an infinite set of natural
numbers, then the splitting set is itself infinite. -/
theorem infinite_of_splits (x : Set ℕ) (y : Set ℕ) (hy : y ∈ infSubsets (Set.univ : Set ℕ))
    (hs : Splits x y) : x.Infinite := by
  exact (fun _ => Set.Infinite.mono Set.inter_subset_right hs.1) hy

end Halbeisen
