/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Theorems.HomeomorphInvariance

/-!
# Regular open sets and isolated points in closed-point wedges

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem regular_trace {f : X → Y} (hf : Continuous f) {U : Set X}
    (hu : IsRegularOpen U) {C : Set Y} (h : f ⁻¹' C ⊆ closure U)
    {x : X} (hx : f x ∈ interior C) : x ∈ U := by
  rw [← show interior (closure U) = U from hu]
  exact interior_mono h (preimage_interior_subset_interior_preimage hf hx)

private theorem regular_image {f : X → Y} (hf : IsClosedEmbedding f) {U : Set X}
    (hu : IsRegularOpen U) (ho : IsOpen (f '' U)) : IsRegularOpen (f '' U) := by
  refine Subset.antisymm ?_ (interior_maximal subset_closure ho)
  rw [hf.closure_image_eq]
  intro y hy
  obtain ⟨x, _, rfl⟩ := interior_subset hy
  exact ⟨x, regular_trace hf.continuous hu (by rw [hf.injective.preimage_image]) hy, rfl⟩

namespace WedgeAt

variable {x₀ : X} {y₀ : Y}

private theorem regular_union (hx : IsClosed {x₀}) (hy : IsClosed {y₀})
    {U : Set X} {V : Set Y} (hu : IsRegularOpen U) (hv : IsRegularOpen V)
    (hu₀ : x₀ ∈ U) (hv₀ : y₀ ∈ V) :
    IsRegularOpen (inl (x₀ := x₀) (y₀ := y₀) '' U ∪ inr '' V) := by
  refine Subset.antisymm ?_
    (interior_maximal subset_closure (isOpen_union_image hu.isOpen hv.isOpen hu₀ hv₀))
  rw [closure_union, closure_image_inl hy, closure_image_inr hx]
  intro z hz
  rcases interior_subset hz with ⟨x, _, rfl⟩ | ⟨y, _, rfl⟩
  · refine Or.inl ⟨x, regular_trace continuous_inl hu ?_ hz, rfl⟩
    rw [preimage_union, inl_injective.preimage_image, inl_preimage_image_inr,
      ite_eq_left (subset_closure hv₀)]
    exact union_subset Subset.rfl (singleton_subset_iff.mpr (subset_closure hu₀))
  · refine Or.inr ⟨y, regular_trace continuous_inr hv ?_ hz, rfl⟩
    rw [preimage_union, inr_injective.preimage_image, inr_preimage_image_inl,
      ite_eq_left (subset_closure hu₀)]
    exact union_subset (singleton_subset_iff.mpr (subset_closure hv₀)) Subset.rfl

/-- Gluing two semiregular spaces at closed points preserves semiregularity. -/
theorem semiregular [hX : SemiregularSpace X] [hY : SemiregularSpace Y]
    (hx : IsClosed {x₀}) (hy : IsClosed {y₀}) : SemiregularSpace (WedgeAt X Y x₀ y₀) := by
  have bx := semiregularSpace_iff_isRegularOpen.mp hX
  have by' := semiregularSpace_iff_isRegularOpen.mp hY
  refine semiregularSpace_iff_isRegularOpen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_)
  intro z W hz hw
  obtain ⟨hl, hr⟩ := (isOpen_iff W).mp hw
  cases z with
  | glue =>
    obtain ⟨U, hu, hu₀, hU⟩ := bx.exists_subset_of_mem_open (a := x₀) (by simpa) hl
    obtain ⟨V, hv, hv₀, hV⟩ := by'.exists_subset_of_mem_open (a := y₀) (by simpa) hr
    exact ⟨_, regular_union hx hy hu hv hu₀ hv₀, Or.inl ⟨_, hu₀, inl_base⟩,
      union_subset (image_subset_iff.mpr hU) (image_subset_iff.mpr hV)⟩
  | left x =>
    obtain ⟨U, hu, hxu, hU⟩ := bx.exists_subset_of_mem_open
      (a := x.val) (by exact ⟨by rwa [mem_preimage, inl_of_ne x.property], x.property⟩)
      (hl.sdiff hx)
    have ho := isOpen_image_inl_of_notMem (y₀ := y₀) (U := U)
      (show IsRegularOpen U from hu).isOpen (x₀ := x₀) (fun h ↦ (hU h).2 rfl)
    exact ⟨_, regular_image (isClosedEmbedding_inl hy) hu ho, ⟨_, hxu, inl_of_ne x.property⟩,
      image_subset_iff.mpr fun _ h ↦ (hU h).1⟩
  | right y =>
    obtain ⟨V, hv, hyv, hV⟩ := by'.exists_subset_of_mem_open
      (a := y.val) (by exact ⟨by rwa [mem_preimage, inr_of_ne y.property], y.property⟩)
      (hr.sdiff hy)
    have ho := isOpen_image_inr_of_notMem (x₀ := x₀) (V := V)
      (show IsRegularOpen V from hv).isOpen (y₀ := y₀) (fun h ↦ (hV h).2 rfl)
    exact ⟨_, regular_image (isClosedEmbedding_inr hx) hv ho, ⟨_, hyv, inr_of_ne y.property⟩,
      image_subset_iff.mpr fun _ h ↦ (hV h).1⟩

end WedgeAt

namespace ClosedPointWedge

variable [hX : HasClosedPoint X] [hY : HasClosedPoint Y]

/-- The closed-point wedge of semiregular spaces is semiregular. -/
theorem semiregular [SemiregularSpace X] [SemiregularSpace Y] :
    SemiregularSpace (ClosedPointWedge X Y) :=
  (Homeomorph.semiregularSpace_iff equivWedgeAt).mpr
    (WedgeAt.semiregular (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

private theorem isolated_ne [PreconnectedSpace X] [Nontrivial X] [h : HasIsolatedPoint X] :
    ∃ x : X, IsOpen {x} ∧ canonicalBasepoint hX ≠ x := by
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  refine ⟨x, hx, fun he ↦ ?_⟩
  have hc : IsClosed {x} := he ▸ isClosed_canonicalBasepoint hX
  apply singleton_ne_univ x
  exact (isClopen_iff.mp ⟨hc, hx⟩).resolve_left (singleton_nonempty x).ne_empty

/-- An isolated point of a nontrivial connected left summand survives gluing. -/
theorem isolated_left [PreconnectedSpace X] [Nontrivial X] [HasIsolatedPoint X] :
    HasIsolatedPoint (ClosedPointWedge X Y) := by
  apply (Homeomorph.hasIsolatedPoint_iff equivWedgeAt).mpr
  obtain ⟨x, hx, hn⟩ := isolated_ne (X := X)
  refine ⟨⟨WedgeAt.inl x, ?_⟩⟩
  rw [← image_singleton]
  exact WedgeAt.isOpen_image_inl_of_notMem hx hn

/-- An isolated point of a nontrivial connected right summand survives gluing. -/
theorem isolated_right [PreconnectedSpace Y] [Nontrivial Y] [HasIsolatedPoint Y] :
    HasIsolatedPoint (ClosedPointWedge X Y) := by
  apply (Homeomorph.hasIsolatedPoint_iff equivWedgeAt).mpr
  obtain ⟨y, hy, hn⟩ := isolated_ne (X := Y)
  refine ⟨⟨WedgeAt.inr y, ?_⟩⟩
  rw [← image_singleton]
  exact WedgeAt.isOpen_image_inr_of_notMem hy hn

end ClosedPointWedge
end TopologyByExample
