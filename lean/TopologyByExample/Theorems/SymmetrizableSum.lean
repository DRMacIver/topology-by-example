/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Develop

/-!
# Symmetrizability of disjoint sums

Symmetric balls restrict to open subspaces. On a disjoint sum we can use
the balls of each summand unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Develop

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- An open subspace of a symmetrizable space is symmetrizable. -/
theorem symmetrizable_of_isOpenEmbedding [Symmetrizable Y] {f : X → Y}
    (hf : IsOpenEmbedding f) : Symmetrizable X := by
  obtain ⟨B, hr, hs, ha, hd, ho⟩ := Symmetrizable.out (X := Y)
  refine ⟨fun n x ↦ f ⁻¹' B n (f x), fun n x ↦ hr n _, fun n x y ↦ hs n _ _,
    fun x _ _ h ↦ preimage_mono (ha _ h), fun x y h ↦ hf.injective (hd _ _ h), ?_⟩
  intro U
  rw [hf.isOpen_iff_image_isOpen, ho]
  constructor
  · intro h x hx
    obtain ⟨n, hn⟩ := h _ (mem_image_of_mem f hx)
    exact ⟨n, fun _ hy ↦ hf.injective.mem_set_image.mp (hn hy)⟩
  · rintro h _ ⟨x, hx, rfl⟩
    obtain ⟨n, hn⟩ := h x hx
    obtain ⟨m, hm⟩ := (ho _).mp hf.isOpen_range _ (mem_range_self x)
    refine ⟨max n m, fun y hy ↦ ?_⟩
    obtain ⟨z, rfl⟩ := hm (ha _ (le_max_right n m) hy)
    exact mem_image_of_mem f (hn (ha _ (le_max_left n m) hy))

/-- A disjoint sum is symmetrizable if and only if each summand is. -/
theorem symmetrizable_sum_iff :
    Symmetrizable (X ⊕ Y) ↔ Symmetrizable X ∧ Symmetrizable Y := by
  constructor
  · intro h
    exact ⟨symmetrizable_of_isOpenEmbedding (IsOpenEmbedding.inl (Y := Y)),
      symmetrizable_of_isOpenEmbedding (IsOpenEmbedding.inr (X := X))⟩
  rintro ⟨hx, hy⟩
  obtain ⟨B, br, bs, ba, bd, bo⟩ := hx.out
  obtain ⟨C, cr, cs, ca, cd, co⟩ := hy.out
  let D (n : ℕ) : X ⊕ Y → X ⊕ Y → Prop
    | .inl x, .inl y => y ∈ B n x
    | .inr x, .inr y => y ∈ C n x
    | _, _ => False
  refine ⟨fun n x ↦ {y | D n x y}, ?_, ?_, ?_, ?_, ?_⟩
  · rintro n (x | x)
    · exact br n x
    · exact cr n x
  · rintro n (x | x) (y | y) h
    · exact bs n x y h
    · exact False.elim h
    · exact False.elim h
    · exact cs n x y h
  · rintro (x | x) i j hij (y | y) h
    · exact ba x hij h
    · exact False.elim h
    · exact False.elim h
    · exact ca x hij h
  · rintro (x | x) (y | y) h
    · exact congrArg Sum.inl (bd x y h)
    · exact False.elim (h 0)
    · exact False.elim (h 0)
    · exact congrArg Sum.inr (cd x y h)
  · intro U
    rw [isOpen_sum_iff, bo, co]
    constructor
    · rintro ⟨hl, hr⟩ (x | x) hx
      · obtain ⟨n, hn⟩ := hl x hx
        refine ⟨n, ?_⟩
        rintro (y | y) h
        · exact hn h
        · exact False.elim h
      · obtain ⟨n, hn⟩ := hr x hx
        refine ⟨n, ?_⟩
        rintro (y | y) h
        · exact False.elim h
        · exact hn h
    · intro h
      constructor
      · intro x hx
        obtain ⟨n, hn⟩ := h (.inl x) hx
        exact ⟨n, fun y hy ↦ hn (a := .inl y) hy⟩
      · intro x hx
        obtain ⟨n, hn⟩ := h (.inr x) hx
        exact ⟨n, fun y hy ↦ hn (a := .inr y) hy⟩

end TopologyByExample.Develop
