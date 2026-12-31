/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofCompactTrace
public import TopologyByExample.Theorems.LindelofRadial
public import TopologyByExample.Theorems.NetworkPairs
public import TopologyByExample.Theorems.NetworkFanTests
public import TopologyByExample.Spaces.BernsteinSet
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Countable tightness without compact coherence in a pseudoradial KC space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.LindelofExtension

open TopologicalSpace CoverGames

/-- The one-point Lindelöf extension of a Bernstein set separates countable tightness
from the fan tightness hypothesis in compact coherence tests. -/
theorem bernstein :
    let Y := LindelofExtension BernsteinSet.Space
    KCSpace Y ∧ RadialMore.Pseudo Y ∧ CountableKNetwork Y ∧ CountableSubcover .compact Y ∧
      CountablyTightSpace Y ∧ ¬ CompactlyCoherentSpace Y ∧ ¬ FanTightness .fin Y := by
  let Y := LindelofExtension BernsteinSet.Space
  have : RadialMore.Pseudo BernsteinSet.Space := RadialMore.pseudo_seq
  have : CountableKNetwork BernsteinSet.Space := CountableKNetwork.of_secondCountable
  have hp : RadialMore.Pseudo Y := pseudo
  have hn : CountableKNetwork Y := kNetwork
  have : CountableNetwork Y := CountableKNetwork.network
  have : HereditarilySeparableSpace Y := CountableNetwork.hereditarilySeparable
  have : SigmaLocallyFiniteNetwork Y := SigmaLocallyFiniteNetwork.of_countable
  have hc : ¬ CompactlyCoherentSpace Y :=
    not_coherent BernsteinUncountableClosed.not_countable_bern BernsteinSet.compactSetsCountable
  exact ⟨kc_iff.mpr BernsteinSet.compactSetsCountable, hp, hn, NetworkPairs.kLindelof,
    CompactHausdorff.hereditarilySeparable_countablyTight, hc,
    fun hf ↦ hc (NetworkRadial.compactlyCoherent_of_fan hf)⟩

end TopologyByExample.LindelofExtension
