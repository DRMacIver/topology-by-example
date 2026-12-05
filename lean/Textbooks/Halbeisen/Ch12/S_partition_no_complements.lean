/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.partition_no_complements: three infinite partitions of ω without complements

The item gives an explicit triple of infinite partitions `X, Y, Z` of `ω`, from the blocks of the residues
modulo three, and observes that each pairwise join is the partition into singletons while each pairwise
meet is the trivial partition `{ω}`. This shows that partitions, unlike subsets of `ω`, need not have a
complement in the sense of the Boolean algebra. The Lean statements are about the three named partitions
`partitionNoComplementsX`, `partitionNoComplementsY` and `partitionNoComplementsZ` (local definitions of
this file), and the book's joins and meets are rendered by the glossary predicates `IsPartitionJoin` and
`IsPartitionMeet`, which state the characterising properties of the named partition rather than asserting
its existence and uniqueness. The existential form of the claim is derived from the statements about the
named partitions. The singleton partition and the trivial partition are the local definitions
`singletonPartition` and `wholePartition`. Every block of the three partitions is nonempty, and the blocks
of each partition are pairwise disjoint and cover `ω`, so membership in `omegaInfPartitions` is the book's
standing condition for `X, Y, Z ∈ (ω)^ω`. The book's remark that one can also find such partitions with all
blocks infinite is a separate exercise and is not formalized here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- The first partition of Halbeisen 12.S.partition_no_complements: the pairs `{3i, 3i+1}` together with the
singletons `{3i+2}`, for `i ∈ ω`. -/
def partitionNoComplementsX : Set (Set ℕ) :=
  Set.range (fun i : ℕ => ({3 * i, 3 * i + 1} : Set ℕ)) ∪ Set.range (fun i : ℕ => ({3 * i + 2} : Set ℕ))

-- LOCAL DEF
/-- The second partition of Halbeisen 12.S.partition_no_complements: the pairs `{3i+1, 3i+2}` together with
the singletons `{3i}`, for `i ∈ ω`. -/
def partitionNoComplementsY : Set (Set ℕ) :=
  Set.range (fun i : ℕ => ({3 * i + 1, 3 * i + 2} : Set ℕ)) ∪ Set.range (fun i : ℕ => ({3 * i} : Set ℕ))

-- LOCAL DEF
/-- The third partition of Halbeisen 12.S.partition_no_complements: the pairs `{3i, 3i+2}` together with the
singletons `{3i+1}`, for `i ∈ ω`. -/
def partitionNoComplementsZ : Set (Set ℕ) :=
  Set.range (fun i : ℕ => ({3 * i, 3 * i + 2} : Set ℕ)) ∪ Set.range (fun i : ℕ => ({3 * i + 1} : Set ℕ))

-- LOCAL DEF
/-- The partition of `ω` into singletons, the book's `{{n} : n ∈ ω}`. -/
def singletonPartition : Set (Set ℕ) :=
  Set.range fun n : ℕ => ({n} : Set ℕ)

-- LOCAL DEF
/-- The trivial partition of `ω` with the single block `ω`, the book's `{ω}`. -/
def wholePartition : Set (Set ℕ) :=
  {Set.univ}

/-- Halbeisen 12.S.partition_no_complements. The first named partition is an infinite partition of `ω`. -/
theorem partitionNoComplementsX_mem_omegaInfPartitions :
    partitionNoComplementsX ∈ omegaInfPartitions := by
  sorry

/-- Halbeisen 12.S.partition_no_complements. The second named partition is an infinite partition of `ω`. -/
theorem partitionNoComplementsY_mem_omegaInfPartitions :
    partitionNoComplementsY ∈ omegaInfPartitions := by
  sorry

/-- Halbeisen 12.S.partition_no_complements. The third named partition is an infinite partition of `ω`. -/
theorem partitionNoComplementsZ_mem_omegaInfPartitions :
    partitionNoComplementsZ ∈ omegaInfPartitions := by
  sorry

/-- Halbeisen 12.S.partition_no_complements. The join of the first and second named partitions is the
partition into singletons. -/
theorem partitionNoComplementsXY_isPartitionJoin :
    IsPartitionJoin partitionNoComplementsX partitionNoComplementsY singletonPartition := by
  sorry

/-- Halbeisen 12.S.partition_no_complements. The join of the first and third named partitions is the
partition into singletons. -/
theorem partitionNoComplementsXZ_isPartitionJoin :
    IsPartitionJoin partitionNoComplementsX partitionNoComplementsZ singletonPartition := by
  sorry

/-- Halbeisen 12.S.partition_no_complements. The join of the second and third named partitions is the
partition into singletons. -/
theorem partitionNoComplementsYZ_isPartitionJoin :
    IsPartitionJoin partitionNoComplementsY partitionNoComplementsZ singletonPartition := by
  sorry

/-- Halbeisen 12.S.partition_no_complements. The meet of the first and second named partitions is the
trivial partition `{ω}`. -/
theorem partitionNoComplementsXY_isPartitionMeet :
    IsPartitionMeet partitionNoComplementsX partitionNoComplementsY wholePartition := by
  sorry

/-- Halbeisen 12.S.partition_no_complements. The meet of the first and third named partitions is the
trivial partition `{ω}`. -/
theorem partitionNoComplementsXZ_isPartitionMeet :
    IsPartitionMeet partitionNoComplementsX partitionNoComplementsZ wholePartition := by
  sorry

/-- Halbeisen 12.S.partition_no_complements. The meet of the second and third named partitions is the
trivial partition `{ω}`. -/
theorem partitionNoComplementsYZ_isPartitionMeet :
    IsPartitionMeet partitionNoComplementsY partitionNoComplementsZ wholePartition := by
  sorry

/-- Halbeisen 12.S.partition_no_complements, existential form. There are three infinite partitions of `ω`
whose pairwise joins are the partition into singletons and whose pairwise meets are the trivial partition
`{ω}`. This follows from the statements about the named partitions. -/
theorem exists_partitions_no_complements :
    ∃ X Y Z : Set (Set ℕ),
      X ∈ omegaInfPartitions ∧ Y ∈ omegaInfPartitions ∧ Z ∈ omegaInfPartitions ∧
      IsPartitionJoin X Y singletonPartition ∧ IsPartitionJoin X Z singletonPartition ∧
      IsPartitionJoin Y Z singletonPartition ∧
      IsPartitionMeet X Y wholePartition ∧ IsPartitionMeet X Z wholePartition ∧
      IsPartitionMeet Y Z wholePartition := by
  sorry

end Halbeisen
