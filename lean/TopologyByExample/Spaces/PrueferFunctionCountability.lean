/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferFunctionDensity
public import TopologyByExample.Theorems.PrueferFunctionRealcompact
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Countable networks and tightness

A countable set of centres suffices for a countable network. Countable
tightness already forces the same restriction on the set of centres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrueferFunction

open Cardinal PointwiseFunctionSpace

variable (A : Set ℝ)

theorem network_iff : CountableNetwork (Space A) ↔ A.Countable := by
  constructor
  · intro hn
    have := CountableNetwork.hereditarilySeparable (X := Space A)
    exact (separable_iff A).mp CompactHausdorff.hereditarilySeparable_separable
  intro h
  have := Pruefer.secondCountable h
  have := CountableKNetwork.of_secondCountable (X := Domain A)
  exact countableNetwork CountableKNetwork.network inferInstance

theorem tight_iff : CountablyTightSpace (Space A) ↔ A.Countable := by
  rw [countablyTight_iff_lindelof_fin]
  constructor
  · intro h
    have := (Homeomorph.lindelofSpace_iff (Homeomorph.funUnique (Fin 1) (Domain A))).mp (h 1)
    obtain ⟨hc, hd, hm⟩ := Pruefer.zero_section A
    exact le_aleph0_iff_set_countable.mp
      (hm.symm.trans_le (hc.isLindelof.countable_of_isDiscrete hd).le_aleph0)
  intro h n
  have := Pruefer.secondCountable h
  infer_instance

theorem realcompact : RealcompactSpace (Space A) := by
  have := Pruefer.firstCountable A
  exact realcompact_transfer CompactHausdorff.sequential_countablyTight
    inferInstance inferInstance inferInstance

end TopologyByExample.PrueferFunction
