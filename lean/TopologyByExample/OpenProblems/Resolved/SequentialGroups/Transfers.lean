/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Sequences
public import TopologyByExample.OpenProblems.Definitions
import Mathlib.Topology.Maps.Basic

/-!
# Open images and closed subspaces of spaces of sequential order at most two

Project a double sequence through a continuous open map or lift it
to a closed subspace, which contains all intermediate limits.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology Filter TopologicalSpace Function

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

namespace OrderTwo

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

private theorem two_subset (S : Set X) : seqClosure (seqClosure S) ⊆ closure S :=
  seqClosure_subset_closure.trans (closure_minimal seqClosure_subset_closure isClosed_closure)

/-- A continuous open surjection preserves the bound on sequential order. -/
theorem open_image (hs : HasFiniteSequentialOrderLe X 2) (hc : Continuous f)
    (ho : IsOpenMap f) (hf : Surjective f) : HasFiniteSequentialOrderLe Y 2 := by
  intro S
  refine Subset.antisymm (two_subset S) fun y hy ↦ ?_
  obtain ⟨x, rfl⟩ := hf y
  have hx : x ∈ closure (f ⁻¹' S) := ho.preimage_closure_subset_closure_preimage hy
  have he : seqClosure (seqClosure (f ⁻¹' S)) = closure (f ⁻¹' S) := hs _
  obtain ⟨u, hu, ht⟩ := he.symm ▸ hx
  refine ⟨f ∘ u, fun i ↦ ?_, (hc.tendsto _).comp ht⟩
  obtain ⟨v, hv, hl⟩ := hu i
  exact ⟨f ∘ v, hv, (hc.tendsto _).comp hl⟩

/-- A closed subspace inherits the bound on sequential order. -/
theorem closed_subspace (hs : HasFiniteSequentialOrderLe Y 2) (hf : IsClosedEmbedding f) :
    HasFiniteSequentialOrderLe X 2 := by
  intro S
  refine Subset.antisymm (two_subset S) fun x hx ↦ ?_
  have hx' : f x ∈ closure (f '' S) := by
    rw [hf.isInducing.closure_eq_preimage_closure_image] at hx
    exact hx
  have he : seqClosure (seqClosure (f '' S)) = closure (f '' S) := hs _
  obtain ⟨u, hu, ht⟩ := he.symm ▸ hx'
  have hu' (n) : u n ∈ range f := closure_minimal (image_subset_range f S) hf.isClosed_range
    (seqClosure_subset_closure (hu n))
  choose v hv using hu'
  refine ⟨v, fun i ↦ ?_, hf.isInducing.tendsto_nhds_iff.mpr ?_⟩
  · obtain ⟨a, ha, hl⟩ := hu i
    choose b hb he' using ha
    refine ⟨b, hb, hf.isInducing.tendsto_nhds_iff.mpr ?_⟩
    simpa only [comp_def, he', hv] using hl
  · simpa only [comp_def, hv] using ht

end OrderTwo

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
