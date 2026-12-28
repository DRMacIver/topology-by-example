/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.TinyBundle055

/-!
# A discrete pair and point stabilizers

In the sum of a space without clopen singletons and a discrete pair,
the two summands are invariant under homeomorphisms. This preserves
the four group laws, while a swap and any nonidentity homeomorphism
of the original space give nontrivial stabilizers at all points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.CoreSymmetry

open HomeoGroups

namespace PairSum

variable {X : Type*} [TopologicalSpace X]

theorem clopen_right (b : Bool) : IsClopen ({Sum.inr b} : Set (X ⊕ Bool)) := by
  rw [← image_singleton]
  exact ⟨IsClosedEmbedding.inr.isClosedMap _ isClosed_singleton,
    IsOpenEmbedding.inr.isOpenMap _ (isOpen_discrete _)⟩

theorem no_chain (h : ¬ ∃ y : ℕ → X, ∀ i, y i ⤳ y (i + 1) ∧ y i ≠ y (i + 1)) :
    ¬ ∃ y : ℕ → X ⊕ Bool, ∀ i, y i ⤳ y (i + 1) ∧ y i ≠ y (i + 1) := by
  rintro ⟨y, hy⟩
  have hl (i : ℕ) : ∃ x, y i = Sum.inl x := by
    cases he : y i with
    | inl x => exact ⟨x, rfl⟩
    | inr b =>
      have hz := (hy i).1.mem_closed (clopen_right b).1 (mem_singleton_iff.mpr he)
      exact ((hy i).2 (he.trans (mem_singleton_iff.mp hz).symm)).elim
  choose z hz using hl
  apply h
  refine ⟨z, fun i ↦ ?_⟩
  obtain ⟨hs, hn⟩ := hy i
  rw [hz, hz] at hs hn
  exact ⟨IsOpenEmbedding.inl.isInducing.specializes_iff.mp hs, fun h ↦ hn (congrArg _ h)⟩

theorem stabilizers (h : ∃ e : X ≃ₜ X, e ≠ Homeomorph.refl _) :
    ∀ x : X ⊕ Bool, ∃ e : (X ⊕ Bool) ≃ₜ (X ⊕ Bool), e x = x ∧ e ≠ Homeomorph.refl _ := by
  rintro (x | b)
  · obtain ⟨e, he, -⟩ := bool_uniquelyHomogeneous.out false true
    refine ⟨sumMapRight e, rfl, fun heq ↦ ?_⟩
    have hf : e false = false := Sum.inr_injective
      (DFunLike.congr_fun heq (Sum.inr false))
    exact Bool.false_ne_true (hf.symm.trans he)
  · obtain ⟨e, he⟩ := h
    refine ⟨sumMapLeft e, rfl, fun heq ↦ he ?_⟩
    ext x
    exact Sum.inl_injective (DFunLike.congr_fun heq (Sum.inl x))

variable (hn : ∀ x : X, ¬ IsClopen ({x} : Set X))

include hn

private theorem left_mem (e : (X ⊕ Bool) ≃ₜ (X ⊕ Bool)) (x : X) :
    e (Sum.inl x) ∈ range Sum.inl := by
  cases he : e (Sum.inl x) with
  | inl z => exact mem_range_self z
  | inr b =>
    have h := (clopen_right b).preimage (e.continuous.comp continuous_inl)
    have eq : (e ∘ Sum.inl) ⁻¹' {Sum.inr b} = {x} := by
      ext z
      rw [mem_preimage, mem_singleton_iff, mem_singleton_iff, comp_apply, ← he,
        e.injective.eq_iff, Sum.inl.injEq]
    rw [eq] at h
    exact (hn x h).elim

theorem invariant (e : (X ⊕ Bool) ≃ₜ (X ⊕ Bool)) :
    e '' range Sum.inl = range Sum.inl := by
  refine Subset.antisymm (image_subset_iff.mpr ?_) ?_
  · rintro _ ⟨x, rfl⟩
    exact left_mem hn e x
  · rintro _ ⟨x, rfl⟩
    exact ⟨_, left_mem hn e.symm x, e.apply_symm_apply _⟩

theorem abelian : AbelianHomeomorphismGroup (X ⊕ Bool) ↔ AbelianHomeomorphismGroup X := by
  have := bool_abelian
  exact ⟨fun _ ↦ (sum_abelian_reflects (Y := Bool)).1, fun _ ↦ sum_abelian_of_inv (invariant hn)⟩

theorem countable :
    CountableHomeomorphismGroup (X ⊕ Bool) ↔ CountableHomeomorphismGroup X := by
  have : FiniteHomeomorphismGroup Bool := finite_finiteHomeomorphismGroup
  have : CountableHomeomorphismGroup Bool := finiteHomeomorphismGroup_countableHomeomorphismGroup
  exact ⟨fun _ ↦ (sum_countableHomeo_reflects (Y := Bool)).1,
    fun _ ↦ sum_countableHomeo_of_inv (invariant hn)⟩

theorem torsion : TorsionHomeomorphismGroup (X ⊕ Bool) ↔ TorsionHomeomorphismGroup X := by
  have : FiniteHomeomorphismGroup Bool := finite_finiteHomeomorphismGroup
  have : TorsionHomeomorphismGroup Bool := finiteHomeomorphismGroup_torsionHomeomorphismGroup
  exact ⟨fun _ ↦ (sum_torsion_reflects (Y := Bool)).1, fun _ ↦ sum_torsion_of_inv (invariant hn)⟩

theorem compactOpen : CompactOpenHomeoGroup (X ⊕ Bool) ↔ CompactOpenHomeoGroup X := by
  have : CompactOpenHomeoGroup Bool := discrete_compactOpenHomeoGroup
  exact ⟨fun _ ↦ sum_compactOpenHomeoGroup_reflects_left (Y := Bool),
    fun _ ↦ sum_compactOpenHomeoGroup_of_inv (invariant hn)⟩

end PairSum

end TopologyByExample.CoreSymmetry
