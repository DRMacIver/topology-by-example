/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Sum
import TopologyByExample.Operators.AlphaTransfers
import TopologyByExample.Operators.SumRetractProperties
import TopologyByExample.Theorems.BinaryHomology
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.TinyBundle013

/-!
# Switching off the cut-point and fixed-point signs

A disjoint singleton keeps all the other signs of a connected bridge. The resulting
sum is disconnected, ruling out both cut points and the fixed-point property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.Pilot

open CWComplexes LocalHomotopy PolishSpaces

variable {X : Type} [TopologicalSpace X] {a b z p D m s c w F : Prop}

/-- Adding an isolated point to a bridge with a cut point sets both final signs to false. -/
theorem BridgeRow.sumPoint (h : BridgeRow X a b z p D m s c w F True) :
    BridgeRow (X ⊕ Unit) a b z p D m s c w False False := by
  obtain ⟨ha, hb, hz, hp, hg, hd, hl, hm, hs, hc, ht, hh, hw, _, _, hC⟩ := h
  obtain ⟨x, _⟩ := (hC.mpr trivial).exists_point
  have : Nonempty X := ⟨x⟩
  have hdis : ¬PreconnectedSpace (X ⊕ Unit) := not_preconnectedSpace_sum
  obtain ⟨ha₀, hb₀, hz₀, _, hd₀, _, _, hw₀, ht₀, _, _⟩ := pointBlock
  have hm₀ : SemiContractible Unit := semi_of_weak weak_of_contractible
  exact ⟨Alpha.one_sum_iff.trans ((and_iff_left (alphaOne_iff.mp (ha₀.mpr trivial))).trans ha),
    baireSpace_sum_iff.trans ((and_iff_left (hb₀.mpr trivial)).trans hb),
    sum_countableDimensional_iff.trans ((and_iff_left hz₀).trans hz),
    PilotSum.pi_iff.trans hp,
    sum_finitelyGeneratedHomology_iff.mpr ⟨hg, subsingleton_finitelyGeneratedHomology⟩,
    sum_hasCountableDispersionSet_iff.trans ((and_iff_left hd₀).trans hd),
    fun h' ↦ hl (PilotSum.local_of_sum h'),
    semiContractible_sum_iff.trans ((and_iff_left hm₀).trans hm),
    (PilotSum.strong_iff x).trans hs, (PilotSum.subpara_iff x).trans hc,
    sum_torsionFreeFundamentalGroup_iff.mpr ⟨ht, subsingleton_torsionFreeFundamentalGroup⟩,
    sum_trivialFirstHomology_iff.mpr ⟨hh, subsingleton_trivialFirstHomology⟩,
    CompactHausdorff.weightAtMostContinuum_sum_iff.trans ((and_iff_left hw₀).trans hw),
    fun _ ↦ hdis inferInstance,
    iff_false_intro fun _ ↦ hdis fixedPointProperty_preconnected,
    iff_false_intro fun h' ↦ hdis h'.toPreconnectedSpace⟩

/-- Realize every supplied bridge profile with both controls switched off. -/
theorem Supply.realizeSum (h : Supply a b z p D m s c w F) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), BridgeRow Z a b z p D m s c w False False := by
  obtain ⟨Z, t, hz⟩ := h.realize
  exact ⟨Z ⊕ Unit, inferInstance, hz.sumPoint⟩

end TopologyByExample.Pilot
