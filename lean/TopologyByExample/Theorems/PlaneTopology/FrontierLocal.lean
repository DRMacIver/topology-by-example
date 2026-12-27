/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierBasic
import TauCetiPlane.Topology.ConnectedComponents

/-!
# Local connectedness by pieces

Local connectedness can be checked on an open cover, or on a finite
closed cover. In a locally connected ambient space, the frontier of a
closed locally connected set is covered by the frontiers of its connected
components, each relatively open in that frontier. These facts allow
componentwise versions of planar boundary theorems.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {A B S : Set X}

/-- A subspace is locally connected if every point has a locally connected
neighbourhood in the subspace. -/
theorem locallyConnectedSpace_of_local_subsets
    (h : ∀ x ∈ S, ∃ C ⊆ S, LocallyConnectedSpace C ∧ ∃ V ∈ 𝓝 x, V ∩ S ⊆ C) :
    LocallyConnectedSpace S := by
  rw [locallyConnectedSpace_iff_ambient_nhds]
  intro x hx U hU
  obtain ⟨C, hC, hl, V, hv, hsub⟩ := h x hx
  obtain ⟨W, hw, T, ht, hwt, hc⟩ := (locallyConnectedSpace_iff_ambient_nhds C).mp hl
    x (hsub ⟨mem_of_mem_nhds hv, hx⟩) U hU
  exact ⟨V ∩ W, Filter.inter_mem hv hw, T, ht.trans (inter_subset_inter_left _ hC),
    fun _ hy ↦ hwt ⟨hy.1.2, hsub ⟨hy.1.1, hy.2⟩⟩, hc⟩

/-- A union of two closed locally connected subspaces is locally connected. -/
theorem locallyConnectedSpace_union_of_isClosed (ha : IsClosed A) (hb : IsClosed B)
    [LocallyConnectedSpace A] [LocallyConnectedSpace B] : LocallyConnectedSpace ↥(A ∪ B) := by
  rw [locallyConnectedSpace_iff_ambient_nhds]
  intro x hx U hU
  have piece (C : Set X) (hclosed : IsClosed C) [LocallyConnectedSpace C] (hC : C ⊆ A ∪ B) :
      ∃ V ∈ 𝓝 x, ∃ T ⊆ (A ∪ B) ∩ U, V ∩ C ⊆ T ∧ IsPreconnected T ∧ x ∈ T := by
    by_cases h : x ∈ C
    · obtain ⟨V, hv, T, ht, hvt, hc⟩ := (locallyConnectedSpace_iff_ambient_nhds C).mp
        inferInstance x h U hU
      exact ⟨V, hv, T, ht.trans (inter_subset_inter_left _ hC), hvt, hc,
        hvt ⟨mem_of_mem_nhds hv, h⟩⟩
    · exact ⟨Cᶜ, hclosed.isOpen_compl.mem_nhds h, {x},
        singleton_subset_iff.mpr ⟨hx, mem_of_mem_nhds hU⟩, fun _ hy ↦ (hy.1 hy.2).elim,
        isPreconnected_singleton, mem_singleton _⟩
  obtain ⟨V, hv, P, hp, hvp, hpc, hxp⟩ := piece A ha subset_union_left
  obtain ⟨W, hw, Q, hq, hwq, hqc, hxq⟩ := piece B hb subset_union_right
  exact ⟨V ∩ W, Filter.inter_mem hv hw, P ∪ Q, union_subset hp hq, fun _ hy ↦
    hy.2.imp (fun h ↦ hvp ⟨hy.1.1, h⟩) (fun h ↦ hwq ⟨hy.1.2, h⟩),
    hpc.union x hxp hxq hqc⟩

/-- Local connectedness passes to finite unions of closed subspaces. -/
theorem locallyConnectedSpace_sUnion_of_finite_isClosed {𝒞 : Set (Set X)}
    (hf : 𝒞.Finite) (hc : ∀ C ∈ 𝒞, IsClosed C) (hl : ∀ C ∈ 𝒞, LocallyConnectedSpace C) :
    LocallyConnectedSpace ↥(⋃₀ 𝒞) := by
  induction 𝒞, hf using Set.Finite.induction_on with
  | empty =>
    rw [sUnion_empty, locallyConnectedSpace_iff_ambient_nhds]
    exact fun _ h ↦ h.elim
  | @insert C D _ hD ih =>
    have hcl := fun T h ↦ hc T (mem_insert_of_mem C h)
    have hdl := ih hcl (fun T h ↦ hl T (mem_insert_of_mem C h))
    have hclc := hl C (mem_insert _ _)
    rw [sUnion_insert]
    exact locallyConnectedSpace_union_of_isClosed (hc C (mem_insert _ _))
      (hD.isClosed_sUnion hcl)

/-- Connected components of a locally connected subspace are relatively open. -/
theorem isOpen_preimage_connectedComponentIn_of_mem [LocallyConnectedSpace S] {x : X}
    (hx : x ∈ S) : IsOpen ((Subtype.val : S → X) ⁻¹' connectedComponentIn S x) := by
  rw [connectedComponentIn_eq_image hx, preimage_image_eq _ Subtype.val_injective]
  exact isOpen_connectedComponent

/-- A connected component of a locally connected subspace is locally connected. -/
theorem locallyConnectedSpace_connectedComponentIn_of_mem [LocallyConnectedSpace S] {x : X}
    (hx : x ∈ S) : LocallyConnectedSpace (connectedComponentIn S x) :=
  (IsOpenEmbedding.inclusion (connectedComponentIn_subset _ _)
    (isOpen_preimage_connectedComponentIn_of_mem hx)).locallyConnectedSpace

variable [LocallyConnectedSpace X]

/-- The frontier of any component of a closed set is exactly its part of
the frontier of the whole set. -/
theorem frontier_connectedComponentIn_eq_inter_frontier (hs : IsClosed S) (x : X) :
    frontier (connectedComponentIn S x) = connectedComponentIn S x ∩ frontier S := by
  refine Subset.antisymm (fun _ h ↦ ?_) (fun _ h ↦ ?_)
  · exact ⟨hs.connectedComponentIn.frontier_subset h,
      closure_mono (connectedComponentIn_subset _ _) h.1,
      TauCeti.frontier_connectedComponentIn_subset_compl_interior x h⟩
  · exact ⟨subset_closure h.1, fun hi ↦ h.2.2
      (interior_mono (connectedComponentIn_subset _ _) hi)⟩

/-- For a locally connected closed set, local connectedness of its frontier
may be established separately for each component. -/
theorem locallyConnectedSpace_frontier_of_forall_components (hs : IsClosed S)
    [LocallyConnectedSpace S]
    (h : ∀ x ∈ S, LocallyConnectedSpace (frontier (connectedComponentIn S x))) :
    LocallyConnectedSpace (frontier S) := by
  apply locallyConnectedSpace_of_local_subsets
  intro x hx
  have hxs := hs.frontier_subset hx
  have hnear := (isOpen_preimage_connectedComponentIn_of_mem hxs).mem_nhds
    (x := ⟨x, hxs⟩) (mem_connectedComponentIn hxs)
  rw [nhds_subtype, Filter.mem_comap] at hnear
  obtain ⟨V, hv, hsub⟩ := hnear
  refine ⟨_, (frontier_connectedComponentIn_eq_inter_frontier hs x).le.trans inter_subset_right,
    h x hxs, V, hv, ?_⟩
  rw [frontier_connectedComponentIn_eq_inter_frontier hs]
  exact fun y hy ↦ ⟨@hsub ⟨y, hs.frontier_subset hy.2⟩ hy.1, hy.2⟩

end TopologyByExample
