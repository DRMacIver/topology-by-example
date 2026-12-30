/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Reading closure in a chart

A map into an auxiliary space need only recover the chart coordinates
near the image of a point in order to detect closure there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

variable {X M N : Type*} [TopologicalSpace X] [TopologicalSpace M] [TopologicalSpace N]
  {D A : Set X} {x : X} {q : X → N}

/-- Transfer a closure test in coordinates back to the chart. -/
theorem transfer (hq : IsEmbedding (q ∘ (Subtype.val : D → X))) (hx : x ∈ D)
    (ha : A ⊆ D) (hc : q x ∈ closure (q '' A)) : x ∈ closure A := by
  let S : Set D := Subtype.val ⁻¹' A
  have hs : Subtype.val '' S = A := image_preimage_eq_of_subset (by rwa [Subtype.range_val])
  have hm : (⟨x, hx⟩ : D) ∈ closure S := by
    rw [hq.closure_eq_preimage_closure_image, image_comp, hs]
    exact hc
  rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image, hs] at hm
  exact hm

/-- Read a chart through a map with a coordinate inverse on an open set. -/
theorem recover (hq : IsEmbedding (q ∘ (Subtype.val : D → X))) {f : X → M}
    {g : M → N} {V : Set M} (hv : IsOpen V)
    (he : ∀ y, f y ∈ V → y ∈ D ∧ g (f y) = q y)
    (hx : f x ∈ V) (hg : ContinuousAt g (f x))
    (hc : f x ∈ closure (f '' A)) : x ∈ closure A := by
  have hm : MapsTo g (V ∩ f '' A) (q '' (D ∩ A)) := by
    rintro _ ⟨hy, y, ha, rfl⟩
    exact ⟨y, ⟨(he y hy).1, ha⟩, (he y hy).2.symm⟩
  have h := hg.continuousWithinAt.mem_closure (hv.inter_closure ⟨hx, hc⟩) hm
  rw [(he x hx).2] at h
  exact closure_mono inter_subset_right (transfer hq (he x hx).1 inter_subset_left h)

end TopologyByExample.ChartDiagonal
