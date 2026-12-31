/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneWeakCases
public import TopologyByExample.Theorems.RelativeClosedPoints

/-!
# Selection at infinity over collectionwise Hausdorff D-spaces

In this setting every compact set has compact closure. We can therefore
use the countable base and strategic selection tests at infinity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OnePointTests

open CompactTests CoverGames RadialMore Alpha CollectionwiseHausdorffSpace

variable {X : Type*} [TopologicalSpace X] [CollectionwiseHausdorffSpace X]

/-- Hemicompactness gives a countable neighbourhood base at infinity. -/
theorem base_dSpace [h : Hemicompact X] (hd : VanDouwenDSpace X) : BaseTransfers X :=
  (base_test fun _ ↦ (ClosureCriteria.dSpace hd).compactClosure_of_compact).2 h

/-- Apply strategic selections to compact-finite rows. -/
theorem game_dSpace (hd : VanDouwenDSpace X) (h : Wins .compact .fin .history X)
    (ht : CompactlyCoherentSpace X ∨ Pseudo X) {k : Alpha.Kind} (ha : Space k X) :
    Space k (OnePoint X) :=
  alpha_of_game (.of_strategy h) ht (avoids_of_closure fun _ ↦
    (ClosureCriteria.dSpace hd).compactClosure_of_compact) ha

end TopologyByExample.OnePointTests
