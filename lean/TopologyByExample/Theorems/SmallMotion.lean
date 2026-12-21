/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UpperMotion

/-!
# Preserving homogeneity on smaller subspaces

For each ordered pair of points choose a homeomorphism taking the first to the second.
Closing a subspace under the chosen maps and their inverses for its own pairs ensures
that the restrictions witness homogeneity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample

open Set

/-- A finite-set operation under which any stable subspace is homogeneous. -/
theorem HomogeneousSpace.finite_operation {X : Type*} [TopologicalSpace X]
    (h : HomogeneousSpace X) :
    ∃ R : Finset X → Set X, (∀ F, (R F).Finite) ∧
      ∀ S : Set X, (∀ F : Finset X, (↑F : Set X) ⊆ S → R F ⊆ S) → HomogeneousSpace S := by
  classical
  choose f hf using h.out
  let R (F : Finset X) := ⋃ x ∈ (F : Set X), ⋃ y ∈ (F : Set X),
    (f x y '' (F : Set X)) ∪ ((f x y).symm '' (F : Set X))
  refine ⟨R, fun F ↦ ?_, fun S hS ↦ ⟨fun x y ↦ ?_⟩⟩
  · exact F.finite_toSet.biUnion fun x _ ↦ F.finite_toSet.biUnion fun y _ ↦
      (F.finite_toSet.image _).union (F.finite_toSet.image _)
  · have hxy (z : X) (hz : z ∈ S) : f x y z ∈ S ∧ (f x y).symm z ∈ S := by
      let F : Finset X := {x.val, y.val, z}
      have hs : (F : Set X) ⊆ S := by simp [F, insert_subset_iff, hz]
      have hi : f x y '' (F : Set X) ∪ (f x y).symm '' (F : Set X) ⊆ S := by
        refine Subset.trans ?_ (hS F hs)
        exact subset_iUnion₂_of_subset x.val (by simp [F])
          (subset_iUnion₂_of_subset y.val (by simp [F]) (Subset.refl _))
      exact ⟨hi (.inl (mem_image_of_mem _ (by simp [F]))),
        hi (.inr (mem_image_of_mem _ (by simp [F])))⟩
    have he : S = (f x y) ⁻¹' S := by
      ext z
      exact ⟨fun hz ↦ (hxy z hz).1, fun hz ↦ by simpa using (hxy (f x y z) hz).2⟩
    exact ⟨(f x y).sets he, Subtype.ext (hf x y)⟩

namespace UpperLabels

/-- A countable-valued operation preserving homogeneity on the upper label quotient. -/
theorem motion_operation {G : Type*} [Group G] :
    ∃ R : Finset (Space G) → Set (Space G), (∀ F, (R F).Countable) ∧
      ∀ S : Set (Space G), (∀ F : Finset (Space G), (↑F : Set (Space G)) ⊆ S → R F ⊆ S) →
          HomogeneousSpace S := by
  obtain ⟨R, hR, h⟩ := (homogeneous (G := G)).finite_operation
  exact ⟨R, fun F ↦ (hR F).countable, h⟩

end UpperLabels

end TopologyByExample
