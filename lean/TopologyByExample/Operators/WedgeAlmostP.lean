/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Theorems.VolterraSpaces

/-!
# Wedges of two almost P-spaces

If one trace of a Gδ set has nonempty interior missing the gluing
point, this interior is open in the wedge. Otherwise both traces
must have the gluing point in their interiors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

open WedgeAt in
/-- Gluing any two almost P-spaces at a pair of points preserves the almost P property. -/
theorem WedgeAt.almostP {x : X} {y : Y} (hX : AlmostPSpace X) (hY : AlmostPSpace Y) :
    AlmostPSpace (WedgeAt X Y x y) := by
  intro S hs hn
  by_contra he
  let U := interior (inl ⁻¹' S)
  let V := interior (inr ⁻¹' S)
  have hu : inl '' U ⊆ S := image_subset_iff.mpr interior_subset
  have hv : inr '' V ⊆ S := image_subset_iff.mpr interior_subset
  have hl (h : (inl ⁻¹' S).Nonempty) : x ∈ U := by
    by_contra h'
    exact he (((hX _ (hs.preimage continuous_inl) h).image _).mono
      (interior_maximal hu (isOpen_image_inl_of_notMem isOpen_interior h')))
  have hr (h : (inr ⁻¹' S).Nonempty) : y ∈ V := by
    by_contra h'
    exact he (((hY _ (hs.preimage continuous_inr) h).image _).mono
      (interior_maximal hv (isOpen_image_inr_of_notMem isOpen_interior h')))
  have hm : glue ∈ S := by
    obtain ⟨z, hz⟩ := hn
    have h : z ∈ range inl ∪ range inr := by rw [range_inl_union_range_inr]; trivial
    rcases h with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · simpa using (show inl x ∈ S from hu (mem_image_of_mem _ (hl ⟨a, hz⟩)))
    simpa using (show inr y ∈ S from hv (mem_image_of_mem _ (hr ⟨b, hz⟩)))
  have hx := hl ⟨x, by simpa using hm⟩
  have hy := hr ⟨y, by simpa using hm⟩
  exact he ⟨_, interior_maximal (union_subset hu hv)
    (isOpen_union_image isOpen_interior isOpen_interior hx hy)
    (.inl (mem_image_of_mem _ hx))⟩

/-- The closed-point wedge of two almost P-spaces is almost P. -/
theorem ClosedPointWedge.almostP (hX : AlmostPSpace X) (hY : AlmostPSpace Y) :
    AlmostPSpace (ClosedPointWedge X Y) := by
  by_cases h : HasClosedPoint X ∧ HasClosedPoint Y
  · have : HasClosedPoint X := h.1
    have : HasClosedPoint Y := h.2
    exact (AlmostPSpace.invariant equivWedgeAt).mpr (WedgeAt.almostP hX hY)
  intro S _ hs
  have ho : IsOpen S := fun h' ↦ (h h').elim
  rwa [ho.interior_eq]

end TopologyByExample
