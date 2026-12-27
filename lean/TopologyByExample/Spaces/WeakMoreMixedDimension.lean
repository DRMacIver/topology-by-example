/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakMoreCountableDimension
public import TopologyByExample.Spaces.WeakProductMetric
public import TopologyByExample.Theorems.ZeroDimensionalUnions

/-!
# Countable dimension of mixed weak powers

Adjoining one isolated point has no effect on countable dimension.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

variable {I G : Type} [TopologicalSpace G]

theorem factor_countable_dimensional [CountableDimensionalSpace G] :
    CountableDimensionalSpace (Factor G) := by
  obtain ⟨U, hu, hz⟩ := CountableDimensionalSpace.out (X := G)
  apply PolishSpaces.countableDimensionalSpace_of_union {star} (fun n ↦ Sum.inl '' U n)
  · refine eq_univ_of_forall fun y ↦ ?_
    rcases y with g | ⟨⟩
    · obtain ⟨n, hn⟩ := mem_iUnion.mp (hu.symm ▸ mem_univ g : g ∈ ⋃ n, U n)
      exact Or.inr (mem_iUnion.mpr ⟨n, mem_image_of_mem _ hn⟩)
    exact Or.inl rfl
  · infer_instance
  exact fun n ↦ PolishSpaces.zeroDimensionalSpace_image IsEmbedding.inl.isInducing (hz n)

theorem mixed_countable_dimensional_iff [Nonempty I] [One G] [MetrizableSpace G] {L : Set I} :
    CountableDimensionalSpace (Mixed G L) ↔ CountableDimensionalSpace G := by
  have := factor_metrizable (G := G)
  obtain ⟨i⟩ := (inferInstance : Nonempty I)
  refine ⟨fun _ ↦ ?_, fun _ ↦ countable_dimensional_iff.mpr fun _ ↦ factor_countable_dimensional⟩
  exact PolishSpaces.countableDimensionalSpace_of_isEmbedding
    ((axis_embedding (base G L) i).comp IsEmbedding.inl)

end TopologyByExample.WeakProduct.Switch
