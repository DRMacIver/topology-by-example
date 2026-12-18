/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Layer050
public import HSFormal.Layer068
public import HSFormal.Layer069

/-!
# `HSFormal.Layer074`

DAG-level consolidated bundle of 2 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HSFormal.Cubical.PinchFace
section _Consolidated_001

@[expose] public section

/-!
# The flag iterates on structures: cube pair tops and their boundaries (cubical module C8)

* `defect C N X = d X - X δ_N` for any matrix `X : C^{N-*} → C`; for the top `cutTop φ P` of a
  cut it is `cutDefect` (`cutDefect_eq_defect`).  **Leibniz rule** for Koszul tensors
  (`defect_kronecker`): `𝒟((X ⊗ Y) Θ) = (𝒟X ⊗ Y + sgn X ⊗ 𝒟Y) Θ` for `X` of degree `0`.
* `cubeSym m k`: the symmetric top of the cube pair `(I_{m+1}^k, ∂)`, the Koszul tensor of the
  interval matrices `interval.symMat`; it is the restriction of the torus duality to any box
  (`torus.duality_box_box`), and on relative rows it is the symmetric cube pair duality
  (`cubeSym_relInj`).  `cubeTop m k = (cubeSym ⊗ φ_CP) Θ` is the top of the B-pair
  `(I^k, ∂I^k) ⊗ CPcell`; on the box cut of `W = Tⁿ ⊗ CPcell` it is the top `cutTop φ_W W_B`
  (`torusCP.cutTop_boxIso`).
