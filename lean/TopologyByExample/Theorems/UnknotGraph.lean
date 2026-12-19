/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnknotSegments
public import Mathlib.Topology.Connected.Clopen
import Mathlib.Topology.Maps.Proper.Basic

/-!
# The closed graph relation of a homeomorphism of a dense subspace

If a subspace of the Hilbert cube contains all points with positive coordinates,
the closure of the graph of a homeomorphism has connected fibres in both
directions. It therefore takes continua in the omitted set to continua in the
omitted set.

## Reference

Jan van Mill, *A countable dense homogeneous space with a dense rigid open subspace*,
Fundamenta Mathematicae 201 (2008), 91–98, Theorems 2.1(a) and 4.1, Claim 1.
DOI 10.4064/fm201-1-3.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.Unknot

variable {X : Set Cube} (h : X ≃ₜ X)

/-- The closure of the graph in the product of the ambient cubes. -/
def graph : Set (Cube × Cube) :=
  closure (range fun x : X ↦ (x.val, (h x).val))

/-- The image under the closed graph relation. -/
def sweep (C : Set Cube) : Set Cube := {y | ∃ x ∈ C, (x, y) ∈ graph h}

theorem mem_graph (x : X) : (x.val, (h x).val) ∈ graph h := subset_closure (mem_range_self x)

theorem graph_swap {x y : Cube} (hxy : (x, y) ∈ graph h) : (y, x) ∈ graph h.symm := by
  have hm : MapsTo Prod.swap (range fun x : X ↦ (x.val, (h x).val))
      (range fun x : X ↦ (x.val, (h.symm x).val)) := by
    rintro _ ⟨z, rfl⟩
    exact ⟨h z, by simp⟩
  exact hm.closure continuous_swap hxy

theorem graph_eq {x : X} {y : Cube} (hxy : (x.val, y) ∈ graph h) : y = (h x).val := by
  by_contra hn
  obtain ⟨U, V, hu, hv, hy, hx, hd⟩ := t2_separation hn
  obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp
    (hv.preimage (continuous_subtypeVal.comp h.continuous))
  have hxw : x.val ∈ W := show x ∈ Subtype.val ⁻¹' W from he.symm ▸ hx
  obtain ⟨_, ⟨hz, hz'⟩, z, rfl⟩ := mem_closure_iff.mp hxy _ (hw.prod hu) ⟨hxw, hy⟩
  exact Set.disjoint_left.mp hd hz' (show z ∈ (Subtype.val ∘ h) ⁻¹' V from he ▸ hz)

theorem sweep_compl {C : Set Cube} (hc : C ⊆ Xᶜ) : sweep h C ⊆ Xᶜ := by
  rintro y ⟨x, hx, hxy⟩ hy
  have he := graph_eq h.symm (x := ⟨y, hy⟩) (graph_swap h hxy)
  exact hc hx (he.symm ▸ (h.symm ⟨y, hy⟩).property)

