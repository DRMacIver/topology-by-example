/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PlaneFixedPoint.Nonseparation
public import TopologyByExample.OpenProblems.Solutions.TreeLike.TreeCoverOfRefinement
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

/-!
# Reduction of the plane fixed-point problem to tree-like continua and invariant sets

An affirmative answer to the plane problem implies the tree-like case by nonseparation.
Conversely, a fixed-point-free map would restrict to one on any invariant tree-like
subcontinuum. Thus, in the presence of the tree-like case, the remaining question is
whether such an invariant subcontinuum must exist. Rogers's question asks for one
that is also indecomposable and contained in the boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.PlaneFixedPoint

open TreeLike OpenProblems OpenProblems.ContinuaAndDimension
open OpenProblems.Opit1GeneralContinuaAlgCp

private theorem transfer {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y]
    (e : X ≃ₜ Y) (ht : HasTreeRefinements X) : HasTreeRefinements Y := by
  apply hasTreeRefinements_of_treeCovers
  intro n W ho hc
  obtain ⟨ι, t, G, U, hu, hr⟩ := hasTreeCovers_of_hasTreeRefinements ht n
    (fun i ↦ e ⁻¹' W i) (fun i ↦ (ho i).preimage e.continuous) (by
      rw [← preimage_iUnion, hc, preimage_univ])
  refine ⟨ι, t, G, _, hu.preimage e.symm.continuous e.symm.surjective, fun j ↦ ?_⟩
  obtain ⟨i, hi⟩ := hr j
  exact ⟨i, fun y hy ↦ by simpa using (show e (e.symm y) ∈ W i from hi hy)⟩

/-- Under the tree-like fixed-point assertion, any invariant tree-like subcontinuum of a
plane set contains a fixed point of the given map. No boundary hypothesis is needed. -/
theorem fixed_of_invariant (h : PlanarTreeLikeContinuumFPP) {K : Set (ℝ × ℝ)}
    {f : K → K} (hf : Continuous f) {L : Set K} (ht : IsTreeLikeContinuum L)
    (hinv : f '' L ⊆ L) : ∃ x ∈ L, f x = x := by
  let e := (Topology.IsEmbedding.subtypeVal (p := fun x ↦ x ∈ K)).homeomorphImage L
  let Y := Subtype.val '' L
  have hnt : Nontrivial L := ht.1.1.1
  have : Nontrivial Y := e.injective.nontrivial
  have : CompactSpace L := ht.1.1.2.1
  have : ConnectedSpace L := ht.1.1.2.2.1
  have hY : IsMetricContinuum Y :=
    ⟨⟨inferInstance, e.compactSpace, e.connectedSpace_iff.mp inferInstance, inferInstance⟩,
      inferInstance⟩
  let g : L → L := fun x ↦ ⟨f x, hinv (mem_image_of_mem _ x.property)⟩
  have hg : Continuous g := (hf.comp continuous_subtypeVal).subtype_mk _
  obtain ⟨y, hy⟩ := h Y hY (transfer e ht.2) (e ∘ g ∘ e.symm)
    (e.continuous.comp (hg.comp e.symm.continuous))
  have he : g (e.symm y) = e.symm y := e.injective (hy.trans (e.apply_symm_apply y).symm)
  exact ⟨_, (e.symm y).property, congrArg Subtype.val he⟩

/-- TBE-OP-0004 is equivalent to the conjunction of TBE-OP-0055 and TBE-OP-1607. -/
theorem plane_iff_tree_and_boundary : NonseparatingPlaneContinuumFPP ↔
    PlanarTreeLikeContinuumFPP ∧ RogersBellSiekluckiTreeLikeBoundary := by
  refine ⟨fun h ↦ ⟨planarTreeLike_of_plane h, ?_⟩, ?_⟩
  · intro K hK f hf hn
    obtain ⟨x, hx⟩ := h K hK f hf
    exact (hn x hx).elim
  · rintro ⟨ht, hb⟩ K hK f hf
    by_contra! hn
    obtain ⟨L, _, _, _, _, hi, _, hl⟩ := hb K hK f hf hn
    obtain ⟨x, _, hx⟩ := fixed_of_invariant ht hf hl hi
    exact hn x hx

end TopologyByExample.PlaneFixedPoint
