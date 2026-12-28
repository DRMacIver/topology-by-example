/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallPseudocompactBound
public import TopologyByExample.Theorems.TowerCountablyCompact

/-!
# The small cardinal bound under a tower assumption

At size at most ℵ₁ the bound follows from the absence of towers
of length ω₁ by Rothberger’s theorem.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SmallPseudocompact

open Set Topology Cardinal
open scoped TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X] [CompletelyRegularSpace X] [PseudocompactSpace X]

theorem compact_of_tower_ne (ht : 𝔱 ≠ ℵ₁)
    (h : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) (hs : #X ≤ ℵ₁) : CompactSpace X :=
  compact_of_ccc h (hs.trans_lt (by
    simpa using lift_lt.{0, u}.mpr (aleph_one_lt_pseudoIntersectionNumber_of_towerNumber_ne ht)))

theorem compact_of_size (ht : 𝔱 ≠ ℵ₁)
    (h : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) (hs : #X = ℵ₁) : CompactSpace X :=
  compact_of_tower_ne ht h hs.le

end TopologyByExample.SmallPseudocompact
