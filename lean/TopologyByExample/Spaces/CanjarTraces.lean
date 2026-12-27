/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteProperties
public import Mathlib.Topology.Baire.BaireMeasurable
public import Mathlib.Topology.Baire.Lemmas

/-!
# Two disjoint dense Baire subspaces

A residual set meets each dense Baire subspace in a dense set. Two
disjoint dense Baire subspaces therefore obstruct the property of
Baire and the presence of dense Čech-complete subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [BaireSpace X]
  {e f : X → Y}

/-- Every residual set meets a dense Baire subspace densely. -/
theorem residual_trace (he : IsDenseEmbedding e) {A : Set Y} (ha : A ∈ residual Y) :
    Dense (A ∩ range e) := by
  have ht : Tendsto e (residual X) (residual Y) := by
    apply le_countableGenerate_iff_of_countableInterFilter.mpr
    rintro U ⟨hu, hd⟩
    apply residual_of_dense_open (hu.preimage he.isEmbedding.continuous)
    apply he.dense_image.mp
    exact (hd.mono (he.isDenseInducing.dense.subset_closure_image_preimage_of_isOpen hu)).of_closure
  have hs : e ⁻¹' A ∈ residual X := ht ha
  rw [← image_preimage_eq_inter_range]
  exact he.dense_image.mpr (dense_of_mem_residual hs)

/-- Neither dense copy can agree with an open set modulo a meagre set. -/
theorem no_baire_property [Nonempty Y] (he : IsDenseEmbedding e) (hf : IsDenseEmbedding f)
    (hd : Disjoint (range e) (range f)) : ¬ BaireMeasurableSet (range e) := by
  intro h
  obtain ⟨U, hu, hh⟩ := h.residualEq_isOpen
  let A := {y | y ∈ range e ↔ y ∈ U}
  have ha : A ∈ residual Y := hh.mono fun _ heq ↦ heq
  obtain ⟨x, hx, hx'⟩ := (residual_trace he ha).nonempty
  obtain ⟨y, hy, hy', hf'⟩ :=
    (residual_trace hf ha).inter_open_nonempty U hu ⟨x, hx.mp hx'⟩
  exact disjoint_left.mp hd (hy'.mpr hy) hf'

/-- Neither dense copy can have a dense Čech-complete subspace. -/
theorem no_dense_complete [T2Space Y] [Nonempty Y]
    (he : IsDenseEmbedding e) (hf : IsDenseEmbedding f) (hd : Disjoint (range e) (range f))
    {D : Set X} (hD : Dense D) : ¬ CechCompleteSpace D := by
  intro h
  let g := e ∘ (Subtype.val : D → X)
  have hg : IsDenseEmbedding g :=
    ⟨⟨he.isEmbedding.isInducing.comp IsInducing.subtypeVal,
      he.isDenseInducing.dense.comp hD.denseRange_subtypeVal he.isEmbedding.continuous⟩,
      he.injective.comp Subtype.val_injective⟩
  have hr := residual_of_dense_Gδ (CechCompleteSpace.isGδ_range hg) hg.isDenseInducing.dense
  obtain ⟨_, ⟨x, rfl⟩, hx⟩ := (residual_trace hf hr).nonempty
  exact disjoint_left.mp hd (mem_range_self x.val) hx

end TopologyByExample.Canjar
