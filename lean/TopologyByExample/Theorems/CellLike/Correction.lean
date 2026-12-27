/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Early
import Mathlib.Algebra.BigOperators.Fin

/-!
# The elementary normalization homotopy

Correct a cochain at one more degeneracy index, preserving its
previous vanishing conditions. The correction is the sum of
the identity with a null-homotopic operator.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

variable {X Y : SSet.{0}} {m n : ℕ} {c : Co X}

/-- Evaluate on the degeneracy of index `m`, when it exists. -/
def lower (m : ℕ) : Co X →ₗ[F] Co X where
  toFun b x := if h : m ≤ x.dim then b (.mk (X.σ ⟨m, Nat.lt_succ_of_le h⟩ x.simplex)) else 0
  map_add' a b := by funext; simp only [Pi.add_apply]; split <;> simp
  map_smul' a b := by funext; simp only [Pi.smul_apply]; split <;> simp

theorem lower_apply (j : Fin (n + 1)) (x : X _⦋n⦌) :
    lower j.val c (.mk x) = c (.mk (X.σ j x)) :=
  dite_eq_left (Nat.le_of_lt_succ j.isLt)

theorem lower_zero (x : X.S) (h : x.dim < m) : lower m c x = 0 :=
  dite_eq_right (not_le.mpr h)

theorem lower_pull (f : X ⟶ Y) (b : Co Y) : lower m (pull f b) = pull f (lower m b) := by
  funext x
  obtain ⟨k, x, rfl⟩ := x.mk_surjective
  by_cases h : m ≤ k
  · let i : Fin (k + 1) := ⟨m, Nat.lt_succ_of_le h⟩
    rw [lower_apply (c := pull f b) i x, pull_mk, pull_mk, lower_apply i,
      SSet.σ_naturality_apply]
  · rw [lower_zero _ (lt_of_not_ge h), pull_mk, lower_zero _ (lt_of_not_ge h)]

theorem Early.on_lower (h : Early m c) : Early m (lower m c) := by
  intro k j hj x
  by_cases he : m ≤ k + 1
  · let i : Fin (k + 1) := ⟨m - 1, by omega⟩
    have e : i.succ.val = m := by simp [i]; omega
    have hji : j ≤ i := by change j.val ≤ m - 1; omega
    rw [← e, lower_apply, ← SSet.σ_comp_σ_apply hji]
    exact h j.castSucc hj _
  · exact lower_zero _ (lt_of_not_ge he)

/-- Elementary correction at degeneracy index `m`. -/
def correct (m : ℕ) : Co X →ₗ[F] Co X :=
  LinearMap.id + d.comp (lower m) + (lower m).comp d

theorem correct_eval (x : X.S) :
    correct m c x = c x + d (lower m c) x + lower m (d c) x := rfl

theorem d_correct : d (correct m c) = correct m (d c) := by
  change d (c + d (lower m c) + lower m (d c)) = d c + d (lower m (d c)) + lower m (d (d c))
  simp

theorem correct_pull (f : X ⟶ Y) (b : Co Y) : correct m (pull f b) = pull f (correct m b) := by
  change pull f b + d (lower m (pull f b)) + lower m (d (pull f b)) =
    pull f (b + d (lower m b) + lower m (d b))
  simp only [map_add, lower_pull, d_pull]

private theorem Early.d_shift (h : Early m c) (j : Fin (n + 1)) (hj : j.val = m)
    (x : X _⦋n + 1⦌) :
    lower m (CellLike.d c) (.mk x) =
      ∑ i, if j ≤ i then lower m c (.mk (X.δ i.succ x)) else 0 := by
  subst m
  refine (lower_apply (c := CellLike.d c) j.castSucc x).trans ?_
  rw [h.d_tail x j.castSucc le_rfl, Fin.sum_univ_succ,
    ite_eq_right (show ¬j.castSucc < 0 by simp), zero_add]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  by_cases hi : j ≤ i
  · have hj : j.castSucc < i.succ := by simpa using hi
    rw [ite_eq_left hi, ite_eq_left hj, SSet.δ_comp_σ_of_gt_apply hj, lower_apply j]
  · have hj : ¬j.castSucc < i.succ := by simpa using hi
    rw [ite_eq_right hi, ite_eq_right hj]

theorem Early.on_correct (h : Early m c) : Early (m + 1) (correct m c) := by
  intro k j hj x
  rcases (Nat.le_of_lt_succ hj).eq_or_lt with he | he
  · rw [correct_eval, h.d_shift j he, Early.d_tail h.on_lower x j he.le]
    have e : c (.mk (X.σ j x)) =
        ∑ i, if i = j then c (.mk (X.σ j x)) else 0 := by simp
    rw [e, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    refine Finset.sum_eq_zero fun i _ ↦ ?_
    rcases lt_trichotomy i j with hi | rfl | hi
    · simp [hi.not_ge, hi.le, hi.ne]
    · subst m
      simp [SSet.δ_comp_σ_succ_apply, lower_apply, CharTwo.add_self_eq_zero]
    · simp [hi.ne.symm, hi, hi.le, CharTwo.add_self_eq_zero]
  · rw [correct_eval, h j he, Early.d h.on_lower j he, Early.on_lower h.d j he, zero_add,
      zero_add]

end TopologyByExample.CellLike
