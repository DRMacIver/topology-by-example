/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaProductsNoethJoinResult
public import TopologyByExample.Spaces.AlphaProductsNoethTree
import TopologyByExample.Theorems.AlphaSelection
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.DomainTheoryMainClosures

/-!
# A tree of endpoints in the ordinal pair

Using the branch-closed binary tree as the endpoint space separates
the third and second α-properties in a compact, compactly generated
Baire example with a countable network.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OrdinalJoin

/-- Use the branch-closed binary tree in place of the endpoint. -/
abbrev Tree := Point AlmostDisjointNoetherianNat

theorem three_tree : Alpha.Space .three Tree := (alpha_iff _).mpr Alpha.branch_three

theorem not_two_tree : ¬Alpha.Space .two Tree :=
  fun h ↦ AlmostDisjointNoetherianNat.not_alpha_two ((alpha_iff _).mp h)

theorem generated_tree : CompactlyGeneratedSpace Tree := by
  have : FrechetUrysohnSpace AlmostDisjointNoetherianNat :=
    almostDisjointNoetherianNat_frechetUrysohnSpace
  have : CompactlyGeneratedSpace AlmostDisjointNoetherianNat := compactlyGenerated_of_sequential
  exact generated

theorem network_tree : CountableNetwork Tree := network CountableNetwork.of_countable

end TopologyByExample.OrdinalJoin
