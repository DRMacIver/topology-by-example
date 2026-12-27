/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GateParameterObstruction
public import TopologyByExample.Theorems.ProperSecondCountable
public import TopologyByExample.Theorems.HaverSums
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Dimension obstructions to proper maps out of countable powers

The range of every proper map from the product of rays is second countable
and metrizable, so it fails Haver's property C. Consequently no proper
map from this product can have countable-dimensional or finite-dimensional
target, even without a separation assumption. The same holds for any
neighbourhood in the countable power of the real line.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open scoped NNReal

namespace TopologyByExample.Gate

variable {Y : Type*} [TopologicalSpace Y]

/-- Every proper image of the product of rays fails Haver's property C. -/
theorem range_not_propertyC {p : Parameters → Y} (hp : IsProperMap p) :
    ¬ HasPropertyC (range p) := by
  have h := proper_rangeFactorization hp
  have : MetrizableSpace (range p) :=
    metrizable_of_proper_surjective h rangeFactorization_surjective
  let _ := metrizableSpaceMetric (range p)
  exact fun hc ↦ not_proper_to_propertyC hc _ h

/-- Every proper image of the product of rays fails to be countable-dimensional. -/
theorem range_not_countableDimensional {p : Parameters → Y} (hp : IsProperMap p) :
    ¬ CountableDimensionalSpace (range p) := by
  have h := proper_rangeFactorization hp
  have : MetrizableSpace (range p) :=
    metrizable_of_proper_surjective h rangeFactorization_surjective
  have : SecondCountableTopology (range p) :=
    secondCountable_of_proper_surjective h rangeFactorization_surjective
  let _ := metrizableSpaceMetric (range p)
  intro hd
  exact range_not_propertyC hp HasPropertyC.of_countableDimensional

/-- Every proper image of the product of rays has infinite covering dimension. -/
theorem range_not_finiteDimensional {p : Parameters → Y} (hp : IsProperMap p) :
    ¬ FiniteDimensionalSpace (range p) := by
  have h := proper_rangeFactorization hp
  have : MetrizableSpace (range p) :=
    metrizable_of_proper_surjective h rangeFactorization_surjective
  have : SecondCountableTopology (range p) :=
    secondCountable_of_proper_surjective h rangeFactorization_surjective
  let _ := metrizableSpaceMetric (range p)
  intro hd
  exact range_not_propertyC hp HasPropertyC.of_finiteDimensional

/-- No map from the product of rays to a countable-dimensional space is proper. -/
theorem not_proper_to_countableDimensional [CountableDimensionalSpace Y]
    (p : Parameters → Y) : ¬ IsProperMap p := fun hp ↦
  range_not_countableDimensional hp
    (PolishSpaces.countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal)

/-- No map from the product of rays to a finite-dimensional space is proper. -/
theorem not_proper_to_finiteDimensional [FiniteDimensionalSpace Y]
    (p : Parameters → Y) : ¬ IsProperMap p := fun hp ↦
  range_not_finiteDimensional hp
    (PolishSpaces.finiteDimensionalSpace_of_isClosedEmbedding
      hp.isClosed_range.isClosedEmbedding_subtypeVal)

/-- No neighbourhood in the countable power of the line admits a proper
map to a countable-dimensional space. -/
theorem not_proper_real_power_nhds_to_countableDimensional [CountableDimensionalSpace Y]
    {a : ℕ → ℝ} {U : Set (ℕ → ℝ)} (hu : U ∈ 𝓝 a) (p : U → Y) : ¬ IsProperMap p := by
  obtain ⟨f, hf⟩ := proper_into_real_power_nhds hu
  exact fun hp ↦ not_proper_to_countableDimensional _ (hp.comp hf)

/-- No neighbourhood in the countable power of the line admits a proper
map to a finite-dimensional space. -/
theorem not_proper_real_power_nhds_to_finiteDimensional [FiniteDimensionalSpace Y]
    {a : ℕ → ℝ} {U : Set (ℕ → ℝ)} (hu : U ∈ 𝓝 a) (p : U → Y) : ¬ IsProperMap p := by
  obtain ⟨f, hf⟩ := proper_into_real_power_nhds hu
  exact fun hp ↦ not_proper_to_finiteDimensional _ (hp.comp hf)

end TopologyByExample.Gate
