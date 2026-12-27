/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathCardinality
public import TopologyByExample.Theorems.TorontoHomotopy
import TopologyByExample.Theorems.LocalHomotopy

/-!
# Toronto spaces up to the compact partition number

Any path joining distinct points in a T₁ space at or below the compact
partition number has full-sized image. In a Toronto space this supplies
a contraction. The semilocal and finite generation conclusions extend
to the same cardinal bound without separation or connectivity assumptions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal Set

namespace TopologyByExample.TorontoSpace

open CardinalCharacteristics

universe u

variable {X : Type u} [TopologicalSpace X] [TorontoSpace X]

/-- At or below the compact partition number every infinite path connected
Toronto space is contractible. -/
theorem contractible_of_le_compactPartitionNumber [Infinite X] [PathConnectedSpace X]
    (h : #X ≤ lift.{u} compactPartitionNumber) : ContractibleSpace X := by
  by_cases ht : T1Space X
  · obtain ⟨x, y, hne⟩ := exists_pair_ne X
    let p := PathConnectedSpace.somePath x y
    exact contractible_of_full_path p (h.trans
      (SmallSpaces.compactPartitionNumber_le_path p.continuous ⟨0, 1, by simpa using hne⟩))
  exact contractible_of_not_t1 ht

/-- Every Toronto space of cardinality at most the compact partition
number is semilocally simply connected. -/
theorem semiSimple_of_le_compactPartitionNumber (h : #X ≤ lift.{u} compactPartitionNumber) :
    LocalHomotopy.SemiSimple X := by
  rcases finite_or_infinite X with hf | hi
  · exact semiSimple_of_le_aleph_one
      ((mk_lt_aleph0_iff.mpr hf).le.trans aleph0_lt_aleph_one.le)
  rcases pathConnected_or_totallyPathDisconnected (X := X) with hp | hd
  · have := contractible_of_le_compactPartitionNumber h
    exact semiSimple_iff_simplyConnected.mpr inferInstance
  exact LocalHomotopy.semiSimple_of_disconnected

/-- All fundamental groups of a Toronto space of cardinality at most
the compact partition number are finitely generated. -/
theorem fg_of_le_compactPartitionNumber (h : #X ≤ lift.{u} compactPartitionNumber) :
    FinitelyGeneratedFundamentalGroupSpace X :=
  fg_of_semiSimple (semiSimple_of_le_compactPartitionNumber h)

end TopologyByExample.TorontoSpace
