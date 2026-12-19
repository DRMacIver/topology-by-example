/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.StrategicCompactBounds
public import TopologyByExample.Theorems.FanCompactCovers
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CompactGameBounds

/-!
# Fan tightness and the compact-cover game

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

open CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- In a compactly coherent space, countable fan tightness and the finite-response
compact-cover strategy together supply compact neighbourhoods. -/
theorem FanTightness.weaklyLocallyCompact [CompactlyCoherentSpace X]
    (h : Wins .compact .fin .history X) (hf : FanTightness .fin X) :
    WeaklyLocallyCompactSpace X := by
  constructor
  intro x
  obtain ⟨V, hv, hw⟩ := relative_at_of_fanTightness h x (hf.out x)
  obtain ⟨K, hk, hs⟩ := StrategicBounds.of_kOne h V hw
  exact ⟨K, hk, mem_of_superset hv hs⟩

end TopologyByExample
