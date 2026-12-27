/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Cochain
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# The simplicial cochain differential

Pairing the two presentations of each codimension two face proves that the
coboundary squares to zero. The normalized cochains are preserved.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

variable {X : SSet.{0}} {n : ℕ}

private def flipFaces (p : Fin (n + 3) × Fin (n + 2)) :
    Fin (n + 3) × Fin (n + 2) :=
  if h : p.2.val < p.1.val then (p.2.castSucc, p.1.pred (by intro e; simp [e] at h))
  else (p.2.succ, p.1.castLT (by omega))

private theorem flipFaces_ne (p : Fin (n + 3) × Fin (n + 2)) : flipFaces p ≠ p := by
  intro h
  have e := congrArg (fun q ↦ q.1.val) h
  unfold flipFaces at e
  split at e <;> simp only [Fin.val_castSucc, Fin.val_succ] at e <;> omega

private theorem flipFaces_flip (p : Fin (n + 3) × Fin (n + 2)) : flipFaces (flipFaces p) = p := by
  by_cases h : p.2.val < p.1.val
  · conv_lhs => arg 1; unfold flipFaces
    rw [ dite_eq_left h, flipFaces, dite_eq_right (by simp; omega)]
    apply Prod.ext <;> apply Fin.ext <;> simp
  · conv_lhs => arg 1; unfold flipFaces
    rw [ dite_eq_right h, flipFaces, dite_eq_left (by simp; omega)]
    apply Prod.ext <;> apply Fin.ext <;> simp

private theorem flipFaces_eval (x : X _⦋n + 2⦌) (p : Fin (n + 3) × Fin (n + 2)) :
    X.δ (flipFaces p).2 (X.δ (flipFaces p).1 x) = X.δ p.2 (X.δ p.1 x) := by
  unfold flipFaces
  split
  · exact (SSet.δ_comp_δ'_apply (i := p.2) (j := p.1) (by assumption) x).symm
  · exact SSet.δ_comp_δ''_apply (i := p.1) (j := p.2) (by exact Nat.le_of_not_gt ‹_›) x

@[simp] theorem d_d (c : Co X) : d (d c) = 0 := by
  funext z
  obtain ⟨n, x, rfl⟩ := z.mk_surjective
  rcases n with _ | _ | n
  · rfl
  · simp [d_mk]
  · simp only [d_mk, Pi.zero_apply, ← Fintype.sum_prod_type']
    refine Finset.sum_ninvolution flipFaces (fun p ↦ ?_) (fun p _ ↦ flipFaces_ne p)
      (fun _ ↦ Finset.mem_univ _) flipFaces_flip
    rw [flipFaces_eval, CharTwo.add_self_eq_zero]

private theorem other_degenerate (x : X _⦋n⦌) (j : Fin (n + 1)) (i : Fin (n + 2))
    (h : i ≠ j.castSucc) (h' : i ≠ j.succ) : X.δ i (X.σ j x) ∈ X.degenerate n := by
  have h1 : i.val ≠ j.val := fun e ↦ h (Fin.ext e)
  have h2 : i.val ≠ j.val + 1 := fun e ↦ h' (Fin.ext e)
  cases n with
  | zero => omega
  | succ n =>
    by_cases hlt : i.val < j.val
    · let k : Fin (n + 1) := ⟨j.val - 1, by omega⟩
      let l : Fin (n + 2) := ⟨i.val, by omega⟩
      have hj : j = k.succ := Fin.ext (by simp [k]; omega)
      have hi : i = l.castSucc := rfl
      have hle : l ≤ k.castSucc := by change i.val ≤ j.val - 1; omega
      rw [hj, hi, SSet.δ_comp_σ_of_le_apply hle]
      exact X.σ_mem_degenerate _ _
    · let k : Fin (n + 1) := ⟨j.val, by omega⟩
      let l : Fin (n + 2) := ⟨i.val - 1, by omega⟩
      have hj : j = k.castSucc := rfl
      have hi : i = l.succ := Fin.ext (by simp [l]; omega)
      have hgt : k.castSucc < l := by change j.val < i.val - 1; omega
      rw [hj, hi, SSet.δ_comp_σ_of_gt_apply hgt]
      exact X.σ_mem_degenerate _ _

theorem Nrm.d {c : Co X} (h : Nrm c) : Nrm (d c) := by
  rintro @⟨n, x⟩ hx
  change x ∈ X.degenerate n at hx
  cases n with
  | zero => rfl
  | succ n =>
    rw [X.degenerate_eq_iUnion_range_σ] at hx
    obtain ⟨j, y, rfl⟩ := Set.mem_iUnion.mp hx
    rw [d_mk, ← Finset.sum_subset (Finset.subset_univ {j.castSucc, j.succ})]
    · rw [Finset.sum_pair (by intro e; simpa using congrArg Fin.val e),
        SSet.δ_comp_σ_self_apply, SSet.δ_comp_σ_succ_apply,
        CharTwo.add_self_eq_zero]
    · intro i _ hi
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hi
      exact h _ (other_degenerate y j i hi.1 hi.2)

end TopologyByExample.CellLike
