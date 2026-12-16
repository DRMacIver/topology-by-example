/-
Copyright (c) 2026 A. Dabrowski, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Core.Part02
public import HSFormal.Core.Part03
public import HSFormal.Core.Part04
public import HSFormal.Cubical.Part01
public import HSFormal.LTheory.Part09

/-!
# `HSFormal.Cubical.Part02`

Consolidated from 13 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: HSFormal.Cubical.Grid
section _Consolidated_001

@[expose] public section

/-!
# Cubical grids: tori, cube pairs and `W = Tⁿ ⊗ CPcell` (cubical module C4)

Iterated tensor products `prodComplex n C` of `1`-dimensional complexes carry iterated tensor
products of `1`-dimensional dualities (`HtpyEquiv.dualProd`, `SymDuality.prod`), with the Koszul
isomorphism at each step and the dimension cast `1 + n = n + 1`.

* `torus.duality m n : SymDuality (torus m n) n _`, the closed symmetric duality of
  `Tⁿ = C_m^{⊗n}` (design §2.3): `φ = ⊗ (φ₀ + Tφ₀)/2`, explicit inverse `b = Θ (⊗ φ₀⁻¹)`
  (monomial), and the explicit tensor homotopies.  `φ` and `b` are cell-local
  (`torus.isCellLocal_duality`, `torus.isCellLocal_inv`); metric radii are in `GridSeam`.
* `torus.z`, the product fundamental cycle, with `ε ∘ φ = ⟨-, z⟩` (`torus.aug_duality`).
* `cube.relDuality`, `cube.absDuality`: the cube pair `(Iⁿ, ∂Iⁿ)` in tensor form
  `cubeRel m n = C(I, ∂I)^{⊗n}`, with both pair maps (relative cochains to absolute chains and
  conversely) as tensor products of the interval pair dualities.
* `torusCP m n = Tⁿ ⊗ CPcell` (the `W_i` of §8/§11) with `torusCP.duality` of dimension `n + 4`
  and its M1 Poincaré complex `torusCP.symPoincare`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.Cubical

open Matrix
open scoped Kronecker

namespace BasedComplex

