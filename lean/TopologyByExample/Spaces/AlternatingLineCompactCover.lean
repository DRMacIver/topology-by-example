/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlternatingLine

/-!
# A countable compact cover of the alternating line

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.AlternatingLine

/-- The negative ray and the union of the open intervals each admit a countable
compact cover. At stage `n` include the isolated point `dot n` as well. -/
theorem sigmaCompact : SigmaCompactSpace Space := by
  have hb : IsOpen bands := isOpen_iUnion fun _ ↦ isOpen_Ioo
  have := hb.locallyCompactSpace
  obtain ⟨K, hK, he⟩ := isSigmaCompact_iff_sigmaCompactSpace.mpr
    (inferInstance : SigmaCompactSpace ↥bands)
  obtain ⟨L, hL, he'⟩ := isSigmaCompact_iff_sigmaCompactSpace.mpr
    (isClosed_Iic (a := (0 : ℝ))).sigmaCompactSpace
  apply isSigmaCompact_iff_sigmaCompactSpace.mp
  refine ⟨fun n ↦ (L n ∪ {dot n}) ∪ K n,
    fun n ↦ ((hL n).union isCompact_singleton).union (hK n), ?_⟩
  rw [iUnion_union_distrib, iUnion_union_distrib, he, he']
  simp [carrier, iUnion_singleton_eq_range]

end TopologyByExample.AlternatingLine

end
