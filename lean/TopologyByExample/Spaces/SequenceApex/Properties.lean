/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SequenceApex.Connected
public import TopologyByExample.Theorems.SequenceApex.Fan
public import TopologyByExample.Spaces.SequenceApex.Patches
public import TopologyByExample.Theorems.SequenceApex.Separation
public import TopologyByExample.Theorems.SubmetrizableMaps
public import TopologyByExample.Theorems.TinyBundle009
public import TopologyByExample.Theorems.CompactHausdorffCore
import Mathlib.Topology.Metrizable.Urysohn

/-!
# The separation and convergence profile of the refined graph

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SequenceApex

open Space

instance : CompletelyRegularSpace Space := by
  have := second_countable
  exact trace.completely_regular fun _ ↦ inferInstance

theorem submetrizable : SubmetrizableSpace Space := by
  have := second_countable
  exact SubmetrizableSpace.of_injection trace.continuous j_injective

theorem sequential : SequentiallyDiscreteSpace Space := trace.sequentially_discrete

theorem pytkeev : PytkeevSpace Space := by
  have := second_countable
  exact trace.pytkeev

theorem not_fan : ¬ FanTightness .fin Space := by
  intro hf
  have := second_countable
  have := trace.discrete hf
  exact not_subsingleton Space ⟨fun x y ↦
    isPreconnected_univ.subsingleton (mem_univ x) (mem_univ y)⟩

theorem not_countably_paracompact : ¬ CountablyParacompactSpace Space := by
  have := separable
  exact not_countablyParacompactSpace_of_exists_closed_discrete_continuum_le blocks

theorem not_hereditarily_paracompact : ¬ HereditarilyParacompactSpace Space := by
  intro hp
  have := CompactHausdorff.hereditarilyParacompact_paracompact (X := Space)
  exact not_countably_paracompact inferInstance

end TopologyByExample.SequenceApex