* **The flag iterates** (`defect_cubeTop_top`): the boundary structure `𝒟(cubeTop (k+1))` of the
  B-pair, restricted to the top face `F = {x₀ = m + 1} ≅ I^k ⊗ CP` (`cube.topEmb`), is
  `cubeTop k` itself, with sign `+1`: the B-pair of the next cut (inside the boundary sphere) is
  again a cube pair `⊗ CPcell`.  At the bottom of the flag, `𝒟(symMat)` is `+1` at the top vertex
  (`interval.defect_symMat_last`): the positive component `pt ⊗ CPcell` of `∂I ⊗ CPcell` carries
  exactly `φ_CP` (`defect_cubeTop_one_last`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal.Cubical

open Matrix
open scoped Kronecker

namespace BasedComplex

variable {C D : BasedComplex} {N M : ℕ}

/-! ### Defects and the Leibniz rule -/

/-- The defect `d X - X δ_N` of a matrix `X : C^{N-*} → C` (zero iff `X` is a chain map). -/
def defect (C : BasedComplex) (N : ℕ) (hC : C.DimLE N) (X : Matrix C.X C.X ℚ) :
    Matrix C.X C.X ℚ :=
  C.d * X - X * (C.dual N hC).d

theorem defect_congr {N' : ℕ} (hC : C.DimLE N) (h : N = N') (hC' : C.DimLE N')
    (X : Matrix C.X C.X ℚ) : defect C N hC X = defect C N' hC' X := by
  subst h; rfl

theorem cutDefect_eq_defect {W : BasedComplex} (hW : W.DimLE (N + 1))
    (φ : Hom (W.dual (N + 1) hW) W) (P : W.X → Prop) [DecidablePred P]
    (hP : W.IsLocallyClosed P) :
    cutDefect hW φ P hP = defect (W.restrict P hP) (N + 1) (hW.restrict P hP) (cutTop hW φ P) :=
  rfl

/-- Degree-`0` matrices commute with the signs: `X sgn_{C^{N-*}} = sgn_C X`. -/
theorem mul_dual_sgn (hC : C.DimLE N) {X : Matrix C.X C.X ℚ}
    (hX : ∀ σ τ, X σ τ ≠ 0 → C.deg σ + C.deg τ = N) : X * (C.dual N hC).sgn = C.sgn * X := by
  rw [dual_sgn]
  ext σ τ
  simp only [Matrix.mul_smul, Matrix.smul_apply, sgn, mul_diagonal, diagonal_mul, smul_eq_mul]
  by_cases h : X σ τ = 0
  · simp only [h, zero_mul, mul_zero]
  · rw [← hX σ τ h, pow_add]
    linear_combination ((-1 : ℚ) ^ C.deg σ * X σ τ) * neg_one_pow_mul_self (C.deg τ)

/-- **Leibniz rule** for the Koszul tensor of a degree-`0` matrix with any matrix. -/
theorem defect_kronecker (hC : C.DimLE N) (hD : D.DimLE M) (X : Matrix C.X C.X ℚ)
    (Y : Matrix D.X D.X ℚ) (hX : ∀ σ τ, X σ τ ≠ 0 → C.deg σ + C.deg τ = N) :
    defect (C.tensor D) (N + M) (hC.tensor hD) ((X ⊗ₖ Y) * koszul C D M) =
      (defect C N hC X ⊗ₖ Y + (C.sgn * X) ⊗ₖ defect D M hD Y) * koszul C D M := by
  have hcomm := (dualTensor hC hD).comm
  have hk := koszul_mul_koszul (C := C) (D := D) (M := M)
  have hδ : ((C.tensor D).dual (N + M) (hC.tensor hD)).d =
      koszul C D M * (((C.dual N hC).tensor (D.dual M hD)).d * koszul C D M) := by
    change _ = koszul C D M * (((C.dual N hC).tensor (D.dual M hD)).d * (dualTensor hC hD).f)
    rw [hcomm]
    change _ = koszul C D M * (koszul C D M * _)
    rw [← Matrix.mul_assoc, hk, Matrix.one_mul]
  rw [defect, hδ]
  simp only [Matrix.mul_assoc]
  rw [← Matrix.mul_assoc (koszul C D M) (koszul C D M), hk, Matrix.one_mul, ← Matrix.mul_assoc,
    ← Matrix.mul_assoc (X ⊗ₖ Y), ← Matrix.sub_mul]
  congr 1
  change (C.d ⊗ₖ (1 : Matrix D.X D.X ℚ) + C.sgn ⊗ₖ D.d) * (X ⊗ₖ Y) -
      (X ⊗ₖ Y) * ((C.dual N hC).d ⊗ₖ (1 : Matrix D.X D.X ℚ) +
        (C.dual N hC).sgn ⊗ₖ (D.dual M hD).d) = _
  rw [Matrix.add_mul, Matrix.mul_add, ← mul_kronecker_mul,
    ← mul_kronecker_mul, ← mul_kronecker_mul, ← mul_kronecker_mul, Matrix.one_mul,
    Matrix.mul_one, mul_dual_sgn hC hX, defect, defect, sub_kronecker, kronecker_sub]
  abel

/-- The defect of a chain map vanishes. -/
theorem defect_hom {hC : C.DimLE N} (φ : Hom (C.dual N hC) C) : defect C N hC φ.f = 0 := by
  rw [defect, φ.comm, sub_self]

/-- Cell isomorphisms transport defects. -/
theorem defect_submatrix (e : CellIso C D) (hC : C.DimLE N) (hD : D.DimLE N)
    (X : Matrix D.X D.X ℚ) :
    defect C N hC (X.submatrix e.toEquiv e.toEquiv) =
      (defect D N hD X).submatrix e.toEquiv e.toEquiv := by
  ext σ τ
  rw [submatrix_apply, defect, defect, Matrix.sub_apply, Matrix.sub_apply, Matrix.mul_apply, Matrix.mul_apply, Matrix.mul_apply,
    Matrix.mul_apply]
  congr 1
  · rw [← Equiv.sum_comp e.toEquiv]
    refine Finset.sum_congr rfl fun κ _ ↦ ?_
    rw [submatrix_apply, e.d_eq]
  · rw [← Equiv.sum_comp e.toEquiv]
    refine Finset.sum_congr rfl fun κ _ ↦ ?_
    rw [submatrix_apply, dual_d_apply, dual_d_apply, e.d_eq, e.deg_eq]


/-! ### The symmetric tops of cube pairs -/

section Cube

variable (m : ℕ)

theorem interval.symMat_deg {x y : (interval (m + 1)).X} (h : interval.symMat m x y ≠ 0) :
    (interval (m + 1)).deg x + (interval (m + 1)).deg y = 1 := by
  rcases x with v | e <;> rcases y with w | f <;> simp_all [interval.symMat]

/-- The symmetric top of the cube pair `(I_{m+1}^k, ∂)`: the Koszul tensor of `interval.symMat`
(the restriction of the symmetrized circle caps to the box). -/
def cubeSym : (k : ℕ) → Matrix (cube (m + 1) k).X (cube (m + 1) k).X ℚ
  | 0 => 1
  | k + 1 => (interval.symMat m ⊗ₖ cubeSym k) * koszul (interval (m + 1)) (cube (m + 1) k) k

theorem cubeSym_deg : (k : ℕ) → {x y : (cube (m + 1) k).X} → cubeSym m k x y ≠ 0 →
    (cube (m + 1) k).deg x + (cube (m + 1) k).deg y = k
  | 0, _, _, _ => rfl
  | k + 1, ⟨x₀, x'⟩, ⟨y₀, y'⟩, h => by
    rw [cubeSym, koszul, mul_diagonal, kronecker_apply] at h
    have h₁ := interval.symMat_deg m (left_ne_zero_of_mul (left_ne_zero_of_mul h))
    have h₂ := cubeSym_deg k (right_ne_zero_of_mul (left_ne_zero_of_mul h))
    change ((interval (m + 1)).deg x₀ + (cube (m + 1) k).deg x') +
      ((interval (m + 1)).deg y₀ + (cube (m + 1) k).deg y') = k + 1
    omega

/-- **The torus duality on a box is the cube top** `cubeSym` (all entries, cells of the box). -/
theorem torus.duality_box_box (M : ℕ) [NeZero M] (h : m + 1 < M) : (n : ℕ) →
    (a : Fin n → Fin M) → (x y : (cube (m + 1) n).X) →
    (torus.duality M n).hom.f ((torus.boxInj M m h a).toFun x)
      ((torus.boxInj M m h a).toFun y) = cubeSym m n x y
  | 0, _, _, _ => rfl
  | n + 1, a, ⟨x₀, x'⟩, ⟨y₀, y'⟩ => by
    have ih := torus.duality_box_box M h n (fun i ↦ a i.succ) x' y'
    change (torus.duality M (n + 1)).hom.f
        ((circle.arc M (a 0) (m + 1) h).toFun x₀, (torus.boxInj M m h fun i ↦ a i.succ).toFun x')
        ((circle.arc M (a 0) (m + 1) h).toFun y₀, (torus.boxInj M m h fun i ↦ a i.succ).toFun y') =
      ((interval.symMat m ⊗ₖ cubeSym m n) * koszul (interval (m + 1)) (cube (m + 1) n) n)
        (x₀, x') (y₀, y')
    rw [torus.duality_succ_hom_f, koszul, koszul, mul_diagonal, mul_diagonal, kronecker_apply,
      kronecker_apply, ih, circle.duality_arc, (circle.arc M (a 0) (m + 1) h).deg_eq,
      (torus.boxInj M m h fun i ↦ a i.succ).deg_eq]

/-- The relative cells `C(Iᵏ, ∂Iᵏ)` inside the cube. -/
def cubeRelInj (k : ℕ) : CellInj (cubeRel m k) (cube (m + 1) k) :=
  CellInj.prod k fun _ ↦ CellInj.subtype _ (interval.isSub_isEnd m).isLocallyClosed_compl

/-- On relative rows the cube top is the symmetric cube pair duality. -/
theorem cubeSym_relInj : (k : ℕ) → (x : (cubeRel m k).X) → (y : (cube (m + 1) k).X) →
    cubeSym m k ((cubeRelInj m k).toFun x) y = (cube.symAbsDuality m k).hom.f x y
  | 0, _, _ => rfl
  | k + 1, ⟨x₀, x'⟩, ⟨y₀, y'⟩ => by
    have ih := cubeSym_relInj k x' y'
    change ((interval.symMat m ⊗ₖ cubeSym m k) * koszul (interval (m + 1)) (cube (m + 1) k) k)
        (x₀.1, (cubeRelInj m k).toFun x') (y₀, y') =
      (((interval.symAbsDuality m).dualTensor (cube.symAbsDuality m k)).castDim
        (Nat.add_comm 1 k) _).hom.f (x₀, x') (y₀, y')
    rw [HtpyEquiv.castDim_hom_f, HtpyEquiv.dualTensor_hom_f]
    simp only [koszul, mul_diagonal, kronecker_apply]
    rw [ih, interval.symAbsDuality_hom_f, interval.symMat_comm]

/-- The top `(cubeSym ⊗ φ_CP) Θ` of the B-pair `(Iᵏ, ∂Iᵏ) ⊗ CPcell`. -/
def cubeTop (k : ℕ) :
    Matrix ((cube (m + 1) k).tensor CPcell).X ((cube (m + 1) k).tensor CPcell).X ℚ :=
  (cubeSym m k ⊗ₖ CPcell.φ.f) * koszul (cube (m + 1) k) CPcell 4

/-- **The top of the box cut's B-pair is the cube top**: `cutTop φ_W W_B` at the cells of the box
`W_B ≅ Iⁿ ⊗ CP` (`torusCP.boxIso`) is `cubeTop m n`. -/
theorem torusCP.cutTop_boxIso (M : ℕ) [NeZero M] (h : m + 1 < M) {n : ℕ} (a : Fin n → Fin M)
    [DecidablePred (torusCP.WB M n a fun _ ↦ m + 1)]
    (hP : (torusCP M n).IsLocallyClosed (torusCP.WB M n a fun _ ↦ m + 1))
    (x y : ((cube (m + 1) n).tensor CPcell).X) :
    cutTop (torusCP.dimLE M n) (torusCP.duality M n).hom (torusCP.WB M n a fun _ ↦ m + 1)
      ((torusCP.boxIso M m h a hP).toEquiv x) ((torusCP.boxIso M m h a hP).toEquiv y) =
      cubeTop m n x y := by
  obtain ⟨x, c⟩ := x
  obtain ⟨y, c'⟩ := y
  rw [cutTop, submatrix_apply, torusCP.boxIso_apply, torusCP.boxIso_apply, torusCP.duality,
    SymDuality.tensor_hom_f, cubeTop, koszul, koszul, mul_diagonal, mul_diagonal,
    kronecker_apply, kronecker_apply, torus.duality_box_box, (torus.boxInj M m h a).deg_eq]
  rfl

/-- The boundary structure of the interval pair is `+1` at the top vertex. -/
theorem interval.defect_symMat_last : defect (interval (m + 1)) 1 dimLE_oneDim (interval.symMat m)
    (.inl (Fin.last _)) (.inl (Fin.last _)) = 1 := by
  have hs : ∀ e : Fin (m + 1), Fin.last (m + 1) = e.succ ↔ e = Fin.last m := fun e ↦ by
    rw [Fin.ext_iff, Fin.ext_iff]; simp only [Fin.val_last, Fin.val_succ, Nat.add_right_cancel_iff,
        eq_comm]
  have hc : ∀ e : Fin (m + 1), Fin.last (m + 1) ≠ e.castSucc := fun e h ↦ by
    have := congrArg Fin.val h; simp only [Fin.val_last, Fin.val_castSucc] at this; omega
  have h₁ : ∑ κ, (interval (m + 1)).d (.inl (Fin.last _)) κ *
      interval.symMat m κ (.inl (Fin.last _)) = 1 / 2 := by
    rw [Finset.sum_eq_single (.inr (Fin.last m))]
    · simp only [of_apply, Fin.succ_last, Nat.succ_eq_add_one, ↓reduceIte, hc, sub_zero, symMat,
        one_div, add_zero, one_mul]
    · rintro (v | e) _ hκ
      · simp only [of_apply, zero_mul]
      · have : e ≠ Fin.last m := fun h ↦ hκ (by rw [h])
        simp only [of_apply, (hs e).not.mpr this, ↓reduceIte, hc, sub_self, zero_mul]
    · simp only [Finset.mem_univ, not_true_eq_false, of_apply, Fin.succ_last, Nat.succ_eq_add_one,
        ↓reduceIte, mul_eq_zero, IsEmpty.forall_iff]
  have h₂ : ∑ κ, interval.symMat m (.inl (Fin.last _)) κ *
      ((interval (m + 1)).dual 1 dimLE_oneDim).d κ (.inl (Fin.last _)) = -(1 / 2) := by
    rw [Finset.sum_eq_single (.inr (Fin.last m))]
    · rw [dual_d_apply]; simp only [symMat, one_div, of_apply, hc, ↓reduceIte, Fin.succ_last,
        Nat.succ_eq_add_one, zero_add, pow_one, Sum.elim_inl, pow_zero, sub_zero, mul_one, mul_neg]
    · rintro (v | e) _ hκ
      · simp only [symMat, one_div, of_apply, pow_one, transpose_of, Matrix.smul_apply,
          smul_eq_mul, neg_mul, one_mul, mul_neg, zero_mul, neg_zero]
      · have : e ≠ Fin.last m := fun h ↦ hκ (by rw [h])
        simp only [symMat, one_div, of_apply, hc, ↓reduceIte, (hs e).not.mpr this, add_zero,
            pow_one, transpose_of, Matrix.smul_apply, smul_eq_mul, neg_mul, one_mul, mul_neg,
            zero_mul, neg_zero]
    · simp only [Finset.mem_univ, not_true_eq_false, pow_one, transpose_of, Matrix.smul_apply,
        smul_eq_mul, neg_mul, one_mul, mul_neg, neg_eq_zero, mul_eq_zero, IsEmpty.forall_iff]
  rw [defect, Matrix.sub_apply, Matrix.mul_apply, Matrix.mul_apply, h₁, h₂]
  norm_num

/-- **The flag iterates (cube level)**: on the top face `x₀ = m + 1` the boundary structure of
`cubeSym (k+1)` is `cubeSym k`. -/
theorem defect_cubeSym_top (k : ℕ) (x y : (cube (m + 1) k).X) :
    defect (cube (m + 1) (k + 1)) (k + 1) (cube.dimLE (k + 1) (m + 1)) (cubeSym m (k + 1))
      (.inl (Fin.last _), x) (.inl (Fin.last _), y) = cubeSym m k x y := by
  rw [defect_congr (C := cube (m + 1) (k + 1)) _ (Nat.add_comm k 1)
    (dimLE_oneDim.tensor (cube.dimLE k (m + 1)))]
  have h := defect_kronecker (C := interval (m + 1)) (D := cube (m + 1) k) dimLE_oneDim
    (cube.dimLE k (m + 1)) (interval.symMat m) (cubeSym m k)
    (fun σ τ h ↦ interval.symMat_deg m h)
  change defect ((interval (m + 1)).tensor (cube (m + 1) k)) (1 + k) _
    ((interval.symMat m ⊗ₖ cubeSym m k) * koszul _ _ k) (.inl (Fin.last _), x)
      (.inl (Fin.last _), y) = _
  rw [h, koszul, mul_diagonal, Matrix.add_apply, kronecker_apply, kronecker_apply,
    interval.defect_symMat_last]
  simp only [one_mul, sgn, interval.symMat, one_div, diagonal_mul, Sum.elim_inl, pow_zero,
      of_apply, mul_zero, zero_mul, add_zero, mul_one]

/-- **The flag iterates (with `CPcell`)**: on the top face `F ≅ Iᵏ ⊗ CP` the boundary structure
`𝒟(cubeTop (k+1))` of the B-pair is the next B-pair top `cubeTop k`, with sign `+1`. -/
theorem defect_cubeTop_top (k : ℕ) (x y : (cube (m + 1) k).X) (c c' : CPcell.X) :
    defect ((cube (m + 1) (k + 1)).tensor CPcell) (k + 1 + 4)
      ((cube.dimLE (k + 1) (m + 1)).tensor CPcell.dimLE) (cubeTop m (k + 1))
      ((.inl (Fin.last _), x), c) ((.inl (Fin.last _), y), c') = cubeTop m k (x, c) (y, c') := by
  have hd : (cube (m + 1) (k + 1)).deg (Sum.inl (Fin.last (m + 1)), y) =
      (cube (m + 1) k).deg y := zero_add _
  rw [cubeTop, defect_kronecker (cube.dimLE (k + 1) (m + 1)) CPcell.dimLE _ _
      (fun σ τ h ↦ cubeSym_deg m (k + 1) h),
    defect_hom CPcell.φ, kronecker_zero, add_zero, koszul, mul_diagonal, kronecker_apply,
    defect_cubeSym_top, cubeTop, koszul, mul_diagonal, kronecker_apply, hd]

/-- At the bottom of the flag: the top vertex `+` of `∂I` carries exactly `φ_CP`. -/
theorem defect_cubeTop_one_last (c c' : CPcell.X) :
    defect ((cube (m + 1) 1).tensor CPcell) (0 + 1 + 4)
      ((cube.dimLE (0 + 1) (m + 1)).tensor CPcell.dimLE) (cubeTop m 1)
      ((.inl (Fin.last _), ()), c) ((.inl (Fin.last _), ()), c') = CPcell.φ.f c c' := by
  rw [defect_cubeTop_top, cubeTop, koszul, mul_diagonal, kronecker_apply,
    show (cube (m + 1) 0).deg () = 0 from rfl]
  simp only [cubeSym, one_apply_eq, one_mul, zero_mul, pow_zero, mul_one]

end Cube

end BasedComplex

end HSFormal.Cubical

end
end

end _Consolidated_001

-- Source: HSFormal.LTheory.Model.LineNatural
section _Consolidated_002

@[expose] public section

/-!
# Naturality of the line construction (lower L-theory model, module 5)

A morphism of line data `h : L ⟶ L'` over duality-preserving functors `Φ : A ⟶ A'`,
`Ψ : B ⟶ B'` is a unitary natural isomorphism `η : Δ ≫ Ψ ≅ Φ ≫ Δ'` intertwining the shifts.
The comparison `h.cmp C : (ΦC) ⊗ ℝ ≅ Ψ(C ⊗ ℝ)` (`η⁻¹` on both cone summands followed by the
cone comparison of `Ψ`) intertwines `θ` (`map_θ`) and the line homotopies (`cmp_htpy`), so
`(ΦP) ⊗ ℝ ≃ Ψ(P ⊗ ℝ)` (`symMapIsometry`) and the transfer is natural (`transfer_map`).

**Signs.**  For a pair `X` whose boundary is killed by `Φ`, closing up `Ψ(X ⊗ ℝ)` gives
`-((ΦX closed up) ⊗ ℝ)` (`pairClosedIsometry`; the sign `t_N = -1` comes from `htpy_relTop`),
while `(X ⊗ ℝ).bd = X.bd ⊗ ℝ` on the nose (`s_N = +1`).

For `C_ℤ`, `CZ.lineHom Φ` has `Ψ = CZ.map Φ` and `η = 1`, whence `Lconc.tensorLine_map`; for a
Karoubi filtration `F`, `CZ.pair_toQuot`/`CZ.cls_pair_toQuot`:
`[(X ⊗ ℝ)/C_ℤ(U)] = -[(X/U) ⊗ ℝ]` under `C_ℤ(A)/C_ℤ(U) ≅ C_ℤ(A/U)`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber

noncomputable section

attribute [local implicit_reducible] SymPair.closedOfIsZero SymPair.map LineData.pair

/-! ### Additive functors and cones -/

section FunctorCone

variable {V W : Type*} [Category V] [Preadditive V] [HasBinaryBiproducts V] [Category W]
  [Preadditive W] [HasBinaryBiproducts W] (F : V ⥤ W) [F.Additive]
  {K L' : ChainComplex V ℤ} (φ : K ⟶ L')

omit [HasBinaryBiproducts W] in
lemma ext_from_functor_cone {i k : ℤ} (h : (ComplexShape.down ℤ).Rel i k) {Z : W}
    {f g : F.obj ((homotopyCofiber φ).X i) ⟶ Z}
    (h₁ : F.map (inlX φ k i h) ≫ f = F.map (inlX φ k i h) ≫ g)
    (h₂ : F.map (inrX φ i) ≫ f = F.map (inrX φ i) ≫ g) : f = g := by
  have e (x : F.obj ((homotopyCofiber φ).X i) ⟶ Z) : x = F.map (fstX φ i k h) ≫
      F.map (inlX φ k i h) ≫ x + F.map (sndX φ i) ≫ F.map (inrX φ i) ≫ x := by
    rw [← Functor.map_comp_assoc, ← Functor.map_comp_assoc, ← add_comp, ← Functor.map_add,
      ← cone.id_X]
    simp only [homotopyCofiber_X, CategoryTheory.Functor.map_id, id_comp]
  rw [e f, e g, h₁, h₂]

omit [HasBinaryBiproducts W] in
lemma ext_to_functor_cone {i k : ℤ} (h : (ComplexShape.down ℤ).Rel i k) {Z : W}
    {f g : Z ⟶ F.obj ((homotopyCofiber φ).X i)}
    (h₁ : f ≫ F.map (fstX φ i k h) = g ≫ F.map (fstX φ i k h))
    (h₂ : f ≫ F.map (sndX φ i) = g ≫ F.map (sndX φ i)) : f = g := by
  have e (x : Z ⟶ F.obj ((homotopyCofiber φ).X i)) : x = x ≫ F.map (fstX φ i k h) ≫
      F.map (inlX φ k i h) + x ≫ F.map (sndX φ i) ≫ F.map (inrX φ i) := by
    rw [← Functor.map_comp, ← Functor.map_comp, ← comp_add, ← Functor.map_add, ← cone.id_X]
    simp only [homotopyCofiber_X, CategoryTheory.Functor.map_id, comp_id]
  rw [e f, e g, reassoc_of% h₁, reassoc_of% h₂]

variable (J : StrictInvolution V)

omit [HasBinaryBiproducts W] in
/-- Maps out of `F(Cone_i)` are determined by `F(fstX^*)`, `F(sndX^*)`. -/
lemma ext_from_functor_cone_star {i k : ℤ} (h : (ComplexShape.down ℤ).Rel i k) {Z : W}
    {f g : F.obj ((homotopyCofiber φ).X i) ⟶ Z}
    (h₁ : F.map (J.star (fstX φ i k h)) ≫ f = F.map (J.star (fstX φ i k h)) ≫ g)
    (h₂ : F.map (J.star (sndX φ i)) ≫ f = F.map (J.star (sndX φ i)) ≫ g) : f = g := by
  have e (x : F.obj ((homotopyCofiber φ).X i) ⟶ Z) : x = F.map (J.star (inlX φ k i h)) ≫
      F.map (J.star (fstX φ i k h)) ≫ x + F.map (J.star (inrX φ i)) ≫
        F.map (J.star (sndX φ i)) ≫ x := by
    rw [← Functor.map_comp_assoc, ← Functor.map_comp_assoc, ← add_comp, ← Functor.map_add,
      ← J.star_comp, ← J.star_comp, ← J.star_add, ← cone.id_X]
    simp only [homotopyCofiber_X, StrictInvolution.star_id, CategoryTheory.Functor.map_id, id_comp]
  rw [e f, e g, h₁, h₂]

end FunctorCone

section ConeComparison

variable {V W : Type*} [Category V] [Preadditive V] [HasBinaryBiproducts V] [Category W]
  [Preadditive W] [HasBinaryBiproducts W] {J : StrictInvolution V} {J' : StrictInvolution W}
  (Ψ : InvFunctor J J') {K L' : ChainComplex V ℤ} (φ : K ⟶ L')

@[reassoc (attr := simp)]
lemma coneComparison_f_map_fstX {i k : ℤ} (hk : (ComplexShape.down ℤ).Rel i k) :
    (Ψ.coneComparison φ).f i ≫ Ψ.F.map (fstX φ i k hk) = fstX (Ψ.mapH φ) i k hk := by
  apply ext_from_X (Ψ.mapH φ) k i hk <;>
    simp [← Functor.map_comp]

@[reassoc (attr := simp)]
lemma coneComparison_f_map_sndX (i : ℤ) :
    (Ψ.coneComparison φ).f i ≫ Ψ.F.map (sndX φ i) = sndX (Ψ.mapH φ) i := by
  apply ext_from_X (Ψ.mapH φ) (i - 1) i (by simp) <;>
    simp [← Functor.map_comp]

end ConeComparison

/-! ### Morphisms of line data -/

namespace LineData

variable {A B A' B' : InvCat}

/-- A morphism of line data over `Φ : A ⟶ A'`, `Ψ : B ⟶ B'`: a unitary natural isomorphism
`η : Δ ≫ Ψ ≅ Φ ≫ Δ'` intertwining the shifts. -/
structure Hom (L : LineData A B) (L' : LineData A' B') where
  /-- The functor on coefficients. -/
  Φ : A ⟶ A'
  /-- The functor on the line categories. -/
  Ψ : B ⟶ B'
  /-- The comparison of the line functors. -/
  η : InvCat.UnitaryIso (L.Δ ≫ Ψ) (Φ ≫ L'.Δ)
  s_comm : ∀ X, Ψ.F.map (L.s.iso.hom.app X) ≫ η.iso.hom.app X =
    η.iso.hom.app X ≫ L'.s.iso.hom.app (Φ.F.obj X)

namespace Hom

variable {L : LineData A B} {L' : LineData A' B'} (h : Hom L L')

/-- `η`. -/
abbrev ηh (X : A) : h.Ψ.F.obj (L.Δ.F.obj X) ⟶ L'.Δ.F.obj (h.Φ.F.obj X) := h.η.iso.hom.app X

/-- `η⁻¹`. -/
abbrev ηi (X : A) : L'.Δ.F.obj (h.Φ.F.obj X) ⟶ h.Ψ.F.obj (L.Δ.F.obj X) := h.η.iso.inv.app X

@[reassoc (attr := simp)]
lemma ηh_ηi (X : A) : h.ηh X ≫ h.ηi X = 𝟙 _ := h.η.iso.hom_inv_id_app X

@[reassoc (attr := simp)]
lemma ηi_ηh (X : A) : h.ηi X ≫ h.ηh X = 𝟙 _ := h.η.iso.inv_hom_id_app X

/-- `s_comm` with the objects of `ηh` (`Ψ(ΔX)`, `Δ'(ΦX)`): on v4.35 rewriting with `s_comm` does
not match these, since `(Δ ≫ Ψ).F.obj X` is not reducibly `Ψ.F.obj (Δ.F.obj X)`. -/
@[reassoc]
lemma s_comm' (X : A) : h.Ψ.F.map (L.s.iso.hom.app X) ≫ h.ηh X =
    h.ηh X ≫ L'.s.iso.hom.app (h.Φ.F.obj X) := h.s_comm X

instance (X : A) : IsIso (h.ηh X) := ⟨⟨h.ηi X, h.ηh_ηi X, h.ηi_ηh X⟩⟩

instance (X : A) : IsIso (h.ηi X) := ⟨⟨h.ηh X, h.ηi_ηh X, h.ηh_ηi X⟩⟩

@[simp]
lemma star_ηh (X : A) : B'.inv.star (h.ηh X) = h.ηi X := h.η.star_hom X

@[simp]
lemma star_ηi (X : A) : B'.inv.star (h.ηi X) = h.ηh X := h.η.star_inv X

@[reassoc]
lemma ηi_map {X Y : A} (f : X ⟶ Y) :
    h.ηi X ≫ h.Ψ.F.map (L.Δ.F.map f) = L'.Δ.F.map (h.Φ.F.map f) ≫ h.ηi Y :=
  (h.η.iso.inv.naturality f).symm

@[reassoc]
lemma map_ηh {X Y : A} (f : X ⟶ Y) :
    h.Ψ.F.map (L.Δ.F.map f) ≫ h.ηh Y = h.ηh X ≫ L'.Δ.F.map (h.Φ.F.map f) :=
  h.η.iso.hom.naturality f

@[reassoc]
lemma ηi_s_hom (X : A) :
    h.ηi X ≫ h.Ψ.F.map (L.s.iso.hom.app X) = L'.s.iso.hom.app (h.Φ.F.obj X) ≫ h.ηi X := by
  rw [← cancel_mono (h.ηh X), assoc, h.s_comm', ηi_ηh_assoc, assoc, ηi_ηh, comp_id]

@[reassoc]
lemma ηi_s_inv (X : A) :
    h.ηi X ≫ h.Ψ.F.map (L.s.iso.inv.app X) = L'.s.iso.inv.app (h.Φ.F.obj X) ≫ h.ηi X := by
  rw [← cancel_epi (L'.s.iso.hom.app (h.Φ.F.obj X)), ← ηi_s_hom_assoc, ← Functor.map_comp,
    s_hom_inv, CategoryTheory.Functor.map_id, comp_id, s_hom_inv_assoc]

variable (C : ChainComplex A ℤ)

/-- `η⁻¹ : Δ'(ΦC) ⟶ Ψ(ΔC)`. -/
@[simps]
def ηC : L'.Δ.mapC (h.Φ.mapC C) ⟶ h.Ψ.mapC (L.Δ.mapC C) where
  f i := h.ηi (C.X i)
  comm' i j _ := by
    simp only [InvFunctor.mapC, Functor.mapHomologicalComplex_obj_d]
    exact h.ηi_map (C.d i j)

/-- `η : Ψ(ΔC) ⟶ Δ'(ΦC)`. -/
@[simps]
def ηC' : h.Ψ.mapC (L.Δ.mapC C) ⟶ L'.Δ.mapC (h.Φ.mapC C) where
  f i := h.ηh (C.X i)
  comm' i j _ := by
    simp only [InvFunctor.mapC, Functor.mapHomologicalComplex_obj_d]
    exact (h.map_ηh (C.d i j)).symm

lemma ηC_comp_g : h.ηC C ≫ h.Ψ.mapH (L.g C) = L'.g (h.Φ.mapC C) ≫ h.ηC C := by
  ext i
  simp only [Functor.mapHomologicalComplex_obj_X, comp_f, ηC_f,
      Functor.mapHomologicalComplex_map_f, g_f, Functor.map_sub, CategoryTheory.Functor.map_id,
      comp_sub, ηi_s_hom, comp_id, sub_comp, id_comp]

lemma ηC'_comp_g : h.ηC' C ≫ L'.g (h.Φ.mapC C) = h.Ψ.mapH (L.g C) ≫ h.ηC' C := by
  ext i
  simp only [Functor.mapHomologicalComplex_obj_X, comp_f, ηC'_f, g_f, comp_sub, comp_id,
      Functor.mapHomologicalComplex_map_f, Functor.map_sub, CategoryTheory.Functor.map_id,
      sub_comp, h.s_comm', id_comp]

/-- **The comparison** `(ΦC) ⊗ ℝ ⟶ Ψ(C ⊗ ℝ)`. -/
def cmp : L'.cx (h.Φ.mapC C) ⟶ h.Ψ.mapC (L.cx C) :=
  coneMap (h.ηC C) (h.ηC C) (h.ηC_comp_g C) ≫ h.Ψ.coneComparison (L.g C)

instance : IsIso (h.cmp C) := by
  have : IsIso (coneMap (h.ηC C) (h.ηC C) (h.ηC_comp_g C)) :=
    ⟨coneMap (h.ηC' C) (h.ηC' C) (h.ηC'_comp_g C), by
      rw [coneMap_comp, ← coneMap_id]; congr 1 <;> ext <;> simp, by
      rw [coneMap_comp, ← coneMap_id]; congr 1 <;> ext <;> simp⟩
  rw [cmp]; infer_instance

variable {C}

@[reassoc (attr := simp)]
lemma inlX_cmp {i k : ℤ} (hk : (ComplexShape.down ℤ).Rel i k) :
    inlX (L'.g (h.Φ.mapC C)) k i hk ≫ (h.cmp C).f i =
      h.ηi (C.X k) ≫ h.Ψ.F.map (inlX (L.g C) k i hk) := by
  simp only [Functor.mapHomologicalComplex_obj_X, homotopyCofiber_X, cmp, comp_f,
      inlX_coneMap_f_assoc, ηC_f, InvFunctor.inlX_coneComparison_f]

@[reassoc (attr := simp)]
lemma inrX_cmp (i : ℤ) :
    inrX (L'.g (h.Φ.mapC C)) i ≫ (h.cmp C).f i = h.ηi (C.X i) ≫ h.Ψ.F.map (inrX (L.g C) i) := by
  simp only [Functor.mapHomologicalComplex_obj_X, homotopyCofiber_X, cmp, comp_f,
      inrX_coneMap_f_assoc, ηC_f, InvFunctor.inrX_coneComparison_f]

@[reassoc (attr := simp)]
lemma cmp_map_fstX {i k : ℤ} (hk : (ComplexShape.down ℤ).Rel i k) :
    (h.cmp C).f i ≫ h.Ψ.F.map (fstX (L.g C) i k hk) =
      fstX (L'.g (h.Φ.mapC C)) i k hk ≫ h.ηi (C.X k) := by
  simp only [homotopyCofiber_X, Functor.mapHomologicalComplex_obj_X, cmp, comp_f, assoc,
      coneComparison_f_map_fstX, coneMap_f_fstX, ηC_f]

@[reassoc (attr := simp)]
lemma cmp_map_sndX (i : ℤ) :
    (h.cmp C).f i ≫ h.Ψ.F.map (sndX (L.g C) i) = sndX (L'.g (h.Φ.mapC C)) i ≫ h.ηi (C.X i) := by
  simp only [homotopyCofiber_X, Functor.mapHomologicalComplex_obj_X, cmp, comp_f, assoc,
      coneComparison_f_map_sndX, coneMap_f_sndX, ηC_f]

/-- Naturality of the comparison. -/
lemma cmp_natural {D : ChainComplex A ℤ} (f : C ⟶ D) :
    h.cmp C ≫ h.Ψ.mapH (L.map f) = L'.map (h.Φ.mapH f) ≫ h.cmp D := by
  ext i
  apply ext_from_X (L'.g (h.Φ.mapC C)) (i - 1) i (by simp)
  all_goals apply ext_to_functor_cone h.Ψ.F (L.g D) (k := i - 1) (by simp)
  all_goals simp [← Functor.map_comp]
  all_goals exact h.ηi_map _

section Theta

lemma _root_.HSFormal.LTheory.InvFunctor.map_rat_smul' {X Y : B} (q : ℚ) (f : X ⟶ Y) :
    h.Ψ.F.map (q • f) = q • h.Ψ.F.map f :=
  map_rat_smul (h.Ψ.F.mapAddHom : (X ⟶ Y) →+ _) q f

lemma map_rat_smul {X Y : B} (q : ℚ) (f : X ⟶ Y) : h.Ψ.F.map (q • f) = q • h.Ψ.F.map f :=
  _root_.map_rat_smul (h.Ψ.F.mapAddHom : (X ⟶ Y) →+ _) q f

@[reassoc]
lemma ηh_s_hom (X : A) :
    h.ηh X ≫ L'.s.iso.hom.app (h.Φ.F.obj X) = h.Ψ.F.map (L.s.iso.hom.app X) ≫ h.ηh X :=
  (h.s_comm X).symm

@[reassoc]
lemma ηh_s_inv (X : A) :
    h.ηh X ≫ L'.s.iso.inv.app (h.Φ.F.obj X) = h.Ψ.F.map (L.s.iso.inv.app X) ≫ h.ηh X := by
  have := h.ηi_s_inv X
  rw [← cancel_epi (h.ηi X), ηi_ηh_assoc, reassoc_of% this, ηi_ηh, comp_id]

@[reassoc]
lemma ηh_map {X Y : A} (f : X ⟶ Y) :
    h.ηh X ≫ L'.Δ.F.map (h.Φ.F.map f) = h.Ψ.F.map (L.Δ.F.map f) ≫ h.ηh Y :=
  (h.map_ηh f).symm

lemma mapC_XIsoOfEq_hom' {V W : Type*} [Category V] [Preadditive V] [Category W]
    [Preadditive W] (F : V ⥤ W) [F.Additive] (C : ChainComplex V ℤ) {a b : ℤ} (hab : a = b) :
    (((F.mapHomologicalComplex _).obj C).XIsoOfEq hab).hom = F.map (C.XIsoOfEq hab).hom := by
  subst hab; simp only [Functor.mapHomologicalComplex_obj_X, XIsoOfEq_rfl, Iso.refl_hom,
      CategoryTheory.Functor.map_id]

@[reassoc]
lemma star_map_fstX_star_cmp (C : ChainComplex A ℤ) {i k : ℤ}
    (hk : (ComplexShape.down ℤ).Rel i k) :
    h.Ψ.F.map (B.inv.star (fstX (L.g C) i k hk)) ≫ B'.inv.star ((h.cmp C).f i) =
      h.ηh (C.X k) ≫ B'.inv.star (fstX (L'.g (h.Φ.mapC C)) i k hk) := by
  rw [h.Ψ.map_star, ← B'.inv.star_comp, cmp_map_fstX, B'.inv.star_comp, star_ηi]

@[reassoc]
lemma star_map_sndX_star_cmp (C : ChainComplex A ℤ) (i : ℤ) :
    h.Ψ.F.map (B.inv.star (sndX (L.g C) i)) ≫ B'.inv.star ((h.cmp C).f i) =
      h.ηh (C.X i) ≫ B'.inv.star (sndX (L'.g (h.Φ.mapC C)) i) := by
  rw [h.Ψ.map_star, ← B'.inv.star_comp, cmp_map_sndX, B'.inv.star_comp, star_ηi]

/-- `Ψ` carries `θ` to `θ'`. -/
lemma map_θ (a b : ℚ) (M : ℤ) (C : ChainComplex A ℤ) :
    h.Ψ.mapDual (L.θ a b M C) = dualHom B'.inv (M + 1) (h.cmp C) ≫ L'.θ a b M (h.Φ.mapC C) ≫
      L'.map (h.Φ.mapDualIso M C).inv ≫ h.cmp (dualComplex A.inv M C) := by
  ext r
  apply ext_from_functor_cone_star h.Ψ.F (L.g C) B.inv (down_rel_sub M r) <;>
    apply ext_to_functor_cone h.Ψ.F (L.g (dualComplex A.inv M C)) (k := r - 1) (by simp)
  all_goals simp only [InvFunctor.mapDual_f, comp_f, dualHom_f, θ_f, assoc,
    star_map_fstX_star_cmp_assoc, star_map_sndX_star_cmp_assoc, cmp_map_fstX, cmp_map_sndX,
    ← Functor.map_comp]
  all_goals line_simp
  all_goals simp only [Functor.map_add, Functor.map_zero, Functor.map_units_smul,
    map_rat_smul, Functor.map_comp, ηh_map_assoc, mapC_XIsoOfEq_hom', InvFunctor.mapC, CategoryTheory.Functor.map_id, InvFunctor.mapDualIso_inv_f]
  all_goals dsimp only [dualComplex_X, Functor.mapHomologicalComplex_obj_X]
  all_goals simp only [CategoryTheory.Functor.map_id, id_comp, ηh_s_hom_assoc, ηh_s_inv_assoc,
    ηh_ηi, comp_id]

end Theta

end Hom

lemma _root_.HSFormal.LTheory.InvFunctor.mapDual_comp_mapH {V W : Type*} [Category V] [Preadditive V]
    [Category W] [Preadditive W] {J : StrictInvolution V} {J' : StrictInvolution W}
    (Φ : InvFunctor J J') {N : ℤ} {C D E : ChainComplex V ℤ} (φ : dualComplex J N C ⟶ D)
    (g : D ⟶ E) : Φ.mapDual (φ ≫ g) = Φ.mapDual φ ≫ Φ.mapH g := by
  ext; simp only [dualComplex_X, Functor.mapHomologicalComplex_obj_X, InvFunctor.mapDual_f, comp_f,
      Functor.map_comp, Functor.mapHomologicalComplex_map_f]

namespace Hom

variable {L : LineData A B} {L' : LineData A' B'} (h : Hom L L') {N : ℤ}

/-- **Naturality of `P ⊗ ℝ`**: `(ΦP) ⊗ ℝ ≃ Ψ(P ⊗ ℝ)`. -/
def symMapIsometry (P : SymPoincare A.inv N) :
    (L'.sym (P.map h.Φ)).HomotopyIsometry ((L.sym P).map h.Ψ) :=
  .ofIso (asIso (h.cmp P.C)) (by simpa using h.cmp_natural P.p) (by
    simp only [asIso_hom, sym_φ, InvFunctor.mapDual_comp_mapH, map_θ, assoc]
    rw [h.cmp_natural, ← map_comp_assoc, ← InvFunctor.mapDual_eq])

lemma cls_sym_map (P : SymPoincare A.inv N) :
    Lconc.cls (L'.sym (P.map h.Φ)) = Lconc.cls ((L.sym P).map h.Ψ) :=
  Lconc.cls_eq_of_isometry (h.symMapIsometry P)

/-- The transfer commutes with a morphism of line data. -/
lemma transfer_map (x : Lconc A N) :
    L'.transfer N (Lconc.map h.Φ x) = Lconc.map h.Ψ (L.transfer N x) := by
  obtain ⟨P, rfl⟩ := Lconc.cls_surjective x
  simp only [Lconc.map_cls, transfer_cls, h.cls_sym_map]

end Hom

end LineData

/-! ### Line pairs with vanishing boundary -/

namespace LineData

variable {A B : InvCat} (L : LineData A B)

/-- **The sign `t_N = -1`**: on a relative top `T = δφ_{*-1,*}`, the line structure of the pair
is minus the line structure of the closed complex. -/
lemma htpy_relTop {N : ℤ} {D : ChainComplex A ℤ} {f g : dualComplex A.inv N D ⟶ D}
    (H : Homotopy f g) (T : dualComplex A.inv (N + 1) D ⟶ D)
    (hT : ∀ r, T.f r = (D.XIsoOfEq (show N + 1 - r = N - (r - 1) by omega)).hom ≫ H.hom (r - 1) r)
    (r : ℤ) :
    ((L.cx D).XIsoOfEq (show N + 1 + 1 - r = N + 1 - (r - 1) by omega)).hom ≫
        (L.θs N D).f (r - 1) ≫ (L.htpy H).hom (r - 1) r =
      -((L.θs (N + 1) D).f r ≫ (L.map T).f r) := by
  apply cone.ext_star (J := B.inv) (L.g D) _ _ (down_rel_sub (N + 1) r) <;>
    apply ext_to_X (L.g D) r (r - 1) (by simp)
  all_goals simp only [θ_f]
  all_goals pair_simp
  all_goals simp only [hT, XIsoOfEq_hom_comp_XIsoOfEq_hom_assoc]
  abel

end LineData

lemma isZero_cone_X {V : Type*} [Category V] [Preadditive V] [HasBinaryBiproducts V]
    {K L' : ChainComplex V ℤ} (φ : K ⟶ L') {i : ℤ} (hK : IsZero (K.X (i - 1)))
    (hL : IsZero (L'.X i)) : IsZero ((homotopyCofiber φ).X i) := by
  rw [IsZero.iff_id_eq_zero, cone.id_X φ i (i - 1) (by simp), hK.eq_of_tgt (fstX φ i (i - 1) _) 0,
    hL.eq_of_tgt (sndX φ i) 0, zero_comp, zero_comp, add_zero]

namespace LineData.Hom

variable {A B A' B' : InvCat} {L : LineData A B} {L' : LineData A' B'} (h : Hom L L')

lemma cmp_htpy {C D : ChainComplex A ℤ} {f g : C ⟶ D} (H : Homotopy f g) (i i' : ℤ) :
    (h.cmp C).f i ≫ h.Ψ.F.map ((L.htpy H).hom i i') =
      (L'.htpy (h.Φ.F.mapHomotopy H)).hom i i' ≫ (h.cmp D).f i' := by
  by_cases hi : (ComplexShape.down ℤ).Rel i' i
  · rw [htpy_hom_of_rel _ _ hi, htpy_hom_of_rel _ _ hi]
    apply ext_from_X (L'.g (h.Φ.mapC C)) (i - 1) i (by simp)
    all_goals apply ext_to_functor_cone h.Ψ.F (L.g D) (k := i' - 1) (by simp)
    all_goals simp [← Functor.map_comp]
    all_goals first | exact h.ηi_map _ |
      simp only [mapC_XIsoOfEq_hom', Functor.map_comp, ηi_map_assoc]
  · rw [htpy_hom_eq_zero _ _ hi, htpy_hom_eq_zero _ _ hi, Functor.map_zero, comp_zero, zero_comp]

@[reassoc]
lemma map_XIsoOfEq_star_cmp (D : ChainComplex A ℤ) {a a' : ℤ} (hh : a = a') :
    h.Ψ.F.map ((L.cx D).XIsoOfEq hh).hom ≫ B'.inv.star ((h.cmp D).f a') =
      B'.inv.star ((h.cmp D).f a) ≫ ((L'.cx (h.Φ.mapC D)).XIsoOfEq hh).hom := by
  subst hh; simp only [homotopyCofiber_X, XIsoOfEq_rfl, Iso.refl_hom,
      CategoryTheory.Functor.map_id, id_comp, Functor.mapHomologicalComplex_obj_X, comp_id]

@[reassoc]
lemma map_mapDualIso_inv_htpy {N : ℤ} {D : ChainComplex A ℤ} {f g : dualComplex A.inv N D ⟶ D}
    (H : Homotopy f g) (i i' : ℤ) :
    (L'.map (h.Φ.mapDualIso N D).inv).f i ≫ (L'.htpy (h.Φ.F.mapHomotopy H)).hom i i' =
      (L'.htpy (homotopyCongr ((h.Φ.F.mapHomotopy H).compLeft (h.Φ.mapDualIso N D).inv)
        (h.Φ.mapDual_eq f).symm (h.Φ.mapDual_eq g).symm)).hom i i' := by
  have := L'.htpy_comp_hom (h.Φ.F.mapHomotopy H) (h.Φ.mapDualIso N D).inv (𝟙 _) i i'
  rw [map_id, id_f] at this
  erw [comp_id] at this
  rw [this]
  exact congrFun (congrFun (L'.htpy_hom_congr (by ext; simp)) i) i'

lemma isZero_pair_bd {N : ℤ} (X : SymPair A.inv N)
    (hZ : ∀ r, IsZero (h.Φ.F.obj (X.bd.C.X r))) (r : ℤ) :
    IsZero (h.Ψ.F.obj ((L.pair X).bd.C.X r)) :=
  (isZero_cone_X (L'.g (h.Φ.mapC X.bd.C)) (L'.Δ.F.map_isZero (hZ (r - 1)))
    (L'.Δ.F.map_isZero (hZ r))).of_iso
      ((HomologicalComplex.eval _ _ r).mapIso (asIso (h.cmp X.bd.C))).symm

/-- **Line pairs with vanishing boundary** (the sign `t_N = -1`): if `Φ` kills the boundary of
`X`, then `Ψ(X ⊗ ℝ)` closed up is isometric to `-((ΦX closed up) ⊗ ℝ)`. -/
def pairClosedIsometry {N : ℤ} (X : SymPair A.inv N)
    (hZ : ∀ r, IsZero (h.Φ.F.obj (X.bd.C.X r))) :
    ((L'.sym (X.toClosed h.Φ hZ)).neg).HomotopyIsometry
      ((L.pair X).toClosed h.Ψ (h.isZero_pair_bd X hZ)) :=
  .ofIso (show L'.cx (h.Φ.mapC X.D) ≅ h.Ψ.mapC (L.cx X.D) from asIso (h.cmp X.D))
    (h.cmp_natural X.pD) (by
    ext r
    have e₁ := congrArg (fun φ ↦ φ.f (r - 1)) (h.map_θ (1 / 2) (1 / 2) N X.D)
    simp only [InvFunctor.mapDual_f, comp_f, dualHom_f] at e₁
    have e₂ := L'.htpy_relTop (X.map h.Φ).δφ (X.toClosed h.Φ hZ).φ (fun _ ↦ rfl) r
    simp only [comp_f, asIso_hom, sym_φ, neg_comp, comp_neg, neg_f_apply,
      dualHom_f, SymPair.toClosed_φ_f]
    change _ = h.Ψ.F.map (((L.cx X.D).XIsoOfEq _).hom ≫ (L.θs N X.D).f (r - 1) ≫
      (L.htpy X.δφ).hom (r - 1) r)
    dsimp only [θs] at e₁ e₂ ⊢
    rw [Functor.map_comp, Functor.map_comp, e₁]
    simp only [assoc]
    rw [h.cmp_htpy, map_XIsoOfEq_star_cmp_assoc, map_mapDualIso_inv_htpy_assoc,
      congrFun (congrFun (L'.htpy_hom_congr (H' := (X.map h.Φ).δφ)
        (by ext; simp; exact Category.id_comp _)) _) _]
    erw [reassoc_of% e₂]
    simp only [neg_comp, comp_neg, assoc]
    rfl)

end LineData.Hom

/-! ### The line data morphisms of `C_ℤ` -/

namespace CZ

variable {A A' : InvCat} (Φ : A ⟶ A')

/-- `C_ℤ(Φ)` as a morphism of line data `C_ℤ(A) ⟶ C_ℤ(A')` (with `η = 1`). -/
def lineHom : LineData.Hom (lineData A) (lineData A') where
  Φ := Φ
  Ψ := CZ.map Φ
  η :=
    { iso := NatIso.ofComponents (fun X ↦ Iso.refl ((CZ.map Φ).F.obj ((const A).F.obj X)))
        fun {X Y} f ↦ by
          erw [comp_id, id_comp]
          exact map_diag Φ _
      star_hom := fun X ↦ involution.star_id _ }
  s_comm X := by
    dsimp only [NatIso.ofComponents_hom_app, Iso.refl_hom]
    erw [comp_id, id_comp]
    ext w v
    rw [map_map_apply, lineData_s_hom, shift_apply, lineData_s_hom, shift_apply]
    split_ifs <;> simp

@[simp] lemma lineHom_Φ : (lineHom Φ).Φ = Φ := rfl

@[simp] lemma lineHom_Ψ : (lineHom Φ).Ψ = CZ.map Φ := rfl

end CZ

/-- **Naturality of the transition map** in duality-preserving functors. -/
lemma Lconc.tensorLine_map {A A' : InvCat} (Φ : A ⟶ A') {N : ℤ} (x : Lconc A N) :
    Lconc.tensorLine A' N (Lconc.map Φ x) = Lconc.map (CZ.map Φ) (Lconc.tensorLine A N x) :=
  (CZ.lineHom Φ).transfer_map x

/-! ### Line pairs and quotients of `C_ℤ` -/

lemma cone_X_mem {V : Type*} [Category V] [Preadditive V] [HasBinaryBiproducts V]
    (U : ObjectProperty V) [IsAdditiveSub U] {K L' : ChainComplex V ℤ} (φ : K ⟶ L') {i : ℤ}
    (hK : U (K.X (i - 1))) (hL : U (L'.X i)) : U ((homotopyCofiber φ).X i) := by
  have hi : (ComplexShape.down ℤ).Rel i (i - 1) := by simp only [ComplexShape.down_Rel,
      sub_add_cancel]
  let b : BinaryBicone (K.X (i - 1)) (L'.X i) :=
    { pt := (homotopyCofiber φ).X i
      fst := fstX φ i (i - 1) hi
      snd := sndX φ i
      inl := inlX φ (i - 1) i hi
      inr := inrX φ i
      inl_fst := by simp only [homotopyCofiber_X, inlX_fstX]
      inl_snd := by simp only [homotopyCofiber_X, inlX_sndX]
      inr_fst := by simp only [homotopyCofiber_X, inrX_fstX]
      inr_snd := by simp only [homotopyCofiber_X, inrX_sndX] }
  exact IsAdditiveSub.biprod_mem b (isBinaryBilimitOfTotal _ (cone.id_X φ i (i - 1) hi).symm)
    hK hL

namespace CZ

variable {A : InvCat} (F : KaroubiFiltration A) {N : ℤ}

/-- The boundary of `X ⊗ ℝ` lies in `C_ℤ(U)` when the boundary of `X` lies in `U`. -/
lemma pair_bd_mem (X : SymPair A.inv N) (hU : ∀ r, F.U (X.bd.C.X r)) (r : ℤ) :
    F.cz.U (((lineData A).pair X).bd.C.X r) :=
  cone_X_mem F.cz.U _ (fun _ ↦ hU (r - 1)) (fun _ ↦ hU r)

/-- **`(X ⊗ ℝ)/U ≃ -((X/U) ⊗ ℝ)`** under `C_ℤ(A)/C_ℤ(U) ≅ C_ℤ(A/U)`: the boundary sign of
`X ⊗ ℝ` is `s_N = +1` (`LineData.pair_bd`, by definition) and the quotient sign is `t_N = -1`. -/
theorem pair_toQuot (X : SymPair A.inv N) (hU : ∀ r, F.U (X.bd.C.X r)) :
    SymPoincare.Isometric ((((lineData A).pair X).toQuot F.cz (pair_bd_mem F X hU)).map
      F.czQuotIso.hom) (((lineData F.quot).sym (X.toQuot F hU)).neg) := by
  rw [SymPair.toQuot, SymPair.toClosed_map ((lineData A).pair X) F.cz.proj _ F.czQuotIso.hom
    ((lineHom F.proj).isZero_pair_bd X fun r ↦ F.isZero_proj_obj (hU r) :)]
  exact ⟨((lineHom F.proj).pairClosedIsometry X fun r ↦ F.isZero_proj_obj (hU r)).symm⟩

/-- `t_N = -1` on classes: `[(X ⊗ ℝ)/U] = -[(X/U) ⊗ ℝ]`. -/
theorem cls_pair_toQuot (X : SymPair A.inv N) (hU : ∀ r, F.U (X.bd.C.X r)) :
    Lconc.cls ((((lineData A).pair X).toQuot F.cz (pair_bd_mem F X hU)).map F.czQuotIso.hom) =
      -Lconc.tensorLine F.quot (N + 1) (Lconc.cls (X.toQuot F hU)) := by
  rw [Lconc.cls_eq_of_isometric (pair_toQuot F X hU), Lconc.cls_neg, Lconc.tensorLine_cls]

end CZ

end

end HSFormal.LTheory

end

end _Consolidated_002
