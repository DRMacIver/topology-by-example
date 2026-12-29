/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.HomologySum

/-!
# Maps on two and four summands

On the disjoint union of the overlaps of a book the maps at the outer
spines act componentwise, while their images in the centre add.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function
open scoped ContinuousMap

namespace TopologyByExample.CWOctagon

attribute [local instance high] Prod.instModule

variable {ι X : Type} [TopologicalSpace X]
  {A Y : ι → Type} [∀ i, TopologicalSpace (A i)] [∀ i, TopologicalSpace (Y i)]

theorem hmap_collect (f : ∀ i, C(A i, X)) (n : ℕ) (i : ι) (x : H (A i) n) :
    hmap (collect f) n (hmap (summand A i) n x) = hmap (f i) n x := by
  rw [← hmap_comp]
  rfl

theorem hmap_family (f : ∀ i, C(A i, Y i)) (n : ℕ) (i : ι) (x : H (A i) n) :
    hmap (family f) n (hmap (summand A i) n x) = hmap (summand Y i) n (hmap (f i) n x) := by
  rw [← hmap_comp, ← hmap_comp]
  rfl

section Two

variable {B Z : Bool → Type} [∀ i, TopologicalSpace (B i)] [∀ i, TopologicalSpace (Z i)]

theorem two_collect (f : ∀ i, C(B i, X)) (n : ℕ) (x : H (B false) n) (y : H (B true) n) :
    hmap (collect f) n (twoH B n (x, y)) = hmap (f false) n x + hmap (f true) n y := by
  rw [twoH_apply, map_add, hmap_collect, hmap_collect]

theorem two_family (f : ∀ i, C(B i, Z i)) (n : ℕ) (x : H (B false) n) (y : H (B true) n) :
    hmap (family f) n (twoH B n (x, y)) = twoH Z n (hmap (f false) n x, hmap (f true) n y) := by
  rw [twoH_apply, map_add, hmap_family, hmap_family, twoH_apply]

theorem two_injective (f : ∀ i, C(B i, Z i)) (n : ℕ) (h : ∀ i, Injective (hmap (f i) n)) :
    Injective (hmap (family f) n) := by
  intro u v he
  obtain ⟨⟨x, y⟩, rfl⟩ := (twoH B n).surjective u
  obtain ⟨⟨s, t⟩, rfl⟩ := (twoH B n).surjective v
  rw [two_family, two_family, (twoH Z n).injective.eq_iff, Prod.mk.injEq] at he
  rw [h _ he.1, h _ he.2]

theorem two_surjective (f : ∀ i, C(B i, Z i)) (n : ℕ) (h : ∀ i, Surjective (hmap (f i) n)) :
    Surjective (hmap (family f) n) := by
  intro u
  obtain ⟨⟨x, y⟩, rfl⟩ := (twoH Z n).surjective u
  obtain ⟨s, rfl⟩ := h false x
  obtain ⟨t, rfl⟩ := h true y
  exact ⟨_, two_family _ _ s t⟩

end Two

section Four

variable {B Z : Bool × Bool → Type} [∀ i, TopologicalSpace (B i)] [∀ i, TopologicalSpace (Z i)]

theorem four_collect (f : ∀ i, C(B i, X)) (n : ℕ) (x : H (B (false, false)) n)
    (y : H (B (false, true)) n) (z : H (B (true, false)) n) (w : H (B (true, true)) n) :
    hmap (collect f) n (fourH B n ((x, y), z, w)) =
      (hmap (f (false, false)) n x + hmap (f (false, true)) n y) +
      (hmap (f (true, false)) n z + hmap (f (true, true)) n w) := by
  simp only [fourH_apply, map_add, hmap_collect]

theorem four_family (f : ∀ i, C(B i, Z i)) (n : ℕ) (x : H (B (false, false)) n)
    (y : H (B (false, true)) n) (z : H (B (true, false)) n) (w : H (B (true, true)) n) :
    hmap (family f) n (fourH B n ((x, y), z, w)) =
      fourH Z n ((hmap (f (false, false)) n x, hmap (f (false, true)) n y),
        hmap (f (true, false)) n z, hmap (f (true, true)) n w) := by
  simp only [fourH_apply, map_add, hmap_family]

theorem four_injective (f : ∀ i, C(B i, Z i)) (n : ℕ) (h : ∀ i, Injective (hmap (f i) n)) :
    Injective (hmap (family f) n) := by
  intro u v he
  obtain ⟨⟨⟨x, y⟩, z, w⟩, rfl⟩ := (fourH B n).surjective u
  obtain ⟨⟨⟨s, t⟩, a, b⟩, rfl⟩ := (fourH B n).surjective v
  simp only [four_family, (fourH Z n).injective.eq_iff, Prod.mk.injEq] at he
  rw [h _ he.1.1, h _ he.1.2, h _ he.2.1, h _ he.2.2]

theorem four_surjective (f : ∀ i, C(B i, Z i)) (n : ℕ) (h : ∀ i, Surjective (hmap (f i) n)) :
    Surjective (hmap (family f) n) := by
  intro u
  obtain ⟨⟨⟨x, y⟩, z, w⟩, rfl⟩ := (fourH Z n).surjective u
  obtain ⟨a, rfl⟩ := h (false, false) x
  obtain ⟨b, rfl⟩ := h (false, true) y
  obtain ⟨c, rfl⟩ := h (true, false) z
  obtain ⟨d, rfl⟩ := h (true, true) w
  exact ⟨_, four_family _ _ a b c d⟩

end Four

end TopologyByExample.CWOctagon
