/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07
import Halbeisen.Ch07.S_hausdorff_no_short_words

/-!
# Halbeisen 7.S.robinson_chi_word_nontrivial: the alternating words in χ and φ are not the identity

The item states that, for every `k ≥ 1` and all non-zero integer exponents `p₁, …, p_k`, the word
`χ^{p₁} φ χ^{p₂} φ ⋯ φ χ^{p_k}` in `SO(3)` differs from the identity. The word is written with the glossary's
`robinsonChi` and `hausdorffPhi`, and the identity is `1`. The notion `robinsonChi` is the glossary's
rotation `ψφψ`. The claim is stated for the explicit word built from a list of exponents indexed by
`Fin k`, so the case `k = 0` is excluded by the hypothesis `1 ≤ k` as in the book.

The proof follows the book's reduction to the earlier result that the words of the Hausdorff group with no
leading `φ` are not trivial. Each power `χ^p` with `p ≠ 0` is a product `W · ψ^{±1}`, where `W` is a
product of letters `ψ^{±1} φ`, and is therefore of the form `core A · ψ^{±1}` with `A` a non-empty list of
signs (`hausdorffWordCore` is that product of letters). Multiplying such elements with `φ` in between keeps
this shape, since a letter `ψ^{t} φ` is itself a letter. If the whole word were the identity, then
`core A` would be `ψ` or `ψ⁻¹`, which the earlier no-short-words result rules out.

The identities used are `φ² = 1` and `ψ³ = 1`, which are checked by matrix computation, and the
inversion `ψ⁻¹ = ψ²` that follows from them.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

-- LOCAL DEF

/-- Halbeisen 7.S.robinson_chi_word_nontrivial. The word `χ^{p₁} φ χ^{p₂} φ ⋯ φ χ^{p_k}` in `SO(3)`
for exponents `p : Fin k → ℤ`, written as the product of the powers of `χ` interleaved with copies of
`φ`. new (a name for the word displayed in the item). -/
noncomputable def robinsonChiPhiWord {k : ℕ} (p : Fin k → ℤ) : SO3 :=
  ((List.ofFn fun i : Fin k => robinsonChi ^ p i).intersperse hausdorffPhi).prod

private lemma hb_sqrt3_sq : Real.sqrt 3 * Real.sqrt 3 = 3 := Real.mul_self_sqrt (by norm_num)

private lemma hb_sqrt3_pow_two : Real.sqrt 3 ^ 2 = 3 := by
  rw [sq]
  exact hb_sqrt3_sq

private lemma hb_sqrt3_pow_three : Real.sqrt 3 ^ 3 = 3 * Real.sqrt 3 := by
  rw [pow_succ, hb_sqrt3_pow_two]

private lemma hb_coe_mul (x y : SO3) :
    ((x * y : SO3) : Matrix (Fin 3) (Fin 3) ℝ) = (x : Matrix (Fin 3) (Fin 3) ℝ) * (y : Matrix (Fin 3) (Fin 3) ℝ) :=
  rfl

private lemma hb_psi_coe : ((hausdorffPsi : SO3) : Matrix (Fin 3) (Fin 3) ℝ) = hausdorffPsiMat := rfl

private lemma hb_phi_sq : hausdorffPhi ^ 2 = 1 := by
  apply Subtype.ext
  rw [sq]
  show hausdorffPhiMat * hausdorffPhiMat = (1 : Matrix (Fin 3) (Fin 3) ℝ)
  rw [Matrix.one_fin_three]
  simp [hausdorffPhiMat]

private lemma hb_psi_cube : hausdorffPsi ^ 3 = 1 := by
  apply Subtype.ext
  rw [pow_succ, pow_two, hb_coe_mul, hb_coe_mul, hb_psi_coe]
  show hausdorffPsiMat * hausdorffPsiMat * hausdorffPsiMat = (1 : Matrix (Fin 3) (Fin 3) ℝ)
  rw [Matrix.one_fin_three]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [hausdorffPsiMat, Matrix.mul_apply, Fin.sum_univ_three] <;> ring_nf <;>
    simp only [hb_sqrt3_pow_two, hb_sqrt3_pow_three] <;> ring_nf

/-- The inverse of `φ` is `φ`. -/
private lemma hb_phi_inv : hausdorffPhi⁻¹ = hausdorffPhi :=
  inv_eq_of_mul_eq_one_right (by rw [← sq]; exact hb_phi_sq)

