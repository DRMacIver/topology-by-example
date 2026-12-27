/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin042
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.InductiveDimension.Functions

/-!
# Countable-dimensional covers of finite faces

The product covers are indexed by finite tuples of natural numbers.
Each product piece embeds into a product of zero-dimensional spaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Dimension

open OpenProblems.Solutions.ClopenTranslationSwap

theorem countable_cover {D Y : Type} [Countable D] [Nonempty D] [TopologicalSpace Y]
    (U : D → Set Y) (hu : ∀ y, ∃ d, y ∈ U d) (hz : ∀ d, ZeroDimensionalSpace (U d)) :
    CountableDimensionalSpace Y := by
  obtain ⟨g, hg⟩ := exists_surjective_nat D
  refine ⟨U ∘ g, eq_univ_of_forall fun y ↦ ?_, fun _ ↦ hz _⟩
  obtain ⟨d, hd⟩ := hu y
  obtain ⟨n, rfl⟩ := hg d
  exact mem_iUnion.mpr ⟨n, hd⟩

theorem zero_of_clopen_pieces {Y : Type} [TopologicalSpace Y]
    (h : ∀ y : Y, ∃ S : Set Y, IsClopen S ∧ y ∈ S ∧ ZeroDimensionalSpace S) :
    ZeroDimensionalSpace Y := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun y U hy hu ↦ ?_
  obtain ⟨S, hs, hys, hS⟩ := h y
  obtain ⟨V, hv, hyv, hvu⟩ := exists_isClopen_mem_of_isOpen
    (hu.preimage (continuous_subtypeVal (p := (· ∈ S)))) (show (⟨y, hys⟩ : S).val ∈ U from hy)
  exact ⟨_, ⟨hs.isClosed.isClosedEmbedding_subtypeVal.isClosedMap _ hv.isClosed,
    hs.isOpen.isOpenEmbedding_subtypeVal.isOpenMap _ hv.isOpen⟩,
    mem_image_of_mem _ hyv, image_subset_iff.mpr hvu⟩

theorem finite_product {J : Type} {Y : J → Type} [Finite J] [∀ j, TopologicalSpace (Y j)]
    (h : ∀ j, CountableDimensionalSpace (Y j)) :
    CountableDimensionalSpace (∀ j, Y j) := by
  choose U hu hz using fun j ↦ (h j).out
  let V (d : J → ℕ) := {x : ∀ j, Y j | ∀ j, x j ∈ U j (d j)}
  refine countable_cover V (fun x ↦ ?_) fun d ↦ ?_
  · exact Classical.axiomOfChoice fun j ↦ mem_iUnion.mp
      ((hu j).symm ▸ mem_univ (x j) : x j ∈ ⋃ n, U j n)
  let f (x : V d) (j : J) : U j (d j) := ⟨x.val j, x.property j⟩
  let g (z : ∀ j, U j (d j)) (j : J) := (z j).val
  have hf : Continuous f :=
    continuous_pi fun j ↦ ((continuous_apply j).comp continuous_subtypeVal).subtype_mk _
  have hg : Continuous g := continuous_pi fun j ↦ continuous_subtypeVal.comp (continuous_apply j)
  have hi := IsInducing.of_comp hf hg (show IsInducing (g ∘ f) from IsInducing.subtypeVal)
  have : ∀ j, ZeroDimensionalSpace (U j (d j)) := fun j ↦ hz j _
  exact hi.hasSmallInductiveDimensionLT (zeroDimensionalSpace_pi (Y := fun j ↦ U j (d j)))

end Dimension

end TopologyByExample.WeakProduct
