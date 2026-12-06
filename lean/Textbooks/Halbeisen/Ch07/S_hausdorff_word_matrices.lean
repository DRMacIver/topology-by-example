/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07

/-!
# Halbeisen 7.S.hausdorff_word_matrices: matrix form of the alternating words in `H`

This file states the one claim of the item: a short inductive exercise giving the shape of the matrices of the
words `ψ^{ε_n} φ ⋯ ψ^{ε_1} φ` in the Hausdorff group. Each such product, multiplied by `2^n`, is an explicit
`3 × 3` pattern whose entries are integers, with a fixed `√3` placement, and with parity conditions on the
integers. The signs `ε_k` are coded by Booleans as in the glossary (`true` is `+1`, `false` is `-1`), and the
list of signs is read so that its head is the leftmost factor, as in the glossary's `hausdorffWordCore`. The
exercise is stated for words of length at least one.

The proof is the induction the exercise asks for. The base words `ψ^{±1} φ` are computed directly. For the
inductive step, multiplying a pattern on the left by `ψ^{±1} φ` gives, after doubling, again a pattern: the
new integer entries are explicit linear combinations of the old ones, and the parity conditions are preserved
by checking each combination modulo `2`. The identity `√3 · √3 = 3` is the only fact about `√3` used.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

noncomputable section

/-! ### Matrices of the generators -/

/-- The matrix of `ψ⁻¹`, the inverse of the rotation `ψ` (its transpose), with the factor `1/2`. -/
private def psiInvMat : Matrix (Fin 3) (Fin 3) ℝ :=
  (1 / 2 : ℝ) • !![-1, Real.sqrt 3, 0; -Real.sqrt 3, -1, 0; 0, 0, 2]

/-- The pattern of the statement, with integer entries `a` and `b` placed as in the book's matrix. -/
private def pat (a : Fin 5 → ℤ) (b : Fin 4 → ℤ) : Matrix (Fin 3) (Fin 3) ℝ :=
  !![(a 0 : ℝ), (b 0 : ℝ) * Real.sqrt 3, (b 1 : ℝ);
    (a 1 : ℝ) * Real.sqrt 3, (b 2 : ℝ), (b 3 : ℝ) * Real.sqrt 3;
    (a 2 : ℝ), (a 3 : ℝ) * Real.sqrt 3, (a 4 : ℝ)]

private lemma sqrt3_sq : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)

private lemma coe_psi : ((hausdorffPsi : SO3) : Matrix (Fin 3) (Fin 3) ℝ) = hausdorffPsiMat := rfl

private lemma coe_phi : ((hausdorffPhi : SO3) : Matrix (Fin 3) (Fin 3) ℝ) = hausdorffPhiMat := rfl

private lemma coe_psi_inv :
    ((hausdorffPsi⁻¹ : SO3) : Matrix (Fin 3) (Fin 3) ℝ) = psiInvMat := by
  show star hausdorffPsiMat = psiInvMat
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [psiInvMat, hausdorffPsiMat, Matrix.star_apply]

private lemma coe_head_true (W : SO3) :
    ((hausdorffPsiSign true * hausdorffPhi * W : SO3) : Matrix (Fin 3) (Fin 3) ℝ) =
      hausdorffPsiMat * hausdorffPhiMat * (W : Matrix (Fin 3) (Fin 3) ℝ) := by
  simp [hausdorffPsiSign, coe_psi, coe_phi, mul_assoc]

private lemma coe_head_false (W : SO3) :
    ((hausdorffPsiSign false * hausdorffPhi * W : SO3) : Matrix (Fin 3) (Fin 3) ℝ) =
      psiInvMat * hausdorffPhiMat * (W : Matrix (Fin 3) (Fin 3) ℝ) := by
  simp [hausdorffPsiSign, coe_psi_inv, coe_phi, mul_assoc]

/-! ### The two one-letter computations -/

private lemma step_plus (a : Fin 5 → ℤ) (c : Fin 4 → ℤ) :
    hausdorffPsiMat * hausdorffPhiMat * pat a c =
      (1 / 2 : ℝ) • pat ![3 * a 1 - a 2, a 2 + a 1, 2 * a 0, 2 * c 0, 2 * c 1]
        ![c 2 - a 3, 3 * c 3 - a 4, 3 * a 3 + c 2, a 4 + c 3] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [pat, hausdorffPsiMat, hausdorffPhiMat, Matrix.mul_apply, Fin.sum_univ_three] <;>
    ring_nf <;> simp only [sqrt3_sq] <;> ring

private lemma step_minus (a : Fin 5 → ℤ) (c : Fin 4 → ℤ) :
    psiInvMat * hausdorffPhiMat * pat a c =
      (1 / 2 : ℝ) • pat ![-(3 * a 1 + a 2), a 1 - a 2, 2 * a 0, 2 * c 0, 2 * c 1]
        ![-(a 3 + c 2), -(a 4 + 3 * c 3), c 2 - 3 * a 3, c 3 - a 4] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [pat, psiInvMat, hausdorffPhiMat, Matrix.mul_apply, Fin.sum_univ_three] <;>
    ring_nf <;> simp only [sqrt3_sq] <;> ring

/-! ### Induction on the word -/

private lemma hausdorffWordCore_cons (b : Bool) (l : List Bool) :
    hausdorffWordCore (b :: l) = hausdorffPsiSign b * hausdorffPhi * hausdorffWordCore l := by
  simp [hausdorffWordCore, mul_assoc]

