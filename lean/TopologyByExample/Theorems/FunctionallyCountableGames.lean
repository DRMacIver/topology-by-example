/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FunctionallyCountable
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Operators.StrategicMenger
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.SparseTwin081

/-!
# Continuous images of ordinary cover games

The pullback of a cover and the lifting of a response both use only the current
cover. In particular the strategic Rothberger property passes to real images,
where the points are countable intersections of open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample

open CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Continuous surjections preserve the point-cover game with any of the four memories. -/
theorem CoverGames.Wins.point_image {r : Size} {m : Memory} (h : Wins .point r m X)
    {f : X → Y} (hc : Continuous f) (hs : Surjective f) : Wins .point r m Y := by
  obtain ⟨F, hF, hw⟩ := SumMenger.playAlong hc h
  refine ⟨F, hF, fun U hU ↦ ⟨(hw U hU).1, SumMenger.points.mpr fun y ↦ ?_⟩⟩
  obtain ⟨x, rfl⟩ := hs y
  exact (hw U hU).2 x

/-- A winning strategy for one response per cover implies functional countability. -/
theorem FunctionallyCountable.of_strategicallyRothberger
    (h : Wins .point .one .history X) : FunctionallyCountable X := by
  intro f hf
  have hw := h.point_image hf.rangeFactorization rangeFactorization_surjective
  exact countable_coe_iff.mp
    (SatE.countable_of_strategicallyRothberger_gdeltaPoints (fun x ↦ IsGδ.singleton x) hw)

end TopologyByExample
