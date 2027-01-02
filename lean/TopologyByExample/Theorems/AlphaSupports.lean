/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProfile
public import TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProfile
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# The five selection problems on a fixed support

One can adjoin the limit point without affecting the answer. This
identifies each restricted property with an ordinary local property
of the resulting subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {x : X}
  {y : Y} {D E : Set X} {k l : Kind}

/-- Shrink the set of allowed entries in the matrix. -/
theorem SelectsOn.mono (h : SelectsOn k x D) (hs : E ⊆ D) : SelectsOn k x E :=
  fun s ht hd ↦ h s ht fun i ↦ (hd i).trans hs

/-- A finite enlargement of the support does not change any selection
problem. -/
theorem SelectsOn.enlarge (h : SelectsOn k x D) (hf : (E \ D).Finite) : SelectsOn k x E := by
  intro s hs hd hh
  let t (i) := s i \ (E \ D)
  have sub (i) : t i ⊆ s i := sdiff_subset
  have ht : Rows x t := fun i ↦ ⟨(hs i).1.mono (sub i), (hs i).2.1.sdiff hf,
    (hs i).2.2.subset (sub i)⟩
  have htd (i) : t i ⊆ D := fun z hz ↦ by_contra fun hn ↦ hz.2 ⟨hd i hz.1, hn⟩
  obtain ⟨A, ha, hc, hi, hl, hk⟩ := h t ht htd fun he _ _ hn ↦
    (hh he hn).mono (sub _) (sub _)
  refine ⟨A, ha.trans (iUnion_mono sub), hc, hi, hl, ?_⟩
  have hfin (i) (h : (t i \ A).Finite) : (s i \ A).Finite :=
    (h.union hf).subset fun z hz ↦ or_iff_not_imp_right.mpr fun hm ↦
      ⟨⟨hz.1, hm⟩, hz.2⟩
  have hsub (i) : t i ∩ A ⊆ s i ∩ A := inter_subset_inter (sub i) Subset.rfl
  cases k <;> simp only [Captures] at hk ⊢
  · exact fun i ↦ hfin i (hk i)
  · exact hk.mono fun i hi ↦ hfin i hi
  · exact fun i ↦ (hk i).mono (hsub i)
  · exact hk.mono fun i hi ↦ Set.Infinite.mono (hsub i) hi
  exact hk.mono fun i hi ↦ Set.Nonempty.mono (hsub i) hi

/-- Solve the local problem in any embedded subspace contained in D. -/
theorem SelectsOn.of_embedding (h : SelectsOn k x D) {f : Y → X}
    (hf : IsEmbedding f) (he : f y = x) (hd : range f ⊆ D) : Selects k y := by
  intro s hs hh
  have eq := converges_image_iff hf he
  have hi := hf.injective
  obtain ⟨A, ha, hc, hn, hl, hk⟩ := h (fun n ↦ f '' s n)
    (fun n ↦ ⟨(hs n).1.image f, (hs n).2.1.image hi.injOn, (eq _).mpr (hs n).2.2⟩)
    (fun _ ↦ (image_subset_range _ _).trans hd)
    (fun h _ _ hn ↦ disjoint_image_of_injective hi (hh h hn))
  rw [← image_iUnion] at ha
  have him := image_preimage_eq_of_subset (ha.trans (image_subset_range _ _))
  exact ⟨f ⁻¹' A, (image_subset_image_iff hi).mp (by rwa [him]), hc.preimage hi,
    .of_image f (by rwa [him]), (eq _).mp (by rwa [him]), captures_image hi (by rwa [him])⟩

/-- The support need not contain the limit point. -/
theorem selectsOn_iff_subspace :
    SelectsOn k x D ↔ Selects k (⟨x, mem_insert _ _⟩ : ↥(insert x D : Set X)) := by
  constructor
  · intro h
    have hf : (insert x D \ D).Finite := (finite_singleton x).subset fun z hz ↦
      (mem_insert_iff.mp hz.1).resolve_right hz.2
    exact (h.enlarge hf).of_embedding IsEmbedding.subtypeVal rfl
      (range_subset_iff.mpr fun y ↦ y.property)
  exact fun h ↦ h.on_subset IsEmbedding.subtypeVal rfl
    (fun y hy ↦ ⟨⟨y, mem_insert_of_mem _ hy⟩, rfl⟩)

/-- Weaken a selection hypothesis without enlarging the support. -/
theorem SelectsOn.weaken (h : SelectsOn k x D) (hle : k.index ≤ l.index) : SelectsOn l x D :=
  selectsOn_iff_subspace.mpr ((selectsOn_iff_subspace.mp h).weaken hle)

/-- Profile on a single support. -/
theorem selectsOn_finalSegment (x : X) (D : Set X) :
    FinalSegment (fun k ↦ SelectsOn k x D) :=
  fun _ _ hle h ↦ h.weaken hle

end TopologyByExample.Alpha
