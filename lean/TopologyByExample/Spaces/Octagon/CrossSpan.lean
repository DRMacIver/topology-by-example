/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Cross

/-!
# Single-row products

When only one bidegree contributes in a fixed dimension, crossing with a
generator of the right group is onto. When no bidegree contributes the
homology in that dimension vanishes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function
open scoped ContinuousMap

namespace TopologyByExample.CWOctagon

open Kunneth

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  {ι κ : ℕ → Type} (b : ∀ i, Module.Basis (ι i) ℤ (H X i))
  (c : ∀ j, Module.Basis (κ j) ℤ (H Y j))

theorem transport_zero {n m : ℕ} (e : m = n) :
    (e ▸ (0 : H X m) : H X n) = 0 := by subst n; rfl

include b c

theorem product_span (n : ℕ) (S : Submodule ℤ (H (X × Y) n))
    (h : ∀ i j (he : i + j = n) (x : H X i) (y : H Y j),
      (he ▸ cross X Y i j x y : H (X × Y) n) ∈ S) :
    ∀ z, z ∈ S := by
  have hs : Submodule.span ℤ (Set.range (Kunneth.basis b c n)) ≤ S := by
    apply Submodule.span_le.mpr
    rintro _ ⟨⟨⟨⟨i, j⟩, he⟩, s, t⟩, rfl⟩
    change i + j = n at he
    subst n
    rw [Kunneth.basis_apply]
    exact h i j rfl _ _
  rw [Module.Basis.span_eq] at hs
  exact fun _ ↦ hs (Submodule.mem_top)

theorem along_surjective (i j : ℕ) {y : H Y j} (hy : Generator y)
    (h : ∀ a d : ℕ, a + d = i + j →
      a = i ∨ Subsingleton (H X a) ∨ Subsingleton (H Y d)) :
    Surjective (along X i y) := by
  intro z
  change z ∈ LinearMap.range (along X i y)
  apply product_span b c
  intro a d he x w
  rcases h a d he with ha | hx | hw
  · obtain rfl : a = i := ha
    obtain rfl : d = j := Nat.add_left_cancel he
    obtain ⟨k, rfl⟩ := hy.2 w
    refine ⟨k • x, ?_⟩
    change along X _ _ _ = cross _ _ _ _ _ (k • y)
    rw [map_zsmul, map_zsmul, along_apply]
  · rw [Subsingleton.elim x 0, map_zero, LinearMap.zero_apply]
    rw [transport_zero]
    exact (LinearMap.range (along X i y)).zero_mem
  rw [Subsingleton.elim w 0, map_zero]
  rw [transport_zero]
  exact (LinearMap.range (along X i y)).zero_mem

theorem product_vanish (n : ℕ)
    (h : ∀ a d : ℕ, a + d = n → Subsingleton (H X a) ∨ Subsingleton (H Y d)) :
    Subsingleton (H (X × Y) n) := by
  have hz : ∀ z : H (X × Y) n, z ∈ (⊥ : Submodule ℤ (H (X × Y) n)) := by
    apply product_span b c
    intro a d he x y
    obtain hs | hs := h a d he
    · subst n
      rw [Subsingleton.elim x 0]
      simp
    subst n
    rw [Subsingleton.elim y 0]
    simp
  simp only [Submodule.mem_bot] at hz
  exact ⟨fun x y ↦ (hz x).trans (hz y).symm⟩

end TopologyByExample.CWOctagon
