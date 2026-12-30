/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrderedCantorPairs
public import TopologyByExample.Spaces.OrderedCantorPairs.KNetwork
public import TopologyByExample.Theorems.OrderedCantorPairs.Network

/-!
# Two kinds of network on the ordered pair extension of Cantor space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrderedCantorPairs

noncomputable section

open Cardinal

theorem model_network : SigmaLocallyFiniteNetwork Model := by
  have : CountableKNetwork Cantor := CountableKNetwork.of_secondCountable
  have : CountableNetwork Cantor := CountableKNetwork.network
  exact Extension.network_iff.mpr SigmaLocallyFiniteNetwork.of_countable

theorem model_card : #Model = 𝔠 := by
  rw [show Model = Extension Cantor from rfl, Extension.cardinality]
  rw [mk_arrow, mk_bool, mk_nat, lift_id, lift_id, two_power_aleph0]

theorem model_not_knetwork : ¬SigmaLocallyFiniteKNetwork Model := by
  intro h
  have : Countable Cantor := Extension.countable_of_knetwork (X := Cantor)
  have : Countable Model := Extension.countable (X := Cantor)
  exact aleph0_lt_continuum.not_ge (model_card ▸ mk_le_aleph0_iff.mpr this)

theorem model_dimension : CountableDimensionalSpace Model := Extension.countable_dimension

end

end TopologyByExample.OrderedCantorPairs
