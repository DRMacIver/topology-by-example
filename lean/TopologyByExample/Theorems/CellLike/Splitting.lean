/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Grade
public import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.Algebra.Module.Projective

/-!
# Splitting the coboundary operator by degree

Choose a linear inverse on coboundaries. Taking its degree minus one component
retains the inverse identity and ensures that it respects the grading.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

variable {X : SSet.{0}} {m n : ℕ} {c : Co X}

theorem exists_inverse (X : SSet.{0}) :
    ∃ s : Co X →ₗ[F] Co X, ∀ b, d (s (d b)) = d b := by
  let f := d (X := X)
  obtain ⟨i, hi⟩ := f.rangeRestrict.exists_rightInverse_of_surjective f.range_rangeRestrict
  obtain ⟨j, hj⟩ := i.exists_extend
  refine ⟨j, fun b ↦ ?_⟩
  have he : j (f b) = i (f.rangeRestrict b) := LinearMap.congr_fun hj (f.rangeRestrict b)
  rw [show d b = f b from rfl, he]
  exact Subtype.ext_iff.mp (LinearMap.congr_fun hi (f.rangeRestrict b))

/-- A linear degree-lowering inverse to the coboundary on its image. -/
def primitive : Co X →ₗ[F] Co X where
  toFun b x := (exists_inverse X).choose (part (x.dim + 1) b) x
  map_add' _ _ := by funext; simp
  map_smul' _ _ := by funext; simp

theorem d_primitive_d (b : Co X) : d (primitive (d b)) = d b := by
  funext x
  let r := (exists_inverse X).choose
  by_cases h : x.dim = 0
  · obtain ⟨k, t, rfl⟩ := x.mk_surjective
    cases k with
    | zero => rfl
    | succ k => exact (Nat.succ_ne_zero k h).elim
  · obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero h
    calc
      _ = d (r (part x.dim (d b))) x := d_eq_on x fun y hy ↦ by
        rw [← hy]
        rfl
      _ = part x.dim (d b) x := by
        rw [hm, part_d, show d (r (d (part m b))) = _ from
          (exists_inverse X).choose_spec (part m b)]
      _ = d b x := part_here _ _

theorem part_primitive (n : ℕ) (b : Co X) :
    part n (primitive b) = primitive (part (n + 1) b) := by
  funext x
  by_cases h : x.dim = n
  · subst n
    rw [part_here]
    change _ = (exists_inverse X).choose (part _ (part _ b)) x
    rw [(pure_part _ _).part_eq]
    rfl
  · rw [part_apply, ite_eq_right h]
    change _ = (exists_inverse X).choose (part _ (part _ b)) x
    rw [(pure_part _ _).part_zero (Nat.succ_ne_succ_iff.mpr h), map_zero]
    rfl

theorem primitive_part_zero (b : Co X) : primitive (part 0 b) = 0 := by
  funext x
  change (exists_inverse X).choose (part (x.dim + 1) (part 0 b)) x = 0
  rw [(pure_part _ _).part_zero (Nat.succ_ne_zero _), map_zero]
  rfl

end TopologyByExample.CellLike
