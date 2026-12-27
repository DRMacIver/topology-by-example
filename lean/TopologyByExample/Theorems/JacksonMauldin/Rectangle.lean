/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.JacksonMauldin.Blocks
public import TopologyByExample.Theorems.TinyBundle005

/-!
# Rectangles resist closed totally disconnected separators

Two nonempty open parts separating an open convex region would
leave a nondegenerate connected set in the deleted part. Apply this
to the interior of a rectangle, then use density to include the
boundary. Every nondegenerate horizontal edge also retains a point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.JacksonMauldin

variable {D : Set Plane}

/-- A compact totally disconnected set cannot separate an open convex
region of the real plane. -/
theorem open_convex_preconnected {O : Set Plane} (ho : IsOpen O) (hc : Convex ℝ O)
    (hd : IsClosed D) (ht : IsTotallyDisconnected D) : IsPreconnected (O \ D) := by
  intro U V hu hv hcover hu' hv'
  by_contra hbad
  have hdv : Disjoint ((O \ D) ∩ U) ((O \ D) ∩ V) :=
    disjoint_left.mpr fun p h₁ h₂ ↦ hbad ⟨p, h₁.1, h₁.2, h₂.2⟩
  obtain ⟨K, _, hk, hn, hs, hko⟩ := PlaneRectangle.exists_compact_connected_outside_within
    ((ho.sdiff hd).inter hu) ((ho.sdiff hd).inter hv) hu' hv' hdv ho hc
    (inter_subset_left.trans sdiff_subset) (inter_subset_left.trans sdiff_subset)
  apply hn.not_subsingleton
  refine ht K ?_ hk
  intro x hx
  by_contra hx'
  have hm : x ∈ O \ D := ⟨hko hx, hx'⟩
  rcases hcover hm with h | h
  · exact hs hx (Or.inl ⟨hm, h⟩)
  · exact hs hx (Or.inr ⟨hm, h⟩)

/-- Taking the closure before deletion of a closed set preserves
preconnectedness of the remainder. -/
theorem preconnected_closure_sdiff {X : Type*} [TopologicalSpace X] {A B : Set X}
    (hb : IsClosed B) (h : IsPreconnected (A \ B)) :
    IsPreconnected (closure A \ B) := by
  refine h.subset_closure (sdiff_subset_sdiff subset_closure Subset.rfl) ?_
  simpa only [hb.closure_eq] using (closure_sdiff (s := A) (t := B))

theorem rect_preconnected (hd : IsClosed D) (ht : IsTotallyDisconnected D)
    (n : ℕ) (J : Band) : IsPreconnected (rect n J \ D) := by
  have ho : IsOpen (Ioo (edge n) 1 ×ˢ Ioo J.lo J.hi) := isOpen_Ioo.prod isOpen_Ioo
  have hc : Convex ℝ (Ioo (edge n) 1 ×ˢ Ioo J.lo J.hi) :=
    (convex_Ioo _ _).prod (convex_Ioo _ _)
  have h := preconnected_closure_sdiff hd (open_convex_preconnected ho hc hd ht)
  rw [closure_prod_eq, closure_Ioo (edge_lt _).ne, closure_Ioo J.lt.ne] at h
  exact h

theorem horizontal_point (ht : IsTotallyDisconnected D) (n : ℕ) (y : ℝ) :
    ∃ x ∈ Icc (edge n) 1, (x, y) ∉ D := by
  by_contra! h
  let f (x : ℝ) := (x, y)
  have hf : Continuous f := continuous_id.prodMk continuous_const
  have hs : f '' Icc (edge n) 1 ⊆ D := image_subset_iff.mpr fun _ hx ↦ h _ hx
  have he := ht _ hs (isPreconnected_Icc.image f hf.continuousOn)
  have h₁ : edge n ∈ Icc (edge n) 1 := left_mem_Icc.mpr (edge_lt n).le
  have h₂ : (1 : ℝ) ∈ Icc (edge n) 1 := right_mem_Icc.mpr (edge_lt n).le
  exact (edge_lt n).ne (congrArg Prod.fst (he (mem_image_of_mem f h₁) (mem_image_of_mem f h₂)))

theorem rect_nonempty (ht : IsTotallyDisconnected D) (n : ℕ) (J : Band) :
    (rect n J \ D).Nonempty := by
  obtain ⟨x, hx, hx'⟩ := horizontal_point ht n J.hi
  exact ⟨(x, J.hi), ⟨hx, J.lt.le, le_rfl⟩, hx'⟩

end TopologyByExample.JacksonMauldin
