/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarCovering
import Mathlib.Tactic.TypeStar

/-!
# Star covers under surjections

Pull a cover back along a continuous surjection. Selections of points
map forward, and selections of cover indices can be kept unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarCover

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y] {b : ClosureCoverSize}

variable {f : X → Y}

/-- Point forms of star covering are preserved by continuous surjections. -/
theorem PointStar.image (h : PointStar b X) (hf : Continuous f)
    (hs : Function.Surjective f) : PointStar b Y := by
  intro 𝒰 ho hc
  obtain ⟨A, ha, he⟩ := h.elim (fun U : 𝒰 ↦ f ⁻¹' U.val)
    (fun U ↦ (ho _ U.property).preimage hf) (fun x ↦ by
      obtain ⟨U, hu, hx⟩ := covered hc (f x)
      exact ⟨⟨_, hu⟩, hx⟩)
  refine ⟨_, ha.image f, eq_univ_of_forall fun y ↦ ?_⟩
  obtain ⟨x, rfl⟩ := hs y
  obtain ⟨U, hm, z, hz, hz'⟩ := he x
  exact mem_star.mpr ⟨_, U.property, hm, _, mem_image_of_mem f hz, hz'⟩

/-- Family forms of star covering are preserved by continuous surjections. -/
theorem FamilyStar.image (h : FamilyStar b X) (hf : Continuous f)
    (hs : Function.Surjective f) : FamilyStar b Y := by
  intro 𝒰 ho hc
  obtain ⟨s, hsmall, he⟩ := h.elim (fun U : 𝒰 ↦ f ⁻¹' U.val)
    (fun U ↦ (ho _ U.property).preimage hf) (fun x ↦ by
      obtain ⟨U, hu, hx⟩ := covered hc (f x)
      exact ⟨⟨_, hu⟩, hx⟩)
  refine ⟨Subtype.val '' s, image_subset_iff.mpr (fun U _ ↦ U.property), hsmall.image _,
    eq_univ_of_forall fun y ↦ ?_⟩
  obtain ⟨x, rfl⟩ := hs y
  obtain ⟨U, hm, V, hv, z, hz, hz'⟩ := he x
  exact mem_family_star.mpr ⟨_, U.property, hm, _, mem_image_of_mem _ hv, f z, hz, hz'⟩

private theorem inducing_cover (hi : IsInducing f) (hs : Function.Surjective f)
    (𝒰 : Set (Set X)) (ho : ∀ U ∈ 𝒰, IsOpen U) (hc : ⋃₀ 𝒰 = univ) :
    ∃ V : 𝒰 → Set Y, (∀ i, IsOpen (V i)) ∧ (∀ y, ∃ i, y ∈ V i) ∧ ∀ i, f ⁻¹' V i = i.val := by
  choose V hv he using fun i : 𝒰 ↦ hi.isOpen_iff.mp (ho _ i.property)
  refine ⟨V, hv, fun y ↦ ?_, he⟩
  obtain ⟨x, rfl⟩ := hs y
  obtain ⟨U, hu, hm⟩ := covered hc x
  exact ⟨⟨_, hu⟩, mem_preimage.mp ((he ⟨_, hu⟩).symm ▸ (hm : x ∈ U))⟩

/-- Point forms of star covering are unchanged along inducing surjections. -/
theorem PointStar.induced_iff (hi : IsInducing f) (hs : Function.Surjective f) :
    PointStar b X ↔ PointStar b Y := by
  refine ⟨fun h ↦ h.image hi.continuous hs, fun h 𝒰 ho hc ↦ ?_⟩
  obtain ⟨V, hv, hcov, he⟩ := inducing_cover hi hs 𝒰 ho hc
  obtain ⟨A, ha, hm⟩ := h.elim V hv hcov
  choose g hg using hs
  refine ⟨_, ha.image g, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨i, hx, y, hy, hy'⟩ := hm (f x)
  refine mem_star.mpr ⟨_, i.property, ?_, _, mem_image_of_mem _ hy, ?_⟩
  · rw [← he]
    exact hx
  rw [← he, mem_preimage, hg y]
  exact hy'

/-- Family forms of star covering are unchanged along inducing surjections. -/
theorem FamilyStar.induced_iff (hi : IsInducing f) (hs : Function.Surjective f) :
    FamilyStar b X ↔ FamilyStar b Y := by
  refine ⟨fun h ↦ h.image hi.continuous hs, fun h 𝒰 ho hc ↦ ?_⟩
  obtain ⟨V, hv, hcov, he⟩ := inducing_cover hi hs 𝒰 ho hc
  obtain ⟨s, hsmall, hm⟩ := h.elim V hv hcov
  refine ⟨Subtype.val '' s, image_subset_iff.mpr (fun i _ ↦ i.property), hsmall.image _,
    eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨i, hx, j, hj, y, hy, hy'⟩ := hm (f x)
  obtain ⟨z, rfl⟩ := hs y
  refine mem_family_star.mpr ⟨_, i.property, ?_, _, mem_image_of_mem _ hj, z, ?_, ?_⟩
  · rw [← he]
    exact hx
  · rw [← he]
    exact hy
  rw [← he]
  exact hy'

/-- Separation quotients preserve the point forms of star covering. -/
theorem PointStar.quotient_iff : PointStar b (SeparationQuotient X) ↔ PointStar b X :=
  (induced_iff SeparationQuotient.isInducing_mk SeparationQuotient.surjective_mk).symm

/-- Separation quotients preserve the family forms of star covering. -/
theorem FamilyStar.quotient_iff : FamilyStar b (SeparationQuotient X) ↔ FamilyStar b X :=
  (induced_iff SeparationQuotient.isInducing_mk SeparationQuotient.surjective_mk).symm

/-- Strong star-compactness is invariant under homeomorphisms. -/
theorem StronglyStarCompact.invariant (e : X ≃ₜ Y) :
    StronglyStarCompact X ↔ StronglyStarCompact Y :=
  PointStar.induced_iff e.isInducing e.surjective

/-- Star-compactness is invariant under homeomorphisms. -/
theorem StarCompact.invariant (e : X ≃ₜ Y) : StarCompact X ↔ StarCompact Y :=
  FamilyStar.induced_iff e.isInducing e.surjective

/-- Strong star-Lindelöfness is invariant under homeomorphisms. -/
theorem StronglyStarLindelof.invariant (e : X ≃ₜ Y) :
    StronglyStarLindelof X ↔ StronglyStarLindelof Y :=
  PointStar.induced_iff e.isInducing e.surjective

/-- Star-Lindelöfness is invariant under homeomorphisms. -/
theorem StarLindelof.invariant (e : X ≃ₜ Y) : StarLindelof X ↔ StarLindelof Y :=
  FamilyStar.induced_iff e.isInducing e.surjective

end TopologyByExample.StarCover
