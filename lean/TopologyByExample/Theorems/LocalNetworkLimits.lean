/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.StrongFrechetUrysohn
import TopologyByExample.Theorems.AlphaNetworkLimits
import TopologyByExample.Theorems.FrechetAlpha
import TopologyByExample.Theorems.SmallNetworkBases

/-!
# Convergence and countable k-networks on neighbourhoods

Strong Fréchet–Urysohn selection passes to subspaces, so it converts a
countable k-network on a neighbourhood to a countable base there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Strong Fréchet–Urysohn selection turns local countable k-networks into local
second countability. -/
theorem LocallyCountableKNetwork.locallySecondCountable [h : LocallyCountableKNetwork X]
    (hs : StronglyFrechetUrysohn X) : LocallySecondCountableSpace X := by
  refine h.mono fun S hk ↦ ?_
  have ht : StronglyFrechetUrysohn S := hs.inducing IsInducing.subtypeVal
  have := ht.frechet
  have := ht.alphaFour
  have : SigmaLocallyFiniteKNetwork S := SigmaLocallyFiniteKNetwork.of_countable
  have : FirstCountableTopology S := SigmaLocallyFiniteKNetwork.firstCountable
  exact CountableKNetwork.secondCountable_of_firstCountable

end TopologyByExample
