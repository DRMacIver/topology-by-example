/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalOrder
import all TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Restricting local models to open subspaces

In a linearly ordered neighbourhood we first shrink to a convex open
neighbourhood. For properties defined using neighbourhood bases we take
the required neighbourhood entirely inside the image.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Filter Topology

namespace TopologyByExample.Subspaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : Y → X}

open LocalModels in
/-- Allow the local dimension to depend on the point. -/
public theorem variableDimension {b : Bool} (hf : IsOpenEmbedding f) (h : Variable b X) :
    Variable b Y := by
  constructor
  intro y
  obtain ⟨n, hn⟩ := h.out (f y)
  refine ⟨n, ?_⟩
  cases b <;> cases n <;> simp only [ModelAt, Bool.false_eq_true, ↓reduceIte] at hn ⊢ <;>
    exact hn.pull hf

/-- An open image admits smaller convex neighbourhoods within each ordered chart. -/
public theorem locallyOrderable [h : LocallyOrderableSpace X] (hf : IsOpenEmbedding f) :
    LocallyOrderableSpace Y := by
  constructor
  intro y
  obtain ⟨U, hu, o, ho⟩ := h.out (f y)
  let x : U := ⟨f y, mem_of_mem_nhds hu⟩
  have hr : (Subtype.val : U → X) ⁻¹' range f ∈ 𝓝 x :=
    (hf.isOpen_range.preimage continuous_subtypeVal).mem_nhds (mem_range_self y)
  obtain ⟨V, ⟨⟨hv, hc⟩, hx⟩, hsub⟩ := (nhds_basis_isOpen_ordConnected x).mem_iff.mp hr
  have hs : (Subtype.val : U → X) '' V ⊆ range f := image_subset_iff.mpr hsub
  have hn : (Subtype.val : U → X) '' V ∈ 𝓝 (f y) := by
    obtain ⟨W, hw, he⟩ := IsInducing.subtypeVal.isOpen_iff.mp hv
    rw [← he, image_preimage_eq_inter_range, Subtype.range_coe]
    exact inter_mem (hw.mem_nhds (show x ∈ Subtype.val ⁻¹' W from he.symm ▸ hx)) hu
  let e := (hf.isEmbedding.homeomorphOfSubsetRange hs).trans
    (IsEmbedding.subtypeVal.homeomorphImage V).symm
  exact ⟨_, hf.continuous.continuousAt.preimage_mem_nhds hn,
    (Homeomorph.linearlyOrderable_iff e).mpr ⟨inferInstance, inferInstance⟩⟩

/-- Open neighbourhoods can be shrunk to arc-connected open neighbourhoods inside the image. -/
public theorem locallyArcConnected [h : LocallyArcConnectedSpace X] (hf : IsOpenEmbedding f) :
    LocallyArcConnectedSpace Y := by
  constructor
  intro y U hu hy
  obtain ⟨V, hv, hy', hU, ha⟩ :=
    h.exists_open _ _ (hf.isOpenMap U hu) (mem_image_of_mem f hy)
  have hs := hU.trans (image_subset_range f U)
  refine ⟨_, hv.preimage hf.continuous, hy', ?_,
    (Homeomorph.arcConnectedSpace_iff (hf.isEmbedding.homeomorphOfSubsetRange hs)).mpr ha⟩
  exact (preimage_mono hU).trans (hf.injective.preimage_image _).subset

open LocalHomotopy

private theorem pull_basis {p : Set X → Prop} {q : Set Y → Prop} (hf : IsOpenEmbedding f)
    (h : Basis p) (transfer : ∀ V : Set X, V ⊆ range f → p V → q (f ⁻¹' V)) : Basis q := by
  intro y U hu
  obtain ⟨V, hv, ho, hU, hp⟩ := h _ _ (hf.image_mem_nhds.mpr hu)
  exact ⟨_, hf.continuous.continuousAt.preimage_mem_nhds hv, ho.preimage hf.continuous,
    (preimage_mono hU).trans (hf.injective.preimage_image _).subset,
    transfer V (hU.trans (image_subset_range f U)) hp⟩

/-- A basis of contractible open neighbourhoods restricts to an open subspace. -/
public theorem locallyContractible (hf : IsOpenEmbedding f) (h : LocalContractible X) :
    LocalContractible Y :=
  pull_basis hf h fun _ hs ↦ (hf.isEmbedding.homeomorphOfSubsetRange hs).contractibleSpace_iff.mpr

/-- A basis of simply connected open neighbourhoods restricts to an open subspace. -/
public theorem locallySimplyConnected (hf : IsOpenEmbedding f) (h : LocalSimple X) :
    LocalSimple Y :=
  pull_basis hf h fun _ hs ↦
    (hf.isEmbedding.homeomorphOfSubsetRange hs).toHomotopyEquiv.simplyConnectedSpace_iff.mpr

end TopologyByExample.Subspaces
