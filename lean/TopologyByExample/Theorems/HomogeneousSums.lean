/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Homogeneous sums with a zero-dimensional summand

A nonempty zero-dimensional summand is open and closed, so its points have clopen neighbourhood
bases in the sum. Homogeneity transports these bases to the other summand.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The sum of a nonempty zero-dimensional space and a space that is not zero-dimensional is not
homogeneous. -/
theorem not_homogeneousSpace_sum_of_zeroDimensionalSpace [Nonempty X] [ZeroDimensionalSpace X]
    (hY : ¬ZeroDimensionalSpace Y) : ¬HomogeneousSpace (X ⊕ Y) := by
  intro _
  refine hY (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mpr ?_)
  refine isTopologicalBasis_of_isOpen_of_nhds (fun s (hs : IsClopen s) ↦ hs.isOpen)
    fun y W hyW hWo ↦ ?_
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨h, hh⟩ := HomogeneousSpace.out (Sum.inl x : X ⊕ Y) (Sum.inr y)
  have hbasis := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp ‹ZeroDimensionalSpace X›
  obtain ⟨C, hC, hxC, hCW⟩ :=
    hbasis.exists_subset_of_mem_open
      (show x ∈ (h ∘ Sum.inl) ⁻¹' (Sum.inr '' W) from ⟨y, hyW, hh.symm⟩)
      ((isOpenMap_inr _ hWo).preimage (h.continuous.comp continuous_inl))
  have hC' : IsClopen (h '' (Sum.inl '' C) : Set (X ⊕ Y)) :=
    ⟨h.isClosedMap _ (isClosedMap_inl _ hC.isClosed), h.isOpenMap _ (isOpenMap_inl _ hC.isOpen)⟩
  refine ⟨Sum.inr ⁻¹' (h '' (Sum.inl '' C)), hC'.preimage continuous_inr,
    ⟨Sum.inl x, ⟨x, hxC, rfl⟩, hh⟩, ?_⟩
  rintro z ⟨_, ⟨c, hc, rfl⟩, hz⟩
  obtain ⟨w, hw, he⟩ := hCW hc
  exact Sum.inr_injective (he.trans hz) ▸ hw

end TopologyByExample
