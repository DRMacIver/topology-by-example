/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Operators.Sum
import Mathlib.Topology.LocalAtTarget

/-!
# Properties that a disjoint sum loses with one summand

Each summand of a disjoint sum `X ⊕ Y` is a clopen subspace, so a sum fails a hereditary property
as soon as one summand fails it. The global statements are the contrapositives of the `_sum_iff`
lemmas of `Operators/Sum.lean`. The local statements say that a point of a summand with no
metrizable open neighbourhood keeps none in the sum.

## Main results

* `not_regularSpace_sum_of_left`, `not_completelyRegularSpace_sum_of_left`,
  `not_firstCountableTopology_sum_of_left`, `not_secondCountableTopology_sum_of_left`,
  `not_lindelofSpace_sum_of_left` and their `_right` versions.
* `sum_inl_not_metrizableSpace`, `sum_inr_not_metrizableSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

theorem not_regularSpace_sum_of_left (h : ¬RegularSpace X) : ¬RegularSpace (X ⊕ Y) :=
  fun hs ↦ h (regularSpace_sum_iff.1 hs).1

theorem not_regularSpace_sum_of_right (h : ¬RegularSpace Y) : ¬RegularSpace (X ⊕ Y) :=
  fun hs ↦ h (regularSpace_sum_iff.1 hs).2

theorem not_completelyRegularSpace_sum_of_left (h : ¬CompletelyRegularSpace X) :
    ¬CompletelyRegularSpace (X ⊕ Y) :=
  fun hs ↦ h (completelyRegularSpace_sum_iff.1 hs).1

theorem not_completelyRegularSpace_sum_of_right (h : ¬CompletelyRegularSpace Y) :
    ¬CompletelyRegularSpace (X ⊕ Y) :=
  fun hs ↦ h (completelyRegularSpace_sum_iff.1 hs).2

theorem not_firstCountableTopology_sum_of_left (h : ¬FirstCountableTopology X) :
    ¬FirstCountableTopology (X ⊕ Y) :=
  fun hs ↦ h (firstCountableTopology_sum_iff.1 hs).1

theorem not_firstCountableTopology_sum_of_right (h : ¬FirstCountableTopology Y) :
    ¬FirstCountableTopology (X ⊕ Y) :=
  fun hs ↦ h (firstCountableTopology_sum_iff.1 hs).2

theorem not_secondCountableTopology_sum_of_left (h : ¬SecondCountableTopology X) :
    ¬SecondCountableTopology (X ⊕ Y) :=
  fun hs ↦ h (secondCountableTopology_sum_iff.1 hs).1

theorem not_secondCountableTopology_sum_of_right (h : ¬SecondCountableTopology Y) :
    ¬SecondCountableTopology (X ⊕ Y) :=
  fun hs ↦ h (secondCountableTopology_sum_iff.1 hs).2

theorem not_lindelofSpace_sum_of_left (h : ¬LindelofSpace X) : ¬LindelofSpace (X ⊕ Y) :=
  fun hs ↦ h (lindelofSpace_sum_iff.1 hs).1

theorem not_lindelofSpace_sum_of_right (h : ¬LindelofSpace Y) : ¬LindelofSpace (X ⊕ Y) :=
  fun hs ↦ h (lindelofSpace_sum_iff.1 hs).2

/-- A point of the left summand with no metrizable open neighbourhood has none in the sum. -/
theorem sum_inl_not_metrizableSpace {x : X}
    (hx : ∀ V : Set X, IsOpen V → x ∈ V → ¬MetrizableSpace V) (V : Set (X ⊕ Y))
    (hV : IsOpen V) (hxV : Sum.inl x ∈ V) : ¬MetrizableSpace V := fun _ ↦
  hx (Sum.inl ⁻¹' V) (hV.preimage continuous_inl) hxV
    ((V.restrictPreimage_isEmbedding
      (IsEmbedding.inl : IsEmbedding (Sum.inl : X → X ⊕ Y))).metrizableSpace)

/-- A point of the right summand with no metrizable open neighbourhood has none in the sum. -/
theorem sum_inr_not_metrizableSpace {y : Y}
    (hy : ∀ V : Set Y, IsOpen V → y ∈ V → ¬MetrizableSpace V) (V : Set (X ⊕ Y))
    (hV : IsOpen V) (hyV : Sum.inr y ∈ V) : ¬MetrizableSpace V := fun _ ↦
  hy (Sum.inr ⁻¹' V) (hV.preimage continuous_inr) hyV
    ((V.restrictPreimage_isEmbedding
      (IsEmbedding.inr : IsEmbedding (Sum.inr : Y → X ⊕ Y))).metrizableSpace)

end TopologyByExample
