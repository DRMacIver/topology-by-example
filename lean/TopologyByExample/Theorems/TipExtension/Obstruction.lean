/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TightCozero
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SmallPropertySets
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.UltrafilterFan.Classification
import all TopologyByExample.Theorems.UltrafilterFan.Classification

/-!
# A rapid P-point forced by the failure of para-Lindelöfness

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, adapting and extending an argument supplied to the project.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TipExtension

noncomputable section

open UltrafilterFan SetTheory

variable {Y : Type*} [TopologicalSpace Y]

/-- A countably tight F-space of this kind is extremally disconnected,
so at a nonisolated point we recover the entire selection rule. -/
theorem necessary [T2Space Y] [CompletelyRegularSpace Y] [FSpace Y]
    (ht : FanTightness .one Y) (hn : ¬DiscreteTopology Y) :
    ∃ U, IsPPointUltrafilter U ∧ Rapid U := by
  have : CountablyTightSpace Y := (FanTightness.of_strong ht).countablyTight
  obtain ⟨x, hx⟩ := not_forall.mp (mt discreteTopology_iff_isOpen_singleton.mpr hn)
  obtain ⟨U, hu, -⟩ := strong_local_iff.mp ⟨TightCozero.extremal, ht⟩ x hx
  exact ⟨U, hu⟩

/-- Normality and the strong KC property supply the separation needed for the obstruction. -/
theorem obstruction [NormalSpace Y] [StronglyKCSpace Y] [BasicallyDisconnectedSpace Y]
    (ht : FanTightness .one Y) (hn : ¬ParaLindelofSpace Y) :
    ∃ U, IsPPointUltrafilter U ∧ Rapid U := by
  have : T1Space Y :=
    ⟨fun _ ↦ StronglyKCSpace.out _ isCompact_singleton.isCountablyCompact⟩
  have : ZeroSetFSpace Y := basicallyDisconnected_zeroSetF
  have : FSpace Y := zeroSetF_fSpace
  apply necessary ht
  intro hd
  have : UltraparacompactSpace Y := SmallPropertySets.ultraparacompactSpace_of_discreteTopology
  have : StronglyParacompactSpace Y := strong_of_ultra
  have : ParacompactSpace Y := paracompact_of_strong
  exact hn para_of_paracompact

end

end TopologyByExample.TipExtension
