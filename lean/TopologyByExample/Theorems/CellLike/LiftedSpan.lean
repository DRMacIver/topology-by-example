/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.OperationLifts
public import TopologyByExample.Theorems.CellLike.DyadicSplit

/-!
# Spanning by the dyadic powers of the transgressions

In a positive-degree system the complementary lifts generate
the entire image modulo squares. Repeating in smaller degrees
then gives spanning by all their dyadic powers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

theorem basis_as_sum {I V : Type*} [Finite I] [AddCommGroup V] [Module F V]
    (B : Module.Basis I F V) (x : V) : ∃ s : Finset I, ∑ i ∈ s, B i = x := by
  classical
  let _ := Fintype.ofFinite I
  let s := univ.filter fun i ↦ B.repr x i ≠ 0
  refine ⟨s, Eq.trans ?_ (B.sum_repr x)⟩
  rw [← sum_filter_of_ne (f := fun i ↦ B.repr x i • B i) (p := fun i ↦ B.repr x i ≠ 0)
    (fun i _ h e ↦ h (by rw [e, zero_smul]))]
  apply sum_congr rfl
  intro i hi
  rcases F_cases (B.repr x i) with h | h
  · exact ((mem_filter.mp hi).2 h).elim
  · rw [h, one_smul]

namespace Generators.Values

variable {X : SSet.{0}} {P : Generators} {p : ℕ} (A : P.Values X)

theorem down_decompose (x : P.V (p + 1)) :
    ∃ s : Finset (A.killed.Ind p),
      P.down p x + P.down p (A.liftedSum s) ∈ A.surviving.part p := by
  have hu : P.down p x ∈ A.surviving.part p ⊔ A.killed.part p := by
    rw [(A.surviving.isCompl _).sup_eq_top]
    exact Submodule.mem_top
  obtain ⟨y, hy, z, hz, he⟩ := Submodule.mem_sup.mp hu
  let _ := A.killed.finite_ind p
  obtain ⟨s, hs⟩ := basis_as_sum (A.killed.basis p) ⟨z, hz⟩
  refine ⟨s, ?_⟩
  rw [A.down_liftedSum, hs, ← he]
  exact (cancel_right y z).symm ▸ hy

theorem lift_decompose (x : P.V (p + 1)) :
    ∃ s : Finset (A.killed.Ind p), ∃ w : P.V (p + 1),
      P.down p w = 0 ∧ A.val _ x = A.val _ (A.liftedSum s) + A.val _ w := by
  obtain ⟨s, hs⟩ := A.down_decompose x
  obtain ⟨z, hz, he⟩ := (A.mem_surviving.mp hs)
  refine ⟨s, x + A.liftedSum s + z, ?_, ?_⟩
  · rw [map_add, map_add, he, twice_zero]
  · rw [map_add, map_add, hz, add_zero, add_comm (A.val _ x), cancel_left]

theorem image_span (hp : P.Starts 1) (p : ℕ) (x : P.V p) :
    A.val p x ∈ A.transgressions.dyadic.span p := by
  induction p using Nat.strong_induction_on with
  | ind p ih =>
    cases p with
    | zero =>
      rw [hp.zero (by decide : 0 < 1) x, map_zero]
      exact Submodule.zero_mem _
    | succ p =>
      obtain ⟨s, w, hw, he⟩ := A.lift_decompose x
      rw [he]
      apply Submodule.add_mem _ (A.transgressions.span_dyadic _ (A.mem_liftedSum s))
      rcases split_parity p with ⟨k, rfl⟩ | ⟨k, rfl⟩
      · rw [down_odd hw, map_zero]
        exact Submodule.zero_mem _
      · obtain ⟨z, rfl⟩ := down_even hw
        have hm := A.transgressions.dyadic_closed (ih (k + 1) (by omega) z)
        rwa [← A.square] at hm

theorem dyadic_image (p : ℕ) :
    A.transgressions.dyadic.span p ≤ LinearMap.range (A.val p) := by
  apply Family.span_le
  rintro ⟨k, i⟩ e
  subst p
  induction k with
  | zero =>
    rw [show (0, i) = Family.baseDigit _ i by rfl, Family.base_deg, Family.base_val]
    exact ⟨A.killedLift i, rfl⟩
  | succ k ih =>
    obtain ⟨x, hx⟩ := ih
    rw [show (k + 1, i) = Family.nextDigit _ (k, i) by rfl, Family.next_deg,
      Family.next_val, sq_zero, ← hx]
    exact ⟨_, A.square x⟩

theorem dyadic_range (hp : P.Starts 1) (p : ℕ) :
    A.transgressions.dyadic.span p = LinearMap.range (A.val p) := by
  refine le_antisymm (A.dyadic_image p) ?_
  rintro _ ⟨x, rfl⟩
  exact A.image_span hp p x

end Generators.Values

end TopologyByExample.CellLike
