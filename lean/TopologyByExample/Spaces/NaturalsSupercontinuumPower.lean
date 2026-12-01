/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.NaturalsPowerMetacompact
public import TopologyByExample.Theorems.CardinalityBounds

/-!
# The power of the discrete naturals indexed by the power set of the interval

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
open Set Cardinal Topology TopologicalSpace
namespace TopologyByExample

/-- The product of two-to-continuum discrete copies of the naturals. -/
abbrev NaturalsSupercontinuumPower := Set unitInterval → ℕ

namespace NaturalsSupercontinuumPower

/-- The singleton map includes the continuum index set in the larger index set. -/
def singletonEmbedding : unitInterval ↪ Set unitInterval :=
  ⟨fun a ↦ {a}, fun _ _ h ↦ Set.singleton_injective h⟩

/-- The smaller natural-number power is a closed subspace. -/
theorem exists_isClosedEmbedding :
    ∃ s : NaturalsContinuumPower → NaturalsSupercontinuumPower, IsClosedEmbedding s :=
  DiscreteNaturalsPower.exists_isClosedEmbedding singletonEmbedding

/-- The larger power is not normal. -/
theorem not_normalSpace : ¬NormalSpace NaturalsSupercontinuumPower := by
  intro h
  obtain ⟨s, hs⟩ := exists_isClosedEmbedding
  exact NaturalsContinuumPower.not_normalSpace hs.normalSpace

/-- The larger power is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology NaturalsSupercontinuumPower := by
  intro h
  obtain ⟨s, hs⟩ := exists_isClosedEmbedding
  exact NaturalsContinuumPower.not_firstCountableTopology hs.isEmbedding.firstCountableTopology

/-- Its cardinality is two to the power two to continuum. -/
theorem cardinality : #NaturalsSupercontinuumPower = (2 : Cardinal) ^ ((2 : Cardinal) ^ 𝔠) := by
  change #(Set unitInterval → ℕ) = _
  simp only [mk_arrow, lift_uzero, mk_nat, mk_set, mk_unitInterval]
  apply le_antisymm
  · calc
      ℵ₀ ^ ((2 : Cardinal) ^ 𝔠) ≤ 𝔠 ^ ((2 : Cardinal) ^ 𝔠) :=
        power_le_power_right aleph0_le_continuum
      _ = ((2 : Cardinal) ^ ℵ₀) ^ ((2 : Cardinal) ^ 𝔠) := by rw [two_power_aleph0]
      _ = (2 : Cardinal) ^ ((2 : Cardinal) ^ 𝔠) := by
        rw [← power_mul, mul_eq_right (aleph0_le_continuum.trans (cantor 𝔠).le)
          (aleph0_le_continuum.trans (cantor 𝔠).le) aleph0_ne_zero]
  · exact power_le_power_right (natCast_le_aleph0 (n := 2))

/-- The power exceeds the upper chart cardinal bound. -/
theorem not_cardinalityAtMostTwoToContinuum :
    ¬CardinalityAtMostTwoToContinuum NaturalsSupercontinuumPower := by
  change ¬#NaturalsSupercontinuumPower ≤ (2 : Cardinal) ^ 𝔠
  rw [cardinality]
  exact (cantor ((2 : Cardinal) ^ 𝔠)).not_ge

/-- The index set contains omega one, so countable metacompactness fails. -/
theorem not_countablyMetacompactSpace :
    ¬CountablyMetacompactSpace NaturalsSupercontinuumPower := by
  have hΩ : #OmegaOne = aleph 1 := by
    change #((Ordinal.omega 1 : Ordinal.{0}).ToType) = _
    rw [mk_toType, Ordinal.card_omega]
  have hle : #OmegaOne ≤ #(Set unitInterval) := by
    rw [hΩ, mk_set, mk_unitInterval]
    exact aleph_one_le_continuum.trans (cantor 𝔠).le
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hle
  exact NaturalsPowerMetacompact.not_countablyMetacompactSpace_of_embedding e

/-- The product is Hausdorff. -/
theorem t2Space : T2Space NaturalsSupercontinuumPower := inferInstance

/-- Finite-coordinate cylinders form a clopen basis. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace NaturalsSupercontinuumPower := inferInstance

/-- The product is a Baire space. -/
theorem baireSpace : BaireSpace NaturalsSupercontinuumPower := DiscreteNaturalsPower.baireSpace

/-- The product satisfies the countable chain condition. -/
theorem countableChainCondition : ∀ S : Set (Set NaturalsSupercontinuumPower),
    (∀ U ∈ S, IsOpen U ∧ U.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  DiscreteNaturalsPower.countableChainCondition

private theorem index_infinite : Infinite (Set unitInterval) :=
  Cardinal.aleph0_le_mk_iff.mp (by
    rw [mk_set, mk_unitInterval]
    exact aleph0_le_continuum.trans (cantor 𝔠).le)

/-- No point of the product is isolated. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint NaturalsSupercontinuumPower := by
  let := index_infinite
  intro h
  exact DiscreteNaturalsPower.no_isolated_point h.exists_isOpen_singleton

/-- The product contains a convergent sequence that is not eventually constant. -/
theorem not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace NaturalsSupercontinuumPower := by
  let := index_infinite
  exact DiscreteNaturalsPower.not_sequentiallyDiscreteSpace

/-- No compact set contains a neighbourhood. -/
theorem not_weaklyLocallyCompactSpace :
    ¬WeaklyLocallyCompactSpace NaturalsSupercontinuumPower := by
  let := index_infinite
  exact DiscreteNaturalsPower.not_weaklyLocallyCompactSpace

/-- A coordinate projection is an unbounded continuous real-valued function. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace NaturalsSupercontinuumPower :=
  DiscreteNaturalsPower.not_pseudocompactSpace

end NaturalsSupercontinuumPower
end TopologyByExample
