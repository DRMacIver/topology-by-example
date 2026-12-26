/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Group.Basic
public import Mathlib.Data.Finset.Prod
public import Mathlib.Data.Finset.Range
public import Mathlib.Data.Finset.Union
import Mathlib.Tactic.Group

/-!
# Separated finite configurations in groups

Suppose finitely many left translates of UU⁻¹ cannot cover a group. Then
finitely many two-sided translates of U cannot cover it either. When U is
symmetric, one can therefore place countably many prescribed finite subsets
by right translation so that different sets remain U-separated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Banach

variable {G : Type*} [Group G] {U V : Set G}

/-- If finitely many left translates of V cannot cover the group and UU⁻¹ ⊆ V,
there is a point outside any prescribed finite union of two-sided translates of U. -/
theorem exists_outside_double_translates
    (hv : ∀ L : Finset G, ∃ g, ∀ l ∈ L, l * g ∉ V)
    (hu : ∀ u ∈ U, ∀ v ∈ U, u * v⁻¹ ∈ V) (L R : Finset G) :
    ∃ x, ∀ l ∈ L, ∀ r ∈ R, l * x * r⁻¹ ∉ U := by
  classical
  induction R using Finset.induction_on generalizing L with
  | empty => exact ⟨1, by simp⟩
  | insert r R _ ih =>
    obtain ⟨g, hg⟩ := hv L
    let L' := L ∪ (L ×ˢ L).image fun p ↦ p.1 * g * p.2
    obtain ⟨x, hx⟩ := ih L'
    by_cases h : ∀ l ∈ L, l * x * r⁻¹ ∉ U
    · refine ⟨x, fun l hl t ht ↦ ?_⟩
      rcases Finset.mem_insert.mp ht with rfl | ht
      · exact h l hl
      · exact hx l (Finset.mem_union_left _ hl) t ht
    push Not at h
    obtain ⟨a, ha, hax⟩ := h
    refine ⟨g * a * x, fun l hl t ht hlt ↦ ?_⟩
    rcases Finset.mem_insert.mp ht with rfl | ht
    · have hmem := hu _ hlt _ hax
      apply hg l hl
      rwa [show l * (g * a * x) * t⁻¹ * (a * x * t⁻¹)⁻¹ = l * g by group] at hmem
    · have hl' : l * g * a ∈ L' :=
        Finset.mem_union_right _ (Finset.mem_image.mpr
          ⟨(l, a), Finset.mem_product.mpr ⟨hl, ha⟩, rfl⟩)
      exact hx _ hl' t ht (by simpa only [mul_assoc] using hlt)

/-- Right-translate each of countably many finite subsets so distinct translates
are separated in the right uniformity. -/
theorem exists_separated_translates (hs : ∀ u ∈ U, u⁻¹ ∈ U)
    (h : ∀ L R : Finset G, ∃ x, ∀ l ∈ L, ∀ r ∈ R, l * x * r⁻¹ ∉ U)
    (A : ℕ → Finset G) :
    ∃ b : ℕ → G, ∀ i j, ∀ x ∈ A i, ∀ y ∈ A j, x * b i * (y * b j)⁻¹ ∈ U → i = j := by
  classical
  let prev (n : ℕ) (g : ∀ m, m < n → G) :=
    (Finset.range n).attach.biUnion fun m ↦
      (A m.val).image (fun y ↦ y * g m.val (Finset.mem_range.mp m.property))
  let step (n : ℕ) (g : ∀ m, m < n → G) := (h (A n) (prev n g)).choose
  let b (n : ℕ) : G := Nat.strongRecOn n step
  have hstep (n : ℕ) : b n = step n (fun m _ ↦ b m) := Nat.strongRecOn_eq step n
  have hsep (i j : ℕ) (hji : j < i) (x : G) (hx : x ∈ A i) (y : G) (hy : y ∈ A j) :
      x * b i * (y * b j)⁻¹ ∉ U := by
    have hy' : y * b j ∈ prev i (fun m _ ↦ b m) := by
      refine Finset.mem_biUnion.mpr ⟨⟨j, Finset.mem_range.mpr hji⟩, Finset.mem_attach _ _, ?_⟩
      exact Finset.mem_image.mpr ⟨y, hy, rfl⟩
    rw [hstep i]
    exact (h (A i) _).choose_spec x hx _ hy'
  refine ⟨b, fun i j x hx y hy hm ↦ ?_⟩
  rcases lt_trichotomy i j with hl | he | hg
  · exact (hsep j i hl y hy x hx (by simpa only [mul_inv_rev, inv_inv] using hs _ hm)).elim
  · exact he
  · exact (hsep i j hg x hx y hy hm).elim

end TopologyByExample.Banach