theorem closed_sweep {C : Set Cube} (hc : IsClosed C) : IsClosed (sweep h C) := by
  have he : sweep h C = Prod.snd '' (graph h ∩ Prod.fst ⁻¹' C) := by
    ext y
    constructor
    · rintro ⟨x, hx, hxy⟩
      exact ⟨(x, y), ⟨hxy, hx⟩, rfl⟩
    · rintro ⟨⟨x, y⟩, ⟨hxy, hx⟩, rfl⟩
      exact ⟨x, hx, hxy⟩
  rw [he]
  exact isClosedMap_snd_of_compactSpace _ (isClosed_closure.inter (hc.preimage continuous_fst))

theorem graph_nhds {x : Cube} {V : Set Cube} (ho : IsOpen V)
    (hs : ∀ y, (x, y) ∈ graph h → y ∈ V) :
    {z | ∀ y, (z, y) ∈ graph h → y ∈ V} ∈ 𝓝 x := by
  have hx : x ∉ sweep h.symm Vᶜ := by
    rintro ⟨y, hy, hyx⟩
    exact hy (hs _ (graph_swap _ hyx))
  exact mem_of_superset ((closed_sweep _ ho.isClosed_compl).isOpen_compl.mem_nhds hx)
    fun z hz y hzy ↦ by_contra fun hy ↦ hz ⟨_, hy, graph_swap _ hzy⟩

theorem graph_total (hX : positive ⊆ X) (x : Cube) : ∃ y, (x, y) ∈ graph h := by
  by_contra hn
  have hv := graph_nhds h (x := x) isOpen_empty (fun y hy ↦ hn ⟨y, hy⟩)
  obtain ⟨z, hz, hz'⟩ := dense_positive.inter_nhds_nonempty hv
  exact hz' _ (mem_graph h ⟨z, hX hz⟩)

private theorem fibre_closed (x : Cube) : IsClosed {y | (x, y) ∈ graph h} :=
  isClosed_closure.preimage (continuous_const.prodMk continuous_id)

private theorem fibre_preconnected (hX : positive ⊆ X) (x : Cube) :
    IsPreconnected {y | (x, y) ∈ graph h} := by
  apply (isPreconnected_iff_subset_of_fully_disjoint_closed (fibre_closed h x)).mpr
  intro S T hs ht hc hd
  obtain ⟨U, V, hu, hv, hsu, htv, huv⟩ := normal_separation hs ht hd
  have hn := graph_nhds h (x := x) (hu.union hv)
    (fun _ hy ↦ union_subset_union hsu htv (hc hy))
  obtain ⟨D, ε, hε, hD⟩ := exists_box hn
  let B := {z | Close D ε z x}
  have hb : IsOpen B := isOpen_close continuous_id continuous_const _ _
  have hconn : IsPreconnected ((Subtype.val : X → Cube) ⁻¹' B) := by
    apply IsInducing.subtypeVal.isPreconnected_image.mp
    rw [image_preimage_eq_inter_range, Subtype.range_coe]
    exact connected_box hX _ _ _
  let F := fun z : X ↦ (h z).val
  have hconn' := hconn.image F (continuous_subtypeVal.comp h.continuous).continuousOn
  have hp : F '' (Subtype.val ⁻¹' B) ⊆ U ∪ V := by
    rintro _ ⟨z, hz, rfl⟩
    exact hD _ hz _ (mem_graph h z)
  have hex {W} (hw : IsOpen W) {y} (hy : (x, y) ∈ graph h) (hyw : y ∈ W) :
      (F '' (Subtype.val ⁻¹' B) ∩ W).Nonempty := by
    obtain ⟨_, ⟨hz, hz'⟩, z, rfl⟩ := mem_closure_iff.mp hy _
      (hb.prod hw) ⟨Close.refl D hε x, hyw⟩
    exact ⟨_, ⟨z, hz, rfl⟩, hz'⟩
  by_cases h₁ : {y | (x, y) ∈ graph h} ⊆ S
  · exact Or.inl h₁
  obtain ⟨y, hy, hys⟩ := not_subset.mp h₁
  refine Or.inr fun z hz ↦ (hc hz).resolve_left fun hzs ↦ ?_
  obtain ⟨_, _, h₁, h₂⟩ := hconn' U V hu hv hp (hex hu hz (hsu hzs))
    (hex hv hy (htv ((hc hy).resolve_left hys)))
  exact Set.disjoint_left.mp huv h₁ h₂

/-- The graph relation takes closed connected sets to connected sets. -/
theorem sweep_preconnected (hX : positive ⊆ X) {C : Set Cube}
    (hC : IsClosed C) (hc : IsPreconnected C) : IsPreconnected (sweep h C) := by
  apply (isPreconnected_iff_subset_of_fully_disjoint_closed (closed_sweep h hC)).mpr
  intro S T hs ht hst hd
  have hsplit (x) (hx : x ∈ C) : {y | (x, y) ∈ graph h} ⊆ S ∨ {y | (x, y) ∈ graph h} ⊆ T :=
    (isPreconnected_iff_subset_of_fully_disjoint_closed (fibre_closed h x)).mp
      (fibre_preconnected h hX x) S T hs ht (fun _ hy ↦ hst ⟨x, hx, hy⟩) hd
  have hsub : C ⊆ sweep h.symm S ∪ sweep h.symm T := by
    intro x hx
    obtain ⟨y, hy⟩ := graph_total h hX x
    exact (hst ⟨x, hx, hy⟩).imp (fun hy' ↦ ⟨y, hy', graph_swap _ hy⟩)
      (fun hy' ↦ ⟨y, hy', graph_swap _ hy⟩)
  have hem : C ∩ (sweep h.symm S ∩ sweep h.symm T) = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    rintro x ⟨hx, ⟨y, hy, hyx⟩, z, hz, hzx⟩
    rcases hsplit x hx with h' | h'
    · exact Set.disjoint_left.mp hd (h' (graph_swap _ hzx)) hz
    · exact Set.disjoint_left.mp hd hy (h' (graph_swap _ hyx))
  rcases isPreconnected_iff_subset_of_disjoint_closed.mp hc _ _
    (closed_sweep _ hs) (closed_sweep _ ht) hsub hem with h' | h'
  · left
    rintro y ⟨x, hx, hxy⟩
    obtain ⟨z, hz, hzx⟩ := h' hx
    exact ((hsplit x hx).resolve_right
      (fun ht' ↦ Set.disjoint_left.mp hd hz (ht' (graph_swap _ hzx)))) hxy
  · right
    rintro y ⟨x, hx, hxy⟩
    obtain ⟨z, hz, hzx⟩ := h' hx
    exact ((hsplit x hx).resolve_left
      (fun hs' ↦ Set.disjoint_left.mp hd (hs' (graph_swap _ hzx)) hz)) hxy

/-- Wherever the homeomorphism is defined, adherence to a set is transported
to adherence to its image under the closed graph. -/
theorem graph_adherence (hX : positive ⊆ X) {A B : Set Cube} (hs : sweep h A ⊆ B) {x : X}
    (hx : x.val ∈ closure A) : (h x).val ∈ closure B := by
  apply mem_closure_iff.mpr
  intro V ho hv
  have hn := graph_nhds h (x := x.val) ho (fun y hy ↦ (graph_eq h hy).symm ▸ hv)
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff_nhds.mp hx _ hn
  obtain ⟨z, hz⟩ := graph_total h hX y
  exact ⟨z, hy _ hz, hs ⟨y, hy', hz⟩⟩

end TopologyByExample.Unknot
