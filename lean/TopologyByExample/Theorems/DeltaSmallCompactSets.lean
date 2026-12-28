/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaSetSpaceLocal
public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.SmallDiagonalTree
import TopologyByExample.Theorems.LeafBundle022

/-!
# Countability tests for compact subsets of Δ-spaces

Gδ points suffice in the Hausdorff case. A small diagonal is enough
without separation, by the closed binary splitting obstruction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample.DeltaSetSpace

variable {X : Type*} [TopologicalSpace X]

/-- Compact scattered spaces with Gδ points are countable. -/
theorem compactSetsCountable_of_gdeltaPoints [T2Space X] (hd : DeltaSetSpace X)
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : CompactSetsCountable X := by
  intro K hk
  have := isCompact_iff_compactSpace.mp hk
  have := hd.compact_scattered hk
  exact countable_coe_iff.mp (countable_of_scattered_gdelta
    (gdeltaPoints_of_injective continuous_subtypeVal Subtype.val_injective hg))

/-- The tree of uncountable closed sets would have disjoint branches. -/
theorem countable_of_smallDiagonal [CompactSpace X] (hd : DeltaSetSpace X)
    (hs : SmallDiagonal X) : Countable X := by
  by_contra hu
  obtain ⟨T⟩ := hs.splitting hu
  exact hd.no_binary_tree T.node T.closed T.inhabited T.decreasing T.agree T.unique

/-- A compact subset inherits both the Δ property and the small diagonal. -/
theorem compactSetsCountable_of_smallDiagonal (hd : DeltaSetSpace X)
    (hs : SmallDiagonal X) : CompactSetsCountable X := by
  intro K hk
  have := isCompact_iff_compactSpace.mp hk
  exact countable_coe_iff.mp ((hd.subtype K).countable_of_smallDiagonal
    (hs.of_injective continuous_subtypeVal Subtype.val_injective))

end TopologyByExample.DeltaSetSpace

namespace TopologyByExample.SmallDiagonal

/-- Any uncountable compact subspace forces at least continuum many points. -/
theorem compactSetsCountable_of_small {X : Type*} [TopologicalSpace X] (hs : SmallDiagonal X)
    (h : #X < 𝔠) : CompactSetsCountable X := by
  intro K hk
  have := isCompact_iff_compactSpace.mp hk
  apply countable_coe_iff.mp
  by_contra hu
  have hd : SmallDiagonal K := hs.of_injective continuous_subtypeVal Subtype.val_injective
  exact h.not_ge ((hd.continuum_le hu).trans (mk_set_le K))

end TopologyByExample.SmallDiagonal
