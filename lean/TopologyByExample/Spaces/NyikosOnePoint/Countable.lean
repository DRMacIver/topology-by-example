/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NyikosPart03
import TopologyByExample.Theorems.LeafBundle025

/-!
# Countably compact subsets of Nyikos's space

The increasing open cover by finite heights confines a countably compact subset to
a bounded range of heights. As the subset is also closed, Nyikos's propagation of
uncountable closures makes it countable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics

variable (E : StripEnumeration) (G : GuessingLadderSystem)

/-- Every countably compact subset of the block space is countable. -/
theorem countable_of_countablyCompact {A : Set (BlockSpace E G)}
    (ha : IsCountablyCompact A) : A.Countable := by
  have hcl : IsClosed A := SatA.t2_sequential_stronglyKC.out A ha
  let U := fun n : ℕ ↦ {x : BlockSpace E G | x.2.2 < n}
  have hU : Monotone U := fun _ _ h _ hx ↦ lt_of_lt_of_le hx h
  have hcov : A ⊆ ⋃ n, U n := fun x _ ↦ mem_iUnion.mpr ⟨x.2.2 + 1, Nat.lt_succ_self _⟩
  obtain ⟨n, hn⟩ := ha.elim_directed_cover U (isOpen_global_height_lt E G) hcov hU.directed_le
  exact countable_closed_subset_height E G hcl n hn

/-- Every countably compact subset of Nyikos's original carrier is countable. -/
theorem physical_countable_of_countablyCompact {A : Set (PhysicalSpace E G)}
    (ha : IsCountablyCompact A) : A.Countable :=
  ((countable_of_countablyCompact E G (ha.image (physicalHomeomorph E G).continuous)).preimage
    (physicalHomeomorph E G).injective).mono (subset_preimage_image _ _)

/-- Every countably compact subset of Nyikos's space is compact. -/
theorem physical_compact_of_countablyCompact (A : Set (PhysicalSpace E G))
    (ha : IsCountablyCompact A) : IsCompact A :=
  (physical_countable_of_countablyCompact E G ha).isLindelof.isCompact ha

end TopologyByExample.NyikosDowker