variable {C C' D D' E : BasedComplex} {N N' M : ℕ}

/-! ### Homotopy bookkeeping -/

@[simp] theorem Htpy.trans_h {f g k : Hom C D} (H : Htpy f g) (H' : Htpy g k) :
    (H.trans H').h = H.h + H'.h := rfl

@[simp] theorem Htpy.symm_h {f g : Hom C D} (H : Htpy f g) : H.symm.h = -H.h := rfl

@[simp] theorem Htpy.compLeft_h {f g : Hom C D} (p : Hom D D') (H : Htpy f g) :
    (H.compLeft p).h = p.f * H.h := rfl

@[simp] theorem Htpy.compRight_h {f g : Hom C D} (H : Htpy f g) (p : Hom C' C) :
    (H.compRight p).h = H.h * p.f := rfl

@[simp] theorem Htpy.congr_h {f g f' g' : Hom C D} (H : Htpy f g) (hf : f = f') (hg : g = g') :
    (H.congr hf hg).h = H.h := by
  subst hf hg; rfl

@[simp] theorem Htpy.ofEq_h {f g : Hom C D} (h : f = g) : (Htpy.ofEq h).h = 0 := by
  subst h; rfl

@[simp] theorem Htpy.tensorRight_h {f f' : Hom C C'} (H : Htpy f f') (g : Hom D D') :
    (H.tensorRight g).h = H.h ⊗ₖ g.f := rfl

@[simp] theorem Htpy.tensorLeft_h (f : Hom C C') {g g' : Hom D D'} (H : Htpy g g') :
    (Htpy.tensorLeft f H).h = (f.f * C.sgn) ⊗ₖ H.h := rfl

theorem HtpyEquiv.trans_homInv_h (e : HtpyEquiv C D) (e' : HtpyEquiv D D') :
    (e.trans e').homInv.h = e.inv.f * (e'.homInv.h * e.hom.f) + e.homInv.h := by
  simp [HtpyEquiv.trans]

theorem HtpyEquiv.trans_invHom_h (e : HtpyEquiv C D) (e' : HtpyEquiv D D') :
    (e.trans e').invHom.h = e'.hom.f * (e.invHom.h * e'.inv.f) + e'.invHom.h := by
  simp [HtpyEquiv.trans]

theorem HtpyEquiv.tensor_homInv_h (e : HtpyEquiv C C') (e' : HtpyEquiv D D') :
    (e.tensor e').homInv.h =
      e.homInv.h ⊗ₖ (e'.inv.f * e'.hom.f) + C.sgn ⊗ₖ e'.homInv.h := by
  simp [HtpyEquiv.tensor]

theorem HtpyEquiv.tensor_invHom_h (e : HtpyEquiv C C') (e' : HtpyEquiv D D') :
    (e.tensor e').invHom.h =
      e.invHom.h ⊗ₖ (e'.hom.f * e'.inv.f) + C'.sgn ⊗ₖ e'.invHom.h := by
  simp [HtpyEquiv.tensor]

/-! ### Iterated tensor products -/

theorem dimLE_point : point.DimLE 0 := fun _ ↦ le_rfl

/-- An iterated tensor product of complexes of dimension `≤ 1` has dimension `≤ n`. -/
theorem DimLE.prod : (n : ℕ) → {C : Fin n → BasedComplex} → (∀ i, (C i).DimLE 1) →
    (prodComplex n C).DimLE n
  | 0, _, _ => dimLE_point
  | n + 1, _, h => fun p ↦ by
    have h₀ := h 0 p.1
    have h₁ := DimLE.prod n (fun i ↦ h i.succ) p.2
    change _ + _ ≤ n + 1
    omega

/-! ### The point -/

/-- The point is self-dual in dimension `0`, by the identity. -/
def point.dualHom : Hom (point.dual 0 dimLE_point) point where
  f := 1
  deg0 _ _ _ := rfl
  comm := by simp [point]

/-- The `0`-dimensional symmetric duality of the point. -/
def point.duality : SymDuality point 0 dimLE_point where
  toHtpyEquiv := HtpyEquiv.ofIso point.dualHom 1 (fun _ _ _ ↦ rfl) (by simp [point.dualHom])
    (by simp [point.dualHom])
  symm := by ext ⟨⟩ ⟨⟩; simp [transpose_f, eps, HtpyEquiv.ofIso, point.dualHom, point]

@[simp] theorem point.duality_hom_f : point.duality.hom.f = 1 := rfl
@[simp] theorem point.duality_inv_f : point.duality.inv.f = 1 := rfl
@[simp] theorem point.duality_homInv_h : point.duality.homInv.h = 0 := Htpy.ofEq_h _
@[simp] theorem point.duality_invHom_h : point.duality.invHom.h = 0 := Htpy.ofEq_h _

/-! ### Dimension casts -/

/-- Transport a duality equivalence `C^{N-*} ≃ D` along `N = N'`. -/
def HtpyEquiv.castDim {hN : C.DimLE N} (e : HtpyEquiv (C.dual N hN) D) (h : N = N')
    (hN' : C.DimLE N') : HtpyEquiv (C.dual N' hN') D := by
  subst h; exact e

section CastDim

variable {hN : C.DimLE N} (e : HtpyEquiv (C.dual N hN) D) (h : N = N') (hN' : C.DimLE N')

@[simp] theorem HtpyEquiv.castDim_hom_f : (e.castDim h hN').hom.f = e.hom.f := by subst h; rfl
@[simp] theorem HtpyEquiv.castDim_inv_f : (e.castDim h hN').inv.f = e.inv.f := by subst h; rfl
@[simp] theorem HtpyEquiv.castDim_homInv_h : (e.castDim h hN').homInv.h = e.homInv.h := by
  subst h; rfl
@[simp] theorem HtpyEquiv.castDim_invHom_h : (e.castDim h hN').invHom.h = e.invHom.h := by
  subst h; rfl

end CastDim

/-- Transport a symmetric duality along `N = N'`. -/
def SymDuality.castDim {hN : C.DimLE N} (P : SymDuality C N hN) (h : N = N')
    (hN' : C.DimLE N') : SymDuality C N' hN' := by
  subst h; exact P

theorem SymDuality.castDim_toHtpyEquiv {hN : C.DimLE N} (P : SymDuality C N hN) (h : N = N')
    (hN' : C.DimLE N') : (P.castDim h hN').toHtpyEquiv = P.toHtpyEquiv.castDim h hN' := by
  subst h; rfl

@[simp] theorem SymDuality.castDim_hom_f {hN : C.DimLE N} (P : SymDuality C N hN) (h : N = N')
    (hN' : C.DimLE N') : (P.castDim h hN').hom.f = P.hom.f := by subst h; rfl

@[simp] theorem SymDuality.castDim_inv_f {hN : C.DimLE N} (P : SymDuality C N hN) (h : N = N')
    (hN' : C.DimLE N') : (P.castDim h hN').inv.f = P.inv.f := by subst h; rfl

/-! ### Tensor products of duality equivalences -/

/-- The tensor product of duality equivalences `C^{N-*} ≃ D` and `C'^{M-*} ≃ D'`, through the
Koszul isomorphism `(C ⊗ C')^{N+M-*} ≅ C^{N-*} ⊗ C'^{M-*}` (as in `SymDuality.tensor`). -/
def HtpyEquiv.dualTensor {hC : C.DimLE N} {hC' : C'.DimLE M} (e : HtpyEquiv (C.dual N hC) D)
    (e' : HtpyEquiv (C'.dual M hC') D') :
    HtpyEquiv ((C.tensor C').dual (N + M) (hC.tensor hC')) (D.tensor D') :=
  (dualTensorEquiv hC hC').trans (e.tensor e')

section DualTensor

variable {hC : C.DimLE N} {hC' : C'.DimLE M} (e : HtpyEquiv (C.dual N hC) D)
  (e' : HtpyEquiv (C'.dual M hC') D')

theorem HtpyEquiv.dualTensor_hom_f :
    (e.dualTensor e').hom.f = (e.hom.f ⊗ₖ e'.hom.f) * koszul C C' M := rfl

theorem HtpyEquiv.dualTensor_inv_f :
    (e.dualTensor e').inv.f = koszul C C' M * (e.inv.f ⊗ₖ e'.inv.f) := rfl

theorem HtpyEquiv.dualTensor_homInv_h :
    (e.dualTensor e').homInv.h = koszul C C' M *
      ((e.homInv.h ⊗ₖ (e'.inv.f * e'.hom.f) + (C.dual N hC).sgn ⊗ₖ e'.homInv.h) *
        koszul C C' M) := by
  rw [HtpyEquiv.dualTensor, HtpyEquiv.trans_homInv_h, HtpyEquiv.tensor_homInv_h]
  simp [dualTensorEquiv, tensorDual]
  erw [Htpy.ofEq_h, add_zero]
  rfl

theorem HtpyEquiv.dualTensor_invHom_h :
    (e.dualTensor e').invHom.h =
      e.invHom.h ⊗ₖ (e'.hom.f * e'.inv.f) + D.sgn ⊗ₖ e'.invHom.h := by
  rw [HtpyEquiv.dualTensor, HtpyEquiv.trans_invHom_h, HtpyEquiv.tensor_invHom_h]
  simp [dualTensorEquiv]

theorem SymDuality.tensor_toHtpyEquiv {P : SymDuality C N hC} {Q : SymDuality C' M hC'} :
    (P.tensor Q).toHtpyEquiv = P.toHtpyEquiv.dualTensor Q.toHtpyEquiv := rfl

end DualTensor

/-- The iterated tensor product of `1`-dimensional duality equivalences `(C i)^{1-*} ≃ D i`:
an `n`-dimensional duality equivalence `(⊗ C i)^{n-*} ≃ ⊗ D i`. -/
def HtpyEquiv.dualProd : (n : ℕ) → {C D : Fin n → BasedComplex} → (hC : ∀ i, (C i).DimLE 1) →
    (∀ i, HtpyEquiv ((C i).dual 1 (hC i)) (D i)) →
    HtpyEquiv ((prodComplex n C).dual n (DimLE.prod n hC)) (prodComplex n D)
  | 0, _, _, _, _ => point.duality.toHtpyEquiv
  | n + 1, _, _, hC, e => ((e 0).dualTensor (HtpyEquiv.dualProd n (fun i ↦ hC i.succ)
      fun i ↦ e i.succ)).castDim (Nat.add_comm 1 n) _

/-- The iterated tensor product of `1`-dimensional symmetric dualities. -/
def SymDuality.prod : (n : ℕ) → {C : Fin n → BasedComplex} → (hC : ∀ i, (C i).DimLE 1) →
    (∀ i, SymDuality (C i) 1 (hC i)) → SymDuality (prodComplex n C) n (DimLE.prod n hC)
  | 0, _, _, _ => point.duality
  | n + 1, _, hC, P => ((P 0).tensor (SymDuality.prod n (fun i ↦ hC i.succ)
      fun i ↦ P i.succ)).castDim (Nat.add_comm 1 n) _

theorem SymDuality.prod_toHtpyEquiv : (n : ℕ) → {C : Fin n → BasedComplex} →
    (hC : ∀ i, (C i).DimLE 1) → (P : ∀ i, SymDuality (C i) 1 (hC i)) →
    (SymDuality.prod n hC P).toHtpyEquiv = HtpyEquiv.dualProd n hC fun i ↦ (P i).toHtpyEquiv
  | 0, _, _, _ => rfl
  | n + 1, _, hC, P => by
    rw [SymDuality.prod, SymDuality.castDim_toHtpyEquiv, SymDuality.tensor_toHtpyEquiv,
      SymDuality.prod_toHtpyEquiv n]
    rfl

theorem HtpyEquiv.dualProd_succ {n : ℕ} {C D : Fin (n + 1) → BasedComplex}
    (hC : ∀ i, (C i).DimLE 1) (e : ∀ i, HtpyEquiv ((C i).dual 1 (hC i)) (D i)) :
    HtpyEquiv.dualProd (n + 1) hC e = ((e 0).dualTensor (HtpyEquiv.dualProd n (fun i ↦ hC i.succ)
      fun i ↦ e i.succ)).castDim (Nat.add_comm 1 n) _ := rfl

/-- The iterated tensor product of chain maps. -/
def Hom.prod : (n : ℕ) → {C D : Fin n → BasedComplex} → (∀ i, Hom (C i) (D i)) →
    Hom (prodComplex n C) (prodComplex n D)
  | 0, _, _, _ => Hom.id point
  | n + 1, _, _, f => (f 0).tensor (Hom.prod n fun i ↦ f i.succ)

/-! ### Fundamental cycles -/

/-- The product `⊗ z i` of chains of the factors. -/
def prodCycle : (n : ℕ) → {C : Fin n → BasedComplex} → (∀ i, (C i).X → ℚ) →
    (prodComplex n C).X → ℚ
  | 0, _, _ => fun _ ↦ 1
  | n + 1, _, z => fun p ↦ z 0 p.1 * prodCycle n (fun i ↦ z i.succ) p.2

theorem IsCycle.castDim {z : C.X → ℚ} (hz : IsCycle C N z) (h : N = N') : IsCycle C N' z :=
  h ▸ hz

theorem isCycle_point : IsCycle point 0 fun _ ↦ 1 := ⟨fun _ _ ↦ rfl, by simp [point]⟩

/-- The product of `1`-cycles is an `n`-cycle (the product fundamental cycle). -/
theorem IsCycle.prod : (n : ℕ) → {C : Fin n → BasedComplex} → {z : ∀ i, (C i).X → ℚ} →
    (∀ i, IsCycle (C i) 1 (z i)) → IsCycle (prodComplex n C) n (prodCycle n z)
  | 0, _, _, _ => isCycle_point
  | n + 1, _, _, h => ((h 0).tensor (IsCycle.prod n fun i ↦ h i.succ)).castDim (Nat.add_comm 1 n)

/-- `ε ∘ φ = ⟨-, ⊗ z i⟩` for the product duality, when it holds for each factor. -/
theorem SymDuality.aug_prod : (n : ℕ) → {C : Fin n → BasedComplex} →
    {hC : ∀ i, (C i).DimLE 1} → {P : ∀ i, SymDuality (C i) 1 (hC i)} →
    {z : ∀ i, (C i).X → ℚ} → (∀ i, IsCycle (C i) 1 (z i)) →
    (∀ i τ, ∑ σ, (C i).aug σ * (P i).hom.f σ τ = z i τ) → ∀ τ,
    ∑ σ, (prodComplex n C).aug σ * (SymDuality.prod n hC P).hom.f σ τ = prodCycle n z τ
  | 0, _, _, _, _, _, _ => fun τ ↦ by
    change ∑ σ : Unit, (if (0 : ℕ) = 0 then (1 : ℚ) else 0) * (1 : Matrix Unit Unit ℚ) σ τ = 1
    cases τ
    simp
  | n + 1, _, _, P, _, hz, hP => fun τ ↦ by
    rw [SymDuality.prod, SymDuality.castDim_hom_f]
    exact SymDuality.aug_tensor _ _ (hz 0) (IsCycle.prod n fun i ↦ hz i.succ) (hP 0)
      (SymDuality.aug_prod n (fun i ↦ hz i.succ) fun i ↦ hP i.succ) τ

/-! ### Cell-locality of product dualities -/

theorem isCellLocal_one : IsCellLocal (C := C) 1 := fun σ τ h ↦
  ⟨σ, fun _ _ hσ ↦ ⟨hσ, by rwa [← show σ = τ from by_contra fun h' ↦ h (one_apply_ne h')]⟩⟩

theorem isCellLocal_koszul_mul {u : Matrix (C.X × D.X) (C.X × D.X) ℚ}
    (hu : IsCellLocal (C := C.tensor D) u) : IsCellLocal (C := C.tensor D) (koszul C D M * u) :=
  hu.diagonal_mul _

theorem SymDuality.isCellLocal_prod_hom : (n : ℕ) → {C : Fin n → BasedComplex} →
    {hC : ∀ i, (C i).DimLE 1} → {P : ∀ i, SymDuality (C i) 1 (hC i)} →
    (∀ i, IsCellLocal (C := C i) (P i).hom.f) →
    IsCellLocal (C := prodComplex n C) (SymDuality.prod n hC P).hom.f
  | 0, _, _, _, _ => isCellLocal_one
  | n + 1, _, _, _, h => by
    rw [SymDuality.prod, SymDuality.castDim_hom_f]
    exact IsCellLocal.tensor_hom (h 0) (SymDuality.isCellLocal_prod_hom n fun i ↦ h i.succ)

theorem SymDuality.isCellLocal_prod_inv : (n : ℕ) → {C : Fin n → BasedComplex} →
    {hC : ∀ i, (C i).DimLE 1} → {P : ∀ i, SymDuality (C i) 1 (hC i)} →
    (∀ i, IsCellLocal (C := C i) (P i).inv.f) →
    IsCellLocal (C := prodComplex n C) (SymDuality.prod n hC P).inv.f
  | 0, _, _, _, _ => isCellLocal_one
  | n + 1, _, _, _, h => by
    rw [SymDuality.prod, SymDuality.castDim_inv_f]
    exact isCellLocal_koszul_mul
      ((h 0).kronecker (SymDuality.isCellLocal_prod_inv n fun i ↦ h i.succ))

/-! ### The circle -/

section Circle

variable (m : ℕ) [NeZero m]

theorem circle.ne_add_one (hm : 2 ≤ m) (e : Fin m) : e ≠ e + 1 := fun h ↦ by
  have h₁ : (0 : Fin m) = 1 := by simpa using congrArg (· - e) h
  have := congrArg Fin.val h₁
  rw [Fin.val_zero, Fin.val_one', Nat.mod_eq_of_lt (by omega)] at this
  omega

/-- The circle inverse `b = φ₀⁻¹` is cell-local: `b v_k = e_k^*`, `b e_k = v_{k+1}^*`. -/
theorem circle.isCellLocal_inv (hm : 2 ≤ m) :
    IsCellLocal (C := circle m) (circle.duality m).inv.f := by
  intro σ τ h
  rw [circle.duality_inv_f] at h
  rcases σ with v | e <;> rcases τ with w | f <;> simp [circle.bMat] at h
  · subst h
    refine ⟨.inr f, fun Q hQ hf ↦ ⟨hQ _ _ ?_ hf, hf⟩⟩
    simp [(circle.ne_add_one m hm f).symm]
  · subst h
    refine ⟨.inr e, fun Q hQ he ↦ ⟨he, hQ _ _ ?_ he⟩⟩
    simp [circle.ne_add_one m hm e]

theorem circle.duality_homInv_h :
    (circle.duality m).homInv.h =
      circle.bMat m * -((1 / 2 : ℚ) • (oneDim.flip (circle.isCycle_z m)).h) := by
  simp [circle.duality, SymDuality.ofFlip, HtpyEquiv.ofHtpy, Htpy.toSym, circle.capEquiv,
    HtpyEquiv.ofIso, Hom.ofInverse]
  exact Htpy.ofEq_h _

theorem circle.duality_invHom_h :
    (circle.duality m).invHom.h =
      -((1 / 2 : ℚ) • (oneDim.flip (circle.isCycle_z m)).h) * circle.bMat m := by
  simp [circle.duality, SymDuality.ofFlip, HtpyEquiv.ofHtpy, Htpy.toSym, circle.capEquiv,
    HtpyEquiv.ofIso, Hom.ofInverse]
  exact Htpy.ofEq_h _

end Circle

/-! ### The torus `Tⁿ = C_m^{⊗n}` -/

section Torus

variable (m n : ℕ) [NeZero m]

theorem torus.dimLE : (torus m n).DimLE n := DimLE.prod n fun _ ↦ dimLE_oneDim

/-- **The closed symmetric duality of `Tⁿ`**: `φ = Θ (⊗ (φ₀ + Tφ₀)/2)` with the monomial inverse
`b = Θ (⊗ φ₀⁻¹)` and the tensor homotopies (design §2.3, F9–F10). -/
def torus.duality : SymDuality (torus m n) n (torus.dimLE m n) :=
  SymDuality.prod n _ fun _ ↦ circle.duality m

theorem torus.duality_succ_hom_f : (torus.duality m (n + 1)).hom.f =
    ((circle.duality m).hom.f ⊗ₖ (torus.duality m n).hom.f) * koszul (circle m) (torus m n) n := by
  rw [torus.duality, SymDuality.prod, SymDuality.castDim_hom_f]; rfl

theorem torus.duality_succ_inv_f : (torus.duality m (n + 1)).inv.f =
    koszul (circle m) (torus m n) n * (circle.bMat m ⊗ₖ (torus.duality m n).inv.f) := by
  rw [torus.duality, SymDuality.prod, SymDuality.castDim_inv_f]; rfl

theorem torus.duality_succ_homInv_h : (torus.duality m (n + 1)).homInv.h =
    koszul (circle m) (torus m n) n * (((circle.duality m).homInv.h ⊗ₖ
      ((torus.duality m n).inv.f * (torus.duality m n).hom.f) +
        ((circle m).dual 1 dimLE_oneDim).sgn ⊗ₖ (torus.duality m n).homInv.h) *
          koszul (circle m) (torus m n) n) := by
  rw [torus.duality, SymDuality.prod, SymDuality.castDim_toHtpyEquiv,
    HtpyEquiv.castDim_homInv_h, SymDuality.tensor_toHtpyEquiv, HtpyEquiv.dualTensor_homInv_h]
  rfl

theorem torus.duality_succ_invHom_h : (torus.duality m (n + 1)).invHom.h =
    (circle.duality m).invHom.h ⊗ₖ ((torus.duality m n).hom.f * (torus.duality m n).inv.f) +
      (circle m).sgn ⊗ₖ (torus.duality m n).invHom.h := by
  rw [torus.duality, SymDuality.prod, SymDuality.castDim_toHtpyEquiv,
    HtpyEquiv.castDim_invHom_h, SymDuality.tensor_toHtpyEquiv, HtpyEquiv.dualTensor_invHom_h]
  rfl

/-- For `m ≥ 2`, `φ` is cell-local: each entry lies over a single cell (radius `0`). -/
theorem torus.isCellLocal_duality (hm : 2 ≤ m) :
    IsCellLocal (C := torus m n) (torus.duality m n).hom.f :=
  SymDuality.isCellLocal_prod_hom n fun _ ↦ circle.isCellLocal_duality m hm

/-- For `m ≥ 2`, the inverse `b` is cell-local. -/
theorem torus.isCellLocal_inv (hm : 2 ≤ m) :
    IsCellLocal (C := torus m n) (torus.duality m n).inv.f :=
  SymDuality.isCellLocal_prod_inv n fun _ ↦ circle.isCellLocal_inv m hm

/-- The fundamental cycle `z = ⊗ Σ e` of `Tⁿ`; all its coefficients are `1`. -/
def torus.z : (torus m n).X → ℚ := prodCycle n fun _ ↦ circle.z m

theorem torus.isCycle_z : IsCycle (torus m n) n (torus.z m n) :=
  IsCycle.prod n fun _ ↦ circle.isCycle_z m

/-- `ε ∘ φ = ⟨-, z⟩` on `Tⁿ`. -/
theorem torus.aug_duality (τ : (torus m n).X) :
    ∑ σ, (torus m n).aug σ * (torus.duality m n).hom.f σ τ = torus.z m n τ :=
  SymDuality.aug_prod n (fun _ ↦ circle.isCycle_z m) (fun _ ↦ circle.aug_duality m) τ

end Torus

/-! ### Cube pairs `(Iⁿ, ∂Iⁿ)` -/

section Cube

variable (m n : ℕ)

/-- The relative complex `C(Iⁿ, ∂Iⁿ) = C(I, ∂I)^{⊗n}` of the cube `I_{m+1}^{⊗n}`. -/
abbrev cubeRel : BasedComplex := prodComplex n fun _ ↦ interval.rel m

theorem cube.dimLE (m : ℕ) : (cube m n).DimLE n := DimLE.prod n fun _ ↦ dimLE_oneDim

theorem cubeRel.dimLE : (cubeRel m n).DimLE n := DimLE.prod n fun _ ↦ interval.dimLE_rel m

/-- The projection `C(Iⁿ) → C(Iⁿ, ∂Iⁿ)`, the tensor product of the interval projections. -/
def cube.proj : Hom (cube (m + 1) n) (cubeRel m n) :=
  Hom.prod n fun _ ↦ projHom (interval.isSub_isEnd m)

/-- **Cube pair duality, relative cochains to chains**: `C^{n-*}(Iⁿ, ∂Iⁿ) ≃ C(Iⁿ)`, the tensor
product of the interval relative caps `F` (inverse `⊗ e₀^* ε`, explicit homotopies). -/
def cube.relDuality : HtpyEquiv ((cubeRel m n).dual n (cubeRel.dimLE m n)) (cube (m + 1) n) :=
  HtpyEquiv.dualProd n _ fun _ ↦ interval.relDuality m

/-- **Cube pair duality, cochains to relative chains**: `C^{n-*}(Iⁿ) ≃ C(Iⁿ, ∂Iⁿ)`, the tensor
product of the transposed interval pair maps. -/
def cube.absDuality : HtpyEquiv ((cube (m + 1) n).dual n (cube.dimLE n (m + 1))) (cubeRel m n) :=
  HtpyEquiv.dualProd n _ fun _ ↦ interval.absDuality m

end Cube

/-! ### `W = Tⁿ ⊗ CPcell` -/

section TorusCP

variable (m n : ℕ) [NeZero m]

/-- The chain model `W = Tⁿ ⊗ CPcell` of §8/§11 (design §0); control ignores the `CP²` factor. -/
abbrev torusCP : BasedComplex := (torus m n).tensor CPcell

theorem torusCP.dimLE : (torusCP m n).DimLE (n + 4) := (torus.dimLE m n).tensor CPcell.dimLE

/-- The `(n + 4)`-dimensional symmetric duality `φ_W = (φ_T ⊗ φ_CP) Θ` of `W`. -/
def torusCP.duality : SymDuality (torusCP m n) (n + 4) (torusCP.dimLE m n) :=
  (torus.duality m n).tensor CPcell.duality

/-- The fundamental cycle `z_W = z_T ⊗ e₄`. -/
def torusCP.z : (torusCP m n).X → ℚ := fun p ↦ torus.z m n p.1 * CPcell.z p.2

theorem torusCP.isCycle_z : IsCycle (torusCP m n) (n + 4) (torusCP.z m n) :=
  (torus.isCycle_z m n).tensor CPcell.isCycle_z

/-- `ε ∘ φ_W = ⟨-, z_W⟩` (the degree-0 augmentation of (8.6)). -/
theorem torusCP.aug_duality (τ : (torusCP m n).X) :
    ∑ σ, (torusCP m n).aug σ * (torusCP.duality m n).hom.f σ τ = torusCP.z m n τ :=
  SymDuality.aug_tensor _ _ (torus.isCycle_z m n) CPcell.isCycle_z (torus.aug_duality m n)
    CPcell.aug_φ τ

/-- Pullbacks of subcomplexes of `Tⁿ` are subcomplexes of `Tⁿ ⊗ D`. -/
theorem isSub_fst {A : C.X → Prop} (hA : C.IsSub A) : (C.tensor D).IsSub fun p ↦ A p.1 := by
  rintro ⟨σ, σ'⟩ ⟨τ, τ'⟩ h hτ
  rcases tensor_d_ne_zero h with ⟨h₁, -⟩ | ⟨rfl, -⟩
  · exact hA _ _ h₁ hτ
  · exact hτ

/-- **Ladder hypothesis for `W`**: for a cover `A ∪ B` of `Tⁿ` by subcomplexes, `φ_W` sends
cochains vanishing on `B ⊗ CP` to chains of `A ⊗ CP` (and symmetrically). -/
theorem torusCP.local (hm : 2 ≤ m) {A B : (torus m n).X → Prop} (hA : (torus m n).IsSub A)
    (hB : (torus m n).IsSub B) (hcov : ∀ σ, A σ ∨ B σ) (σ τ : (torusCP m n).X)
    (h : (torusCP.duality m n).hom.f σ τ ≠ 0) (hτ : ¬B τ.1) : A σ.1 := by
  rw [torusCP.duality, SymDuality.tensor_hom_f, Matrix.mul_apply, Finset.sum_eq_single τ
    (fun κ _ hκ ↦ by simp [koszul, diagonal_apply_ne _ hκ]) (by simp), kronecker_apply] at h
  exact (torus.isCellLocal_duality m n hm).local hA hB hcov _ _
    (left_ne_zero_of_mul (left_ne_zero_of_mul h)) hτ

variable {V : Type*} [CategoryTheory.Category V] [CategoryTheory.Preadditive V]
  {J : HSFormal.Compression.StrictInvolution V}

/-- `W` as an M1 strictly symmetric Poincaré complex of dimension `n + 4`. -/
def torusCP.symPoincare (R : MatRealization J) : HSFormal.LTheory.SymPoincare J (n + 4) :=
  R.symPoincare (torusCP.duality m n)

end TorusCP

end BasedComplex

end HSFormal.Cubical

end

end _Consolidated_001

-- Source: HSFormal.Cubical.GridSeam
section _Consolidated_002

@[expose] public section

/-!
# The seam: the torus grid on `(ℝ/Lℤ)ⁿ` and control labels (cubical module C4)

Review fix 2: boxes lifted to `[-L/2, L/2]ⁿ` violate `face_sub` at the seam, so the geometry of
`Tⁿ = C_m^{⊗n}` lives on `(ℝ/Lℤ)ⁿ` with the sup metric (`torus.geometry`): vertex `k` sits at
`k η`, edge `k` at `(k + 1/2) η` with carrier the image of `[k η, (k+1) η]`, where `η = L/m`
(`mesh`); `face_sub` holds everywhere.

* Radii (`torus.propLE`, `torus.prop_d_le`): the boundary, `φ` and `b` propagate `≤ η/2`, the
  homotopies `≤ η`; this holds for every iterated tensor product of `1`-dimensional duality
  equivalences with these bounds (`HtpyEquiv.PropLE.dualProd`), and for `W = Tⁿ ⊗ CPcell` with
  labels on the torus factor (`torusCP.propLE`).
* Carriers lie in the `η/2`-ball around their centres and every point is within `η/2` of a
  vertex (`torus.dist_center_le_of_mem`, `torus.exists_vertex_near`: the nearest-vertex step of
  `a_h`).
* Propagation is measured only through labels `λ ∘ center`, `λ` continuous on the compact
  `(ℝ/Lℤ)ⁿ` (`PropTendsto.of_uniformContinuous`); with mesh `η_i = L/m_i → 0` this gives the
  controlled sequences `torus.controlledSeq`, `torusCP.controlledSeq` and the controlled duality
  `torusCP.controlledDuality` (`φ`, `b`, `H`, `H'` all controlled).
* The chart label: lift to `[-L/2, L/2)ⁿ ⊆ ℝⁿ` (`liftVec`) and apply a map that is constant on
  `‖v‖ ≥ r`, `r < L/2`; it is continuous across the seam (`continuous_comp_liftVec`).  For the
  fixed data, `f̂ = ∞` on `‖v‖ ≥ 2 < 8` (`L = 16`), so `FixedData.torusLabel` is continuous.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal.Cubical

open Matrix Filter Topology
open scoped Kronecker ENNReal

universe u

/-! ### Labels of iterated tensor products -/

section Labels

variable {E : Type*} [PseudoEMetricSpace E]

theorem edist_cons_le {n : ℕ} (x y : E) (f g : Fin n → E) :
    edist (Fin.cons x f : Fin (n + 1) → E) (Fin.cons y g) ≤ max (edist x y) (edist f g) := by
  refine edist_pi_le_iff.mpr fun i ↦ ?_
  refine Fin.cases ?_ (fun j ↦ ?_) i
  · simp
  · simpa using (edist_le_pi_edist f g j).trans (le_max_right _ _)

theorem prop_kronecker_cons_le {n : ℕ} {l k p q : Type*} (A : Matrix l k ℚ) (B : Matrix p q ℚ)
    (a : k → E) (a' : l → E) (b : q → Fin n → E) (b' : p → Fin n → E) :
    prop (A ⊗ₖ B) (fun x ↦ (Fin.cons (a x.1) (b x.2) : Fin (n + 1) → E))
      (fun x ↦ (Fin.cons (a' x.1) (b' x.2) : Fin (n + 1) → E)) ≤
        max (prop A a a') (prop B b b') := by
  refine prop_le_iff.mpr fun x y h ↦ ?_
  rw [kronecker_apply] at h
  exact (edist_cons_le _ _ _ _).trans (max_le_max (edist_le_prop (left_ne_zero_of_mul h))
    (edist_le_prop (right_ne_zero_of_mul h)))

theorem prop_kronecker_fst_le {l k p q : Type*} (A : Matrix l k ℚ) (B : Matrix p q ℚ)
    (a : k → E) (a' : l → E) :
    prop (A ⊗ₖ B) (fun x : k × q ↦ a x.1) (fun x : l × p ↦ a' x.1) ≤ prop A a a' :=
  prop_le_iff.mpr fun _ _ h ↦ edist_le_prop (left_ne_zero_of_mul (by rwa [kronecker_apply] at h))

theorem prop_fin_zero {k l : Type*} (u : Matrix l k ℚ) (a : k → Fin 0 → E) (b : l → Fin 0 → E) :
    prop u a b = 0 :=
  le_antisymm (prop_le_iff.mpr fun x y _ ↦ by rw [Subsingleton.elim (b x) (a y), edist_self])
    bot_le

theorem prop_diagonal_le {k : Type*} [DecidableEq k] (v : k → ℚ) (a : k → E) {r : ℝ≥0∞} :
    prop (diagonal v) a a ≤ r := by
  rw [prop_diagonal]; exact zero_le

namespace BasedComplex

/-- Labels of an iterated tensor product: the coordinates are the factors' labels. -/
def prodLabel : (n : ℕ) → {C : Fin n → BasedComplex} → (∀ i, (C i).X → E) →
    (prodComplex n C).X → Fin n → E
  | 0, _, _ => fun _ ↦ Fin.elim0
  | n + 1, _, a => fun p ↦ Fin.cons (a 0 p.1) (prodLabel n (fun i ↦ a i.succ) p.2)

omit [PseudoEMetricSpace E] in
theorem Geometry.pi_center : (n : ℕ) → {C : Fin n → BasedComplex} → (g : ∀ i, Geometry (C i) E) →
    (Geometry.pi n g).center = prodLabel n fun i ↦ (g i).center
  | 0, _, _ => rfl
  | n + 1, _, g => by
    funext p
    change (Fin.cons _ ((Geometry.pi n fun i ↦ g i.succ).center p.2) : Fin (n + 1) → E) = _
    rw [Geometry.pi_center n]
    rfl

theorem prop_tensor_d_cons_le {C D : BasedComplex} {n : ℕ} (a : C.X → E) (b : D.X → Fin n → E) :
    prop (C.tensor D).d (fun q ↦ (Fin.cons (a q.1) (b q.2) : Fin (n + 1) → E))
      (fun q ↦ (Fin.cons (a q.1) (b q.2) : Fin (n + 1) → E)) ≤
        max (prop C.d a a) (prop D.d b b) := by
  refine (prop_add_le).trans (max_le ?_ ?_)
  · refine (prop_kronecker_cons_le _ _ _ _ _ _).trans ?_
    rw [prop_one]; simp
  · refine (prop_kronecker_cons_le _ _ _ _ _ _).trans ?_
    rw [sgn, prop_diagonal]; simp

theorem prop_prod_d_le {r : ℝ≥0∞} : (n : ℕ) → {C : Fin n → BasedComplex} → {a : ∀ i, (C i).X → E} →
    (∀ i, prop (C i).d (a i) (a i) ≤ r) →
    prop (prodComplex n C).d (prodLabel n a) (prodLabel n a) ≤ r
  | 0, _, _, _ => by rw [prop_fin_zero]; exact zero_le
  | n + 1, _, _, h => (prop_tensor_d_cons_le _ _).trans
      (max_le (h 0) (prop_prod_d_le n fun i ↦ h i.succ))

/-! ### Propagation bounds for duality equivalences -/

/-- Propagation bounds for a homotopy equivalence: `r` for the maps, `s` for the homotopies. -/
structure HtpyEquiv.PropLE {A B : BasedComplex} (e : HtpyEquiv A B) (a : A.X → E) (b : B.X → E)
    (r s : ℝ≥0∞) : Prop where
  hom : prop e.hom.f a b ≤ r
  inv : prop e.inv.f b a ≤ r
  homInv : prop e.homInv.h a a ≤ s
  invHom : prop e.invHom.h b b ≤ s

variable {C C' D D' : BasedComplex} {N N' M : ℕ} {r s : ℝ≥0∞}

theorem HtpyEquiv.PropLE.castDim {hN : C.DimLE N} {e : HtpyEquiv (C.dual N hN) D} {a : C.X → E}
    {b : D.X → E} (he : e.PropLE a b r s) (h : N = N') (hN' : C.DimLE N') :
    (e.castDim h hN').PropLE a b r s :=
  ⟨by simpa using he.hom, by simpa using he.inv, by simpa using he.homInv,
    by simpa using he.invHom⟩

theorem prop_mul_le_of_le {A B C : Type*} [Fintype B] {u : Matrix B A ℚ} {w : Matrix C B ℚ}
    {a : A → E} {b : B → E} {c : C → E} {r r' t : ℝ≥0∞} (hu : prop u a b ≤ r)
    (hw : prop w b c ≤ r') (h : r + r' ≤ t) : prop (w * u) a c ≤ t :=
  (prop_mul_le w b c u).trans ((add_le_add hu hw).trans h)

theorem HtpyEquiv.PropLE.dualTensor {n : ℕ} {hC : C.DimLE N} {hC' : C'.DimLE M}
    {e : HtpyEquiv (C.dual N hC) D} {e' : HtpyEquiv (C'.dual M hC') D'} {a : C.X → E}
    {b : D.X → E} {a' : C'.X → Fin n → E} {b' : D'.X → Fin n → E} (he : e.PropLE a b r s)
    (he' : e'.PropLE a' b' r s) (hrs : r + r ≤ s) :
    (e.dualTensor e').PropLE (fun q ↦ (Fin.cons (a q.1) (a' q.2) : Fin (n + 1) → E))
      (fun q ↦ (Fin.cons (b q.1) (b' q.2) : Fin (n + 1) → E)) r s := by
  have hb : prop (e'.inv.f * e'.hom.f) a' a' ≤ s := prop_mul_le_of_le he'.hom he'.inv hrs
  have hb' : prop (e'.hom.f * e'.inv.f) b' b' ≤ s := prop_mul_le_of_le he'.inv he'.hom hrs
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [HtpyEquiv.dualTensor_hom_f]
    exact prop_mul_le_of_le (prop_diagonal_le _ _) ((prop_kronecker_cons_le _ _ _ _ _ _).trans
      (max_le he.hom he'.hom)) (by rw [zero_add])
  · rw [HtpyEquiv.dualTensor_inv_f]
    exact prop_mul_le_of_le ((prop_kronecker_cons_le _ _ _ _ _ _).trans (max_le he.inv he'.inv))
      (prop_diagonal_le _ _) (by rw [add_zero])
  · rw [HtpyEquiv.dualTensor_homInv_h]
    refine prop_mul_le_of_le (prop_mul_le_of_le (prop_diagonal_le _ _) (prop_add_le.trans
      (max_le ((prop_kronecker_cons_le _ _ _ _ _ _).trans (max_le he.homInv hb))
        ((prop_kronecker_cons_le _ _ _ _ _ _).trans
          (max_le (prop_diagonal_le _ _) he'.homInv)))) (by rw [zero_add]))
      (prop_diagonal_le _ _) (by rw [add_zero])
  · rw [HtpyEquiv.dualTensor_invHom_h]
    exact prop_add_le.trans (max_le ((prop_kronecker_cons_le _ _ _ _ _ _).trans
      (max_le he.invHom hb')) ((prop_kronecker_cons_le _ _ _ _ _ _).trans
        (max_le (prop_diagonal_le _ _) he'.invHom)))

/-- Labels on the first factor only (e.g. `W = Tⁿ ⊗ CPcell`, control ignores `CP²`). -/
theorem HtpyEquiv.PropLE.dualTensor_fst {hC : C.DimLE N} {hC' : C'.DimLE M}
    {e : HtpyEquiv (C.dual N hC) D} {a : C.X → E} {b : D.X → E} (he : e.PropLE a b r s)
    (e' : HtpyEquiv (C'.dual M hC') D') :
    (e.dualTensor e').PropLE (fun q ↦ a q.1) (fun q ↦ b q.1) r s := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [HtpyEquiv.dualTensor_hom_f]
    exact prop_mul_le_of_le (prop_diagonal_le _ _)
      ((prop_kronecker_fst_le _ _ _ _).trans he.hom) (by rw [zero_add])
  · rw [HtpyEquiv.dualTensor_inv_f]
    exact prop_mul_le_of_le ((prop_kronecker_fst_le _ _ _ _).trans he.inv)
      (prop_diagonal_le _ _) (by rw [add_zero])
  · rw [HtpyEquiv.dualTensor_homInv_h]
    refine prop_mul_le_of_le (prop_mul_le_of_le (prop_diagonal_le _ _) (prop_add_le.trans
      (max_le ((prop_kronecker_fst_le _ _ _ _).trans he.homInv)
        ((prop_kronecker_fst_le _ _ _ _).trans (prop_diagonal_le _ _)))) (by rw [zero_add]))
      (prop_diagonal_le _ _) (by rw [add_zero])
  · rw [HtpyEquiv.dualTensor_invHom_h]
    exact prop_add_le.trans (max_le ((prop_kronecker_fst_le _ _ _ _).trans he.invHom)
      ((prop_kronecker_fst_le _ _ _ _).trans (prop_diagonal_le _ _)))

/-- Radii of iterated tensor products: maps `≤ r`, homotopies `≤ s` if `2r ≤ s`. -/
theorem HtpyEquiv.PropLE.dualProd (hrs : r + r ≤ s) : (n : ℕ) → {C D : Fin n → BasedComplex} →
    {hC : ∀ i, (C i).DimLE 1} → {e : ∀ i, HtpyEquiv ((C i).dual 1 (hC i)) (D i)} →
    {a : ∀ i, (C i).X → E} → {b : ∀ i, (D i).X → E} → (∀ i, (e i).PropLE (a i) (b i) r s) →
    (HtpyEquiv.dualProd n hC e).PropLE (prodLabel n a) (prodLabel n b) r s
  | 0, _, _, _, _, _, _, _ => ⟨by rw [prop_fin_zero]; exact zero_le,
      by rw [prop_fin_zero]; exact zero_le, by rw [prop_fin_zero]; exact zero_le,
      by rw [prop_fin_zero]; exact zero_le⟩
  | n + 1, _, _, _, _, _, _, h =>
    ((h 0).dualTensor (HtpyEquiv.PropLE.dualProd hrs n fun i ↦ h i.succ) hrs).castDim _ _

end BasedComplex

end Labels

/-! ### Controlled sequences through uniformly continuous labels -/

namespace BasedComplex

section Control

variable {X : Type u} [PseudoEMetricSpace X] {Y : Type*} [PseudoEMetricSpace Y]

/-- **Propagation through labels**: if propagation in `Y` tends to `0`, so does propagation of
the labels `λ ∘ a` for uniformly continuous `λ : Y → X`. -/
theorem PropTendsto.of_uniformContinuous {lab : Y → X} (hlab : UniformContinuous lab)
    {C D : ℕ → BasedComplex} {u : ∀ i, Matrix (D i).X (C i).X ℚ} {a : ∀ i, (C i).X → Y}
    {b : ∀ i, (D i).X → Y} (hu : Tendsto (fun i ↦ prop (u i) (a i) (b i)) atTop (𝓝 0)) :
    PropTendsto u (fun i ↦ lab ∘ a i) (fun i ↦ lab ∘ b i) := by
  refine ENNReal.tendsto_nhds_zero.2 fun ε hε ↦ ?_
  obtain ⟨δ, hδ, hlabδ⟩ := EMetric.uniformContinuous_iff.1 hlab ε hε
  filter_upwards [(tendsto_order.1 hu).2 δ hδ] with i hi
  exact prop_le_iff.mpr fun ρ σ h ↦ (hlabδ ((edist_le_prop h).trans_lt hi)).le

theorem PropTendsto.congr_label {C D : ℕ → BasedComplex} {u : ∀ i, Matrix (D i).X (C i).X ℚ}
    {a a' : ∀ i, (C i).X → X} {b b' : ∀ i, (D i).X → X} (h : PropTendsto u a b) (ha : a = a')
    (hb : b = b') : PropTendsto u a' b' := by
  subst ha hb; exact h

/-- Bounds `r i, s i → 0` give a controlled homotopy equivalence through labels. -/
def ControlledSeq.HtpyEquiv.ofPropLE {A B : ControlledSeq X}
    (e : ∀ i, BasedComplex.HtpyEquiv (A.C i) (B.C i)) {lab : Y → X} (hlab : UniformContinuous lab)
    {a : ∀ i, (A.C i).X → Y} {b : ∀ i, (B.C i).X → Y} (ha : ∀ i, A.label i = lab ∘ a i)
    (hb : ∀ i, B.label i = lab ∘ b i) {r s : ℕ → ℝ≥0∞} (hr : Tendsto r atTop (𝓝 0))
    (hs : Tendsto s atTop (𝓝 0)) (he : ∀ i, (e i).PropLE (a i) (b i) (r i) (s i)) :
    ControlledSeq.HtpyEquiv A B :=
  have ha' : A.label = fun i ↦ lab ∘ a i := funext ha
  have hb' : B.label = fun i ↦ lab ∘ b i := funext hb
  { hom := ⟨fun i ↦ (e i).hom, (PropTendsto.of_uniformContinuous hlab
      (tendsto_zero_of_le hr fun i ↦ (he i).hom)).congr_label ha'.symm hb'.symm⟩
    inv := ⟨fun i ↦ (e i).inv, (PropTendsto.of_uniformContinuous hlab
      (tendsto_zero_of_le hr fun i ↦ (he i).inv)).congr_label hb'.symm ha'.symm⟩
    homInv := ⟨fun i ↦ (e i).homInv, (PropTendsto.of_uniformContinuous hlab
      (tendsto_zero_of_le hs fun i ↦ (he i).homInv)).congr_label ha'.symm ha'.symm⟩
    invHom := ⟨fun i ↦ (e i).invHom, (PropTendsto.of_uniformContinuous hlab
      (tendsto_zero_of_le hs fun i ↦ (he i).invHom)).congr_label hb'.symm hb'.symm⟩ }

/-- The `N`-dual of a controlled sequence, with the same labels. -/
@[reducible]
def ControlledSeq.dual (A : ControlledSeq X) (N : ℕ) (hN : ∀ i, (A.C i).DimLE N) :
    ControlledSeq X where
  C i := (A.C i).dual N (hN i)
  label := A.label
  tendsto_d := tendsto_zero_of_le A.tendsto_d fun i ↦ by
    refine (prop_smul_le _).trans (prop_mul_le_of_le (prop_diagonal_le _ _) ?_ (zero_add _).le)
    rw [prop_transpose]

end Control

/-! ### The circle on `ℝ/Lℤ` -/

variable (L : ℝ) [Fact (0 < L)]

/-- The mesh `η = L / m`. -/
def mesh (m : ℕ) : ℝ := L / m

section Circle

variable (m : ℕ) [NeZero m]

theorem mesh_pos : 0 < mesh L m :=
  div_pos Fact.out (Nat.cast_pos.mpr (NeZero.pos m))

omit [Fact (0 < L)] in
theorem mesh_mul : mesh L m * m = L :=
  div_mul_cancel₀ _ (Nat.cast_ne_zero.mpr (NeZero.ne m))

omit [Fact (0 < L)] in
theorem tendsto_mesh {m : ℕ → ℕ} (hm : Tendsto m atTop atTop) :
    Tendsto (fun i ↦ mesh L (m i)) atTop (𝓝 0) :=
  tendsto_const_nhds.div_atTop (tendsto_natCast_atTop_atTop.comp hm)

omit [Fact (0 < L)] in
theorem tendsto_ofReal_mesh {m : ℕ → ℕ} (hm : Tendsto m atTop atTop) :
    Tendsto (fun i ↦ ENNReal.ofReal (mesh L (m i))) atTop (𝓝 0) := by
  simpa using ENNReal.tendsto_ofReal (tendsto_mesh L hm)

/-- Cell centres of `C_m` on `ℝ/Lℤ`: vertex `k ↦ k η`, edge `k ↦ (k + 1/2) η`. -/
def circle.center : (circle m).X → AddCircle L
  | .inl v => ((mesh L m * v : ℝ) : AddCircle L)
  | .inr e => ((mesh L m * (e + 1 / 2) : ℝ) : AddCircle L)

omit [Fact (0 < L)] in
theorem coe_mesh_mul_succ (e : Fin m) :
    ((mesh L m * ((e + 1 : Fin m) : ℕ) : ℝ) : AddCircle L) = ((mesh L m * (e + 1) : ℝ)) := by
  rw [Fin.val_add, Fin.val_one', Nat.add_mod_mod]
  rcases Nat.lt_or_ge ((e : ℕ) + 1) m with h | h
  · rw [Nat.mod_eq_of_lt h]; push_cast; rfl
  · have h' : (e : ℕ) + 1 = m := by have := e.2; omega
    rw [h', Nat.mod_self, show ((e : ℝ) + 1) = m by exact_mod_cast h', mesh_mul]
    simp [AddCircle.coe_period]

omit [Fact (0 < L)] in
theorem dist_coe_le (x y : ℝ) : dist (x : AddCircle L) (y : AddCircle L) ≤ |x - y| := by
  rw [dist_eq_norm, ← AddCircle.coe_sub, ← Real.norm_eq_abs]
  exact QuotientAddGroup.norm_mk_le_norm

/-- Cells that are faces of each other in `C_m`. -/
def circle.Adj : (circle m).X → (circle m).X → Prop
  | .inl v, .inr e => v = e ∨ v = e + 1
  | .inr e, .inl v => v = e ∨ v = e + 1
  | _, _ => False

theorem circle.edist_center_le {σ τ : (circle m).X} (h : circle.Adj m σ τ) :
    edist (circle.center L m σ) (circle.center L m τ) ≤ ENNReal.ofReal (mesh L m / 2) := by
  have hη := (mesh_pos L m).le
  have key : ∀ (v e : Fin m), v = e ∨ v = e + 1 →
      dist (circle.center L m (.inl v)) (circle.center L m (.inr e)) ≤ mesh L m / 2 := by
    rintro v e (rfl | rfl)
    · refine (dist_coe_le L _ _).trans_eq ?_
      rw [show mesh L m * v - mesh L m * (v + 1 / 2) = -(mesh L m / 2) by ring, abs_neg,
        abs_of_nonneg (by linarith)]
    · change dist ((mesh L m * ((e + 1 : Fin m) : ℕ) : ℝ) : AddCircle L) _ ≤ _
      rw [coe_mesh_mul_succ]
      refine (dist_coe_le L _ _).trans_eq ?_
      rw [show mesh L m * (e + 1) - mesh L m * (e + 1 / 2) = mesh L m / 2 by ring,
        abs_of_nonneg (by linarith)]
  rw [edist_dist]
  refine ENNReal.ofReal_le_ofReal ?_
  rcases σ with v | e <;> rcases τ with w | f <;> simp only [circle.Adj] at h
  · exact key v f h
  · rw [dist_comm]; exact key w e h

theorem circle.adj_symm {σ τ : (circle m).X} (h : circle.Adj m σ τ) : circle.Adj m τ σ := by
  rcases σ with v | e <;> rcases τ with w | f <;> exact h

theorem circle.prop_le {u : Matrix (circle m).X (circle m).X ℚ}
    (h : ∀ σ τ, u σ τ ≠ 0 → circle.Adj m σ τ) :
    prop u (circle.center L m) (circle.center L m) ≤ ENNReal.ofReal (mesh L m / 2) :=
  prop_le_iff.mpr fun σ τ hu ↦ circle.edist_center_le L m (h σ τ hu)

theorem circle.adj_of_d {σ τ : (circle m).X} (h : (circle m).d σ τ ≠ 0) : circle.Adj m σ τ := by
  rcases σ with v | e <;> rcases τ with w | f <;> simp at h
  simp only [circle.Adj]
  by_contra h'
  push Not at h'
  exact h (by simp [h'.1, h'.2])

theorem circle.adj_of_cap {σ τ : (circle m).X} (h : (circle.cap m).f σ τ ≠ 0) :
    circle.Adj m σ τ := by
  rw [oneDim.cap_f] at h
  rcases σ with v | e <;> rcases τ with w | f <;> simp at h
  · exact .inl h.1
  · exact .inr h.1

theorem circle.adj_of_duality {σ τ : (circle m).X} (h : (circle.duality m).hom.f σ τ ≠ 0) :
    circle.Adj m σ τ := by
  rw [circle.duality_hom] at h
  simp only [sym, Hom.smul, Hom.add, Matrix.smul_apply, Matrix.add_apply, transpose_f_apply, smul_eq_mul] at h
  by_cases h₁ : (circle.cap m).f σ τ = 0
  · rw [h₁, zero_add] at h
    exact circle.adj_symm m (circle.adj_of_cap m (right_ne_zero_of_mul (right_ne_zero_of_mul h)))
  · exact circle.adj_of_cap m h₁

theorem circle.adj_of_bMat {σ τ : (circle m).X} (h : circle.bMat m σ τ ≠ 0) :
    circle.Adj m σ τ := by
  rcases σ with v | e <;> rcases τ with w | f <;> simp [circle.bMat] at h
  · exact .inr h
  · exact .inl h.symm

omit [Fact (0 < L)] in
theorem circle.prop_flip :
    prop (oneDim.flip (circle.isCycle_z m)).h (circle.center L m) (circle.center L m) = 0 := by
  refine le_antisymm (prop_le_iff.mpr fun σ τ h ↦ ?_) bot_le
  rcases σ with v | e <;> rcases τ with w | f <;> simp [oneDim.flip] at h
  rw [h.1, edist_self]

/-- Radii of the circle duality: `φ`, `b ≤ η/2`; homotopies `-½ b U`, `-½ U b ≤ η/2 ≤ η`. -/
theorem circle.propLE : (circle.duality m).toHtpyEquiv.PropLE (circle.center L m)
    (circle.center L m) (ENNReal.ofReal (mesh L m / 2)) (ENNReal.ofReal (mesh L m)) := by
  have hle : ENNReal.ofReal (mesh L m / 2) ≤ ENNReal.ofReal (mesh L m) :=
    ENNReal.ofReal_le_ofReal (by linarith [mesh_pos L m])
  have hU : prop (-((1 / 2 : ℚ) • (oneDim.flip (circle.isCycle_z m)).h)) (circle.center L m)
      (circle.center L m) ≤ 0 := by
    rw [prop_neg]; exact (prop_smul_le _).trans (circle.prop_flip L m).le
  have hb : prop (circle.bMat m) (circle.center L m) (circle.center L m) ≤
      ENNReal.ofReal (mesh L m / 2) := circle.prop_le L m fun _ _ ↦ circle.adj_of_bMat m
  refine ⟨circle.prop_le L m fun _ _ ↦ circle.adj_of_duality m, hb, ?_, ?_⟩
  · rw [circle.duality_homInv_h]
    exact prop_mul_le_of_le hU hb (by rw [zero_add]; exact hle)
  · rw [circle.duality_invHom_h]
    exact prop_mul_le_of_le hb hU (by rw [add_zero]; exact hle)

/-- The closed carriers: a vertex, or the image of `[k η, (k+1) η]`. -/
def circle.carrier : (circle m).X → Set (AddCircle L)
  | .inl v => {circle.center L m (.inl v)}
  | .inr e => (fun t : ℝ ↦ (t : AddCircle L)) '' Set.Icc (mesh L m * e) (mesh L m * (e + 1))

/-- The geometry of `C_m` on `ℝ/Lℤ`: nested carriers with no seam. -/
def circle.geometry : Geometry (circle m) (AddCircle L) where
  center := circle.center L m
  carrier := circle.carrier L m
  center_mem := by
    have hη := (mesh_pos L m).le
    rintro (v | e)
    · rfl
    · exact ⟨mesh L m * (e + 1 / 2), ⟨by nlinarith, by nlinarith⟩, rfl⟩
  face_sub := by
    have hη := (mesh_pos L m).le
    intro σ τ h
    have h' := circle.adj_of_d m h
    rcases σ with v | e <;> rcases τ with w | f <;> simp only [circle.Adj] at h'
    · rintro x rfl
      rcases h' with rfl | rfl
      · exact ⟨mesh L m * v, ⟨le_rfl, by nlinarith⟩, rfl⟩
      · refine ⟨mesh L m * (f + 1), ⟨by nlinarith, le_rfl⟩, ?_⟩
        exact (coe_mesh_mul_succ L m f).symm
    · simp at h

end Circle

/-! ### The torus on `(ℝ/Lℤ)ⁿ` -/

section Torus

variable (m n : ℕ) [NeZero m]

/-- Cell centres of `Tⁿ` in `(ℝ/Lℤ)ⁿ`. -/
def torus.center : (torus m n).X → Fin n → AddCircle L := prodLabel n fun _ ↦ circle.center L m

/-- The geometry of `Tⁿ` on `(ℝ/Lℤ)ⁿ`: product carriers, `face_sub` everywhere (no seam). -/
def torus.geometry : Geometry (torus m n) (Fin n → AddCircle L) :=
  Geometry.pi n fun _ ↦ circle.geometry L m

theorem torus.geometry_center : (torus.geometry L m n).center = torus.center L m n :=
  Geometry.pi_center n _

/-- The boundary of `Tⁿ` propagates `≤ η/2`. -/
theorem torus.prop_d_le :
    prop (torus m n).d (torus.center L m n) (torus.center L m n) ≤
      ENNReal.ofReal (mesh L m / 2) :=
  prop_prod_d_le n fun _ ↦ circle.prop_le L m fun _ _ ↦ circle.adj_of_d m

theorem ofReal_half_add_half :
    ENNReal.ofReal (mesh L m / 2) + ENNReal.ofReal (mesh L m / 2) ≤ ENNReal.ofReal (mesh L m) := by
  have := (mesh_pos L m).le
  rw [← ENNReal.ofReal_add (by linarith) (by linarith), add_halves]

/-- **Radii of the torus duality** (sup metric on `(ℝ/Lℤ)ⁿ`, `η = L/m`): `φ` and `b` propagate
`≤ η/2`, the homotopies `H`, `H'` `≤ η`. -/
theorem torus.propLE : (torus.duality m n).toHtpyEquiv.PropLE (torus.center L m n)
    (torus.center L m n) (ENNReal.ofReal (mesh L m / 2)) (ENNReal.ofReal (mesh L m)) := by
  rw [torus.duality, SymDuality.prod_toHtpyEquiv]
  exact HtpyEquiv.PropLE.dualProd (ofReal_half_add_half L m) n fun _ ↦ circle.propLE L m

/-- The same radii for `W = Tⁿ ⊗ CPcell`, labelled through the torus factor. -/
theorem torusCP.propLE : (torusCP.duality m n).toHtpyEquiv.PropLE
    (fun q ↦ torus.center L m n q.1) (fun q ↦ torus.center L m n q.1)
    (ENNReal.ofReal (mesh L m / 2)) (ENNReal.ofReal (mesh L m)) :=
  (torus.propLE L m n).dualTensor_fst _

theorem torusCP.prop_d_le :
    prop (torusCP m n).d (fun q ↦ torus.center L m n q.1) (fun q ↦ torus.center L m n q.1) ≤
      ENNReal.ofReal (mesh L m / 2) :=
  prop_add_le.trans (max_le ((prop_kronecker_fst_le _ _ _ _).trans (torus.prop_d_le L m n))
    ((prop_kronecker_fst_le _ _ _ _).trans (prop_diagonal_le _ _)))

/-! ### Carriers and nearest vertices -/

theorem circle.dist_center_le_of_mem {σ : (circle m).X} {x : AddCircle L}
    (hx : x ∈ (circle.geometry L m).carrier σ) : dist x (circle.center L m σ) ≤ mesh L m / 2 := by
  have hη := (mesh_pos L m).le
  rcases σ with v | e
  · rw [hx, dist_self]; linarith
  · obtain ⟨t, ⟨h₁, h₂⟩, rfl⟩ := hx
    refine (dist_coe_le L _ _).trans ?_
    rw [abs_le]; constructor <;> linarith

omit [Fact (0 < L)] in
theorem Geometry.pi_dist_le {E : Type*} [PseudoMetricSpace E] {r : ℝ} (hr : 0 ≤ r) :
    (n : ℕ) → {C : Fin n → BasedComplex} → (g : ∀ i, Geometry (C i) E) →
    (∀ i σ x, x ∈ (g i).carrier σ → dist x ((g i).center σ) ≤ r) →
    ∀ σ x, x ∈ (Geometry.pi n g).carrier σ → dist x ((Geometry.pi n g).center σ) ≤ r
  | 0, _, _, _, σ, x, _ => by
    rw [Subsingleton.elim x ((Geometry.pi 0 _).center σ), dist_self]; exact hr
  | n + 1, _, g, h, σ, x, ⟨hx₀, hx⟩ => by
    refine (dist_pi_le_iff hr).mpr fun i ↦ ?_
    induction i using Fin.cases with
    | zero => exact h 0 _ _ hx₀
    | succ i =>
      exact (dist_le_pi_dist (Fin.tail x) _ i).trans
        (Geometry.pi_dist_le hr n (fun i ↦ g i.succ) (fun i ↦ h i.succ) σ.2 _ hx)

/-- Every carrier of `Tⁿ` lies in the `η/2`-ball (sup metric) around the cell's centre. -/
theorem torus.dist_center_le_of_mem (n : ℕ) {σ : (torus m n).X} {x : Fin n → AddCircle L}
    (hx : x ∈ (torus.geometry L m n).carrier σ) : dist x (torus.center L m n σ) ≤ mesh L m / 2 := by
  rw [← torus.geometry_center]
  exact Geometry.pi_dist_le (by linarith [mesh_pos L m]) n _
    (fun _ _ _ h ↦ circle.dist_center_le_of_mem L m h) σ x hx

/-- The vertex of `Tⁿ` with coordinates `v`. -/
def torus.vertex : (n : ℕ) → (Fin n → Fin m) → (torus m n).X
  | 0, _ => ()
  | n + 1, v => (.inl (v 0), torus.vertex n (Fin.tail v))

omit [Fact (0 < L)] in
theorem torus.deg_vertex : (n : ℕ) → (v : Fin n → Fin m) → (torus m n).deg (torus.vertex m n v) = 0
  | 0, _ => rfl
  | n + 1, v => by
    change 0 + (torus m n).deg (torus.vertex m n (Fin.tail v)) = 0
    rw [torus.deg_vertex n]

omit [Fact (0 < L)] in
theorem torus.center_vertex : (n : ℕ) → (v : Fin n → Fin m) →
    torus.center L m n (torus.vertex m n v) = fun i ↦ circle.center L m (.inl (v i))
  | 0, _ => funext fun i ↦ i.elim0
  | n + 1, v => by
    change (Fin.cons _ (torus.center L m n (torus.vertex m n (Fin.tail v))) :
      Fin (n + 1) → AddCircle L) = _
    rw [torus.center_vertex n]
    exact Fin.cons_self_tail (fun i ↦ circle.center L m (.inl (v i)))

omit [Fact (0 < L)] in
theorem coe_mesh_mul_mod {k : ℕ} (hk : k ≤ m) :
    ((mesh L m * (Fin.ofNat m k : ℕ) : ℝ) : AddCircle L) = ((mesh L m * k : ℝ)) := by
  rw [Fin.val_ofNat]
  rcases hk.lt_or_eq with h | rfl
  · rw [Nat.mod_eq_of_lt h]
  · rw [Nat.mod_self, mesh_mul]; simp [AddCircle.coe_period]

/-- Every point of `ℝ/Lℤ` is within `η/2` of a vertex of `C_m`. -/
theorem circle.exists_near (y : AddCircle L) :
    ∃ v : Fin m, dist y (circle.center L m (.inl v)) ≤ mesh L m / 2 := by
  have hη := mesh_pos L m
  obtain ⟨t, ⟨ht₀, htL⟩, rfl⟩ : ∃ t : ℝ, t ∈ Set.Ico 0 L ∧ (t : AddCircle L) = y :=
    ⟨_, by simpa using (AddCircle.equivIco L 0 y).2, (AddCircle.equivIco L 0).symm_apply_apply y⟩
  set s := t / mesh L m
  have hs : t = s * mesh L m := (div_mul_cancel₀ t hη.ne').symm
  have hs₀ : 0 ≤ s + 1 / 2 := by positivity
  set k := ⌊s + 1 / 2⌋₊
  have hk₁ : (k : ℝ) ≤ s + 1 / 2 := Nat.floor_le hs₀
  have hk₂ : s + 1 / 2 < k + 1 := Nat.lt_floor_add_one _
  have hkm : k ≤ m := by
    have : s < m := by
      rw [show s = t / mesh L m from rfl, div_lt_iff₀ hη, mul_comm, mesh_mul]; exact htL
    exact Nat.lt_succ_iff.mp ((Nat.floor_lt hs₀).mpr (by push_cast; linarith))
  refine ⟨Fin.ofNat m k, ?_⟩
  change dist _ ((mesh L m * (Fin.ofNat m k : ℕ) : ℝ) : AddCircle L) ≤ _
  rw [coe_mesh_mul_mod L m hkm]
  refine (dist_coe_le L _ _).trans ?_
  rw [abs_le, hs]
  constructor <;> nlinarith

/-- **Nearest vertex**: every point of `(ℝ/Lℤ)ⁿ` is within `η/2` of a vertex of `Tⁿ`. -/
theorem torus.exists_vertex_near (n : ℕ) (y : Fin n → AddCircle L) :
    ∃ σ, (torus m n).deg σ = 0 ∧ dist y (torus.center L m n σ) ≤ mesh L m / 2 := by
  choose v hv using fun i ↦ circle.exists_near L m (y i)
  refine ⟨torus.vertex m n v, torus.deg_vertex m n v, ?_⟩
  rw [torus.center_vertex]
  exact (dist_pi_le_iff (by linarith [mesh_pos L m])).mpr hv

end Torus

/-! ### Controlled sequences of tori -/

section Sequences

variable {X : Type u} [PseudoEMetricSpace X] (n : ℕ) (m : ℕ → ℕ) [∀ i, NeZero (m i)]

theorem torus.le_mesh (k : ℕ) [NeZero k] :
    ENNReal.ofReal (mesh L k / 2) ≤ ENNReal.ofReal (mesh L k) :=
  ENNReal.ofReal_le_ofReal (by linarith [mesh_pos L k])

/-- The tori `T^n_{m_i}`, labelled by `λ ∘ center` with `λ` continuous on `(ℝ/Lℤ)ⁿ`. -/
def torus.controlledSeq (hm : Tendsto m atTop atTop) (lab : (Fin n → AddCircle L) → X)
    (hlab : Continuous lab) : ControlledSeq X where
  C i := torus (m i) n
  label i := lab ∘ torus.center L (m i) n
  tendsto_d := .of_uniformContinuous (CompactSpace.uniformContinuous_of_continuous hlab)
    (tendsto_zero_of_le (tendsto_ofReal_mesh L hm) fun i ↦
      (torus.prop_d_le L (m i) n).trans (torus.le_mesh L (m i)))

/-- The chain models `W_i = T^n_{m_i} ⊗ CPcell`, labelled through the torus factor. -/
def torusCP.controlledSeq (hm : Tendsto m atTop atTop) (lab : (Fin n → AddCircle L) → X)
    (hlab : Continuous lab) : ControlledSeq X where
  C i := torusCP (m i) n
  label i := fun q ↦ lab (torus.center L (m i) n q.1)
  tendsto_d := .of_uniformContinuous (lab := lab)
    (CompactSpace.uniformContinuous_of_continuous hlab)
    (a := fun i (q : (torusCP (m i) n).X) ↦ torus.center L (m i) n q.1)
    (b := fun i (q : (torusCP (m i) n).X) ↦ torus.center L (m i) n q.1)
    (tendsto_zero_of_le (tendsto_ofReal_mesh L hm) fun i ↦
      (torusCP.prop_d_le L (m i) n).trans (torus.le_mesh L (m i)))

/-- **The controlled duality of `W_i`**: `φ_i`, `b_i`, `H_i`, `H'_i` are all controlled. -/
def torusCP.controlledDuality (hm : Tendsto m atTop atTop) (lab : (Fin n → AddCircle L) → X)
    (hlab : Continuous lab) :
    ControlledSeq.HtpyEquiv ((torusCP.controlledSeq L n m hm lab hlab).dual (n + 4)
      fun i ↦ torusCP.dimLE (m i) n) (torusCP.controlledSeq L n m hm lab hlab) :=
  ControlledSeq.HtpyEquiv.ofPropLE (fun i ↦ (torusCP.duality (m i) n).toHtpyEquiv)
    (CompactSpace.uniformContinuous_of_continuous hlab)
    (a := fun i (q : (torusCP (m i) n).X) ↦ torus.center L (m i) n q.1)
    (b := fun i (q : (torusCP (m i) n).X) ↦ torus.center L (m i) n q.1) (fun _ ↦ rfl)
    (fun _ ↦ rfl) (tendsto_zero_of_le (tendsto_ofReal_mesh L hm) fun i ↦ torus.le_mesh L (m i))
    (tendsto_ofReal_mesh L hm) fun i ↦ torusCP.propLE L (m i) n

theorem torusCP.controlledDuality_hom (hm : Tendsto m atTop atTop)
    (lab : (Fin n → AddCircle L) → X) (hlab : Continuous lab) (i : ℕ) :
    (torusCP.controlledDuality L n m hm lab hlab).hom.f i = (torusCP.duality (m i) n).hom :=
  rfl

end Sequences

/-! ### Chart labels across the seam -/

section Lift

/-- The lift `ℝ/Lℤ → [-L/2, L/2)`. -/
def liftHalf (x : AddCircle L) : ℝ := (AddCircle.equivIco L (-(L / 2)) x : ℝ)

theorem coe_liftHalf (x : AddCircle L) : ((liftHalf L x : ℝ) : AddCircle L) = x := by
  conv_rhs => rw [← (AddCircle.equivIco L (-(L / 2))).symm_apply_apply x]
  rfl

theorem abs_liftHalf (x : AddCircle L) : |liftHalf L x| = ‖x‖ := by
  have hL : (0 : ℝ) < L := Fact.out
  have h : liftHalf L x ∈ Set.Ico (-(L / 2)) (-(L / 2) + L) := (AddCircle.equivIco L _ x).2
  conv_rhs => rw [← coe_liftHalf L x]
  refine ((AddCircle.norm_coe_eq_abs_iff L hL.ne').mpr ?_).symm
  rw [abs_of_pos hL, abs_le]
  exact ⟨h.1, by linarith [h.2]⟩

variable {n : ℕ}

/-- The lift `(ℝ/Lℤ)ⁿ → [-L/2, L/2)ⁿ ⊆ ℝⁿ` (the chart coordinates; `B(0, 4) ⊆ [-8, 8)ⁿ` for
`L = 16`). -/
def liftVec (x : Fin n → AddCircle L) : EuclideanSpace ℝ (Fin n) :=
  WithLp.toLp 2 fun i ↦ liftHalf L (x i)

/-- **Labels across the seam**: a continuous map on `Sⁿ = OnePoint ℝⁿ` that is constant on
`‖v‖ ≥ r` with `r < L/2` gives a continuous label on `(ℝ/Lℤ)ⁿ` through the lift. -/
theorem continuous_comp_liftVec {Z : Type*} [TopologicalSpace Z]
    {F : OnePoint (EuclideanSpace ℝ (Fin n)) → Z} (hF : Continuous F) {r : ℝ} (hr : r < L / 2)
    (hconst : ∀ v : EuclideanSpace ℝ (Fin n), r ≤ ‖v‖ → F v = F OnePoint.infty) :
    Continuous fun x ↦ F (liftVec L x : EuclideanSpace ℝ (Fin n)) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  by_cases hx : ∀ i, x i ≠ ((-(L / 2) : ℝ) : AddCircle L)
  · have h₁ : ∀ i, ContinuousAt (fun y : Fin n → AddCircle L ↦ liftHalf L (y i)) x := fun i ↦
      (continuous_subtypeVal.continuousAt.comp (AddCircle.continuousAt_equivIco L _ (hx i))).comp
        (f := fun y : Fin n → AddCircle L ↦ y i) (continuous_apply i).continuousAt
    have h : ContinuousAt (liftVec L) x :=
      (PiLp.continuous_toLp 2 _).continuousAt.comp (continuousAt_pi.mpr h₁)
    exact hF.continuousAt.comp (OnePoint.continuous_coe.continuousAt.comp h)
  · push Not at hx
    obtain ⟨i, hi⟩ := hx
    have hL : (0 : ℝ) < L := Fact.out
    have hnorm : ‖x i‖ = L / 2 := by
      rw [hi, (AddCircle.norm_coe_eq_abs_iff L hL.ne').mpr (by
        rw [abs_neg, abs_of_pos hL, abs_of_pos (by linarith)]), abs_neg,
        abs_of_pos (by linarith)]
    have hev : ∀ᶠ y in 𝓝 x, F (liftVec L y : EuclideanSpace ℝ (Fin n)) = F OnePoint.infty := by
      filter_upwards [((continuous_apply i).tendsto x).eventually
        (Metric.ball_mem_nhds (x i) (show 0 < L / 2 - r by linarith))] with y hy
      refine hconst _ ?_
      have h₁ : r < ‖y i‖ := by
        have := norm_sub_norm_le (x i) (y i)
        rw [← dist_eq_norm, dist_comm] at this
        have hy' : dist (y i) (x i) < L / 2 - r := hy
        linarith
      have h₂ : ‖y i‖ ≤ ‖liftVec L y‖ := by
        rw [← abs_liftHalf, ← Real.norm_eq_abs]
        exact PiLp.norm_apply_le (liftVec L y) i
      linarith
    exact (continuousAt_const (y := F OnePoint.infty)).congr (hev.mono fun _ h ↦ h.symm)

end Lift

end BasedComplex

end HSFormal.Cubical

/-! ### The `Sⁿ`-label of the fixed data -/

namespace HSFormal.FixedData

open HSFormal.Cubical HSFormal.Cubical.BasedComplex

instance : Fact (0 < (16 : ℝ)) := ⟨by norm_num⟩

variable {p : ℕ} [Fact p.Prime] {n : ℕ} {M : Type*} [TopologicalSpace M] [AddAction ℤ_[p] M]
  [ContinuousVAdd ℤ_[p] M] [LocallyCompactSpace M] [FirstCountableTopology M] (d : FixedData p n M)

/-- The `Sⁿ`-label of a point of the torus `(ℝ/16ℤ)ⁿ ⊇ [-8, 8)ⁿ ⊇ B(0, 4)`: `f̂` of its lift
(`f̂ = ∞` off `B(0, 2)`, so it is well defined across the seam). -/
def torusLabel (x : Fin n → AddCircle (16 : ℝ)) : RoundSphere n := d.fhat (liftVec 16 x)

theorem continuous_torusLabel : Continuous d.torusLabel :=
  continuous_comp_liftVec 16 d.fhat.continuous (r := 2) (by norm_num) fun v hv ↦ by
    rw [d.fhat_coe, ite_eq_right (not_lt.mpr hv)]; rfl

end HSFormal.FixedData

end
end

end _Consolidated_002

-- Source: HSFormal.Cubical.GridFlag
section _Consolidated_003

@[expose] public section

/-!
# Cuts and face flags of cubical grids (cubical module C4, for C8)

* `coord`: the coordinates of a cell of `prodComplex n C`; a face changes exactly one coordinate
  to a face (`prodComplex_d_ne_zero`), so coordinatewise conditions on subcomplexes define
  subcomplexes (`isSub_coord`, `isSub_coord_forall`, `isSub_coord_exists`).
* **Hyperplane cut of a cube** `I_ℓ^{⊗n}` along `x_i = a`: `cube.Below`, `cube.Above` are
  subcomplexes covering the cube, meeting in the vertex level `x_i = a`.
* **Box cut of the torus** (design §2.5, first cut of §11): `B` = the closed box
  `∏ [a_i, a_i + ℓ_i]`, `A` = the closure of its complement; both are subcomplexes covering `Tⁿ`,
  meeting in `∂B` (`torus.boxCut_inter`).  `B` is the image of `torus.boxEmb`
  (`torus.boxEmb_range_iff`), contracted by `torus.inBoxContraction`.  Pulled back to
  `W = Tⁿ ⊗ CPcell` they satisfy the locality hypotheses of the excision ladder in both
  directions, so the ladder squares commute strictly (`torusCP.boxCut_ladderLeft_comm`,
  `torusCP.boxCut_ladderRight_comm`).
* **Top-face flag** of `Q = I_ℓ^{⊗(n+1)}`: `∂Q = F ∪ R` with `F = cube.Top` (first coordinate at
  the top vertex) and `R = cube.Rest`; `F ∩ R` is the image of `∂I_ℓ^{⊗n}` under the top-face
  embedding `cube.topEmb : I_ℓ^{⊗n} → F` (`cube.rest_topEmb_iff`), so the flag iterates down to
  `n = 0`, where `F` is the single vertex `+a` and `W` becomes `pt ⊗ CPcell`
  (`torusCP.duality_zero_hom_f`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.Cubical

open Matrix
open scoped Kronecker

namespace BasedComplex

variable {C D : BasedComplex}

/-! ### Coordinates -/

/-- The coordinates of a cell of an iterated tensor product. -/
def coord : (n : ℕ) → {C : Fin n → BasedComplex} → (prodComplex n C).X → (i : Fin n) → (C i).X
  | 0, _, _ => fun i ↦ i.elim0
  | n + 1, _, p => Fin.cons p.1 (coord n p.2)

@[simp] theorem coord_zero {n : ℕ} {C : Fin (n + 1) → BasedComplex}
    (p : (prodComplex (n + 1) C).X) : coord (n + 1) p 0 = p.1 := rfl

@[simp] theorem coord_succ {n : ℕ} {C : Fin (n + 1) → BasedComplex}
    (p : (prodComplex (n + 1) C).X) (i : Fin n) : coord (n + 1) p i.succ = coord n p.2 i := rfl

/-- A face of a cell of `⊗ C i` replaces exactly one coordinate by a face. -/
theorem prodComplex_d_ne_zero : (n : ℕ) → {C : Fin n → BasedComplex} →
    {σ τ : (prodComplex n C).X} → (prodComplex n C).d σ τ ≠ 0 →
    ∃ i, (C i).d (coord n σ i) (coord n τ i) ≠ 0 ∧ ∀ j, j ≠ i → coord n σ j = coord n τ j
  | 0, _, _, _, h => (h rfl).elim
  | n + 1, _, ⟨σ, σ'⟩, ⟨τ, τ'⟩, h => by
    rcases tensor_d_ne_zero h with ⟨h₁, rfl⟩ | ⟨rfl, h₂⟩
    · refine ⟨0, h₁, fun j hj ↦ ?_⟩
      obtain ⟨j, rfl⟩ := Fin.exists_succ_eq.mpr hj
      rfl
    · obtain ⟨i, hi, hj⟩ := prodComplex_d_ne_zero n h₂
      refine ⟨i.succ, hi, fun j hj' ↦ ?_⟩
      induction j using Fin.cases with
      | zero => rfl
      | succ j => exact hj j fun h ↦ hj' (h ▸ rfl)

variable {n : ℕ} {C' : Fin n → BasedComplex}

theorem isSub_coord_forall {P : ∀ i, (C' i).X → Prop} (hP : ∀ i, (C' i).IsSub (P i)) :
    (prodComplex n C').IsSub fun σ ↦ ∀ i, P i (coord n σ i) := by
  intro σ τ h hτ i
  obtain ⟨k, hk, hj⟩ := prodComplex_d_ne_zero n h
  by_cases hik : i = k
  · subst hik; exact hP i _ _ hk (hτ i)
  · rw [hj i hik]; exact hτ i

theorem isSub_coord_exists {P : ∀ i, (C' i).X → Prop} (hP : ∀ i, (C' i).IsSub (P i)) :
    (prodComplex n C').IsSub fun σ ↦ ∃ i, P i (coord n σ i) := by
  rintro σ τ h ⟨i, hi⟩
  obtain ⟨k, hk, hj⟩ := prodComplex_d_ne_zero n h
  refine ⟨i, ?_⟩
  by_cases hik : i = k
  · subst hik; exact hP i _ _ hk hi
  · rw [hj i hik]; exact hi

theorem isSub_coord (i : Fin n) {P : (C' i).X → Prop} (hP : (C' i).IsSub P) :
    (prodComplex n C').IsSub fun σ ↦ P (coord n σ i) := by
  intro σ τ h hτ
  obtain ⟨k, hk, hj⟩ := prodComplex_d_ne_zero n h
  by_cases hik : i = k
  · subst hik; exact hP _ _ hk hτ
  · rw [hj i hik]; exact hτ

theorem isSub_snd {B : D.X → Prop} (hB : D.IsSub B) : (C.tensor D).IsSub fun p ↦ B p.2 := by
  rintro ⟨σ, σ'⟩ ⟨τ, τ'⟩ h hτ
  rcases tensor_d_ne_zero h with ⟨-, rfl⟩ | ⟨-, h₂⟩
  · exact hτ
  · exact hB _ _ h₂ hτ

theorem IsSub.or {P Q : C.X → Prop} (hP : C.IsSub P) (hQ : C.IsSub Q) :
    C.IsSub fun σ ↦ P σ ∨ Q σ :=
  fun σ τ h ↦ Or.imp (hP σ τ h) (hQ σ τ h)

/-- A vertex predicate (no faces below vertices) is a subcomplex. -/
theorem isSub_of_deg_zero {P : C.X → Prop} (hP : ∀ σ, P σ → C.deg σ = 0) : C.IsSub P :=
  fun σ τ h hτ ↦ by have := C.d_deg σ τ h; have := hP τ hτ; omega

/-! ### Arcs of the circle and the box cut of the torus -/

section Torus

variable (m : ℕ) [NeZero m]

theorem fin_val_add_one {x : Fin m} :
    ((x + 1 : Fin m) : ℕ) = if (x : ℕ) + 1 < m then (x : ℕ) + 1 else 0 := by
  rw [Fin.val_add, Fin.val_one', Nat.add_mod_mod]
  split_ifs with h
  · exact Nat.mod_eq_of_lt h
  · rw [show (x : ℕ) + 1 = m by have := x.2; omega, Nat.mod_self]

/-- The closed arc `[a, a + ℓ]` of `C_m`: vertices at offset `≤ ℓ`, edges at offset `< ℓ`. -/
def circle.InArc (a : Fin m) (ℓ : ℕ) : (circle m).X → Prop
  | .inl v => ((v - a : Fin m) : ℕ) ≤ ℓ
  | .inr e => ((e - a : Fin m) : ℕ) < ℓ

/-- The cells off the open arc `(a, a + ℓ)`. -/
def circle.OffArc (a : Fin m) (ℓ : ℕ) : (circle m).X → Prop
  | .inl v => ((v - a : Fin m) : ℕ) = 0 ∨ ℓ ≤ ((v - a : Fin m) : ℕ)
  | .inr e => ℓ ≤ ((e - a : Fin m) : ℕ)

theorem circle.face_cases {σ τ : (circle m).X} (h : (circle m).d σ τ ≠ 0) :
    ∃ v e, σ = .inl v ∧ τ = .inr e ∧ (v = e ∨ v = e + 1) := by
  have := circle.adj_of_d m h
  rcases σ with v | e <;> rcases τ with w | f <;> simp only [circle.Adj] at this
  · exact ⟨v, f, rfl, rfl, this⟩
  · simp at h

theorem circle.sub_succ (e a : Fin m) : e + 1 - a = (e - a) + 1 := by abel

theorem circle.isSub_inArc (a : Fin m) {ℓ : ℕ} (hℓ : ℓ < m) :
    (circle m).IsSub (circle.InArc m a ℓ) := by
  intro σ τ h hτ
  obtain ⟨v, e, rfl, rfl, rfl | rfl⟩ := circle.face_cases m h
  · exact le_of_lt hτ
  · change ((e + 1 - a : Fin m) : ℕ) ≤ ℓ
    change ((e - a : Fin m) : ℕ) < ℓ at hτ
    rw [circle.sub_succ, fin_val_add_one, ite_eq_left (by omega)]
    omega

theorem circle.isSub_offArc (a : Fin m) (ℓ : ℕ) : (circle m).IsSub (circle.OffArc m a ℓ) := by
  intro σ τ h hτ
  obtain ⟨v, e, rfl, rfl, rfl | rfl⟩ := circle.face_cases m h
  · exact .inr hτ
  · change ((e + 1 - a : Fin m) : ℕ) = 0 ∨ ℓ ≤ ((e + 1 - a : Fin m) : ℕ)
    change ℓ ≤ ((e - a : Fin m) : ℕ) at hτ
    rw [circle.sub_succ, fin_val_add_one]
    split_ifs
    · exact .inr (by omega)
    · exact .inl rfl

theorem circle.offArc_or_inArc (a : Fin m) (ℓ : ℕ) (σ : (circle m).X) :
    circle.OffArc m a ℓ σ ∨ circle.InArc m a ℓ σ := by
  rcases σ with v | e
  · by_cases h : ((v - a : Fin m) : ℕ) ≤ ℓ
    · exact .inr h
    · exact .inl (.inr (by omega))
  · exact (le_or_gt ℓ _).imp id id

variable (n : ℕ) (a : Fin n → Fin m) (ℓ : Fin n → ℕ)

/-- The closed box `∏ [a_i, a_i + ℓ_i]` of `Tⁿ` (the B-side of the first cut of §11). -/
def torus.InBox (σ : (torus m n).X) : Prop := ∀ i, circle.InArc m (a i) (ℓ i) (coord n σ i)

/-- The closure of the complement of the open box (the A-side). -/
def torus.OffBox (σ : (torus m n).X) : Prop := ∃ i, circle.OffArc m (a i) (ℓ i) (coord n σ i)

theorem torus.isSub_inBox (hℓ : ∀ i, ℓ i < m) : (torus m n).IsSub (torus.InBox m n a ℓ) :=
  isSub_coord_forall fun i ↦ circle.isSub_inArc m (a i) (hℓ i)

theorem torus.isSub_offBox : (torus m n).IsSub (torus.OffBox m n a ℓ) :=
  isSub_coord_exists fun i ↦ circle.isSub_offArc m (a i) (ℓ i)

theorem torus.offBox_or_inBox (σ : (torus m n).X) :
    torus.OffBox m n a ℓ σ ∨ torus.InBox m n a ℓ σ := by
  by_cases h : ∃ i, circle.OffArc m (a i) (ℓ i) (coord n σ i)
  · exact .inl h
  · push Not at h
    exact .inr fun i ↦ (circle.offArc_or_inArc m (a i) (ℓ i) _).resolve_left (h i)

/-- The interface `Σ = A ∩ B = ∂B`: all coordinates in the closed arcs, one at an end vertex. -/
theorem torus.boxCut_inter (σ : (torus m n).X) :
    torus.OffBox m n a ℓ σ ∧ torus.InBox m n a ℓ σ ↔ torus.InBox m n a ℓ σ ∧
      ∃ i v, coord n σ i = .inl v ∧
        (((v - a i : Fin m) : ℕ) = 0 ∨ ((v - a i : Fin m) : ℕ) = ℓ i) := by
  constructor
  · rintro ⟨⟨i, hi⟩, hB⟩
    refine ⟨hB, i, ?_⟩
    have hBi := hB i
    generalize coord n σ i = x at hi hBi ⊢
    rcases x with v | e
    · rcases hi with h | h
      · exact ⟨v, rfl, .inl h⟩
      · exact ⟨v, rfl, .inr (le_antisymm hBi h)⟩
    · exact absurd hi (not_le.mpr hBi)
  · rintro ⟨hB, i, v, hv, h⟩
    refine ⟨⟨i, ?_⟩, hB⟩
    rw [hv]
    exact h.imp id ge_of_eq

/-! ### Boxes are the boxes of `Contraction` -/

theorem CellEmbedding.prod_range_iff : (n : ℕ) → {Y C : Fin n → BasedComplex} →
    (e : ∀ i, CellEmbedding (Y i) (C i)) → (σ : (prodComplex n C).X) →
    (CellEmbedding.prod n e).range σ ↔ ∀ i, (e i).range (coord n σ i)
  | 0, _, _, _, _ => ⟨fun _ i ↦ i.elim0, fun _ ↦ ⟨(), rfl⟩⟩
  | n + 1, _, _, e, ⟨σ, σ'⟩ => by
    constructor
    · rintro ⟨⟨τ, τ'⟩, h⟩ i
      obtain ⟨h₁, h₂⟩ := Prod.mk.inj h
      induction i using Fin.cases with
      | zero => exact ⟨τ, h₁⟩
      | succ i => exact (CellEmbedding.prod_range_iff n (fun i ↦ e i.succ) σ').mp ⟨τ', h₂⟩ i
    · intro h
      obtain ⟨τ, hτ⟩ := h 0
      obtain ⟨τ', hτ'⟩ := (CellEmbedding.prod_range_iff n (fun i ↦ e i.succ) σ').mpr
        fun i ↦ h i.succ
      exact ⟨(τ, τ'), Prod.ext hτ hτ'⟩

theorem circle.arc_range_iff (a : Fin m) (ℓ : ℕ) (h : ℓ < m) (σ : (circle m).X) :
    (circle.arc m a ℓ h).range σ ↔ circle.InArc m a ℓ σ := by
  constructor
  · rintro ⟨τ | τ, rfl⟩
    · change ((a + Fin.castLE _ τ - a : Fin m) : ℕ) ≤ ℓ
      rw [add_sub_cancel_left, Fin.val_castLE]; omega
    · change ((a + Fin.castLE _ τ - a : Fin m) : ℕ) < ℓ
      rw [add_sub_cancel_left, Fin.val_castLE]; exact τ.2
  · rcases σ with v | e
    · intro hv
      refine ⟨.inl ⟨((v - a : Fin m) : ℕ), by change _ ≤ ℓ at hv; omega⟩, ?_⟩
      change Sum.inl (a + Fin.castLE _ _) = Sum.inl v
      rw [show Fin.castLE _ _ = v - a from Fin.ext rfl, add_sub_cancel]
    · intro he
      refine ⟨.inr ⟨((e - a : Fin m) : ℕ), he⟩, ?_⟩
      change Sum.inr (a + Fin.castLE _ _) = Sum.inr e
      rw [show Fin.castLE _ _ = e - a from Fin.ext rfl, add_sub_cancel]

/-- `torus.InBox` is the image of the box embedding `torus.boxEmb` of `Contraction`. -/
theorem torus.boxEmb_range_iff (h : ∀ i, ℓ i < m) (σ : (torus m n).X) :
    (torus.boxEmb m a ℓ h).range σ ↔ torus.InBox m n a ℓ σ :=
  (CellEmbedding.prod_range_iff n _ σ).trans
    (forall_congr' fun i ↦ circle.arc_range_iff m (a i) (ℓ i) (h i) _)

/-- Transport a contraction of a subcomplex along an equivalence of predicates. -/
def SubContraction.congr {P Q : C.X → Prop} (S : SubContraction C P) (h : ∀ σ, P σ ↔ Q σ) :
    SubContraction C Q where
  s := S.s
  deg1 := S.deg1
  supp σ τ hs := ⟨(h σ).mp (S.supp σ τ hs).1, (h τ).mp (S.supp σ τ hs).2⟩
  base := S.base
  base_mem := (h _).mp S.base_mem
  base_deg := S.base_deg
  eq σ τ hτ := S.eq σ τ ((h τ).mpr hτ)

/-- The exact cone contraction of the box `∏ [a_i, a_i + ℓ_i]` of `Tⁿ` (the B-side). -/
def torus.inBoxContraction (h : ∀ i, ℓ i < m) : SubContraction (torus m n) (torus.InBox m n a ℓ) :=
  (torus.boxContraction m a ℓ h).congr (torus.boxEmb_range_iff m n a ℓ h)

/-! ### Ladder compatibility for `W = Tⁿ ⊗ CPcell` -/

/-- The pullback `W_A = A ⊗ CP` of the box cut. -/
abbrev torusCP.WA (σ : (torusCP m n).X) : Prop := torus.OffBox m n a ℓ σ.1

/-- The pullback `W_B = B ⊗ CP` of the box cut. -/
abbrev torusCP.WB (σ : (torusCP m n).X) : Prop := torus.InBox m n a ℓ σ.1

theorem torusCP.isSub_WA : (torusCP m n).IsSub (torusCP.WA m n a ℓ) :=
  isSub_fst (torus.isSub_offBox m n a ℓ)

theorem torusCP.isSub_WB (hℓ : ∀ i, ℓ i < m) : (torusCP m n).IsSub (torusCP.WB m n a ℓ) :=
  isSub_fst (torus.isSub_inBox m n a ℓ hℓ)

variable {m n a ℓ}

/-- Locality of `φ_W` for the box cut, in both directions of the ladder (`m ≥ 2`). -/
theorem torusCP.boxCut_local (hm : 2 ≤ m) (hℓ : ∀ i, ℓ i < m) (σ τ : (torusCP m n).X)
    (h : (torusCP.duality m n).hom.f σ τ ≠ 0) :
    (¬torusCP.WB m n a ℓ τ → torusCP.WA m n a ℓ σ) ∧
      (¬torusCP.WA m n a ℓ τ → torusCP.WB m n a ℓ σ) :=
  ⟨torusCP.local m n hm (torus.isSub_offBox m n a ℓ) (torus.isSub_inBox m n a ℓ hℓ)
      (torus.offBox_or_inBox m n a ℓ) σ τ h,
    torusCP.local m n hm (torus.isSub_inBox m n a ℓ hℓ) (torus.isSub_offBox m n a ℓ)
      (fun σ ↦ (torus.offBox_or_inBox m n a ℓ σ).symm) σ τ h⟩

open Classical in
/-- **Strict excision ladder for the box cut, left square**: `z ∩` on `C^{N-*}(W, W_B)` lands in
`C(W_A)`. -/
theorem torusCP.boxCut_ladderLeft_comm (hm : 2 ≤ m) (hℓ : ∀ i, ℓ i < m) :
    (inclHom (torusCP.isSub_WA m n a ℓ)).comp (ladderLeft (torusCP.dimLE m n)
      (torusCP.duality m n).hom (torusCP.isSub_WA m n a ℓ) (torusCP.isSub_WB m n a ℓ hℓ)
        fun σ τ h ↦ (torusCP.boxCut_local hm hℓ σ τ h).1) =
    (torusCP.duality m n).hom.comp ((projHom (torusCP.isSub_WB m n a ℓ hℓ)).dual (n + 4)
      (torusCP.dimLE m n) ((torusCP.dimLE m n).restrict _ _)) :=
  ladderLeft_comm _ _ _ _ _

open Classical in
/-- **Strict excision ladder for the box cut, right square**: `(z ∩ ξ) mod W_A` depends only on
`ξ | W_B`; the right column is the B-pair map `C^{N-*}(W_B) → C(W_B, Σ)`. -/
theorem torusCP.boxCut_ladderRight_comm (hm : 2 ≤ m) (hℓ : ∀ i, ℓ i < m) :
    (projHom (torusCP.isSub_WA m n a ℓ)).comp (torusCP.duality m n).hom =
    (ladderRight (torusCP.dimLE m n) (torusCP.duality m n).hom (torusCP.isSub_WA m n a ℓ)
      (torusCP.isSub_WB m n a ℓ hℓ) fun σ τ h ↦ (torusCP.boxCut_local hm hℓ σ τ h).1).comp
      ((inclHom (torusCP.isSub_WB m n a ℓ hℓ)).dual (n + 4) ((torusCP.dimLE m n).restrict _ _)
        (torusCP.dimLE m n)) :=
  ladderRight_comm _ _ _ _ _

end Torus

/-! ### The interval: positions, ends and the hyperplane cut of a cube -/

section Cube

variable {ℓ : ℕ}

/-- The left end of a cell of `I_ℓ`. -/
def interval.lo : (interval ℓ).X → ℕ
  | .inl v => v
  | .inr e => e

/-- The right end of a cell of `I_ℓ`. -/
def interval.hi : (interval ℓ).X → ℕ
  | .inl v => v
  | .inr e => e + 1

theorem interval.face_le {σ τ : (interval ℓ).X} (h : (interval ℓ).d σ τ ≠ 0) :
    interval.lo τ ≤ interval.lo σ ∧ interval.hi σ ≤ interval.hi τ := by
  rcases σ with v | e <;> rcases τ with w | f <;> simp at h
  have : v = f.succ ∨ v = f.castSucc := by
    by_contra h'; push Not at h'; exact h (by simp [h'.1, h'.2])
  rcases this with rfl | rfl <;> simp [interval.lo, interval.hi]

theorem interval.isSub_hi_le (a : ℕ) : (interval ℓ).IsSub fun σ ↦ interval.hi σ ≤ a :=
  fun _ _ h hτ ↦ (interval.face_le h).2.trans hτ

theorem interval.isSub_le_lo (a : ℕ) : (interval ℓ).IsSub fun σ ↦ a ≤ interval.lo σ :=
  fun _ _ h hτ ↦ hτ.trans (interval.face_le h).1

variable (ℓ) {n : ℕ}

/-- The half-cube `x_i ≤ a` of `I_ℓ^{⊗n}`. -/
def cube.Below (i : Fin n) (a : ℕ) (σ : (cube ℓ n).X) : Prop := interval.hi (coord n σ i) ≤ a

/-- The half-cube `x_i ≥ a` of `I_ℓ^{⊗n}`. -/
def cube.Above (i : Fin n) (a : ℕ) (σ : (cube ℓ n).X) : Prop := a ≤ interval.lo (coord n σ i)

theorem cube.isSub_below (i : Fin n) (a : ℕ) : (cube ℓ n).IsSub (cube.Below ℓ i a) :=
  isSub_coord (C' := fun _ ↦ interval ℓ) (P := fun x ↦ interval.hi x ≤ a) i
    (interval.isSub_hi_le a)

theorem cube.isSub_above (i : Fin n) (a : ℕ) : (cube ℓ n).IsSub (cube.Above ℓ i a) :=
  isSub_coord (C' := fun _ ↦ interval ℓ) (P := fun x ↦ a ≤ interval.lo x) i
    (interval.isSub_le_lo a)

/-- **Hyperplane cut**: the half-cubes cover the cube. -/
theorem cube.below_or_above (i : Fin n) (a : ℕ) (σ : (cube ℓ n).X) :
    cube.Below ℓ i a σ ∨ cube.Above ℓ i a σ := by
  unfold cube.Below cube.Above
  rcases coord n σ i with v | e <;> simp only [interval.lo, interval.hi] <;> omega

/-- The half-cubes meet in the vertex level `x_i = a`. -/
theorem cube.below_and_above_iff (i : Fin n) (a : ℕ) (σ : (cube ℓ n).X) :
    cube.Below ℓ i a σ ∧ cube.Above ℓ i a σ ↔ ∃ v, coord n σ i = .inl v ∧ (v : ℕ) = a := by
  unfold cube.Below cube.Above
  rcases coord n σ i with v | e
  · simp only [interval.lo, interval.hi, Sum.inl.injEq, exists_eq_left']
    omega
  · simp only [interval.lo, interval.hi, reduceCtorEq, false_and, exists_false, iff_false]
    omega

/-! ### The top-face flag -/

/-- The end vertices `∂I_ℓ = {v₀, v_ℓ}`. -/
def interval.IsVEnd (σ : (interval ℓ).X) : Prop := σ = .inl 0 ∨ σ = .inl (Fin.last ℓ)

theorem interval.isSub_isVEnd : (interval ℓ).IsSub (interval.IsVEnd ℓ) :=
  isSub_of_deg_zero fun σ h ↦ by rcases h with rfl | rfl <;> rfl

/-- The boundary `∂Q` of `Q = I_ℓ^{⊗n}`: some coordinate at an end vertex. -/
def cube.Bdry (σ : (cube ℓ n).X) : Prop := ∃ i, interval.IsVEnd ℓ (coord n σ i)

theorem cube.isSub_bdry : (cube ℓ n).IsSub (cube.Bdry ℓ (n := n)) :=
  isSub_coord_exists fun _ ↦ interval.isSub_isVEnd ℓ

theorem cube.bdry_succ_iff (σ : (cube ℓ (n + 1)).X) :
    cube.Bdry ℓ σ ↔ interval.IsVEnd ℓ σ.1 ∨ cube.Bdry ℓ σ.2 := by
  constructor
  · rintro ⟨i, hi⟩
    induction i using Fin.cases with
    | zero => exact .inl hi
    | succ i => exact .inr ⟨i, hi⟩
  · rintro (h | ⟨i, hi⟩)
    · exact ⟨0, h⟩
    · exact ⟨i.succ, hi⟩

/-- The top face `F = {x_0 = ℓ}` of `I_ℓ^{⊗(n+1)}`. -/
def cube.Top (σ : (cube ℓ (n + 1)).X) : Prop := σ.1 = .inl (Fin.last ℓ)

/-- The rest `R` of `∂Q`: the bottom face `x_0 = 0` and the faces of the other coordinates. -/
def cube.Rest (σ : (cube ℓ (n + 1)).X) : Prop := σ.1 = .inl 0 ∨ cube.Bdry ℓ σ.2

theorem interval.isSub_eq_inl (v : Fin (ℓ + 1)) : (interval ℓ).IsSub fun σ ↦ σ = .inl v :=
  isSub_of_deg_zero fun σ h ↦ by rw [h]; rfl

theorem cube.isSub_top : (cube ℓ (n + 1)).IsSub (cube.Top ℓ (n := n)) :=
  isSub_fst (C := interval ℓ) (D := cube ℓ n) (interval.isSub_eq_inl ℓ (Fin.last ℓ))

theorem cube.isSub_rest : (cube ℓ (n + 1)).IsSub (cube.Rest ℓ (n := n)) :=
  IsSub.or (isSub_fst (C := interval ℓ) (D := cube ℓ n) (interval.isSub_eq_inl ℓ 0))
    (isSub_snd (C := interval ℓ) (D := cube ℓ n) (cube.isSub_bdry ℓ))

/-- `∂Q = F ∪ R`. -/
theorem cube.bdry_iff_top_or_rest (σ : (cube ℓ (n + 1)).X) :
    cube.Bdry ℓ σ ↔ cube.Top ℓ σ ∨ cube.Rest ℓ σ := by
  rw [cube.bdry_succ_iff]
  unfold interval.IsVEnd cube.Top cube.Rest
  tauto

/-- `F ∩ R = ∂F`: the top face with another coordinate at an end vertex (`ℓ ≥ 1`). -/
theorem cube.top_and_rest_iff (hℓ : 1 ≤ ℓ) (σ : (cube ℓ (n + 1)).X) :
    cube.Top ℓ σ ∧ cube.Rest ℓ σ ↔ cube.Top ℓ σ ∧ cube.Bdry ℓ σ.2 := by
  unfold cube.Top cube.Rest
  constructor
  · rintro ⟨h, h' | h'⟩
    · rw [h] at h'
      exact absurd (congrArg Fin.val (Sum.inl_injective h')) (by simp; omega)
    · exact ⟨h, h'⟩
  · rintro ⟨h, h'⟩; exact ⟨h, .inr h'⟩

/-- The top-face embedding `I_ℓ^{⊗n} ≅ F ⊆ I_ℓ^{⊗(n+1)}`, `σ ↦ v_ℓ ⊗ σ`. -/
def cube.topEmb : CellEmbedding (cube ℓ n) (cube ℓ (n + 1)) where
  toFun σ := (.inl (Fin.last ℓ), σ)
  inj _ _ h := (Prod.mk.inj h).2
  deg_eq _ := by simp
  d_eq σ τ := by
    change (interval ℓ).d _ _ * (1 : Matrix _ _ ℚ) σ τ +
      (interval ℓ).sgn (.inl (Fin.last ℓ)) (.inl (Fin.last ℓ)) * (cube ℓ n).d σ τ = _
    simp [sgn]
  closed := by
    rintro ⟨ρ, ρ'⟩ τ h
    rcases tensor_d_ne_zero h with ⟨h₁, rfl⟩ | ⟨rfl, -⟩
    · exact absurd h₁ (by rcases ρ with _ | _ <;> simp)
    · exact ⟨ρ', rfl⟩

theorem cube.top_iff_range (σ : (cube ℓ (n + 1)).X) : cube.Top ℓ σ ↔ (cube.topEmb ℓ).range σ :=
  ⟨fun h ↦ ⟨σ.2, by obtain ⟨σ₁, σ₂⟩ := σ; change σ₁ = _ at h; subst h; rfl⟩,
    by rintro ⟨τ, rfl⟩; rfl⟩

/-- **The flag iterates**: `R ∩ F` pulls back to `∂I_ℓ^{⊗n}` under the top-face embedding, so
`(F, F ∩ R) ≅ (I_ℓ^{⊗n}, ∂I_ℓ^{⊗n})` (`ℓ ≥ 1`). -/
theorem cube.rest_topEmb_iff (hℓ : 1 ≤ ℓ) (σ : (cube ℓ n).X) :
    cube.Rest ℓ ((cube.topEmb ℓ).toFun σ) ↔ cube.Bdry ℓ σ := by
  have h := (cube.top_and_rest_iff ℓ hℓ ((cube.topEmb ℓ).toFun σ))
  exact ⟨fun h' ↦ (h.mp ⟨rfl, h'⟩).2, fun h' ↦ (h.mpr ⟨rfl, h'⟩).2⟩

/-- At the bottom of the flag (`n = 0`), the top face of `∂I_ℓ` is the single vertex `v_ℓ`. -/
theorem cube.top_zero_iff (σ : (cube ℓ 1).X) : cube.Top ℓ σ ↔ σ = (.inl (Fin.last ℓ), ()) := by
  obtain ⟨σ, ⟨⟩⟩ := σ
  exact ⟨fun h ↦ by change σ = _ at h; rw [h], fun h ↦ congrArg Prod.fst h⟩

end Cube

theorem torus.duality_zero_hom_f (m : ℕ) [NeZero m] : (torus.duality m 0).hom.f = 1 := rfl

/-- `W` for `n = 0` is `pt ⊗ CPcell`, with duality `(1 ⊗ φ_CP) Θ`: the end of the flag. -/
theorem torusCP.duality_zero_hom_f (m : ℕ) [NeZero m] :
    (torusCP.duality m 0).hom.f = (1 ⊗ₖ CPcell.φ.f) * koszul (torus m 0) CPcell 4 := by
  rw [torusCP.duality, SymDuality.tensor_hom_f, torus.duality_zero_hom_f]; rfl

end BasedComplex

end HSFormal.Cubical

end

end _Consolidated_003

-- Source: HSFormal.Cubical.Filling
section _Consolidated_004

@[expose] public section

/-!
# Filling: cellular approximations and carrier homotopies on the torus grid (cubical module C5)

Design §2.4 (`blueprint/simplicial-design.md`, row C5) on `Tⁿ_m = C_m^{⊗n}`, located on
`E = (ℝ/Lℤ)ⁿ` with the sup metric (`torus.geometry`), mesh `η = L/m`.

* **Boxes.** `torus.ballBox y R`: the grid box with per-coordinate radii `R k` (in grid units)
  around the nearest vertex `torus.near y` of a point `y`.  Membership and nesting are metric:
  `torus.ballBox_of_dist` (centres within `R k η - η`), `torus.dist_of_ballBox` (centres within
  `R k η + η`), `torus.ballBox_mono` (`dist (y' k) (y k) + R' k η + η ≤ R k η`).  The only
  arithmetic input is the exact vertex distance on `C_m` (`circle.dist_inl`,
  `circle.ball_inl_iff`).  Boxes are contracted by `torus.inBoxContraction`.
* **`a_g`** (`approxHom`): for any map `g : E → E` with `dist x y ≤ η/2 → dist (g x) (g y) + η ≤ s η`,
  the chain map that is the identity on the face-closed set `FixCell g` of cells on whose closed
  carrier `g = id`, sends the other vertices to a nearest vertex of `g (centre)`, and fills every
  other cell in `ballBox (g (centre σ)) (R₀ + deg σ · s)`.  Hence `approxHom_eq_id` (`a_1 = 1`
  exactly when `g = id`), the carrier bound `approxHom_dist`, `approxHom_aug` (`ε a = ε`) and
  `approxHom_mulVec_cycle` (`a z = z` for top cycles when the non-fixed cells and their images
  lie in one proper box: the local proof of (8.4), design F18).
* **Carrier homotopies** (`boxHtpy`): chain maps into `Tⁿ` from any based complex, carried in
  nested boxes with equal vertex augmentations, are homotopic by an exact homotopy carried in
  the same boxes (`carrierHtpy`); used for `B_{g,h}` (8.5) and `U_g` (8.6) in `ChainModel`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

set_option linter.unusedSectionVars false

namespace HSFormal.Cubical

open Matrix

namespace BasedComplex

/-! ### Exact vertex distances on `C_m` -/

section CircleArith

variable (L : ℝ) [Fact (0 < L)] (m : ℕ) [NeZero m]

omit [Fact (0 < L)] in
theorem coe_mesh_sub (a b : Fin m) :
    ((mesh L m * a - mesh L m * b : ℝ) : AddCircle L) =
      ((mesh L m * ((a - b : Fin m) : ℕ) : ℝ)) := by
  have hL : mesh L m * m = L := mesh_mul L m
  rw [Fin.val_sub]
  rcases le_or_gt (b : ℕ) a with h | h
  · rw [show m - (b : ℕ) + a = (a - b : ℕ) + m by omega, Nat.add_mod_right,
      Nat.mod_eq_of_lt (by omega), Nat.cast_sub h]
    ring_nf
  · rw [Nat.mod_eq_of_lt (by omega), Nat.cast_add, Nat.cast_sub (by omega)]
    rw [show mesh L m * ((m : ℝ) - b + a) = (mesh L m * a - mesh L m * b) + L by
      linear_combination hL]
    rw [AddCircle.coe_add_period]

theorem norm_coe_mesh_mul (j : ℕ) (hj : j < m) :
    ‖((mesh L m * j : ℝ) : AddCircle L)‖ = mesh L m * ((min j (m - j) : ℕ) : ℝ) := by
  have hL : mesh L m * m = L := mesh_mul L m
  have hη := mesh_pos L m
  have hL0 : (0 : ℝ) < L := Fact.out
  rcases le_or_gt (2 * j) m with h | h
  · rw [min_eq_left (by omega)]
    have : (2 * j : ℝ) ≤ m := by exact_mod_cast h
    have h1 : |mesh L m * j| ≤ |L| / 2 := by
      rw [abs_of_nonneg (by positivity), abs_of_pos hL0]; nlinarith
    rw [(AddCircle.norm_coe_eq_abs_iff L hL0.ne').mpr h1, abs_of_nonneg (by positivity)]
  · rw [min_eq_right (by omega)]
    have : (m : ℝ) < 2 * j := by exact_mod_cast h
    have hjm : (j : ℝ) < m := by exact_mod_cast hj
    set k : ℝ := ((m - j : ℕ) : ℝ) with hk
    have hk' : k = m - j := by rw [hk, Nat.cast_sub hj.le]
    have e : ((mesh L m * j : ℝ) : AddCircle L) = ((-(mesh L m * k) : ℝ) : AddCircle L) := by
      have : mesh L m * j = -(mesh L m * k) + L := by rw [hk']; linear_combination hL
      rw [this, AddCircle.coe_add_period]
    have hk0 : 0 ≤ k := by positivity
    have h1 : |-(mesh L m * k)| ≤ |L| / 2 := by
      rw [abs_neg, abs_of_nonneg (by positivity), abs_of_pos hL0, hk']; nlinarith
    rw [e, (AddCircle.norm_coe_eq_abs_iff L hL0.ne').mpr h1, abs_neg,
      abs_of_nonneg (by positivity)]

/-- The exact distance of two vertices of `C_m` on `ℝ/Lℤ`. -/
theorem circle.dist_inl (a b : Fin m) :
    dist (circle.center L m (.inl a)) (circle.center L m (.inl b)) =
      mesh L m * ((min ((a - b : Fin m) : ℕ) (m - ((a - b : Fin m) : ℕ)) : ℕ) : ℝ) := by
  simp only [circle.center]
  rw [dist_eq_norm, ← AddCircle.coe_sub, coe_mesh_sub, norm_coe_mesh_mul L m _ (Fin.isLt _)]

/-- The closed arc of radius `R` (grid units) around the vertex `b` of `C_m`. -/
def circle.ball (b : Fin m) (R : ℕ) : (circle m).X → Prop :=
  circle.InArc m (b - Fin.ofNat m R) (2 * R)

/-- **Vertices of an arc**, metrically: `v ∈ [b - R, b + R]` iff `d(v, b) ≤ R η`. -/
theorem circle.ball_inl_iff {b v : Fin m} {R : ℕ} (hR : 2 * R < m) :
    circle.ball m b R (.inl v) ↔
      dist (circle.center L m (.inl v)) (circle.center L m (.inl b)) ≤ R * mesh L m := by
  have hη := mesh_pos L m
  change ((v - (b - Fin.ofNat m R) : Fin m) : ℕ) ≤ 2 * R ↔ _
  rw [show v - (b - Fin.ofNat m R) = (v - b) + Fin.ofNat m R by abel, Fin.val_add,
    Fin.val_ofNat, Nat.mod_eq_of_lt (show R < m by omega), circle.dist_inl, mul_comm (R : ℝ),
    mul_le_mul_iff_right₀ hη, Nat.cast_le]
  have hj := (v - b : Fin m).isLt
  generalize ((v - b : Fin m) : ℕ) = j at hj ⊢
  rcases lt_or_ge (j + R) m with h | h
  · rw [Nat.mod_eq_of_lt h]; omega
  · rw [Nat.mod_eq_sub_mod h, Nat.mod_eq_of_lt (by omega)]; omega

/-- An edge lies in an arc iff both endpoints do. -/
theorem circle.ball_inr_iff {b e : Fin m} {R : ℕ} (hR : 2 * R + 1 < m) :
    circle.ball m b R (.inr e) ↔ circle.ball m b R (.inl e) ∧ circle.ball m b R (.inl (e + 1)) := by
  change ((e - _ : Fin m) : ℕ) < 2 * R ↔ ((e - _ : Fin m) : ℕ) ≤ 2 * R ∧
    ((e + 1 - _ : Fin m) : ℕ) ≤ 2 * R
  rw [circle.sub_succ, fin_val_add_one]
  split_ifs with h <;> omega

theorem circle.dist_inr_inl_le (e : Fin m) :
    dist (circle.center L m (.inr e)) (circle.center L m (.inl e)) ≤ mesh L m / 2 := by
  have := circle.edist_center_le L m (σ := .inr e) (τ := .inl e) (.inl rfl)
  rwa [edist_dist, ENNReal.ofReal_le_ofReal_iff (by linarith [mesh_pos L m])] at this

theorem circle.dist_inr_inl_succ_le (e : Fin m) :
    dist (circle.center L m (.inr e)) (circle.center L m (.inl (e + 1))) ≤ mesh L m / 2 := by
  have := circle.edist_center_le L m (σ := .inr e) (τ := .inl (e + 1)) (.inr rfl)
  rwa [edist_dist, ENNReal.ofReal_le_ofReal_iff (by linarith [mesh_pos L m])] at this

/-- Membership from the centre distance. -/
theorem circle.ball_of_dist {b : Fin m} {R : ℕ} (hR : 2 * R + 1 < m) {σ : (circle m).X}
    (h : dist (circle.center L m σ) (circle.center L m (.inl b)) + mesh L m / 2 ≤ R * mesh L m) :
    circle.ball m b R σ := by
  have hη := mesh_pos L m
  rcases σ with v | e
  · exact (circle.ball_inl_iff L m (by omega)).mpr (by linarith)
  · refine (circle.ball_inr_iff m hR).mpr ⟨(circle.ball_inl_iff L m (by omega)).mpr ?_,
      (circle.ball_inl_iff L m (by omega)).mpr ?_⟩
    · have := dist_triangle (circle.center L m (.inl e)) (circle.center L m (.inr e))
        (circle.center L m (.inl b))
      linarith [circle.dist_inr_inl_le L m e, dist_comm (circle.center L m (.inl e))
        (circle.center L m (.inr e))]
    · have := dist_triangle (circle.center L m (.inl (e + 1))) (circle.center L m (.inr e))
        (circle.center L m (.inl b))
      linarith [circle.dist_inr_inl_succ_le L m e, dist_comm (circle.center L m (.inl (e + 1)))
        (circle.center L m (.inr e))]

/-- The centre distance of a cell of an arc. -/
theorem circle.dist_of_ball {b : Fin m} {R : ℕ} (hR : 2 * R + 1 < m) {σ : (circle m).X}
    (h : circle.ball m b R σ) :
    dist (circle.center L m σ) (circle.center L m (.inl b)) ≤ R * mesh L m + mesh L m / 2 := by
  have hη := mesh_pos L m
  rcases σ with v | e
  · linarith [(circle.ball_inl_iff L m (by omega)).mp h]
  · have h₁ := (circle.ball_inl_iff L m (by omega)).mp ((circle.ball_inr_iff m hR).mp h).1
    linarith [dist_triangle (circle.center L m (.inr e)) (circle.center L m (.inl e))
      (circle.center L m (.inl b)), circle.dist_inr_inl_le L m e]

/-- **Nesting of arcs.** -/
theorem circle.ball_mono {b b' : Fin m} {R R' : ℕ} (hR : 2 * R + 1 < m) (hRR : R' ≤ R)
    (h : dist (circle.center L m (.inl b')) (circle.center L m (.inl b)) + R' * mesh L m ≤
      R * mesh L m) {σ : (circle m).X} (hσ : circle.ball m b' R' σ) : circle.ball m b R σ := by
  have key : ∀ v, circle.ball m b' R' (.inl v) → circle.ball m b R (.inl v) := fun v hv ↦ by
    rw [circle.ball_inl_iff L m (by omega)] at hv ⊢
    linarith [dist_triangle (circle.center L m (.inl v)) (circle.center L m (.inl b'))
      (circle.center L m (.inl b))]
  rcases σ with v | e
  · exact key v hσ
  · rw [circle.ball_inr_iff m (by omega)] at hσ ⊢
    exact ⟨key _ hσ.1, key _ hσ.2⟩

end CircleArith

/-! ### Boxes of the torus around points -/

section TorusBox

variable (L : ℝ) [Fact (0 < L)] (m n : ℕ) [NeZero m]

omit [Fact (0 < L)] [NeZero m] in
theorem prodLabel_apply {E : Type*} : (n : ℕ) → {C : Fin n → BasedComplex} →
    (a : ∀ i, (C i).X → E) → (σ : (prodComplex n C).X) → (k : Fin n) →
    prodLabel n a σ k = a k (coord n σ k)
  | 0, _, _, _, k => k.elim0
  | n + 1, _, a, σ, k => by
    induction k using Fin.cases with
    | zero => rfl
    | succ k => exact prodLabel_apply n (fun i ↦ a i.succ) σ.2 k

omit [Fact (0 < L)] in
theorem torus.center_apply (σ : (torus m n).X) (k : Fin n) :
    torus.center L m n σ k = circle.center L m (coord n σ k) :=
  prodLabel_apply n _ σ k

/-- A nearest vertex (coordinatewise) of a point of `(ℝ/Lℤ)ⁿ`. -/
def torus.near (y : Fin n → AddCircle L) : Fin n → Fin m :=
  fun k ↦ Classical.choose (circle.exists_near L m (y k))

theorem torus.dist_near (y : Fin n → AddCircle L) (k : Fin n) :
    dist (y k) (circle.center L m (.inl (torus.near L m n y k))) ≤ mesh L m / 2 :=
  Classical.choose_spec (circle.exists_near L m (y k))

/-- The grid box with per-coordinate radii `R k` around the nearest vertex of `y`. -/
def torus.ballBox (y : Fin n → AddCircle L) (R : Fin n → ℕ) : (torus m n).X → Prop :=
  torus.InBox m n (fun k ↦ torus.near L m n y k - Fin.ofNat m (R k)) (fun k ↦ 2 * R k)

theorem torus.ballBox_iff (y : Fin n → AddCircle L) (R : Fin n → ℕ) (σ : (torus m n).X) :
    torus.ballBox L m n y R σ ↔ ∀ k, circle.ball m (torus.near L m n y k) (R k) (coord n σ k) :=
  Iff.rfl

/-- The exact cone contraction of a ball box. -/
def torus.ballBoxContraction (y : Fin n → AddCircle L) (R : Fin n → ℕ)
    (hR : ∀ k, 2 * R k + 1 < m) : SubContraction (torus m n) (torus.ballBox L m n y R) :=
  torus.inBoxContraction m n _ _ fun k ↦ by have := hR k; omega

variable {L m n}

theorem torus.ballBox_of_dist {y : Fin n → AddCircle L} {R : Fin n → ℕ}
    (hR : ∀ k, 2 * R k + 1 < m) {σ : (torus m n).X}
    (h : ∀ k, dist (torus.center L m n σ k) (y k) + mesh L m ≤ R k * mesh L m) :
    torus.ballBox L m n y R σ := fun k ↦ by
  refine circle.ball_of_dist L m (hR k) ?_
  rw [← torus.center_apply]
  linarith [h k, dist_triangle (torus.center L m n σ k) (y k)
    (circle.center L m (.inl (torus.near L m n y k))), torus.dist_near L m n y k]

theorem torus.dist_of_ballBox {y : Fin n → AddCircle L} {R : Fin n → ℕ}
    (hR : ∀ k, 2 * R k + 1 < m) {σ : (torus m n).X} (h : torus.ballBox L m n y R σ) (k : Fin n) :
    dist (torus.center L m n σ k) (y k) ≤ R k * mesh L m + mesh L m := by
  have h₁ := circle.dist_of_ball L m (hR k) (h k)
  rw [← torus.center_apply] at h₁
  have h₂ := torus.dist_near L m n y k
  rw [dist_comm] at h₂
  linarith [dist_triangle (torus.center L m n σ k)
    (circle.center L m (.inl (torus.near L m n y k))) (y k)]

/-- **Nesting of ball boxes.** -/
theorem torus.ballBox_mono {y y' : Fin n → AddCircle L} {R R' : Fin n → ℕ}
    (hR : ∀ k, 2 * R k + 1 < m) (hRR : ∀ k, R' k ≤ R k)
    (h : ∀ k, dist (y' k) (y k) + R' k * mesh L m + mesh L m ≤ R k * mesh L m)
    {σ : (torus m n).X} (hσ : torus.ballBox L m n y' R' σ) : torus.ballBox L m n y R σ :=
  fun k ↦ circle.ball_mono L m (hR k) (hRR k) (by
    have h₁ := torus.dist_near L m n y k
    have h₂ := torus.dist_near L m n y' k
    rw [dist_comm] at h₂
    linarith [h k, dist_triangle (circle.center L m (.inl (torus.near L m n y' k))) (y' k)
      (circle.center L m (.inl (torus.near L m n y k))),
      dist_triangle (y' k) (y k) (circle.center L m (.inl (torus.near L m n y k)))]) (hσ k)

end TorusBox

end BasedComplex

end HSFormal.Cubical

namespace HSFormal.Cubical

open Matrix

namespace BasedComplex

/-! ### `a_g`: cellular approximation of a map of `(ℝ/Lℤ)ⁿ` -/

section Approx

variable {L : ℝ} [Fact (0 < L)] {m n : ℕ} [NeZero m]

theorem torus.dist_center_le_of_d {σ τ : (torus m n).X} (h : (torus m n).d τ σ ≠ 0) :
    dist (torus.center L m n τ) (torus.center L m n σ) ≤ mesh L m / 2 := by
  have := (edist_le_prop h).trans (torus.prop_d_le L m n)
  rwa [edist_dist, ENNReal.ofReal_le_ofReal_iff (by linarith [mesh_pos L m])] at this

theorem torus.isAugmented : (torus m n).IsAugmented :=
  IsAugmented.prod n fun _ ↦ isAugmented_oneDim _ _ _ _

theorem torus.center_mem (σ : (torus m n).X) :
    torus.center L m n σ ∈ (torus.geometry L m n).carrier σ := by
  rw [← torus.geometry_center]; exact (torus.geometry L m n).center_mem σ

/-- Cells on whose closed carrier `g` is the identity (`E_h` of design §2.4); face-closed. -/
def FixCell (g : (Fin n → AddCircle L) → Fin n → AddCircle L) (σ : (torus m n).X) : Prop :=
  ∀ x ∈ (torus.geometry L m n).carrier σ, g x = x

theorem FixCell.of_face {g : (Fin n → AddCircle L) → Fin n → AddCircle L} {σ τ : (torus m n).X}
    (h : (torus m n).d τ σ ≠ 0) (hσ : FixCell g σ) : FixCell g τ :=
  fun x hx ↦ hσ x ((torus.geometry L m n).face_sub τ σ h hx)

variable (L m n) in
/-- Parameters of `a_g`: the base radius `R₀ ≥ 2` and the radius step `s` per degree, with the
nesting condition `dist x y ≤ η/2 → dist (g x) (g y) + η ≤ s η` and properness of the boxes. -/
structure ApproxParams (g : (Fin n → AddCircle L) → Fin n → AddCircle L) where
  R₀ : ℕ
  s : ℕ
  two_le : 2 ≤ R₀
  hs : ∀ x y, dist x y ≤ mesh L m / 2 → dist (g x) (g y) + mesh L m ≤ s * mesh L m
  hm : 2 * (R₀ + n * s) + 1 < m

/-- The vertex nearest to `y`. -/
def torus.nearVertex (y : Fin n → AddCircle L) : (torus m n).X := torus.vertex m n (torus.near L m n y)

theorem torus.deg_nearVertex (y : Fin n → AddCircle L) : (torus m n).deg (torus.nearVertex y) = 0 :=
  torus.deg_vertex m n _

open scoped Classical in
/-- The prescribed columns of `a_g`: identity on `FixCell g`, nearest vertices of `g` elsewhere. -/
def approxPre (g : (Fin n → AddCircle L) → Fin n → AddCircle L) :
    Matrix (torus m n).X (torus m n).X ℚ := fun ρ σ ↦
  if FixCell g σ then (if ρ = σ then 1 else 0)
  else (if ρ = torus.nearVertex (g (torus.center L m n σ)) then 1 else 0)

/-- The prescribed set of `a_g`: `FixCell g` and all vertices. -/
def ApproxFixed (g : (Fin n → AddCircle L) → Fin n → AddCircle L) (σ : (torus m n).X) : Prop :=
  FixCell g σ ∨ (torus m n).deg σ = 0

theorem approxPre_of_fix {g : (Fin n → AddCircle L) → Fin n → AddCircle L} {σ : (torus m n).X}
    (hf : FixCell g σ) (ρ : (torus m n).X) : approxPre g ρ σ = if ρ = σ then 1 else 0 := by
  simp [approxPre, hf]

theorem approxPre_of_not_fix {g : (Fin n → AddCircle L) → Fin n → AddCircle L}
    {σ : (torus m n).X} (hf : ¬FixCell g σ) (ρ : (torus m n).X) :
    approxPre g ρ σ = if ρ = torus.nearVertex (g (torus.center L m n σ)) then 1 else 0 := by
  simp [approxPre, hf]

theorem approxPre_col_vertex {g : (Fin n → AddCircle L) → Fin n → AddCircle L}
    {σ : (torus m n).X} (h0 : (torus m n).deg σ = 0) :
    ∃ v, (torus m n).deg v = 0 ∧ ∀ ρ, approxPre g ρ σ = if ρ = v then 1 else 0 := by
  by_cases hf : FixCell g σ
  · exact ⟨σ, h0, approxPre_of_fix hf⟩
  · exact ⟨_, torus.deg_nearVertex _, approxPre_of_not_fix hf⟩

theorem sum_aug_single {v : (torus m n).X} (hv : (torus m n).deg v = 0) :
    ∑ ρ, (torus m n).aug ρ * (if ρ = v then (1 : ℚ) else 0) = 1 := by
  rw [Finset.sum_eq_single v (fun κ _ hκ ↦ by simp [hκ]) (by simp)]
  simp [aug, hv]

namespace ApproxParams

variable {g : (Fin n → AddCircle L) → Fin n → AddCircle L} (P : ApproxParams L m n g)

/-- The radius of the box of a cell of degree `r`: `R₀ + r s`. -/
def rad (σ : (torus m n).X) : Fin n → ℕ := fun _ ↦ P.R₀ + (torus m n).deg σ * P.s

omit [Fact (0 < L)] in
theorem rad_le (σ : (torus m n).X) (k : Fin n) : P.rad σ k ≤ P.R₀ + n * P.s := by
  have := torus.dimLE m n σ
  simp only [rad]
  gcongr

omit [Fact (0 < L)] in
theorem rad_lt (σ : (torus m n).X) (k : Fin n) : 2 * P.rad σ k + 1 < m := by
  have := P.rad_le σ k; have := P.hm; omega

omit [Fact (0 < L)] in
theorem two_le_rad (σ : (torus m n).X) (k : Fin n) : (2 : ℝ) ≤ P.rad σ k := by
  have : 2 ≤ P.rad σ k := le_trans P.two_le (Nat.le_add_right _ _)
  exact_mod_cast this

/-- The box of `σ`: around `g (centre σ)`. -/
def box (σ : (torus m n).X) : (torus m n).X → Prop :=
  torus.ballBox L m n (g (torus.center L m n σ)) (P.rad σ)

theorem box_nest (τ σ : (torus m n).X) (h : (torus m n).d τ σ ≠ 0) (ρ : (torus m n).X)
    (hρ : P.box τ ρ) : P.box σ ρ := by
  have hdeg := (torus m n).d_deg τ σ h
  have hd := P.hs _ _ (torus.dist_center_le_of_d (L := L) h)
  have hRR : ∀ k, P.rad τ k ≤ P.rad σ k := fun k ↦ by
    simp only [rad, hdeg]
    exact Nat.add_le_add_left (Nat.mul_le_mul_right _ (Nat.le_succ _)) _
  refine torus.ballBox_mono (P.rad_lt σ) hRR (fun k ↦ ?_) hρ
  have := dist_le_pi_dist (g (torus.center L m n τ)) (g (torus.center L m n σ)) k
  simp only [rad, hdeg]
  push_cast
  nlinarith

theorem pre_supp (ρ σ : (torus m n).X) (h : approxPre g ρ σ ≠ 0) : P.box σ ρ := by
  have hη := mesh_pos L m
  have hrad : ∀ k, (2 : ℝ) * mesh L m ≤ P.rad σ k * mesh L m := fun k ↦
    mul_le_mul_of_nonneg_right (P.two_le_rad σ k) hη.le
  by_cases hf : FixCell g σ
  · rw [approxPre_of_fix hf] at h
    obtain rfl : ρ = σ := by by_contra h'; simp [h'] at h
    refine torus.ballBox_of_dist (P.rad_lt ρ) fun k ↦ ?_
    rw [hf _ (torus.center_mem ρ), dist_self]
    linarith [hrad k]
  · rw [approxPre_of_not_fix hf] at h
    obtain rfl : ρ = torus.nearVertex (g (torus.center L m n σ)) := by
      by_contra h'; simp [h'] at h
    refine torus.ballBox_of_dist (P.rad_lt σ) fun k ↦ ?_
    rw [torus.nearVertex, torus.center_vertex, dist_comm]
    linarith [hrad k, torus.dist_near L m n (g (torus.center L m n σ)) k]

theorem pre_comm (ρ σ : (torus m n).X) (hσ : ApproxFixed g σ) :
    ((torus m n).d * approxPre (m := m) g) ρ σ = (approxPre (m := m) g * (torus m n).d) ρ σ := by
  by_cases hf : FixCell g σ
  · have e₁ : ((torus m n).d * approxPre (m := m) g) ρ σ = (torus m n).d ρ σ := by
      rw [Matrix.mul_apply, Finset.sum_eq_single σ (fun κ _ hκ ↦ by simp [approxPre_of_fix hf, hκ])
        (by simp)]
      simp [approxPre_of_fix hf]
    have e₂ : (approxPre (m := m) g * (torus m n).d) ρ σ = (torus m n).d ρ σ := by
      rw [Matrix.mul_apply, Finset.sum_eq_single ρ (fun τ _ hτ ↦ by
        by_cases h : (torus m n).d τ σ = 0
        · simp [h]
        · simp [approxPre_of_fix (FixCell.of_face h hf), Ne.symm hτ]) (by simp)]
      by_cases h : (torus m n).d ρ σ = 0
      · simp [h]
      · simp [approxPre_of_fix (FixCell.of_face h hf)]
    rw [e₁, e₂]
  · have h0 : (torus m n).deg σ = 0 := hσ.resolve_left hf
    set v := torus.nearVertex (L := L) (m := m) (g (torus.center L m n σ))
    have e₁ : ((torus m n).d * approxPre (m := m) g) ρ σ = (torus m n).d ρ v := by
      rw [Matrix.mul_apply, Finset.sum_eq_single v (fun κ _ hκ ↦ by simp [approxPre_of_not_fix hf, hκ, v])
        (by simp)]
      simp [approxPre_of_not_fix hf, v]
    have e₂ : (approxPre (m := m) g * (torus m n).d) ρ σ = 0 :=
      Finset.sum_eq_zero fun τ _ ↦ by
        by_cases h : (torus m n).d τ σ = 0
        · simp [h]
        · have := (torus m n).d_deg τ σ h; omega
    rw [e₁, e₂]
    by_contra h
    have := (torus m n).d_deg ρ v h
    rw [torus.deg_nearVertex] at this
    omega

open scoped Classical in
/-- **The cellular approximation `a_g`** (design §2.4): identity on `FixCell g`, nearest
vertices of `g` on the other vertices, and filled in the box `ballBox (g (centre σ)) (R₀ + rs)`
on every other cell. -/
def hom : Hom (torus m n) (torus m n) :=
  carrierHom (fun σ ↦ torus.ballBoxContraction L m n _ _ (P.rad_lt σ)) (ApproxFixed g)
    (approxPre g) (fun τ σ h ρ hρ ↦ P.box_nest τ σ h ρ hρ)
    (fun τ σ h hσ ↦ hσ.elim (fun hf ↦ .inl (FixCell.of_face h hf)) fun h0 ↦ by
      have := (torus m n).d_deg τ σ h; omega)
    (fun σ h ↦ .inr h)
    (fun ρ σ hσ h ↦ by
      by_cases hf : FixCell g σ
      · rw [approxPre_of_fix hf] at h
        obtain rfl : ρ = σ := by by_contra h'; simp [h'] at h
        rfl
      · rw [approxPre_of_not_fix hf] at h
        obtain rfl : ρ = torus.nearVertex (g (torus.center L m n σ)) := by
          by_contra h'; simp [h'] at h
        rw [torus.deg_nearVertex, hσ.resolve_left hf])
    (fun ρ σ _ h ↦ P.pre_supp ρ σ h) (fun ρ σ hσ ↦ pre_comm ρ σ hσ)
    (fun σ hσ ↦ by
      obtain ⟨v, hv, hcol⟩ := approxPre_col_vertex (g := g) (L := L) hσ
      simp_rw [hcol]
      exact sum_aug_single hv)
    torus.isAugmented

theorem hom_supp {ρ σ : (torus m n).X} (h : P.hom.f ρ σ ≠ 0) : P.box σ ρ := by
  classical
  exact carrierHom_supp _ _ _ _ _ _ _ _ _ _ _ h

theorem hom_of_fixed {σ : (torus m n).X} (hσ : ApproxFixed g σ) (ρ : (torus m n).X) :
    P.hom.f ρ σ = approxPre g ρ σ := by
  classical
  rw [hom]
  exact carrierHom_f_of_fixed _ _ _ _ _ _ _ _ _ _ _ hσ ρ

theorem hom_of_fix {σ : (torus m n).X} (hσ : FixCell g σ) (ρ : (torus m n).X) :
    P.hom.f ρ σ = if ρ = σ then 1 else 0 := by
  rw [P.hom_of_fixed (.inl hσ), approxPre_of_fix hσ]

/-- **Carrier bound** `μ`: every cell of `a_g σ` has centre within `(R₀ + n s + 1) η` of
`g (centre σ)` (sup metric). -/
theorem hom_dist {ρ σ : (torus m n).X} (h : P.hom.f ρ σ ≠ 0) :
    dist (torus.center L m n ρ) (g (torus.center L m n σ)) ≤
      (P.R₀ + n * P.s + 1 : ℕ) * mesh L m := by
  have hη := mesh_pos L m
  refine (dist_pi_le_iff (by positivity)).mpr fun k ↦ ?_
  refine (torus.dist_of_ballBox (P.rad_lt σ) (P.hom_supp h) k).trans ?_
  have : (P.rad σ k : ℝ) ≤ (P.R₀ + n * P.s : ℕ) := by exact_mod_cast P.rad_le σ k
  push_cast at this ⊢
  nlinarith

/-- **`a_1 = 1` exactly**: the approximation of the identity is the identity. -/
theorem hom_eq_id (hg : ∀ x, g x = x) : P.hom = Hom.id (torus m n) :=
  Hom.ext <| by
    ext ρ σ
    rw [P.hom_of_fix (fun x _ ↦ hg x)]
    simp [Hom.id, Matrix.one_apply]

/-- `ε ∘ a_g = ε`. -/
theorem hom_aug (σ : (torus m n).X) :
    ∑ ρ, (torus m n).aug ρ * P.hom.f ρ σ = (torus m n).aug σ := by
  by_cases h0 : (torus m n).deg σ = 0
  · simp_rw [P.hom_of_fixed (.inr h0)]
    obtain ⟨v, hv, hcol⟩ := approxPre_col_vertex (g := g) (L := L) h0
    simp_rw [hcol]
    rw [sum_aug_single hv]
    simp [aug, h0]
  · rw [show (torus m n).aug σ = 0 by simp [aug, h0]]
    refine Finset.sum_eq_zero fun ρ _ ↦ ?_
    by_cases h : P.hom.f ρ σ = 0
    · simp [h]
    · have := P.hom.deg0 ρ σ h
      simp [aug, show (torus m n).deg ρ ≠ 0 by omega]

/-- **`a_g z = z`** (8.4), the local proof of design F18: if every cell off `FixCell g`, and
each of its images, lies in one contractible subcomplex `Q`, then `a_g` fixes every top cycle `z`
(`a_g z - z` is an `n`-cycle in `Q`; it bounds there, but `Tⁿ` has no `(n+1)`-cells). -/
theorem hom_mulVec_cycle {z : (torus m n).X → ℚ} (hz : IsCycle (torus m n) n z)
    {Q : (torus m n).X → Prop} (SQ : SubContraction (torus m n) Q)
    (hQ : ∀ σ, ¬FixCell g σ → Q σ ∧ ∀ ρ, P.hom.f ρ σ ≠ 0 → Q ρ) : P.hom.f *ᵥ z = z := by
  set γ : (torus m n).X → ℚ := P.hom.f *ᵥ z - z with hγ
  have hγ' : ∀ ρ, γ ρ = ∑ σ, (P.hom.f - 1) ρ σ * z σ := fun ρ ↦ by
    simp only [hγ, Pi.sub_apply, mulVec, dotProduct, Matrix.sub_apply, sub_mul, Finset.sum_sub_distrib,
      Matrix.one_apply, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ, ite_true]
  have hsupp : ∀ ρ, γ ρ ≠ 0 → Q ρ := fun ρ h ↦ by
    rw [hγ'] at h
    obtain ⟨σ, -, hσ⟩ := Finset.exists_ne_zero_of_sum_ne_zero h
    have h₁ := left_ne_zero_of_mul hσ
    have hf : ¬FixCell g σ := fun hf ↦ h₁ (by
      rw [Matrix.sub_apply, P.hom_of_fix hf, Matrix.one_apply]; simp)
    obtain ⟨hQσ, hQρ⟩ := hQ σ hf
    by_cases hρ : P.hom.f ρ σ = 0
    · rw [Matrix.sub_apply, hρ, Matrix.one_apply] at h₁
      by_cases e : ρ = σ
      · exact e ▸ hQσ
      · simp [e] at h₁
    · exact hQρ ρ hρ
  have hcyc : (torus m n).d *ᵥ γ = 0 := by
    rw [hγ, mulVec_sub, mulVec_mulVec, P.hom.comm, ← mulVec_mulVec, hz.cycle, mulVec_zero,
      sub_zero]
  have haug : ∑ ρ, (torus m n).aug ρ * γ ρ = 0 := by
    simp only [hγ, Pi.sub_apply, mul_sub, Finset.sum_sub_distrib, mulVec, dotProduct,
      Finset.mul_sum]
    rw [Finset.sum_comm]
    simp_rw [← mul_assoc, ← Finset.sum_mul, P.hom_aug]
    ring
  have hdeg : ∀ κ, γ κ ≠ 0 → (torus m n).deg κ = n := fun κ h ↦ by
    rw [hγ'] at h
    obtain ⟨σ, -, hσ⟩ := Finset.exists_ne_zero_of_sum_ne_zero h
    have hzσ := hz.deg σ (right_ne_zero_of_mul hσ)
    have h₁ := left_ne_zero_of_mul hσ
    by_cases hρ : P.hom.f κ σ = 0
    · rw [Matrix.sub_apply, hρ, Matrix.one_apply] at h₁
      by_cases e : κ = σ
      · rw [e, hzσ]
      · simp [e] at h₁
    · have := P.hom.deg0 κ σ hρ; omega
  have hs : SQ.s *ᵥ γ = 0 := by
    ext ρ
    simp only [mulVec, dotProduct, Pi.zero_apply]
    refine Finset.sum_eq_zero fun κ _ ↦ ?_
    by_cases h : γ κ = 0
    · rw [h, mul_zero]
    · rw [SQ.s_eq_zero (k := n) (fun ρ _ ↦ torus.dimLE m n ρ) (hdeg κ h).ge, zero_mul]
  have := SQ.fill hsupp hcyc haug
  rw [hs, mulVec_zero] at this
  exact (sub_eq_zero.mp this.symm)

end ApproxParams

/-! ### Carrier homotopies in ball boxes -/

/-- **Carrier homotopy in boxes** (`B_{g,h}` (8.5), `U_g` (8.6)): chain maps `F, G : C → Tⁿ`
carried in ball boxes `ballBox (p σ) (r σ)`, nested along the faces of `C`, with equal vertex
augmentations, are homotopic by the exact homotopy `carrierHtpy` carried in the same boxes. -/
def boxHtpy {C : BasedComplex} (F G : Hom C (torus m n)) (p : C.X → Fin n → AddCircle L)
    (r : C.X → Fin n → ℕ) (hr : ∀ σ k, 2 * r σ k + 1 < m)
    (hnest : ∀ τ σ, C.d τ σ ≠ 0 → ∀ k, r τ k ≤ r σ k ∧
      dist (p τ k) (p σ k) + r τ k * mesh L m + mesh L m ≤ r σ k * mesh L m)
    (hF : ∀ ρ σ, F.f ρ σ ≠ 0 → torus.ballBox L m n (p σ) (r σ) ρ)
    (hG : ∀ ρ σ, G.f ρ σ ≠ 0 → torus.ballBox L m n (p σ) (r σ) ρ)
    (haug : ∀ σ, C.deg σ = 0 →
      ∑ ρ, (torus m n).aug ρ * F.f ρ σ = ∑ ρ, (torus m n).aug ρ * G.f ρ σ) : Htpy F G :=
  carrierHtpy (fun σ ↦ torus.ballBoxContraction L m n (p σ) (r σ) (hr σ)) F G
    (fun τ σ h _ hρ ↦ torus.ballBox_mono (hr σ) (fun k ↦ (hnest τ σ h k).1)
      (fun k ↦ (hnest τ σ h k).2) hρ) hF hG haug

theorem boxHtpy_supp {C : BasedComplex} {F G : Hom C (torus m n)}
    {p : C.X → Fin n → AddCircle L} {r : C.X → Fin n → ℕ} {hr hnest hF hG haug}
    {ρ : (torus m n).X} {σ : C.X} (h : (boxHtpy F G p r hr hnest hF hG haug).h ρ σ ≠ 0) :
    torus.ballBox L m n (p σ) (r σ) ρ :=
  carrierHtpy_supp _ _ _ _ _ _ _ h

/-- The carrier bound of a box homotopy, coordinatewise. -/
theorem boxHtpy_dist {C : BasedComplex} {F G : Hom C (torus m n)}
    {p : C.X → Fin n → AddCircle L} {r : C.X → Fin n → ℕ} {hr hnest hF hG haug}
    {ρ : (torus m n).X} {σ : C.X} (h : (boxHtpy F G p r hr hnest hF hG haug).h ρ σ ≠ 0)
    (k : Fin n) : dist (torus.center L m n ρ k) (p σ k) ≤ r σ k * mesh L m + mesh L m :=
  torus.dist_of_ballBox (hr σ) (boxHtpy_supp h) k

/-- The box homotopy vanishes on a face-closed set where `F = G`. -/
theorem boxHtpy_eq_zero {C : BasedComplex} {F G : Hom C (torus m n)}
    {p : C.X → Fin n → AddCircle L} {r : C.X → Fin n → ℕ} {hr hnest hF hG haug}
    {Z : C.X → Prop} (hZ : ∀ τ σ, C.d τ σ ≠ 0 → Z σ → Z τ)
    (hFG : ∀ ρ σ, Z σ → F.f ρ σ = G.f ρ σ) {σ : C.X} (hσ : Z σ) (ρ : (torus m n).X) :
    (boxHtpy F G p r hr hnest hF hG haug).h ρ σ = 0 :=
  carrierHtpy_eq_zero _ _ _ _ _ _ _ hZ hFG hσ ρ

end Approx

end BasedComplex

end HSFormal.Cubical

end
end

end _Consolidated_004

-- Source: HSFormal.Cubical.ChainModelMaps
section _Consolidated_005

@[expose] public section

/-!
# The completed maps `ĥ` on the torus (cubical module C6, part 1)

Manuscript (8.1)–(8.3) (l.596–613) on the torus `(ℝ/16ℤ)ⁿ ⊇ [-8, 8)ⁿ ⊇ B(0, 4)` of the chain
models `W_i = Tⁿ_{m_i} ⊗ CPcell`:

* `FixedData.hatT a`: for `a ∈ ℤ_[p]`, `x ↦ x + θ(|x|)(a x - x)` in chart coordinates of the lift
  (`chartAct a v = φ(a +ᵥ φ⁻¹ v)`, cutoff `θ = 1` on `B(0,1)`, `θ = 0` off `B(0,3/2)`), and the
  identity elsewhere (`hatT_apply`); `hatT 0 = id` (`hatT_zero`).
* Displacement `≤ D` in every coordinate and in `ℓ²` (`dist_hatT_le`, `l2_hatT_le`); on
  `B(0, 1)` it is the action (`liftVec_hatT_of_le_one`).
* (8.2) `f ĥ = f` exactly (`torusLabel_hatT`), using fix 5 of `cubical-review.md`
  (`|ĥ x| ≥ 1 - D > ρ + 2D` off `B(0,1)`).
* **Equicontinuity** of the compact family `{ĥ_a : a ∈ H}` (l.570): one modulus `ω`
  (`hatModulus`) with `dist (ĥ_a x) (ĥ_a y) ≤ ω (dist x y)` and `ω δ → 0` as `δ → 0`, from joint
  continuity on `H × (ℝ/16ℤ)ⁿ` (`continuousOn_hatDisp`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

set_option linter.unusedSectionVars false

open Filter Metric Topology Set
open HSFormal.Cubical HSFormal.Cubical.BasedComplex

namespace HSFormal.FixedData

variable {p : ℕ} [Fact p.Prime] {n : ℕ} {M : Type*} [TopologicalSpace M] [AddAction ℤ_[p] M]
  (d : FixedData p n M)

/-! ### The cutoff and the chart action -/

/-- The cutoff `θ(t) = clamp(3 - 2t)`: `1` for `t ≤ 1`, `0` for `t ≥ 3/2` (8.1). -/
def cutoff (t : ℝ) : ℝ := max 0 (min 1 (3 - 2 * t))

theorem cutoff_nonneg (t : ℝ) : 0 ≤ cutoff t := le_max_left _ _

theorem cutoff_le_one (t : ℝ) : cutoff t ≤ 1 := max_le zero_le_one (min_le_left _ _)

theorem cutoff_of_le_one {t : ℝ} (ht : t ≤ 1) : cutoff t = 1 := by
  rw [cutoff, min_eq_left (by linarith), max_eq_right zero_le_one]

theorem cutoff_of_ge {t : ℝ} (ht : 3 / 2 ≤ t) : cutoff t = 0 := by
  rw [cutoff, max_eq_left (min_le_of_right_le (by linarith))]

theorem continuous_cutoff : Continuous cutoff := by unfold cutoff; fun_prop

/-- `a` acting in chart coordinates: `v ↦ φ(a +ᵥ φ⁻¹ v)`. -/
def chartAct (a : ℤ_[p]) (v : EuclideanSpace ℝ (Fin n)) : EuclideanSpace ℝ (Fin n) :=
  d.φ (a +ᵥ d.φ.symm v)

theorem symm_mem_source {v : EuclideanSpace ℝ (Fin n)} (hv : ‖v‖ ≤ 2) : d.φ.symm v ∈ d.φ.source :=
  d.φ.map_target (d.mem_target_of_norm_lt hv (by norm_num))

theorem apply_symm {v : EuclideanSpace ℝ (Fin n)} (hv : ‖v‖ ≤ 2) : d.φ (d.φ.symm v) = v :=
  d.φ.right_inv (d.mem_target_of_norm_lt hv (by norm_num))

theorem vadd_symm_mem_source {a : ℤ_[p]} (ha : a ∈ d.H) {v : EuclideanSpace ℝ (Fin n)}
    (hv : ‖v‖ ≤ 2) : a +ᵥ d.φ.symm v ∈ d.φ.source :=
  d.vadd_mem_source a ha _ (d.symm_mem_source hv) (by rwa [d.apply_symm hv])

/-- Displacement `≤ D` of the chart action on `B̄(0, 2)` (7.1). -/
theorem norm_chartAct_sub_le {a : ℤ_[p]} (ha : a ∈ d.H) {v : EuclideanSpace ℝ (Fin n)}
    (hv : ‖v‖ ≤ 2) : ‖d.chartAct a v - v‖ ≤ d.D := by
  have := d.displacement_le a ha _ (d.symm_mem_source hv) (by rwa [d.apply_symm hv])
  rwa [d.apply_symm hv] at this

theorem chartAct_zero {v : EuclideanSpace ℝ (Fin n)} (hv : ‖v‖ ≤ 2) : d.chartAct 0 v = v := by
  rw [chartAct, zero_vadd, d.apply_symm hv]

/-- `φ⁻¹ (a v) = a +ᵥ φ⁻¹ v`. -/
theorem symm_chartAct {a : ℤ_[p]} (ha : a ∈ d.H) {v : EuclideanSpace ℝ (Fin n)} (hv : ‖v‖ ≤ 2) :
    d.φ.symm (d.chartAct a v) = a +ᵥ d.φ.symm v :=
  d.φ.left_inv (d.vadd_symm_mem_source ha hv)

/-- `b (a v) = (b + a) v`. -/
theorem chartAct_chartAct {a b : ℤ_[p]} (ha : a ∈ d.H) {v : EuclideanSpace ℝ (Fin n)}
    (hv : ‖v‖ ≤ 2) : d.chartAct b (d.chartAct a v) = d.chartAct (b + a) v := by
  rw [chartAct, d.symm_chartAct ha hv, vadd_vadd]; rfl

/-! ### The displacement field and `ĥ` on the torus -/

/-- The displacement `θ(|v|) (a v - v)` of (8.1) on `B(0, 2)`, `0` elsewhere. -/
def disp (a : ℤ_[p]) (v : EuclideanSpace ℝ (Fin n)) : EuclideanSpace ℝ (Fin n) :=
  if ‖v‖ < 2 then cutoff ‖v‖ • (d.chartAct a v - v) else 0

theorem norm_disp_le {a : ℤ_[p]} (ha : a ∈ d.H) (v : EuclideanSpace ℝ (Fin n)) :
    ‖d.disp a v‖ ≤ d.D := by
  unfold disp
  split_ifs with hv
  · rw [norm_smul, Real.norm_of_nonneg (cutoff_nonneg _)]
    exact (mul_le_of_le_one_left (norm_nonneg _) (cutoff_le_one _)).trans
      (d.norm_chartAct_sub_le ha hv.le)
  · simpa using d.D_nonneg

theorem disp_of_ge {a : ℤ_[p]} {v : EuclideanSpace ℝ (Fin n)} (hv : 3 / 2 ≤ ‖v‖) :
    d.disp a v = 0 := by
  unfold disp
  split_ifs
  · rw [cutoff_of_ge hv, zero_smul]
  · rfl

theorem add_disp_of_le_one (a : ℤ_[p]) {v : EuclideanSpace ℝ (Fin n)} (hv : ‖v‖ ≤ 1) :
    v + d.disp a v = d.chartAct a v := by
  rw [disp, ite_eq_left (by linarith), cutoff_of_le_one hv, one_smul, add_sub_cancel]

theorem disp_zero (v : EuclideanSpace ℝ (Fin n)) : d.disp 0 v = 0 := by
  unfold disp
  split_ifs with hv
  · rw [d.chartAct_zero hv.le, sub_self, smul_zero]
  · rfl

/-- Coordinatewise projection `ℝⁿ → (ℝ/16ℤ)ⁿ`. -/
def toTorus (w : EuclideanSpace ℝ (Fin n)) : Fin n → AddCircle (16 : ℝ) :=
  fun k ↦ ((w k : ℝ) : AddCircle (16 : ℝ))

/-- **The completed map `ĥ_a`** of (8.1) on the torus: `x + θ(|x|)(a x - x)` in the lifted chart
coordinates. -/
def hatT (a : ℤ_[p]) (x : Fin n → AddCircle (16 : ℝ)) : Fin n → AddCircle (16 : ℝ) :=
  x + toTorus (d.disp a (liftVec 16 x))

theorem hatT_zero (x : Fin n → AddCircle (16 : ℝ)) : d.hatT 0 x = x := by
  ext k; simp [hatT, disp_zero, toTorus]

theorem hatT_of_ge {a : ℤ_[p]} {x : Fin n → AddCircle (16 : ℝ)} (hx : 3 / 2 ≤ ‖liftVec 16 x‖) :
    d.hatT a x = x := by
  ext k; simp [hatT, d.disp_of_ge hx, toTorus]

/-! ### Lifts -/

theorem liftHalf_coe {t : ℝ} (ht : t ∈ Ico (-8 : ℝ) 8) : liftHalf 16 (t : AddCircle (16 : ℝ)) = t := by
  have ht' : t ∈ Ico (-((16 : ℝ) / 2)) (-((16 : ℝ) / 2) + 16) := by
    constructor <;> linarith [ht.1, ht.2]
  rw [liftHalf, AddCircle.equivIco_coe_eq ht']

theorem liftVec_apply (x : Fin n → AddCircle (16 : ℝ)) (k : Fin n) :
    liftVec 16 x k = liftHalf 16 (x k) := rfl

theorem toTorus_liftVec (x : Fin n → AddCircle (16 : ℝ)) : toTorus (liftVec 16 x) = x := by
  ext k; exact coe_liftHalf 16 (x k)

theorem abs_coord_le_norm (w : EuclideanSpace ℝ (Fin n)) (k : Fin n) : |w k| ≤ ‖w‖ := by
  have := PiLp.norm_apply_le w k
  rwa [Real.norm_eq_abs] at this

theorem liftVec_toTorus {w : EuclideanSpace ℝ (Fin n)} (hw : ‖w‖ < 8) :
    liftVec 16 (toTorus w) = w := by
  ext k
  rw [liftVec_apply, toTorus, liftHalf_coe]
  have := abs_coord_le_norm w k
  constructor <;> [linarith [neg_abs_le (w k)]; linarith [le_abs_self (w k)]]

theorem liftVec_add_toTorus {x : Fin n → AddCircle (16 : ℝ)} {w : EuclideanSpace ℝ (Fin n)}
    (h : ‖liftVec 16 x + w‖ < 8) : liftVec 16 (x + toTorus w) = liftVec 16 x + w := by
  ext k
  have e : x k + toTorus w k = ((liftVec 16 x k + w k : ℝ) : AddCircle (16 : ℝ)) := by
    rw [AddCircle.coe_add, liftVec_apply, coe_liftHalf]; rfl
  rw [liftVec_apply, Pi.add_apply, e, liftHalf_coe]
  · rfl
  · have := abs_coord_le_norm (liftVec 16 x + w) k
    simp only [PiLp.add_apply] at this
    constructor <;> [linarith [neg_abs_le (liftVec 16 x k + w k)];
      linarith [le_abs_self (liftVec 16 x k + w k)]]

/-- `ĥ` in lifted chart coordinates. -/
theorem liftVec_hatT {a : ℤ_[p]} (ha : a ∈ d.H) (x : Fin n → AddCircle (16 : ℝ)) :
    liftVec 16 (d.hatT a x) = liftVec 16 x + d.disp a (liftVec 16 x) := by
  by_cases hx : 3 / 2 ≤ ‖liftVec 16 x‖
  · rw [d.hatT_of_ge hx, d.disp_of_ge hx, add_zero]
  · refine liftVec_add_toTorus ?_
    linarith [norm_add_le (liftVec 16 x) (d.disp a (liftVec 16 x)), d.norm_disp_le ha
      (liftVec 16 x), d.D_lt]

/-- On `B(0, 1)`, `ĥ_a` is the action. -/
theorem liftVec_hatT_of_le_one {a : ℤ_[p]} (ha : a ∈ d.H) {x : Fin n → AddCircle (16 : ℝ)}
    (hx : ‖liftVec 16 x‖ ≤ 1) : liftVec 16 (d.hatT a x) = d.chartAct a (liftVec 16 x) := by
  rw [d.liftVec_hatT ha, d.add_disp_of_le_one a hx]

theorem hatT_of_le_one {a : ℤ_[p]} (ha : a ∈ d.H) {x : Fin n → AddCircle (16 : ℝ)}
    (hx : ‖liftVec 16 x‖ ≤ 1) : d.hatT a x = toTorus (d.chartAct a (liftVec 16 x)) := by
  rw [← d.liftVec_hatT_of_le_one ha hx, toTorus_liftVec]


/-! ### Displacement bounds -/

theorem dist_coe_coord_le (t : ℝ) : ‖((t : ℝ) : AddCircle (16 : ℝ))‖ ≤ |t| := by
  rw [← Real.norm_eq_abs]; exact QuotientAddGroup.norm_mk_le_norm

theorem dist_add_toTorus_le (x : Fin n → AddCircle (16 : ℝ)) (w : EuclideanSpace ℝ (Fin n)) :
    dist (x + toTorus w) x ≤ ‖w‖ := by
  refine (dist_pi_le_iff (norm_nonneg _)).mpr fun k ↦ ?_
  rw [Pi.add_apply, dist_eq_norm, add_sub_cancel_left]
  exact (dist_coe_coord_le _).trans (abs_coord_le_norm w k)

/-- `ĥ_a` moves points by at most `D` (sup metric). -/
theorem dist_hatT_le {a : ℤ_[p]} (ha : a ∈ d.H) (x : Fin n → AddCircle (16 : ℝ)) :
    dist (d.hatT a x) x ≤ d.D :=
  (dist_add_toTorus_le x _).trans (d.norm_disp_le ha _)

/-- The `ℓ²` distance on `(ℝ/16ℤ)ⁿ`. -/
def l2 (x y : Fin n → AddCircle (16 : ℝ)) : ℝ :=
  dist (WithLp.toLp 2 x : PiLp 2 fun _ : Fin n ↦ AddCircle (16 : ℝ)) (WithLp.toLp 2 y)

theorem l2_eq (x y : Fin n → AddCircle (16 : ℝ)) : l2 x y = √(∑ k, dist (x k) (y k) ^ 2) := by
  rw [l2, PiLp.dist_eq_of_L2]

theorem l2_triangle (x y z : Fin n → AddCircle (16 : ℝ)) : l2 x z ≤ l2 x y + l2 y z :=
  dist_triangle _ _ _

theorem l2_comm (x y : Fin n → AddCircle (16 : ℝ)) : l2 x y = l2 y x := dist_comm _ _

theorem norm_liftVec_eq (x : Fin n → AddCircle (16 : ℝ)) : ‖liftVec 16 x‖ = l2 x 0 := by
  rw [EuclideanSpace.norm_eq, l2_eq]
  congr 1
  refine Finset.sum_congr rfl fun k _ ↦ ?_
  rw [Pi.zero_apply, dist_zero_right, Real.norm_eq_abs]
  change |liftHalf 16 (x k)| ^ 2 = _
  rw [abs_liftHalf]

theorem l2_add_toTorus_le (x : Fin n → AddCircle (16 : ℝ)) (w : EuclideanSpace ℝ (Fin n)) :
    l2 (x + toTorus w) x ≤ ‖w‖ := by
  rw [l2_eq, EuclideanSpace.norm_eq]
  refine Real.sqrt_le_sqrt (Finset.sum_le_sum fun k _ ↦ ?_)
  rw [Pi.add_apply, dist_eq_norm, add_sub_cancel_left, Real.norm_eq_abs]
  exact pow_le_pow_left₀ (norm_nonneg _) (dist_coe_coord_le _) 2

/-- `ĥ_a` moves points by at most `D` in `ℓ²`. -/
theorem l2_hatT_le {a : ℤ_[p]} (ha : a ∈ d.H) (x : Fin n → AddCircle (16 : ℝ)) :
    l2 (d.hatT a x) x ≤ d.D :=
  (l2_add_toTorus_le x _).trans (d.norm_disp_le ha _)

theorem l2_le_of_coord_le {x y : Fin n → AddCircle (16 : ℝ)} {a : Fin n → ℝ} {δ : ℝ}
    (hδ : 0 ≤ δ) (h : ∀ k, dist (x k) (y k) ≤ a k + δ) :
    l2 x y ≤ ‖(WithLp.toLp 2 a : EuclideanSpace ℝ (Fin n))‖ + √n * δ := by
  have e : ‖(WithLp.toLp 2 (fun _ : Fin n ↦ δ) : EuclideanSpace ℝ (Fin n))‖ = √n * δ := by
    rw [EuclideanSpace.norm_eq]
    simp only [Real.norm_eq_abs, sq_abs, Finset.sum_const, Finset.card_univ,
      Fintype.card_fin, nsmul_eq_mul]
    rw [Real.sqrt_mul (Nat.cast_nonneg _), Real.sqrt_sq hδ]
  rw [← e]
  refine le_trans ?_ (norm_add_le _ _)
  rw [l2_eq, EuclideanSpace.norm_eq]
  refine Real.sqrt_le_sqrt (Finset.sum_le_sum fun k _ ↦ ?_)
  simp only [PiLp.add_apply, Real.norm_eq_abs, sq_abs]
  exact pow_le_pow_left₀ dist_nonneg (h k) 2

theorem norm_toLp_le_l2 {x y : Fin n → AddCircle (16 : ℝ)} {a : Fin n → ℝ}
    (h : ∀ k, 0 ≤ a k ∧ a k ≤ dist (x k) (y k)) :
    ‖(WithLp.toLp 2 a : EuclideanSpace ℝ (Fin n))‖ ≤ l2 x y := by
  rw [l2_eq, EuclideanSpace.norm_eq]
  refine Real.sqrt_le_sqrt (Finset.sum_le_sum fun k _ ↦ ?_)
  simp only [Real.norm_eq_abs, sq_abs]
  exact pow_le_pow_left₀ (h k).1 (h k).2 2

theorem l2_le_sqrt_mul_dist (x y : Fin n → AddCircle (16 : ℝ)) : l2 x y ≤ √n * dist x y := by
  rw [l2_eq, ← Real.sqrt_sq dist_nonneg, ← Real.sqrt_mul (Nat.cast_nonneg _)]
  refine Real.sqrt_le_sqrt ?_
  calc ∑ k, dist (x k) (y k) ^ 2 ≤ ∑ _k : Fin n, dist x y ^ 2 :=
        Finset.sum_le_sum fun k _ ↦ pow_le_pow_left₀ dist_nonneg (dist_le_pi_dist x y k) 2
    _ = n * dist x y ^ 2 := by simp

theorem dist_le_l2 (x y : Fin n → AddCircle (16 : ℝ)) : dist x y ≤ l2 x y := by
  refine (dist_pi_le_iff (by rw [l2]; exact dist_nonneg)).mpr fun k ↦ ?_
  rw [l2_eq]
  refine Real.le_sqrt_of_sq_le ?_
  exact Finset.single_le_sum (f := fun k ↦ dist (x k) (y k) ^ 2) (fun _ _ ↦ sq_nonneg _)
    (Finset.mem_univ k)

/-! ### (8.2): `f ĥ = f` -/

section Label

variable [ContinuousVAdd ℤ_[p] M] [LocallyCompactSpace M] [FirstCountableTopology M]

theorem fhat_eq_chartHomotopyFun (v : EuclideanSpace ℝ (Fin n)) :
    d.fhat v = d.chartHomotopyFun (0, v) := rfl

theorem fhat_eq_infty {v : EuclideanSpace ℝ (Fin n)} (hv : d.ρ + 2 * d.D < ‖v‖) :
    d.fhat v = OnePoint.infty := by
  rw [fhat_eq_chartHomotopyFun]; exact d.chartHomotopyFun_eq_infty hv

theorem fhat_chartAct {a : ℤ_[p]} (ha : a ∈ d.H) {v : EuclideanSpace ℝ (Fin n)} (hv : ‖v‖ ≤ 1) :
    d.fhat (d.chartAct a v) = d.fhat v := by
  have hv2 : ‖v‖ ≤ 2 := by linarith
  have hw : ‖d.chartAct a v‖ < 4 := by
    linarith [norm_sub_norm_le (d.chartAct a v) v, d.norm_chartAct_sub_le ha hv2, d.D_lt]
  rw [d.fhat_coe_of_mem_target (d.mem_target_of_norm_lt le_rfl hw),
    d.fhat_coe_of_mem_target (d.mem_target_of_norm_lt hv2 (by norm_num)), d.symm_chartAct ha hv2,
    d.f_vadd ha]

/-- **(8.2)** `f ĥ = f` exactly, for every `a ∈ H`: on `B(0,1)` by invariance, elsewhere both
points lie outside the nonconstant locus `B(0, ρ + 2D)` (`|ĥ x| ≥ 1 - D > ρ + 2D`). -/
theorem torusLabel_hatT {a : ℤ_[p]} (ha : a ∈ d.H) (x : Fin n → AddCircle (16 : ℝ)) :
    d.torusLabel (d.hatT a x) = d.torusLabel x := by
  have hρ := d.ρ_lt.trans d.ρplus_lt
  have hD := d.D_lt
  have hD0 := d.D_nonneg
  change d.fhat (liftVec 16 (d.hatT a x)) = d.fhat (liftVec 16 x)
  by_cases hx : ‖liftVec 16 x‖ ≤ 1
  · rw [d.liftVec_hatT_of_le_one ha hx, d.fhat_chartAct ha hx]
  · push Not at hx
    rw [d.liftVec_hatT ha, d.fhat_eq_infty (v := liftVec 16 x) (by linarith),
      d.fhat_eq_infty]
    have h₁ := norm_sub_le (liftVec 16 x + d.disp a (liftVec 16 x)) (d.disp a (liftVec 16 x))
    rw [add_sub_cancel_right] at h₁
    linarith [d.norm_disp_le ha (liftVec 16 x)]

end Label


/-! ### Equicontinuity of the completed family `{ĥ_a : a ∈ H}` -/

theorem continuous_toTorus : Continuous (toTorus (n := n)) :=
  continuous_pi fun k ↦ QuotientAddGroup.continuous_mk.comp ((PiLp.continuous_apply 2 _ k))

theorem norm_liftVec_eq_sqrt (x : Fin n → AddCircle (16 : ℝ)) :
    ‖liftVec 16 x‖ = √(∑ k, ‖x k‖ ^ 2) := by
  rw [norm_liftVec_eq, l2_eq]
  simp

theorem continuous_norm_liftVec : Continuous fun x : Fin n → AddCircle (16 : ℝ) ↦ ‖liftVec 16 x‖ := by
  simp_rw [norm_liftVec_eq_sqrt]
  fun_prop

theorem continuousAt_liftVec {x : Fin n → AddCircle (16 : ℝ)} (hx : ‖liftVec 16 x‖ < 8) :
    ContinuousAt (liftVec 16) x := by
  have hx' : ∀ k, x k ≠ ((-((16 : ℝ) / 2) : ℝ) : AddCircle (16 : ℝ)) := fun k h ↦ by
    have h₁ : |liftHalf 16 (x k)| ≤ ‖liftVec 16 x‖ := abs_coord_le_norm (liftVec 16 x) k
    rw [abs_liftHalf, h, (AddCircle.norm_coe_eq_abs_iff 16 (by norm_num)).mpr (by norm_num)]
      at h₁
    norm_num at h₁
    linarith
  have h₁ : ∀ i, ContinuousAt (fun y : Fin n → AddCircle (16 : ℝ) ↦ liftHalf 16 (y i)) x :=
    fun i ↦ (continuous_subtypeVal.continuousAt.comp
      (AddCircle.continuousAt_equivIco 16 _ (hx' i))).comp
        (f := fun y : Fin n → AddCircle (16 : ℝ) ↦ y i) (continuous_apply i).continuousAt
  exact (PiLp.continuous_toLp 2 _).continuousAt.comp (continuousAt_pi.mpr h₁)

theorem toTorus_zero : toTorus (0 : EuclideanSpace ℝ (Fin n)) = 0 := by
  funext k; simp [toTorus]

/-- The displacement field of `ĥ` as a function of `(a, x)`. -/
def hatDisp (q : ℤ_[p] × (Fin n → AddCircle (16 : ℝ))) : Fin n → AddCircle (16 : ℝ) :=
  toTorus (d.disp q.1 (liftVec 16 q.2))

theorem hatT_eq (a : ℤ_[p]) (x : Fin n → AddCircle (16 : ℝ)) : d.hatT a x = x + d.hatDisp (a, x) :=
  rfl

section Equi

variable [ContinuousVAdd ℤ_[p] M]

theorem continuousAt_disp {a : ℤ_[p]} (ha : a ∈ d.H) {v : EuclideanSpace ℝ (Fin n)}
    (h2 : ‖v‖ < 2) : ContinuousAt (fun q : ℤ_[p] × EuclideanSpace ℝ (Fin n) ↦ d.disp q.1 q.2)
      (a, v) := by
  have hvt : v ∈ d.φ.target := d.mem_target_of_norm_lt h2.le (by norm_num)
  have h₀ : ContinuousAt (fun q : ℤ_[p] × EuclideanSpace ℝ (Fin n) ↦ d.φ.symm q.2) (a, v) :=
    ContinuousAt.comp (g := d.φ.symm) (f := Prod.snd) (d.φ.continuousAt_symm hvt)
      continuousAt_snd
  have h₁ : ContinuousAt (fun q : ℤ_[p] × EuclideanSpace ℝ (Fin n) ↦
      q.1 +ᵥ d.φ.symm q.2) (a, v) := continuousAt_fst.vadd h₀
  have h₂ : ContinuousAt (fun q : ℤ_[p] × EuclideanSpace ℝ (Fin n) ↦
      d.φ (q.1 +ᵥ d.φ.symm q.2)) (a, v) :=
    ContinuousAt.comp (g := d.φ) (f := fun q : ℤ_[p] × EuclideanSpace ℝ (Fin n) ↦
      q.1 +ᵥ d.φ.symm q.2) (d.φ.continuousAt (d.vadd_symm_mem_source ha h2.le)) h₁
  have hF : ContinuousAt (fun q : ℤ_[p] × EuclideanSpace ℝ (Fin n) ↦
      cutoff ‖q.2‖ • (d.φ (q.1 +ᵥ d.φ.symm q.2) - q.2)) (a, v) :=
    ((continuous_cutoff.comp (continuous_norm.comp continuous_snd)).continuousAt).smul
      (h₂.sub continuousAt_snd)
  refine hF.congr ?_
  filter_upwards [(continuous_norm.comp continuous_snd).continuousAt.eventually
    (gt_mem_nhds (b := ‖(a, v).2‖) h2)] with q hq
  simp only [Function.comp_apply] at hq
  simp [disp, hq, chartAct]

theorem continuousAt_hatDisp {a : ℤ_[p]} (ha : a ∈ d.H) (x : Fin n → AddCircle (16 : ℝ)) :
    ContinuousAt d.hatDisp (a, x) := by
  have hN := (continuous_norm_liftVec (n := n)).comp continuous_snd
    (X := ℤ_[p] × (Fin n → AddCircle (16 : ℝ)))
  rcases lt_or_ge (3 / 2) ‖liftVec 16 x‖ with h | h
  · have hev : ∀ᶠ q in 𝓝 (a, x), d.hatDisp q = 0 := by
      filter_upwards [hN.continuousAt.eventually (lt_mem_nhds h)] with q hq
      simp [hatDisp, d.disp_of_ge (a := q.1) hq.le, toTorus_zero]
    exact continuousAt_const.congr (hev.mono fun q hq ↦ hq.symm)
  · have h2 : ‖liftVec 16 x‖ < 2 := by linarith
    have hlift : ContinuousAt (fun q : ℤ_[p] × (Fin n → AddCircle (16 : ℝ)) ↦
        (q.1, liftVec 16 q.2)) (a, x) :=
      continuousAt_fst.prodMk ((continuousAt_liftVec (by linarith)).comp continuousAt_snd)
    exact continuous_toTorus.continuousAt.comp
      (ContinuousAt.comp (f := fun q : ℤ_[p] × (Fin n → AddCircle (16 : ℝ)) ↦
        (q.1, liftVec 16 q.2)) (g := fun q ↦ d.disp q.1 q.2) (d.continuousAt_disp ha h2) hlift)

theorem uniformContinuousOn_hatDisp :
    UniformContinuousOn d.hatDisp ((d.H : Set ℤ_[p]) ×ˢ univ) :=
  ((padicPowerSubgroup_isClosed _).isCompact.prod isCompact_univ).uniformContinuousOn_of_continuous
    fun q hq ↦ (d.continuousAt_hatDisp hq.1 q.2).continuousWithinAt

theorem dist_torus_le (x y : Fin n → AddCircle (16 : ℝ)) : dist x y ≤ 8 :=
  (dist_pi_le_iff (by norm_num)).mpr fun k ↦ by
    rw [dist_eq_norm]
    exact (AddCircle.norm_le_half_period 16 (by norm_num)).trans (by norm_num)

/-- **The common modulus `ω` of the compact family `{ĥ_a : a ∈ H}`** (l.544, l.570). -/
def hatModulus (δ : ℝ) : ℝ :=
  sSup ((fun q : ℤ_[p] × (Fin n → AddCircle (16 : ℝ)) × (Fin n → AddCircle (16 : ℝ)) ↦
    dist (d.hatT q.1 q.2.1) (d.hatT q.1 q.2.2)) '' {q | q.1 ∈ d.H ∧ dist q.2.1 q.2.2 ≤ δ})

theorem bddAbove_hatModulus (δ : ℝ) :
    BddAbove ((fun q : ℤ_[p] × (Fin n → AddCircle (16 : ℝ)) × (Fin n → AddCircle (16 : ℝ)) ↦
      dist (d.hatT q.1 q.2.1) (d.hatT q.1 q.2.2)) '' {q | q.1 ∈ d.H ∧ dist q.2.1 q.2.2 ≤ δ}) :=
  ⟨8, by rintro _ ⟨q, -, rfl⟩; exact dist_torus_le _ _⟩

theorem dist_hatT_le_hatModulus {a : ℤ_[p]} (ha : a ∈ d.H) {x y : Fin n → AddCircle (16 : ℝ)}
    {δ : ℝ} (h : dist x y ≤ δ) : dist (d.hatT a x) (d.hatT a y) ≤ d.hatModulus δ :=
  le_csSup (d.bddAbove_hatModulus δ) ⟨(a, x, y), ⟨ha, h⟩, rfl⟩

theorem hatModulus_nonneg {δ : ℝ} (hδ : 0 ≤ δ) : 0 ≤ d.hatModulus δ :=
  dist_nonneg.trans (d.dist_hatT_le_hatModulus (zero_mem d.H) (x := 0) (y := 0)
    (by rwa [dist_self]))

theorem hatModulus_mono {δ δ' : ℝ} (hδ : 0 ≤ δ) (h : δ ≤ δ') : d.hatModulus δ ≤ d.hatModulus δ' :=
  csSup_le_csSup (d.bddAbove_hatModulus δ') ⟨_, ⟨(0, 0, 0), ⟨zero_mem _, by simpa using hδ⟩, rfl⟩⟩
    (image_mono fun _ hq ↦ ⟨hq.1, hq.2.trans h⟩)

theorem hatModulus_le_eight (δ : ℝ) (hδ : 0 ≤ δ) : d.hatModulus δ ≤ 8 :=
  csSup_le ⟨_, ⟨(0, 0, 0), ⟨zero_mem _, by simpa using hδ⟩, rfl⟩⟩ (by
    rintro _ ⟨q, -, rfl⟩; exact dist_torus_le _ _)

/-- **Equicontinuity**: `ω δ → 0` as `δ → 0`, uniformly over `H`. -/
theorem exists_hatModulus_le {ε : ℝ} (hε : 0 < ε) : ∃ δ > 0, d.hatModulus δ ≤ ε := by
  obtain ⟨δ₁, hδ₁, h⟩ := Metric.uniformContinuousOn_iff.mp d.uniformContinuousOn_hatDisp (ε / 2)
    (half_pos hε)
  refine ⟨min (δ₁ / 2) (ε / 2), lt_min (half_pos hδ₁) (half_pos hε), ?_⟩
  refine csSup_le ⟨_, ⟨(0, 0, 0), ⟨zero_mem _, by
    simp only [dist_self]; exact (lt_min (half_pos hδ₁) (half_pos hε)).le⟩, rfl⟩⟩ ?_
  rintro _ ⟨⟨a, x, y⟩, ⟨ha, hxy⟩, rfl⟩
  simp only at ha hxy ⊢
  have hlt : dist (a, x) (a, y) < δ₁ := by
    rw [Prod.dist_eq, dist_self, max_eq_right dist_nonneg]
    linarith [min_le_left (δ₁ / 2) (ε / 2)]
  have h₁ := (h (a, x) ⟨ha, trivial⟩ (a, y) ⟨ha, trivial⟩ hlt).le
  rw [d.hatT_eq, d.hatT_eq]
  refine (dist_add_add_le _ _ _ _).trans ?_
  linarith [min_le_right (δ₁ / 2) (ε / 2)]

theorem tendsto_hatModulus {δ : ℕ → ℝ} (h0 : ∀ i, 0 ≤ δ i) (hδ : Tendsto δ atTop (𝓝 0)) :
    Tendsto (fun i ↦ d.hatModulus (δ i)) atTop (𝓝 0) := by
  refine Metric.tendsto_atTop.mpr fun ε hε ↦ ?_
  obtain ⟨δ₀, hδ₀, hle⟩ := d.exists_hatModulus_le (half_pos hε)
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp hδ δ₀ hδ₀
  refine ⟨N, fun i hi ↦ ?_⟩
  have h₁ : δ i ≤ δ₀ := by
    have := hN i hi
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (h0 i)] at this
    exact this.le
  rw [Real.dist_eq, sub_zero, abs_of_nonneg (d.hatModulus_nonneg (h0 i))]
  linarith [d.hatModulus_mono (h0 i) h₁]

end Equi


/-! ### Composition on the inner region, cocycles, lifts and `ρ̃` -/

theorem toTorus_add (v w : EuclideanSpace ℝ (Fin n)) : toTorus (v + w) = toTorus v + toTorus w := by
  funext k; simp [toTorus]

theorem dist_toTorus_le (v w : EuclideanSpace ℝ (Fin n)) :
    dist (toTorus w) (toTorus v) ≤ ‖w - v‖ := by
  have : toTorus w = toTorus v + toTorus (w - v) := by rw [← toTorus_add, add_sub_cancel]
  rw [this]; exact dist_add_toTorus_le _ _

theorem norm_chartAct_le {a : ℤ_[p]} (ha : a ∈ d.H) {v : EuclideanSpace ℝ (Fin n)} (hv : ‖v‖ ≤ 2) :
    ‖d.chartAct a v‖ ≤ ‖v‖ + d.D := by
  have := norm_le_insert' (d.chartAct a v) v
  linarith [d.norm_chartAct_sub_le ha hv, norm_sub_norm_le (d.chartAct a v) v]

theorem hatT_toTorus_of_le_one {a : ℤ_[p]} (ha : a ∈ d.H) {w : EuclideanSpace ℝ (Fin n)}
    (hw : ‖w‖ ≤ 1) : d.hatT a (toTorus w) = toTorus (d.chartAct a w) := by
  rw [d.hatT_of_le_one ha (by rwa [liftVec_toTorus (by linarith)]),
    liftVec_toTorus (by linarith)]

/-- **The track on the inner region** (l.612): for `|x| ≤ 1/2`, `ĥ_a ĥ_b x = ĥ_c (k x)` when
`a + b = c + k` (`k = k_{g,h}` the cocycle). -/
theorem hatT_hatT_of_le {a b c k : ℤ_[p]} (ha : a ∈ d.H) (hb : b ∈ d.H) (hk : k ∈ d.H)
    (habc : a + b = c + k) {x : Fin n → AddCircle (16 : ℝ)} (hx : ‖liftVec 16 x‖ ≤ 1 / 2) :
    d.hatT a (d.hatT b x) = d.hatT c (toTorus (d.chartAct k (liftVec 16 x))) := by
  have hD := d.D_lt
  have hD0 := d.D_nonneg
  have hv2 : ‖liftVec 16 x‖ ≤ 2 := by linarith
  have hb1 : ‖d.chartAct b (liftVec 16 x)‖ ≤ 1 := by linarith [d.norm_chartAct_le hb hv2]
  have hk1 : ‖d.chartAct k (liftVec 16 x)‖ ≤ 1 := by linarith [d.norm_chartAct_le hk hv2]
  have hc : c ∈ d.H := by
    have : c = a + b - k := by rw [habc]; abel
    rw [this]; exact d.H.sub_mem (d.H.add_mem ha hb) hk
  rw [d.hatT_of_le_one hb (by linarith), d.hatT_toTorus_of_le_one ha hb1,
    d.hatT_toTorus_of_le_one hc hk1, d.chartAct_chartAct hb hv2, d.chartAct_chartAct hk hv2, habc]

theorem dist_toTorus_chartAct_le (k : ℤ_[p]) (x : Fin n → AddCircle (16 : ℝ)) :
    dist (toTorus (d.chartAct k (liftVec 16 x))) x ≤ ‖d.chartAct k (liftVec 16 x) - liftVec 16 x‖ := by
  have := dist_toTorus_le (liftVec 16 x) (d.chartAct k (liftVec 16 x))
  rwa [toTorus_liftVec] at this

theorem symm_mem_Q {v : EuclideanSpace ℝ (Fin n)} (hv : ‖v‖ ≤ 2) : d.φ.symm v ∈ d.Q :=
  ⟨(0, d.φ.symm v), ⟨zero_mem _, d.symm_mem_source hv, by
    simp only [mem_preimage, mem_closedBall, dist_zero_right]; rwa [d.apply_symm hv]⟩,
    zero_vadd _ _⟩

/-- `d_i → 0`: the cocycles `k_{g,h} ∈ K_i` move `B̄(0, 2)` uniformly little (l.612). -/
theorem eventually_cocycle_chartAct_lt [ContinuousVAdd ℤ_[p] M] {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ i in atTop, ∀ g h : d.G i, ∀ v : EuclideanSpace ℝ (Fin n), ‖v‖ ≤ 2 →
      ‖d.chartAct (d.cocycle i g h).val v - v‖ < ε := by
  filter_upwards [d.eventually_cocycle_displacement_lt hε] with i hi g h v hv
  have := (hi g h (d.φ.symm v) (d.symm_mem_Q hv)).2
  rwa [PadicTail.smul_def, d.apply_symm hv] at this

/-- Lifts are `1`-Lipschitz coordinatewise near the chart. -/
theorem abs_liftHalf_sub_le {a b : AddCircle (16 : ℝ)} (hb : |liftHalf 16 b| ≤ 6)
    (h : dist a b ≤ 1) : |liftHalf 16 a - liftHalf 16 b| ≤ dist a b := by
  have ha : |liftHalf 16 a| ≤ 8 := by
    rw [abs_liftHalf]; exact (AddCircle.norm_le_half_period 16 (by norm_num)).trans (by norm_num)
  have ha' := abs_le.mp ha
  have hb' := abs_le.mp hb
  have hnorm : ‖((liftHalf 16 a - liftHalf 16 b : ℝ) : AddCircle (16 : ℝ))‖ = dist a b := by
    rw [AddCircle.coe_sub, coe_liftHalf, coe_liftHalf, dist_eq_norm]
  have ht : -14 ≤ liftHalf 16 a - liftHalf 16 b ∧ liftHalf 16 a - liftHalf 16 b ≤ 14 :=
    ⟨by linarith, by linarith⟩
  generalize liftHalf 16 a - liftHalf 16 b = t at hnorm ht ⊢
  have hcoe : ∀ u : ℝ, |u| ≤ 8 → ‖((u : ℝ) : AddCircle (16 : ℝ))‖ = |u| := fun u hu ↦
    (AddCircle.norm_coe_eq_abs_iff 16 (by norm_num)).mpr (by norm_num; linarith)
  rcases le_or_gt |t| 8 with h8 | h8
  · rw [← hnorm, hcoe t h8]
  · exfalso
    rcases lt_abs.mp h8 with h₁ | h₁
    · have e := AddCircle.coe_add_period (16 : ℝ) (t - 16)
      rw [sub_add_cancel] at e
      rw [e, hcoe _ (by rw [abs_le]; constructor <;> linarith),
        abs_of_neg (by linarith)] at hnorm
      linarith
    · have e := AddCircle.coe_add_period (16 : ℝ) t
      rw [← e, hcoe _ (by rw [abs_le]; constructor <;> linarith),
        abs_of_pos (by linarith)] at hnorm
      linarith

theorem norm_liftVec_sub_le {x y : Fin n → AddCircle (16 : ℝ)} (hy : ‖liftVec 16 y‖ ≤ 6)
    (h : dist x y ≤ 1) : ‖liftVec 16 x - liftVec 16 y‖ ≤ √n * dist x y := by
  rw [EuclideanSpace.norm_eq, ← Real.sqrt_sq dist_nonneg, ← Real.sqrt_mul (Nat.cast_nonneg _)]
  refine Real.sqrt_le_sqrt ?_
  calc ∑ k, ‖(liftVec 16 x - liftVec 16 y) k‖ ^ 2 ≤ ∑ _k : Fin n, dist x y ^ 2 := by
        refine Finset.sum_le_sum fun k _ ↦ ?_
        rw [Real.norm_eq_abs]
        refine pow_le_pow_left₀ (abs_nonneg _) ?_ 2
        have hk := dist_le_pi_dist x y k
        exact (abs_liftHalf_sub_le ((abs_coord_le_norm (liftVec 16 y) k).trans hy)
          (hk.trans h)).trans hk
    _ = n * dist x y ^ 2 := by simp

/-- `ρ̃` read in the chart. -/
def rhoChart (v : EuclideanSpace ℝ (Fin n)) : EuclideanSpace ℂ (Fin d.m) := d.ρtilde (d.φ.symm v)

/-- (7.7) in the chart: `ρ̃(a v) = χ(a) ρ̃(v)`. -/
theorem rhoChart_chartAct {a : ℤ_[p]} (ha : a ∈ d.H) {v : EuclideanSpace ℝ (Fin n)}
    (hv : ‖v‖ ≤ 2) : d.rhoChart (d.chartAct a v) = (padicChar p d.j a : ℂ) • d.rhoChart v := by
  rw [rhoChart, d.symm_chartAct ha hv, d.ρtilde_vadd a ha]; rfl

end HSFormal.FixedData

end
end

end _Consolidated_005

-- Source: HSFormal.Cubical.ChainModelCore
section _Consolidated_006

@[expose] public section

/-!
# The chain models: `a_g`, `B_{g,h}`, `U_g` on the torus grid (cubical module C6, part 2)

For a mesh `m` (`η = 16/m`) satisfying the validity condition `Good m` (all boxes proper), and
`a, b, c ∈ H`:

* `aT a` (`= a_h` of design §2.4, via `ApproxParams.hom`): carrier radius `RA m · η`
  (`aT_dist`), `a_0 = 1` (`aT_zero`), `aT a z = z` (`aT_z`, (8.4)), `ε a = ε` (`aT_aug`).
* `BT a b c : a_a a_b ≃ a_c` (8.5) for every `c`: carried by the box with **per-coordinate**
  radii `⌈ψ_k/η⌉ + SB + deg·sB` around `ĥ_c(centre)`, `ψ_k = d((ĥ_a ĥ_b x)_k, (ĥ_c x)_k)`
  (`BT_dist`).  Per-coordinate radii keep the `ℓ²` size of the carrier `≤ |ĥ_aĥ_b x - ĥ_c x|₂ +
  √n·o(1)`; a sup-ball of radius `ψ_∞` would have `ℓ²` size `√n ψ_∞`, which for large `n`
  reaches the nonconstant locus of `f` from the cutoff annulus.
* `UT a : a φ a^* ≃ φ` (8.6) on `T^{n-*}`, carried in sup boxes around the cell
  (`UT_dist`, radius `TU m · η`; the radius `≥ 2μ + Ω(η) + 2η` of `cubical-review.md` fix 1).

`Good m` holds for all large `m` (`eventually_good`): the radii in metric units tend to `0`
(`RA`, `SB`, `sB`, `TU`) or to `3D < 8` (`TB`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

set_option linter.unusedSectionVars false

open Filter Metric Topology Set Matrix
open HSFormal.Cubical HSFormal.Cubical.BasedComplex
open scoped Kronecker

namespace HSFormal.FixedData

variable {p : ℕ} [Fact p.Prime] {n : ℕ} {M : Type*} [TopologicalSpace M] [AddAction ℤ_[p] M]
  (d : FixedData p n M)

/-! ### Grid units -/

/-- `x` in grid units, rounded up. -/
def gu (m : ℕ) (x : ℝ) : ℕ := ⌈x / mesh 16 m⌉₊

theorem mesh_nonneg (m : ℕ) : 0 ≤ mesh 16 m := div_nonneg (by norm_num) (Nat.cast_nonneg _)

theorem le_gu_mul (m : ℕ) [NeZero m] (x : ℝ) : x ≤ gu m x * mesh 16 m := by
  have := Nat.le_ceil (x / mesh 16 m)
  rwa [div_le_iff₀ (mesh_pos 16 m)] at this

theorem gu_mul_le (m : ℕ) {x : ℝ} (hx : 0 ≤ x) : (gu m x : ℝ) * mesh 16 m ≤ x + mesh 16 m := by
  rcases (mesh_nonneg m).eq_or_lt with h | h
  · rw [← h]; simp [hx]
  · have := (Nat.ceil_lt_add_one (div_nonneg hx h.le)).le
    rw [gu]
    calc (⌈x / mesh 16 m⌉₊ : ℝ) * mesh 16 m ≤ (x / mesh 16 m + 1) * mesh 16 m :=
          mul_le_mul_of_nonneg_right this h.le
      _ = x + mesh 16 m := by field_simp

theorem gu_mono (m : ℕ) {x y : ℝ} (h : x ≤ y) : gu m x ≤ gu m y :=
  Nat.ceil_mono (div_le_div_of_nonneg_right h (mesh_nonneg m))

theorem lt_of_mul_mesh_lt {m N : ℕ} [NeZero m] (h : (N : ℝ) * mesh 16 m < 16) : N < m := by
  have : (N : ℝ) * mesh 16 m < m * mesh 16 m := by rwa [mul_comm (m : ℝ), mesh_mul]
  exact_mod_cast lt_of_mul_lt_mul_right this (mesh_nonneg m)

/-! ### The radii, in grid units -/

section Radii

variable [ContinuousVAdd ℤ_[p] M] (m : ℕ)

/-- Radius step of `a_g` per degree: `ω(η/2) + η ≤ sA η`. -/
def sA : ℕ := gu m (d.hatModulus (mesh 16 m / 2)) + 1

/-- Carrier radius of `a_g`: `R₀ + n sA + 1` with `R₀ = 2`. -/
def RA : ℕ := 2 + n * d.sA m + 1

/-- Radius of the box `[-2, 2]ⁿ ⊇ B(0, 3/2)` used for (8.4). -/
def RQ : ℕ := gu m 2

/-- Base radius of `B_{g,h}`. -/
def SB : ℕ := d.RA m + gu m (d.hatModulus (d.RA m * mesh 16 m)) + 1

/-- Radius step of `B_{g,h}` per degree. -/
def sB : ℕ := gu m (2 * d.hatModulus (mesh 16 m / 2) + d.hatModulus (d.hatModulus (mesh 16 m / 2))) + 2

/-- Maximal radius of `B_{g,h}` (`ψ ≤ 3D`). -/
def TB : ℕ := gu m (3 * d.D) + d.SB m + n * d.sB m + 1

/-- Base radius of `U_g` (`≥ 2μ + ω(η/2) + 2η`, review fix 1). -/
def SU : ℕ := 2 * d.RA m + gu m (d.hatModulus (mesh 16 m / 2)) + 2

/-- Maximal radius of `U_g`. -/
def TU : ℕ := d.SU m + 2 * n

/-- **Validity of the mesh**: every box is proper, and `[-2,2]ⁿ` contains the moved region. -/
structure Good : Prop where
  hA : 2 * (2 + n * d.sA m) + 1 < m
  hQ : 3 / 2 + d.D + (d.RA m + 2) * mesh 16 m ≤ 2
  hQm : 2 * RQ m + 1 < m
  hB : 2 * d.TB m + 1 < m
  hU : 2 * d.TU m + 1 < m
  hη : mesh 16 m ≤ 1 / 4

end Radii

/-! ### Eventual validity -/

section Eventually

variable [ContinuousVAdd ℤ_[p] M]

theorem tendsto_mesh_atTop : Tendsto (fun m : ℕ ↦ mesh 16 m) atTop (𝓝 0) :=
  tendsto_mesh 16 tendsto_id

theorem hatModulus_nonneg' (m : ℕ) : 0 ≤ d.hatModulus (mesh 16 m / 2) :=
  d.hatModulus_nonneg (by linarith [mesh_nonneg m])

theorem tendsto_ω₁ : Tendsto (fun m : ℕ ↦ d.hatModulus (mesh 16 m / 2)) atTop (𝓝 0) :=
  d.tendsto_hatModulus (fun m ↦ by linarith [mesh_nonneg m]) (by
    simpa using tendsto_mesh_atTop.div_const 2)

theorem sA_mul_le (m : ℕ) :
    (d.sA m : ℝ) * mesh 16 m ≤ d.hatModulus (mesh 16 m / 2) + 2 * mesh 16 m := by
  have := gu_mul_le m (d.hatModulus_nonneg' m)
  rw [sA]; push_cast; linarith

theorem RA_mul_le (m : ℕ) :
    (d.RA m : ℝ) * mesh 16 m ≤ 3 * mesh 16 m + n * (d.hatModulus (mesh 16 m / 2) + 2 * mesh 16 m) := by
  have := d.sA_mul_le m
  rw [RA]; push_cast
  nlinarith [mesh_nonneg m, (Nat.cast_nonneg n : (0 : ℝ) ≤ n)]

theorem tendsto_RA : Tendsto (fun m : ℕ ↦ 3 * mesh 16 m + n * (d.hatModulus (mesh 16 m / 2) +
    2 * mesh 16 m)) atTop (𝓝 0) := by
  have h := ((tendsto_mesh_atTop.const_mul 3).add (((d.tendsto_ω₁).add
    (tendsto_mesh_atTop.const_mul 2)).const_mul (n : ℝ)))
  simpa using h

theorem RA_mul_nonneg (m : ℕ) : 0 ≤ (d.RA m : ℝ) * mesh 16 m :=
  mul_nonneg (Nat.cast_nonneg _) (mesh_nonneg m)

theorem tendsto_RA_mul : Tendsto (fun m : ℕ ↦ (d.RA m : ℝ) * mesh 16 m) atTop (𝓝 0) :=
  tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds d.tendsto_RA d.RA_mul_nonneg
    d.RA_mul_le

theorem SB_mul_le (m : ℕ) : (d.SB m : ℝ) * mesh 16 m ≤
    d.RA m * mesh 16 m + d.hatModulus (d.RA m * mesh 16 m) + 2 * mesh 16 m := by
  have := gu_mul_le m (d.hatModulus_nonneg (d.RA_mul_nonneg m))
  rw [SB]; push_cast; linarith

theorem sB_mul_le (m : ℕ) : (d.sB m : ℝ) * mesh 16 m ≤
    2 * d.hatModulus (mesh 16 m / 2) + d.hatModulus (d.hatModulus (mesh 16 m / 2)) +
      3 * mesh 16 m := by
  have := gu_mul_le m (x := 2 * d.hatModulus (mesh 16 m / 2) +
    d.hatModulus (d.hatModulus (mesh 16 m / 2))) (by
      have := d.hatModulus_nonneg (d.hatModulus_nonneg' m)
      linarith [d.hatModulus_nonneg' m])
  rw [sB]; push_cast; linarith

theorem tendsto_SB : Tendsto (fun m : ℕ ↦ d.RA m * mesh 16 m + d.hatModulus (d.RA m * mesh 16 m) +
    2 * mesh 16 m) atTop (𝓝 0) := by
  simpa using (d.tendsto_RA_mul.add (d.tendsto_hatModulus d.RA_mul_nonneg d.tendsto_RA_mul)).add
    (tendsto_mesh_atTop.const_mul 2)

theorem tendsto_sB : Tendsto (fun m : ℕ ↦ 2 * d.hatModulus (mesh 16 m / 2) +
    d.hatModulus (d.hatModulus (mesh 16 m / 2)) + 3 * mesh 16 m) atTop (𝓝 0) := by
  simpa using ((d.tendsto_ω₁.const_mul 2).add (d.tendsto_hatModulus d.hatModulus_nonneg'
    d.tendsto_ω₁)).add (tendsto_mesh_atTop.const_mul 3)

theorem SU_mul_le (m : ℕ) : (d.SU m : ℝ) * mesh 16 m ≤
    2 * (d.RA m * mesh 16 m) + d.hatModulus (mesh 16 m / 2) + 3 * mesh 16 m := by
  have := gu_mul_le m (d.hatModulus_nonneg' m)
  rw [SU]; push_cast; linarith

/-- The upper bound of `TB η`, tending to `3D`. -/
def TBbound (m : ℕ) : ℝ :=
  3 * d.D + mesh 16 m + (d.RA m * mesh 16 m + d.hatModulus (d.RA m * mesh 16 m) + 2 * mesh 16 m)
    + n * (2 * d.hatModulus (mesh 16 m / 2) + d.hatModulus (d.hatModulus (mesh 16 m / 2)) +
      3 * mesh 16 m) + mesh 16 m

theorem TB_mul_le (m : ℕ) : (d.TB m : ℝ) * mesh 16 m ≤ d.TBbound m := by
  have h₁ := gu_mul_le m (x := 3 * d.D) (by linarith [d.D_nonneg])
  have h₂ := d.SB_mul_le m
  have h₃ := d.sB_mul_le m
  rw [TB, TBbound]; push_cast
  nlinarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]

theorem tendsto_TBbound : Tendsto d.TBbound atTop (𝓝 (3 * d.D)) := by
  have := ((((tendsto_const_nhds (x := 3 * d.D)).add tendsto_mesh_atTop).add d.tendsto_SB).add
    (d.tendsto_sB.const_mul (n : ℝ))).add tendsto_mesh_atTop
  simp only [mul_zero, add_zero] at this
  exact this

/-- The upper bound of `TU η`, tending to `0`. -/
def TUbound (m : ℕ) : ℝ :=
  2 * (d.RA m * mesh 16 m) + d.hatModulus (mesh 16 m / 2) + 3 * mesh 16 m + 2 * n * mesh 16 m

theorem TU_mul_le (m : ℕ) : (d.TU m : ℝ) * mesh 16 m ≤ d.TUbound m := by
  have := d.SU_mul_le m
  rw [TU, TUbound]; push_cast; nlinarith

theorem tendsto_TUbound : Tendsto d.TUbound atTop (𝓝 0) := by
  have := (((d.tendsto_RA_mul.const_mul 2).add d.tendsto_ω₁).add
    (tendsto_mesh_atTop.const_mul 3)).add (tendsto_mesh_atTop.const_mul (2 * (n : ℝ)))
  simp only [mul_zero, add_zero] at this
  exact this

theorem eventually_lt_of_mul {N : ℕ → ℕ} {B : ℕ → ℝ} {c : ℝ} (hc : c < 16)
    (hB : Tendsto B atTop (𝓝 c)) (hN : ∀ m, (N m : ℝ) * mesh 16 m ≤ B m) :
    ∀ᶠ m in atTop, N m < m := by
  filter_upwards [hB.eventually (gt_mem_nhds hc), eventually_gt_atTop 0] with m hm hm0
  have : NeZero m := ⟨hm0.ne'⟩
  exact lt_of_mul_mesh_lt ((hN m).trans_lt hm)

/-- **`Good m` for all large `m`.** -/
theorem eventually_good : ∀ᶠ m in atTop, d.Good m := by
  have hD := d.D_lt
  have hD0 := d.D_nonneg
  have hA : ∀ᶠ m in atTop, 2 * (2 + n * d.sA m) + 1 < m := by
    refine eventually_lt_of_mul (c := 0) (by norm_num)
      (B := fun m ↦ 5 * mesh 16 m + 2 * n * (d.hatModulus (mesh 16 m / 2) + 2 * mesh 16 m)) ?_
      fun m ↦ ?_
    · simpa using (tendsto_mesh_atTop.const_mul 5).add
        ((d.tendsto_ω₁.add (tendsto_mesh_atTop.const_mul 2)).const_mul (2 * (n : ℝ)))
    · have := d.sA_mul_le m
      push_cast
      nlinarith [mesh_nonneg m, (Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
  have hQ : ∀ᶠ m in atTop, 3 / 2 + d.D + (d.RA m + 2) * mesh 16 m ≤ 2 := by
    have : Tendsto (fun m : ℕ ↦ (d.RA m : ℝ) * mesh 16 m + 2 * mesh 16 m) atTop (𝓝 0) := by
      simpa using d.tendsto_RA_mul.add (tendsto_mesh_atTop.const_mul 2)
    filter_upwards [this.eventually (ge_mem_nhds (show (0 : ℝ) < 1 / 2 - d.D by linarith))]
      with m hm
    nlinarith
  have hQm : ∀ᶠ m in atTop, 2 * RQ m + 1 < m := by
    refine eventually_lt_of_mul (c := 4) (by norm_num) (B := fun m ↦ 4 + 3 * mesh 16 m) ?_
      fun m ↦ ?_
    · simpa using (tendsto_mesh_atTop.const_mul 3).const_add 4
    · have := gu_mul_le m (x := 2) (by norm_num)
      rw [RQ]; push_cast; nlinarith
  have hB : ∀ᶠ m in atTop, 2 * d.TB m + 1 < m := by
    refine eventually_lt_of_mul (c := 6 * d.D) (by linarith)
      (B := fun m ↦ 2 * d.TBbound m + mesh 16 m) ?_ fun m ↦ ?_
    · simpa [show 2 * (3 * d.D) = 6 * d.D by ring] using
        (d.tendsto_TBbound.const_mul 2).add tendsto_mesh_atTop
    · have := d.TB_mul_le m; push_cast; nlinarith
  have hU : ∀ᶠ m in atTop, 2 * d.TU m + 1 < m := by
    refine eventually_lt_of_mul (c := 0) (by norm_num)
      (B := fun m ↦ 2 * d.TUbound m + mesh 16 m) ?_ fun m ↦ ?_
    · simpa using (d.tendsto_TUbound.const_mul 2).add tendsto_mesh_atTop
    · have := d.TU_mul_le m; push_cast; nlinarith
  have hη : ∀ᶠ m in atTop, mesh 16 m ≤ 1 / 4 :=
    tendsto_mesh_atTop.eventually (ge_mem_nhds (by norm_num))
  filter_upwards [hA, hQ, hQm, hB, hU, hη] with m h₁ h₂ h₃ h₄ h₅ h₆
  exact ⟨h₁, h₂, h₃, h₄, h₅, h₆⟩

end Eventually


/-! ### Augmentations of products -/

theorem sum_aug_mul {C D E : BasedComplex} (u : Matrix E.X D.X ℚ) (v : Matrix D.X C.X ℚ)
    (w : D.X → ℚ) (hu : ∀ κ, ∑ ρ, E.aug ρ * u ρ κ = w κ) (σ : C.X) :
    ∑ ρ, E.aug ρ * (u * v) ρ σ = ∑ κ, w κ * v κ σ := by
  simp only [Matrix.mul_apply, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun κ _ ↦ ?_
  rw [← hu κ, Finset.sum_mul]
  exact Finset.sum_congr rfl fun _ _ ↦ by ring

/-! ### The maps and homotopies on `Tⁿ_m` -/

section Torus

variable [ContinuousVAdd ℤ_[p] M] {m : ℕ} [NeZero m] (hG : d.Good m)

/-- The parameters of `a_a`: `R₀ = 2`, `s = sA`. -/
def approxParams {a : ℤ_[p]} (ha : a ∈ d.H) : ApproxParams 16 m n (d.hatT a) where
  R₀ := 2
  s := d.sA m
  two_le := le_rfl
  hs x y hxy := by
    have h₁ := d.dist_hatT_le_hatModulus ha hxy
    have h₂ := le_gu_mul m (d.hatModulus (mesh 16 m / 2))
    rw [sA]; push_cast; linarith
  hm := hG.hA

/-- **`a_a`**, the cellular approximation of `ĥ_a` on `Tⁿ_m` (design §2.4). -/
def aT {a : ℤ_[p]} (ha : a ∈ d.H) : Hom (torus m n) (torus m n) := (d.approxParams hG ha).hom

/-- The carrier bound `μ = RA η` of `a_a`. -/
theorem aT_dist {a : ℤ_[p]} (ha : a ∈ d.H) {ρ σ : (torus m n).X} (h : (d.aT hG ha).f ρ σ ≠ 0) :
    dist (torus.center 16 m n ρ) (d.hatT a (torus.center 16 m n σ)) ≤ d.RA m * mesh 16 m := by
  have := (d.approxParams hG ha).hom_dist h
  simpa [approxParams, RA] using this

/-- **`a_0 = 1` exactly.** -/
theorem aT_zero (h0 : (0 : ℤ_[p]) ∈ d.H) : d.aT hG h0 = Hom.id (torus m n) :=
  (d.approxParams hG h0).hom_eq_id (d.hatT_zero)

theorem aT_aug {a : ℤ_[p]} (ha : a ∈ d.H) (σ : (torus m n).X) :
    ∑ ρ, (torus m n).aug ρ * (d.aT hG ha).f ρ σ = (torus m n).aug σ :=
  (d.approxParams hG ha).hom_aug σ

theorem norm_coord_le_of_norm_liftVec_le {x : Fin n → AddCircle (16 : ℝ)} {r : ℝ}
    (hx : ‖liftVec 16 x‖ ≤ r) (k : Fin n) : dist (x k) 0 ≤ r := by
  rw [dist_zero_right, ← abs_liftHalf]
  exact (abs_coord_le_norm (liftVec 16 x) k).trans hx

/-- **(8.4) `a_a z = z` exactly**, by the local argument (design F18): off `FixCell`, everything
lies in the box `[-2, 2]ⁿ`, where the `n`-cycle `a z - z` must vanish. -/
theorem aT_z {a : ℤ_[p]} (ha : a ∈ d.H) : (d.aT hG ha).f *ᵥ torus.z m n = torus.z m n := by
  have hη := mesh_pos 16 m
  have hQ := hG.hQ
  have hη4 := hG.hη
  have h2 : (2 : ℝ) ≤ RQ m * mesh 16 m := le_gu_mul m 2
  refine (d.approxParams hG ha).hom_mulVec_cycle (torus.isCycle_z m n)
    (torus.ballBoxContraction 16 m n 0 (fun _ ↦ RQ m) fun _ ↦ hG.hQm) fun σ hσ ↦ ?_
  obtain ⟨x, hx, hne⟩ : ∃ x ∈ (torus.geometry 16 m n).carrier σ, d.hatT a x ≠ x := by
    by_contra h; push Not at h; exact hσ h
  have hx32 : ‖liftVec 16 x‖ < 3 / 2 := by
    by_contra h; exact hne (d.hatT_of_ge (not_lt.mp h))
  have hcx := torus.dist_center_le_of_mem 16 m n hx
  have hσk : ∀ k, dist (torus.center 16 m n σ k) 0 ≤ mesh 16 m / 2 + 3 / 2 := fun k ↦ by
    have := norm_coord_le_of_norm_liftVec_le hx32.le k
    have := dist_le_pi_dist x (torus.center 16 m n σ) k
    linarith [dist_triangle (torus.center 16 m n σ k) (x k) 0, dist_comm (x k)
      (torus.center 16 m n σ k)]
  refine ⟨torus.ballBox_of_dist (fun _ ↦ hG.hQm) fun k ↦ ?_, fun ρ hρ ↦
    torus.ballBox_of_dist (fun _ ↦ hG.hQm) fun k ↦ ?_⟩
  · simp only [Pi.zero_apply] at hσk ⊢
    linarith [hσk k]
  · have h₁ := dist_le_pi_dist _ _ k |>.trans (d.aT_dist hG ha hρ)
    have h₂ := dist_le_pi_dist _ _ k |>.trans (d.dist_hatT_le ha (torus.center 16 m n σ))
    simp only [Pi.zero_apply] at hσk ⊢
    linarith [hσk k, dist_triangle (torus.center 16 m n ρ k)
      (d.hatT a (torus.center 16 m n σ) k) 0, dist_triangle (d.hatT a (torus.center 16 m n σ) k)
      (torus.center 16 m n σ k) 0]

/-! #### `B` -/

/-- The coordinate track lengths `ψ_k(x) = d((ĥ_a ĥ_b x)_k, (ĥ_c x)_k)`. -/
def psi (a b c : ℤ_[p]) (x : Fin n → AddCircle (16 : ℝ)) (k : Fin n) : ℝ :=
  dist (d.hatT a (d.hatT b x) k) (d.hatT c x k)

theorem psi_nonneg (a b c : ℤ_[p]) (x : Fin n → AddCircle (16 : ℝ)) (k : Fin n) :
    0 ≤ d.psi a b c x k := dist_nonneg

theorem dist_hatT_hatT_le {a b c : ℤ_[p]} (ha : a ∈ d.H) (hb : b ∈ d.H) (hc : c ∈ d.H)
    (x : Fin n → AddCircle (16 : ℝ)) : dist (d.hatT a (d.hatT b x)) (d.hatT c x) ≤ 3 * d.D := by
  have := dist_triangle4 (d.hatT a (d.hatT b x)) (d.hatT b x) x (d.hatT c x)
  linarith [d.dist_hatT_le ha (d.hatT b x), d.dist_hatT_le hb x, d.dist_hatT_le hc x,
    dist_comm x (d.hatT c x)]

theorem psi_le {a b c : ℤ_[p]} (ha : a ∈ d.H) (hb : b ∈ d.H) (hc : c ∈ d.H)
    (x : Fin n → AddCircle (16 : ℝ)) (k : Fin n) : d.psi a b c x k ≤ 3 * d.D :=
  (dist_le_pi_dist _ _ k).trans (d.dist_hatT_hatT_le ha hb hc x)

/-- The per-coordinate radii of the box of `B_{a,b;c}` at a cell. -/
def rB (a b c : ℤ_[p]) (σ : (torus m n).X) : Fin n → ℕ :=
  fun k ↦ gu m (d.psi a b c (torus.center 16 m n σ) k) + d.SB m + (torus m n).deg σ * d.sB m

include hG in
theorem rB_lt {a b c : ℤ_[p]} (ha : a ∈ d.H) (hb : b ∈ d.H) (hc : c ∈ d.H) (σ : (torus m n).X)
    (k : Fin n) : 2 * d.rB a b c σ k + 1 < m := by
  have h₁ := gu_mono m (d.psi_le ha hb hc (torus.center 16 m n σ) k)
  have h₂ : (torus m n).deg σ * d.sB m ≤ n * d.sB m := Nat.mul_le_mul_right _ (torus.dimLE m n σ)
  have := hG.hB
  simp only [rB, TB] at *
  omega

theorem rB_nest {a b c : ℤ_[p]} (ha : a ∈ d.H) (hb : b ∈ d.H) (hc : c ∈ d.H)
    {τ σ : (torus m n).X} (h : (torus m n).d τ σ ≠ 0) (k : Fin n) :
    d.rB a b c τ k ≤ d.rB a b c σ k ∧
      dist (d.hatT c (torus.center 16 m n τ) k) (d.hatT c (torus.center 16 m n σ) k) +
        d.rB a b c τ k * mesh 16 m + mesh 16 m ≤ d.rB a b c σ k * mesh 16 m := by
  have hη := mesh_pos 16 m
  have hdeg := (torus m n).d_deg τ σ h
  set x := torus.center 16 m n τ
  set y := torus.center 16 m n σ
  have hxy : dist x y ≤ mesh 16 m / 2 := torus.dist_center_le_of_d h
  set ω₁ := d.hatModulus (mesh 16 m / 2)
  have hb₁ : dist (d.hatT b x) (d.hatT b y) ≤ ω₁ := d.dist_hatT_le_hatModulus hb hxy
  have hc₁ : dist (d.hatT c x) (d.hatT c y) ≤ ω₁ := d.dist_hatT_le_hatModulus hc hxy
  have ha₂ : dist (d.hatT a (d.hatT b x)) (d.hatT a (d.hatT b y)) ≤ d.hatModulus ω₁ :=
    d.dist_hatT_le_hatModulus ha hb₁
  have hψ : d.psi a b c x k ≤ d.psi a b c y k + d.hatModulus ω₁ + ω₁ := by
    have e₁ := dist_le_pi_dist _ _ k |>.trans ha₂
    have e₂ := dist_le_pi_dist _ _ k |>.trans hc₁
    have := dist_triangle4 (d.hatT a (d.hatT b x) k) (d.hatT a (d.hatT b y) k) (d.hatT c y k)
      (d.hatT c x k)
    simp only [psi]
    linarith [dist_comm (d.hatT c y k) (d.hatT c x k)]
  have hsB : 2 * ω₁ + d.hatModulus ω₁ + 2 * mesh 16 m ≤ d.sB m * mesh 16 m := by
    have := le_gu_mul m (2 * ω₁ + d.hatModulus ω₁)
    rw [sB]; push_cast; linarith
  have hg₁ := gu_mul_le m (d.psi_nonneg a b c x k)
  have hg₂ := le_gu_mul m (d.psi a b c y k)
  have hck := dist_le_pi_dist _ _ k |>.trans hc₁
  have key : dist (d.hatT c x k) (d.hatT c y k) + d.rB a b c τ k * mesh 16 m + mesh 16 m ≤
      d.rB a b c σ k * mesh 16 m := by
    simp only [rB, hdeg]
    push_cast
    nlinarith
  refine ⟨?_, key⟩
  have : (d.rB a b c τ k : ℝ) * mesh 16 m < d.rB a b c σ k * mesh 16 m := by
    linarith [dist_nonneg (x := d.hatT c x k) (y := d.hatT c y k)]
  exact_mod_cast (lt_of_mul_lt_mul_right this hη.le).le

/-- **`B_{a,b;c} : a_a a_b ≃ a_c`** (8.5), an exact homotopy carried by the boxes `rB`. -/
def BT {a b c : ℤ_[p]} (ha : a ∈ d.H) (hb : b ∈ d.H) (hc : c ∈ d.H) :
    Htpy ((d.aT hG ha).comp (d.aT hG hb)) (d.aT hG hc) :=
  boxHtpy _ _ (fun σ ↦ d.hatT c (torus.center 16 m n σ)) (d.rB a b c) (d.rB_lt hG ha hb hc)
    (fun τ σ h k ↦ d.rB_nest ha hb hc h k)
    (fun ρ σ h ↦ by
      have hη := mesh_pos 16 m
      obtain ⟨κ, h₁, h₂⟩ := exists_mul_apply_ne_zero h
      have e₁ := d.aT_dist hG hb h₂
      have e₂ := d.aT_dist hG ha h₁
      have e₃ := d.dist_hatT_le_hatModulus ha e₁
      refine torus.ballBox_of_dist (d.rB_lt hG ha hb hc σ) fun k ↦ ?_
      have hSB : d.RA m * mesh 16 m + d.hatModulus (d.RA m * mesh 16 m) + mesh 16 m ≤
          d.SB m * mesh 16 m := by
        have := le_gu_mul m (d.hatModulus (d.RA m * mesh 16 m))
        rw [SB]; push_cast; linarith
      have hg := le_gu_mul m (d.psi a b c (torus.center 16 m n σ) k)
      have hdist := dist_le_pi_dist (torus.center 16 m n ρ)
        (d.hatT a (d.hatT b (torus.center 16 m n σ))) k
      have := dist_triangle (torus.center 16 m n ρ k) (d.hatT a (torus.center 16 m n κ) k)
        (d.hatT a (d.hatT b (torus.center 16 m n σ)) k)
      have := dist_triangle (torus.center 16 m n ρ k)
        (d.hatT a (d.hatT b (torus.center 16 m n σ)) k) (d.hatT c (torus.center 16 m n σ) k)
      have hρκ := dist_le_pi_dist _ _ k |>.trans e₂
      have hκσ := dist_le_pi_dist _ _ k |>.trans e₃
      have hψ : dist (d.hatT a (d.hatT b (torus.center 16 m n σ)) k)
          (d.hatT c (torus.center 16 m n σ) k) = d.psi a b c (torus.center 16 m n σ) k := rfl
      simp only [rB]
      push_cast
      have : (0 : ℝ) ≤ (torus m n).deg σ * d.sB m * mesh 16 m := by positivity
      nlinarith)
    (fun ρ σ h ↦ by
      have hη := mesh_pos 16 m
      have e : ∀ k, dist (torus.center 16 m n ρ k) (d.hatT c (torus.center 16 m n σ) k) ≤
          d.RA m * mesh 16 m := fun k ↦ (dist_le_pi_dist _ _ k).trans (d.aT_dist hG hc h)
      refine torus.ballBox_of_dist (d.rB_lt hG ha hb hc σ) fun k ↦ ?_
      have hg := (Nat.cast_nonneg (gu m (d.psi a b c (torus.center 16 m n σ) k)) : (0 : ℝ) ≤ _)
      have : (d.RA m + 1 : ℝ) ≤ d.SB m := by rw [SB]; push_cast; linarith [(Nat.cast_nonneg
        (gu m (d.hatModulus (d.RA m * mesh 16 m))) : (0 : ℝ) ≤ _)]
      have := e k
      simp only [rB]
      push_cast
      have : (0 : ℝ) ≤ (torus m n).deg σ * d.sB m * mesh 16 m := by positivity
      nlinarith)
    (fun σ _ ↦ by
      rw [Hom.comp_f, sum_aug_mul _ _ _ (d.aT_aug hG ha), d.aT_aug hG hc]
      exact d.aT_aug hG hb σ)

/-- The carrier bound of `B`: within `ψ_k + (SB + n sB + 2) η` of `ĥ_c(centre σ)`, per
coordinate. -/
theorem BT_dist {a b c : ℤ_[p]} (ha : a ∈ d.H) (hb : b ∈ d.H) (hc : c ∈ d.H)
    {ρ σ : (torus m n).X} (h : (d.BT hG ha hb hc).h ρ σ ≠ 0) (k : Fin n) :
    dist (torus.center 16 m n ρ k) (d.hatT c (torus.center 16 m n σ) k) ≤
      d.psi a b c (torus.center 16 m n σ) k + (d.SB m + n * d.sB m + 2) * mesh 16 m := by
  have hη := mesh_pos 16 m
  unfold BT at h
  have h₁ := boxHtpy_dist h k
  have h₂ := gu_mul_le m (d.psi_nonneg a b c (torus.center 16 m n σ) k)
  have h₃ : ((torus m n).deg σ : ℝ) * d.sB m ≤ n * d.sB m := by
    have := torus.dimLE m n σ
    gcongr
  simp only [rB] at h₁
  push_cast at h₁
  nlinarith


/-! #### `U` -/

omit [ContinuousVAdd ℤ_[p] M] in
theorem phiT_dist {ρ σ : (torus m n).X} (h : (torus.duality m n).hom.f ρ σ ≠ 0) :
    dist (torus.center 16 m n ρ) (torus.center 16 m n σ) ≤ mesh 16 m / 2 := by
  have := (edist_le_prop h).trans (torus.propLE 16 m n).hom
  rwa [edist_dist, ENNReal.ofReal_le_ofReal_iff (by linarith [mesh_pos 16 m])] at this

/-- The radii of the boxes of `U`, decreasing with the degree (the source is `T^{n-*}`). -/
def rU (σ : (torus m n).X) : Fin n → ℕ := fun _ ↦ d.SU m + (n - (torus m n).deg σ) * 2

include hG in
theorem rU_lt (σ : (torus m n).X) (k : Fin n) : 2 * d.rU σ k + 1 < m := by
  have := hG.hU
  simp only [rU, TU] at *
  omega

/-- The map `a φ a^*` of (8.6). -/
def aphia {a : ℤ_[p]} (ha : a ∈ d.H) :
    Hom ((torus m n).dual n (torus.dimLE m n)) (torus m n) :=
  ((d.aT hG ha).comp (torus.duality m n).hom).comp
    ((d.aT hG ha).dual n (torus.dimLE m n) (torus.dimLE m n))

theorem aphia_dist {a : ℤ_[p]} (ha : a ∈ d.H) {ρ σ : (torus m n).X}
    (h : (d.aphia hG ha).f ρ σ ≠ 0) :
    dist (torus.center 16 m n ρ) (torus.center 16 m n σ) ≤
      2 * (d.RA m * mesh 16 m) + d.hatModulus (mesh 16 m / 2) := by
  simp only [aphia, Hom.comp_f, Hom.dual_f] at h
  obtain ⟨κ, h₁, h₂⟩ := exists_mul_apply_ne_zero h
  obtain ⟨l₀, h₃, h₄⟩ := exists_mul_apply_ne_zero h₁
  rw [transpose_apply] at h₂
  have e₁ := d.aT_dist hG ha h₃
  have e₂ := phiT_dist h₄
  have e₃ := d.dist_hatT_le_hatModulus ha e₂
  have e₄ := d.aT_dist hG ha h₂
  linarith [dist_triangle4 (torus.center 16 m n ρ) (d.hatT a (torus.center 16 m n l₀))
    (d.hatT a (torus.center 16 m n κ)) (torus.center 16 m n σ),
    dist_comm (d.hatT a (torus.center 16 m n κ)) (torus.center 16 m n σ)]

/-- **`U_a : a φ a^* ≃ φ`** (8.6), an exact homotopy carried in boxes around the cells; the
degree-`0` augmentations agree by `ε φ = ⟨-, z⟩` and (8.4). -/
def UT {a : ℤ_[p]} (ha : a ∈ d.H) : Htpy (d.aphia hG ha) (torus.duality m n).hom :=
  boxHtpy (C := (torus m n).dual n (torus.dimLE m n)) _ _ (fun σ ↦ torus.center 16 m n σ) d.rU
    (d.rU_lt hG)
    (fun τ σ h k ↦ by
      have hη := mesh_pos 16 m
      rw [dual_d_apply] at h
      have h' : (torus m n).d σ τ ≠ 0 := right_ne_zero_of_mul (right_ne_zero_of_mul h)
      have hdeg := (torus m n).d_deg σ τ h'
      have hτ := torus.dimLE m n τ
      have hd := torus.dist_center_le_of_d (L := 16) h'
      have hk := dist_le_pi_dist _ _ k |>.trans hd
      have e : d.rU σ k = d.rU τ k + 2 := by simp only [rU]; omega
      refine ⟨by omega, ?_⟩
      rw [e]; push_cast
      linarith [dist_comm (torus.center 16 m n τ k) (torus.center 16 m n σ k)])
    (fun ρ σ h ↦ by
      have hη := mesh_pos 16 m
      refine torus.ballBox_of_dist (d.rU_lt hG σ) fun k ↦ ?_
      have e := dist_le_pi_dist _ _ k |>.trans (d.aphia_dist hG ha h)
      have hSU := d.SU_mul_le m
      have : (d.SU m : ℝ) ≤ d.rU σ k := by simp only [rU]; push_cast; linarith [(Nat.cast_nonneg
        ((n - (torus m n).deg σ) * 2) : (0 : ℝ) ≤ _)]
      have hSU' : 2 * (d.RA m * mesh 16 m) + d.hatModulus (mesh 16 m / 2) + 2 * mesh 16 m ≤
          d.SU m * mesh 16 m := by
        have := le_gu_mul m (d.hatModulus (mesh 16 m / 2))
        rw [SU]; push_cast; linarith
      nlinarith)
    (fun ρ σ h ↦ by
      have hη := mesh_pos 16 m
      refine torus.ballBox_of_dist (d.rU_lt hG σ) fun k ↦ ?_
      have e := dist_le_pi_dist _ _ k |>.trans (phiT_dist h)
      have : (2 : ℝ) ≤ d.rU σ k := by simp only [rU, SU]; push_cast; linarith [(Nat.cast_nonneg
        ((n - (torus m n).deg σ) * 2) : (0 : ℝ) ≤ _), (Nat.cast_nonneg (2 * d.RA m) : (0 : ℝ) ≤ _),
        (Nat.cast_nonneg (gu m (d.hatModulus (mesh 16 m / 2))) : (0 : ℝ) ≤ _)]
      nlinarith)
    (fun σ _ ↦ by
      rw [torus.aug_duality]
      simp only [aphia, Hom.comp_f, Hom.dual_f]
      rw [sum_aug_mul _ _ (torus.z m n) fun κ ↦ by
        rw [sum_aug_mul _ _ _ (d.aT_aug hG ha), torus.aug_duality]]
      have := congrFun (d.aT_z hG ha) σ
      simp only [mulVec, dotProduct] at this
      rw [← this]
      exact Finset.sum_congr rfl fun κ _ ↦ by rw [transpose_apply, mul_comm])

/-- The carrier bound of `U`: within `(TU + 1) η` of the cell. -/
theorem UT_dist {a : ℤ_[p]} (ha : a ∈ d.H) {ρ σ : (torus m n).X} (h : (d.UT hG ha).h ρ σ ≠ 0) :
    dist (torus.center 16 m n ρ) (torus.center 16 m n σ) ≤ (d.TU m + 1) * mesh 16 m := by
  have hη := mesh_pos 16 m
  unfold UT at h
  refine (dist_pi_le_iff (by positivity)).mpr fun k ↦ ?_
  have h₁ := boxHtpy_dist h k
  have : (d.rU σ k : ℝ) ≤ d.TU m := by
    simp only [rU, TU]; push_cast
    have : ((n - (torus m n).deg σ : ℕ) : ℝ) ≤ n := by exact_mod_cast Nat.sub_le _ _
    linarith
  nlinarith

end Torus

/-! ### The chain models `W = Tⁿ_m ⊗ CPcell` -/

theorem koszul_comm_kronecker_one {C D : BasedComplex} {N : ℕ} {u : Matrix C.X C.X ℚ}
    (hu : ∀ ρ σ, u ρ σ ≠ 0 → C.deg ρ = C.deg σ) :
    koszul C D N * (u ⊗ₖ (1 : Matrix D.X D.X ℚ)) = (u ⊗ₖ 1) * koszul C D N := by
  ext ⟨a, b⟩ ⟨c, e⟩
  rw [koszul, diagonal_mul, mul_diagonal, kronecker_apply]
  by_cases h : u a c = 0
  · simp [h]
  · by_cases hbe : b = e
    · subst hbe; simp only [hu a c h]; ring
    · simp [one_apply_ne hbe]

theorem transpose_kronecker_one {α β : Type*} [DecidableEq β] (u : Matrix α α ℚ) :
    (u ⊗ₖ (1 : Matrix β β ℚ))ᵀ = uᵀ ⊗ₖ (1 : Matrix β β ℚ) := by
  rw [← transpose_one (n := β), kroneckerMap_transpose, transpose_one]

section W

variable [ContinuousVAdd ℤ_[p] M] {m : ℕ} [NeZero m] (hG : d.Good m)

/-- **`a_a` on `W = Tⁿ ⊗ CPcell`**: `a ⊗ 1` (design §2.1). -/
def aW {a : ℤ_[p]} (ha : a ∈ d.H) : Hom (torusCP m n) (torusCP m n) :=
  (d.aT hG ha).tensor (Hom.id CPcell)

theorem aW_congr {a b : ℤ_[p]} (hab : a = b) (ha : a ∈ d.H) (hb : b ∈ d.H) :
    d.aW hG ha = d.aW hG hb := by subst hab; rfl

/-- `a_0 = 1` exactly. -/
theorem aW_zero (h0 : (0 : ℤ_[p]) ∈ d.H) : d.aW hG h0 = Hom.id (torusCP m n) := by
  rw [aW, aT_zero, Hom.tensor_id]

/-- (8.4) on `W`: `a z = z` exactly. -/
theorem aW_z {a : ℤ_[p]} (ha : a ∈ d.H) :
    (d.aW hG ha).f *ᵥ torusCP.z m n = torusCP.z m n := by
  change ((d.aT hG ha).f ⊗ₖ (1 : Matrix CPcell.X CPcell.X ℚ)) *ᵥ
    (fun q ↦ torus.z m n q.1 * CPcell.z q.2) = fun q ↦ torus.z m n q.1 * CPcell.z q.2
  rw [kronecker_mulVec_tmul, d.aT_z hG ha, one_mulVec]

theorem aW_ne_zero {a : ℤ_[p]} (ha : a ∈ d.H) {ρ σ : (torusCP m n).X}
    (h : (d.aW hG ha).f ρ σ ≠ 0) : (d.aT hG ha).f ρ.1 σ.1 ≠ 0 :=
  left_ne_zero_of_mul (by simpa [aW, kronecker_apply] using h)

/-- **(8.5) on `W`**: `B ⊗ 1 : a_a a_b ≃ a_c`. -/
def BW {a b c : ℤ_[p]} (ha : a ∈ d.H) (hb : b ∈ d.H) (hc : c ∈ d.H) :
    Htpy ((d.aW hG ha).comp (d.aW hG hb)) (d.aW hG hc) :=
  ((d.BT hG ha hb hc).tensorRight (Hom.id CPcell)).congr
    (by rw [aW, aW, ← Hom.tensor_comp, Hom.id_comp]) rfl

theorem BW_h {a b c : ℤ_[p]} (ha : a ∈ d.H) (hb : b ∈ d.H) (hc : c ∈ d.H) :
    (d.BW hG ha hb hc).h = (d.BT hG ha hb hc).h ⊗ₖ (1 : Matrix CPcell.X CPcell.X ℚ) :=
  (Htpy.congr_h _ _ _).trans (Htpy.tensorRight_h _ _)

theorem BW_ne_zero {a b c : ℤ_[p]} (ha : a ∈ d.H) (hb : b ∈ d.H) (hc : c ∈ d.H)
    {ρ σ : (torusCP m n).X} (h : (d.BW hG ha hb hc).h ρ σ ≠ 0) :
    (d.BT hG ha hb hc).h ρ.1 σ.1 ≠ 0 :=
  left_ne_zero_of_mul (by simpa [BW_h, kronecker_apply] using h)

/-- The map `a φ_W a^*` of (8.6) on `W`. -/
def aphiaW {a : ℤ_[p]} (ha : a ∈ d.H) :
    Hom ((torusCP m n).dual (n + 4) (torusCP.dimLE m n)) (torusCP m n) :=
  ((d.aW hG ha).comp (torusCP.duality m n).hom).comp
    ((d.aW hG ha).dual (n + 4) (torusCP.dimLE m n) (torusCP.dimLE m n))

omit [ContinuousVAdd ℤ_[p] M] in
theorem torusCP_duality_hom : (torusCP.duality m n).hom =
    ((torus.duality m n).hom.tensor CPcell.duality.hom).comp
      (dualTensor (torus.dimLE m n) CPcell.dimLE) := rfl

theorem aphiaW_eq {a : ℤ_[p]} (ha : a ∈ d.H) :
    ((d.aphia hG ha).tensor CPcell.duality.hom).comp (dualTensor (torus.dimLE m n) CPcell.dimLE) =
      d.aphiaW hG ha := by
  refine Hom.ext ?_
  have hu : ∀ ρ σ, (d.aT hG ha).fᵀ ρ σ ≠ 0 → (torus m n).deg ρ = (torus m n).deg σ :=
    fun ρ σ h ↦ by have := (d.aT hG ha).deg0 σ ρ h; omega
  simp only [aphiaW, aphia, aW, torusCP_duality_hom, Hom.comp_f, Hom.tensor_f, Hom.dual_f,
    Hom.id_f, dualTensor]
  rw [transpose_kronecker_one]
  simp only [Matrix.mul_assoc]
  rw [koszul_comm_kronecker_one hu]
  simp only [← Matrix.mul_assoc]
  rw [← mul_kronecker_mul, ← mul_kronecker_mul, Matrix.one_mul, Matrix.mul_one]

/-- **(8.6) on `W`**: `U ⊗ φ_CP : a φ_W a^* ≃ φ_W`, exactly. -/
def UW {a : ℤ_[p]} (ha : a ∈ d.H) : Htpy (d.aphiaW hG ha) (torusCP.duality m n).hom :=
  (((d.UT hG ha).tensorRight CPcell.duality.hom).compRight
    (dualTensor (torus.dimLE m n) CPcell.dimLE)).congr (d.aphiaW_eq hG ha) rfl

theorem UW_h {a : ℤ_[p]} (ha : a ∈ d.H) :
    (d.UW hG ha).h = ((d.UT hG ha).h ⊗ₖ CPcell.duality.hom.f) * koszul (torus m n) CPcell 4 := by
  exact (Htpy.congr_h _ _ _).trans (Htpy.compRight_h _ _)

theorem UW_ne_zero {a : ℤ_[p]} (ha : a ∈ d.H) {ρ σ : (torusCP m n).X}
    (h : (d.UW hG ha).h ρ σ ≠ 0) : (d.UT hG ha).h ρ.1 σ.1 ≠ 0 := by
  rw [UW_h, koszul, mul_diagonal, kronecker_apply] at h
  exact left_ne_zero_of_mul (left_ne_zero_of_mul h)

end W

end HSFormal.FixedData

end
end

end _Consolidated_006

-- Source: HSFormal.Cubical.GridPair
section _Consolidated_007

@[expose] public section

/-!
# Symmetric pair dualities of cubes (cubical module C4, for the B-pairs of C8)

The ladder maps of a cut of `W` are restrictions of the *symmetric* duality `φ = (φ₀ + Tφ₀)/2`,
whereas `interval.relDuality` is the unsymmetrized relative cap `F = λ(Δz)`.  Here:

* `interval.symMat`: the symmetric cap matrix `e_k^* ↦ ½(v_k + v_{k+1})`,
  `v_j^* ↦ ½(e_{j-1} + e_j)` of `I_{m+1}`; it is the restriction of the circle duality to any arc
  of length `m + 1` (`circle.duality_arc`).
* `interval.symRelDuality : C^{1-*}(I, ∂I) ≃ C(I)` with `hom.f = symMat` (relative columns), the
  same inverse `g = e₀^* ε` as `F`, and homotopies corrected by the restricted flip
  `e_k^* ↦ -½ e_k` (`interval.capRel_sub_symMat`); `interval.symAbsDuality` is its transpose
  `C^{1-*}(I) ≃ C(I, ∂I)` (the ladder's right column).
* `cube.symRelDuality`, `cube.symAbsDuality`: the tensor products, the B-pair maps of the box cut.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.Cubical

open Matrix
open scoped Kronecker

namespace BasedComplex

variable {C D : BasedComplex}

/-- `f - (d h + h d)`: a chain map minus a null-homotopic map. -/
def Hom.subNull (f : Hom C D) (h : Matrix D.X C.X ℚ) (hh : HasDeg C D 1 h) : Hom C D where
  f := f.f - (D.d * h + h * C.d)
  deg0 := f.deg0.sub (((D.d_hasDeg.mul hh).of_eq (by ring)).add ((hh.mul C.d_hasDeg).of_eq
    (by ring)))
  comm := by
    rw [Matrix.mul_sub, Matrix.sub_mul, f.comm, Matrix.mul_add, Matrix.add_mul,
      ← Matrix.mul_assoc, D.d_d, Matrix.zero_mul, Matrix.mul_assoc h, C.d_d, Matrix.mul_zero,
      Matrix.mul_assoc]
    abel

/-- `f ≃ f - (d h + h d)` by `h`. -/
def Htpy.subNull (f : Hom C D) (h : Matrix D.X C.X ℚ) (hh : HasDeg C D 1 h) :
    Htpy f (f.subNull h hh) :=
  ⟨h, hh, by simp [Hom.subNull]⟩

/-! ### The interval pair -/

section Interval

variable (m : ℕ)

/-- The symmetric cap matrix `½ (λ(Δz) + Tλ(Δz))` of `I_{m+1}`. -/
def interval.symMat : Matrix (interval (m + 1)).X (interval (m + 1)).X ℚ :=
  Matrix.of fun σ τ ↦ match σ, τ with
    | .inl v, .inr e => (if v = e.castSucc then 1 / 2 else 0) + if v = e.succ then 1 / 2 else 0
    | .inr e, .inl v => (if v = e.succ then 1 / 2 else 0) + if v = e.castSucc then 1 / 2 else 0
    | _, _ => 0

/-- Half the flip homotopy on all cells, `e_k^* ↦ -½ e_k`. -/
def interval.halfFlipFull : Matrix (interval (m + 1)).X (interval (m + 1)).X ℚ :=
  Matrix.of fun σ τ ↦ match σ, τ with
    | .inr e, .inr e' => if e = e' then -(1 / 2) else 0
    | _, _ => 0

/-- Half the restricted flip homotopy on relative cochains. -/
def interval.halfFlip : Matrix (interval (m + 1)).X (interval.rel m).X ℚ :=
  (interval.halfFlipFull m).submatrix id Subtype.val

theorem interval.halfFlip_hasDeg :
    HasDeg ((interval.rel m).dual 1 (interval.dimLE_rel m)) (interval (m + 1)) 1
      (interval.halfFlip m) := by
  rintro σ ⟨τ, hτ⟩ h
  rcases σ with v | e <;> rcases τ with w | f <;>
    simp [interval.halfFlip, interval.halfFlipFull] at h
  subst h; rfl

theorem interval.capRel_sub_symMat :
    (interval.capRel m).f - (interval.symMat m).submatrix id Subtype.val =
      (interval (m + 1)).d * interval.halfFlip m +
        interval.halfFlip m * ((interval.rel m).dual 1 (interval.dimLE_rel m)).d := by
  ext σ ⟨τ, hτ⟩
  rw [Matrix.sub_apply, Matrix.add_apply, restrict_dual_d dimLE_oneDim, interval.halfFlip,
    mul_submatrix_apply (P := fun σ ↦ ¬interval.IsEnd m σ)]
  · change _ = ((interval (m + 1)).d * interval.halfFlipFull m) σ τ + _
    rw [interval.capRel_f]
    rcases σ with v | e <;> rcases τ with w | f <;>
      simp [Matrix.mul_apply, Fintype.sum_sum_type, interval.symMat, interval.halfFlipFull, sgn,
        diagonal_apply, Function.swap]
    all_goals split_ifs <;> simp_all <;> norm_num
  · intro κ hκ
    rcases κ with w | f
    · simp [interval.halfFlipFull] at hκ
    · simp [interval.IsEnd]

/-- **The symmetric relative cap** `C^{1-*}(I, ∂I) → C(I)`: the restriction of the symmetric
duality, `e_k^* ↦ ½(v_k + v_{k+1})`, `v_j^* ↦ ½(e_{j-1} + e_j)`. -/
def interval.symCapRel : Hom ((interval.rel m).dual 1 (interval.dimLE_rel m)) (interval (m + 1)) :=
  (interval.capRel m).subNull (interval.halfFlip m) (interval.halfFlip_hasDeg m)

theorem interval.symCapRel_f :
    (interval.symCapRel m).f = (interval.symMat m).submatrix id Subtype.val := by
  rw [interval.symCapRel, Hom.subNull]
  change (interval.capRel m).f - _ = _
  rw [← interval.capRel_sub_symMat, sub_sub_cancel]

/-- The symmetric pair duality `C^{1-*}(I, ∂I) ≃ C(I)`: hom `symCapRel`, inverse `e₀^* ε`. -/
def interval.symRelDuality :
    HtpyEquiv ((interval.rel m).dual 1 (interval.dimLE_rel m)) (interval (m + 1)) :=
  (interval.relDuality m).ofHtpy (Htpy.subNull _ _ (interval.halfFlip_hasDeg m))

theorem interval.symRelDuality_hom : (interval.symRelDuality m).hom = interval.symCapRel m := rfl

theorem interval.symRelDuality_inv : (interval.symRelDuality m).inv = interval.g m := rfl

/-- The opposite symmetric pair map `C^{1-*}(I) ≃ C(I, ∂I)` (the ladder's right column). -/
def interval.symAbsDuality :
    HtpyEquiv ((interval (m + 1)).dual 1 dimLE_oneDim) (interval.rel m) :=
  (interval.symRelDuality m).transpose (interval.dimLE_rel m) dimLE_oneDim

theorem interval.symAbsDuality_hom_f (σ : (interval.rel m).X) (τ : (interval (m + 1)).X) :
    (interval.symAbsDuality m).hom.f σ τ = interval.symMat m τ σ.1 := by
  rw [interval.symAbsDuality, HtpyEquiv.transpose_hom, transpose_f_apply,
    interval.symRelDuality_hom, interval.symCapRel_f]
  norm_num

end Interval

/-- The symmetric circle duality restricted to an arc of length `m + 1` is the symmetric
interval cap. -/
theorem circle.duality_arc (m M : ℕ) [NeZero M] (a : Fin M) (h : m + 1 < M)
    (x y : (interval (m + 1)).X) :
    (circle.duality M).hom.f ((circle.arc M a (m + 1) h).toFun x)
      ((circle.arc M a (m + 1) h).toFun y) = interval.symMat m x y := by
  have e₁ : ∀ (j : Fin (m + 2)) (i : Fin (m + 1)), a + Fin.castLE (by omega) j =
      a + Fin.castLE (by omega) i ↔ j = i.castSucc := fun j i ↦ by
    rw [add_right_inj, Fin.ext_iff, Fin.ext_iff]; simp
  have e₂ : ∀ (j : Fin (m + 2)) (i : Fin (m + 1)), a + Fin.castLE (by omega) j =
      a + Fin.castLE (by omega) i + 1 ↔ j = i.succ := fun j i ↦ by
    rw [add_assoc, add_right_inj, Fin.ext_iff, Fin.ext_iff, fin_val_add_one,
      ite_eq_left (by simp; omega)]
    simp
  rw [circle.duality_hom]
  simp only [sym, Hom.smul, Hom.add, Matrix.smul_apply, Matrix.add_apply, transpose_f_apply, smul_eq_mul]
  rcases x with j | i <;> rcases y with j' | i'
  · simp [oneDim.cap_f, interval.symMat, circle.arc, oneDimEmb]
  · simp only [circle.arc, oneDimEmb, Sum.map_inl, Sum.map_inr, oneDim.cap_f, id, circle.z,
      Sum.elim_inr, Pi.one_apply, interval.symMat, of_apply, e₁, e₂]
    split_ifs <;> norm_num
  · simp only [circle.arc, oneDimEmb, Sum.map_inl, Sum.map_inr, oneDim.cap_f, id, circle.z,
      Sum.elim_inr, Pi.one_apply, interval.symMat, of_apply, e₁, e₂]
    split_ifs <;> norm_num
  · simp [oneDim.cap_f, interval.symMat, circle.arc, oneDimEmb]

/-! ### Cube pairs -/

section Cube

variable (m n : ℕ)

/-- **Symmetric cube pair duality** `C^{n-*}(Iⁿ, ∂Iⁿ) ≃ C(Iⁿ)`: the tensor product of the
symmetric interval pair dualities. -/
def cube.symRelDuality : HtpyEquiv ((cubeRel m n).dual n (cubeRel.dimLE m n)) (cube (m + 1) n) :=
  HtpyEquiv.dualProd n _ fun _ ↦ interval.symRelDuality m

/-- **Symmetric cube pair duality** `C^{n-*}(Iⁿ) ≃ C(Iⁿ, ∂Iⁿ)` (the B-pair map of the ladder). -/
def cube.symAbsDuality : HtpyEquiv ((cube (m + 1) n).dual n (cube.dimLE n (m + 1))) (cubeRel m n) :=
  HtpyEquiv.dualProd n _ fun _ ↦ interval.symAbsDuality m

end Cube

end BasedComplex

end HSFormal.Cubical

end

end _Consolidated_007

-- Source: HSFormal.Cubical.PinchCut
section _Consolidated_008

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
  simpa [smul_eq_mul] using (Units.isUnit u).mul hi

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
  | zero => simp [iterDown]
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

end _Consolidated_008

-- Source: HSFormal.Cubical.PinchFlag
section _Consolidated_009

@[expose] public section

/-!
# The pinch flag: box-cut B-pairs as tensor products (cubical module C8, part 1)

Closes the gap left by C4 between the restricted complexes of the box cut of
`W = Tⁿ ⊗ CPcell` and the tensor-product cube pairs of `GridPair`.

* `CellIso C D`: a bijection of cells preserving degrees and boundary coefficients (an
  isomorphism of based complexes), with inverse, composition, tensor products, duals
  (`CellIso.dual`) and transport of homotopy equivalences (`HtpyEquiv.transport`).
* Cell bijections between restrictions and products: `CellIso.ofEmb` (a cellular embedding onto
  a locally closed set), `CellIso.ofEmbRestrict` (restricted to a locally closed subset),
  `CellIso.prodRestrict` (`⊗ (C i)|Q i ≅ (⊗ C i)|∀ i, Q i`), `CellIso.restrictTensor`
  (`C|P ⊗ D ≅ (C ⊗ D)|P ∘ fst`).
* For the box `B = ∏ [a_i, a_i + m + 1]` of `T^n_M` (`m + 1 < M`): `torusCP.boxIso` identifies
  `W_B` with `I_{m+1}^{⊗n} ⊗ CPcell`, `torusCP.boxRelIso` identifies `W/W_A = C(W_B, Σ)` with
  `C(Iⁿ, ∂Iⁿ) ⊗ CPcell`; under these the right column of the excision ladder is the tensor
  product of the symmetric cube pair duality with `φ_CP` (`torusCP.boxCut_ladderRight_apply`),
  hence a homotopy equivalence (`torusCP.boxCut_ladderRightEquiv`): **the B-pair of the box cut is
  Poincaré**.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal.Cubical

open Matrix
open scoped Kronecker

namespace BasedComplex

variable {C C' D D' E : BasedComplex}

/-! ### Isomorphisms of based complexes -/

/-- A bijection of cells preserving degrees and boundary coefficients. -/
structure CellIso (C D : BasedComplex) where
  toEquiv : C.X ≃ D.X
  deg_eq : ∀ σ, D.deg (toEquiv σ) = C.deg σ
  d_eq : ∀ σ τ, D.d (toEquiv σ) (toEquiv τ) = C.d σ τ

namespace CellIso

/-- The identity. -/
def refl (C : BasedComplex) : CellIso C C := ⟨Equiv.refl _, fun _ ↦ rfl, fun _ _ ↦ rfl⟩

/-- The inverse. -/
def symm (e : CellIso C D) : CellIso D C where
  toEquiv := e.toEquiv.symm
  deg_eq σ := by rw [← e.deg_eq, Equiv.apply_symm_apply]
  d_eq σ τ := by rw [← e.d_eq, Equiv.apply_symm_apply, Equiv.apply_symm_apply]

/-- Composition. -/
def trans (e : CellIso C D) (e' : CellIso D E) : CellIso C E where
  toEquiv := e.toEquiv.trans e'.toEquiv
  deg_eq σ := by simp [e'.deg_eq, e.deg_eq]
  d_eq σ τ := by simp [e'.d_eq, e.d_eq]

@[simp] theorem trans_apply (e : CellIso C D) (e' : CellIso D E) (σ : C.X) :
    (e.trans e').toEquiv σ = e'.toEquiv (e.toEquiv σ) := rfl

@[simp] theorem symm_apply_apply (e : CellIso C D) (σ : C.X) :
    e.symm.toEquiv (e.toEquiv σ) = σ := e.toEquiv.symm_apply_apply σ

@[simp] theorem apply_symm_apply (e : CellIso C D) (σ : D.X) :
    e.toEquiv (e.symm.toEquiv σ) = σ := e.toEquiv.apply_symm_apply σ

theorem sgn_eq (e : CellIso C D) (σ τ : C.X) :
    D.sgn (e.toEquiv σ) (e.toEquiv τ) = C.sgn σ τ := by
  simp [sgn, diagonal_apply, e.toEquiv.injective.eq_iff, e.deg_eq]

/-- The permutation matrix of `e` (target rows). -/
def mat (e : CellIso C D) : Matrix D.X C.X ℚ :=
  Matrix.of fun ρ σ ↦ if ρ = e.toEquiv σ then 1 else 0

theorem mat_mul_apply {Z : Type*} (e : CellIso C D) (M : Matrix C.X Z ℚ) (ρ : D.X) (z : Z) :
    (e.mat * M) ρ z = M (e.symm.toEquiv ρ) z := by
  rw [Matrix.mul_apply, Finset.sum_eq_single (e.symm.toEquiv ρ)]
  · simp [mat]
  · intro σ _ hσ
    rw [mat, of_apply, ite_eq_right, zero_mul]
    rintro rfl
    exact hσ (e.symm_apply_apply σ).symm
  · simp

theorem mul_mat_apply {Z : Type*} [Fintype Z] (e : CellIso C D) (M : Matrix Z D.X ℚ) (z : Z)
    (σ : C.X) : (M * e.mat) z σ = M z (e.toEquiv σ) := by
  rw [Matrix.mul_apply, Finset.sum_eq_single (e.toEquiv σ)]
  · simp [mat]
  · intro ρ _ hρ
    rw [mat, of_apply, ite_eq_right hρ, mul_zero]
  · simp

theorem mat_symm_mul_mat (e : CellIso C D) : e.symm.mat * e.mat = 1 := by
  ext σ τ
  rw [mat_mul_apply]
  change (if e.toEquiv σ = e.toEquiv τ then (1 : ℚ) else 0) = _
  simp [Matrix.one_apply, e.toEquiv.injective.eq_iff]

theorem mat_mul_mat_symm (e : CellIso C D) : e.mat * e.symm.mat = 1 := by
  ext σ τ
  rw [mat_mul_apply]
  change (if e.symm.toEquiv σ = e.symm.toEquiv τ then (1 : ℚ) else 0) = _
  simp [Matrix.one_apply, e.symm.toEquiv.injective.eq_iff]

theorem mat_hasDeg (e : CellIso C D) : HasDeg C D 0 e.mat := fun ρ σ h ↦ by
  simp only [mat, of_apply, ne_eq, ite_eq_right_iff, one_ne_zero, imp_false, not_not] at h
  subst h
  simp [e.deg_eq]

theorem d_mul_mat (e : CellIso C D) : D.d * e.mat = e.mat * C.d := by
  ext ρ σ
  rw [mul_mat_apply, mat_mul_apply, ← e.d_eq, apply_symm_apply]

/-- The chain isomorphism of `e`. -/
def hom (e : CellIso C D) : Hom C D := ⟨e.mat, e.mat_hasDeg, e.d_mul_mat⟩

/-- `e` as a homotopy equivalence with zero homotopies. -/
def htpyEquiv (e : CellIso C D) : HtpyEquiv C D :=
  HtpyEquiv.ofIso e.hom e.symm.mat e.symm.mat_hasDeg e.mat_symm_mul_mat e.mat_mul_mat_symm

@[simp] theorem htpyEquiv_hom_f (e : CellIso C D) : e.htpyEquiv.hom.f = e.mat := rfl

@[simp] theorem htpyEquiv_inv_f (e : CellIso C D) : e.htpyEquiv.inv.f = e.symm.mat := rfl

theorem dimLE {N : ℕ} (e : CellIso C D) (hD : D.DimLE N) : C.DimLE N := fun σ ↦ by
  rw [← e.deg_eq]; exact hD _

/-- The dual of a cell isomorphism (same bijection). -/
def dual {N : ℕ} (e : CellIso C D) (hC : C.DimLE N) (hD : D.DimLE N) :
    CellIso (C.dual N hC) (D.dual N hD) where
  toEquiv := e.toEquiv
  deg_eq σ := by change N - D.deg _ = N - C.deg σ; rw [e.deg_eq]
  d_eq σ τ := by rw [dual_d_apply, dual_d_apply, e.d_eq, e.deg_eq]

@[simp] theorem dual_apply {N : ℕ} (e : CellIso C D) (hC : C.DimLE N) (hD : D.DimLE N)
    (σ : C.X) : (e.dual hC hD).toEquiv σ = e.toEquiv σ := rfl

/-- The tensor product of cell isomorphisms. -/
def tensor (e : CellIso C C') (e' : CellIso D D') : CellIso (C.tensor D) (C'.tensor D') where
  toEquiv := e.toEquiv.prodCongr e'.toEquiv
  deg_eq p := by simp [e.deg_eq, e'.deg_eq]
  d_eq := by
    rintro ⟨a, b⟩ ⟨c, d⟩
    change (C'.d ⊗ₖ (1 : Matrix D'.X D'.X ℚ) + C'.sgn ⊗ₖ D'.d) (e.toEquiv a, e'.toEquiv b)
      (e.toEquiv c, e'.toEquiv d) = (C.d ⊗ₖ (1 : Matrix D.X D.X ℚ) + C.sgn ⊗ₖ D.d) (a, b) (c, d)
    simp only [Matrix.add_apply, kronecker_apply, e.d_eq, e'.d_eq, e.sgn_eq, Matrix.one_apply,
      e'.toEquiv.injective.eq_iff]

@[simp] theorem tensor_apply (e : CellIso C C') (e' : CellIso D D') (p : C.X × D.X) :
    (e.tensor e').toEquiv p = (e.toEquiv p.1, e'.toEquiv p.2) := rfl

end CellIso

/-- Transport of a duality equivalence `C^{N-*} ≃ D` along cell isomorphisms `C ≅ C'`,
`D ≅ D'`. -/
def HtpyEquiv.transport {N : ℕ} {hC : C.DimLE N} (f : HtpyEquiv (C.dual N hC) D)
    (eC : CellIso C C') (eD : CellIso D D') (hC' : C'.DimLE N) :
    HtpyEquiv (C'.dual N hC') D' :=
  ((eC.symm.dual hC' hC).htpyEquiv.trans f).trans eD.htpyEquiv

theorem HtpyEquiv.transport_hom_f_apply {N : ℕ} {hC : C.DimLE N} (f : HtpyEquiv (C.dual N hC) D)
    (eC : CellIso C C') (eD : CellIso D D') (hC' : C'.DimLE N) (σ : D.X) (τ : C.X) :
    (f.transport eC eD hC').hom.f (eD.toEquiv σ) (eC.toEquiv τ) = f.hom.f σ τ := by
  change (eD.mat * (f.hom.f * (eC.symm.dual hC' hC).mat)) _ _ = _
  rw [CellIso.mat_mul_apply, CellIso.mul_mat_apply, CellIso.symm_apply_apply,
    CellIso.dual_apply, CellIso.symm_apply_apply]


/-! ### Cellular injections and restrictions -/

/-- An injection of cells preserving degrees and boundary coefficients (its image need not be a
subcomplex), e.g. the cells of a relative complex in the absolute one. -/
structure CellInj (C D : BasedComplex) where
  toFun : C.X → D.X
  inj : Function.Injective toFun
  deg_eq : ∀ σ, D.deg (toFun σ) = C.deg σ
  d_eq : ∀ σ τ, D.d (toFun σ) (toFun τ) = C.d σ τ

namespace CellInj

/-- The identity. -/
def id (C : BasedComplex) : CellInj C C := ⟨_root_.id, Function.injective_id, fun _ ↦ rfl,
  fun _ _ ↦ rfl⟩

/-- Composition. -/
def comp (f : CellInj D E) (g : CellInj C D) : CellInj C E where
  toFun := f.toFun ∘ g.toFun
  inj := f.inj.comp g.inj
  deg_eq σ := by simp [f.deg_eq, g.deg_eq]
  d_eq σ τ := by simp [f.d_eq, g.d_eq]

/-- A cellular embedding. -/
def ofEmb (e : CellEmbedding C D) : CellInj C D := ⟨e.toFun, e.inj, e.deg_eq, e.d_eq⟩

/-- The cells of a restriction. -/
def subtype (P : C.X → Prop) [DecidablePred P] (hP : C.IsLocallyClosed P) :
    CellInj (C.restrict P hP) C := ⟨Subtype.val, Subtype.val_injective, fun _ ↦ rfl, fun _ _ ↦ rfl⟩

theorem sgn_eq (f : CellInj C D) (σ τ : C.X) : D.sgn (f.toFun σ) (f.toFun τ) = C.sgn σ τ := by
  simp [sgn, diagonal_apply, f.inj.eq_iff, f.deg_eq]

/-- The tensor product. -/
def tensor (f : CellInj C C') (g : CellInj D D') : CellInj (C.tensor D) (C'.tensor D') where
  toFun := Prod.map f.toFun g.toFun
  inj := f.inj.prodMap g.inj
  deg_eq p := by simp [f.deg_eq, g.deg_eq]
  d_eq := by
    rintro ⟨a, b⟩ ⟨c, d⟩
    change (C'.d ⊗ₖ (1 : Matrix D'.X D'.X ℚ) + C'.sgn ⊗ₖ D'.d) (f.toFun a, g.toFun b)
      (f.toFun c, g.toFun d) = (C.d ⊗ₖ (1 : Matrix D.X D.X ℚ) + C.sgn ⊗ₖ D.d) (a, b) (c, d)
    simp only [Matrix.add_apply, kronecker_apply, f.d_eq, g.d_eq, f.sgn_eq, Matrix.one_apply, g.inj.eq_iff]

@[simp] theorem tensor_toFun (f : CellInj C C') (g : CellInj D D') (p : C.X × D.X) :
    (f.tensor g).toFun p = (f.toFun p.1, g.toFun p.2) := rfl

/-- Iterated tensor products. -/
def prod : (n : ℕ) → {C D : Fin n → BasedComplex} → (∀ i, CellInj (C i) (D i)) →
    CellInj (prodComplex n C) (prodComplex n D)
  | 0, _, _, _ => CellInj.id _
  | n + 1, _, _, f => (f 0).tensor (CellInj.prod n fun i ↦ f i.succ)

theorem prod_succ_toFun {n : ℕ} {C D : Fin (n + 1) → BasedComplex} (f : ∀ i, CellInj (C i) (D i))
    (p : (prodComplex (n + 1) C).X) :
    (CellInj.prod (n + 1) f).toFun p = ((f 0).toFun p.1, (CellInj.prod n fun i ↦ f i.succ).toFun p.2) :=
  rfl

theorem coord_prod : (n : ℕ) → {C D : Fin n → BasedComplex} → (f : ∀ i, CellInj (C i) (D i)) →
    (p : (prodComplex n C).X) → (i : Fin n) →
    coord n ((CellInj.prod n f).toFun p) i = (f i).toFun (coord n p i)
  | 0, _, _, _, _, i => i.elim0
  | n + 1, _, _, f, p, i => by
    induction i using Fin.cases with
    | zero => rfl
    | succ i => exact coord_prod n (fun i ↦ f i.succ) p.2 i

/-- The image of an iterated tensor product of injections is the set of cells whose
coordinates lie in the images. -/
theorem prod_range_iff : (n : ℕ) → {C D : Fin n → BasedComplex} → (f : ∀ i, CellInj (C i) (D i)) →
    (σ : (prodComplex n D).X) →
    (∃ p, (CellInj.prod n f).toFun p = σ) ↔ ∀ i, ∃ x, (f i).toFun x = coord n σ i
  | 0, _, _, _, _ => ⟨fun _ i ↦ i.elim0, fun _ ↦ ⟨(), rfl⟩⟩
  | n + 1, _, _, f, ⟨σ, σ'⟩ => by
    constructor
    · rintro ⟨⟨τ, τ'⟩, h⟩ i
      obtain ⟨h₁, h₂⟩ := Prod.mk.inj h
      induction i using Fin.cases with
      | zero => exact ⟨τ, h₁⟩
      | succ i => exact (prod_range_iff n (fun i ↦ f i.succ) σ').mp ⟨τ', h₂⟩ i
    · intro h
      obtain ⟨τ, hτ⟩ := h 0
      obtain ⟨τ', hτ'⟩ := (prod_range_iff n (fun i ↦ f i.succ) σ').mpr fun i ↦ h i.succ
      exact ⟨(τ, τ'), Prod.ext hτ hτ'⟩

/-- A cellular injection is an isomorphism onto its (locally closed) image. -/
def toIso (f : CellInj C D) (P : D.X → Prop) [DecidablePred P] (hP : D.IsLocallyClosed P)
    (h : ∀ σ, P σ ↔ ∃ x, f.toFun x = σ) : CellIso C (D.restrict P hP) where
  toEquiv := Equiv.ofBijective (fun x ↦ ⟨f.toFun x, (h _).mpr ⟨x, rfl⟩⟩)
    ⟨fun x y hxy ↦ f.inj (congrArg Subtype.val hxy), fun σ ↦ by
      obtain ⟨x, hx⟩ := (h σ.1).mp σ.2
      exact ⟨x, Subtype.ext hx⟩⟩
  deg_eq x := f.deg_eq x
  d_eq x y := f.d_eq x y

@[simp] theorem toIso_apply_val (f : CellInj C D) (P : D.X → Prop) [DecidablePred P]
    (hP : D.IsLocallyClosed P) (h : ∀ σ, P σ ↔ ∃ x, f.toFun x = σ) (x : C.X) :
    ((f.toIso P hP h).toEquiv x).1 = f.toFun x := rfl

end CellInj


/-! ### The box of the torus and its relative cells -/

theorem interval.symMat_comm (m : ℕ) (x y : (interval (m + 1)).X) :
    interval.symMat m x y = interval.symMat m y x := by
  rcases x with v | e <;> rcases y with w | f <;> simp [interval.symMat, add_comm]

section Box

variable (M m : ℕ) [NeZero M] (h : m + 1 < M)

/-- The arc `[a, a + m + 1]` of `C_M` carries the non-end cells of `I_{m+1}` exactly onto the
cells off the open arc's complement. -/
theorem circle.arc_rel_range_iff (a : Fin M) (x : (circle M).X) :
    (∃ y : (interval.rel m).X, (circle.arc M a (m + 1) h).toFun y.1 = x) ↔
      ¬circle.OffArc M a (m + 1) x := by
  constructor
  · rintro ⟨⟨y, hy⟩, rfl⟩
    rcases y with j | i
    · simp only [interval.IsEnd, not_or] at hy
      change ¬(((a + Fin.castLE _ j - a : Fin M) : ℕ) = 0 ∨
        m + 1 ≤ ((a + Fin.castLE _ j - a : Fin M) : ℕ))
      rw [add_sub_cancel_left, Fin.val_castLE]
      have h1 : (j : ℕ) ≠ 0 := fun h' ↦ hy.1 (congrArg Sum.inl (Fin.ext (by simpa using h')))
      have h2 : (j : ℕ) ≠ m + 1 := fun h' ↦ hy.2 (congrArg Sum.inl (Fin.ext (by simpa using h')))
      have := j.2
      omega
    · change ¬(m + 1 ≤ ((a + Fin.castLE _ i - a : Fin M) : ℕ))
      rw [add_sub_cancel_left, Fin.val_castLE]
      have := i.2
      omega
  · rcases x with v | e
    · intro hv
      change ¬(((v - a : Fin M) : ℕ) = 0 ∨ m + 1 ≤ ((v - a : Fin M) : ℕ)) at hv
      refine ⟨⟨.inl ⟨((v - a : Fin M) : ℕ), by omega⟩, ?_⟩, ?_⟩
      · simp only [interval.IsEnd, not_or, Sum.inl.injEq, Fin.ext_iff, Fin.val_zero,
          Fin.val_last]
        omega
      · change Sum.inl (a + Fin.castLE _ _) = Sum.inl v
        rw [show Fin.castLE _ _ = v - a from Fin.ext rfl, add_sub_cancel]
    · intro he
      change ¬(m + 1 ≤ ((e - a : Fin M) : ℕ)) at he
      refine ⟨⟨.inr ⟨((e - a : Fin M) : ℕ), by omega⟩, by simp [interval.IsEnd]⟩, ?_⟩
      change Sum.inr (a + Fin.castLE _ _) = Sum.inr e
      rw [show Fin.castLE _ _ = e - a from Fin.ext rfl, add_sub_cancel]

variable {n : ℕ} (a : Fin n → Fin M)

/-- The cells of the box `∏ [a_i, a_i + m + 1]` of `T^n_M`, as the cube `I_{m+1}^{⊗n}`. -/
def torus.boxInj : CellInj (cube (m + 1) n) (torus M n) :=
  CellInj.prod n fun i ↦ CellInj.ofEmb (circle.arc M (a i) (m + 1) h)

/-- The cells of `C(B, ∂B)` (the box minus its boundary), as the relative cube `C(Iⁿ, ∂Iⁿ)`. -/
def torus.boxRelInj : CellInj (cubeRel m n) (torus M n) :=
  CellInj.prod n fun i ↦ (CellInj.ofEmb (circle.arc M (a i) (m + 1) h)).comp
    (CellInj.subtype _ (interval.isSub_isEnd m).isLocallyClosed_compl)

theorem torus.boxInj_range_iff (σ : (torus M n).X) :
    (∃ p, (torus.boxInj M m h a).toFun p = σ) ↔ torus.InBox M n a (fun _ ↦ m + 1) σ :=
  (CellInj.prod_range_iff n _ σ).trans
    (forall_congr' fun i ↦ circle.arc_range_iff M (a i) (m + 1) h _)

theorem torus.boxRelInj_range_iff (σ : (torus M n).X) :
    (∃ p, (torus.boxRelInj M m h a).toFun p = σ) ↔ ¬torus.OffBox M n a (fun _ ↦ m + 1) σ := by
  rw [torus.boxRelInj, CellInj.prod_range_iff, torus.OffBox, not_exists]
  exact forall_congr' fun i ↦ circle.arc_rel_range_iff M m h (a i) _

/-- **The torus duality on the box is the symmetric cube pair duality**: the entries of
`φ_{Tⁿ}` from cochains on `B` to chains of `C(B, ∂B)` are those of
`cube.symAbsDuality : C^{n-*}(Iⁿ) ≃ C(Iⁿ, ∂Iⁿ)`. -/
theorem torus.duality_boxRel_box : (n : ℕ) → (a : Fin n → Fin M) → (x : (cubeRel m n).X) →
    (y : (cube (m + 1) n).X) →
    (torus.duality M n).hom.f ((torus.boxRelInj M m h a).toFun x)
      ((torus.boxInj M m h a).toFun y) = (cube.symAbsDuality m n).hom.f x y
  | 0, _, _, _ => rfl
  | n + 1, a, ⟨x₀, x'⟩, ⟨y₀, y'⟩ => by
    have ih := torus.duality_boxRel_box n (fun i ↦ a i.succ) x' y'
    change (torus.duality M (n + 1)).hom.f
        ((circle.arc M (a 0) (m + 1) h).toFun x₀.1, (torus.boxRelInj M m h fun i ↦ a i.succ).toFun x')
        ((circle.arc M (a 0) (m + 1) h).toFun y₀, (torus.boxInj M m h fun i ↦ a i.succ).toFun y') =
      (((interval.symAbsDuality m).dualTensor (cube.symAbsDuality m n)).castDim
        (Nat.add_comm 1 n) _).hom.f (x₀, x') (y₀, y')
    rw [torus.duality_succ_hom_f, HtpyEquiv.castDim_hom_f, HtpyEquiv.dualTensor_hom_f, koszul,
      koszul, mul_diagonal, mul_diagonal, kronecker_apply, kronecker_apply, ih,
      circle.duality_arc, interval.symAbsDuality_hom_f, interval.symMat_comm,
      (circle.arc M (a 0) (m + 1) h).deg_eq, (torus.boxInj M m h fun i ↦ a i.succ).deg_eq]

end Box


/-! ### The box cut of `W = Tⁿ ⊗ CPcell`: the B-pair is a tensor product -/

section BoxCP

variable (M m : ℕ) [NeZero M] (h : m + 1 < M) {n : ℕ} (a : Fin n → Fin M)

/-- **`W_B ≅ I_{m+1}^{⊗n} ⊗ CPcell`**: the cells of the box cut's B-side. -/
def torusCP.boxIso [DecidablePred (torusCP.WB M n a fun _ ↦ m + 1)]
    (hP : (torusCP M n).IsLocallyClosed (torusCP.WB M n a fun _ ↦ m + 1)) :
    CellIso ((cube (m + 1) n).tensor CPcell)
      ((torusCP M n).restrict (torusCP.WB M n a fun _ ↦ m + 1) hP) :=
  ((torus.boxInj M m h a).tensor (CellInj.id CPcell)).toIso _ hP fun σ ↦ by
    constructor
    · intro hσ
      obtain ⟨p, hp⟩ := (torus.boxInj_range_iff M m h a σ.1).mpr hσ
      exact ⟨(p, σ.2), Prod.ext hp rfl⟩
    · rintro ⟨p, rfl⟩
      exact (torus.boxInj_range_iff M m h a _).mp ⟨p.1, rfl⟩

/-- **`C(W_B, Σ) = W/W_A ≅ C(Iⁿ, ∂Iⁿ) ⊗ CPcell`**: the cells of `W` off the A-side. -/
def torusCP.boxRelIso [DecidablePred (torusCP.WA M n a fun _ ↦ m + 1)]
    (hP : (torusCP M n).IsLocallyClosed fun σ ↦ ¬torusCP.WA M n a (fun _ ↦ m + 1) σ) :
    CellIso ((cubeRel m n).tensor CPcell)
      ((torusCP M n).restrict (fun σ ↦ ¬torusCP.WA M n a (fun _ ↦ m + 1) σ) hP) :=
  ((torus.boxRelInj M m h a).tensor (CellInj.id CPcell)).toIso _ hP fun σ ↦ by
    constructor
    · intro hσ
      obtain ⟨p, hp⟩ := (torus.boxRelInj_range_iff M m h a σ.1).mpr hσ
      exact ⟨(p, σ.2), Prod.ext hp rfl⟩
    · rintro ⟨p, rfl⟩
      exact (torus.boxRelInj_range_iff M m h a _).mp ⟨p.1, rfl⟩

@[simp] theorem torusCP.boxIso_apply [DecidablePred (torusCP.WB M n a fun _ ↦ m + 1)]
    (hP : (torusCP M n).IsLocallyClosed (torusCP.WB M n a fun _ ↦ m + 1))
    (y : ((cube (m + 1) n).tensor CPcell).X) :
    ((torusCP.boxIso M m h a hP).toEquiv y).1 = ((torus.boxInj M m h a).toFun y.1, y.2) := rfl

@[simp] theorem torusCP.boxRelIso_apply [DecidablePred (torusCP.WA M n a fun _ ↦ m + 1)]
    (hP : (torusCP M n).IsLocallyClosed fun σ ↦ ¬torusCP.WA M n a (fun _ ↦ m + 1) σ)
    (x : ((cubeRel m n).tensor CPcell).X) :
    ((torusCP.boxRelIso M m h a hP).toEquiv x).1 = ((torus.boxRelInj M m h a).toFun x.1, x.2) :=
  rfl

variable (n) in
/-- The symmetric B-pair duality `C^{n+4-*}(Iⁿ ⊗ CP) ≃ C(Iⁿ, ∂Iⁿ) ⊗ CP`: the tensor product of
`cube.symAbsDuality` with `φ_CP` through the Koszul isomorphism. -/
def cubeCP.symAbsDuality :
    HtpyEquiv (((cube (m + 1) n).tensor CPcell).dual (n + 4)
      ((cube.dimLE n (m + 1)).tensor CPcell.dimLE)) ((cubeRel m n).tensor CPcell) :=
  (cube.symAbsDuality m n).dualTensor CPcell.duality.toHtpyEquiv

variable [DecidablePred (torusCP.WA M n a fun _ ↦ m + 1)]
  [DecidablePred (torusCP.WB M n a fun _ ↦ m + 1)]

/-- **The C4 gap**: under `W_B ≅ Iⁿ ⊗ CP` and `C(W_B, Σ) ≅ C(Iⁿ, ∂Iⁿ) ⊗ CP`, the right column
of the excision ladder of the box cut is `cube.symAbsDuality ⊗ φ_CP` (entrywise). -/
theorem torusCP.boxCut_ladderRight_apply
    (hloc : ∀ σ τ, (torusCP.duality M n).hom.f σ τ ≠ 0 →
      ¬torusCP.WB M n a (fun _ ↦ m + 1) τ → torusCP.WA M n a (fun _ ↦ m + 1) σ)
    (x : ((cubeRel m n).tensor CPcell).X) (y : ((cube (m + 1) n).tensor CPcell).X) :
    (ladderRight (torusCP.dimLE M n) (torusCP.duality M n).hom (torusCP.isSub_WA M n a _)
      (torusCP.isSub_WB M n a _ fun _ ↦ h) hloc).f
      ((torusCP.boxRelIso M m h a (torusCP.isSub_WA M n a _).isLocallyClosed_compl).toEquiv x)
      ((torusCP.boxIso M m h a (torusCP.isSub_WB M n a _ fun _ ↦ h).isLocallyClosed).toEquiv y) =
    (cubeCP.symAbsDuality m n).hom.f x y := by
  obtain ⟨x, c⟩ := x
  obtain ⟨y, c'⟩ := y
  rw [ladderRight, Hom.restrictDual_f, submatrix_apply, torusCP.boxRelIso_apply,
    torusCP.boxIso_apply, torusCP.duality, SymDuality.tensor_hom_f, cubeCP.symAbsDuality,
    HtpyEquiv.dualTensor_hom_f, koszul, koszul, mul_diagonal, mul_diagonal, kronecker_apply,
    kronecker_apply, torus.duality_boxRel_box, (torus.boxInj M m h a).deg_eq]

/-- **The B-pair of the box cut is Poincaré** (based level): the right column
`C^{n+4-*}(W_B) → C(W_B, Σ)` of the excision ladder is a homotopy equivalence, the transport of
`cube.symAbsDuality ⊗ φ_CP` (`boxCut_ladderRightEquiv_hom`).  Its inverse and homotopies are
those of `interval.symRelDuality` (inverse `e₀^* ε`), which are global on each interval factor:
their propagation is the side length of the box, not the mesh. -/
def torusCP.boxCut_ladderRightEquiv :
    HtpyEquiv (((torusCP M n).restrict (torusCP.WB M n a fun _ ↦ m + 1)
        (torusCP.isSub_WB M n a _ fun _ ↦ h).isLocallyClosed).dual (n + 4)
        ((torusCP.dimLE M n).restrict _ _))
      ((torusCP M n).restrict (fun σ ↦ ¬torusCP.WA M n a (fun _ ↦ m + 1) σ)
        (torusCP.isSub_WA M n a _).isLocallyClosed_compl) :=
  (cubeCP.symAbsDuality m n).transport (torusCP.boxIso M m h a _) (torusCP.boxRelIso M m h a _) _

theorem torusCP.boxCut_ladderRightEquiv_hom
    (hloc : ∀ σ τ, (torusCP.duality M n).hom.f σ τ ≠ 0 →
      ¬torusCP.WB M n a (fun _ ↦ m + 1) τ → torusCP.WA M n a (fun _ ↦ m + 1) σ) :
    (torusCP.boxCut_ladderRightEquiv M m h a).hom =
      ladderRight (torusCP.dimLE M n) (torusCP.duality M n).hom (torusCP.isSub_WA M n a _)
        (torusCP.isSub_WB M n a _ fun _ ↦ h) hloc := by
  refine Hom.ext (Matrix.ext fun ρ σ ↦ ?_)
  obtain ⟨x, rfl⟩ := (torusCP.boxRelIso M m h a
    (torusCP.isSub_WA M n a _).isLocallyClosed_compl).toEquiv.surjective ρ
  obtain ⟨y, rfl⟩ := (torusCP.boxIso M m h a
    (torusCP.isSub_WB M n a _ fun _ ↦ h).isLocallyClosed).toEquiv.surjective σ
  rw [torusCP.boxCut_ladderRightEquiv, HtpyEquiv.transport_hom_f_apply,
    torusCP.boxCut_ladderRight_apply]

end BoxCP

end BasedComplex

end HSFormal.Cubical

end

end

end _Consolidated_009

-- Source: HSFormal.Cubical.PinchPair
section _Consolidated_010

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
  · simp [hd]
  by_cases h0 : φ.f κ τ = 0
  · simp [h0]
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
  · simp [hd]
  by_cases h0 : φ.f σ κ = 0
  · simp [h0]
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
  · simp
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
  · simp [hAκ, hBκ]
  · simp [hAκ, hBκ]
  · simp [hAκ, hBκ]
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
    simp [cutBd]

end TwoSides

end BasedComplex

end HSFormal.Cubical

end

end

end _Consolidated_010

-- Source: HSFormal.Cubical.PinchFace
section _Consolidated_011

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
  · simp [h]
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
    rw [Fin.ext_iff, Fin.ext_iff]; simp [eq_comm]
  have hc : ∀ e : Fin (m + 1), Fin.last (m + 1) ≠ e.castSucc := fun e h ↦ by
    have := congrArg Fin.val h; simp at this; omega
  have h₁ : ∑ κ, (interval (m + 1)).d (.inl (Fin.last _)) κ *
      interval.symMat m κ (.inl (Fin.last _)) = 1 / 2 := by
    rw [Finset.sum_eq_single (.inr (Fin.last m))]
    · simp [interval.symMat, hc]
    · rintro (v | e) _ hκ
      · simp
      · have : e ≠ Fin.last m := fun h ↦ hκ (by rw [h])
        simp [hc, (hs e).not.mpr this]
    · simp
  have h₂ : ∑ κ, interval.symMat m (.inl (Fin.last _)) κ *
      ((interval (m + 1)).dual 1 dimLE_oneDim).d κ (.inl (Fin.last _)) = -(1 / 2) := by
    rw [Finset.sum_eq_single (.inr (Fin.last m))]
    · rw [dual_d_apply]; simp [interval.symMat, hc]
    · rintro (v | e) _ hκ
      · simp [interval.symMat]
      · have : e ≠ Fin.last m := fun h ↦ hκ (by rw [h])
        simp [interval.symMat, hc, (hs e).not.mpr this]
    · simp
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
  simp [sgn, interval.symMat]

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
  simp [cubeSym]

end Cube

end BasedComplex

end HSFormal.Cubical

end
end

end _Consolidated_011

-- Source: HSFormal.Cubical.PinchLocal
section _Consolidated_012

@[expose] public section

/-!
# Local inverses of the cube pair dualities (cubical module C8, controlled B-pairs)

`interval.relDuality` inverts the relative cap `F : C^{1-*}(I, ∂I) → C(I)` by `g = e₀^* ε`, which
is global: in the box of the cut its propagation is the side length of the box, which stays
fixed while the mesh tends to `0`.  So the cube pair dualities of `GridPair` are homotopy
equivalences but not controlled ones, and cannot make the B-pair of a cut Poincaré in the
controlled categories.  Here `F` gets a **local** inverse:

* `g(v_k) = e_k^*` (`k ≤ m`), `g(v_{m+1}) = e_m^*`, `g(e_i) = v_{i+1}^*` (`i < m`), `g(e_m) = 0`;
* `g F = 1` exactly, and `F g - 1 = d h + h d` with the single entry `h(v_{m+1}) = -e_m`
  (`interval.relDualityLoc`).

Every entry of `g` and `h` joins a cell to a face or coface.  Symmetrizing along the same local
flip homotopy as `GridPair` and transposing gives `interval.symAbsDualityLoc` with the *same*
chain map as `interval.symAbsDuality` (`interval.symAbsDualityLoc_hom`), and the tensor products
`cube.symAbsDualityLoc`, `cubeCP.symAbsDualityLoc` with the same maps as the C4 B-pair dualities
(`cube.symAbsDualityLoc_hom_f`).  Hence the B-pair map of the box cut
(`torusCP.boxCut_ladderRight_apply`) has a local inverse.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal.Cubical

open Matrix
open scoped Kronecker

namespace BasedComplex

section Interval

variable (m : ℕ)

theorem fin_last_ne_castSucc (e : Fin (m + 1)) : Fin.last (m + 1) ≠ e.castSucc := fun h ↦ by
  have := congrArg Fin.val h; simp at this; omega

theorem fin_last_eq_succ_iff (e : Fin (m + 1)) : Fin.last (m + 1) = e.succ ↔ e = Fin.last m := by
  rw [Fin.ext_iff, Fin.ext_iff]; simp [eq_comm]

/-- The local inverse `g` on all cells (rows: cochains, columns: chains). -/
def interval.locG : Matrix (interval (m + 1)).X (interval (m + 1)).X ℚ :=
  Matrix.of fun τ σ ↦ match τ, σ with
    | .inr e, .inl v => (if v = e.castSucc then 1 else 0) +
        (if e = Fin.last m ∧ v = Fin.last (m + 1) then 1 else 0)
    | .inl w, .inr e => if w = e.succ ∧ w ≠ Fin.last (m + 1) then 1 else 0
    | _, _ => 0

/-- The relative cap `F` on all cells (zero on the end columns). -/
def interval.capFull : Matrix (interval (m + 1)).X (interval (m + 1)).X ℚ :=
  Matrix.of fun τ σ ↦ match τ, σ with
    | .inl v, .inr e => if v = e.castSucc then 1 else 0
    | .inr e, .inl v => if v = e.succ ∧ v ≠ Fin.last (m + 1) then 1 else 0
    | _, _ => 0

/-- The homotopy `h(v_{m+1}) = -e_m`. -/
def interval.locH : Matrix (interval (m + 1)).X (interval (m + 1)).X ℚ :=
  Matrix.of fun τ σ ↦ match τ, σ with
    | .inr e, .inl v => if e = Fin.last m ∧ v = Fin.last (m + 1) then -1 else 0
    | _, _ => 0

theorem interval.capRel_f_eq (σ : (interval (m + 1)).X) (τ : (interval.rel m).X) :
    (interval.capRel m).f σ τ = interval.capFull m σ τ.1 := by
  rw [interval.capRel_f]
  obtain ⟨τ, hτ⟩ := τ
  simp only [interval.IsEnd, not_or] at hτ
  rcases σ with v | e <;> rcases τ with w | f
  · rfl
  · rfl
  · have hw : w ≠ Fin.last (m + 1) := fun h ↦ hτ.2 (by rw [h])
    simp [interval.capFull, hw]
  · rfl

theorem interval.locG_end {κ σ : (interval (m + 1)).X} (h : interval.locG m κ σ ≠ 0) :
    ¬interval.IsEnd m κ := by
  rintro (rfl | rfl) <;> rcases σ with v | e <;>
    simp [interval.locG, (Fin.succ_ne_zero _).symm] at h

/-- `g F = 1` on the relative cells. -/
theorem interval.locG_mul_capFull (τ σ : (interval (m + 1)).X) (hτ : ¬interval.IsEnd m τ)
    (hσ : ¬interval.IsEnd m σ) :
    (interval.locG m * interval.capFull m) τ σ = if τ = σ then 1 else 0 := by
  simp only [interval.IsEnd, not_or] at hτ hσ
  rcases τ with v | e <;> rcases σ with w | f <;>
    simp [Matrix.mul_apply, Fintype.sum_sum_type, interval.locG, interval.capFull] at hτ hσ ⊢
  · simp only [hσ.2, hτ.2, not_false_eq_true, and_true]
    rw [sum_ite_succ_eq, dite_eq_right hσ.1, Fin.succ_pred]
  · simp [eq_comm]

/-- `F g - 1 = d h + h d` on all cells. -/
theorem interval.capFull_mul_locG : interval.capFull m * interval.locG m - 1 =
    (interval (m + 1)).d * interval.locH m + interval.locH m * (interval (m + 1)).d := by
  ext τ σ
  rcases τ with v | e <;> rcases σ with w | f <;>
    simp [Matrix.mul_apply, Fintype.sum_sum_type, interval.locG, interval.capFull, interval.locH,
      Matrix.one_apply]
  all_goals simp only [ite_and]
  all_goals simp [Finset.sum_ite_eq', sum_ite_castSucc_eq]
  · by_cases hv : v = Fin.last (m + 1)
    · subst hv
      by_cases hw : w = Fin.last (m + 1)
      · subst hw; simp [fin_last_ne_castSucc m _]
      · simp [hw, Ne.symm hw]
    · rw [dite_eq_right hv]
      have e₁ : v.castPred hv = Fin.last m ↔ v = (Fin.last m).castSucc :=
        ⟨fun h ↦ by rw [← h, Fin.castSucc_castPred], fun h ↦ by simp [h]⟩
      by_cases hw : w = Fin.last (m + 1)
      · subst hw; simp [e₁, hv, Ne.symm hv]
      · simp [hw, eq_comm]
  · by_cases he : e = Fin.last m
    · subst he
      simp [fin_last_eq_succ_iff, eq_comm]
    · simp [he]
      by_cases hf : f = e
      · simp [hf, he]
      · simp [hf, Ne.symm hf]

/-- `g` is a chain map (full form). -/
theorem interval.dual_mul_locG (τ σ : (interval (m + 1)).X) (hτ : ¬interval.IsEnd m τ) :
    ∑ κ, -((-1 : ℚ) ^ (interval (m + 1)).deg κ * (interval (m + 1)).d κ τ) *
      interval.locG m κ σ = (interval.locG m * (interval (m + 1)).d) τ σ := by
  simp only [interval.IsEnd, not_or] at hτ
  rcases τ with v | e <;> rcases σ with w | f <;>
    simp [Matrix.mul_apply, Fintype.sum_sum_type, interval.locG] at hτ ⊢
  simp only [ite_and]
  simp [Finset.sum_ite_eq']
  simp only [add_mul, mul_sub, ite_mul, one_mul, zero_mul, Finset.sum_add_distrib,
    Finset.sum_sub_distrib]
  simp [Finset.sum_ite_eq']
  have hfe : f.succ = e.castSucc → f ≠ Fin.last m := fun h h' ↦ by
    subst h'; have := congrArg Fin.val h; simp at this; omega
  by_cases he : e = Fin.last m
  · subst he
    by_cases hf : f = Fin.last m
    · subst hf; simp [eq_comm]
    · simp [hf, Ne.symm hf, fin_last_eq_succ_iff, eq_comm]
  · by_cases hf : f = Fin.last m
    · subst hf
      simp [he]
    · by_cases h1 : f = e
      · subst h1; simp [hf, eq_comm]
      · simp [hf, he, h1, Ne.symm h1, eq_comm]

/-- **The local inverse** `g : C(I) → C^{1-*}(I, ∂I)` of the relative cap. -/
def interval.gLoc : Hom (interval (m + 1)) ((interval.rel m).dual 1 (interval.dimLE_rel m)) where
  f := (interval.locG m).submatrix Subtype.val id
  deg0 τ σ h := by
    obtain ⟨τ, hτ⟩ := τ
    change ((1 - (interval (m + 1)).deg τ : ℕ) : ℤ) = ((interval (m + 1)).deg σ : ℤ) + 0
    rcases τ with v | e <;> rcases σ with w | f <;>
      simp [interval.locG] at h ⊢
  comm := by
    ext τ σ
    rw [Matrix.mul_apply, show ((interval.locG m).submatrix Subtype.val id * (interval (m + 1)).d) τ σ =
      (interval.locG m * (interval (m + 1)).d) τ.1 σ from rfl,
      ← interval.dual_mul_locG m τ.1 σ τ.2, ← sum_subtype_eq (P := fun κ ↦
      ¬interval.IsEnd m κ) _ fun κ h ↦ interval.locG_end m (right_ne_zero_of_mul h)]
    refine Finset.sum_congr rfl fun κ _ ↦ ?_
    rw [dual_d_apply]
    simp only [submatrix_apply, id]
    change (-1 : ℚ) ^ 1 * ((-1) ^ (interval (m + 1)).deg κ.1 * (interval (m + 1)).d κ.1 τ.1) *
      interval.locG m κ.1 σ = _
    ring

/-- **The relative cap with a local inverse**: `F : C^{1-*}(I, ∂I) ≃ C(I)` with `g F = 1` and the
one-entry homotopy `h(v_{m+1}) = -e_m`. -/
def interval.relDualityLoc :
    HtpyEquiv ((interval.rel m).dual 1 (interval.dimLE_rel m)) (interval (m + 1)) where
  hom := interval.capRel m
  inv := interval.gLoc m
  homInv := Htpy.ofEq <| Hom.ext <| Matrix.ext fun τ σ ↦ by
    change ∑ κ, interval.locG m τ.1 κ * (interval.capRel m).f κ σ = (1 : Matrix _ _ ℚ) τ σ
    simp only [interval.capRel_f_eq]
    rw [← Matrix.mul_apply, interval.locG_mul_capFull m _ _ τ.2 σ.2, Matrix.one_apply]
    exact if_congr Subtype.ext_iff.symm rfl rfl
  invHom :=
    { h := interval.locH m
      deg1 := by
        rintro (v | e) (w | f) h <;> simp [interval.locH] at h
        rfl
      eq := by
        rw [← interval.capFull_mul_locG]
        ext τ σ
        rw [Matrix.sub_apply, Matrix.sub_apply, Hom.comp_f, Matrix.mul_apply, Matrix.mul_apply, Hom.id_f]
        congr 1
        rw [← sum_subtype_eq (P := fun κ ↦ ¬interval.IsEnd m κ) _ fun κ h ↦
          interval.locG_end m (right_ne_zero_of_mul h)]
        refine Finset.sum_congr rfl fun κ _ ↦ ?_
        rw [interval.capRel_f_eq]
        rfl }

theorem interval.relDualityLoc_hom : (interval.relDualityLoc m).hom = interval.capRel m := rfl

/-- The symmetric pair duality `C^{1-*}(I, ∂I) ≃ C(I)` with the local inverse. -/
def interval.symRelDualityLoc :
    HtpyEquiv ((interval.rel m).dual 1 (interval.dimLE_rel m)) (interval (m + 1)) :=
  (interval.relDualityLoc m).ofHtpy (Htpy.subNull _ _ (interval.halfFlip_hasDeg m))

theorem interval.symRelDualityLoc_hom :
    (interval.symRelDualityLoc m).hom = (interval.symRelDuality m).hom := rfl

/-- The opposite symmetric pair map `C^{1-*}(I) ≃ C(I, ∂I)` with local inverse and homotopies;
the same chain map as `interval.symAbsDuality`. -/
def interval.symAbsDualityLoc :
    HtpyEquiv ((interval (m + 1)).dual 1 dimLE_oneDim) (interval.rel m) :=
  (interval.symRelDualityLoc m).transpose (interval.dimLE_rel m) dimLE_oneDim

theorem interval.symAbsDualityLoc_hom :
    (interval.symAbsDualityLoc m).hom = (interval.symAbsDuality m).hom := rfl

end Interval

/-! ### Cubes -/

theorem HtpyEquiv.dualProd_hom_f_congr : (n : ℕ) → {C D : Fin n → BasedComplex} →
    (hC : ∀ i, (C i).DimLE 1) → (e e' : ∀ i, HtpyEquiv ((C i).dual 1 (hC i)) (D i)) →
    (∀ i, (e i).hom.f = (e' i).hom.f) →
    (HtpyEquiv.dualProd n hC e).hom.f = (HtpyEquiv.dualProd n hC e').hom.f
  | 0, _, _, _, _, _, _ => rfl
  | n + 1, _, _, hC, e, e', h => by
    rw [HtpyEquiv.dualProd_succ, HtpyEquiv.dualProd_succ, HtpyEquiv.castDim_hom_f,
      HtpyEquiv.castDim_hom_f, HtpyEquiv.dualTensor_hom_f, HtpyEquiv.dualTensor_hom_f, h 0,
      HtpyEquiv.dualProd_hom_f_congr n (fun i ↦ hC i.succ) (fun i ↦ e i.succ)
        (fun i ↦ e' i.succ) fun i ↦ h i.succ]

section Cube

variable (m n : ℕ)

/-- **The controlled cube pair duality** `C^{n-*}(Iⁿ) ≃ C(Iⁿ, ∂Iⁿ)`: the tensor product of the
local interval equivalences. -/
def cube.symAbsDualityLoc :
    HtpyEquiv ((cube (m + 1) n).dual n (cube.dimLE n (m + 1))) (cubeRel m n) :=
  HtpyEquiv.dualProd n _ fun _ ↦ interval.symAbsDualityLoc m

theorem cube.symAbsDualityLoc_hom_f :
    (cube.symAbsDualityLoc m n).hom.f = (cube.symAbsDuality m n).hom.f :=
  HtpyEquiv.dualProd_hom_f_congr n _ _ _ fun _ ↦ rfl

/-- The controlled B-pair duality `C^{n+4-*}(Iⁿ ⊗ CP) ≃ C(Iⁿ, ∂Iⁿ) ⊗ CP`. -/
def cubeCP.symAbsDualityLoc :
    HtpyEquiv (((cube (m + 1) n).tensor CPcell).dual (n + 4)
      ((cube.dimLE n (m + 1)).tensor CPcell.dimLE)) ((cubeRel m n).tensor CPcell) :=
  (cube.symAbsDualityLoc m n).dualTensor CPcell.duality.toHtpyEquiv

theorem cubeCP.symAbsDualityLoc_hom_f :
    (cubeCP.symAbsDualityLoc m n).hom.f = (cubeCP.symAbsDuality m n).hom.f := by
  rw [cubeCP.symAbsDualityLoc, cubeCP.symAbsDuality, HtpyEquiv.dualTensor_hom_f,
    HtpyEquiv.dualTensor_hom_f, cube.symAbsDualityLoc_hom_f]

end Cube

end BasedComplex

end HSFormal.Cubical

end
end

end _Consolidated_012

-- Source: HSFormal.Cubical.PinchControl
section _Consolidated_013

@[expose] public section

/-!
# Propagation of the local cube pair dualities (cubical module C8, controlled B-pairs)

Radii of homotopy equivalences (`HtpyEquiv.PropLE` of `GridSeam`) survive Ranicki
transposition (`HtpyEquiv.PropLE.transpose`) and changing the map along a homotopy
(`HtpyEquiv.PropLE.ofHtpy`).  For the arc `[a, a + m + 1]` of `C_M` on `ℝ/Lℤ` with centre labels
the local interval pair duality has radii `η/2` (maps) and `η` (homotopies), `η = L/M` the mesh
(`interval.symAbsDualityLoc_propLE`), and so do the tensor products
(`cube.symAbsDualityLoc_propLE`, `cubeCP.symAbsDualityLoc_propLE`): **the B-pair duality of a
box cut is controlled**, with radii tending to `0` with the mesh, uniformly in the side length of
the box.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal.Cubical

open Matrix
open scoped Kronecker ENNReal

namespace BasedComplex

section Transport

variable {E : Type*} [PseudoEMetricSpace E]

/-- Radii survive Ranicki transposition (the labels swap sides). -/
theorem HtpyEquiv.PropLE.transpose {C D : BasedComplex} {N : ℕ} {hC : C.DimLE N}
    {hD : D.DimLE N} {e : HtpyEquiv (C.dual N hC) D} {a : C.X → E} {b : D.X → E}
    {r s : ℝ≥0∞} (he : e.PropLE a b r s) : (e.transpose hC hD).PropLE b a r s := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · change prop (C.eps N * e.hom.fᵀ) b a ≤ r
    exact prop_mul_le_of_le (prop_transpose.trans_le he.hom) (prop_diagonal_le _ _)
      (by rw [add_zero])
  · change prop (e.inv.fᵀ * C.eps N) a b ≤ r
    exact prop_mul_le_of_le (prop_diagonal_le _ _) (prop_transpose.trans_le he.inv)
      (by rw [zero_add])
  · rw [HtpyEquiv.transpose, HtpyEquiv.trans_homInv_h]
    simp [bidualEquiv, HtpyEquiv.dual]
    change prop ((-(-1 : ℚ) ^ N) • (e.invHom.hᵀ * D.sgn)) b b ≤ s
    exact (prop_smul_le _).trans (prop_mul_le_of_le (prop_diagonal_le _ _)
      (prop_transpose.trans_le he.invHom) (by rw [zero_add]))
  · rw [HtpyEquiv.transpose, HtpyEquiv.trans_invHom_h]
    simp [bidualEquiv, HtpyEquiv.dual]
    change prop (C.eps N * (((-(-1 : ℚ) ^ N) • (e.homInv.hᵀ * (C.dual N hC).sgn)) * C.eps N))
      a a ≤ s
    refine prop_mul_le_of_le (prop_mul_le_of_le (prop_diagonal_le _ _) ((prop_smul_le _).trans
      (prop_mul_le_of_le (prop_diagonal_le _ _) (prop_transpose.trans_le he.homInv)
        (by rw [zero_add]))) (by rw [zero_add])) (prop_diagonal_le _ _) (by rw [add_zero])

/-- Radii survive replacing the map by a homotopic one (`HtpyEquiv.ofHtpy`). -/
theorem HtpyEquiv.PropLE.ofHtpy {A B : BasedComplex} {e : HtpyEquiv A B} {f : Hom A B}
    (H : Htpy e.hom f) {a : A.X → E} {b : B.X → E} {r s t : ℝ≥0∞} (he : e.PropLE a b r s)
    (hf : prop f.f a b ≤ r) (hH : prop H.h a b ≤ t) (hrt : r + t ≤ s) :
    (e.ofHtpy H).PropLE a b r s := by
  refine ⟨hf, he.inv, ?_, ?_⟩
  · change prop (e.inv.f * -H.h + e.homInv.h) a a ≤ s
    exact prop_add_le.trans (max_le (prop_mul_le_of_le (prop_neg.trans_le hH) he.inv
      (by rw [add_comm]; exact hrt)) he.homInv)
  · change prop (-H.h * e.inv.f + e.invHom.h) b b ≤ s
    exact prop_add_le.trans (max_le (prop_mul_le_of_le he.inv (prop_neg.trans_le hH) hrt)
      he.invHom)

end Transport

/-! ### The interval inside an arc -/

section Arc

variable (L : ℝ) [Fact (0 < L)] (M m : ℕ) [NeZero M] (h : m + 1 < M) (a : Fin M)

/-- Cells of `I_{m+1}` that are faces of each other. -/
def interval.Adj : (interval (m + 1)).X → (interval (m + 1)).X → Prop
  | .inl v, .inr e => v = e.castSucc ∨ v = e.succ
  | .inr e, .inl v => v = e.castSucc ∨ v = e.succ
  | _, _ => False

theorem circle.arc_adj {x y : (interval (m + 1)).X} (hxy : interval.Adj m x y) :
    circle.Adj M ((circle.arc M a (m + 1) h).toFun x) ((circle.arc M a (m + 1) h).toFun y) := by
  have key : ∀ (v : Fin (m + 2)) (e : Fin (m + 1)), v = e.castSucc ∨ v = e.succ →
      (a + Fin.castLE (by omega) v : Fin M) = a + Fin.castLE (by omega) e ∨
        (a + Fin.castLE (by omega) v : Fin M) = a + Fin.castLE (by omega) e + 1 := by
    rintro v e (rfl | rfl)
    · exact .inl (congrArg (a + ·) (Fin.ext rfl))
    · refine .inr ?_
      rw [add_assoc]
      congr 1
      ext
      simp only [Fin.val_add, Fin.val_castLE, Fin.val_succ, Fin.val_one', Nat.add_mod_mod]
      exact (Nat.mod_eq_of_lt (by have := e.2; omega)).symm
  rcases x with v | e <;> rcases y with w | f <;> simp only [interval.Adj] at hxy
  · exact key v f hxy
  · exact key w e hxy

/-- The centre labels of the arc. -/
def interval.arcLabel : (interval (m + 1)).X → AddCircle L :=
  circle.center L M ∘ (circle.arc M a (m + 1) h).toFun

variable {L M m h a}

/-- Matrices supported on faces have radius `η/2`. -/
theorem interval.prop_le_of_adj {A B : Type*} {α : A → (interval (m + 1)).X}
    {β : B → (interval (m + 1)).X} {u : Matrix B A ℚ}
    (hu : ∀ b a', u b a' ≠ 0 → interval.Adj m (β b) (α a')) :
    prop u (interval.arcLabel L M m h a ∘ α) (interval.arcLabel L M m h a ∘ β) ≤
      ENNReal.ofReal (mesh L M / 2) :=
  prop_le_iff.mpr fun b a' hba ↦ circle.edist_center_le L M (circle.arc_adj M m h a (hu b a' hba))

omit [Fact (0 < L)] in
/-- Matrices supported on the diagonal have radius `0`. -/
theorem interval.prop_le_of_eq {A B : Type*} {α : A → (interval (m + 1)).X}
    {β : B → (interval (m + 1)).X} {u : Matrix B A ℚ} (hu : ∀ b a', u b a' ≠ 0 → β b = α a')
    {r : ℝ≥0∞} : prop u (interval.arcLabel L M m h a ∘ α) (interval.arcLabel L M m h a ∘ β) ≤ r :=
  prop_le_iff.mpr fun b a' hba ↦ by
    rw [Function.comp_apply, Function.comp_apply, hu b a' hba, edist_self]
    exact zero_le

theorem interval.half_le_mesh : ENNReal.ofReal (mesh L M / 2) ≤ ENNReal.ofReal (mesh L M) :=
  ENNReal.ofReal_le_ofReal (by linarith [mesh_pos L M])

theorem interval.half_add_half :
    ENNReal.ofReal (mesh L M / 2) + ENNReal.ofReal (mesh L M / 2) ≤ ENNReal.ofReal (mesh L M) := by
  rw [← ENNReal.ofReal_add (by linarith [mesh_pos L M]) (by linarith [mesh_pos L M])]
  exact ENNReal.ofReal_le_ofReal (by linarith)

/-- **Radii of the local relative cap**: `F`, `g` and the homotopy `h` join faces. -/
theorem interval.relDualityLoc_propLE :
    (interval.relDualityLoc m).PropLE (interval.arcLabel L M m h a ∘ Subtype.val)
      (interval.arcLabel L M m h a) (ENNReal.ofReal (mesh L M / 2))
      (ENNReal.ofReal (mesh L M)) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · refine interval.prop_le_of_adj (β := id) fun σ τ hστ ↦ ?_
    change (interval.capRel m).f σ τ ≠ 0 at hστ
    rw [interval.capRel_f_eq] at hστ
    rcases σ with v | e <;> rcases τ with ⟨w | f, hτ⟩ <;>
      simp [interval.capFull] at hστ <;> simp [interval.Adj, hστ]
  · refine interval.prop_le_of_adj (α := id) fun τ σ hστ ↦ ?_
    change interval.locG m τ.1 σ ≠ 0 at hστ
    obtain ⟨τ, hτ⟩ := τ
    rcases τ with v | e <;> rcases σ with w | f <;> simp [interval.locG] at hστ
    · simp [interval.Adj, hστ.1]
    · by_cases h₁ : w = e.castSucc
      · simp [interval.Adj, h₁]
      · rw [ite_eq_right h₁, zero_add] at hστ
        have := (ite_ne_right_iff.mp hστ).1
        simp [interval.Adj, this.2, this.1]
  · change prop (Htpy.ofEq _).h _ _ ≤ _
    erw [Htpy.ofEq_h, prop_zero]
    exact zero_le
  · refine (interval.prop_le_of_adj (α := id) (β := id) fun τ σ hστ ↦ ?_).trans
      interval.half_le_mesh
    change interval.locH m τ σ ≠ 0 at hστ
    rcases τ with v | e <;> rcases σ with w | f <;> simp [interval.locH] at hστ
    simp [interval.Adj, hστ.1, hστ.2]

/-- Radii of the symmetric local pair duality. -/
theorem interval.symRelDualityLoc_propLE :
    (interval.symRelDualityLoc m).PropLE (interval.arcLabel L M m h a ∘ Subtype.val)
      (interval.arcLabel L M m h a) (ENNReal.ofReal (mesh L M / 2))
      (ENNReal.ofReal (mesh L M)) := by
  refine HtpyEquiv.PropLE.ofHtpy (t := 0) _ interval.relDualityLoc_propLE ?_ ?_ ?_
  · refine interval.prop_le_of_adj (β := id) fun σ τ hστ ↦ ?_
    change (interval.symCapRel m).f σ τ ≠ 0 at hστ
    rw [interval.symCapRel_f, submatrix_apply] at hστ
    obtain ⟨τ, hτ⟩ := τ
    rcases σ with v | e <;> rcases τ with w | f <;> simp [interval.symMat] at hστ
    · by_cases h₁ : v = f.castSucc
      · simp [interval.Adj, h₁]
      · simp [h₁] at hστ; simp [interval.Adj, hστ]
    · by_cases h₁ : w = e.succ
      · simp [interval.Adj, h₁]
      · simp [h₁] at hστ; simp [interval.Adj, hστ]
  · refine interval.prop_le_of_eq (β := id) fun σ τ hστ ↦ ?_
    change interval.halfFlip m σ τ ≠ 0 at hστ
    obtain ⟨τ, hτ⟩ := τ
    rcases σ with v | e <;> rcases τ with w | f <;>
      simp [interval.halfFlip, interval.halfFlipFull] at hστ
    simp [hστ]
  · rw [add_zero]; exact interval.half_le_mesh

/-- **Radii of the controlled interval B-pair duality** `C^{1-*}(I) ≃ C(I, ∂I)`. -/
theorem interval.symAbsDualityLoc_propLE :
    (interval.symAbsDualityLoc m).PropLE (interval.arcLabel L M m h a)
      (interval.arcLabel L M m h a ∘ Subtype.val) (ENNReal.ofReal (mesh L M / 2))
      (ENNReal.ofReal (mesh L M)) :=
  interval.symRelDualityLoc_propLE.transpose

end Arc

/-! ### Cubes in the torus -/

section Cube

variable (L : ℝ) [Fact (0 < L)] (M m : ℕ) [NeZero M] (h : m + 1 < M)

/-- **The B-pair duality of a box is controlled**: radii `η/2` and `η` for the product labels
of the arcs `[a_i, a_i + m + 1]` (the torus centres of the box, `torus.prodLabel_boxInj`). -/
theorem cube.symAbsDualityLoc_propLE (n : ℕ) (a : Fin n → Fin M) :
    (cube.symAbsDualityLoc m n).PropLE (prodLabel n fun i ↦ interval.arcLabel L M m h (a i))
      (prodLabel n fun i ↦ interval.arcLabel L M m h (a i) ∘ Subtype.val)
      (ENNReal.ofReal (mesh L M / 2)) (ENNReal.ofReal (mesh L M)) :=
  HtpyEquiv.PropLE.dualProd interval.half_add_half n fun _ ↦ interval.symAbsDualityLoc_propLE

/-- The same with `CPcell` (labels on the cube factor). -/
theorem cubeCP.symAbsDualityLoc_propLE (n : ℕ) (a : Fin n → Fin M) :
    (cubeCP.symAbsDualityLoc m n).PropLE
      (fun q ↦ prodLabel n (fun i ↦ interval.arcLabel L M m h (a i)) q.1)
      (fun q ↦ prodLabel n (fun i ↦ interval.arcLabel L M m h (a i) ∘ Subtype.val) q.1)
      (ENNReal.ofReal (mesh L M / 2)) (ENNReal.ofReal (mesh L M)) :=
  (cube.symAbsDualityLoc_propLE L M m h n a).dualTensor_fst _

omit [Fact (0 < L)] in
/-- The product labels of the arcs are the torus centres of the box cells. -/
theorem torus.prodLabel_boxInj : (n : ℕ) → (a : Fin n → Fin M) → (x : (cube (m + 1) n).X) →
    prodLabel n (fun i ↦ interval.arcLabel L M m h (a i)) x =
      torus.center L M n ((torus.boxInj M m h a).toFun x)
  | 0, _, _ => funext fun i ↦ i.elim0
  | n + 1, a, ⟨x₀, x'⟩ => by
    change (Fin.cons _ _ : Fin (n + 1) → AddCircle L) = Fin.cons _ _
    rw [torus.prodLabel_boxInj n (fun i ↦ a i.succ) x']
    rfl

end Cube

end BasedComplex

end HSFormal.Cubical

end
end

end _Consolidated_013
