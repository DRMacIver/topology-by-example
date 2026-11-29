/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.MetricSpace.Gluing
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Countability properties, metrizability and the Hausdorff property of a disjoint sum

For each of first countability, second countability, separability, the Lindelöf property,
metrizability and the Hausdorff property, the binary disjoint sum `X ⊕ Y` has the property if and
only if both `X` and `Y` have it.

Mathlib already has the instances for second countability, separability, the Lindelöf property
and the Hausdorff property of `X ⊕ Y`, and the full equivalence for separability
(`TopologicalSpace.separableSpace_sum_iff`). This file adds the instances for first countability
and metrizability, and the equivalences for the other five properties.

## Main statements

* `TopologyByExample.firstCountableTopology_sum_iff`
* `TopologyByExample.secondCountableTopology_sum_iff`
* `TopologyByExample.lindelofSpace_sum_iff`
* `TopologyByExample.metrizableSpace_sum_iff`
* `TopologyByExample.t2Space_sum_iff`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Topology TopologicalSpace

namespace TopologyByExample

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- The disjoint sum of two first-countable spaces is first countable. -/
instance [FirstCountableTopology X] [FirstCountableTopology Y] :
    FirstCountableTopology (X ⊕ Y) where
  nhds_generated_countable
    | .inl x => by rw [nhds_inl]; infer_instance
    | .inr y => by rw [nhds_inr]; infer_instance

/-- The disjoint sum of two metrizable spaces is metrizable. -/
instance [MetrizableSpace X] [MetrizableSpace Y] : MetrizableSpace (X ⊕ Y) :=
  let := metrizableSpaceMetric X
  let := metrizableSpaceMetric Y
  let := Metric.metricSpaceSum (X := X) (Y := Y)
  inferInstance

/-- A disjoint sum is first countable if and only if both summands are. -/
theorem firstCountableTopology_sum_iff :
    FirstCountableTopology (X ⊕ Y) ↔ FirstCountableTopology X ∧ FirstCountableTopology Y :=
  ⟨fun _ ↦ ⟨(IsEmbedding.inl (Y := Y)).firstCountableTopology,
    (IsEmbedding.inr (X := X)).firstCountableTopology⟩, fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A disjoint sum is second countable if and only if both summands are. -/
theorem secondCountableTopology_sum_iff :
    SecondCountableTopology (X ⊕ Y) ↔ SecondCountableTopology X ∧ SecondCountableTopology Y :=
  ⟨fun _ ↦ ⟨(IsEmbedding.inl (Y := Y)).isInducing.secondCountableTopology,
    (IsEmbedding.inr (X := X)).isInducing.secondCountableTopology⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A disjoint sum is Lindelöf if and only if both summands are. -/
theorem lindelofSpace_sum_iff :
    LindelofSpace (X ⊕ Y) ↔ LindelofSpace X ∧ LindelofSpace Y :=
  ⟨fun _ ↦ ⟨(IsClosedEmbedding.inl (Y := Y)).LindelofSpace,
    (IsClosedEmbedding.inr (X := X)).LindelofSpace⟩, fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A disjoint sum is metrizable if and only if both summands are. -/
theorem metrizableSpace_sum_iff :
    MetrizableSpace (X ⊕ Y) ↔ MetrizableSpace X ∧ MetrizableSpace Y :=
  ⟨fun _ ↦ ⟨(IsEmbedding.inl (Y := Y)).metrizableSpace,
    (IsEmbedding.inr (X := X)).metrizableSpace⟩, fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A disjoint sum is Hausdorff if and only if both summands are. -/
theorem t2Space_sum_iff : T2Space (X ⊕ Y) ↔ T2Space X ∧ T2Space Y :=
  ⟨fun _ ↦ ⟨(IsEmbedding.inl (Y := Y)).t2Space, (IsEmbedding.inr (X := X)).t2Space⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

end TopologyByExample
