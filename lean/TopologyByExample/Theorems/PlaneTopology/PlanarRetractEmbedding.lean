/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Local contractibility from embedded neighbourhoods

The image of an embedding need only contain a neighbourhood of the
point. Open contractible sets in the source which lie over the interior
of the image are also open and contractible in the target.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Set Topology

namespace TopologyByExample.LocalHomotopy

universe v

/-- Open contractible neighbourhood bases can be checked on embedded
neighbourhoods, even when those embeddings are closed. -/
theorem localContractible_of_embeddings {X : Type*} [TopologicalSpace X]
    (h : ∀ x : X, ∃ (Y : Type v) (_ : TopologicalSpace Y) (e : Y → X),
      IsEmbedding e ∧ range e ∈ 𝓝 x ∧ LocalContractible Y) :
    LocalContractible X := by
  intro x U hu
  obtain ⟨Y, _, e, he, hr, hl⟩ := h x
  obtain ⟨B, hb, hbo, hx⟩ := mem_nhds_iff.mp (inter_mem hu hr)
  obtain ⟨y, rfl⟩ := (hb hx).2
  obtain ⟨V, hv, hvo, hsub, hc⟩ :=
    hl y _ ((hbo.preimage he.continuous).mem_nhds (show y ∈ e ⁻¹' B from hx))
  have hvb : e '' V ⊆ B := image_subset_iff.mpr hsub
  obtain ⟨A, ha, hav⟩ := he.isInducing.isOpen_iff.mp hvo
  have him : e '' V = A ∩ B := by
    refine Subset.antisymm (subset_inter (image_subset_iff.mpr hav.ge) hvb) ?_
    intro z hz
    obtain ⟨w, rfl⟩ := (hb hz.2).2
    exact ⟨w, hav.le hz.1, rfl⟩
  have hop : IsOpen (e '' V) := him.symm ▸ ha.inter hbo
  exact ⟨_, hop.mem_nhds (mem_image_of_mem _ (mem_of_mem_nhds hv)), hop,
    hvb.trans (hb.trans inter_subset_left), (he.homeomorphImage V).contractibleSpace_iff.mp hc⟩

/-- The relative form of local contractibility already implies local
path connectedness. A contracting neighbourhood lies in one path
component of the larger neighbourhood. -/
theorem locallyPathConnectedSpace_of_locallyContractibleSpace {X : Type*} [TopologicalSpace X]
    (h : LocallyContractibleSpace X) : LocallyPathConnectedSpace X := by
  refine locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds.mpr ?_
  intro x U ho hx
  obtain ⟨V, hsub, hv, p, ⟨H⟩⟩ := h x U (ho.mem_nhds hx)
  refine mem_of_superset hv fun y hy ↦ (joinedIn_iff_joined hx (hsub hy)).mpr ?_
  exact ⟨(H.evalAt ⟨x, mem_of_mem_nhds hv⟩).trans (H.evalAt ⟨y, hy⟩).symm⟩

end TopologyByExample.LocalHomotopy