/-- The inverse of `ψ` is `ψ²`. -/
private lemma hb_psi_inv : hausdorffPsi⁻¹ = hausdorffPsi ^ 2 := by
  have h : hausdorffPsi * hausdorffPsi ^ 2 = 1 := by
    rw [← pow_succ']
    exact hb_psi_cube
  exact inv_eq_of_mul_eq_one_right h

/-- Two inverse copies of `ψ` multiply to `ψ`. -/
private lemma hb_psi_inv_mul_inv : hausdorffPsi⁻¹ * hausdorffPsi⁻¹ = hausdorffPsi := by
  rw [hb_psi_inv, ← pow_add]
  rw [show (2 + 2 : ℕ) = 3 + 1 from rfl, pow_succ, hb_psi_cube, one_mul]

private lemma hb_sign_true : hausdorffPsiSign true = hausdorffPsi := by
  simp [hausdorffPsiSign]

private lemma hb_sign_false : hausdorffPsiSign false = hausdorffPsi⁻¹ := by
  simp [hausdorffPsiSign]

/-- The letter-product of a list of signs, with the book's convention that a letter is `ψ^{±1} φ`. -/
private lemma hb_core_append (A B : List Bool) :
    hausdorffWordCore (A ++ B) = hausdorffWordCore A * hausdorffWordCore B := by
  simp [hausdorffWordCore, List.map_append, List.prod_append]

private lemma hb_core_cons (b : Bool) (B : List Bool) :
    hausdorffWordCore (b :: B) = hausdorffPsiSign b * hausdorffPhi * hausdorffWordCore B := by
  simp [hausdorffWordCore, mul_assoc]

private lemma hb_core_single (b : Bool) :
    hausdorffWordCore [b] = hausdorffPsiSign b * hausdorffPhi := by
  simp [hausdorffWordCore]

/-- Elements of the form `core A · ψ^{±1}` with `A` a non-empty list of signs. -/
private def HbGood (x : SO3) : Prop :=
  ∃ A : List Bool, A ≠ [] ∧ ∃ t : Bool, x = hausdorffWordCore A * hausdorffPsiSign t

private lemma hb_good_mul_phi_mul {x y : SO3} (hx : HbGood x) (hy : HbGood y) :
    HbGood (x * hausdorffPhi * y) := by
  obtain ⟨A, hA, t, rfl⟩ := hx
  obtain ⟨B, _, s, rfl⟩ := hy
  refine ⟨A ++ t :: B, by simp [hA], s, ?_⟩
  rw [hb_core_append, hb_core_cons]
  simp only [mul_assoc]

private lemma hb_good_intersperse_aux (a : SO3) (L : List SO3) (ha : HbGood a)
    (hL : ∀ x ∈ L, HbGood x) :
    HbGood ((a :: L).intersperse hausdorffPhi).prod := by
  induction L generalizing a with
  | nil => simpa using ha
  | cons b L ih =>
    rw [List.intersperse_cons_cons]
    simp only [List.prod_cons]
    rw [← mul_assoc]
    have hrest := ih b (hL b (by simp)) (fun x hx => hL x (by simp [hx]))
    exact hb_good_mul_phi_mul ha hrest

private lemma hb_good_intersperse (L : List SO3) (hL : L ≠ []) (hG : ∀ x ∈ L, HbGood x) :
    HbGood (L.intersperse hausdorffPhi).prod := by
  cases L with
  | nil => exact absurd rfl hL
  | cons a L' => exact hb_good_intersperse_aux a L' (hG a (by simp)) (fun x hx => hG x (by simp [hx]))

/-- The positive powers of `χ`: `χ^{n+1} = core (true :: replicate n false) · ψ`. -/
private lemma hb_chi_pow_pos (n : ℕ) :
    robinsonChi ^ (n + 1) = hausdorffWordCore (true :: List.replicate n false) * hausdorffPsi := by
  induction n with
  | zero =>
    simp [robinsonChi, hausdorffWordCore, hausdorffPsiSign]
  | succ n ih =>
    have hrep : true :: List.replicate (n + 1) false =
        (true :: List.replicate n false) ++ [false] := by
      rw [List.replicate_succ', List.cons_append]
    rw [pow_succ, ih, hrep, hb_core_append, hb_core_single, hb_sign_false]
    unfold robinsonChi
    rw [hb_psi_inv, sq]
    simp only [mul_assoc]

/-- The inverse of `χ`: `χ⁻¹ = ψ⁻¹ φ ψ⁻¹`. -/
private lemma hb_chi_inv : robinsonChi⁻¹ = hausdorffPsi⁻¹ * hausdorffPhi * hausdorffPsi⁻¹ := by
  unfold robinsonChi
  simp only [mul_inv_rev, hb_phi_inv, mul_assoc]

/-- The negative powers of `χ`: `χ^{-(n+1)} = core (false :: replicate n true) · ψ⁻¹`. -/
private lemma hb_chi_pow_neg (n : ℕ) :
    robinsonChi ^ (-((n : ℤ) + 1)) =
      hausdorffWordCore (false :: List.replicate n true) * hausdorffPsi⁻¹ := by
  induction n with
  | zero =>
    rw [show -(((0 : ℕ) : ℤ) + 1) = -1 by norm_num, zpow_neg_one, hb_chi_inv]
    simp [hausdorffWordCore, hausdorffPsiSign, mul_assoc]
  | succ n ih =>
    have hexp : -(((n + 1 : ℕ) : ℤ) + 1) = -((n : ℤ) + 1) + (-1) := by push_cast; ring
    have hrep : false :: List.replicate (n + 1) true =
        (false :: List.replicate n true) ++ [true] := by
      rw [List.replicate_succ', List.cons_append]
    rw [hexp, zpow_add, zpow_neg_one, ih, hrep, hb_core_append, hb_core_single, hb_sign_true,
      hb_chi_inv]
    have key : hausdorffPsi⁻¹ * (hausdorffPsi⁻¹ * hausdorffPhi * hausdorffPsi⁻¹) =
        hausdorffPsi * hausdorffPhi * hausdorffPsi⁻¹ := by
      calc hausdorffPsi⁻¹ * (hausdorffPsi⁻¹ * hausdorffPhi * hausdorffPsi⁻¹)
          = (hausdorffPsi⁻¹ * hausdorffPsi⁻¹) * hausdorffPhi * hausdorffPsi⁻¹ := by
            simp only [mul_assoc]
        _ = hausdorffPsi * hausdorffPhi * hausdorffPsi⁻¹ := by rw [hb_psi_inv_mul_inv]
    rw [mul_assoc, key]
    simp only [mul_assoc]

/-- Every power `χ^p` with `p ≠ 0` lies in the shape `HbGood`. -/
private lemma hb_chi_zpow_good (p : ℤ) (hp : p ≠ 0) : HbGood (robinsonChi ^ p) := by
  rcases lt_or_gt_of_ne hp with h | h
  · obtain ⟨n, hn⟩ : ∃ n : ℕ, p = -((n : ℤ) + 1) := ⟨(-p - 1).toNat, by omega⟩
    subst hn
    exact ⟨false :: List.replicate n true, by simp, false, by
      rw [hb_chi_pow_neg n, hb_sign_false]⟩
  · obtain ⟨n, hn⟩ : ∃ n : ℕ, p = (n : ℤ) + 1 := ⟨(p - 1).toNat, by omega⟩
    subst hn
    refine ⟨true :: List.replicate n false, by simp, true, ?_⟩
    rw [show (n : ℤ) + 1 = ((n + 1 : ℕ) : ℤ) by push_cast; ring, zpow_natCast, hb_chi_pow_pos n,
      hb_sign_true]

/-- The word `χ^{p₁} φ ⋯ φ χ^{p_k}` lies in the shape `HbGood` when `k ≥ 1`. -/
private lemma hb_word_good (k : ℕ) (hk : 1 ≤ k) (p : Fin k → ℤ) (hp : ∀ i, p i ≠ 0) :
    HbGood ((List.ofFn fun i : Fin k => robinsonChi ^ p i).intersperse hausdorffPhi).prod := by
  have hne : List.ofFn (fun i : Fin k => robinsonChi ^ p i) ≠ [] := by
    intro h
    have hlen := congrArg List.length h
    simp at hlen
    omega
  refine hb_good_intersperse _ hne ?_
  intro x hx
  obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hx
  exact hb_chi_zpow_good (p i) (hp i)

theorem robinson_chi_word_ne_one (k : ℕ) (hk : 1 ≤ k) (p : Fin k → ℤ) (hp : ∀ i, p i ≠ 0) :
    robinsonChiPhiWord p ≠ 1 := by
  intro h
  have hG : HbGood (robinsonChiPhiWord p) := hb_word_good k hk p hp
  obtain ⟨A, hA, t, hAt⟩ := hG
  rw [h] at hAt
  have hcore : hausdorffWordCore A = (hausdorffPsiSign t)⁻¹ :=
    eq_inv_of_mul_eq_one_left hAt.symm
  have hnot := hausdorff_word_core_not_mem A.length (List.length_pos_iff.mpr hA) A.get
  rw [List.ofFn_get] at hnot
  apply hnot
  rw [hcore]
  cases t <;> simp [hausdorffPsiSign]

end Halbeisen
