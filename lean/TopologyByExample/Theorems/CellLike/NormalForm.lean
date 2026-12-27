/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Normalize

/-!
# Normal representatives

Normalization preserves the degree, fixes normalized cochains, and produces
cohomologous representatives of homogeneous cocycles.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

variable {X : SSet.{0}} {m n : ℕ} {c : Co X}

theorem Nrm.lower_eq {b : Co X} (h : Nrm b) : lower m b = 0 := by
  funext x
  by_cases he : m ≤ x.dim
  · let j : Fin (x.dim + 1) := ⟨m, Nat.lt_succ_of_le he⟩
    exact (lower_apply j x.simplex).trans (h _ (X.σ_mem_degenerate _ _))
  · exact lower_zero _ (lt_of_not_ge he)

theorem Nrm.pass_eq (h : Nrm c) (m : ℕ) : pass m c = c := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [pass_step, ih]
    funext x
    rw [correct_eval, h.lower_eq, map_zero, Nrm.lower_eq h.d, Pi.zero_apply, add_zero, add_zero]

theorem Nrm.normCo_eq (h : Nrm c) : normCo c = c := by
  funext x
  exact congrFun (h.pass_eq (x.dim + 1)) x

theorem Pure.on_lower (h : Pure (n + 1) c) : Pure n (lower m c) := by
  intro x hx
  by_cases he : m ≤ x.dim
  · let j : Fin (x.dim + 1) := ⟨m, Nat.lt_succ_of_le he⟩
    exact (lower_apply j x.simplex).trans (h _ fun e ↦ hx (Nat.succ.inj e))
  · exact lower_zero _ (lt_of_not_ge he)

theorem Pure.pass_eq (h : Pure n c) (m : ℕ) : Pure n (pass m c) := by
  induction m with
  | zero => exact h
  | succ m ih =>
    intro x hx
    rw [pass_step, correct_eval, ih _ hx, Pure.on_lower ih.d _ hx, zero_add, add_zero]
    refine (d_eq_on (c := lower m (pass m c)) (b := 0) x (fun y hy ↦ ?_)).trans ?_
    · by_cases he : m ≤ y.dim
      · let i : Fin (y.dim + 1) := ⟨m, Nat.lt_succ_of_le he⟩
        exact (lower_apply i y.simplex).trans (ih _ (fun e ↦ hx (hy.symm.trans e)))
      · exact lower_zero _ (lt_of_not_ge he)
    · rw [map_zero]; rfl

theorem Pure.on_normCo (h : Pure n c) : Pure n (normCo c) :=
  fun x hx ↦ h.pass_eq (x.dim + 1) x hx


theorem pass_cohomologous (hc : d c = 0) (m : ℕ) : ∃ b, pass m c = c + d b := by
  induction m with
  | zero => exact ⟨0, by rw [map_zero, add_zero, pass_zero]⟩
  | succ m ih =>
    obtain ⟨b, hb⟩ := ih
    refine ⟨b + lower m (pass m c), ?_⟩
    rw [pass_step]
    change pass m c + d (lower m (pass m c)) + lower m (d (pass m c)) = _
    rw [d_pass, hc, map_zero, map_zero, add_zero, hb, map_add d, add_assoc]

theorem Pure.normCo_cohomologous (h : Pure n c) (hc : CellLike.d c = 0) :
    ∃ b, normCo c = c + CellLike.d b := by
  have he : normCo c = pass (n + 1) c := by
    funext x
    by_cases hx : x.dim = n
    · exact (pass_norm _ _ (by omega)).symm
    · rw [h.on_normCo x hx, h.pass_eq _ x hx]
  rw [he]
  exact pass_cohomologous hc _

end TopologyByExample.CellLike
