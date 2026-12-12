/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Compact subsets with nonempty interior

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A single point suffices to witness the existence of a compact neighbourhood. -/
theorem not_nowhere_of_weaklyLocallyCompact [WeaklyLocallyCompactSpace X] [Nonempty X] :
    ¬ NowhereLocallyCompactSpace X := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨K, hc, hk⟩ := exists_compact_mem_nhds x
  intro h
  exact (show (interior K).Nonempty from ⟨x, mem_interior_iff_mem_nhds.mpr hk⟩).ne_empty
    (h.out K hc)

/-- Only the empty space can satisfy both conditions. -/
theorem subsingleton_of_weaklyLocallyCompact_nowhere [WeaklyLocallyCompactSpace X]
    [NowhereLocallyCompactSpace X] : Subsingleton X :=
  ⟨fun x _ ↦ by
    have : Nonempty X := ⟨x⟩
    exact (not_nowhere_of_weaklyLocallyCompact (X := X) inferInstance).elim⟩

/-- A countable compact cover by closed sets must have a member with nonempty
interior if the space is of second category. -/
theorem meagre_of_sigmaCompact_kc_nowhere [SigmaCompactSpace X] [KCSpace X]
    [NowhereLocallyCompactSpace X] : IsMeagre (univ : Set X) := by
  rw [← iUnion_compactCovering]
  refine isMeagre_iUnion fun n ↦ IsNowhereDense.isMeagre ?_
  have hc := isCompact_compactCovering X n
  rw [IsNowhereDense, (KCSpace.isClosed_of_isCompact _ hc).closure_eq]
  exact NowhereLocallyCompactSpace.out _ hc

end TopologyByExample
