/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Differential
import Mathlib.Algebra.BigOperators.Fin

/-!
# Successive normalization of cochains

For a cochain vanishing on the first degeneracy operators, write the value
of its coboundary on the next degeneracy operator as a tail sum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

variable {X : SSet.{0}} {m n : ℕ} {c : Co X}

/-- Vanishing on degeneracy operators with index less than `m`. -/
def Early (m : ℕ) (c : Co X) : Prop :=
  ∀ {k : ℕ} (i : Fin (k + 1)), i.val < m → ∀ x : X _⦋k⦌, c (.mk (X.σ i x)) = 0

theorem Nrm.early (h : Nrm c) : Early m c :=
  fun i _ x ↦ h _ (X.σ_mem_degenerate i x)

theorem Early.add {b : Co X} (h : Early m c) (hb : Early m b) : Early m (c + b) := by
  intro k i hi x
  rw [Pi.add_apply, h i hi, hb i hi, add_zero]

private theorem Early.before (h : Early m c) (x : X _⦋n⦌) (i j : Fin (n + 1))
    (hi : i < j) (hj : j.val ≤ m) : c (.mk (X.δ i.castSucc (X.σ j x))) = 0 := by
  cases n with
  | zero => omega
  | succ n =>
    let k : Fin (n + 1) := ⟨j.val - 1, by omega⟩
    have e : j = k.succ := Fin.ext (by simp [k]; omega)
    have hik : i ≤ k.castSucc := by change i.val ≤ j.val - 1; omega
    rw [e, SSet.δ_comp_σ_of_le_apply hik]
    exact h _ (by change j.val - 1 < m; omega) _

theorem Early.d_tail (h : Early m c) (x : X _⦋n⦌) (j : Fin (n + 1)) (hj : j.val ≤ m) :
    d c (.mk (X.σ j x)) =
      ∑ i : Fin (n + 1), if j < i then c (.mk (X.δ i.succ (X.σ j x))) else 0 := by
  rw [d_mk, Fin.sum_univ_succAbove _ j.succ, SSet.δ_comp_σ_succ_apply]
  have he : (∑ i, if i = j then c (.mk x) else 0) = c (.mk x) := by simp
  rw [← he, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  rcases lt_trichotomy i j with hi | rfl | hi
  · rw [Fin.succAbove_of_castSucc_lt _ _ (by simpa using hi.le), h.before x _ _ hi hj]
    simp [hi.ne, hi.not_gt]
  · rw [Fin.succAbove_of_castSucc_lt _ _ (by simp), SSet.δ_comp_σ_self_apply]
    simp [CharTwo.add_self_eq_zero]
  · rw [Fin.succAbove_of_le_castSucc _ _ (by simpa using hi)]
    simp [hi, hi.ne.symm]

theorem Early.d (h : Early m c) : Early m (d c) := by
  intro k j hj x
  rw [h.d_tail x _ hj.le]
  refine Finset.sum_eq_zero fun i _ ↦ ?_
  split
  · rename_i hi
    cases k with
    | zero => omega
    | succ k =>
      let l : Fin (k + 1) := ⟨j.val, by omega⟩
      have he : j = l.castSucc := rfl
      rw [he, SSet.δ_comp_σ_of_gt_apply (show l.castSucc < i from hi)]
      exact h l hj _
  · rfl

end TopologyByExample.CellLike
