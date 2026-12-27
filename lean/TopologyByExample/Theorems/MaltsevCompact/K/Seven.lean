/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Group.Hom.End
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.NormNum

/-!
# Endomorphism identities on seven-torsion

On the seven-torsion subgroup, the geometric sum of length a power of
seven is a power of the difference operator. We use identities of
endomorphisms, without assuming that seven annihilates the entire group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MaltsevCompact.K

namespace Seven

variable {A : Type*} [AddCommGroup A]

/-- Agreement on all elements annihilated by seven. -/
def Agree (T U : AddMonoid.End A) : Prop := ∀ a : A, 7 • a = 0 → T a = U a

variable {T U V W : AddMonoid.End A}

theorem preserved (T : AddMonoid.End A) {a : A} (h : 7 • a = 0) : 7 • T a = 0 :=
  (map_nsmul T 7 a).symm.trans ((congrArg T h).trans (map_zero T))

theorem Agree.mul (h : Agree T U) (k : Agree V W) : Agree (T * V) (U * W) :=
  fun _ ha ↦ (h _ (preserved V ha)).trans (congrArg U (k _ ha))

theorem Agree.trans (h : Agree T U) (k : Agree U V) : Agree T V :=
  fun _ ha ↦ (h _ ha).trans (k _ ha)

theorem Agree.symm (h : Agree T U) : Agree U T :=
  fun _ ha ↦ (h _ ha).symm

theorem Agree.pow (h : Agree T U) (n : ℕ) : Agree (T ^ n) (U ^ n) := by
  induction n with
  | zero => rw [pow_zero,pow_zero]; exact fun _ _ ↦ rfl
  | succ n ih => rw [pow_succ,pow_succ]; exact ih.mul h

/-- Factor a geometric polynomial of composite length. -/
theorem geometric_mul {R : Type*} [Ring R] (T : R) (m n : ℕ) :
    (∑ i ∈ Finset.range (m * n), T ^ i) =
      (∑ i ∈ Finset.range n, (T ^ m) ^ i) * ∑ i ∈ Finset.range m, T ^ i := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.mul_succ, Finset.sum_range_add, ih, Finset.sum_range_succ, add_mul, ← pow_mul]
    congr 1
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun _ _ ↦ pow_add _ _ _

theorem geometric_base (T : AddMonoid.End A) :
    Agree ((1 - T) ^ 6) (∑ i ∈ Finset.range 7, T ^ i) := by
  let U := -T + 2 * T ^ 2 - 3 * T ^ 3 + 2 * T ^ 4 - T ^ 5
  have he : (1 - T) ^ 6 = (∑ i ∈ Finset.range 7, T ^ i) + 7 • U := by
    simp only [U, Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty,
      nsmul_eq_mul, Nat.cast_ofNat]
    noncomm_ring
  intro a ha
  rw [he]
  change (∑ i ∈ Finset.range 7, T ^ i) a + 7 • U a = _
  rw [preserved U ha, add_zero]

theorem freshman (T : AddMonoid.End A) : Agree ((1 - T) ^ 7) (1 - T ^ 7) := by
  rw [show (1 - T) ^ 7 = (1 - T) ^ 6 * (1 - T) from pow_succ _ 6,
    ← geom_sum_mul_neg]
  exact (geometric_base T).mul (fun _ _ ↦ rfl)

theorem freshman_pow (T : AddMonoid.End A) (s : ℕ) :
    Agree ((1 - T) ^ (7 ^ s)) (1 - T ^ (7 ^ s)) := by
  induction s with
  | zero => simp only [pow_zero, pow_one]; exact fun _ _ ↦ rfl
  | succ s ih =>
    rw [pow_succ, pow_mul, pow_mul]
    exact (ih.pow _).trans (freshman _)

theorem geometric (T : AddMonoid.End A) (s : ℕ) :
    Agree ((1 - T) ^ (7 ^ s - 1)) (∑ i ∈ Finset.range (7 ^ s), T ^ i) := by
  induction s with
  | zero =>
    simp only [pow_zero, Nat.sub_self, Finset.range_one, Finset.sum_singleton]
    exact fun _ _ ↦ rfl
  | succ s ih =>
    have he : 7 ^ (s + 1) - 1 = 7 ^ s * 6 + (7 ^ s - 1) := by
      have : 0 < 7 ^ s := Nat.pow_pos (by decide)
      rw [pow_succ]
      omega
    rw [he, pow_add, pow_mul, pow_succ 7 s, geometric_mul]
    exact (((freshman_pow T s).pow _).trans (geometric_base _)).mul ih

end Seven

end TopologyByExample.MaltsevCompact.K
