/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClopenNetwork
public import TopologyByExample.Theorems.StarFiniteImages
public import TopologyByExample.Theorems.FSpaceNetwork
import TopologyByExample.Theorems.CpClopen
import TopologyByExample.Theorems.StarCoverFeeble

/-!
# Hausdorff images of strongly star-compact spaces with σ-locally finite networks

A σ-locally finite network gives a countable network in every Hausdorff
image. Apply this to the image in the Boolean cube of all clopen coordinates.
For an F-space, the extrema of real images of the network members supply
all values of a continuous real function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.StarCover.StronglyStarCompact

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T2Space Y]

private theorem countable_images (h : StronglyStarCompact X) {f : X → Y} (hf : Continuous f)
    {B : ℕ → Set (Set X)} (hl : ∀ n, LocallyFinite fun b : B n ↦ b.val) :
    (Set.image f '' ⋃ n, B n).Countable := by
  refine (countable_iUnion fun n ↦ (h.finite_images hf (hl n)).countable).mono ?_
  rintro _ ⟨V, hv, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  exact mem_iUnion.mpr ⟨n, ⟨V, hn⟩, rfl⟩

variable [SigmaLocallyFiniteNetwork X]

/-- Hausdorff continuous images have a countable network. -/
theorem countableNetwork_of_surjective (h : StronglyStarCompact X)
    {f : X → Y} (hf : Continuous f) (hs : Surjective f) : CountableNetwork Y := by
  obtain ⟨B, hn, hl⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  refine ⟨_, h.countable_images hf hl, ?_⟩
  intro y U ho hy
  obtain ⟨x, rfl⟩ := hs y
  obtain ⟨V, hv, hx, hs⟩ := hn x _ (ho.preimage hf) hy
  exact ⟨_, mem_image_of_mem _ hv, mem_image_of_mem _ hx, image_subset_iff.mpr hs⟩

/-- In an F-space each real function takes its values among the extrema of countably
many images of network members. -/
theorem functionallyCountable [FSpace X] (h : StronglyStarCompact X) :
    FunctionallyCountable X := by
  intro f hf
  obtain ⟨B, hn, hl⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  exact FSpace.countable_range_of_countable_images hf hn (h.countable_images hf hl)

open PointwiseFunctionSpace

/-- Represent the clopen sets by clopens of a pseudocompact image with countable network. -/
theorem countablyManyClopenSets (h : StronglyStarCompact X) : CountablyManyClopenSets X := by
  have := h.countableNetwork_of_surjective (toClopenImage X).continuous surjective_toClopenImage
  have hp : StarCompact (ClopenImage X) :=
    PointStar.familyStar (PointStar.image h (toClopenImage X).continuous surjective_toClopenImage)
  have := hp.pseudocompact
  have := CountableNetwork.countablyManyClopenSets (X := ClopenImage X)
  let f (U : {V : Set (ClopenImage X) | IsClopen V}) : {V : Set X | IsClopen V} :=
    ⟨_, U.property.preimage (toClopenImage X).continuous⟩
  refine Surjective.countable (f := f) ?_
  intro U
  obtain ⟨V, hv, he⟩ := clopenImage_preimage U.property
  exact ⟨⟨V, hv⟩, Subtype.ext he⟩

end TopologyByExample.StarCover.StronglyStarCompact
