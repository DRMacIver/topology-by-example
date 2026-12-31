/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneStagesTests
public import TopologyByExample.Theorems.StrategicCompactBounds
import all TopologyByExample.Theorems.CompactGameBounds
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Theorems.CompactClosuresAndCuts

/-!
# Bounding the relative stages at infinity

When every compact set has compact closure the stages are cofinal among
compact sets. We bound the stages using either the k-Menger game or
collectionwise Hausdorffness with enough closed points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OnePointTests

open RadialMore CoverGames CompactTests CollectionwiseHausdorffSpace

variable {X : Type*} [TopologicalSpace X] [Weak (OnePoint X)]

/-- Enlarge the relative stages to compact sets. -/
theorem hemi_of_compact_bounds [LindelofSpace X] (h : CompactBounds X)
    (hc : ∀ K : Set X, IsCompact K → IsCompact (closure K)) : Hemicompact X := by
  obtain ⟨D, hs, hw⟩ := relative_stages (X := X)
  choose K hk he using fun n ↦ h _ (hw n)
  refine ⟨K, hk, fun L hL ↦ ?_⟩
  obtain ⟨n, hn⟩ := hs L (hc L hL)
  exact ⟨n, hn.trans (he n)⟩

/-- Sequentiality lets us use the strategic k₁-space bound. -/
theorem hemi_of_strategy (h : Wins .compact .fin .history X)
    (hc : ∀ K : Set X, IsCompact K → IsCompact (closure K)) : Hemicompact X := by
  have : Weak X := weak_base_of_onePoint
  have : SequentialSpace X := RadialMore.sequential
  have : LindelofSpace X := menger_lindelof
    (point_of_finite_choices (k := .compact)
      (fun _ hs ↦ hs) (fun _ ↦ isCompact_singleton) (fun _ ↦ trivial) h.selection)
  exact hemi_of_compact_bounds (StrategicBounds.of_kOne h) hc

/-- Closed compact saturations supply compact closures in this setting. -/
theorem hemi_strategy_generated [R0Space X] [CoherentSpace X] [WellFilteredSpace X]
    (h : Wins .compact .fin .history X) : Hemicompact X := by
  have : Weak X := weak_base_of_onePoint
  have : SequentialSpace X := RadialMore.sequential
  exact hemi_of_strategy h fun _ ↦
    isCompact_closure_of_r0_coherent_wellFiltered_compactlyGenerated

variable [CollectionwiseHausdorffSpace X]

/-- Under the closed point criteria all relatively compact sets have
compact closure. -/
theorem hemi_of_criteria [LindelofSpace X] (h : ClosureCriteria X) : Hemicompact X :=
  hemi_of_compact_bounds (fun S hs ↦ ⟨closure S, h.compactClosure hs, subset_closure⟩)
    fun _ ↦ h.compactClosure_of_compact

/-- D-spaces supply the closed points and compact closures. -/
theorem hemi_stages_dSpace (h : VanDouwenDSpace X) : Hemicompact X := by
  have : LindelofSpace X := lindelof_dSpace h
  exact hemi_of_criteria (.dSpace h)

end TopologyByExample.OnePointTests
