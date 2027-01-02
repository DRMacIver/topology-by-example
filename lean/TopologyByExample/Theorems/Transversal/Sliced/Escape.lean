/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Finite.Lattice

/-!
# Thinning infinite subsets of distinct generators

A thinning that escapes each finite union of generators is still available
after restricting the underlying set and enumerating it without repetition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha.Transversal.Sliced

variable {X Y : Type*}

/-- Thin inside distinct generators so each finite union of generators misses a row. -/
def Escapes (F : Set (Set X)) : Prop :=
  ∀ b : ℕ → Set X, Injective b → (∀ n, b n ∈ F) →
    ∀ s : ℕ → Set X, (∀ n, s n ⊆ b n ∧ (s n).Infinite) →
    ∃ t : ℕ → Set X, (∀ n, t n ⊆ s n ∧ (t n).Infinite) ∧
      ∀ C : Set (Set X), C.Finite → C ⊆ F → ∃ n, Disjoint (t n) (⋃₀ C)

/-- The property passes to any subfamily of an injective pullback. -/
theorem Escapes.pullback {F : Set (Set X)} {G : Set (Set Y)} (h : Escapes F)
    {e : Y → X} (he : Injective e) (hg : ∀ B ∈ G, ∃ A ∈ F, e ⁻¹' A = B) : Escapes G := by
  intro b hb hm s hs
  choose a ha heq using fun n ↦ hg (b n) (hm n)
  have hi : Injective a := by
    intro m n hmn
    apply hb
    rw [← heq, ← heq, hmn]
  obtain ⟨t, ht, hu⟩ := h a hi ha (fun n ↦ e '' s n) fun n ↦
    ⟨image_subset_iff.mpr ((hs n).1.trans (heq n).symm.subset), (hs n).2.image he.injOn⟩
  refine ⟨fun n ↦ e ⁻¹' t n, fun n ↦ ?_, fun C hc hC ↦ ?_⟩
  · have hr := (ht n).1.trans (image_subset_range e (s n))
    refine ⟨fun y hy ↦ ?_, .of_image e ?_⟩
    · obtain ⟨z, hz, hzy⟩ := (ht n).1 hy
      exact he hzy ▸ hz
    rw [image_preimage_eq_of_subset hr]
    exact (ht n).2
  have := hc.to_subtype
  choose f hf hh using fun B : C ↦ hg B (hC B.property)
  obtain ⟨n, hn⟩ := hu (range f) (finite_range _) (range_subset_iff.mpr hf)
  refine ⟨n, disjoint_left.mpr ?_⟩
  intro y hy hcy
  obtain ⟨B, hB, hyB⟩ := mem_sUnion.mp hcy
  have h' : y ∈ e ⁻¹' f ⟨B, hB⟩ := (hh ⟨B, hB⟩).symm.subset hyB
  exact disjoint_left.mp hn hy (mem_sUnion.mpr ⟨_, mem_range_self _, h'⟩)

end TopologyByExample.Alpha.Transversal.Sliced
