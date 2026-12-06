/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07

/-!
# Halbeisen 7.S.hausdorff_no_short_words: short reduced words of the Hausdorff group are not trivial

This item draws a consequence of the matrix computation in the preceding item: for every positive
number of letters, the product `ψ^{ε_n} φ ⋯ ψ^{ε_1} φ` of the rotations `ψ^{±1}` and `φ` is never the
identity, `φ`, `ψ` or `ψ⁻¹`. The formal statement quantifies over a number `n ≥ 1` and a sign pattern
`ε : Fin n → Bool` (`true` standing for `+1`, `false` for `-1`). The product is `hausdorffWordCore`
applied to the list `List.ofFn ε`, so the sign with index `0` is the leftmost factor; the book's indexing
runs the other way, which is immaterial because the claim holds for every sign pattern. The set of
excluded elements is written out as a `Set SO3`.

The proof follows the book's route. First, by induction on the length, the matrix of a word of length
`n ≥ 1` is `2^{-n}` times an integer pattern with a fixed placement of `√3` and parity conditions on the
integers. Then two entries of that pattern are nonzero (an odd integer is never zero), and those two
entries vanish in each of the four excluded matrices.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- The integer pattern of a word: the matrix with `√3` placed as in the book, scaled later by `2^{-n}`. -/
private noncomputable def wordA (a : Fin 5 → ℤ) (b : Fin 4 → ℤ) : Matrix (Fin 3) (Fin 3) ℝ :=
  !![(a 0 : ℝ), (b 0 : ℝ) * Real.sqrt 3, (b 1 : ℝ);
    (a 1 : ℝ) * Real.sqrt 3, (b 2 : ℝ), (b 3 : ℝ) * Real.sqrt 3;
    (a 2 : ℝ), (a 3 : ℝ) * Real.sqrt 3, (a 4 : ℝ)]

/-- The sign of a letter as an integer: `+1` for `true`, `-1` for `false`. -/
private def letterSign (c : Bool) : ℤ := if c then 1 else -1

private theorem letterSign_cases (c : Bool) : letterSign c = 1 ∨ letterSign c = -1 := by
  cases c <;> simp [letterSign]

/-- The new first-row-and-diagonal integers after one more letter with sign `σ`. -/
private def nextA (σ : ℤ) (a : Fin 5 → ℤ) (b : Fin 4 → ℤ) : Fin 5 → ℤ :=
  ![3 * σ * a 1 - a 2, a 1 + σ * a 2, 2 * a 0, 2 * b 0, 2 * b 1]

/-- The new `b`-integers after one more letter with sign `σ`. -/
private def nextB (σ : ℤ) (a : Fin 5 → ℤ) (b : Fin 4 → ℤ) : Fin 4 → ℤ :=
  ![σ * b 2 - a 3, 3 * σ * b 3 - a 4, b 2 + 3 * σ * a 3, b 3 + σ * a 4]

private theorem nextA_even (σ : ℤ) (hσ : σ = 1 ∨ σ = -1) (a : Fin 5 → ℤ) (b : Fin 4 → ℤ)
    (ha : ∀ i, Even (a i)) (hb : ∀ j, Odd (b j)) : ∀ i, Even (nextA σ a b i) := by
  have h0 := Int.even_iff.mp (ha 0)
  have h1 := Int.even_iff.mp (ha 1)
  have h2 := Int.even_iff.mp (ha 2)
  have h3 := Int.even_iff.mp (ha 3)
  have h4 := Int.even_iff.mp (ha 4)
  have k0 := Int.odd_iff.mp (hb 0)
  have k1 := Int.odd_iff.mp (hb 1)
  have k2 := Int.odd_iff.mp (hb 2)
  have k3 := Int.odd_iff.mp (hb 3)
  intro i
  rw [Int.even_iff]
  fin_cases i <;> rcases hσ with rfl | rfl <;> simp [nextA] <;> omega

