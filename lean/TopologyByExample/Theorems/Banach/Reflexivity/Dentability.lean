/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Basic
public import TopologyByExample.Theorems.Banach.Reflexivity.CountableSlice

/-!
# Dentability of relatively weakly compact sets

The weak closure of a countable set lies in its norm-closed linear span,
hence is norm separable. Under relative weak compactness the closure
admits small slices, which restrict to nonempty slices on the countable
set by weak density. The countable reduction completes the proof.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace Bornology

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Weak closure preserves norm separability. -/
theorem isSeparable_weak_closure {s : Set E} (hs : IsSeparable s) :
    IsSeparable ((toWeakSpace ℝ E) ⁻¹' closure (toWeakSpace ℝ E '' s)) := by
  let W := (Submodule.span ℝ s).topologicalClosure
  have hsub : s ⊆ W := fun _ hx ↦ (Submodule.span ℝ s).le_topologicalClosure
    (Submodule.subset_span hx)
  have hc := isClosed_weak_image (Submodule.isClosed_topologicalClosure _) W.convex
  exact (hs.span (R := ℝ)).closure.mono fun _ hx ↦
    (toWeakSpace ℝ E).injective.mem_set_image.mp (closure_minimal (image_mono hsub) hc hx)

/-- For a nonempty weakly compact set, each functional attains its maximum. -/
theorem exists_max_of_isCompact_weak {s : Set E} (hs : s.Nonempty)
    (hc : IsCompact (toWeakSpace ℝ E '' s)) (f : StrongDual ℝ E) :
    ∃ x ∈ s, ∀ y ∈ s, f y ≤ f x := by
  have h : Continuous fun y : WeakSpace ℝ E ↦ WeakSpace.pairing ℝ E y f := by fun_prop
  obtain ⟨_, ⟨x, hx, rfl⟩, hmax⟩ := hc.exists_isMaxOn (hs.image _) h.continuousOn
  exact ⟨x, hx, fun y hy ↦ hmax (mem_image_of_mem _ hy)⟩

/-- Small slices of the weak closure give small slices of the set. -/
theorem HasSmallSlices.of_weak_closure {s : Set E}
    (h : HasSmallSlices ((toWeakSpace ℝ E) ⁻¹' closure (toWeakSpace ℝ E '' s))) :
    HasSmallSlices s := by
  intro ε hε
  obtain ⟨f, a, ⟨x, hx, hfx⟩, hd⟩ := h ε hε
  have hc : Continuous fun y : WeakSpace ℝ E ↦ WeakSpace.pairing ℝ E y f := by fun_prop
  change toWeakSpace ℝ E x ∈ closure (toWeakSpace ℝ E '' s) at hx
  obtain ⟨_, hy, y, hys, rfl⟩ := mem_closure_iff.mp hx _ (isOpen_lt (continuous_const (y := a)) hc)
    hfx
  have hsub : s ⊆ (toWeakSpace ℝ E) ⁻¹' closure (toWeakSpace ℝ E '' s) :=
    fun z hz ↦ show toWeakSpace ℝ E z ∈ closure (toWeakSpace ℝ E '' s) from
      subset_closure (mem_image_of_mem (toWeakSpace ℝ E) hz)
  exact ⟨f, a, ⟨y, hys, hy⟩, fun z hz h₁ w hw ↦ hd _ (hsub hz) h₁ _ (hsub hw)⟩

/-- Every nonempty relatively weakly compact set has nonempty slices
of arbitrarily small norm diameter. -/
theorem hasSmallSlices_of_isCompact_weak_closure {s : Set E} (hs : s.Nonempty)
    (hc : IsCompact (closure (toWeakSpace ℝ E '' s))) : HasSmallSlices s := by
  refine hasSmallSlices_of_forall_countable hs fun t ht hct hnt ↦ ?_
  apply HasSmallSlices.of_weak_closure
  apply hasSmallSlices_of_separable_of_max (isSeparable_weak_closure hct.isSeparable)
  apply exists_max_of_isCompact_weak
  · obtain ⟨x, hx⟩ := hnt
    exact ⟨x, show toWeakSpace ℝ E x ∈ closure (toWeakSpace ℝ E '' t) from
      subset_closure (mem_image_of_mem (toWeakSpace ℝ E) hx)⟩
  rw [image_preimage_eq _ (toWeakSpace ℝ E).surjective]
  exact hc.of_isClosed_subset isClosed_closure (closure_mono (image_mono ht))

/-- Every nonempty bounded set in a reflexive space has small slices. -/
theorem IsReflexive.hasSmallSlices (h : IsReflexive E) {s : Set E} (hs : s.Nonempty)
    (hb : IsBounded s) : HasSmallSlices s :=
  hasSmallSlices_of_isCompact_weak_closure hs (h.isCompact_weak_closure hb)

end TopologyByExample.Banach
