/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.CompactOuterCharacter
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.VolterraSpaces

/-!
# Compact neighbourhoods in almost P-spaces

Intersecting an open outer base of a compact set preserves compactness,
even when the intersection is larger than the original set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.AlmostPSpace

/-- A nonempty compact set of countable character gives a compact neighbourhood
of some point. -/
theorem not_nowhereLocallyCompact {X : Type*} [TopologicalSpace X] (h : AlmostPSpace X)
    (hc : HasCompactSetOfCountableCharacter X) : ¬NowhereLocallyCompactSpace X := by
  obtain ⟨K, hn, hk, hgen⟩ := hc
  obtain ⟨V, hv⟩ := (𝓝ˢ K).exists_antitone_basis
  choose U hu hs ht using fun n ↦ mem_nhdsSet_iff_exists.mp (hv.mem n)
  have hc' : IsCompact (⋂ n, U n) := by
    refine isCompact_of_finite_subcover fun W ho hw ↦ ?_
    obtain ⟨D, hd⟩ := hk.elim_finite_subcover W ho ((subset_iInter hs).trans hw)
    obtain ⟨n, hn⟩ := hv.mem_iff.mp ((isOpen_biUnion fun i _ ↦ ho i).mem_nhdsSet.mpr hd)
    exact ⟨D, (iInter_subset U n).trans ((ht n).trans hn)⟩
  exact fun hnl ↦ (h _ (.iInter_of_isOpen hu) (hn.mono (subset_iInter hs))).ne_empty (hnl.out _ hc')

end TopologyByExample.AlmostPSpace
