/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarCoverImages
public import TopologyByExample.Theorems.StarCoverLocal
public import TopologyByExample.Theorems.StarCoverSums
public import TopologyByExample.Theorems.PrivateStar
import Mathlib.Tactic.TypeStar

/-!
# Star selection properties of private extensions and private stars

Leaves lift point selections from the original copy. In a private star
one cover member through the root has full star regardless of the
properties of the underlying space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarCover

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y] {b : ClosureCoverSize}

open PrivateExtension

/-- The private extension has the same point star properties as its base. -/
theorem PointStar.private_iff : PointStar b (PrivateExtension X) ↔ PointStar b X := by
  refine ⟨fun h ↦ h.image continuous_proj (fun x ↦ ⟨base x, rfl⟩), fun h 𝒰 ho hc ↦ ?_⟩
  have hcov (x : X) : ∃ i : 𝒰, x ∈ base ⁻¹' i.val := by
    obtain ⟨W, hw, hx⟩ := covered hc (base x)
    exact ⟨⟨_, hw⟩, hx⟩
  obtain ⟨A, ha, he⟩ := h.elim (fun i : 𝒰 ↦ base ⁻¹' i.val)
    (fun i ↦ (ho _ i.property).1) hcov
  refine ⟨_, ha.image base, eq_univ_of_forall fun z ↦ ?_⟩
  obtain ⟨i, hz, x, hx, hm⟩ := he (proj z)
  exact mem_star.mpr ⟨_, i.property, expand_subset (ho _ i.property) hz,
    base x, mem_image_of_mem _ hx, hm⟩

/-- The private extension has the same family star properties as its base. -/
theorem FamilyStar.private_iff : FamilyStar b (PrivateExtension X) ↔ FamilyStar b X := by
  refine ⟨fun h ↦ h.image continuous_proj (fun x ↦ ⟨base x, rfl⟩), fun h 𝒰 ho hc ↦ ?_⟩
  have hcov (x : X) : ∃ i : 𝒰, x ∈ base ⁻¹' i.val := by
    obtain ⟨W, hw, hx⟩ := covered hc (base x)
    exact ⟨⟨_, hw⟩, hx⟩
  obtain ⟨s, hs, he⟩ := h.elim (fun i : 𝒰 ↦ base ⁻¹' i.val)
    (fun i ↦ (ho _ i.property).1) hcov
  refine ⟨_, image_subset_iff.mpr (fun i _ ↦ i.property), hs.image Subtype.val,
    eq_univ_of_forall fun z ↦ ?_⟩
  obtain ⟨i, hz, j, hj, x, hx, hm⟩ := he (proj z)
  exact mem_family_star.mpr ⟨_, i.property, expand_subset (ho _ i.property) hz,
    j.val, mem_image_of_mem _ hj, base x, hx, hm⟩

open PrivateStar

/-- A cover member containing the root has full star. -/
theorem StarCompact.privateStar : StarCompact (PrivateStar X) := by
  intro 𝒰 ho hc
  obtain ⟨U, hu, hm⟩ := covered hc root
  refine ⟨{U}, singleton_subset_iff.mpr hu, finite_singleton U, eq_univ_of_forall fun z ↦ ?_⟩
  cases z with
  | root =>
    exact mem_family_star.mpr ⟨U, hu, hm, U, mem_singleton _, root, hm, hm⟩
  | point p =>
    obtain ⟨V, hv, he⟩ := covered hc (point (base (proj p)))
    have hp : point p ∈ V := expand_subset (ho _ hv).1 he
    exact mem_family_star.mpr ⟨V, hv, hp, U, mem_singleton _, point (leaf (proj p) true),
      (ho _ hv).1.2 _ he _, (ho _ hu).2 hm _⟩

private theorem private_star_down (h : PointStar b (PrivateStar X)) : PointStar b X := by
  rcases isEmpty_or_nonempty X with he | ⟨⟨x⟩⟩
  · exact .of_empty
  let f : PrivateStar X → X
    | .root => x
    | .point p => proj p
  have hf : ContinuousOn f (range point) := by
    rintro _ ⟨p, rfl⟩
    have hi : ContinuousAt f (point p) :=
      PrivateStar.embedding.continuousAt_iff.mp continuous_proj.continuousAt
    exact hi.continuousWithinAt
  refine h.of_closed base_embedding.isClosed_range PrivateStar.embedding.isOpen_range
    ?_ hf (fun y ↦ ⟨point (base y), mem_range_self y, rfl⟩)
  rintro _ ⟨y, rfl⟩
  exact mem_range_self (base y)

/-- Point selection in a private star is equivalent to the corresponding
condition on the base. -/
theorem PointStar.privateStar_iff : PointStar b (PrivateStar X) ↔ PointStar b X := by
  refine ⟨private_star_down, fun h 𝒰 ho hc ↦ ?_⟩
  have hcov (z : PrivateExtension X) : ∃ i : 𝒰, z ∈ point ⁻¹' i.val := by
    obtain ⟨U, hu, hm⟩ := covered hc (point z)
    exact ⟨⟨_, hu⟩, hm⟩
  obtain ⟨A, ha, he⟩ := (private_iff.mpr h).elim (fun i : 𝒰 ↦ point ⁻¹' i.val)
    (fun i ↦ (ho _ i.property).1) hcov
  have hr : b.Small ({root} : Set (PrivateStar X)) := by
    cases b
    · exact finite_singleton _
    · exact countable_singleton _
  refine ⟨_, hr.union (ha.image point), eq_univ_of_forall fun z ↦ ?_⟩
  cases z with
  | root =>
    obtain ⟨U, hu, hm⟩ := covered hc root
    exact mem_star.mpr ⟨U, hu, hm, root, .inl rfl, hm⟩
  | point p =>
    obtain ⟨i, hp, a, hm, ha⟩ := he p
    exact mem_star.mpr ⟨_, i.property, hp, point a, .inr (mem_image_of_mem _ hm), ha⟩

end TopologyByExample.StarCover
