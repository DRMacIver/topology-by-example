/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.13: an intermediate set of the same cardinality

Halbeisen 3.13. Given three sets with `A₀ ⊆ A₁ ⊆ A`, if `A` and `A₀` have the same cardinality, then `A`
and `A₁` have the same cardinality. The sets are subsets of one type `α`, and the cardinality of a set is
Mathlib's `Cardinal.mk` on its coercion to a type, so equality of cardinalities is `Cardinal.mk A = Cardinal.mk A₀`
and its conclusion is the analogous equality with `A₁`. The statement is the book's, with no hypothesis added:
the sets are arbitrary, so the result is stated at universe `u`. The proof follows the book's construction: a bijection from `A` onto `A₀`
is iterated from the complement `A \ A₁`, the union of the iterates is removed and the bijection applied there,
and the resulting map is an injection of `A` onto `A₁`.

The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.13. If `A₀ ⊆ A₁ ⊆ A` and `A` has the same cardinality as `A₀`, then `A` has the same
cardinality as `A₁`. -/
theorem mk_eq_of_mk_eq_of_subset_subset {α : Type u} (A₀ A₁ A : Set α)
    (h₀₁ : A₀ ⊆ A₁) (h₁A : A₁ ⊆ A) (h : Cardinal.mk A = Cardinal.mk A₀) :
    Cardinal.mk A = Cardinal.mk A₁ := by
  classical
  obtain ⟨e⟩ := Cardinal.eq.1 h
  -- A bijection `g` from `A` onto `A₀`, given by the hypothesis (only its values on `A` matter).
  obtain ⟨g, hgA, hgInj⟩ : ∃ g : α → α, (∀ x ∈ A, g x ∈ A₀) ∧ Set.InjOn g A := by
    refine ⟨fun x => if hx : x ∈ A then (e ⟨x, hx⟩ : α) else x, ?_, ?_⟩
    · intro x hx
      simp only [hx]
      exact (e ⟨x, hx⟩).2
    · intro x hx y hy hxy
      simp only [hx, hy] at hxy
      exact congrArg Subtype.val (e.injective (Subtype.ext hxy))
  -- The sets `S n` are the iterates of `D ↦ g[D]` starting from `C = A \ A₁`.
  obtain ⟨S, hS0, hSsucc⟩ : ∃ S : ℕ → Set α, S 0 = A \ A₁ ∧ ∀ n, S (n + 1) = g '' S n :=
    ⟨fun n => (Set.image g)^[n] (A \ A₁), rfl, fun n => Function.iterate_succ_apply' _ _ _⟩
  -- `Cb` is the union of the `S n`.
  obtain ⟨Cb, hCb⟩ : ∃ Cb : Set α, ∀ x, x ∈ Cb ↔ ∃ n, x ∈ S n :=
    ⟨⋃ n, S n, fun x => by simp⟩
  have hSA : ∀ n, S n ⊆ A := by
    intro n
    induction n with
    | zero => rw [hS0]; exact Set.sdiff_subset
    | succ n ih =>
      rw [hSsucc]
      rintro _ ⟨y, hy, rfl⟩
      exact h₁A (h₀₁ (hgA y (ih hy)))
  have hCbA : ∀ x ∈ Cb, x ∈ A := by
    intro x hx
    obtain ⟨n, hn⟩ := (hCb x).1 hx
    exact hSA n hn
  -- `g` maps `Cb` into `Cb`, and into `A₀ ⊆ A₁`.
  have hgCb : ∀ y ∈ Cb, g y ∈ Cb ∧ g y ∈ A₁ := by
    intro y hy
    obtain ⟨n, hn⟩ := (hCb y).1 hy
    refine ⟨(hCb (g y)).2 ⟨n + 1, ?_⟩, h₀₁ (hgA y (hCbA y hy))⟩
    rw [hSsucc]
    exact ⟨y, hn, rfl⟩
  -- Every point of `Cb` outside `C` is the image of a point of `Cb`.
  have hCbC : ∀ x ∈ Cb, x ∈ A₁ → ∃ y ∈ Cb, g y = x := by
    intro x hx hx1
    obtain ⟨n, hn⟩ := (hCb x).1 hx
    cases n with
    | zero =>
      rw [hS0] at hn
      exact absurd hx1 hn.2
    | succ m =>
      rw [hSsucc] at hn
      obtain ⟨y, hy, rfl⟩ := hn
      exact ⟨y, (hCb y).2 ⟨m, hy⟩, rfl⟩
  -- The map `F`: `g` on `Cb`, the identity elsewhere.
  obtain ⟨F, hFCb, hFout⟩ : ∃ F : α → α, (∀ x ∈ Cb, F x = g x) ∧ (∀ x, x ∉ Cb → F x = x) :=
    ⟨fun x => if x ∈ Cb then g x else x, fun x hx => by simp [hx], fun x hx => by simp [hx]⟩
  have hFA : F '' A = A₁ := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      by_cases hyC : y ∈ Cb
      · rw [hFCb y hyC]
        exact (hgCb y hyC).2
      · rw [hFout y hyC]
        by_contra hnot
        -- `y ∈ A \ A₁` would force `y ∈ Cb`
        have hyS : y ∈ S 0 := by
          rw [hS0]
          exact ⟨hy, hnot⟩
        exact hyC ((hCb y).2 ⟨0, hyS⟩)
    · intro hx
      by_cases hxC : x ∈ Cb
      · obtain ⟨y, hy, hyx⟩ := hCbC x hxC hx
        exact ⟨y, hCbA y hy, by rw [hFCb y hy, hyx]⟩
      · exact ⟨x, h₁A hx, hFout x hxC⟩
  have hFinj : Set.InjOn F A := by
    intro x hx y hy hxy
    by_cases hxC : x ∈ Cb <;> by_cases hyC : y ∈ Cb
    · rw [hFCb x hxC, hFCb y hyC] at hxy
      exact hgInj hx hy hxy
    · have h1 : F x ∈ Cb := by
        rw [hFCb x hxC]
        exact (hgCb x hxC).1
      have h2 : F y ∉ Cb := by
        rw [hFout y hyC]
        exact hyC
      rw [hxy] at h1
      exact absurd h1 h2
    · have h1 : F y ∈ Cb := by
        rw [hFCb y hyC]
        exact (hgCb y hyC).1
      have h2 : F x ∉ Cb := by
        rw [hFout x hxC]
        exact hxC
      rw [← hxy] at h1
      exact absurd h1 h2
    · rw [hFout x hxC, hFout y hyC] at hxy
      exact hxy
  rw [← hFA]
  exact (Cardinal.mk_image_eq_of_injOn F A hFinj).symm

end Halbeisen
