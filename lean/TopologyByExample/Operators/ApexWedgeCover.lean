/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ApexWedge
public import TopologyByExample.Operators.Sum
public import Mathlib.Topology.Separation.PerfectlyNormal
public import Mathlib.Topology.Compactness.Paracompact

/-!
# Covering and separation properties of the apex wedge

Make each marked point belong to just one member of an open cover before taking
precise refinements. The two refinements then agree along the identified family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function

namespace TopologyByExample.ApexWedge

variable {I X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {a : I → X} {b : I → Y}

private theorem perfectImage {f : X → Y} (hc : Continuous f) (hs : Surjective f)
    (hf : IsClosedMap f) [PerfectlyNormalSpace X] : PerfectlyNormalSpace Y where
  normal S T hS hT hd := by
    obtain ⟨U, V, hu, hv, su, tv, huv⟩ :=
      normal_separation (hS.preimage hc) (hT.preimage hc) (hd.preimage f)
    refine ⟨(f '' Uᶜ)ᶜ, (f '' Vᶜ)ᶜ, (hf _ hu.isClosed_compl).isOpen_compl,
      (hf _ hv.isClosed_compl).isOpen_compl, ?_, ?_, disjoint_left.mpr ?_⟩
    · rintro _ hy ⟨x, hx, rfl⟩
      exact hx (su hy)
    · rintro _ hy ⟨x, hx, rfl⟩
      exact hx (tv hy)
    · intro y hy hz
      obtain ⟨x, rfl⟩ := hs y
      exact disjoint_left.mp huv (show x ∈ U from Classical.byContradiction fun h ↦ hy ⟨x, h, rfl⟩)
        (Classical.byContradiction fun h ↦ hz ⟨x, h, rfl⟩)
  closed_gdelta S hS := by
    obtain ⟨U, ho, he⟩ := isGδ_iff_eq_iInter_nat.mp
      (PerfectlyNormalSpace.closed_gdelta (hS.preimage hc))
    refine isGδ_iff_eq_iInter_nat.mpr ⟨fun n ↦ (f '' (U n)ᶜ)ᶜ,
      fun n ↦ (hf _ (ho n).isClosed_compl).isOpen_compl, ?_⟩
    ext y
    obtain ⟨x, rfl⟩ := hs y
    constructor
    · intro h
      apply mem_iInter.mpr
      rintro n ⟨z, hz, ez⟩
      have hm : z ∈ f ⁻¹' S := show f z ∈ S by rw [ez]; exact h
      rw [he] at hm
      exact hz (mem_iInter.mp hm n)
    · intro h
      change x ∈ f ⁻¹' S
      rw [he]
      exact mem_iInter.mpr fun n ↦ Classical.byContradiction fun hn ↦ mem_iInter.mp h n ⟨x, hn, rfl⟩

theorem perfectlyNormal [PerfectlyNormalSpace X] [PerfectlyNormalSpace Y]
    (ha : Injective a) (hb : Injective b)
    (hA : ∀ s, IsClosed (a '' s)) (hB : ∀ s, IsClosed (b '' s)) :
    PerfectlyNormalSpace (ApexWedge a b) := by
  apply perfectImage (f := Sum.elim left right)
    (continuous_sum_dom.mpr ⟨continuous_left, continuous_right⟩) _
    (isClosedMap_sumElim.mpr ⟨(closed_left hb hB).isClosedMap, (closed_right ha hb hA).isClosedMap⟩)
  intro z
  rcases (show z ∈ (range left ∪ range right : Set (ApexWedge a b)) by rw [cover]; trivial)
    with ⟨x, rfl⟩ | ⟨y, rfl⟩
  · exact ⟨.inl x, rfl⟩
  · exact ⟨.inr y, rfl⟩

private theorem localImage {α : Type*} {f : X → Y} (hf : IsClosedEmbedding f)
    {u : α → Set X} (hu : LocallyFinite u) : LocallyFinite fun i ↦ f '' u i := by
  intro y
  by_cases h : y ∈ range f
  · obtain ⟨x, rfl⟩ := h
    obtain ⟨t, ht, hfin⟩ := hu x
    obtain ⟨v, hv, ho, hx⟩ := mem_nhds_iff.mp ht
    refine ⟨(f '' vᶜ)ᶜ, (hf.isClosedMap _ ho.isClosed_compl).isOpen_compl.mem_nhds
      (by rw [mem_compl_iff, hf.injective.mem_set_image]; exact not_not.mpr hx), hfin.subset ?_⟩
    rintro i ⟨_, ⟨z, hz, rfl⟩, hn⟩
    exact ⟨z, hz, hv (Classical.byContradiction fun h ↦ hn ⟨z, h, rfl⟩)⟩
  · refine ⟨(range f)ᶜ, hf.isClosed_range.isOpen_compl.mem_nhds h, finite_empty.subset ?_⟩
    rintro i ⟨_, ⟨z, _, rfl⟩, hn⟩
    exact (hn ⟨z, rfl⟩).elim

private theorem refineMarked [ParacompactSpace X] {α : Type*} (u : α → Set X)
    (ho : ∀ i, IsOpen (u i)) (hc : ⋃ i, u i = univ)
    (ha : Injective a) (hA : ∀ s, IsClosed (a '' s))
    (j : I → α) (hj : ∀ i, a i ∈ u (j i)) :
    ∃ v : α → Set X, (∀ k, IsOpen (v k)) ∧ ⋃ k, v k = univ ∧ LocallyFinite v ∧
      (∀ k, v k ⊆ u k) ∧ ∀ i k, a i ∈ v k ↔ j i = k := by
  let w (k : α) := u k \ a '' {i | j i ≠ k}
  have hw : ⋃ k, w k = univ := by
    apply iUnion_eq_univ_iff.mpr
    intro x
    by_cases h : x ∈ range a
    · obtain ⟨i, rfl⟩ := h
      exact ⟨j i, hj i, by rw [ha.mem_set_image]; exact fun h ↦ h rfl⟩
    · obtain ⟨k, hk⟩ := iUnion_eq_univ_iff.mp hc x
      exact ⟨k, hk, fun he ↦ h (image_subset_range _ _ he)⟩
  obtain ⟨v, vo, vc, vl, sub⟩ := precise_refinement w
    (fun k ↦ (ho k).sdiff (hA _)) hw
  refine ⟨v, vo, vc, vl, fun k ↦ (sub k).trans sdiff_subset, fun i k ↦ ?_⟩
  have eq (l) (hl : a i ∈ v l) : j i = l :=
    Classical.byContradiction fun h ↦ (sub l hl).2 ⟨i, h, rfl⟩
  refine ⟨eq k, fun h ↦ ?_⟩
  obtain ⟨l, hl⟩ := iUnion_eq_univ_iff.mp vc (a i)
  rwa [← h, eq l hl]

theorem paracompact [ParacompactSpace X] [ParacompactSpace Y]
    (ha : Injective a) (hb : Injective b)
    (hA : ∀ s, IsClosed (a '' s)) (hB : ∀ s, IsClosed (b '' s)) :
    ParacompactSpace (ApexWedge a b) where
  locallyFinite_refinement α u ho hc := by
    choose j hj using fun i ↦ iUnion_eq_univ_iff.mp hc (left (a i))
    obtain ⟨v, vo, vc, vl, vs, ve⟩ := refineMarked (fun k ↦ left ⁻¹' u k)
      (fun k ↦ (open_iff.mp (ho k)).1) (by rw [← preimage_iUnion, hc, preimage_univ])
      ha hA j hj
    obtain ⟨w, wo, wc, wl, ws, we⟩ := refineMarked (fun k ↦ right ⁻¹' u k)
      (fun k ↦ (open_iff.mp (ho k)).2) (by rw [← preimage_iUnion, hc, preimage_univ])
      hb hB j (fun i ↦ by rw [mem_preimage, glue hb]; exact hj i)
    let t (k : α) : Set (ApexWedge a b) := left '' v k ∪ right '' w k
    refine ⟨α, t, fun k ↦ ?_, ?_, ?_, fun k ↦ ⟨k,
      union_subset (image_subset_iff.mpr (vs k)) (image_subset_iff.mpr (ws k))⟩⟩
    · have el : left ⁻¹' t k = v k := by
        unfold t
        rw [preimage_union, preimage_image_eq _ (closed_left hb hB).injective]
        apply union_eq_self_of_subset_right
        rintro x ⟨y, hy, he⟩
        obtain ⟨i, rfl, rfl⟩ := (cross hb _ _).mp he.symm
        exact (ve i k).mpr ((we i k).mp hy)
      have er : right ⁻¹' t k = w k := by
        unfold t
        rw [preimage_union, preimage_image_eq _ (right_injective ha hb)]
        apply union_eq_self_of_subset_left
        rintro y ⟨x, hx, he⟩
        obtain ⟨i, rfl, rfl⟩ := (cross hb _ _).mp he
        exact (we i k).mpr ((ve i k).mp hx)
      rw [open_iff, el, er]
      exact ⟨vo k, wo k⟩
    · simp only [t, iUnion_union_distrib, ← image_iUnion, vc, wc, image_univ, cover]
    · intro z
      obtain ⟨s, hs, fs⟩ := localImage (closed_left hb hB) vl z
      obtain ⟨r, hr, fr⟩ := localImage (closed_right ha hb hA) wl z
      refine ⟨s ∩ r, Filter.inter_mem hs hr, (fs.union fr).subset ?_⟩
      rintro k ⟨x, hx | hx, hxs, hxr⟩
      · exact Or.inl ⟨x, hx, hxs⟩
      · exact Or.inr ⟨x, hx, hxr⟩

end TopologyByExample.ApexWedge