private theorem nextB_odd (σ : ℤ) (hσ : σ = 1 ∨ σ = -1) (a : Fin 5 → ℤ) (b : Fin 4 → ℤ)
    (ha : ∀ i, Even (a i)) (hb : ∀ j, Odd (b j)) : ∀ j, Odd (nextB σ a b j) := by
  have h0 := Int.even_iff.mp (ha 0)
  have h1 := Int.even_iff.mp (ha 1)
  have h2 := Int.even_iff.mp (ha 2)
  have h3 := Int.even_iff.mp (ha 3)
  have h4 := Int.even_iff.mp (ha 4)
  have k0 := Int.odd_iff.mp (hb 0)
  have k1 := Int.odd_iff.mp (hb 1)
  have k2 := Int.odd_iff.mp (hb 2)
  have k3 := Int.odd_iff.mp (hb 3)
  intro j
  rw [Int.odd_iff]
  fin_cases j <;> rcases hσ with rfl | rfl <;> simp [nextB] <;> omega

/-- The matrix of the inverse of `ψ`. -/
private theorem psiInv_coe :
    ((hausdorffPsi⁻¹ : SO3) : Matrix (Fin 3) (Fin 3) ℝ) =
      (1 / 2 : ℝ) • !![-1, Real.sqrt 3, 0; -Real.sqrt 3, -1, 0; 0, 0, 2] := by
  have hs2 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have hPX : hausdorffPsiMat * ((1 / 2 : ℝ) • !![-1, Real.sqrt 3, 0; -Real.sqrt 3, -1, 0; 0, 0, 2]) = 1 := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [hausdorffPsiMat, Matrix.mul_apply, Fin.sum_univ_three] <;>
      first | (ring_nf; done) | (ring_nf; simp only [hs2]; ring_nf)
  have hNP : ((hausdorffPsi⁻¹ : SO3) : Matrix (Fin 3) (Fin 3) ℝ) * hausdorffPsiMat = 1 := by
    have h : ((hausdorffPsi⁻¹ * hausdorffPsi : SO3) : Matrix (Fin 3) (Fin 3) ℝ) = 1 := by
      rw [inv_mul_cancel]
      rfl
    exact h
  calc ((hausdorffPsi⁻¹ : SO3) : Matrix (Fin 3) (Fin 3) ℝ)
      = ((hausdorffPsi⁻¹ : SO3) : Matrix (Fin 3) (Fin 3) ℝ) * (hausdorffPsiMat *
          ((1 / 2 : ℝ) • !![-1, Real.sqrt 3, 0; -Real.sqrt 3, -1, 0; 0, 0, 2])) := by
        rw [hPX, mul_one]
    _ = (((hausdorffPsi⁻¹ : SO3) : Matrix (Fin 3) (Fin 3) ℝ) * hausdorffPsiMat) *
          ((1 / 2 : ℝ) • !![-1, Real.sqrt 3, 0; -Real.sqrt 3, -1, 0; 0, 0, 2]) := by
        rw [mul_assoc]
    _ = _ := by rw [hNP, one_mul]


/-- The matrix of a product in `SO(3)` is the product of the matrices. -/
private theorem coe_mul' (x y : SO3) :
    ((x * y : SO3) : Matrix (Fin 3) (Fin 3) ℝ) = (x : Matrix (Fin 3) (Fin 3) ℝ) * (y : Matrix (Fin 3) (Fin 3) ℝ) :=
  rfl

/-- The matrix of the sign factor `ψ^{±1}` of a letter. -/
private theorem psiSign_coe (c : Bool) :
    ((hausdorffPsiSign c : SO3) : Matrix (Fin 3) (Fin 3) ℝ) =
      (1 / 2 : ℝ) • !![-1, -((letterSign c : ℤ) : ℝ) * Real.sqrt 3, 0;
        ((letterSign c : ℤ) : ℝ) * Real.sqrt 3, -1, 0; 0, 0, 2] := by
  cases c
  · show ((hausdorffPsi⁻¹ : SO3) : Matrix (Fin 3) (Fin 3) ℝ) = _
    rw [psiInv_coe]
    simp [letterSign]
  · show ((hausdorffPsi : SO3) : Matrix (Fin 3) (Fin 3) ℝ) = _
    simp [letterSign, hausdorffPsi, hausdorffPsiMat]

