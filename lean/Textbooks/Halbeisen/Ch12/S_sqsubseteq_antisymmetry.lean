/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.sqsubseteq_antisymmetry: coarser-than is antisymmetric only on equal domains

The item observes that the relation `P ⊑ Q` on partitions fails to be antisymmetric in general, and that it
becomes antisymmetric once the two partitions have the same domain. Two statements record this. The first says
that, for partitions with equal domains, `P ⊑ Q` and `Q ⊑ P` force `P = Q`. The second says that some pair of
nonempty partitions of `ℕ` satisfies `P ⊑ Q` and `Q ⊑ P` while `P ≠ Q` and their domains differ.
The existential is stated for partitions of `ℕ`, the book's setting for partitions of `ω`. The relation is the
glossary's `IsCoarserThan`, applied to partitions as the book requires; the glossary's `IsPartition` (no empty
block, distinct blocks disjoint) is the book's notion. The second statement requires both partitions to have
nonempty domain: the book's remark concerns nonempty partitions, and the empty partition (or a pair in which one
side is empty) gives a counterexample for a trivial reason, so that case is excluded (a degenerate-case
hypothesis, as the book plainly ignores it).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

universe u

/-- Halbeisen 12.S.sqsubseteq_antisymmetry. Two partitions with the same domain that are each coarser than the
other are equal. -/
theorem sqsubseteq_antisymmetry_of_same_domain {α : Type u} {P Q : Set (Set α)}
    (hP : IsPartition P) (hQ : IsPartition Q) (hdom : partitionDom P = partitionDom Q)
    (hPQ : IsCoarserThan P Q) (hQP : IsCoarserThan Q P) : P = Q := by
  sorry

/-- Halbeisen 12.S.sqsubseteq_antisymmetry. Mutual coarser-than does not force equality in general: there are
two nonempty partitions of `ℕ`, each coarser than the other, which are different and have different domains. -/
theorem exists_sqsubseteq_antisymmetry_failure :
    ∃ P Q : Set (Set ℕ), IsPartition P ∧ IsPartition Q ∧ (partitionDom P).Nonempty ∧
      (partitionDom Q).Nonempty ∧ IsCoarserThan P Q ∧ IsCoarserThan Q P ∧
      P ≠ Q ∧ partitionDom P ≠ partitionDom Q := by
  sorry

end Halbeisen
