/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch07
import Halbeisen.Ch07.S_robinson_chi_word_nontrivial

/-!
# Halbeisen 7.S.robinson_reduced_products: alternating products of Robinson's rotations are not the identity

The item states, as an exercise, that a product of powers of the rotations `φ_1, …, φ_4` of Robinson's
group is never the identity, provided the powers are non-zero integers and consecutive factors use
different rotations. The Lean statement takes a number `k ≥ 1` of factors, a family `p : Fin k → ℤ` of
non-zero exponents, and a family `i : Fin k → ℕ` of indices with values in `{1, 2, 3, 4}`. The book's
indices `i_1, …, i_k` are the values of `i` at `0, …, k - 1`, so the condition `i_l ≠ i_{l+1}` reads
`i l ≠ i l'` whenever `l'.val = l.val + 1`. The product is taken in the book's order, the first factor
leftmost (`List.ofFn`), and the book's `ι` is the identity `1` of `SO(3)`. The powers are integer powers
in the group `SO(3)`, and the rotations are the glossary's `robinsonPhi`.

Two conventions are used. The indices are 0-based in `Fin k`, as above, and the restriction of `i` to
`{1, …, 4}` is stated as a hypothesis, since `robinsonPhi` is defined for every natural number. No
degenerate-case hypothesis is added: the book's assumption `k ≥ 1` is kept, since the empty product is
the identity. No labelling is involved, so the lightface convention does not apply. The item's statement
is formalized here, and its proof is given in full.

The proof reduces the product to a word in `χ` and `φ` of the kind treated by the earlier result
`robinson_chi_word_ne_one`. Writing `φ_m = χ^m φ χ^m`, each power of `φ_m` is a word in which `χ`-blocks
alternate with copies of `φ`, and the blocks at the junction of two consecutive factors merge into one
block. Its exponent is a sum `±i_l ± i_{l+1}`, which is non-zero because the consecutive indices differ
(or because the signs agree). The auxiliary words are written as lists of exponents, with the list
notation private to this file.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- The word `χ^{x₁} φ χ^{x₂} φ ⋯ φ χ^{x_n}` of `SO(3)` for a list of exponents `x₁, …, x_n`, with the
empty list giving the identity. Private helper; it is a list form of the word in the earlier result. -/
private noncomputable def rrWord : List ℤ → SO3
  | [] => 1
  | [x] => robinsonChi ^ x
  | x :: y :: L => robinsonChi ^ x * hausdorffPhi * rrWord (y :: L)

private lemma rrWord_nil : rrWord [] = 1 := rfl

private lemma rrWord_single (x : ℤ) : rrWord [x] = robinsonChi ^ x := rfl

private lemma rrWord_cons_cons (x y : ℤ) (L : List ℤ) :
    rrWord (x :: y :: L) = robinsonChi ^ x * hausdorffPhi * rrWord (y :: L) := rfl

/-- A word with a non-empty tail splits off its first exponent. -/
private lemma rrWord_cons (z : ℤ) (M : List ℤ) (hM : M ≠ []) :
    rrWord (z :: M) = robinsonChi ^ z * hausdorffPhi * rrWord M := by
  cases M with
  | nil => exact absurd rfl hM
  | cons m M' => exact rrWord_cons_cons z m M'

/-- Two adjacent blocks merge into one block when the junction is between a block and the next block
with no `φ` in between. -/
private lemma rrWord_merge (L1 : List ℤ) (x y : ℤ) (G : List ℤ) :
    rrWord (L1 ++ [x]) * rrWord (y :: G) = rrWord (L1 ++ (x + y) :: G) := by
  induction L1 with
  | nil =>
    simp only [List.nil_append]
    cases G with
    | nil =>
      rw [rrWord_single, rrWord_single, rrWord_single, zpow_add]
    | cons g G' =>
      rw [rrWord_single, rrWord_cons_cons y g G', rrWord_cons_cons (x + y) g G', zpow_add]
      simp only [mul_assoc]
  | cons z L1' ih =>
    rw [List.cons_append, List.cons_append,
      rrWord_cons z (L1' ++ [x]) (by simp), rrWord_cons z (L1' ++ (x + y) :: G) (by simp), ← ih]
    simp only [mul_assoc]

