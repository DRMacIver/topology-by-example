/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.ChainBases
import TopologyByExample.Theorems.PiCharacterTransfers
import TopologyByExample.Theorems.DomainTheoryMainClosures
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Radiality from linearly ordered open sets

In a hereditarily connected space all open sets are comparable. Each point
therefore has a well-ordered decreasing neighbourhood base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.RadialChains

open FrontierMined

/-- The Scott space of ω₁ + 1 is Noetherian and radial but lacks countable tightness. -/
theorem op10488 : Curated100Frontier10488 :=
  (by
    have := OmegaOneSuccScottSpace.hereditarilyConnected
    have := HereditarilyConnectedSpace.wellBased (X := OmegaOneSuccScottSpace)
    exact ⟨OmegaOneSuccScottSpace, inferInstance, inferInstance, RadialMore.radial,
      fun _ ↦ omegaOneSuccScottSpace_not_countablyTightSpace
        CompactHausdorff.sequential_countablyTight⟩)

/-- Every completely normal hyperconnected space is hereditarily connected, hence radial. -/
theorem op11105 : ¬Curated100Frontier11105 := by
  rintro ⟨X, _, _, _, hn⟩
  have := hereditarilyConnectedSpace_of_preirreducibleSpace_of_completelyNormalSpace (X := X)
  have := HereditarilyConnectedSpace.wellBased (X := X)
  exact hn RadialMore.radial

end TopologyByExample.OpenProblems.Solutions.RadialChains
