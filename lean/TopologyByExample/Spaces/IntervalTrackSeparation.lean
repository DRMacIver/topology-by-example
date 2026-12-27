/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IntervalTracks
public import TopologyByExample.Spaces.LinkedTracksFunctions
import TopologyByExample.Theorems.CompactHausdorffClasses

/-!
# Cozero sets and Baire category on linked interval tracks

The branch is extremally disconnected. Constant maps ensure that every
root has an incident link.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.IntervalTracks

open Space

/-- Disjoint cozero sets have disjoint closures. -/
theorem fSpace : FSpace Space := by
  have : ExtremallyDisconnected Branch := SingleUltrafilter.extremallyDisconnected
  have : FSpace Branch := CompactHausdorff.extremallyDisconnected_fSpace
  exact LinkedTracks.fSpace family

/-- Every nonempty open set contains an isolated link. -/
theorem exists_link {U : Set Space} (ho : IsOpen U) (hne : U.Nonempty) :
    ∃ t b, link t b ∈ U := by
  obtain ⟨z, hz⟩ := hne
  cases z with
  | root x =>
    let t : Track := ContinuousMap.const _ x
    let b : Branch := SingleUltrafilter.nat _ 0
    exact ⟨t, b, ho.2 t b (.inr hz)⟩
  | vertex t b => exact ⟨t, b, ho.2 t b (.inl hz)⟩
  | link t b => exact ⟨t, b, hz⟩

/-- A dense set of isolated points gives the Baire property. -/
theorem baire : BaireSpace Space := LinkedTracks.baire family

end TopologyByExample.IntervalTracks
