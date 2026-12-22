/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MengerRecognitionProperties
public import TopologyByExample.Theorems.PeanoRecognitionLocal
import all TopologyByExample.Theorems.PeanoRecognitionHomology
import TopologyByExample.Theorems.BiconnectedFiniteRemoval

/-!
# Small circles in the Menger curve

Disjoint small copies of the circle give infinitely many mod-two winding characters
of the fundamental group. Hence neither that group nor the first homology group
is finitely generated.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.MengerCurve

open PolishSpaces

local instance : ConnectedSpace MengerCurve := ⟨inferInstance⟩

private theorem many_characters (x : MengerCurve) :
    Infinite (FundamentalGroup MengerCurve x →* Multiplicative (ZMod 2)) := by
  have := dimension
  have : LocallyPathConnectedSpace MengerCurve :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  have := PathConnectedSpace.of_locallyPathConnectedSpace (X := MengerCurve)
  have : Infinite MengerCurve := infinite_of_t1_nontrivial_preconnected
  exact infinite_characters x circles

/-- Infinitely many winding characters obstruct finite generation of the fundamental group. -/
theorem not_fg_fundamental : ¬FinitelyGeneratedFundamentalGroupSpace MengerCurve := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty MengerCurve)
  have := h.out x
  exact not_finite_iff_infinite.mpr (many_characters x) finite_characters

/-- The winding characters already factor through integral homology in degree one. -/
theorem not_fg_homology : ¬FinitelyGeneratedHomologySpace MengerCurve := by
  intro h
  have : LocallyPathConnectedSpace MengerCurve :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  have := PathConnectedSpace.of_locallyPathConnectedSpace (X := MengerCurve)
  obtain ⟨x⟩ := (inferInstance : Nonempty MengerCurve)
  exact not_finite_iff_infinite.mpr (many_characters x) (finite_characters_of_homology x (h.fg 1))

/-- The Menger curve is not semilocally simply connected. -/
theorem not_semiSimple : ¬LocalHomotopy.SemiSimple MengerCurve := by
  have : LocallyPathConnectedSpace MengerCurve :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  exact fun h ↦ not_fg_fundamental (fg_of_compact_semiSimple h)

end TopologyByExample.MengerCurve
