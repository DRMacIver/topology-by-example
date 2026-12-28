/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakMoreExtraSlot
public import TopologyByExample.Spaces.WeakMoreMixedDimension

/-!
# The finite-power criterion for weak infinite-dimensionality

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

variable {I G : Type} [One G] [TopologicalSpace G] [MetrizableSpace G] [SeparableSpace G]
  [Nontrivial G] {L : Set I}

theorem weak_dimension_of_finite_powers
    (h : ∀ n : ℕ, WeaklyInfiniteDimensionalSpace (Fin n → G)) :
    WeaklyInfiniteDimensionalSpace (Mixed G L) := by
  have := factor_metrizable (G := G)
  let := metrizableSpaceMetric G
  have : SecondCountableTopology G := by infer_instance
  apply weak_dimension_iff.mpr
  intro Q hq
  have := hq.to_subtype
  exact weak_factor_power h Q

theorem mixed_weak_dimension_iff [Infinite I] :
    WeaklyInfiniteDimensionalSpace (Mixed G L) ↔
      ∀ n : ℕ, WeaklyInfiniteDimensionalSpace (Fin n → G) := by
  refine ⟨fun h n ↦ ?_, weak_dimension_of_finite_powers⟩
  have := factor_metrizable (G := G)
  let := metrizableSpaceMetric G
  have : SecondCountableTopology G := by infer_instance
  let e : Fin n ↪ I := (⟨Fin.val, Fin.val_injective⟩ : Fin n ↪ ℕ).trans (Infinite.natEmbedding I)
  have : WeaklyInfiniteDimensionalSpace (Fin n → Factor G) :=
    Dimension.restricted_face (weak_dimension_iff.mp h) e.injective
  exact PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding
    (IsClosedEmbedding.piMap fun _ : Fin n ↦
      (IsClosedEmbedding.inl : IsClosedEmbedding (Sum.inl : G → Factor G)))

theorem weak_of_countable_dimension [CountableDimensionalSpace G] :
    WeaklyInfiniteDimensionalSpace (Mixed G L) := by
  apply weak_dimension_of_finite_powers
  intro n
  let := metrizableSpaceMetric G
  have : SecondCountableTopology G := by infer_instance
  have : CountableDimensionalSpace (Fin n → G) :=
    Dimension.finite_product (Y := fun _ : Fin n ↦ G) fun _ ↦ inferInstance
  exact PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

end TopologyByExample.WeakProduct.Switch
