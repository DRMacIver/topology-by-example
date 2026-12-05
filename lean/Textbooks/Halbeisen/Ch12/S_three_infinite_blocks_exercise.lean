/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.three_infinite_blocks_exercise: three infinite partitions of ω with infinite blocks

The item is an exercise, stated in the text after the example of three partitions of ω whose pairwise joins
are the partition into singletons and whose pairwise meets are the one-block partition `{ω}`. The reader is
asked to build three infinite partitions of ω with the same pattern of joins and meets, in which every block
of each partition is infinite. The Lean statement is the existence claim: it asserts that such a triple of
members of `omegaInfPartitions` exists. The book gives no particular triple, so no specific object is named.
The pattern is expressed with the glossary's `IsPartitionJoin` and `IsPartitionMeet`, which state that the
named partition is the join or the meet, so the pairwise joins and meets are exactly the singletons and `{ω}`.
The two named partitions of ω and the pattern predicate are local definitions used only by this item.

No hypothesis is added. The proof is omitted here and will be supplied later.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF

/-- Halbeisen 12.S.three_infinite_blocks_exercise (the partition into singletons). The family of singletons
`{n}`, for `n` in ω, as a partition of ω. -/
def singletonPartitionOmega : Set (Set ℕ) :=
  Set.range fun n : ℕ => ({n} : Set ℕ)

-- LOCAL DEF

/-- Halbeisen 12.S.three_infinite_blocks_exercise (the one-block partition). The partition of ω whose only
block is ω itself. -/
def wholePartitionOmega : Set (Set ℕ) :=
  {Set.univ}

-- LOCAL DEF

/-- Halbeisen 12.S.three_infinite_blocks_exercise (the pattern of the example). Three partitions `X`, `Y`, `Z`
of ω have the pattern when the join of each pair is the partition into singletons and the meet of each pair is
the one-block partition. -/
def HasSingletonJoinWholeMeetPattern (X Y Z : Set (Set ℕ)) : Prop :=
  IsPartitionJoin X Y singletonPartitionOmega ∧ IsPartitionJoin X Z singletonPartitionOmega ∧
    IsPartitionJoin Y Z singletonPartitionOmega ∧
    IsPartitionMeet X Y wholePartitionOmega ∧ IsPartitionMeet X Z wholePartitionOmega ∧
    IsPartitionMeet Y Z wholePartitionOmega

/-- Halbeisen 12.S.three_infinite_blocks_exercise. There are three infinite partitions of ω, each in
`omegaInfPartitions`, with the pattern of the example and with every block of each of them infinite. -/
theorem exists_three_infinite_partitions_with_infinite_blocks :
    ∃ X Y Z : Set (Set ℕ), X ∈ omegaInfPartitions ∧ Y ∈ omegaInfPartitions ∧ Z ∈ omegaInfPartitions ∧
      HasSingletonJoinWholeMeetPattern X Y Z ∧
      (∀ b ∈ X, b.Infinite) ∧ (∀ b ∈ Y, b.Infinite) ∧ (∀ b ∈ Z, b.Infinite) := by
  sorry

end Halbeisen
