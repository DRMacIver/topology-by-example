/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Subdivision.Restriction
import Mathlib.Tactic.TypeStar

/-!
# Testing continuity on finite restrictions

A map out of a weak realization or out of its space of weighted flags is continuous
as soon as its restrictions to all finite full subcomplexes are continuous. Each
ordinary face inclusion factors through such a closed embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Function Set Topology

namespace Subdivision

private theorem continuous_comp_of_lift {X Y Z B : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [TopologicalSpace Z] [TopologicalSpace B]
    {i : B → X} {j : Y → X} {f : X → Z}
    (hi : IsEmbedding i) (hj : Continuous j) (hr : ∀ y, j y ∈ range i)
    (hf : Continuous (f ∘ i)) : Continuous (f ∘ j) := by
  choose k hk using hr
  have he : i ∘ k = j := funext hk
  have hc : Continuous k := hi.continuous_iff.mpr (he.symm ▸ hj)
  rw [← he]
  exact hf.comp hc

variable {V Z : Type*} [TopologicalSpace Z] {K : PreAbstractSimplicialComplex V}

/-- Test continuity on the finite full subcomplexes. -/
theorem continuous_iff_partMap {f : WeakRealization K → Z} :
    Continuous f ↔ ∀ s : Finset V, Continuous (f ∘ partMap K s) := by
  refine ⟨fun h s ↦ h.comp (isClosedEmbedding_partMap K s).continuous,
    fun h ↦ WeakRealization.continuous_iff.mpr fun s hs ↦ ?_⟩
  exact continuous_comp_of_lift (isClosedEmbedding_partMap K s).isEmbedding
    (WeakRealization.continuous_faceInclusion hs) (fun y ↦ (mem_range_partMap _ _ _).mpr
      y.property) (h s)

/-- Test continuity out of a flag space on flags using a finite set of original labels. -/
theorem continuous_iff_flagMap {f : OrderSpace K.faces → Z} :
    Continuous f ↔ ∀ s : Finset V, Continuous (f ∘ flagMap K s) := by
  refine ⟨fun h s ↦ h.comp (isClosedEmbedding_flagMap K s).continuous,
    fun h ↦ WeakRealization.continuous_iff.mpr fun t ht ↦ ?_⟩
  refine continuous_comp_of_lift (isClosedEmbedding_flagMap K (labels t)).isEmbedding
    (WeakRealization.continuous_faceInclusion ht) (fun y ↦ ?_) (h (labels t))
  exact (mem_range_flagMap _ _ _).mpr fun _ hp ↦ subset_labels (y.property hp)

end Subdivision

end TopologyByExample.PL
