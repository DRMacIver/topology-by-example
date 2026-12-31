/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaScatteredFan
public import TopologyByExample.Theorems.AlphaScatteredLayers
import TopologyByExample.Theorems.Subspaces.LocallyClosed
import TopologyByExample.Theorems.Subspaces.Selection
import TopologyByExample.Theorems.SparseTwin081
import TopologyByExample.Theorems.GDeltaProperties

/-!
# Fan tightness in the Rothberger game

At each step count the nonisolated points of a closed initial segment.
Fan tightness turns this into first countability there. Galvin's theorem
then counts that segment.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RadialMore.Weak

open CoverGames

variable {X : Type*} [TopologicalSpace X] [Weak X] [T1Space X]
  [WeaklySigmaDiscreteSpace X] [hf : FanTightness .fin X]

/-- Countable fan tightness gives the Gδ points needed for the winning
Rothberger strategy on each closed initial segment. -/
theorem countable_of_fan_rothberger (h : Wins .point .one .history X) : Countable X := by
  apply WeaklySigmaDiscreteSpace.countable_of_derivative
  intro S hs hd
  have : Weak S := Subspaces.weaklyFirstCountable IsEmbedding.subtypeVal
    hs.isClosedEmbedding_subtypeVal.isClosed_range.isLocallyClosed
  have : FanTightness .fin S := hf.of_isEmbedding IsEmbedding.subtypeVal
  have : FirstCountableTopology S := first_of_local_nonisolated fun x ↦
    ⟨univ, isOpen_univ, mem_univ x,
      (WeaklySigmaDiscreteSpace.countable_nonisolated hd).mono fun _ h ↦ h.2⟩
  exact countable_coe_iff.mp (SatE.countable_of_strategicallyRothberger_gdeltaPoints
    gdeltaPoints_of_firstCountable (h.of_closedEmbedding hs.isClosedEmbedding_subtypeVal))

end TopologyByExample.RadialMore.Weak