/-- The matrix of one letter `ψ^{±1} φ`. -/
private theorem psiPhi_coe (c : Bool) :
    ((hausdorffPsiSign c * hausdorffPhi : SO3) : Matrix (Fin 3) (Fin 3) ℝ) =
      (1 / 2 : ℝ) • !![0, ((letterSign c : ℤ) : ℝ) * Real.sqrt 3, -1;
        0, 1, ((letterSign c : ℤ) : ℝ) * Real.sqrt 3; 2, 0, 0] := by
  rw [coe_mul', psiSign_coe]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [hausdorffPhi, hausdorffPhiMat, Matrix.mul_apply, Fin.sum_univ_three, letterSign]

/-- One step of the recursion: multiplying the matrix of a word on the left by `ψ^{±1} φ`. -/
private theorem wordStep (σ : ℤ) (hσ : σ = 1 ∨ σ = -1) (n : ℕ) (a : Fin 5 → ℤ) (b : Fin 4 → ℤ) :
    (1 / 2 : ℝ) • !![0, (σ : ℝ) * Real.sqrt 3, -1; 0, 1, (σ : ℝ) * Real.sqrt 3; 2, 0, 0] *
      ((1 / 2 ^ n : ℝ) • wordA a b) = (1 / 2 ^ (n + 1) : ℝ) • wordA (nextA σ a b) (nextB σ a b) := by
  have hs2 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have hQA : !![0, (σ : ℝ) * Real.sqrt 3, -1; 0, 1, (σ : ℝ) * Real.sqrt 3; 2, 0, 0] * wordA a b =
      wordA (nextA σ a b) (nextB σ a b) := by
    rcases hσ with rfl | rfl <;> ext i j <;> fin_cases i <;> fin_cases j <;>
      simp [wordA, nextA, nextB, Matrix.mul_apply, Fin.sum_univ_three] <;>
      first | (ring_nf; done) | (ring_nf; simp only [hs2]; ring_nf)
  rw [Matrix.smul_mul, Matrix.mul_smul, hQA, smul_smul]
  congr 1
  ring

/-- The word `hausdorffWordCore` splits off its leftmost letter. -/
private theorem hausdorffWordCore_cons (c : Bool) (l : List Bool) :
    hausdorffWordCore (c :: l) = (hausdorffPsiSign c * hausdorffPhi) * hausdorffWordCore l := by
  simp [hausdorffWordCore]

/-- A nonempty word has the matrix form `2^{-n}` times an integer pattern with parity conditions. -/
private theorem word_form : ∀ (l : List Bool), l ≠ [] → ∃ (a : Fin 5 → ℤ) (b : Fin 4 → ℤ),
    (∀ i, Even (a i)) ∧ (∀ j, Odd (b j)) ∧
      ((hausdorffWordCore l : SO3) : Matrix (Fin 3) (Fin 3) ℝ) =
        (1 / 2 ^ l.length : ℝ) • wordA a b
  | [], h => absurd rfl h
  | [c], _ => by
      refine ⟨![0, 0, 2, 0, 0], ![letterSign c, -1, 1, letterSign c], ?_, ?_, ?_⟩
      · intro i
        rw [Int.even_iff]
        fin_cases i <;> norm_num
      · intro j
        rw [Int.odd_iff]
        fin_cases j <;> cases c <;> norm_num [letterSign]
      · have h1 : hausdorffWordCore [c] = hausdorffPsiSign c * hausdorffPhi := by
          simp [hausdorffWordCore]
        rw [h1, psiPhi_coe]
        simp only [List.length_singleton]
        cases c <;> ext i j <;> fin_cases i <;> fin_cases j <;>
          simp [wordA, letterSign]
  | c :: c' :: l, _ => by
      obtain ⟨a, b, ha, hb, hM⟩ := word_form (c' :: l) (List.cons_ne_nil _ _)
      have hσ := letterSign_cases c
      refine ⟨nextA (letterSign c) a b, nextB (letterSign c) a b,
        nextA_even _ hσ a b ha hb, nextB_odd _ hσ a b ha hb, ?_⟩
      rw [hausdorffWordCore_cons, coe_mul', psiPhi_coe, hM, wordStep _ hσ]
      simp only [List.length_cons]

/-- Halbeisen 7.S.hausdorff_no_short_words. For every `n ≥ 1` and every choice of signs `ε₁, …, εₙ ∈ {±1}`,
the product `ψ^{εₙ} φ ⋯ ψ^{ε₁} φ` is not one of the four elements `ι`, `φ`, `ψ`, `ψ⁻¹` of `H`. -/
theorem hausdorff_word_core_not_mem (n : ℕ) (hn : 1 ≤ n) (ε : Fin n → Bool) :
    hausdorffWordCore (List.ofFn ε) ∉ ({1, hausdorffPhi, hausdorffPsi, hausdorffPsi⁻¹} : Set SO3) := by
  intro hmem
  have hne : List.ofFn ε ≠ [] := by
    intro h
    have := congrArg List.length h
    simp at this
    omega
  obtain ⟨a, b, _, hb, hM⟩ := word_form (List.ofFn ε) hne
  have hB0 : b 0 ≠ 0 := by
    intro h
    have := Int.odd_iff.mp (hb 0)
    rw [h] at this
    norm_num at this
  have hB1 : b 1 ≠ 0 := by
    intro h
    have := Int.odd_iff.mp (hb 1)
    rw [h] at this
    norm_num at this
  have hs : Real.sqrt 3 ≠ 0 := by positivity
  have e01 : ((hausdorffWordCore (List.ofFn ε) : SO3) : Matrix (Fin 3) (Fin 3) ℝ) 0 1 ≠ 0 := by
    have hw : wordA a b 0 1 = (b 0 : ℝ) * Real.sqrt 3 := by simp [wordA]
    rw [hM, Matrix.smul_apply, hw, smul_eq_mul]
    exact mul_ne_zero (by positivity) (mul_ne_zero (Int.cast_ne_zero.mpr hB0) hs)
  have e02 : ((hausdorffWordCore (List.ofFn ε) : SO3) : Matrix (Fin 3) (Fin 3) ℝ) 0 2 ≠ 0 := by
    have hw : wordA a b 0 2 = (b 1 : ℝ) := by simp [wordA]
    rw [hM, Matrix.smul_apply, hw, smul_eq_mul]
    exact mul_ne_zero (by positivity) (Int.cast_ne_zero.mpr hB1)
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hmem
  rcases hmem with h | h | h | h
  · apply e01
    have key : ((hausdorffWordCore (List.ofFn ε) : SO3) : Matrix (Fin 3) (Fin 3) ℝ) =
        ((1 : SO3) : Matrix (Fin 3) (Fin 3) ℝ) := by rw [h]
    rw [key]
    simp
  · apply e01
    have key : ((hausdorffWordCore (List.ofFn ε) : SO3) : Matrix (Fin 3) (Fin 3) ℝ) =
        ((hausdorffPhi : SO3) : Matrix (Fin 3) (Fin 3) ℝ) := by rw [h]
    rw [key]
    simp [hausdorffPhi, hausdorffPhiMat]
  · apply e02
    have key : ((hausdorffWordCore (List.ofFn ε) : SO3) : Matrix (Fin 3) (Fin 3) ℝ) =
        ((hausdorffPsi : SO3) : Matrix (Fin 3) (Fin 3) ℝ) := by rw [h]
    rw [key]
    simp [hausdorffPsi, hausdorffPsiMat]
  · apply e02
    have key : ((hausdorffWordCore (List.ofFn ε) : SO3) : Matrix (Fin 3) (Fin 3) ℝ) =
        ((hausdorffPsi⁻¹ : SO3) : Matrix (Fin 3) (Fin 3) ℝ) := by rw [h]
    rw [key, psiInv_coe]
    simp

end Halbeisen
