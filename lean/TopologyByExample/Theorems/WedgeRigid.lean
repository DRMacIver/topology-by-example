/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Operators.ConsolidatedPart03

/-!
# Marking one point of a uniquely homogeneous space

Wedging a uniquely homogeneous T₁ space with Sierpiński space forces
all homeomorphisms to be trivial. Any nontrivial ultraconnected rigid
summand with a closed point has the same effect.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem restrict_embedding {e : X → Y} (he : IsEmbedding e)
    (h : Y ≃ₜ Y) (hs : h '' range e = range e) :
    ∃ f : X ≃ₜ X, ∀ x, e (f x) = h (e x) := by
  let i := he.toHomeomorph
  let f := i.trans ((h.image _).trans ((_root_.Homeomorph.setCongr hs).trans i.symm))
  refine ⟨f, fun x ↦ ?_⟩
  exact congrArg Subtype.val (i.apply_symm_apply
    ((_root_.Homeomorph.setCongr hs) ((h.image _) (i x))))

namespace WedgeAt

variable {x₀ : X} {y₀ : Y} [T1Space X] [UltraconnectedSpace Y]

local notation "W" => WedgeAt X Y x₀ y₀
local notation "L" => (inl : X → W)
local notation "R" => (inr : Y → W)

private theorem glue_closure (hy : IsClosed ({y₀} : Set Y)) (y : Y) :
    (glue : W) ∈ closure {R y} := by
  obtain ⟨z, hz, hz'⟩ := UltraconnectedSpace.closure_inter_closure_nonempty y₀ y
  rw [hy.closure_eq, mem_singleton_iff] at hz
  subst z
  rw [← image_singleton, closure_image_inr isClosed_singleton]
  exact ⟨y₀, hz', inr_base⟩

private theorem closed_points (hy : IsClosed ({y₀} : Set Y)) (z : W) :
    z ∈ range L ↔ IsClosed {z} := by
  constructor
  · rintro ⟨x, rfl⟩
    rw [← image_singleton]
    exact isClosed_image_inl hy isClosed_singleton
  intro h
  have hz : z ∈ range L ∪ range R := range_inl_union_range_inr.symm ▸ mem_univ _
  rcases hz with hz | ⟨y, rfl⟩
  · exact hz
  have he := glue_closure (x₀ := x₀) hy y
  rw [h.closure_eq, mem_singleton_iff] at he
  exact ⟨x₀, inl_base.trans he⟩

private theorem other_closure [Nontrivial Y] (hy : IsClosed ({y₀} : Set Y)) :
    closure (range L)ᶜ = range R := by
  have hr : (range L)ᶜ ⊆ range R := by
    intro z hz
    have h : z ∈ range L ∪ range R := range_inl_union_range_inr.symm ▸ mem_univ _
    exact h.resolve_left hz
  refine Subset.antisymm (closure_minimal hr
    (isClosedEmbedding_inr isClosed_singleton).isClosed_range) ?_
  intro z hz
  by_cases he : z ∈ range L
  · have hh : z ∈ range L ∩ range R := ⟨he, hz⟩
    rw [range_inl_inter_range_inr, mem_singleton_iff] at hh
    subst z
    obtain ⟨y, hne⟩ := exists_ne y₀
    refine closure_mono (singleton_subset_iff.mpr ?_) (glue_closure hy y)
    rintro ⟨x, hx⟩
    exact hne (inl_eq_inr_iff.mp hx).2
  exact subset_closure he

/-- In a wedge with a nontrivial rigid ultraconnected summand the T₁ summand
is invariant, and its attaching point is fixed. -/
theorem rigid_of_unique [Nontrivial Y] [RigidSpace Y] [UniquelyHomogeneousSpace X]
    (hy : IsClosed ({y₀} : Set Y)) : RigidSpace W := by
  constructor
  intro h
  have hl : h '' range L = range L := by
    ext z
    obtain ⟨w, rfl⟩ := h.surjective z
    rw [h.injective.mem_set_image, closed_points hy, closed_points hy, ← image_singleton,
      h.isClosed_image]
  have hr : h '' range R = range R := by
    rw [← other_closure hy, h.image_closure, image_compl_eq h.bijective, hl]
  obtain ⟨g, hg⟩ := restrict_embedding (isClosedEmbedding_inr isClosed_singleton).isEmbedding h hr
  rw [RigidSpace.out g] at hg
  obtain ⟨f, hf⟩ := restrict_embedding (isClosedEmbedding_inl hy).isEmbedding h hl
  have he : f x₀ = x₀ := by
    apply inl_injective (y₀ := y₀) (x₀ := x₀)
    rw [hf, inl_base, ← inr_base, ← hg]
    rfl
  have hid : f = _root_.Homeomorph.refl X :=
    (UniquelyHomogeneousSpace.out x₀ x₀).unique he rfl
  rw [hid] at hf
  apply Homeomorph.ext
  intro z
  have hz : z ∈ range L ∪ range R := range_inl_union_range_inr.symm ▸ mem_univ _
  rcases hz with ⟨x, rfl⟩ | ⟨y, rfl⟩
  · exact (hf x).symm
  exact (hg y).symm

end WedgeAt

namespace ClosedPointWedge

/-- A nontrivial ultraconnected rigid space marks the basepoint of a uniquely
homogeneous T₁ space. -/
theorem rigid_of_unique [HasClosedPoint X] [hy : HasClosedPoint Y]
    [T1Space X] [UniquelyHomogeneousSpace X] [UltraconnectedSpace Y] [Nontrivial Y]
    [RigidSpace Y] : RigidSpace (ClosedPointWedge X Y) :=
  (Homeomorph.rigidSpace_iff equivWedgeAt).mpr
    (WedgeAt.rigid_of_unique (isClosed_canonicalBasepoint hy))

end ClosedPointWedge

end TopologyByExample
