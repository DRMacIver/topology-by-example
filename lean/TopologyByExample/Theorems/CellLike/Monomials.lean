/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Matching

/-!
# Graded families of monomials

Multisets index all powers, finite sets index square-free products.
A product of two families retains both indices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

variable {X : SSet.{0}} {I J K : Type*}

theorem H.pure_multiset {v : I → H X} {g : I → ℕ} (h : ∀ i, Pure (g i) (v i).val)
    (m : Multiset I) : Pure (m.map g).sum (m.map v).prod.val := by
  induction m using Multiset.induction_on with
  | empty =>
    rw [Multiset.map_zero, Multiset.map_zero, Multiset.sum_zero, Multiset.prod_zero]
    exact H.pure_one X
  | cons i s ih =>
    rw [Multiset.map_cons, Multiset.map_cons, Multiset.sum_cons, Multiset.prod_cons]
    exact H.pure_mul (h i) ih

namespace Family

variable (U : Family X J) (V : Family X K)

/-- A distinguished factor equal to one. -/
def unit (X : SSet.{0}) : Family X Unit :=
  ⟨fun _ ↦ 0, fun _ ↦ 1, fun _ ↦ H.pure_one _⟩

/-- Products of two families. -/
def times : Family X (J × K) where
  deg z := U.deg z.1 + V.deg z.2
  val z := U.val z.1 * V.val z.2
  pure _ := H.pure_mul (U.pure _) (V.pure _)

/-- Arbitrary monomials, with repetitions allowed. -/
def powers : Family X (Multiset J) where
  deg m := (m.map U.deg).sum
  val m := (m.map U.val).prod
  pure := H.pure_multiset U.pure

/-- Square-free products. -/
def simple : Family X (Finset J) where
  deg s := ∑ j ∈ s, U.deg j
  val s := ∏ j ∈ s, U.val j
  pure _ := H.pure_prod fun _ _ ↦ U.pure _

theorem times_deg (z : J × K) : (U.times V).deg z = U.deg z.1 + V.deg z.2 := rfl

theorem times_val (z : J × K) : (U.times V).val z = U.val z.1 * V.val z.2 := rfl

theorem powers_deg_zero : U.powers.deg 0 = 0 := by simp [powers]

theorem powers_val_zero : U.powers.val 0 = 1 := by simp [powers]

theorem powers_deg_cons (j : J) (s : Multiset J) :
    U.powers.deg (j ::ₘ s) = U.deg j + U.powers.deg s := by simp [powers]

theorem powers_val_cons (j : J) (s : Multiset J) :
    U.powers.val (j ::ₘ s) = U.val j * U.powers.val s := by simp [powers]

theorem simple_deg_empty : U.simple.deg ∅ = 0 := by simp [simple]

theorem simple_val_empty : U.simple.val ∅ = 1 := by simp [simple]

theorem simple_deg_cons {j : J} {s : Finset J} (h : j ∉ s) :
    U.simple.deg (s.cons j h) = U.deg j + U.simple.deg s := sum_cons h

theorem simple_val_cons {j : J} {s : Finset J} (h : j ∉ s) :
    U.simple.val (s.cons j h) = U.val j * U.simple.val s := prod_cons h

theorem simple_deg_erase [DecidableEq J] {j : J} {s : Finset J} (h : j ∈ s) :
    U.simple.deg s = U.deg j + U.simple.deg (s.erase j) :=
  (add_sum_erase _ _ h).symm

theorem simple_val_erase [DecidableEq J] {j : J} {s : Finset J} (h : j ∈ s) :
    U.simple.val s = U.val j * U.simple.val (s.erase j) :=
  (mul_prod_erase _ _ h).symm

theorem powers_positive (h : ∀ i, 0 < U.deg i) {s : Multiset J}
    (hs : U.powers.deg s = 0) : s = 0 := by
  induction s using Multiset.induction_on with
  | empty => rfl
  | cons i s _ =>
    rw [powers_deg_cons] at hs
    have := h i
    omega

theorem simple_positive (h : ∀ i, 0 < U.deg i) {s : Finset J}
    (hs : U.simple.deg s = 0) : s = ∅ := by
  classical
  refine eq_empty_iff_forall_notMem.mpr fun i hi ↦ ?_
  rw [U.simple_deg_erase hi] at hs
  have := h i
  omega

end Family

end TopologyByExample.CellLike
