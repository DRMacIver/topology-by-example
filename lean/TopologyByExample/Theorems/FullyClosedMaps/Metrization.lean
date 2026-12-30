/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FullyClosedMaps.Components
import TopologyByExample.Cardinals.StandardQualitative
import Mathlib.Topology.Metrizable.Urysohn

/-!
# A metrization consequence of open colouring

On a compact locally connected Hausdorff space of countable spread,
a fully closed map to a second countable Hausdorff space with metrizable
fibres gives a countable network under the open colouring axiom at ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FullyClosedMaps

/-- The metrizability obstruction for fully closed resolutions. -/
theorem secondCountable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [T2Space X] [LocallyConnectedSpace X] [CountableSpread X]
    [T2Space Y] [SecondCountableTopology Y] (h : SetTheory.OCAAleph1)
    {f : X → Y} (hc : Continuous f) (hf : FullyClosed f)
    (hm : ∀ y : Y, MetrizableSpace (f ⁻¹' {y})) : SecondCountableTopology X := by
  have hclosed := hc.isClosedMap
  have hs := countable_large h hc hclosed hf
  have hn (y) (_ : y ∈ largeFibres f) : CountableNetwork (f ⁻¹' {y}) := by
    have := hm y
    have : CompactSpace (f ⁻¹' {y}) :=
      isCompact_iff_compactSpace.mp (isClosed_singleton.preimage hc).isCompact
    exact ⟨_, countable_countableBasis _, (IsKNetwork.of_basis (isBasis_countableBasis _)).network⟩
  have := network hc hclosed hs hn
  exact Cardinals.Standard.secondCountable_of_compact

end TopologyByExample.FullyClosedMaps
