/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Layer052
public import HSFormal.Layer060
public import HSFormal.Layer062

/-!
# `HSFormal.Layer069`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HSFormal.Cubical.PinchCut
section _Consolidated_001

@[expose] public section

/-!
# Iterated cuts with sign relations (cubical module C8, part 3: the L-level skeleton)

The abstract shape of Lemma 11.2 over arbitrary `InvCat`s: an iterated boundary
`iterDown C d f n : L(C n)_{n+d} → L(C 0)_d` (as in `Δ_1`, (11.1)) applied to classes `x k` that
are related by single cuts up to signs, `f k (x (k+1)) = u k • x k` (Lemma 4.1 with
`bsign`, and the A/B-side sign of `PinchPair.cutBdHtpy`), lands on `± x 0`
(`iterDown_eq_of_steps`); hence a homomorphism `σ` to the tail group which is a sign tail on
`x 0` (`CPcell`, `σ = 1`) is a sign tail on the iterated boundary of `x n`
(`isSignTail_iterDown_of_steps`), which is the content of `PinchSignature` (`IsSignTail`
absorbs the product of the signs, `Assembly.IsSignTail`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal

open Filter

/-- Sign tails are stable under multiplication by `±1`. -/
theorem IsSignTail.units_smul {s : Tail} (hs : IsSignTail s) (u : ℤˣ) : IsSignTail (u • s) := by
  induction s using Germ.inductionOn with
  | h s =>
  rw [Units.smul_def, ← Germ.coe_smul, isSignTail_coe]
  filter_upwards [isSignTail_coe.mp hs] with i hi
  simpa only [Pi.smul_apply, Int.zsmul_eq_mul, IsUnit.mul_iff, Units.isUnit,
      true_and] using (Units.isUnit u).mul hi

theorem isSignTail_units_smul_iff {s : Tail} (u : ℤˣ) : IsSignTail (u • s) ↔ IsSignTail s :=
  ⟨fun h ↦ by simpa [smul_smul] using h.units_smul u⁻¹, fun h ↦ h.units_smul u⟩

namespace LTheory.LowerLTheory

variable (𝕃 : LowerLTheory)

/-- **Iterated cuts of classes related by single cuts up to sign**: if each cut sends `x (k+1)`
to `u k • x k`, the iterated boundary sends `x n` to `(∏_{k<n} u k) • x 0`. -/
theorem iterDown_eq_of_steps (C : ℕ → InvCat) (d : ℤ)
    (f : ∀ k : ℕ, 𝕃.L (C (k + 1)) ((k : ℤ) + d + 1) →+ 𝕃.L (C k) ((k : ℤ) + d))
    (x : ∀ k : ℕ, 𝕃.L (C k) ((k : ℤ) + d)) (u : ℕ → ℤˣ)
    (hx : ∀ k, f k (𝕃.castDeg _ (natDeg_succ k d) (x (k + 1))) = u k • x k) (n : ℕ) :
    𝕃.iterDown C d f n (x n) =
      (∏ k ∈ Finset.range n, u k) • 𝕃.castDeg (C 0) (by simp) (x 0) := by
  induction n with
  | zero => simp only [Int.cast_ofNat_Int, iterDown, AddEquiv.toAddMonoidHom_eq_coe,
      AddMonoidHom.coe_ofClass, Finset.range_zero, Finset.prod_empty, one_smul]
  | succ n ih =>
    simp only [iterDown, AddMonoidHom.comp_apply, AddEquiv.coe_toAddMonoidHom]
    rw [hx, Units.smul_def, map_zsmul, ih, ← Units.smul_def, smul_smul, Finset.prod_range_succ,
      mul_comm]

/-- **The pinch signature from cut steps**: a sign tail on `x 0` is a sign tail on the iterated
boundary of `x n`. -/
theorem isSignTail_iterDown_of_steps (C : ℕ → InvCat) (d : ℤ)
    (f : ∀ k : ℕ, 𝕃.L (C (k + 1)) ((k : ℤ) + d + 1) →+ 𝕃.L (C k) ((k : ℤ) + d))
    (x : ∀ k : ℕ, 𝕃.L (C k) ((k : ℤ) + d)) (u : ℕ → ℤˣ)
    (hx : ∀ k, f k (𝕃.castDeg _ (natDeg_succ k d) (x (k + 1))) = u k • x k)
    (σ : 𝕃.L (C 0) d →+ Tail) (hσ : IsSignTail (σ (𝕃.castDeg (C 0) (by simp) (x 0)))) (n : ℕ) :
    IsSignTail (σ (𝕃.iterDown C d f n (x n))) := by
  rw [𝕃.iterDown_eq_of_steps C d f x u hx n, Units.smul_def, map_zsmul, ← Units.smul_def]
  exact hσ.units_smul _

end LTheory.LowerLTheory

end HSFormal

end
end

end _Consolidated_001

-- Source: HSFormal.Cubical.PinchPair
section _Consolidated_002

@[expose] public section

/-!
# Cut pairs of a local symmetric duality (cubical module C8, part 2)

Let `φ : W^{N+1-*} → W` be a strictly symmetric duality chain map of a based complex `W` and
`W = A ∪ B` a cover by subcomplexes for which `φ` is local in both directions (the hypotheses of
the excision ladder, `torusCP.boxCut_local`).  Write `Σ = A ∩ B`.

* `cutTop φ P`: the relative top structure of the pair `(W_P, ∂)`, the restriction of `φ` to
  the cells of `P`; for `P = A` it is the relative structure whose relative cap is the left column
  `ladderLeft` of the ladder, for `P = B` the right column `ladderRight` (the B-pair of
  `PinchFlag`).
* `cutDefect φ P = d T - T δ` (in dimension `N + 1`) is given by the cells off `P`
  (`cutDefect_apply`); for `P = A` or `P = B` it vanishes off `Σ × Σ` (`cutDefect_ne_zero`), so it
  is `j φ_Σ j^*` for the **boundary structure** `cutBd hW φ P S` on `Σ`, a strictly symmetric chain
  map `Σ^{N-*} → Σ` (`cutBdHom`, `isSymm_cutBdHom`).  This is the relative boundary equation
  `j φ_Σ j^* = d δφ + δφ δ` of a `SymPair` with `δφ = cutTop`.
* **The two sides have opposite boundaries up to homotopy** (`cutBdHtpy`):
  `φ_Σ^A ≃ -φ_Σ^B` with the explicit homotopy `cutTop φ Σ` (`t_W = t_A + t_B - t_Σ`, l. 950–958).
  Hence after Lemma 4.1 the cut boundary of `[W]` may be computed with the B-pair's boundary
  structure, which for the box cut is a tensor product.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal.Cubical

open Matrix
open scoped Kronecker

namespace BasedComplex

variable {W : BasedComplex} {N : ℕ} (hW : W.DimLE (N + 1)) (φ : Hom (W.dual (N + 1) hW) W)

/-! ### Top structures and their defects -/

section Defect

variable (P : W.X → Prop) [DecidablePred P] (hP : W.IsLocallyClosed P)

/-- The relative top structure of `(W_P, ∂)`: `φ` restricted to the cells of `P`. -/
def cutTop : Matrix {σ // P σ} {σ // P σ} ℚ := φ.f.submatrix Subtype.val Subtype.val

/-- The defect `d T - T δ` of the top structure, in dimension `N + 1`. -/
def cutDefect : Matrix {σ // P σ} {σ // P σ} ℚ :=
  (W.restrict P hP).d * cutTop hW φ P -
    cutTop hW φ P * ((W.restrict P hP).dual (N + 1) (hW.restrict P hP)).d

/-- The defect is carried by the cells off `P`, since `φ` is a chain map. -/
theorem cutDefect_apply (σ τ : {σ // P σ}) :
    cutDefect hW φ P hP σ τ = ∑ κ, if P κ then 0 else
      (φ.f σ.1 κ * (W.dual (N + 1) hW).d κ τ.1 - W.d σ.1 κ * φ.f κ τ.1) := by
  have hc := congr_fun (congr_fun φ.comm σ.1) τ.1
  simp only [Matrix.mul_apply] at hc
  have h1 := Fintype.sum_subtype_add_sum_subtype P (fun κ ↦ W.d σ.1 κ * φ.f κ τ.1)
  have h2 := Fintype.sum_subtype_add_sum_subtype P
    (fun κ ↦ φ.f σ.1 κ * (W.dual (N + 1) hW).d κ τ.1)
  have h3 := Fintype.sum_subtype_add_sum_subtype P (fun κ ↦ if P κ then 0 else
      (φ.f σ.1 κ * (W.dual (N + 1) hW).d κ τ.1 - W.d σ.1 κ * φ.f κ τ.1))
  have h4 : ∑ κ : {κ // P κ}, (if P κ.1 then (0 : ℚ) else
      (φ.f σ.1 κ * (W.dual (N + 1) hW).d κ τ.1 - W.d σ.1 κ * φ.f κ τ.1)) = 0 :=
    Finset.sum_eq_zero fun κ _ ↦ ite_eq_left κ.2
  have h5 : ∑ κ : {κ // ¬P κ}, (if P κ.1 then (0 : ℚ) else
      (φ.f σ.1 κ * (W.dual (N + 1) hW).d κ τ.1 - W.d σ.1 κ * φ.f κ τ.1)) =
      ∑ κ : {κ // ¬P κ}, (φ.f σ.1 κ * (W.dual (N + 1) hW).d κ τ.1 - W.d σ.1 κ * φ.f κ τ.1) :=
    Finset.sum_congr rfl fun κ _ ↦ ite_eq_right κ.2
  rw [cutDefect, restrict_dual_d hW, Matrix.sub_apply, Matrix.mul_apply, Matrix.mul_apply, ← h3, h4, h5, zero_add,
    Finset.sum_sub_distrib]
  simp only [cutTop, submatrix_apply]
  linear_combination h1 - h2 + hc

variable {hW φ}

/-- The degrees of a nonzero defect entry add up to `N`. -/
theorem cutDefect_deg {σ τ : {σ // P σ}} (h : cutDefect hW φ P hP σ τ ≠ 0) :
    W.deg σ.1 + W.deg τ.1 = N := by
  rw [cutDefect_apply] at h
  obtain ⟨κ, -, hκ⟩ := Finset.exists_ne_zero_of_sum_ne_zero h
  split_ifs at hκ with hPκ
  · exact (hκ rfl).elim
  have hτ := hW τ.1
  have hκ' := hW κ
  by_cases h₁ : φ.f σ.1 κ * (W.dual (N + 1) hW).d κ τ.1 = 0
  · rw [h₁, zero_sub, neg_ne_zero] at hκ
    have e₁ := W.d_deg _ _ (left_ne_zero_of_mul hκ)
    have e₂ := φ.deg0 _ _ (right_ne_zero_of_mul hκ)
    change (W.deg κ : ℤ) = ((N + 1 - W.deg τ.1 : ℕ) : ℤ) + 0 at e₂
    omega
  · have e₁ := φ.deg0 _ _ (left_ne_zero_of_mul h₁)
    have e₂ := (W.dual (N + 1) hW).d_deg _ _ (right_ne_zero_of_mul h₁)
    change (W.deg σ.1 : ℤ) = ((N + 1 - W.deg κ : ℕ) : ℤ) + 0 at e₁
    change N + 1 - W.deg τ.1 = N + 1 - W.deg κ + 1 at e₂
    omega

/-- `d 𝒟 = -𝒟 δ`: the defect is a chain map `W_P^{N-*} → W_P`. -/
theorem d_mul_cutDefect :
    (W.restrict P hP).d * cutDefect hW φ P hP =
      -(cutDefect hW φ P hP * ((W.restrict P hP).dual (N + 1) (hW.restrict P hP)).d) := by
  rw [cutDefect, Matrix.mul_sub, Matrix.sub_mul, ← Matrix.mul_assoc, (W.restrict P hP).d_d,
    Matrix.zero_mul, Matrix.mul_assoc (cutTop hW φ P), ((W.restrict P hP).dual (N + 1) _).d_d,
    Matrix.mul_zero, Matrix.mul_assoc]
  abel

end Defect

/-! ### Locality: the defect lives on the interface -/

section Interface

variable {A B : W.X → Prop} [DecidablePred A] {hW φ}

/-- For a cover by subcomplexes and a local `φ`, the defect of the A-side is carried by
`Σ × Σ`. -/
theorem cutDefect_ne_zero (hA : W.IsLocallyClosed A) (hB : W.IsSub B) (hcov : ∀ σ, A σ ∨ B σ)
    (hloc : ∀ σ τ, φ.f σ τ ≠ 0 → ¬B τ → A σ) (hloc' : ∀ σ τ, φ.f σ τ ≠ 0 → ¬A τ → B σ)
    {σ τ : {σ // A σ}} (h : cutDefect hW φ A hA σ τ ≠ 0) : B σ.1 ∧ B τ.1 := by
  rw [cutDefect_apply] at h
  obtain ⟨κ, -, hκ⟩ := Finset.exists_ne_zero_of_sum_ne_zero h
  split_ifs at hκ with hAκ
  · exact (hκ rfl).elim
  have hBκ := (hcov κ).resolve_left hAκ
  by_cases h₁ : φ.f σ.1 κ * (W.dual (N + 1) hW).d κ τ.1 = 0
  · rw [h₁, zero_sub, neg_ne_zero] at hκ
    refine ⟨hB _ _ (left_ne_zero_of_mul hκ) hBκ, by_contra fun hτ ↦ hAκ ?_⟩
    exact hloc _ _ (right_ne_zero_of_mul hκ) hτ
  · refine ⟨hloc' _ _ (left_ne_zero_of_mul h₁) hAκ, hB _ _ (fun h₀ ↦ ?_) hBκ⟩
    apply right_ne_zero_of_mul h₁
    rw [dual_d_apply, h₀]
    ring

end Interface


/-! ### The boundary structure on the interface -/

theorem cut_sign₁ {a b N : ℕ} (h : a + b = N) :
    ((-1 : ℚ) ^ (N + 1)) ^ a * ((-1 : ℚ) ^ (N + 1 + 1)) ^ b * ((-1) ^ (N + 1) * (-1) ^ a) =
      -1 := by
  rw [← pow_mul, ← pow_mul, ← pow_add, ← pow_add, ← pow_add]
  calc _ = (-1 : ℚ) ^ 1 := neg_one_pow_eq_of_zmod ?_
    _ = -1 := pow_one _
  subst h
  push_cast
  generalize (a : ZMod 2) = x
  generalize (b : ZMod 2) = y
  revert x y
  decide

theorem cut_sign₂ {a b N : ℕ} (h : a + b = N) :
    ((-1 : ℚ) ^ (N + 1)) ^ a * ((-1 : ℚ) ^ (N + 1 + 1)) ^ (b + 1) =
      -((-1) ^ (N + 1) * (-1) ^ b) := by
  have e : -((-1 : ℚ) ^ (N + 1) * (-1) ^ b) = (-1) ^ (N + 1 + b + 1) := by
    ring
  rw [e, ← pow_mul, ← pow_mul, ← pow_add]
  refine neg_one_pow_eq_of_zmod ?_
  subst h
  push_cast
  generalize (a : ZMod 2) = x
  generalize (b : ZMod 2) = y
  revert x y
  decide

section Bd

section Terms

variable {hW φ}

/-- Transposition of the defect, first kind of term (a face of `σ` off the side). -/
theorem cutDefect_term₁ (hφ : IsSymm hW φ) (σ τ κ : W.X) :
    ((-1 : ℚ) ^ (N + 1)) ^ W.deg σ * (φ.f τ κ * (W.dual (N + 1) hW).d κ σ) =
      -(W.d σ κ * φ.f κ τ) := by
  rw [← (isSymm_iff φ).mp hφ τ κ, dual_d_apply]
  by_cases hd : W.d σ κ = 0
  · simp only [hd, mul_zero, zero_mul, neg_zero]
  by_cases h0 : φ.f κ τ = 0
  · simp only [h0, mul_zero, zero_mul, neg_zero]
  have e₁ := W.d_deg _ _ hd
  have e₂ := φ.deg0 _ _ h0
  change (W.deg κ : ℤ) = ((N + 1 - W.deg τ : ℕ) : ℤ) + 0 at e₂
  have hτ := hW τ
  have hs := cut_sign₁ (a := W.deg σ) (b := W.deg τ) (N := N) (by omega)
  linear_combination (W.d σ κ * φ.f κ τ) * hs

/-- Transposition of the defect, second kind of term. -/
theorem cutDefect_term₂ (hφ : IsSymm hW φ) (σ τ κ : W.X) :
    ((-1 : ℚ) ^ (N + 1)) ^ W.deg σ * (-(W.d τ κ * φ.f κ σ)) =
      φ.f σ κ * (W.dual (N + 1) hW).d κ τ := by
  rw [← (isSymm_iff φ).mp hφ κ σ, dual_d_apply]
  by_cases hd : W.d τ κ = 0
  · simp only [hd, zero_mul, neg_zero, mul_zero]
  by_cases h0 : φ.f σ κ = 0
  · simp only [h0, mul_zero, neg_zero, zero_mul]
  have e₁ := W.d_deg _ _ hd
  have e₂ := φ.deg0 _ _ h0
  change (W.deg σ : ℤ) = ((N + 1 - W.deg κ : ℕ) : ℤ) + 0 at e₂
  have hκ := hW κ
  have hs := cut_sign₂ (a := W.deg σ) (b := W.deg τ) (N := N) (by omega)
  rw [e₁]
  linear_combination (-(W.d τ κ * φ.f σ κ)) * hs

/-- The defect is `(N)`-symmetric when `φ` is symmetric. -/
theorem cutDefect_symm (hφ : IsSymm hW φ) (P : W.X → Prop) [DecidablePred P]
    (hP : W.IsLocallyClosed P) (σ τ : {σ // P σ}) :
    ((-1 : ℚ) ^ (N + 1)) ^ W.deg σ.1 * cutDefect hW φ P hP τ σ = cutDefect hW φ P hP σ τ := by
  rw [cutDefect_apply, cutDefect_apply, Finset.mul_sum]
  refine Finset.sum_congr rfl fun κ _ ↦ ?_
  split_ifs
  · simp only [mul_zero]
  · rw [mul_sub, sub_eq_add_neg, ← mul_neg, cutDefect_term₁ hφ, cutDefect_term₂ hφ]
    ring

end Terms

variable (P S : W.X → Prop) [DecidablePred P] [DecidablePred S] (hP : W.IsLocallyClosed P)
  (hSP : ∀ σ, S σ → P σ)

/-- **The boundary structure** on `S ⊆ P` induced by the side `P`: the defect restricted to
`S` (for `P = A` and `S = Σ` the boundary `φ_Σ` of the A-pair). -/
def cutBd : Matrix {σ // S σ} {σ // S σ} ℚ :=
  (cutDefect hW φ P hP).submatrix (fun σ ↦ ⟨σ.1, hSP _ σ.2⟩) (fun σ ↦ ⟨σ.1, hSP _ σ.2⟩)

omit [DecidablePred S] in
theorem cutBd_apply (σ τ : {σ // S σ}) :
    cutBd hW φ P S hP hSP σ τ = ∑ κ, if P κ then 0 else
      (φ.f σ.1 κ * (W.dual (N + 1) hW).d κ τ.1 - W.d σ.1 κ * φ.f κ τ.1) :=
  cutDefect_apply hW φ P hP _ _

omit [DecidablePred S] in
theorem sum_subtype_of_supp (f : {σ // P σ} → ℚ) (hf : ∀ κ, f κ ≠ 0 → S κ.1)
    [DecidablePred S] : ∑ κ : {σ // S σ}, f ⟨κ.1, hSP _ κ.2⟩ = ∑ κ, f κ := by
  rw [← Fintype.sum_subtype_add_sum_subtype (fun κ : {σ // P σ} ↦ S κ.1) f,
    Finset.sum_eq_zero (s := Finset.univ) (f := fun κ : {κ : {σ // P σ} // ¬S κ.1} ↦ f κ)
      fun κ _ ↦ by_contra fun h ↦ κ.2 (hf _ h), add_zero]
  exact Fintype.sum_equiv
    ⟨fun σ ↦ ⟨⟨σ.1, hSP _ σ.2⟩, σ.2⟩, fun κ ↦ ⟨κ.1.1, κ.2⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩ _ _
    fun _ ↦ rfl

variable (hS : W.IsSub S) (hSN : (W.restrict S hS.isLocallyClosed).DimLE N)

/-- The boundary structure as a chain map `Σ^{N-*} → Σ`, given that the defect of the side `P`
lives on `S × S`. -/
def cutBdHom (hsupp : ∀ σ τ : {σ // P σ}, cutDefect hW φ P hP σ τ ≠ 0 → S σ.1 ∧ S τ.1) :
    Hom ((W.restrict S hS.isLocallyClosed).dual N hSN) (W.restrict S hS.isLocallyClosed) where
  f := cutBd hW φ P S hP hSP
  deg0 σ τ h := by
    have h₁ := cutDefect_deg (hW := hW) (φ := φ) P hP (σ := ⟨σ.1, hSP _ σ.2⟩)
      (τ := ⟨τ.1, hSP _ τ.2⟩) h
    have h₂ := hSN τ
    change (W.deg σ.1 : ℤ) = ((N - W.deg τ.1 : ℕ) : ℤ) + 0
    change W.deg σ.1 + W.deg τ.1 = N at h₁
    change W.deg τ.1 ≤ N at h₂
    omega
  comm := by
    ext σ τ
    have hd := congr_fun (congr_fun (d_mul_cutDefect (hW := hW) (φ := φ) P hP)
      ⟨σ.1, hSP _ σ.2⟩) ⟨τ.1, hSP _ τ.2⟩
    rw [Matrix.neg_apply, Matrix.mul_apply, Matrix.mul_apply] at hd
    rw [← sum_subtype_of_supp P S hSP (fun κ ↦ (W.restrict P hP).d ⟨σ.1, hSP _ σ.2⟩ κ *
      cutDefect hW φ P hP κ ⟨τ.1, hSP _ τ.2⟩) (fun κ h ↦ (hsupp _ _ (right_ne_zero_of_mul h)).1),
      ← sum_subtype_of_supp P S hSP (fun κ ↦ cutDefect hW φ P hP ⟨σ.1, hSP _ σ.2⟩ κ *
      ((W.restrict P hP).dual (N + 1) (hW.restrict P hP)).d κ ⟨τ.1, hSP _ τ.2⟩)
      (fun κ h ↦ (hsupp _ _ (left_ne_zero_of_mul h)).2)] at hd
    rw [Matrix.mul_apply, Matrix.mul_apply]
    refine (Finset.sum_congr rfl fun _ _ ↦ rfl).trans (hd.trans ?_)
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun κ _ ↦ ?_
    rw [dual_d_apply, dual_d_apply]
    change -(cutDefect hW φ P hP _ _ * ((-1 : ℚ) ^ (N + 1) * ((-1) ^ W.deg τ.1 * W.d τ.1 κ.1))) =
      cutDefect hW φ P hP _ _ * ((-1) ^ N * ((-1) ^ W.deg τ.1 * W.d τ.1 κ.1))
    rw [pow_succ]
    ring

variable (hsupp : ∀ σ τ : {σ // P σ}, cutDefect hW φ P hP σ τ ≠ 0 → S σ.1 ∧ S τ.1)

theorem cutBdHom_f : (cutBdHom hW φ P S hP hSP hS hSN hsupp).f = cutBd hW φ P S hP hSP := rfl

/-- The boundary structure is strictly symmetric. -/
theorem isSymm_cutBdHom (hφ : IsSymm hW φ) : IsSymm hSN (cutBdHom hW φ P S hP hSP hS hSN hsupp) :=
  (isSymm_iff _).mpr fun σ τ ↦ cutDefect_symm hφ P hP ⟨σ.1, hSP _ σ.2⟩ ⟨τ.1, hSP _ τ.2⟩

end Bd

/-! ### The two sides of a cut have homotopic boundary structures -/

theorem IsSub.and {C : BasedComplex} {A B : C.X → Prop} (hA : C.IsSub A) (hB : C.IsSub B) :
    C.IsSub fun σ ↦ A σ ∧ B σ :=
  fun σ τ h hτ ↦ ⟨hA σ τ h hτ.1, hB σ τ h hτ.2⟩

/-- In dimension `N`, the `N`-dual differential of a restriction is minus the `(N+1)`-dual one,
so the defect `d T - T δ_{N+1}` is the homotopy expression `d T + T δ_N`. -/
theorem cutDefect_eq_htpy (P : W.X → Prop) [DecidablePred P] (hP : W.IsLocallyClosed P)
    (hPN : (W.restrict P hP).DimLE N) :
    cutDefect hW φ P hP = (W.restrict P hP).d * cutTop hW φ P +
      cutTop hW φ P * ((W.restrict P hP).dual N hPN).d := by
  rw [cutDefect, dual_d, dual_d, pow_succ, mul_neg_one, neg_smul, Matrix.mul_neg, sub_neg_eq_add]

section TwoSides

variable {A B : W.X → Prop} [DecidablePred A] [DecidablePred B] (hA : W.IsSub A)
  (hB : W.IsSub B)
  (hSN : (W.restrict (fun σ ↦ A σ ∧ B σ) (hA.and hB).isLocallyClosed).DimLE N)

include hB in
omit [DecidablePred B] in
variable {hW φ} in
/-- Support of the A-side defect (local `φ`, cover by subcomplexes). -/
theorem cutDefect_supp_left (hcov : ∀ σ, A σ ∨ B σ) (hloc : ∀ σ τ, φ.f σ τ ≠ 0 → ¬B τ → A σ)
    (hloc' : ∀ σ τ, φ.f σ τ ≠ 0 → ¬A τ → B σ) (σ τ : {σ // A σ})
    (h : cutDefect hW φ A hA.isLocallyClosed σ τ ≠ 0) : (A σ.1 ∧ B σ.1) ∧ (A τ.1 ∧ B τ.1) :=
  have h' := cutDefect_ne_zero hA.isLocallyClosed hB hcov hloc hloc' h
  ⟨⟨σ.2, h'.1⟩, ⟨τ.2, h'.2⟩⟩

include hA in
omit [DecidablePred A] in
variable {hW φ} in
/-- Support of the B-side defect. -/
theorem cutDefect_supp_right (hcov : ∀ σ, A σ ∨ B σ) (hloc : ∀ σ τ, φ.f σ τ ≠ 0 → ¬B τ → A σ)
    (hloc' : ∀ σ τ, φ.f σ τ ≠ 0 → ¬A τ → B σ) (σ τ : {σ // B σ})
    (h : cutDefect hW φ B hB.isLocallyClosed σ τ ≠ 0) : (A σ.1 ∧ B σ.1) ∧ (A τ.1 ∧ B τ.1) :=
  have h' := cutDefect_ne_zero hB.isLocallyClosed hA (fun σ ↦ (hcov σ).symm) hloc' hloc h
  ⟨⟨h'.1, σ.2⟩, ⟨h'.2, τ.2⟩⟩

/-- The defects of the two sides add up to the defect of the interface. -/
theorem cutDefect_add (hcov : ∀ σ, A σ ∨ B σ) (σ τ : {σ // A σ ∧ B σ}) :
    cutDefect hW φ A hA.isLocallyClosed ⟨σ.1, σ.2.1⟩ ⟨τ.1, τ.2.1⟩ +
      cutDefect hW φ B hB.isLocallyClosed ⟨σ.1, σ.2.2⟩ ⟨τ.1, τ.2.2⟩ =
    cutDefect hW φ (fun σ ↦ A σ ∧ B σ) (hA.and hB).isLocallyClosed σ τ := by
  rw [cutDefect_apply, cutDefect_apply, cutDefect_apply, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun κ _ ↦ ?_
  by_cases hAκ : A κ <;> by_cases hBκ : B κ
  · simp only [hAκ, ↓reduceIte, hBκ, add_zero, and_self]
  · simp only [hAκ, ↓reduceIte, hBκ, Matrix.smul_apply, smul_eq_mul, zero_add, and_false]
  · simp only [hAκ, ↓reduceIte, Matrix.smul_apply, smul_eq_mul, hBκ, add_zero, and_true]
  · exact ((hcov κ).elim hAκ hBκ).elim

/-- **The A-pair and the B-pair have opposite boundaries up to homotopy**: on `Σ = A ∩ B`,
`φ_Σ^A - (-φ_Σ^B) = d λ + λ δ` with `λ = cutTop φ Σ` (the restriction of `φ` to `Σ`). -/
def cutBdHtpy (hcov : ∀ σ, A σ ∨ B σ)
    (hsuppA : ∀ σ τ : {σ // A σ}, cutDefect hW φ A hA.isLocallyClosed σ τ ≠ 0 →
      (A σ.1 ∧ B σ.1) ∧ (A τ.1 ∧ B τ.1))
    (hsuppB : ∀ σ τ : {σ // B σ}, cutDefect hW φ B hB.isLocallyClosed σ τ ≠ 0 →
      (A σ.1 ∧ B σ.1) ∧ (A τ.1 ∧ B τ.1)) :
    Htpy (cutBdHom hW φ A (fun σ ↦ A σ ∧ B σ) hA.isLocallyClosed (fun _ h ↦ h.1) (hA.and hB) hSN
        hsuppA)
      ((cutBdHom hW φ B (fun σ ↦ A σ ∧ B σ) hB.isLocallyClosed (fun _ h ↦ h.2) (hA.and hB) hSN
        hsuppB).smul (-1)) where
  h := cutTop hW φ (fun σ ↦ A σ ∧ B σ)
  deg1 σ τ h := by
    have e := φ.deg0 _ _ h
    have := hSN τ
    change (W.deg σ.1 : ℤ) = ((N + 1 - W.deg τ.1 : ℕ) : ℤ) + 0 at e
    change W.deg τ.1 ≤ N at this
    change (W.deg σ.1 : ℤ) = ((N - W.deg τ.1 : ℕ) : ℤ) + 1
    omega
  eq := by
    rw [← cutDefect_eq_htpy hW φ _ _ hSN]
    ext σ τ
    rw [← cutDefect_add hW φ hA hB hcov σ τ]
    rw [Matrix.sub_apply]
    change cutBd hW φ A (fun σ ↦ A σ ∧ B σ) hA.isLocallyClosed (fun _ h ↦ h.1) σ τ -
      ((-1 : ℚ) • cutBd hW φ B (fun σ ↦ A σ ∧ B σ) hB.isLocallyClosed (fun _ h ↦ h.2)) σ τ = _
    simp only [cutBd, submatrix_apply, Matrix.smul_apply, smul_eq_mul, neg_mul, one_mul,
        sub_neg_eq_add]

end TwoSides

end BasedComplex

end HSFormal.Cubical

end

end

end _Consolidated_002

-- Source: HSFormal.LTheory.LocalizationSupport
section _Consolidated_003

@[expose] public section

/-!
# Localization for support categories: excision, exterior cuts, Mayer–Vietoris, Lemma 6.2

L-theory module M7, concrete part (manuscript §4, l.181–240, and §6, l.398–455).  `X` is a
compact space with an isometric action of `H`; supports are closed invariant sets.

* `exists_split`: an `(A ∪ B)`-supported object splits unitarily into its orbits nearer to `A`
  and those nearer to `B`; with `inIdeal_inter` this gives excision
  `𝒜_A/𝒜_{A∩B} ≃ 𝒜_{A∪B}/𝒜_B` (`isUnitaryEquiv_excision`, Lemma 2.2 inside `A ∪ B`), and for
  `A ∪ B = X` also `𝒜_A/𝒜_{A∩B} ≃ ℬ_B(X)` (`isUnitaryEquiv_exteriorExcision`).
* `isLES_support`: the localization sequence of `𝒜_Y ⊂ 𝒜_A`; `bdry41`, `isLES_bdry41`:
  Mayer–Vietoris (4.1) on `L(𝒜(X))` for a cover `X = A ∪ B` (`A ∩ B` may be empty);
  `relabelEquiv`: Lemma 2.4 on `L`.
* `projSep`: `L(𝒜_S) → L(𝒜_S/𝒜_Z) ≅ L(𝒜_Y)` for `S = Y ⊔ Z` disjoint.
* `cutBdry` (4.2): `L_{n+1}(ℬ_Z) → L_{n+1}(ℬ_{B∪Z}) ≅ L_{n+1}(𝒜_A/𝒜_{A∩(B∪Z)}) → L_n(𝒜_{A∩(B∪Z)})
  → L_n(𝒜_{A∩B})`: only the excision with `B' = B ∪ Z` is used, no (4.3); Lemma 4.1 for it is
  `cutBdry_cls`.
* `mvSystem`: Mayer–Vietoris for `L_n(𝒜_S(X))` over all pairs of closed invariant sets, with
  Lemma 4.1 `mvSystem_bdry_cls`.
* `tensorNatEnd`: `τ ⊗ −` commutes with inclusions and Mayer–Vietoris boundaries;
  `map_supportTensorHom_tau` is Lemma 6.1 on `L`, and `lemma_6_2` gives `(p - τ ⊗ −) ^ s = 0`
  on `L_n(𝒜_G(X))` for a cover by `s` trivializing pieces.

Comparisons between objects of different support subcategories are only made through the
abstract lemmas of `LTheory.Localization` (kernel reduction of the concrete support conditions
is expensive).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive Filter Topology Metric HSFormal.MVNilpotence
  AsymptoticCategory AsymptoticObject
open scoped ENNReal Pointwise

noncomputable section

variable {H : Type} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* H} {X : Type} [MulAction H X] [PseudoEMetricSpace X]

/-! ### Supports -/

section Support

variable (H) in
/-- `S` is closed and `H`-invariant. -/
def IsClosedInv (S : Set X) : Prop := IsClosed S ∧ ∀ h : H, h • S = S

theorem IsClosedInv.union {S T : Set X} (hS : IsClosedInv H S) (hT : IsClosedInv H T) :
    IsClosedInv H (S ∪ T) :=
  ⟨hS.1.union hT.1, fun h ↦ by rw [Set.smul_set_union, hS.2, hT.2]⟩

theorem IsClosedInv.inter {S T : Set X} (hS : IsClosedInv H S) (hT : IsClosedInv H T) :
    IsClosedInv H (S ∩ T) :=
  ⟨hS.1.inter hT.1, fun h ↦ by rw [Set.smul_set_inter, hS.2, hT.2]⟩

/-- The inclusion `𝒜_S ⊂ 𝒜_T` for `S ⊆ T`. -/
abbrev supportIncl {S T : Set X} (h : S ⊆ T) :
    (supportKaroubiFiltration π S).sub ⟶ (supportKaroubiFiltration π T).sub :=
  (asymptoticInvCat π X).subMap fun _ hP ↦ IsSupported.mono h hP

/-- Morphisms between objects of `𝒜_A` lying in `I_B` lie in `I_{A ∩ B}` (Lemma 2.2). -/
theorem inIdeal_inter [CompactSpace X] {A B : Set X} (hA : IsClosed A) (hB : IsClosed B)
    {P Q : AsymptoticCategory π X} (hP : supportProperty A P) (hQ : supportProperty A Q)
    {f : P ⟶ Q} (h : InIdeal B f) : InIdeal (A ∩ B) f := by
  obtain ⟨f, rfl⟩ := exists_rep f
  rw [inIdeal_map_iff] at h ⊢
  exact tendsto_endpointDist_inter hA hB f.1
    (tendsto_zero_of_le (by simpa using hQ.max hP) (endpointDist_le_of_supported f.1)) h

theorem eq_zero_of_inIdeal_empty {P Q : AsymptoticCategory π X} {f : P ⟶ Q}
    (h : InIdeal (∅ : Set X) f) : f = 0 := by
  obtain ⟨W, hW, u, v, rfl⟩ := h
  have hz : IsZero W := isZero_of_isSupported_empty hW
  rw [hz.eq_of_tgt u 0, zero_comp]

/-- Splitting an `(A ∪ B)`-supported object into its orbits nearer to `A` and those nearer to
`B` (the unitary essential surjectivity in Lemma 2.2). -/
theorem exists_split [IsIsometricSMul H X] {A B : Set X} (hAinv : ∀ h : H, h • A = A)
    (hBinv : ∀ h : H, h • B = B) (P : AsymptoticCategory π X) (hP : supportProperty (A ∪ B) P) :
    ∃ (M : AsymptoticCategory π X) (_ : supportProperty A M) (u : M ⟶ P) (v : P ⟶ M),
      transpose u = v ∧ u ≫ v = 𝟙 M ∧ InIdeal B (v ≫ u - 𝟙 P) := by
  classical
  set N := P.as
  have hinv {S : Set X} (hS : ∀ h : H, h • S = S) (i : ℕ) (b : Fin (N.rank i) × G i) :
      infEDist (N.fullLabel i b) S = infEDist (N.label i b.1) S := by
    conv_lhs => rw [← hS (π i b.2)]
    exact infEDist_smul _ _ _
  have hmin (i : ℕ) (b : Fin (N.rank i) × G i) :
      min (infEDist (N.label i b.1) A) (infEDist (N.label i b.1) B) ≤ N.supportDist (A ∪ B) i := by
    rw [← infEDist_union, ← hinv (fun h ↦ by rw [Set.smul_set_union, hAinv, hBinv]) i b]
    exact infEDist_le_supportDist i b
  let Pr : ∀ i, Fin (N.rank i) → Prop := fun i k ↦
    infEDist (N.label i k) A ≤ infEDist (N.label i k) B
  refine ⟨functor.obj (N.restrict Pr), ?_, functor.map (N.restrictEmb Pr).incl,
    functor.map (N.restrictEmb Pr).proj, ?_, ?_, ?_⟩
  · refine tendsto_zero_of_le hP fun i ↦ iSup_le fun b ↦ ?_
    set k := (N.restrictEmb Pr).toFun i b.1
    have hk : Pr i k := (N.mem_range_restrictEmb Pr i k).mp ⟨b.1, rfl⟩
    have h := hmin i (k, b.2)
    rw [min_eq_left hk, ← hinv hAinv i (k, b.2)] at h
    exact h
  · rw [transpose_map, OrbitEmbedding.transpose_incl]
  · rw [← Functor.map_comp, OrbitEmbedding.incl_proj]
    rfl
  · rw [← Functor.map_comp, restrict_proj_incl]
    change InIdeal B (functor.map _ - functor.map (𝟙 N))
    rw [← Functor.map_sub, inIdeal_map_iff]
    refine tendsto_zero_of_le hP fun i ↦ endpointDist_le_iff.mpr fun c a hca ↦ ?_
    have hc : c = a ∧ ¬ Pr i a.1 := by
      by_cases hca' : c = a
      · subst hca'
        by_cases hPr : Pr i c.1
        · simp only [sub_val, diagProj_val, id_val, Matrix.sub_apply, Matrix.diagonal_apply_eq,
            hPr, ↓reduceIte, Matrix.one_apply_eq, sub_self, ne_eq, not_true_eq_false] at hca
        · exact ⟨rfl, hPr⟩
      · simp only [sub_val, diagProj_val, id_val, Matrix.sub_apply,
          Matrix.diagonal_apply_ne _ hca', Matrix.one_apply_ne hca', sub_self, ne_eq,
          not_true_eq_false] at hca
    obtain ⟨rfl, hPr⟩ := hc
    have h := hmin i c
    rw [min_eq_right (not_le.mp hPr).le, ← hinv hBinv i c] at h
    exact ⟨h, h⟩

theorem isSupported_univ (P : AsymptoticCategory π X) : supportProperty Set.univ P :=
  tendsto_zero_of_forall_eq_zero fun _ ↦
    le_antisymm (iSup_le fun _ ↦ (infEDist_zero_of_mem (Set.mem_univ _)).le) bot_le

theorem isSupported_of_union_eq_univ {A B : Set X} (hcover : A ∪ B = Set.univ)
    (P : AsymptoticCategory π X) : supportProperty (A ∪ B) P :=
  hcover ▸ isSupported_univ P

end Support

/-! ### Excision (Lemma 2.2) and separated projections -/

section Excision

variable [CompactSpace X] [IsIsometricSMul H X] {A B : Set X}

variable (π A B) in
/-- The inclusion `(𝒜_{A∩B} ⊂ 𝒜_A) → (𝒜_B ⊂ 𝒜_{A∪B})`. -/
abbrev excisionHom :
    FiltrationHom (supportRestrictFiltration π (A ∩ B) A) (supportRestrictFiltration π B (A ∪ B)) :=
  (supportKaroubiFiltration π (A ∩ B)).restrictMap (supportKaroubiFiltration π B)
    (fun _ h ↦ IsSupported.mono Set.inter_subset_right h)
    (fun _ h ↦ IsSupported.mono Set.subset_union_left h)

/-- **Lemma 2.2 inside `A ∪ B`**: `𝒜_A/𝒜_{A∩B} → 𝒜_{A∪B}/𝒜_B` is a unitary equivalence. -/
theorem isUnitaryEquiv_excision (hA : IsClosedInv H A) (hB : IsClosedInv H B) :
    IsUnitaryEquiv (excisionHom π A B).quot :=
  KaroubiFiltration.isUnitaryEquiv_restrictMap _ _
    (fun _ h ↦ IsSupported.mono Set.inter_subset_left h)
    (fun _ h ↦ IsSupported.mono Set.subset_union_right h)
    (fun _ hP hQ hf ↦ inIdeal_inter hA.1 hB.1 hP hQ hf) fun Y hY ↦ exists_split hA.2 hB.2 Y hY

variable (π A B) in
/-- The inclusion `(𝒜_{A∩B} ⊂ 𝒜_A) → (𝒜_B ⊂ 𝒜(X))`. -/
abbrev exteriorExcisionHom :
    FiltrationHom (supportRestrictFiltration π (A ∩ B) A) (supportKaroubiFiltration π B) :=
  (supportKaroubiFiltration π (A ∩ B)).restrictTo (V := (supportKaroubiFiltration π A).U)
    (supportKaroubiFiltration π B) fun _ h ↦ IsSupported.mono Set.inter_subset_right h

/-- **Lemma 2.2** with duality: for `A ∪ B = X`, `𝒜_A/𝒜_{A∩B} → ℬ_B(X)` is a unitary
equivalence. -/
theorem isUnitaryEquiv_exteriorExcision (hA : IsClosedInv H A) (hB : IsClosedInv H B)
    (hcover : A ∪ B = Set.univ) : IsUnitaryEquiv (exteriorExcisionHom π A B).quot :=
  KaroubiFiltration.isUnitaryEquiv_restrictTo _ (fun _ h ↦ IsSupported.mono Set.inter_subset_left h)
    (fun _ hP hQ hf ↦ inIdeal_inter hA.1 hB.1 hP hQ hf)
    fun Y ↦ exists_split hA.2 hB.2 Y (isSupported_of_union_eq_univ hcover Y)

variable {S Y Z : Set X}

/-- For `S = Y ⊔ Z`, `𝒜_Y → 𝒜_S → 𝒜_S/𝒜_Z` is a unitary equivalence. -/
theorem isUnitaryEquiv_sep (hY : IsClosedInv H Y) (hZ : IsClosedInv H Z) (hYS : Y ⊆ S)
    (hZS : Z ⊆ S) (hS : S ⊆ Y ∪ Z) (hYZ : Disjoint Y Z) :
    IsUnitaryEquiv (supportIncl (π := π) hYS ≫ (supportRestrictFiltration π Z S).proj) :=
  KaroubiFiltration.isUnitaryEquiv_subMap_proj _ (fun _ h ↦ IsSupported.mono hZS h)
    (fun _ hP hQ hf ↦ eq_zero_of_inIdeal_empty (hYZ.inter_eq ▸ inIdeal_inter hY.1 hZ.1 hP hQ hf))
    fun P hP ↦ exists_split hY.2 hZ.2 P (IsSupported.mono hS hP)

/-- The separated projection `L(𝒜_S) → L(𝒜_S/𝒜_Z) ≅ L(𝒜_Y)` for `S = Y ⊔ Z`. -/
def projSep (𝕃 : LowerLTheory) (hY : IsClosedInv H Y) (hZ : IsClosedInv H Z) (hYS : Y ⊆ S)
    (hZS : Z ⊆ S) (hS : S ⊆ Y ∪ Z) (hYZ : Disjoint Y Z) (n : ℤ) :
    𝕃.L (supportKaroubiFiltration π S).sub n →+ 𝕃.L (supportKaroubiFiltration π Y).sub n :=
  𝕃.projSepOf _ (isUnitaryEquiv_sep hY hZ hYS hZS hS hYZ) n

theorem projSep_incl (𝕃 : LowerLTheory) (hY : IsClosedInv H Y) (hZ : IsClosedInv H Z)
    (hYS : Y ⊆ S) (hZS : Z ⊆ S) (hS : S ⊆ Y ∪ Z) (hYZ : Disjoint Y Z) (n : ℤ)
    (x : 𝕃.L (supportKaroubiFiltration π Y).sub n) :
    projSep 𝕃 hY hZ hYS hZS hS hYZ n (𝕃.map (supportIncl hYS) n x) = x :=
  𝕃.projSepOf_subMap _ _ n x

omit [CompactSpace X] [IsIsometricSMul H X] in
variable (π) in
/-- The localization sequence of `𝒜_Y ⊂ 𝒜_A` (Lemma 2.1, H1), on `L(𝒜_Y)` itself. -/
theorem isLES_support (𝕃 : LowerLTheory) (hYA : Y ⊆ A) :
    IsLES (fun n ↦ 𝕃.map (supportIncl (π := π) hYA) n)
      (fun n ↦ 𝕃.map (supportRestrictFiltration π Y A).proj n)
      (fun n ↦ (𝕃.map (supportRestrictSubIso (π := π) hYA).hom n).comp
        (𝕃.bdry (supportRestrictFiltration π Y A) n)) :=
  𝕃.isLES_iso _ _ _ (KaroubiFiltration.restrictSubIso_hom_comp _)

variable (π) in
/-- The Mayer–Vietoris boundary (4.1) `∂_{A,B} : L_{n+1}(𝒜(X)) → L_n(𝒜_{A∩B}(X))` for a closed
invariant cover `X = A ∪ B`. -/
def bdry41 (𝕃 : LowerLTheory) (hA : IsClosedInv H A) (hB : IsClosedInv H B)
    (hcover : A ∪ B = Set.univ) (n : ℤ) :
    𝕃.L (asymptoticInvCat π X) (n + 1) →+ 𝕃.L (supportKaroubiFiltration π (A ∩ B)).sub n :=
  𝕃.mvBdryOf (exteriorExcisionHom π A B) (isUnitaryEquiv_exteriorExcision hA hB hcover)
    (supportRestrictSubIso (π := π) (Set.inter_subset_left : A ∩ B ⊆ A)) n

/-- **Mayer–Vietoris (4.1)** for a closed invariant cover `X = A ∪ B` (Y = A ∩ B may be empty):
`L_n(𝒜_{A∩B}) → L_n(𝒜_A) × L_n(𝒜_B) → L_n(𝒜(X)) → L_{n-1}(𝒜_{A∩B})`. -/
theorem isLES_bdry41 (𝕃 : LowerLTheory) (hA : IsClosedInv H A) (hB : IsClosedInv H B)
    (hcover : A ∪ B = Set.univ) :
    IsLES (mvIn (fun n ↦ 𝕃.map (supportIncl (π := π) (Set.inter_subset_left : A ∩ B ⊆ A)) n)
        (fun n ↦ 𝕃.map (supportIncl (π := π) (Set.inter_subset_right : A ∩ B ⊆ B)) n))
      (mvOut (fun n ↦ 𝕃.map (supportKaroubiFiltration π B).incl n)
        (fun n ↦ 𝕃.map (supportKaroubiFiltration π A).incl n))
      (bdry41 π 𝕃 hA hB hcover) :=
  𝕃.isLES_mayerVietoris_restrictTo (F := supportKaroubiFiltration π (A ∩ B))
    (F' := supportKaroubiFiltration π B) (V := (supportKaroubiFiltration π A).U)
    (fun _ h ↦ IsSupported.mono Set.inter_subset_right h)
    (fun _ h ↦ IsSupported.mono Set.inter_subset_left h)
    (isUnitaryEquiv_exteriorExcision hA hB hcover)

variable (π) in
/-- **Lemma 2.4** on `L`: relabeling `L_n(𝒜_G(S)) ≅ L_n(𝒜_S(X))` for a closed invariant
nonempty `S`. -/
def relabelEquiv (𝕃 : LowerLTheory) (S : SubMulAction H X) (hS : IsClosed (S : Set X))
    [Nonempty S] (n : ℤ) :
    𝕃.L (asymptoticInvCat π S) n ≃+ 𝕃.L (supportKaroubiFiltration π (S : Set X)).sub n :=
  haveI : CompactSpace S := isCompact_iff_compactSpace.mp hS.isCompact
  𝕃.equivOf (relabelInvCatHom_equiv (π := π) (j := ((↑) : S → X))
    (fun h y ↦ SubMulAction.val_smul h y) (fun _ _ ↦ rfl) Subtype.range_coe) n

end Excision

/-! ### The exterior cut (4.2) -/

/-- Boundary lifts to `𝒜_Y` and `𝒜_{Y'}` agree in `𝒜_{Y'}`. -/
theorem bdLift_map_supportRestrictSubIso {Y Y' A : Set X} (hYY' : Y ⊆ Y') (hYA : Y ⊆ A)
    (hY'A : Y' ⊆ A) {N : ℤ} (V : SymPair (supportKaroubiFiltration π A).sub.inv N)
    (hY : ∀ r, (supportRestrictFiltration π Y A).U (V.bd.C.X r)) :
    ((V.bdLift _ hY).map (supportRestrictSubIso (π := π) hYA).hom).map (supportIncl hYY') =
      (V.bdLift (supportRestrictFiltration π Y' A) fun r ↦ IsSupported.mono hYY' (hY r)).map
        (supportRestrictSubIso (π := π) hY'A).hom :=
  KaroubiFiltration.bdLift_map_restrictSubIso _ _ _ V hY

section Cut

variable [CompactSpace X] [IsIsometricSMul H X] {A B Z : Set X} (𝕃 : LowerLTheory)
  (hA : IsClosedInv H A) (hB : IsClosedInv H B) (hZ : IsClosedInv H Z)
  (hcover : A ∪ B = Set.univ) (hZA : Z ⊆ A) (hZB : Disjoint Z B)

/-- **The exterior cut (4.2)** `∂_{A,B} : L_{n+1}(ℬ_Z(X)) → L_n(𝒜_{A∩B}(X))` for `Z ⊆ A`,
`Z ∩ B = ∅`, `A ∪ B = X`: the quotient map to `ℬ_{B∪Z}`, inverse excision for the cover
`X = A ∪ (B ∪ Z)`, the localization boundary of `𝒜_{A∩(B∪Z)} ⊂ 𝒜_A`, and the separated
projection onto `𝒜_{A∩B}` (`A ∩ (B ∪ Z) = (A ∩ B) ⊔ Z`). -/
def cutBdry (n : ℤ) :
    𝕃.L (exteriorInvCat π Z) (n + 1) →+ 𝕃.L (supportKaroubiFiltration π (A ∩ B)).sub n :=
  (projSep 𝕃 (hA.inter hB) hZ (Set.inter_subset_inter_right A Set.subset_union_left)
    (Set.subset_inter hZA Set.subset_union_right)
    (fun _ ⟨hxA, hx⟩ ↦ hx.elim (fun hxB ↦ Or.inl ⟨hxA, hxB⟩) Or.inr)
    (hZB.symm.mono_left Set.inter_subset_right) n).comp
  ((𝕃.map (supportRestrictSubIso (π := π) (Set.inter_subset_left : A ∩ (B ∪ Z) ⊆ A)).hom n).comp
  (𝕃.cutOf (isUnitaryEquiv_exteriorExcision hA (hB.union hZ)
    (by rw [← Set.union_assoc, hcover, Set.univ_union]))
    (supportFiltrationHom (π := π) (Set.subset_union_right : Z ⊆ B ∪ Z)).quot n))

/-- **Lemma 4.1 for (4.2)**: if `Q` over `ℬ_Z` becomes, in `ℬ_{B∪Z}`, isometric to the image of a
pair `X` over `𝒜_A` with boundary in `𝒜_{A∩B}` (a union `X ∪_∂ X'` with `X'` on `B`), then
`∂_{A,B} [Q] = bsign · [∂X]`. -/
theorem cutBdry_cls {N : ℤ} (X : SymPair (supportKaroubiFiltration π A).sub.inv N)
    (hY : ∀ r, (supportRestrictFiltration π (A ∩ B) A).U (X.bd.C.X r))
    (Q : SymPoincare (exteriorInvCat π Z).inv (N + 1))
    (hQ : SymPoincare.Isometric ((X.map (exteriorExcisionHom π A (B ∪ Z)).toHom).toQuot
      (supportKaroubiFiltration π (B ∪ Z)) fun r ↦ IsSupported.mono
        (Set.inter_subset_right.trans Set.subset_union_left) (hY r))
      (Q.map (supportFiltrationHom (π := π) (Set.subset_union_right : Z ⊆ B ∪ Z)).quot)) :
    cutBdry 𝕃 hA hB hZ hcover hZA hZB N (𝕃.cls _ (N + 1) (Lconc.cls Q)) =
      𝕃.bsign N • 𝕃.cls _ N (Lconc.cls ((X.bdLift (supportRestrictFiltration π (A ∩ B) A) hY).map
        (supportRestrictSubIso (π := π) (Set.inter_subset_left : A ∩ B ⊆ A)).hom)) := by
  have hYS : A ∩ B ⊆ A ∩ (B ∪ Z) := Set.inter_subset_inter_right A Set.subset_union_left
  have hU₁ : ∀ r, (supportRestrictFiltration π (A ∩ (B ∪ Z)) A).U (X.bd.C.X r) :=
    fun r ↦ IsSupported.mono hYS (hY r)
  simp only [cutBdry, LowerLTheory.cutOf, AddMonoidHom.comp_apply, AddEquiv.coe_toAddMonoidHom]
  erw [← 𝕃.cls_map, Lconc.map_cls,
    𝕃.bdry_symm_cls (exteriorExcisionHom π A (B ∪ Z)) _ (fun _ _ ↦ rfl) X hU₁ _ hQ,
    Units.smul_def, map_zsmul, map_zsmul, Units.smul_def, ← 𝕃.cls_map, Lconc.map_cls,
    ← bdLift_map_supportRestrictSubIso hYS Set.inter_subset_left Set.inter_subset_left X hY,
    ← Lconc.map_cls, 𝕃.cls_map, projSep_incl]

end Cut

/-! ### Mayer–Vietoris over closed invariant supports -/

section MV

variable [CompactSpace X] [IsIsometricSMul H X]

variable (H X) in
/-- The lattice of closed `H`-invariant subsets of `X`. -/
def ClosedInvariant : Type := {S : Set X // IsClosedInv H S}

instance : Lattice (ClosedInvariant H X) :=
  Subtype.lattice (fun _ _ hS hT ↦ hS.union hT) fun _ _ hS hT ↦ hS.inter hT

variable (π) in
/-- **Mayer–Vietoris** (§4, l.215) for the support categories `𝒜_S(X)` of all closed invariant
`S`: for every pair `A, B` (any intersection, any union), the localization sequences of
`𝒜_{A∩B} ⊂ 𝒜_A` and `𝒜_B ⊂ 𝒜_{A∪B}` and excision give
`L_n(𝒜_{A∩B}) → L_n(𝒜_A) × L_n(𝒜_B) → L_n(𝒜_{A∪B}) → L_{n-1}(𝒜_{A∩B})`. -/
def mvSystem (𝕃 : LowerLTheory) : MVSystem (ClosedInvariant H X) where
  L S n := 𝕃.L (supportKaroubiFiltration π S.1).sub n
  incl h n := 𝕃.map (supportIncl h) n
  bdry A B n := 𝕃.mvBdryOf (excisionHom π A.1 B.1) (isUnitaryEquiv_excision A.2 B.2)
    (supportRestrictSubIso (π := π) (Set.inter_subset_left : A.1 ∩ B.1 ⊆ A.1)) n
  isLES A B := 𝕃.isLES_mayerVietoris_restrict (F := supportKaroubiFiltration π (A.1 ∩ B.1))
    (F' := supportKaroubiFiltration π B.1) (V := (supportKaroubiFiltration π A.1).U)
    (V' := (supportKaroubiFiltration π (A.1 ∪ B.1)).U)
    (fun _ h ↦ IsSupported.mono Set.inter_subset_right h)
    (fun _ h ↦ IsSupported.mono Set.subset_union_left h)
    (fun _ h ↦ IsSupported.mono Set.inter_subset_left h)
    (fun _ h ↦ IsSupported.mono Set.subset_union_right h) (isUnitaryEquiv_excision A.2 B.2)

/-- **Lemma 4.1** for the Mayer–Vietoris boundary of `mvSystem`: `∂_{A,B} [V ∪_∂ V'] = bsign · [∂V]`
for a pair `V` over `𝒜_A` with boundary on `A ∩ B` (and `V'` on `B`). -/
theorem mvSystem_bdry_cls (𝕃 : LowerLTheory) (A B : ClosedInvariant H X) {N : ℤ}
    (V : SymPair (supportKaroubiFiltration π A.1).sub.inv N)
    (hY : ∀ r, (supportRestrictFiltration π (A.1 ∩ B.1) A.1).U (V.bd.C.X r))
    (P : SymPoincare (supportKaroubiFiltration π (A.1 ∪ B.1)).sub.inv (N + 1))
    (hP : SymPoincare.Isometric ((V.map (excisionHom π A.1 B.1).toHom).toQuot
      (supportRestrictFiltration π B.1 (A.1 ∪ B.1)) fun r ↦
        (excisionHom π A.1 B.1).map_mem _ (hY r))
      (P.map (supportRestrictFiltration π B.1 (A.1 ∪ B.1)).proj)) :
    (mvSystem π 𝕃).bdry A B N (𝕃.cls _ (N + 1) (Lconc.cls P)) =
      𝕃.bsign N • 𝕃.cls _ N (Lconc.cls ((V.bdLift _ hY).map
        (supportRestrictSubIso (π := π) (Set.inter_subset_left : A.1 ∩ B.1 ⊆ A.1)).hom)) :=
  𝕃.mvBdryOf_cls _ _ _ V hY P hP

end MV

/-! ### `τ ⊗ −` and Lemmas 6.1, 6.2 -/

section Tensor

variable [CompactSpace X] [IsIsometricSMul H X] {Q : Type*} [Fintype Q] (ρ : H →* Equiv.Perm Q)

variable (π X) in
/-- `ℚ[Q] ⊗ −` on `𝒜_G(X)` as an endomorphism of `InvCat`s. -/
def tensorHom : asymptoticInvCat π X ⟶ asymptoticInvCat π X :=
  tensorInv ρ

/-- `ℚ[Q] ⊗ −` on `𝒜_S(X)`. -/
abbrev supportTensorHom (S : Set X) :
    (supportKaroubiFiltration π S).sub ⟶ (supportKaroubiFiltration π S).sub :=
  (asymptoticInvCat π X).subRestrict (tensorHom π X ρ) fun _ h ↦ IsSupported.tensorObj h

variable (π) in
/-- `τ ⊗ −` commutes with the inclusions and Mayer–Vietoris boundaries (l.239), including the
excision equivalences. -/
def tensorNatEnd (𝕃 : LowerLTheory) : (mvSystem (H := H) (X := X) π 𝕃).NatEnd where
  app S n := 𝕃.map (supportTensorHom ρ S.1) n
  incl_comm {S T} h n x := by
    change 𝕃.map _ n (𝕃.map _ n x) = 𝕃.map _ n (𝕃.map _ n x)
    refine (𝕃.map_comp_apply (supportTensorHom ρ S.1) (supportIncl (π := π) h) n x).trans ?_
    refine Eq.trans ?_ (𝕃.map_comp_apply (supportIncl (π := π) h) (supportTensorHom ρ T.1) n x).symm
    exact congrArg (𝕃.map · n x) (InvCat.subRestrict_comp_subMap _ _ _ _)
  bdry_comm A B n x := 𝕃.mvBdryOf_restrict_comm (F := supportKaroubiFiltration π (A.1 ∩ B.1))
    (F' := supportKaroubiFiltration π B.1) (V := (supportKaroubiFiltration π A.1).U)
    (V' := (supportKaroubiFiltration π (A.1 ∪ B.1)).U) _ _ _ _ (tensorHom π X ρ)
    (fun _ h ↦ IsSupported.tensorObj h) (fun _ h ↦ IsSupported.tensorObj h)
    (fun _ h ↦ IsSupported.tensorObj h) (fun _ h ↦ IsSupported.tensorObj h) n x

variable [Fintype H]

/-- `ℚ[H]^{triv} ⊗ −` is the `|H|`-fold unitary sum of the identity. -/
def isFinSum_trivial (S : Set X) :
    InvCat.IsFinSum (fun _ : H ↦ 𝟙 (supportKaroubiFiltration π S).sub)
      (supportTensorHom (1 : H →* Equiv.Perm H) S) where
  inc q := sumIncl S q
  inc_star_self q P := (sumIncl_sumProj S q q P).trans (ite_eq_left rfl)
  inc_star_ne q q' h P := (sumIncl_sumProj S q q' P).trans (ite_eq_right h)
  total P := sum_sumProj_sumIncl S P

omit [CompactSpace X] [IsIsometricSMul H X] in
/-- **Lemma 6.1** on `L`: on a support category inside a compact subset of the lift of a
trivializing open set, `τ ⊗ −` acts on `L_n` as multiplication by `p = |H|`. -/
theorem map_supportTensorHom_tau [ContinuousConstSMul H X] (𝕃 : LowerLTheory) {W₀ K S : Set X}
    (hW₀ : IsOpen W₀) (hdisj : ∀ h : H, h ≠ 1 → Disjoint (h • W₀) W₀) (hK : IsCompact K)
    (hKW : K ⊆ ⋃ h : H, h • W₀) (hSK : S ⊆ K) (n : ℤ) :
    𝕃.map (supportTensorHom (π := π) (tauAction H) S) n =
      (Fintype.card H : AddMonoid.End (𝕃.L (supportKaroubiFiltration π S).sub n)) := by
  obtain ⟨e, he⟩ := exists_unitary_localTriv (π := π) hW₀ hdisj hK hKW hSK
  refine (𝕃.map_unitaryIso (Φ := supportTensorHom (tauAction H) S)
    (Ψ := supportTensorHom (1 : H →* Equiv.Perm H) S) ⟨e, he⟩ n).trans
    ((𝕃.map_finSum (isFinSum_trivial S) n).trans (AddMonoidHom.ext fun x ↦ ?_))
  erw [AddMonoid.End.natCast_apply]
  simp only [𝕃.map_id, Finset.sum_const, Finset.card_univ, AddMonoidHom.smul_apply,
      AddMonoidHom.id_apply]

omit [CompactSpace X] [IsIsometricSMul H X] [Fintype H] in
theorem pow_eq_zero_of_semiconj {M N : Type*} [AddCommGroup M] [AddCommGroup N] (E : M ≃+ N)
    {f : AddMonoid.End M} {g : AddMonoid.End N} (h : ∀ x, g (E x) = E (f x)) {s : ℕ}
    (hf : f ^ s = 0) : g ^ s = 0 := by
  have hsc : Function.Semiconj E f g := fun x ↦ (h x).symm
  refine AddMonoidHom.ext fun y ↦ ?_
  obtain ⟨x, rfl⟩ := E.surjective y
  have := hsc.iterate_right s x
  rw [← AddMonoid.End.coe_pow, ← AddMonoid.End.coe_pow, hf] at this
  exact this.symm.trans (map_zero E)

omit [CompactSpace X] [IsIsometricSMul H X] [Fintype H] in
theorem natSub_semiconj {M N : Type*} [AddCommGroup M] [AddCommGroup N] (E : M ≃+ N) (p : ℕ)
    {f : AddMonoid.End M} {g : AddMonoid.End N} (h : ∀ x, g (E x) = E (f x)) (x : M) :
    ((p : AddMonoid.End N) - g) (E x) = E (((p : AddMonoid.End M) - f) x) := by
  change p • E x - g (E x) = E (p • x - f x)
  rw [map_sub, map_nsmul, h]

variable (π) in
/-- **Lemma 6.2** (l.437–441) on `L`: if `X` is covered by `s` closed invariant pieces `T a`,
each in a compact subset of the lift `⋃ h, h • W₀ a` of a trivializing open set (the translates
of the open sheet `W₀ a` are disjoint), then `(p - τ ⊗ −) ^ s = 0` on `L_n(𝒜_G(X))`. -/
theorem lemma_6_2 [ContinuousConstSMul H X] (𝕃 : LowerLTheory) {s : ℕ} (hs : 0 < s)
    (T : Fin s → Set X) (hT : ∀ a, IsClosedInv H (T a)) (hcover : ⋃ a, T a = Set.univ)
    (W₀ : Fin s → Set X) (hW₀ : ∀ a, IsOpen (W₀ a))
    (hdisj : ∀ a, ∀ h : H, h ≠ 1 → Disjoint (h • W₀ a) (W₀ a))
    (hTW : ∀ a, T a ⊆ ⋃ h : H, h • W₀ a) (n : ℤ) :
    ((Fintype.card H : AddMonoid.End (𝕃.L (asymptoticInvCat π X) n)) -
      𝕃.mapEnd (tensorHom π X (tauAction H)) n) ^ s = 0 := by
  let top : ClosedInvariant H X := ⟨Set.univ, isClosed_univ, fun _ ↦ Set.smul_set_univ⟩
  have hX : IsLUB (Set.range fun a ↦ (⟨T a, hT a⟩ : ClosedInvariant H X)) top := by
    refine ⟨?_, fun U hU x _ ↦ ?_⟩
    · rintro _ ⟨a, rfl⟩
      exact Set.subset_univ (T a)
    · obtain ⟨a, ha⟩ := Set.mem_iUnion.mp (hcover.symm ▸ Set.mem_univ x : x ∈ ⋃ a, T a)
      exact hU ⟨a, rfl⟩ ha
  have h := (tensorNatEnd π (tauAction H) 𝕃).natSub_pow_eq_zero (Fintype.card H) hs _ hX
    (fun a S hS n ↦ map_supportTensorHom_tau 𝕃 (hW₀ a) (hdisj a) (hT a).1.isCompact (hTW a) hS n) n
  refine pow_eq_zero_of_semiconj (𝕃.mapIso (InvCat.subTopIso _ isSupported_univ) n)
    (natSub_semiconj _ _ fun x ↦ ?_) h
  change 𝕃.map _ n (𝕃.map _ n x) = 𝕃.map _ n (𝕃.map _ n x)
  erw [LowerLTheory.map_comp_apply, LowerLTheory.map_comp_apply, ← InvCat.subTopIso_hom_comp]

end Tensor

end

end HSFormal.LTheory

end

end _Consolidated_003
