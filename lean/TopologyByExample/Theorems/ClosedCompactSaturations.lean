/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilteredCoincidences
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Compact closures from closed compact saturations

When compact saturated sets are closed, every compact set has compact closure.
This gives compact closures of neighbourhoods and allows a countable compact
cover to be used in a category argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [R0Space X] [CoherentSpace X]
  [WellFilteredSpace X] [CompactlyGeneratedSpace X]

/-- The compact saturation of a compact set is a closed superset. -/
theorem isCompact_closure_of_r0_coherent_wellFiltered_compactlyGenerated
    {K : Set X} (hk : IsCompact K) : IsCompact (closure K) := by
  have hc := IsCompact.saturation hk
  have hs := isClosed_of_compact_saturated_of_r0_coherent_wellFiltered_compactlyGenerated
    hc (isSaturated_saturation K)
  exact hc.of_isClosed_subset isClosed_closure (closure_minimal (subset_saturation K) hs)

/-- Compact neighbourhoods can be replaced by closed compact neighbourhoods. -/
theorem locallyRelativelyCompact_of_r0_coherent_wellFiltered_compactlyGenerated
    [WeaklyLocallyCompactSpace X] : LocallyRelativelyCompactSpace X := by
  refine locallyRelativelyCompactSpace_iff_closed.mpr fun x ↦ ?_
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  exact ⟨closure K, Filter.mem_of_superset hx subset_closure, isClosed_closure,
    isCompact_closure_of_r0_coherent_wellFiltered_compactlyGenerated hk⟩

/-- In a σ-compact space of second category some compact set has closure with nonempty
interior. Here this closure is itself compact. -/
theorem not_nowhere_of_r0_coherent_wellFiltered_compactlyGenerated_sigmaCompact
    [SigmaCompactSpace X] (h : ¬ IsMeagre (univ : Set X)) : ¬ NowhereLocallyCompactSpace X := by
  intro hn
  apply h
  rw [← iUnion_compactCovering]
  refine isMeagre_iUnion fun n ↦ IsNowhereDense.isMeagre ?_
  exact hn.out _ (isCompact_closure_of_r0_coherent_wellFiltered_compactlyGenerated
    (isCompact_compactCovering X n))

end TopologyByExample
