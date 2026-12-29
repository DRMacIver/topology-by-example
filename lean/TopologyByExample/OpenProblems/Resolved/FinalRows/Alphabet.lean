/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin014
public import Mathlib.GroupTheory.Exponent

/-!
# A countable divisible group with generators of every order

The rational line supplies an infinite-order generator and the rational
circle supplies all finite orders. On any cyclic subgroup, each value
consistent with the order extends to a character of the ambient group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function

namespace TopologyByExample.OpenProblems.Resolved.FinalRows

theorem character_at {A : Type} [AddCommGroup A] (a : A) (t : UnitAddCircle)
    (ht : addOrderOf a • t = 0) : ∃ ψ : A →+ UnitAddCircle, ψ a = t := by
  have hr : Wallace.RespectsRelations (fun _ : Fin 1 ↦ a) (fun _ ↦ t) := by
    rw [Wallace.respectsRelations_iff]
    intro c hc
    simp only [Finset.univ_unique, Finset.sum_singleton] at hc ⊢
    obtain ⟨u, hu⟩ := addOrderOf_dvd_iff_zsmul_eq_zero.mpr hc
    rw [hu, mul_comm, mul_smul, natCast_zsmul, ht, smul_zero]
  obtain ⟨ψ, hψ⟩ := Wallace.exists_character_of_respectsRelations _ _ hr
  exact ⟨ψ, hψ 0⟩

theorem exists_alphabet :
    ∃ (A : Type) (_ : AddCommGroup A) (_ : DivisibleBy A ℤ) (_ : Countable A) (a : ℕ → A),
      ∀ m, m ≠ 1 → addOrderOf (a m) = m := by
  let A := ℚ × AddCircle (1 : ℚ)
  let a : ℕ → A
    | 0 => (1, 0)
    | m + 1 => (0, ((1 : ℚ) / (m + 1 : ℕ) : ℚ))
  refine ⟨A, inferInstance, inferInstance, inferInstance, a, fun m _ ↦ ?_⟩
  cases m with
  | zero =>
    by_contra hn
    have h : addOrderOf (a 0) • (1 : ℚ) = 0 :=
      congrArg Prod.fst (addOrderOf_nsmul_eq_zero (a 0))
    exact hn (by simpa [nsmul_eq_mul] using h)
  | succ m =>
    let x := (((1 : ℚ) / (m + 1 : ℕ) : ℚ) : AddCircle (1 : ℚ))
    have hx : addOrderOf x = m + 1 := AddCircle.addOrderOf_period_div (Nat.succ_pos _)
    apply Nat.dvd_antisymm
    · apply addOrderOf_dvd_iff_nsmul_eq_zero.mpr
      exact Prod.ext (smul_zero (m + 1) : (m + 1) • (0 : ℚ) = 0)
        (addOrderOf_dvd_iff_nsmul_eq_zero.mp hx.dvd)
    · have h : addOrderOf (a (m + 1)) • x = 0 :=
        congrArg Prod.snd (addOrderOf_nsmul_eq_zero (a (m + 1)))
      simpa only [hx] using addOrderOf_dvd_iff_nsmul_eq_zero.mpr h


end TopologyByExample.OpenProblems.Resolved.FinalRows
