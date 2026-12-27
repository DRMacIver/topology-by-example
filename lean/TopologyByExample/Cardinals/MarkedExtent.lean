/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SpecializationExtent
public import TopologyByExample.Operators.MarkedPrivate
public import TopologyByExample.Operators.StarShared
import Mathlib.Tactic.TypeStar

/-!
# Extent in three spaces with isolated leaves

A private leaf and its owner cannot both occur in a discrete set.
Hence the closed discrete subsets of each of the three extensions
give the same extent as in the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal hiding univ
open Set Filter Topology TopologicalSpace

namespace TopologyByExample

open Cardinals

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Countable extent and the presence of a closed discrete set of size at least continuum. -/
def SameExtentTests (Y X : Type u) [TopologicalSpace Y] [TopologicalSpace X] : Prop :=
  ((∀ s : Set Y, ¬ s.Countable → ∃ y, AccPt y (𝓟 s)) →
    (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))) ∧
  ((∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) →
    (∀ s : Set Y, ¬ s.Countable → ∃ y, AccPt y (𝓟 s))) ∧
  ((∃ D : Set Y, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D) →
    (∃ S : Set X, IsClosed S ∧ IsDiscrete S ∧ 𝔠 ≤ #S)) ∧
  ((∃ S : Set X, IsClosed S ∧ IsDiscrete S ∧ 𝔠 ≤ #S) →
    (∃ D : Set Y, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D))

/-- Extent tests along a closed embedding through which all but one point specialize. -/
theorem SameExtentTests.of_cover {f : X → Y}
    (h : SpecializationCover f) (hf : IsClosedEmbedding f) : SameExtentTests Y X :=
  ⟨(h.countableExtent_iff hf).mp, (h.countableExtent_iff hf).mpr,
    (h.closedDiscrete_iff hf).mp, (h.closedDiscrete_iff hf).mpr⟩

/-- Extent of a private extension. -/
theorem PrivateExtension.extent_eq (X : Type u) [TopologicalSpace X] :
    extent (PrivateExtension X) = extent X :=
  specializationCover.extent_eq embedding

/-- The two extent tests for private extensions. -/
theorem PrivateExtension.extentTests : SameExtentTests (PrivateExtension X) X :=
  .of_cover specializationCover embedding

/-- Extent of a private star. -/
theorem PrivateStar.extent_eq (X : Type u) [TopologicalSpace X] :
    extent (PrivateStar X) = extent X :=
  specializationCover.extent_eq base_embedding

/-- The two extent tests for private stars. -/
theorem PrivateStar.extentTests : SameExtentTests (PrivateStar X) X :=
  .of_cover specializationCover base_embedding

/-- Extent of a shared extension. -/
theorem SharedExtension.extent_eq (X : Type u) [TopologicalSpace X] :
    extent (SharedExtension X) = extent X := by
  rcases isEmpty_or_nonempty X with h | h
  · have : Countable (SharedExtension X) := Function.Surjective.countable
      (f := hub (X := X)) (by
        rintro (x | x | n)
        · exact isEmptyElim x
        · exact isEmptyElim x
        exact ⟨n, rfl⟩)
    refine le_antisymm ((extent_le_iff (aleph0_le_extent X)).mpr fun D _ _ ↦ ?_)
      (extent_le_of_isClosedEmbedding embedding)
    exact (le_aleph0_iff_set_countable.mpr (to_countable D)).trans (aleph0_le_extent X)
  exact specializationCover.extent_eq embedding

/-- The two extent tests for shared extensions. -/
theorem SharedExtension.extentTests [Nonempty X] : SameExtentTests (SharedExtension X) X :=
  .of_cover specializationCover embedding

end TopologyByExample
