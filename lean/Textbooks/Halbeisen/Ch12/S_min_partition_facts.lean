/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.min_partition_facts: the set of minima of a partition

The item records three facts about the minimum map `Min(P) = {min p : p ∈ P}` on partitions. For an infinite
partition of `ω` the minima form an infinite subset of `ω`; for a finite partition of `ω` (one whose domain is
some `n ∈ ω`) the minima form a finite set; and if `X` is coarser than `Y`, both infinite partitions of `ω`,
then every minimum of `X` is a minimum of `Y`. In the Lean statements `Min` is `partitionMin`, the book's
`(ω)^ω` and `((ω))` are `omegaInfPartitions` and `omegaFinPartitions`, `[ω]^ω` is `infSubsets` over `Set.univ`,
`fin(ω)` is `finSets` over `Set.univ`, and `⊑` is `IsCoarserThan`. The side conditions `X, Y ∈ (ω)^ω` and
`S ∈ ((ω))` of the book are carried by the membership hypotheses, which also supply the partition properties
that the glossary's `partitionMin` and `IsCoarserThan` do not assume. Nothing is generalised and no degenerate
case is added. The item's claims are stated as theorems with proofs deferred; no part of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 12.S.min_partition_facts. For an infinite partition `X` of `ω`, the set `Min(X)` is an infinite
subset of `ω`, so it lies in `[ω]^ω`. -/
theorem partitionMin_mem_infSubsets {X : Set (Set ℕ)} (hX : X ∈ omegaInfPartitions) :
    partitionMin X ∈ infSubsets (Set.univ : Set ℕ) := by
  sorry

/-- Halbeisen 12.S.min_partition_facts. For a finite partition `S` of `ω` with domain some `n ∈ ω`, the set
`Min(S)` is a finite subset of `ω`, so it is a member of `fin(ω)`. -/
theorem partitionMin_mem_finSets {S : Set (Set ℕ)} (hS : S ∈ omegaFinPartitions) :
    ∃ F ∈ finSets (Set.univ : Set ℕ), (F : Set ℕ) = partitionMin S := by
  sorry

/-- Halbeisen 12.S.min_partition_facts. For infinite partitions `X` and `Y` of `ω` with `X ⊑ Y` (`X` is coarser
than `Y`), every minimum of a block of `X` is a minimum of a block of `Y`, so `Min(X) ⊆ Min(Y)`. -/
theorem partitionMin_subset_of_isCoarserThan {X Y : Set (Set ℕ)} (hX : X ∈ omegaInfPartitions)
    (hY : Y ∈ omegaInfPartitions) (hXY : IsCoarserThan X Y) :
    partitionMin X ⊆ partitionMin Y := by
  sorry

end Halbeisen
