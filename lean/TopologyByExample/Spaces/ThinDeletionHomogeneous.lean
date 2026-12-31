/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionLift
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Preserved matching properties

The agreement of dense sets and the lift of each homeomorphism
let us match any two countable dense sets by the same permutation
of the underlying set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

theorem cdh [CountableDenseHomogeneousSpace X] :
    CountableDenseHomogeneousSpace (Space X κ) := by
  refine ⟨fun D E hD hd hE he ↦ ?_⟩
  obtain ⟨e, h⟩ := CountableDenseHomogeneousSpace.out _ _
    (hD.image toBase) (dense_iff.mp hd) (hE.image toBase) (dense_iff.mp he)
  refine ⟨lift κ e, ?_⟩
  apply (image_injective.mpr toBase.injective)
  rw [image_image]
  rw [image_image] at h
  exact h

theorem cdh_iff [RegularSpace X] :
    CountableDenseHomogeneousSpace (Space X κ) ↔ CountableDenseHomogeneousSpace X := by
  refine ⟨fun h ↦ ⟨fun D E hD hd hE he ↦ ?_⟩, fun _ ↦ cdh⟩
  obtain ⟨e, h⟩ := h.out _ _ (hD.preimage toBase.injective) (dense_preimage.mpr hd)
    (hE.preimage toBase.injective) (dense_preimage.mpr he)
  refine ⟨descend e, ?_⟩
  have hs := congrArg (Set.image toBase) h
  rw [image_preimage_eq _ toBase.surjective, image_image,
    ← Equiv.image_symm_eq_preimage, image_image] at hs
  exact hs

theorem homogeneous [HomogeneousSpace X] : HomogeneousSpace (Space X κ) := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨e, h⟩ := HomogeneousSpace.out (toBase x) (toBase y)
  exact ⟨lift κ e, toBase.injective h⟩

theorem bihomogeneous [BihomogeneousSpace X] : BihomogeneousSpace (Space X κ) := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨e, h, h'⟩ := BihomogeneousSpace.out (toBase x) (toBase y)
  exact ⟨lift κ e, toBase.injective h, toBase.injective h'⟩

theorem stronglyTwoHomogeneous [StronglyTwoHomogeneousSpace X] :
    StronglyTwoHomogeneousSpace (Space X κ) := by
  refine ⟨fun x y z w hxy hzw ↦ ?_⟩
  obtain ⟨e, h, h'⟩ := StronglyTwoHomogeneousSpace.out (toBase x) (toBase y) (toBase z) (toBase w)
    (toBase.injective.ne hxy) (toBase.injective.ne hzw)
  exact ⟨lift κ e, toBase.injective h, toBase.injective h'⟩

end TopologyByExample.ThinDeletion
