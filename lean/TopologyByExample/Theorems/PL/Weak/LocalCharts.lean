/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EuclideanCharts
public import Mathlib.Topology.Compactness.LocallyCompact
import all TopologyByExample.Theorems.EuclideanCharts
import Mathlib.Tactic.TypeStar

/-!
# Charts on embedded neighborhoods

An embedding pulls back a chart at a point whose image is interior to its range.
Charts with values in locally compact model spaces imply local compactness of the
charted space, without any countability assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LocalModels

open Set Topology Filter

variable {X Y M : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace M]

/-- An embedding preserves the local model at any point mapped to the
interior of its range. -/
theorem at_iff_of_range_mem_nhds {x : X} {f : X → Y} (hf : IsEmbedding f)
    (hr : range f ∈ 𝓝 (f x)) : At (f x) M ↔ At x M := by
  let U := f ⁻¹' interior (range f)
  have hu : IsOpen U := isOpen_interior.preimage hf.continuous
  have hx : x ∈ U := mem_interior_iff_mem_nhds.mpr hr
  have hi : IsOpenEmbedding (f ∘ (Subtype.val : U → X)) := by
    refine ⟨hf.comp hu.isOpenEmbedding_subtypeVal.isEmbedding, ?_⟩
    rw [Set.range_comp, Subtype.range_coe]
    change IsOpen (f '' (f ⁻¹' interior (range f)))
    rw [image_preimage_eq_of_subset interior_subset]
    exact isOpen_interior
  constructor
  · intro h
    exact (At.pull (x := (⟨x, hx⟩ : U)) hi h).push hu.isOpenEmbedding_subtypeVal
  · intro h
    exact (At.pull (x := (⟨x, hx⟩ : U)) hu.isOpenEmbedding_subtypeVal h).push hi

/-- Restrict an ambient chart along an embedding whose range contains a neighborhood
of the image of the point. -/
theorem At.pull_of_range_mem_nhds {x : X} {f : X → Y} (hf : IsEmbedding f)
    (hr : range f ∈ 𝓝 (f x)) (h : At (f x) M) : At x M :=
  (at_iff_of_range_mem_nhds hf hr).mp h

/-- A space admitting charts into a locally compact model at every point is locally compact.
In particular Euclidean charts suffice, without a second countability assumption. -/
theorem locallyCompactSpace_of_at [LocallyCompactSpace M] (h : ∀ x : X, At x M) :
    LocallyCompactSpace X := by
  refine ⟨fun x U hU ↦ ?_⟩
  obtain ⟨e, hx⟩ := h x
  have hn : e.target ∩ e.symm ⁻¹' U ∈ 𝓝 (e x) :=
    inter_mem (e.open_target.mem_nhds (e.map_source hx)) (e.tendsto_symm hx hU)
  obtain ⟨C, hc, hs, hk⟩ := local_compact_nhds hn
  refine ⟨e.symm '' C, ?_, ?_, ?_⟩
  · rw [← e.symm_map_nhds_eq hx]
    exact image_mem_map hc
  · exact image_subset_iff.mpr fun _ hy ↦ (hs hy).2
  · exact hk.image_of_continuousOn (e.continuousOn_symm.mono fun _ hy ↦ (hs hy).1)

end TopologyByExample.LocalModels
