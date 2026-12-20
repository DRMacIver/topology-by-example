/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.JournalFollowUps
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.Theorems.LiphamGeneral
import TopologyByExample.Theorems.Separation

/-!
# Separation and connectedness in three catalogue questions

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.SeparationAndFilters

/-- TBE-OP-11251. The intersection condition forces biconnectedness. -/
theorem not_filter : ¬JournalFollowUps.CountableConnectedHausdorffFilterLocallyConnected := by
  rintro ⟨X, t, hi, -, ht, hc, hl, h, -⟩
  have : BiconnectedSpace X := by
    refine { partition_subsingleton := ?_ }
    intro A B hA hB hd _
    by_contra hne
    obtain ⟨ha, hb⟩ := not_or.mp hne
    have ha' := Set.not_subsingleton_iff.mp ha
    have hb' := Set.not_subsingleton_iff.mp hb
    obtain ⟨x, hx, hy⟩ := (h A B ⟨ha'.nonempty, hA⟩ ha' ⟨hb'.nonempty, hB⟩ hb').1.nonempty
    exact Set.disjoint_left.mp hd hx hy
  exact not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace hl

/-- TBE-OP-2566 and TBE-OP-1690 coincide by local compactness and Hausdorffness. -/
theorem pseudocompact_iff :
    Opit1SetTheoretic.VaughanVanDouwenFcPseudocompactNotCcCountableExtent ↔
    EncyclopediaAndHandbook.ZfcFirstCountablePseudocompactNonCountablyCompactOmegaOneCompact := by
  constructor
  · rintro ⟨X, t, ht, hf, hs, hl, h⟩
    have : CompletelyRegularSpace X :=
      completelyRegularSpace_of_regularSpace_of_weaklyLocallyCompactSpace
    exact ⟨X, t, ⟨⟩, hf, hs, hl, h⟩
  · rintro ⟨X, t, ht, h⟩
    exact ⟨X, t, inferInstance, h⟩

/-- TBE-OP-2131 asks for a counterexample to TBE-OP-1699. Normal T₁ spaces are Hausdorff. -/
theorem normalKSpace_iff :
    PearlTopologyProceedings2.Chattanooga2NormalKSpaceNotCollectionwiseNormal ↔
    ¬Opit1SetTheoretic.TallNormalKSpacesCollectionwiseNormal := by
  constructor
  · rintro ⟨X, t, hn, ht, hk, h⟩ hall
    exact h (hall X inferInstance hn hk)
  · intro h
    by_contra hn
    apply h
    intro X t ht hnormal hk
    by_contra hw
    exact hn ⟨X, t, hnormal, inferInstance, hk, hw⟩

end TopologyByExample.OpenProblems.Resolved.SeparationAndFilters
