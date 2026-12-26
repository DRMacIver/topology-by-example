/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Constructions.SumProd
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.LocallyClosed

/-!
# Disjoint sums of embeddings

The summands are clopen. Openness, closedness, local closedness, density,
nowhere density and compactness of the closure can all be tested on the
two summands separately. An omitted point in either summand makes the
whole inclusion proper.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Sum

namespace TopologyByExample.Subspaces

variable {A B X Y : Type*} {f : A → X} {g : B → Y}

variable [TopologicalSpace A] [TopologicalSpace B] [TopologicalSpace X] [TopologicalSpace Y] in
/-- The disjoint sum of two embeddings is an embedding. -/
theorem sum_embedding (hf : IsEmbedding f) (hg : IsEmbedding g) :
    IsEmbedding (Sum.map f g) := by
  rw [show Sum.map f g = Sum.elim (inl ∘ f) (inr ∘ g) by ext x; cases x <;> rfl]
  apply (IsEmbedding.inl.comp hf).sumElim_of_separatedNhds (IsEmbedding.inr.comp hg)
  refine ⟨_, _, isOpen_range_inl, isOpen_range_inr, range_comp_subset_range _ _,
    range_comp_subset_range _ _, disjoint_left.mpr ?_⟩
  rintro _ ⟨x, rfl⟩ ⟨y, h⟩
  cases h

private theorem trace_left (f : A → X) (g : B → Y) :
    inl ⁻¹' range (Sum.map f g) = range f := by
  ext x
  constructor
  · rintro ⟨a | b, h⟩
    · exact ⟨a, inl.inj h⟩
    · cases h
  rintro ⟨a, rfl⟩
  exact ⟨inl a, rfl⟩

private theorem trace_right (f : A → X) (g : B → Y) :
    inr ⁻¹' range (Sum.map f g) = range g := by
  ext y
  constructor
  · rintro ⟨a | b, h⟩
    · cases h
    · exact ⟨b, inr.inj h⟩
  rintro ⟨b, rfl⟩
  exact ⟨inr b, rfl⟩

variable [TopologicalSpace X] [TopologicalSpace Y]

/-- Openness of the two ranges is necessary and sufficient for openness in the sum. -/
theorem sum_open : IsOpen (range (Sum.map f g)) ↔ IsOpen (range f) ∧ IsOpen (range g) := by
  rw [isOpen_sum_iff, trace_left, trace_right]

/-- Closedness of the range is tested separately in the two components. -/
theorem sum_closed : IsClosed (range (Sum.map f g)) ↔ IsClosed (range f) ∧ IsClosed (range g) := by
  rw [isClosed_sum_iff, trace_left, trace_right]

/-- A sum of images is locally closed exactly when each image is locally closed. -/
theorem sum_locallyClosed : IsLocallyClosed (range (Sum.map f g)) ↔
    IsLocallyClosed (range f) ∧ IsLocallyClosed (range g) := by
  rw [isLocallyClosed_iff_isOpen_coborder, isOpen_sum_iff,
    ← IsOpenEmbedding.inl.coborder_preimage, ← IsOpenEmbedding.inr.coborder_preimage,
    trace_left, trace_right, ← isLocallyClosed_iff_isOpen_coborder,
    ← isLocallyClosed_iff_isOpen_coborder]

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem all_sum {S : Set (X ⊕ Y)} :
    S = univ ↔ inl ⁻¹' S = univ ∧ inr ⁻¹' S = univ := by
  simp only [eq_univ_iff_forall, Sum.forall, mem_preimage]

omit [TopologicalSpace X] [TopologicalSpace Y] in
/-- Missing a point in either summand makes the inclusion proper. -/
theorem sum_proper : range (Sum.map f g) ≠ univ ↔ range f ≠ univ ∨ range g ≠ univ := by
  rw [Ne, all_sum, trace_left, trace_right, not_and_or]

/-- Density of a sum is equivalent to density on both sides. -/
theorem sum_dense : DenseRange (Sum.map f g) ↔ DenseRange f ∧ DenseRange g := by
  change Dense (range (Sum.map f g)) ↔ Dense (range f) ∧ Dense (range g)
  simp only [dense_iff_closure_eq]
  rw [all_sum, IsOpenEmbedding.inl.isOpenMap.preimage_closure_eq_closure_preimage continuous_inl,
    IsOpenEmbedding.inr.isOpenMap.preimage_closure_eq_closure_preimage continuous_inr,
    trace_left, trace_right]

/-- The interior of the closure vanishes exactly when it vanishes on both sides. -/
theorem sum_nowhereDense : IsNowhereDense (range (Sum.map f g)) ↔
    IsNowhereDense (range f) ∧ IsNowhereDense (range g) := by
  have empty {S : Set (X ⊕ Y)} : S = ∅ ↔ inl ⁻¹' S = ∅ ∧ inr ⁻¹' S = ∅ := by
    simp only [eq_empty_iff_forall_notMem, Sum.forall, mem_preimage]
  simp only [IsNowhereDense]
  rw [empty,
    IsOpenEmbedding.inl.isOpenMap.preimage_interior_eq_interior_preimage continuous_inl,
    IsOpenEmbedding.inr.isOpenMap.preimage_interior_eq_interior_preimage continuous_inr,
    IsOpenEmbedding.inl.isOpenMap.preimage_closure_eq_closure_preimage continuous_inl,
    IsOpenEmbedding.inr.isOpenMap.preimage_closure_eq_closure_preimage continuous_inr,
    trace_left, trace_right]

/-- Compactness of the closure also passes in both directions, without separation axioms. -/
theorem sum_compactClosure : IsCompact (closure (range (Sum.map f g))) ↔
    IsCompact (closure (range f)) ∧ IsCompact (closure (range g)) := by
  rw [← trace_left f g, ← trace_right f g,
    ← IsOpenEmbedding.inl.isOpenMap.preimage_closure_eq_closure_preimage continuous_inl,
    ← IsOpenEmbedding.inr.isOpenMap.preimage_closure_eq_closure_preimage continuous_inr]
  generalize closure (range (Sum.map f g)) = S
  refine ⟨fun hc ↦ ⟨IsEmbedding.inl.isInducing.isCompact_preimage isClosed_range_inl hc,
    IsEmbedding.inr.isInducing.isCompact_preimage isClosed_range_inr hc⟩, fun ⟨hl, hr⟩ ↦ ?_⟩
  have he : inl '' (inl ⁻¹' S) ∪ inr '' (inr ⁻¹' S) = S := by
    refine Subset.antisymm (union_subset (image_preimage_subset _ _) (image_preimage_subset _ _)) ?_
    rintro (x | y) h
    · exact Or.inl ⟨x, h, rfl⟩
    · exact Or.inr ⟨y, h, rfl⟩
  rw [← he]
  exact (hl.image continuous_inl).union (hr.image continuous_inr)

end TopologyByExample.Subspaces
