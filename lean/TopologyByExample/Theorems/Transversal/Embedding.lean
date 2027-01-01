/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Basic
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Heredity of the transversal dichotomies

An injection preserving and reflecting convergence of sets takes each
matrix to a matrix with exactly the same thinning problems.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {x : X} {y : Y}
  {f : Y → X}

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem thin_image {s : ℕ → Set Y} {t : ℕ → Set X} (hi : Injective f)
    (ht : ∀ n, t n ⊆ f '' s n) (hin : ∀ n, (t n).Infinite) :
    (∀ n, f ⁻¹' t n ⊆ s n) ∧ (∀ n, (f ⁻¹' t n).Infinite) := by
  have he (n) := image_preimage_eq_of_subset ((ht n).trans (image_subset_range _ _))
  exact ⟨fun n ↦ (image_subset_image_iff hi).mp ((he n).subset.trans (ht n)),
    fun n ↦ .of_image f (by rw [he]; exact hin n)⟩

/-- Restriction along a map preserving and reflecting convergence of sets. -/
theorem FullAt.restrict (h : FullAt x) (hi : Injective f)
    (hc : ∀ A : Set Y, Converges x (f '' A) ↔ Converges y A) : FullAt y := by
  intro s hs hd ht
  have hh : ∀ t : ℕ → Set X, (∀ n, t n ⊆ f '' s n) → (∀ n, (t n).Infinite) →
      univ ∈ rowIdeal .hit x t := by
    intro t hsub hin
    obtain ⟨h₁, h₂⟩ := thin_image hi hsub hin
    obtain ⟨A, ha, hm⟩ := ht _ h₁ h₂
    refine ⟨f '' A, (hc _).mpr ha, fun n hn ↦ ?_⟩
    obtain ⟨z, hz, hza⟩ := hm n hn
    exact ⟨f z, hz, mem_image_of_mem _ hza⟩
  obtain ⟨A, ha, hm⟩ := h (fun i ↦ f '' s i)
    (fun i ↦ ⟨(hs i).1.image f, (hs i).2.1.image hi.injOn, (hc _).mpr (hs i).2.2⟩)
    (fun _ _ hij ↦ disjoint_image_of_injective hi (hd hij)) hh
  refine ⟨f ⁻¹' A, (hc _).mp (ha.subset (image_preimage_subset _ _)), ?_⟩
  simpa only [Captures, ← image_sdiff_preimage, finite_image_iff hi.injOn] using hm

/-- Restriction of the partial dichotomy along an injection. -/
theorem PartialAt.restrict (h : PartialAt x) (hi : Injective f)
    (hc : ∀ A : Set Y, Converges x (f '' A) ↔ Converges y A) : PartialAt y := by
  intro s hs hd ht
  have hh : ∀ t : ℕ → Set X, (∀ n, t n ⊆ f '' s n) → (∀ n, (t n).Infinite) →
      ∃ A, Converges x A ∧ Captures t A .four := by
    intro t hsub hin
    obtain ⟨h₁, h₂⟩ := thin_image hi hsub hin
    obtain ⟨A, ha, hm⟩ := ht _ h₁ h₂
    refine ⟨f '' A, (hc _).mpr ha, ?_⟩
    simp only [Captures] at hm ⊢
    apply hm.mono
    rintro n ⟨z, hz, hza⟩
    exact ⟨f z, hz, mem_image_of_mem _ hza⟩
  obtain ⟨A, ha, hm⟩ := h (fun i ↦ f '' s i)
    (fun i ↦ ⟨(hs i).1.image f, (hs i).2.1.image hi.injOn, (hc _).mpr (hs i).2.2⟩)
    (fun _ _ hij ↦ disjoint_image_of_injective hi (hd hij)) hh
  refine ⟨f ⁻¹' A, (hc _).mp (ha.subset (image_preimage_subset _ _)), ?_⟩
  simpa only [Captures, ← image_inter_preimage, infinite_image_iff hi.injOn] using hm

/-- The full dichotomy is hereditary. -/
theorem FullTransversalDichotomy.of_embedding (h : FullTransversalDichotomy X)
    (hf : IsEmbedding f) : FullTransversalDichotomy Y :=
  ⟨fun y ↦ (h.out (f y)).restrict hf.injective (converges_image_iff hf rfl)⟩

/-- Invariance of the full transversal dichotomy under homeomorphisms. -/
theorem fullTransversalDichotomy_iff (e : X ≃ₜ Y) :
    FullTransversalDichotomy X ↔ FullTransversalDichotomy Y :=
  ⟨fun h ↦ h.of_embedding e.symm.isEmbedding, fun h ↦ h.of_embedding e.isEmbedding⟩

/-- It suffices to check the full dichotomy at the only possible nonisolated point. -/
theorem full_iff_at (ho : ∀ y ≠ x, IsOpen ({y} : Set X)) :
    FullTransversalDichotomy X ↔ FullAt x := by
  refine ⟨fun h ↦ h.out x, fun h ↦ ⟨?_⟩⟩
  intro y
  by_cases hy : y = x
  · exact hy.symm ▸ h
  intro s hs
  exact ((hs 0).2.1 (((hs 0).2.2 _ ((ho y hy).mem_nhds rfl)).of_sdiff
    (finite_singleton y))).elim

/-- The partial dichotomy is hereditary. -/
theorem PartialTransversalDichotomy.of_embedding (h : PartialTransversalDichotomy X)
    (hf : IsEmbedding f) : PartialTransversalDichotomy Y :=
  ⟨fun y ↦ (h.out (f y)).restrict hf.injective (converges_image_iff hf rfl)⟩

/-- Invariance of the partial transversal dichotomy under homeomorphisms. -/
theorem partialTransversalDichotomy_iff (e : X ≃ₜ Y) :
    PartialTransversalDichotomy X ↔ PartialTransversalDichotomy Y :=
  ⟨fun h ↦ h.of_embedding e.symm.isEmbedding, fun h ↦ h.of_embedding e.isEmbedding⟩

/-- It suffices to check the partial dichotomy at the only possible nonisolated point. -/
theorem partial_iff_at (ho : ∀ y ≠ x, IsOpen ({y} : Set X)) :
    PartialTransversalDichotomy X ↔ PartialAt x := by
  refine ⟨fun h ↦ h.out x, fun h ↦ ⟨?_⟩⟩
  intro y
  by_cases hy : y = x
  · exact hy.symm ▸ h
  intro s hs
  exact ((hs 0).2.1 (((hs 0).2.2 _ ((ho y hy).mem_nhds rfl)).of_sdiff
    (finite_singleton y))).elim

end TopologyByExample.Alpha