private lemma word_form : ∀ (l : List Bool) (b : Bool), ∃ (a : Fin 5 → ℤ) (c : Fin 4 → ℤ),
    (∀ i, Even (a i)) ∧ (∀ j, Odd (c j)) ∧
      ((hausdorffWordCore (b :: l) : SO3) : Matrix (Fin 3) (Fin 3) ℝ) =
        (1 / 2 ^ (l.length + 1) : ℝ) • pat a c
  | [], true => by
    refine ⟨![0, 0, 2, 0, 0], ![1, -1, 1, 1], ?_, ?_, ?_⟩
    · intro i; rw [Int.even_iff]; fin_cases i <;> norm_num
    · intro j; rw [Int.odd_iff]; fin_cases j <;> norm_num
    · rw [show hausdorffWordCore [true] = hausdorffPsiSign true * hausdorffPhi * 1 by
        simp [hausdorffWordCore], coe_head_true]
      ext i j
      fin_cases i <;> fin_cases j <;>
        simp [pat, hausdorffPsiMat, hausdorffPhiMat, Matrix.mul_apply, Fin.sum_univ_three]
  | [], false => by
    refine ⟨![0, 0, 2, 0, 0], ![-1, -1, 1, -1], ?_, ?_, ?_⟩
    · intro i; rw [Int.even_iff]; fin_cases i <;> norm_num
    · intro j; rw [Int.odd_iff]; fin_cases j <;> norm_num
    · rw [show hausdorffWordCore [false] = hausdorffPsiSign false * hausdorffPhi * 1 by
        simp [hausdorffWordCore], coe_head_false]
      ext i j
      fin_cases i <;> fin_cases j <;>
        simp [pat, psiInvMat, hausdorffPhiMat, Matrix.mul_apply, Fin.sum_univ_three]
  | c :: l, true => by
    obtain ⟨a, d, ha, hd, h⟩ := word_form l c
    have ha' : ∀ i, a i % 2 = 0 := fun i => Int.even_iff.mp (ha i)
    have hd' : ∀ j, d j % 2 = 1 := fun j => Int.odd_iff.mp (hd j)
    have a0 := ha' 0
    have a1 := ha' 1
    have a2 := ha' 2
    have a3 := ha' 3
    have a4 := ha' 4
    have d0 := hd' 0
    have d1 := hd' 1
    have d2 := hd' 2
    have d3 := hd' 3
    refine ⟨![3 * a 1 - a 2, a 2 + a 1, 2 * a 0, 2 * d 0, 2 * d 1],
      ![d 2 - a 3, 3 * d 3 - a 4, 3 * a 3 + d 2, a 4 + d 3], ?_, ?_, ?_⟩
    · intro i; rw [Int.even_iff]; fin_cases i <;> simp <;> omega
    · intro j; rw [Int.odd_iff]; fin_cases j <;> simp <;> omega
    · rw [hausdorffWordCore_cons, coe_head_true, h, Matrix.mul_smul, step_plus, smul_smul]
      congr 1
      rw [List.length_cons]
      ring
  | c :: l, false => by
    obtain ⟨a, d, ha, hd, h⟩ := word_form l c
    have ha' : ∀ i, a i % 2 = 0 := fun i => Int.even_iff.mp (ha i)
    have hd' : ∀ j, d j % 2 = 1 := fun j => Int.odd_iff.mp (hd j)
    have a0 := ha' 0
    have a1 := ha' 1
    have a2 := ha' 2
    have a3 := ha' 3
    have a4 := ha' 4
    have d0 := hd' 0
    have d1 := hd' 1
    have d2 := hd' 2
    have d3 := hd' 3
    refine ⟨![-(3 * a 1 + a 2), a 1 - a 2, 2 * a 0, 2 * d 0, 2 * d 1],
      ![-(a 3 + d 2), -(a 4 + 3 * d 3), d 2 - 3 * a 3, d 3 - a 4], ?_, ?_, ?_⟩
    · intro i; rw [Int.even_iff]; fin_cases i <;> simp <;> omega
    · intro j; rw [Int.odd_iff]; fin_cases j <;> simp <;> omega
    · rw [hausdorffWordCore_cons, coe_head_false, h, Matrix.mul_smul, step_minus, smul_smul]
      congr 1
      rw [List.length_cons]
      ring

/-- Halbeisen 7.S.hausdorff_word_matrices. For every alternating word of positive length in `ψ^{±1}` and `φ`,
the matrix of the word, multiplied by `2^n` where `n` is the length, is an integer pattern with the stated
placement of `√3` and the stated parities of its entries. -/
theorem hausdorff_word_matrix_form (l : List Bool) (hl : 1 ≤ l.length) :
    ∃ (a : Fin 5 → ℤ) (b : Fin 4 → ℤ), (∀ i, Even (a i)) ∧ (∀ j, Odd (b j)) ∧
      ((hausdorffWordCore l : SO3) : Matrix (Fin 3) (Fin 3) ℝ) =
        (1 / 2 ^ l.length : ℝ) •
          !![(a 0 : ℝ), (b 0 : ℝ) * Real.sqrt 3, (b 1 : ℝ);
            (a 1 : ℝ) * Real.sqrt 3, (b 2 : ℝ), (b 3 : ℝ) * Real.sqrt 3;
            (a 2 : ℝ), (a 3 : ℝ) * Real.sqrt 3, (a 4 : ℝ)] := by
  cases l with
  | nil => simp at hl
  | cons b l => exact word_form l b

end

end Halbeisen
