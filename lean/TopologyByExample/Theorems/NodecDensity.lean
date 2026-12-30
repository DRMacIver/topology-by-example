/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecDensity.Hereditary
public import TopologyByExample.Theorems.NodecDensity.Networks
public import TopologyByExample.Theorems.NodecDensity.Selection
import TopologyByExample.Theorems.HighLeverageImplications

/-!
# The separable normal case of the nodec obstruction

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecDensity

open Cardinal CardinalCharacteristics

variable {X : Type*} [TopologicalSpace X] [NormalSpace X]

/-- Neither Hausdorffness nor even T₀ is needed to obtain a countable
network in this case. -/
theorem normal_network [SeparableSpace X] (hb : ¬ boundingNumber = ℵ₁)
    (hp : ¬ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) (hn : NodecSpace X) : CountableNetwork X := by
  have : PseudonormalSpace X := PseudonormalSpace.of_normal
  have hc := HighLeverage.not_two_pow_aleph1_eq_c_separable_normal_implies_countableExtent
    (X := X) hp
  exact (profile hb hn hc (.inr (.inl inferInstance))).1

/-- Countable tightness replaces separability when the countable
chain condition holds. -/
theorem ccc_countable [CountablyTightSpace X] [T0Space X] (hb : ¬ boundingNumber = ℵ₁)
    (hp : ¬ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) (hn : NodecSpace X)
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : Countable X := by
  have := separable hn hc
  have : PseudonormalSpace X := PseudonormalSpace.of_normal
  exact separated_countable hb hn pseudo
    (HighLeverage.not_two_pow_aleph1_eq_c_separable_normal_implies_countableExtent hp)

/-- Open homeomorphism orbits upgrade the network to a k-network. -/
theorem normal_orbits [SeparableSpace X] [OpenOrbitsSpace X] (hb : ¬ boundingNumber = ℵ₁)
    (hp : ¬ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) (hn : NodecSpace X) : CountableKNetwork X := by
  have := symmetric hn
  have := normal_network hb hp hn
  exact upgrade hn

end TopologyByExample.NodecDensity
