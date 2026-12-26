/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutPointExamples
public import TopologyByExample.Theorems.UniformConeTransfers

/-!
# Subspaces of cut-point spaces

An open or closed singleton retains that property in any subspace containing it.
This makes the specialisation order of any subspace particularly simple.
In the other direction, every T₁ space embeds as a closed subspace of a
cut-point space by two successive closed embeddings.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Subspaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Subspaces of cut-point spaces have a greatest element in each nonempty directed set. -/
theorem dSpace_of_cutPoint [CutPointSpace X] {f : Y → X} (hf : IsEmbedding f) : DSpace Y := by
  have one (y : Y) : IsOpen ({y} : Set Y) ∨ IsClosed ({y} : Set Y) := by
    have he : f ⁻¹' {f y} = {y} := by ext z; exact hf.injective.eq_iff
    rw [← he]
    exact (CutPointSpace.open_or_closed (f y)).imp
      (fun h ↦ h.preimage hf.continuous) (fun h ↦ h.preimage hf.continuous)
  have : TDSpace Y := ⟨fun y ↦
    (one y).elim IsOpen.isLocallyClosed IsClosed.isLocallyClosed⟩
  refine ⟨t0Space_of_tdSpace, fun D hD hdir ↦ ?_⟩
  have greatest : ∃ y ∈ D, ∀ z ∈ D, SpecLE z y := by
    by_cases h : ∃ y ∈ D, IsOpen ({y} : Set Y)
    · obtain ⟨y, hy, ho⟩ := h
      refine ⟨y, hy, fun z hz ↦ ?_⟩
      obtain ⟨u, -, hu, hv⟩ := hdir y hy z hz
      have he : u = y := specLE_iff_forall_isOpen.mp hu _ ho rfl
      exact he ▸ hv
    obtain ⟨y, hy⟩ := hD
    refine ⟨y, hy, fun z hz ↦ ?_⟩
    obtain ⟨u, hu, hyu, hzu⟩ := hdir y hy z hz
    have hc := (one u).resolve_left (fun ho ↦ h ⟨u, hu, ho⟩)
    have he : y = u := hc.closure_subset hyu
    exact he.symm ▸ hzu
  obtain ⟨y, hy, hmax⟩ := greatest
  exact ⟨y, ⟨hmax, fun _ bound ↦ bound y hy⟩, subset_closure hy⟩

/-- Cone the space, then attach a line at each point of the cone. -/
theorem cutPoint_ambient (Y : Type*) [TopologicalSpace Y] [T1Space Y] :
    CutPointSpace (AttachedLines (UniformCone Y)) ∧
      IsClosedEmbedding (AttachedLines.zeroSection ∘ (UniformCone.base : Y → UniformCone Y)) := by
  have : T1Space (UniformCone Y) := UniformCone.t1Space
  exact ⟨AttachedLines.cutPointSpace, AttachedLines.closedEmbedding.comp
    UniformCone.isClosedEmbedding_base⟩

end TopologyByExample.Subspaces
