/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ReznichenkoBasic
public import TopologyByExample.Theorems.LeafBundle031
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# The Reznichenko property under embeddings

The property is hereditary. Open embeddings also allow the local condition
to be checked in an open summand.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ReznichenkoSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The property passes to all subspaces. -/
theorem of_isEmbedding {f : X → Y} (hf : IsEmbedding f) (h : ReznichenkoSpace Y) :
    ReznichenkoSpace X := by
  refine iff_sets.mpr fun A x hx hm ↦ ?_
  rw [hf.closure_eq_preimage_closure_image, mem_preimage] at hx
  obtain ⟨B, hb, hd, he⟩ := iff_sets.mp h _ _ hx
    (fun h ↦ hm (hf.injective.mem_set_image.mp h))
  refine ⟨fun n ↦ f ⁻¹' B n, fun n ↦ ⟨(hb n).1.preimage hf.injective.injOn,
    (preimage_mono (hb n).2).trans (preimage_image_eq _ hf.injective).subset⟩,
    fun _ _ hne ↦ Disjoint.preimage _ (hd hne), fun U hu hxU ↦ ?_⟩
  obtain ⟨V, hv, rfl⟩ := hf.isInducing.isOpen_iff.mp hu
  filter_upwards [he V hv hxU] with n hn
  obtain ⟨y, hy, hy'⟩ := hn
  obtain ⟨z, -, rfl⟩ := (hb n).2 hy
  exact ⟨z, hy, hy'⟩

/-- The Reznichenko property is invariant under homeomorphisms. -/
theorem invariant (e : X ≃ₜ Y) : ReznichenkoSpace X ↔ ReznichenkoSpace Y :=
  ⟨of_isEmbedding e.symm.isEmbedding, of_isEmbedding e.isEmbedding⟩

private theorem at_image {f : X → Y} (hf : IsOpenEmbedding f)
    (h : ReznichenkoSpace X) (x : X) {A : Set Y} (hx : f x ∈ closure A) (hm : f x ∉ A) :
    ∃ B : ℕ → Set Y, (∀ n, (B n).Finite ∧ B n ⊆ A) ∧
      Pairwise (fun i j ↦ Disjoint (B i) (B j)) ∧
      ∀ U : Set Y, IsOpen U → f x ∈ U → ∀ᶠ n in atTop, (B n ∩ U).Nonempty := by
  have hp : x ∈ closure (f ⁻¹' A) := hf.isOpenMap.preimage_closure_subset_closure_preimage hx
  obtain ⟨B, hb, hd, he⟩ := iff_sets.mp h _ _ hp hm
  refine ⟨fun n ↦ f '' B n, fun n ↦ ⟨(hb n).1.image _, image_subset_iff.mpr (hb n).2⟩,
    fun _ _ hn ↦ disjoint_image_of_injective hf.injective (hd hn), fun U hu hxu ↦ ?_⟩
  filter_upwards [he _ (hu.preimage hf.continuous) hxu] with n hn
  obtain ⟨z, hz, hzf⟩ := hn
  exact ⟨_, mem_image_of_mem f hz, hzf⟩

/-- A point of a sum lies in an open summand. -/
theorem sum_iff : ReznichenkoSpace (X ⊕ Y) ↔ ReznichenkoSpace X ∧ ReznichenkoSpace Y := by
  refine ⟨fun h ↦ ⟨of_isEmbedding .inl h, of_isEmbedding .inr h⟩, fun h ↦ iff_sets.mpr ?_⟩
  rintro A (x | y)
  · exact at_image .inl h.1 x
  exact at_image .inr h.2 y

/-- A nonempty product contains a copy of each factor. -/
theorem factors [Nonempty X] [Nonempty Y] :
    (ReznichenkoSpace (X × Y) → ReznichenkoSpace X) ∧
      (ReznichenkoSpace (X × Y) → ReznichenkoSpace Y) :=
  ⟨of_isEmbedding (isEmbedding_prodMkLeft (Classical.arbitrary Y)),
    of_isEmbedding (isEmbedding_prodMkRight (Classical.arbitrary X))⟩

/-- The original space embeds in its one-point compactification. -/
theorem onePoint (h : ReznichenkoSpace (OnePoint X)) : ReznichenkoSpace X :=
  of_isEmbedding OnePoint.isOpenEmbedding_coe.isEmbedding h

/-- The constant functions contain a copy of the target. -/
theorem target [Nonempty X] (h : ReznichenkoSpace (PointwiseFunctionSpace X Y)) :
    ReznichenkoSpace Y :=
  of_isEmbedding PointwiseFunctionSpace.isEmbedding_constants h

end TopologyByExample.ReznichenkoSpace
