/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.SimpleTransfer
public import TopologyByExample.Theorems.CellLike.Dyadic

/-!
# Separating the zeroth and higher dyadic powers

Every homogeneous sum of dyadic powers splits into generators
and a square. If the degree is odd the square part is empty.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

namespace Family

variable {X : SSet.{0}} {I J : Type*} {p q : ℕ} (U : Family X I)

/-- The first copy of the index family. -/
def baseDigit (I : Type*) : I ↪ ℕ × I :=
  ⟨fun i ↦ (0, i), fun _ _ h ↦ (Prod.mk.inj h).2⟩

/-- Increase every exponent index by one. -/
def nextDigit (I : Type*) : ℕ × I ↪ ℕ × I :=
  ⟨fun i ↦ (i.1 + 1, i.2), by rintro ⟨r, i⟩ ⟨s, j⟩ h; simpa using h⟩

theorem digit_split [DecidableEq I] (s : Finset (ℕ × I)) :
    ∃ t : Finset I, ∃ u : Finset (ℕ × I),
      Disjoint (t.map (baseDigit I)) (u.map (nextDigit I)) ∧
      s = (t.map (baseDigit I)) ∪ (u.map (nextDigit I)) := by
  classical
  obtain ⟨t, ht⟩ := finite_preimage (baseDigit I)
    (s := s.filter fun i ↦ i.1 = 0) (by
      rintro ⟨r, i⟩ hr
      exact ⟨i, Prod.ext (mem_filter.mp hr).2.symm rfl⟩)
  obtain ⟨u, hu⟩ := finite_preimage (nextDigit I)
    (s := s.filter fun i ↦ ¬i.1 = 0) (by
      rintro ⟨r, i⟩ hr
      cases r with
      | zero => exact ((mem_filter.mp hr).2 rfl).elim
      | succ r => exact ⟨(r, i), rfl⟩)
  exact ⟨t, u, ht.symm ▸ hu.symm ▸ disjoint_filter_filter_not _ _ _,
    by rw [ht, hu, filter_union_filter_not_eq]⟩

theorem base_deg (i : I) : U.dyadic.deg (baseDigit I i) = U.deg i := by
  change 2 ^ 0 * U.deg i = _
  rw [pow_zero, one_mul]

theorem base_val (i : I) : U.dyadic.val (baseDigit I i) = U.val i := by
  change U.val i ^ (2 ^ 0) = _
  rw [pow_zero, pow_one]

theorem next_deg (i : ℕ × I) :
    U.dyadic.deg (nextDigit I i) = U.dyadic.deg i + U.dyadic.deg i := by
  change 2 ^ (i.1 + 1) * U.deg i.2 = _
  rw [pow_succ', mul_assoc, two_mul, dyadic_deg]

theorem next_val (i : ℕ × I) :
    U.dyadic.val (nextDigit I i) = sq 0 (U.dyadic.val i) := by
  change U.val i.2 ^ (2 ^ (i.1 + 1)) = _
  rw [pow_succ, pow_mul, pow_two, dyadic_val, sq_zero]

theorem next_total (t : Finset (ℕ × I)) :
    U.dyadic.total (t.map (nextDigit I)) = sq 0 (U.dyadic.total t) := by
  simp only [total, sum_map, U.next_val, map_sum]

theorem dyadic_closed : U.dyadic.SquareClosed := by
  rintro p _ ⟨t, ht, rfl⟩
  refine ⟨t.map (nextDigit I), ?_, (U.next_total t).trans (sq_zero _)⟩
  intro j hj
  obtain ⟨i, hi, rfl⟩ := mem_map.mp hj
  rw [U.next_deg, ht i hi]

theorem span_dyadic (p : ℕ) : U.span p ≤ U.dyadic.span p := by
  apply span_mono
  intro i
  rw [← U.base_deg, ← U.base_val]
  exact U.dyadic.val_mem _

theorem basis_times_powers {W : Family X J} (h : (W.times U.dyadic.simple).Basis) :
    (W.times U.powers).Basis := by
  refine h.transport ((Equiv.refl J).prodCongr (binary I)).symm ?_ ?_
  · rintro ⟨j, m⟩
    exact congrArg (W.deg j + ·)
      ((U.dyadic_sum (encode m)).symm.trans (congrArg _ (decode_encode m)))
  · rintro ⟨j, m⟩
    exact congrArg (W.val j * ·)
      ((U.dyadic_prod (encode m)).symm.trans (congrArg _ (decode_encode m)))

end Family

end TopologyByExample.CellLike
