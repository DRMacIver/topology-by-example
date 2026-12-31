/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.ChoquetCharacterization
import TopologyByExample.Theorems.GDeltaProperties

/-!
# Compact subsets of scattered spaces with Gδ points

The countability criterion on compact traces requires no separation
beyond countable pseudocharacter.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.ScatteredSpace

/-- Countability on compact subspaces follows by applying the Lindelöf
scattered criterion in each such subspace. -/
theorem compactSetsCountable {X : Type*} [TopologicalSpace X] [ScatteredSpace X]
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : CompactSetsCountable X := by
  intro K hk
  have := isCompact_iff_compactSpace.mp hk
  have : ScatteredSpace K := of_injective Subtype.val_injective continuous_subtypeVal
  exact countable_coe_iff.mp (countable_of_gdelta_points
    (gdeltaPoints_of_injective continuous_subtypeVal Subtype.val_injective hg))

end TopologyByExample.ScatteredSpace
