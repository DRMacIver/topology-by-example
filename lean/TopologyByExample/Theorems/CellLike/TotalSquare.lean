/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Cauchy
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.NatAntidiagonal

/-!
# Total square on graded sequences

The total square preserves sums and Cauchy products. It is triangular
with identity diagonal and therefore injective.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

namespace Cauchy

variable {X : SSet.{0}} {u v : ℕ → H X} {p : ℕ} {x : H X}

/-- Homogeneity in each degree. -/
def Graded (u : ℕ → H X) : Prop := ∀ p, Pure p (u p).val

theorem graded_term (hx : Pure p x.val) : Graded (term p x) := by
  intro q
  unfold term
  split
  · next h => exact h ▸ hx
  · exact fun _ _ ↦ rfl

theorem Graded.add (hu : Graded u) (hv : Graded v) : Graded (u + v) :=
  fun p ↦ H.pure_add (hu p) (hv p)

theorem Graded.prod (hu : Graded u) (hv : Graded v) : Graded (prod u v) := by
  intro n
  apply H.pure_sum
  intro i hi
  rw [← mem_antidiagonal.mp hi]
  exact H.pure_mul (hu _) (hv _)

/-- The total square as a triangular system. -/
def total (u : ℕ → H X) (n : ℕ) : H X :=
  ∑ z ∈ antidiagonal n, Sq z.1 z.2 (u z.1)

theorem total_add (u v : ℕ → H X) : total (u + v) = total u + total v := by
  funext n
  simp only [total, Pi.add_apply, map_add, sum_add_distrib]

theorem total_prod (hu : Graded u) (hv : Graded v) :
    total (prod u v) = prod (total u) (total v) := by
  funext n
  refine Eq.trans ?_ ((interchange n
    (fun a b ↦ Sq a.1 b.1 (u a.1) * Sq a.2 b.2 (v a.2))).trans ?_)
  · rw [total]
    apply sum_congr rfl
    intro z _
    rw [prod, map_sum]
    apply sum_congr rfl
    intro a ha
    rw [← mem_antidiagonal.mp ha, Sq_mul _ (hu _) (hv _)]
  · simp only [prod, total, sum_mul, mul_sum]
    exact sum_congr rfl fun _ _ ↦ sum_comm

theorem total_apply (hu : Graded u) (n : ℕ) :
    total u n = (∑ i : Fin n, Sq i.val (n - i.val) (u i.val)) + u n := by
  rw [total, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk, sum_range_succ,
    Nat.sub_self, Sq_zero (hu _), Finset.sum_range]

theorem total_ext (hu : Graded u) (hv : Graded v) (h : total u = total v) : u = v := by
  funext n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    have he := congrFun h n
    rw [total_apply hu, total_apply hv,
      sum_congr rfl (fun i _ ↦ congrArg (Sq i.val (n - i.val)) (ih i.val i.isLt))] at he
    exact add_left_cancel he

theorem total_term {n : ℕ} (x : H X) (h : p ≤ n) :
    total (term p x) n = Sq p (n - p) x := by
  have hm : (p, n - p) ∈ antidiagonal n := mem_antidiagonal.mpr (Nat.add_sub_of_le h)
  rw [total, sum_eq_single_of_mem _ hm]
  · simp [term]
  · intro z hz he
    have hne : p ≠ z.1 := by
      rw [mem_antidiagonal] at hz
      intro he'
      exact he (Prod.ext he'.symm (by dsimp; omega))
    rw [term, ite_eq_right hne, map_zero]

theorem total_term_below {n : ℕ} (x : H X) (h : n < p) :
    total (term p x) n = 0 := by
  apply sum_eq_zero
  intro z hz
  rw [mem_antidiagonal] at hz
  rw [term, ite_eq_right (by omega), map_zero]

end Cauchy

end TopologyByExample.CellLike
