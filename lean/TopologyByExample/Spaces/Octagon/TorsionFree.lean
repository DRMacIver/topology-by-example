/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.SaturatedRows

/-!
# Torsion-free integral homology of the octagon

In degree two the relations are all classes in the summand carried by
a point of the book. In higher degrees use the projections onto the
three summands carried by neighbouring pairs of pages and the integral
kernel calculation. Thus the relation subgroup is saturated in every
positive degree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function
open scoped ContinuousMap

namespace TopologyByExample.CWOctagon.Octagon

open Bridge

theorem central_cancel (n : ℕ) (x y : H (Surface × Book) n) {k : ℕ} (hk : k ≠ 0)
    (h : k • x = k • y) : x = y := by
  have := book_product_free Surface.bases n
  exact sub_eq_zero.mp (noTorsion_of_free (x - y) k hk (by rw [nsmul_sub, h, sub_self]))

theorem saturated_high (n : ℕ) : saturated (collect inner) (family outer) (n + 3) := by
  intro u k hk h
  obtain ⟨a, b, c, he, h⟩ := (relation_high n _).mp h
  let A (i : Fin 3) := Book.highRow Surface.bases n i u
  have ha : a = k • A 0 := by
    have h₁ := congrArg (Book.highRow Surface.bases n 0) he
    rwa [Book.row_first, map_nsmul] at h₁
  have hb : b = k • A 1 := by
    have h₁ := congrArg (Book.highRow Surface.bases n 1) he
    rwa [Book.row_second, map_nsmul] at h₁
  have hc : c = k • A 2 := by
    have h₁ := congrArg (Book.highRow Surface.bases n 2) he
    rwa [Book.row_third, map_nsmul] at h₁
  subst a b c
  refine (relation_high n _).mpr ⟨A 0, A 1, A 2, central_cancel _ _ _ hk ?_,
    kernelTriple_saturated n _ _ _ hk h⟩
  simpa only [Book.triple, nsmul_add, map_nsmul] using he

theorem relation_two (u : H (Surface × Book) 2) :
    Bridge.relation (collect inner) (family outer) 2 u ↔ ∃ x, Book.low Surface 2 x = u := by
  rw [four_relations]
  constructor
  · rintro ⟨x, y, z, t, -, -, -, -, he⟩
    have hs := (Double.low_bijective Surface.bases (le_refl 2)).2
    obtain ⟨x, rfl⟩ := hs x
    obtain ⟨y, rfl⟩ := hs y
    obtain ⟨z, rfl⟩ := hs z
    obtain ⟨t, rfl⟩ := hs t
    rw [inner_low, inner_low, inner_low, inner_low, ← map_add, ← map_add, ← map_add] at he
    exact ⟨_, he⟩
  rintro ⟨x, rfl⟩
  refine ⟨Double.low Surface 2 x, 0, 0, 0, ?_, map_zero _, map_zero _, map_zero _, ?_⟩
  · rw [low_zero _ (le_refl 2)]
    have := core_vanish false 0
    exact Subsingleton.elim _ _
  rw [inner_low, map_zero, map_zero, map_zero, add_zero, add_zero, add_zero]

theorem saturated_two : saturated (collect inner) (family outer) 2 := by
  intro u k hk h
  obtain ⟨a, he⟩ := (relation_two _).mp h
  have ha := congrArg (Book.lowRow Surface.bases 2) he
  rw [Book.lowRow_low, map_nsmul] at ha
  subst a
  rw [map_nsmul] at he
  exact (relation_two u).mpr ⟨_, central_cancel _ _ _ hk he⟩

theorem saturated_succ (n : ℕ) : saturated (collect inner) (family outer) (n + 1) := by
  match n with
  | 0 => exact fun x _ _ _ ↦ first_relations x
  | 1 => exact saturated_two
  | n + 2 => exact saturated_high n

theorem torsionFreeHomology : TorsionFreeHomologySpace Octagon := by
  constructor
  intro n
  cases n with
  | zero =>
    have := free_zero Octagon
    exact noTorsion_of_free
  | succ n =>
    have := overlap_free n
    exact Bridge.noTorsion (collect inner) (family outer) n noTorsion_of_free
      (four_surjective outer _ fun i ↦ outer_surjective i _) (saturated_succ n)

end TopologyByExample.CWOctagon.Octagon
