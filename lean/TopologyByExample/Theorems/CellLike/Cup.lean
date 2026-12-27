/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Test
public import TopologyByExample.Theorems.CellLike.Slice
public import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# The Alexander–Whitney cup product

On an n-simplex sum over the n+1 ways to join a front and a back face
at a single vertex. This version acts on cochains of all degrees at once.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

variable {X Y : SSet.{0}} {n p q : ℕ}

/-- One summand in the product at a given simplex. -/
def seam (a b : Co X) (x : X _⦋n⦌) (i : Fin (n + 1)) : F :=
  a (.mk (slice x 0 i.val (by omega))) * b (.mk (slice x i.val (n - i.val) (by omega)))

theorem seam_eq (a b : Co X) (x : X _⦋n⦌) (i : Fin (n + 1)) (hi : i.val = p)
    (e : p + q = n) :
    seam a b x i =
      a (.mk (slice x 0 p (by omega))) * b (.mk (slice x p q (by omega))) := by
  have hq : q = n - i.val := by omega
  subst p q
  rfl

/-- Simplicial cup product, with the front face evaluated first. -/
def cup : Co X →ₗ[F] Co X →ₗ[F] Co X :=
  LinearMap.mk₂ F (fun a b x ↦ ∑ i, seam a b x.simplex i)
    (by intro a c b; funext x; simp [seam, add_mul, Finset.sum_add_distrib])
    (by intro r a b; funext x; simp [seam, mul_assoc, Finset.mul_sum])
    (by intro a b c; funext x; simp [seam, mul_add, Finset.sum_add_distrib])
    (by intro r a b; funext x; simp [seam, mul_left_comm, Finset.mul_sum])

theorem cup_mk (a b : Co X) (x : X _⦋n⦌) :
    cup a b (.mk x) = ∑ i, seam a b x i := rfl

theorem cup_pull (f : X ⟶ Y) (a b : Co Y) :
    cup (pull f a) (pull f b) = pull f (cup a b) := by
  funext t
  obtain ⟨n, x, rfl⟩ := t.mk_surjective
  simp only [pull_mk, cup_mk, seam, slice_map]

theorem Pure.seam_zero {a b : Co X} (ha : Pure p a) (hb : Pure q b)
    (x : X _⦋n⦌) (i : Fin (n + 1)) (hne : i.val ≠ p ∨ n - i.val ≠ q) :
    seam a b x i = 0 := by
  unfold seam
  rcases hne with h | h
  · exact mul_eq_zero_of_left (ha _ h) _
  · exact mul_eq_zero_of_right _ (hb _ h)

theorem Pure.on_cup {a b : Co X} (ha : Pure p a) (hb : Pure q b) :
    Pure (p + q) (cup a b) := by
  rintro @⟨n, x⟩ h
  change n ≠ p + q at h
  rw [cup_mk]
  exact Finset.sum_eq_zero fun i _ ↦ ha.seam_zero hb x i (by omega)

theorem Pure.cup_mk {a b : Co X} (ha : Pure p a) (hb : Pure q b)
    (x : X _⦋n⦌) (e : p + q = n) :
    cup a b (.mk x) =
      a (.mk (slice x 0 p (by omega))) * b (.mk (slice x p q (by omega))) := by
  rw [CellLike.cup_mk, Finset.sum_eq_single ⟨p, by omega⟩]
  · exact seam_eq a b x _ rfl e
  · intro i _ h
    exact ha.seam_zero hb x i (.inl (fun hi ↦ h (Fin.ext hi)))
  · simp

@[simp] theorem unitCo_cup (a : Co X) : cup (unitCo X) a = a := by
  funext t
  obtain ⟨n, x, rfl⟩ := t.mk_surjective
  rw [cup_mk, Finset.sum_eq_single 0]
  · rw [seam_eq _ _ _ _ (show (0 : Fin (n + 1)).val = 0 from rfl) (zero_add n),
      slice_self, unitCo_mk, ite_eq_left rfl, one_mul]
  · intro i _ h
    rw [seam, unitCo_mk, ite_eq_right (show i.val ≠ 0 from fun e ↦ h (Fin.ext e)), zero_mul]
  · simp

@[simp] theorem cup_unitCo (a : Co X) : cup a (unitCo X) = a := by
  funext t
  obtain ⟨n, x, rfl⟩ := t.mk_surjective
  rw [cup_mk, Finset.sum_eq_single (Fin.last n)]
  · rw [seam_eq _ _ _ _ (Fin.val_last _) (add_zero n),
      slice_self, unitCo_mk, ite_eq_left rfl, mul_one]
  · intro i _ h
    have hi : i.val ≠ n := fun e ↦ h (Fin.ext e)
    rw [seam, unitCo_mk, ite_eq_right (show n - i.val ≠ 0 by omega), mul_zero]
  · simp

end TopologyByExample.CellLike
