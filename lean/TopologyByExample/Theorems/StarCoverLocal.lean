/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarCovering
import Mathlib.Tactic.TypeStar

/-!
# Surjections continuous on a neighbourhood of a closed set

The point condition descends along maps continuous on a neighbourhood
of a closed set mapping onto the target. For the family condition a
closed neighbourhood inside that open set suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarCover

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y] {b : ClosureCoverSize}

variable {f : X → Y} {S R U : Set X}

/-- A surjection on a closed subset gives point selections on the target
provided the map is continuous on an open neighbourhood of that subset. -/
theorem PointStar.of_closed (h : PointStar b X) (hs : IsClosed S) (hu : IsOpen U)
    (hsu : S ⊆ U) (hf : ContinuousOn f U) (he : ∀ y, ∃ x ∈ S, f x = y) :
    PointStar b Y := by
  intro 𝒰 ho hc
  let 𝒱 := insert Sᶜ ((fun W ↦ U ∩ f ⁻¹' W) '' 𝒰)
  have hv : ∀ V ∈ 𝒱, IsOpen V := by
    rintro _ (rfl | ⟨W, hw, rfl⟩)
    · exact hs.isOpen_compl
    exact hf.isOpen_inter_preimage hu (ho W hw)
  have hcov : ⋃₀ 𝒱 = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ S
    · obtain ⟨W, hw, hm⟩ := covered hc (f x)
      exact mem_sUnion.mpr ⟨_, .inr ⟨W, hw, rfl⟩, hsu hx, hm⟩
    exact mem_sUnion.mpr ⟨_, .inl rfl, hx⟩
  obtain ⟨A, ha, hstar⟩ := h 𝒱 hv hcov
  refine ⟨_, ha.image f, eq_univ_of_forall fun y ↦ ?_⟩
  obtain ⟨x, hx, rfl⟩ := he y
  obtain ⟨V, hm, hvx, a, ha, hav⟩ :=
    mem_star.mp (hstar.symm ▸ mem_univ x : x ∈ star A 𝒱)
  rcases hm with rfl | ⟨W, hw, rfl⟩
  · exact (hvx hx).elim
  exact mem_star.mpr ⟨W, hw, hvx.2, f a, mem_image_of_mem _ ha, hav.2⟩

private theorem exists_section_nhd (hs : IsClosed S) (hr : IsClosed R) (hu : IsOpen U)
    (hsr : S ⊆ interior R) (hru : R ⊆ U) (hf : ContinuousOn f U)
    {W : Set Y} (hw : IsOpen W) (x : X) (hx : f x ∈ W) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ (∀ z ∈ V, z ∈ S → V ⊆ R) ∧ V ∩ R ⊆ f ⁻¹' W := by
  have ho := hf.isOpen_inter_preimage hu hw
  by_cases hxS : x ∈ S
  · exact ⟨interior R ∩ (U ∩ f ⁻¹' W), isOpen_interior.inter ho,
      ⟨hsr hxS, hru (interior_subset (hsr hxS)), hx⟩, fun _ _ _ _ h ↦ interior_subset h.1,
      fun _ h ↦ h.1.2.2⟩
  by_cases hxR : x ∈ R
  · exact ⟨Sᶜ ∩ (U ∩ f ⁻¹' W), hs.isOpen_compl.inter ho, ⟨hxS, hru hxR, hx⟩,
      fun _ h h' ↦ (h.1 h').elim, fun _ h ↦ h.1.2.2⟩
  exact ⟨Rᶜ, hr.isOpen_compl, hxR, fun _ h h' ↦ (h (interior_subset (hsr h'))).elim,
    fun _ h ↦ (h.1 h.2).elim⟩

/-- When an additional closed neighbourhood fits inside the domain of
continuity, selections of cover members also descend. -/
theorem FamilyStar.of_closed (h : FamilyStar b X) (hs : IsClosed S) (hr : IsClosed R)
    (hu : IsOpen U) (hsr : S ⊆ interior R) (hru : R ⊆ U) (hf : ContinuousOn f U)
    (he : ∀ y, ∃ x ∈ S, f x = y) : FamilyStar b Y := by
  intro 𝒰 ho hc
  choose W hw hm using fun x ↦ covered hc (f x)
  choose V hv hx hp hsub using
    fun x ↦ exists_section_nhd hs hr hu hsr hru hf (ho _ (hw x)) x (hm x)
  obtain ⟨s, hb, hstar⟩ := h.elim V hv fun x ↦ ⟨x, hx x⟩
  refine ⟨W '' s, image_subset_iff.mpr (fun i _ ↦ hw i), hb.image W,
    eq_univ_of_forall fun y ↦ ?_⟩
  obtain ⟨x, hxs, rfl⟩ := he y
  obtain ⟨i, hi, j, hj, a, hai, haj⟩ := hstar x
  have har := hp i x hi hxs hai
  exact mem_family_star.mpr ⟨W i, hw i, hsub i ⟨hi, interior_subset (hsr hxs)⟩,
    W j, mem_image_of_mem _ hj, f a, hsub i ⟨hai, har⟩, hsub j ⟨haj, har⟩⟩

end TopologyByExample.StarCover