/-- The list form of the word agrees with the product of the powers interleaved with `φ`. -/
private lemma rrWord_eq_intersperse (L : List ℤ) :
    rrWord L = ((L.map fun z => robinsonChi ^ z).intersperse hausdorffPhi).prod := by
  induction L with
  | nil => simp [rrWord_nil]
  | cons x L ih =>
    cases L with
    | nil => simp [rrWord_single]
    | cons y L' =>
      rw [rrWord_cons_cons x y L', ih]
      simp [List.intersperse_cons_cons, mul_assoc]

/-- The word of a family `p : Fin k → ℤ` is the list word of the list of its values. -/
private lemma robinsonChiPhiWord_eq_rrWord {k : ℕ} (p : Fin k → ℤ) :
    robinsonChiPhiWord p = rrWord (List.ofFn p) := by
  unfold robinsonChiPhiWord
  rw [rrWord_eq_intersperse, List.map_ofFn]
  rfl

private lemma rr_phi_sq : hausdorffPhi ^ 2 = 1 := by
  apply Subtype.ext
  rw [sq]
  show hausdorffPhiMat * hausdorffPhiMat = (1 : Matrix (Fin 3) (Fin 3) ℝ)
  rw [Matrix.one_fin_three]
  simp [hausdorffPhiMat]

private lemma rr_phi_inv : hausdorffPhi⁻¹ = hausdorffPhi :=
  inv_eq_of_mul_eq_one_right (by rw [← sq]; exact rr_phi_sq)

/-- The rotation `φ_a` is the list word `χ^a φ χ^a`. -/
private lemma robinsonPhi_eq_rrWord (a : ℕ) : robinsonPhi a = rrWord [(a : ℤ), (a : ℤ)] := by
  rw [rrWord_cons_cons, rrWord_single]
  simp [robinsonPhi]

/-- The square of `χ^b φ χ^b` in list form. -/
private lemma rrWord_pow (b : ℤ) (n : ℕ) :
    rrWord [b, b] ^ (n + 1) = rrWord (b :: (List.replicate n (2 * b) ++ [b])) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ih]
    have h1 : b :: (List.replicate n (2 * b) ++ [b]) = (b :: List.replicate n (2 * b)) ++ [b] := by
      simp
    have h2 : b :: (List.replicate (n + 1) (2 * b) ++ [b]) =
        (b :: List.replicate n (2 * b)) ++ (b + b) :: [b] := by
      simp [List.replicate_succ', two_mul]
    rw [h1, h2, rrWord_merge]

/-- A power `φ_a^p` with `p ≠ 0` and `a ≥ 1` is a list word whose first and last exponents are both
`±a`, and whose exponents are all non-zero. -/
private lemma rr_factor (a : ℕ) (ha : 1 ≤ a) (p : ℤ) (hp : p ≠ 0) :
    ∃ (c : ℤ) (H : List ℤ), (c = (a : ℤ) ∨ c = -(a : ℤ)) ∧ (∀ z ∈ c :: (H ++ [c]), z ≠ 0) ∧
      robinsonPhi a ^ p = rrWord (c :: (H ++ [c])) := by
  rcases lt_or_gt_of_ne hp with h | h
  · obtain ⟨n, rfl⟩ : ∃ n : ℕ, p = -((n : ℤ) + 1) := ⟨(-p - 1).toNat, by omega⟩
    refine ⟨-(a : ℤ), List.replicate n (2 * -(a : ℤ)), Or.inr rfl, ?_, ?_⟩
    · intro z hz
      simp at hz
      omega
    · have hneg : -((n : ℤ) + 1) = -(((n + 1 : ℕ)) : ℤ) := by push_cast; ring
      have hinv : (rrWord [(a : ℤ), (a : ℤ)])⁻¹ = rrWord [-(a : ℤ), -(a : ℤ)] := by
        simp only [rrWord_cons_cons, rrWord_single, mul_inv_rev, rr_phi_inv, zpow_neg]
        simp only [mul_assoc]
      rw [robinsonPhi_eq_rrWord, hneg, zpow_neg, zpow_natCast, ← inv_pow, hinv, rrWord_pow]
  · obtain ⟨n, rfl⟩ : ∃ n : ℕ, p = (n : ℤ) + 1 := ⟨(p - 1).toNat, by omega⟩
    refine ⟨(a : ℤ), List.replicate n (2 * (a : ℤ)), Or.inl rfl, ?_, ?_⟩
    · intro z hz
      simp at hz
      omega
    · rw [show (n : ℤ) + 1 = ((n + 1 : ℕ) : ℤ) by push_cast; ring, zpow_natCast,
        robinsonPhi_eq_rrWord, rrWord_pow]

/-- Two adjacent junction exponents, each `±` a positive number, sum to a non-zero integer when the
absolute values differ. -/
private lemma rr_sum_ne (c c' a a' : ℤ) (hc : c = a ∨ c = -a) (hc' : c' = a' ∨ c' = -a')
    (ha : 0 < a) (ha' : 0 < a') (hne : a ≠ a') : c + c' ≠ 0 := by
  rcases hc with rfl | rfl <;> rcases hc' with rfl | rfl <;> omega

/-- The induction for the main statement: a product of `k + 1` factors is a list word whose first
exponent is `±i_0`, and whose exponents are all non-zero. -/
private lemma rr_main (k : ℕ) : ∀ (p : Fin (k + 1) → ℤ) (i : Fin (k + 1) → ℕ),
    (∀ l, p l ≠ 0) → (∀ l, 1 ≤ i l ∧ i l ≤ 4) →
    (∀ l l' : Fin (k + 1), l'.val = l.val + 1 → i l ≠ i l') →
    ∃ (c : ℤ) (M : List ℤ), (c = (i 0 : ℤ) ∨ c = -(i 0 : ℤ)) ∧ (∀ z ∈ c :: M, z ≠ 0) ∧
      (List.ofFn fun l => robinsonPhi (i l) ^ p l).prod = rrWord (c :: M) := by
  induction k with
  | zero =>
    intro p i hp hi _hadj
    obtain ⟨c, H, hc, hnz, heq⟩ := rr_factor (i 0) (hi 0).1 (p 0) (hp 0)
    refine ⟨c, H ++ [c], hc, hnz, ?_⟩
    rw [List.ofFn_succ, List.ofFn_zero, List.prod_cons, List.prod_nil, mul_one]
    exact heq
  | succ m ih =>
    intro p i hp hi hadj
    obtain ⟨c, H, hc, hnz, heq⟩ := rr_factor (i 0) (hi 0).1 (p 0) (hp 0)
    obtain ⟨c', M', hc', hnz', heq'⟩ :=
      ih (fun j => p j.succ) (fun j => i j.succ) (fun j => hp _) (fun j => hi _)
        (fun l l' hl => hadj l.succ l'.succ (by simp only [Fin.val_succ]; omega))
    have hne : (i 0 : ℤ) ≠ (i (Fin.succ 0) : ℤ) := by
      intro h
      exact hadj 0 (Fin.succ 0) (by simp) (by exact_mod_cast h)
    have hpos : (0 : ℤ) < (i 0 : ℤ) := by have := (hi 0).1; omega
    have hpos' : (0 : ℤ) < (i (Fin.succ 0) : ℤ) := by have := (hi (Fin.succ 0)).1; omega
    refine ⟨c, H ++ (c + c') :: M', hc, ?_, ?_⟩
    · intro z hz
      simp only [List.mem_cons, List.mem_append] at hz
      rcases hz with hzc | hzH | hzs | hzM
      · rw [hzc]
        exact hnz c (by simp)
      · exact hnz z (by simp [hzH])
      · rw [hzs]
        exact rr_sum_ne c c' _ _ hc hc' hpos hpos' hne
      · exact hnz' z (by simp [hzM])
    · rw [List.ofFn_succ, List.prod_cons, heq, heq']
      have hm := rrWord_merge (c :: H) c c' M'
      simpa only [List.cons_append] using hm

/-- Halbeisen 7.S.robinson_reduced_products. For every positive number `k` of factors, all exponents
`p l` non-zero integers, and all indices `i l` in `{1, 2, 3, 4}` with consecutive indices distinct, the
product `φ_{i_0}^{p_0} ⋯ φ_{i_{k-1}}^{p_{k-1}}` of Robinson's rotations is not the identity. -/
theorem robinson_reduced_product_ne_one (k : ℕ) (hk : 1 ≤ k) (p : Fin k → ℤ) (hp : ∀ l, p l ≠ 0)
    (i : Fin k → ℕ) (hi : ∀ l, 1 ≤ i l ∧ i l ≤ 4)
    (hadj : ∀ l l' : Fin k, l'.val = l.val + 1 → i l ≠ i l') :
    (List.ofFn fun l => robinsonPhi (i l) ^ p l).prod ≠ 1 := by
  obtain ⟨m, rfl⟩ : ∃ m, k = m + 1 := ⟨k - 1, by omega⟩
  obtain ⟨c, M, _, hnz, heq⟩ := rr_main m p i hp hi hadj
  rw [heq]
  have hchi := robinson_chi_word_ne_one (c :: M).length (by simp)
    (fun j => (c :: M).get j) (fun j => hnz _ (List.get_mem _ _))
  have key : rrWord (c :: M) = robinsonChiPhiWord (fun j : Fin (c :: M).length => (c :: M).get j) := by
    rw [robinsonChiPhiWord_eq_rrWord, List.ofFn_get]
  rw [key]
  exact hchi

end Halbeisen
