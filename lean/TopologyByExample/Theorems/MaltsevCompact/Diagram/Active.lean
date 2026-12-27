/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Diagram.Basic

/-!
# Principal determinants via active rows

Retain the original rows on a given finite set and use identity rows
elsewhere. The modified matrix has the same determinant as the
principal submatrix and also satisfies the maximum principle. Activating
one further row recovers the previous determinant as a cofactor.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Matrix

namespace TopologyByExample.MaltsevCompact.Diagram

variable {I : Type} [Fintype I] (D : Diagram I)

variable [DecidableEq I]

/-- The matrix with a prescribed set of rows retained and others set to
the corresponding rows of the identity. -/
def active (s : Finset I) : Matrix I I ℝ :=
  Matrix.of fun i j ↦ if i ∈ s then D.C i j else (Pi.single i 1 : I → ℝ) j

theorem active_empty : D.active ∅ = 1 := by
  ext i j
  simp [active, Pi.single_apply, Matrix.one_apply, eq_comm]

theorem active_univ : D.active Finset.univ = D.C := by
  ext i j
  simp [active]

variable {s : Finset I} {i : I}

theorem active_in (h : i ∈ s) (x : I → ℝ) : (D.active s *ᵥ x) i = (D.C *ᵥ x) i := by
  have e : D.active s i = D.C i := by ext j; simp [active, h]
  exact congrArg (· ⬝ᵥ x) e

theorem active_out (h : i ∉ s) (x : I → ℝ) : (D.active s *ᵥ x) i = x i := by
  have e : D.active s i = Pi.single i 1 := by ext j; simp [active, h]
  exact (congrArg (· ⬝ᵥ x) e).trans (by rw [single_dotProduct, one_mul])

theorem active_le {x y : I → ℝ} (h : D.active s *ᵥ x ≤ D.active s *ᵥ y) : x ≤ y := by
  apply sub_nonpos.mp
  have ht : D.active s *ᵥ (x - y) ≤ 0 := by rw [mulVec_sub]; exact sub_nonpos.mpr h
  refine D.maximum_support _ (fun i hi ↦ ?_)
  by_cases he : i ∈ s
  · rw [← D.active_in he]
    exact ht i
  · exact False.elim (hi.not_ge ((D.active_out he _).symm.trans_le (ht i)))

theorem active_unit (s : Finset I) : IsUnit (D.active s).det := by
  rw [← isUnit_iff_isUnit_det,← mulVec_injective_iff_isUnit]
  exact fun _ _ h ↦ le_antisymm (D.active_le h.le) (D.active_le h.ge)

theorem det_ne : D.C.det ≠ 0 := by
  rw [← D.active_univ]
  exact (D.active_unit _).ne_zero

theorem cofactor (h : i ∉ s) : (D.active (insert i s)).adjugate i i = (D.active s).det := by
  rw [adjugate_apply]
  congr 1
  ext j k
  by_cases he : j = i
  · subst j
    rw [updateRow_self]
    simp [active, h]
  · rw [updateRow_ne he]
    simp [active, he]

theorem insert_det (h : i ∉ s) :
    (D.active (insert i s)).det * (D.active (insert i s))⁻¹ i i = (D.active s).det := by
  let M := D.active (insert i s)
  have e := M.det_smul_inv_mulVec_eq_cramer (Pi.single i 1) (D.active_unit _)
  rw [cramer_eq_adjugate_mulVec, mulVec_single_one, mulVec_single_one] at e
  rw [← D.cofactor h]
  exact congrFun e i

end TopologyByExample.MaltsevCompact.Diagram
