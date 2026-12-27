/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SorgenfreySubspaces
public import TopologyByExample.Theorems.TwoSidedLimits
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.PolishSpacesOrderDim
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties

/-!
# Orderability of subspaces of the Sorgenfrey line

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.SorgenfreySubspaces

open Set Topology TopologicalSpace

variable {X : Type*} [TopologicalSpace X] {f : X → SorgenfreyLine}

/-- A compatible order exists on exactly the countable subspaces. -/
theorem orderable_iff (hf : IsEmbedding f) :
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ↔ Countable X := by
  constructor
  · rintro ⟨o, ho⟩
    have h := gdeltaDiagonal_of_injective (SorgenfreyLine.continuous_toReal.comp hf.continuous)
      (SorgenfreyLine.toReal.injective.comp hf.injective) isClosed_diagonal.isGδ
    exact (metrizable_iff hf).mp (LutzerGDeltaDiagonal.metrizableSpace h)
  · intro h
    have := (metrizable_iff hf).mpr h
    have := (secondCountable_iff hf).mpr h
    exact PolishSpaces.zeroDimensional_secondCountable_t1_linearlyOrderable

theorem locallyOrderable_iff (hf : IsEmbedding f) : LocallyOrderableSpace X ↔ Countable X := by
  constructor
  · intro h
    have := lindelof hf
    have : LocallyCountableSpace X := by
      constructor
      intro x
      obtain ⟨s, hs, ho⟩ := h.out x
      exact ⟨s, hs, Set.countable_coe_iff.mp
        ((orderable_iff (hf.comp IsEmbedding.subtypeVal)).mp ho)⟩
    exact LocallyCountableSpace.countable
  · exact fun h ↦ LocallyOrderableSpace.of_orderable ((orderable_iff hf).mpr h)

theorem locallyMetrizable_iff (hf : IsEmbedding f) : LocallyMetrizableSpace X ↔ Countable X := by
  constructor
  · intro h
    have := lindelof hf
    have : LocallyCountableSpace X := by
      constructor
      intro x
      obtain ⟨s, hs, hm⟩ := h.out x
      exact ⟨s, hs, Set.countable_coe_iff.mp
        ((metrizable_iff (hf.comp IsEmbedding.subtypeVal)).mp hm)⟩
    exact LocallyCountableSpace.countable
  · intro h
    have := (metrizable_iff hf).mpr h
    exact LocallyMetrizableSpace.of_metrizable

end TopologyByExample.SorgenfreySubspaces
