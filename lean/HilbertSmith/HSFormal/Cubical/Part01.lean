/-
Copyright (c) 2026 A. Dabrowski, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Core.Part01
public import HSFormal.Core.Part02
public import HSFormal.Core.Part04
public import HSFormal.LTheory.Part01
public import HSFormal.LTheory.Part03
public import HSFormal.LTheory.Part09
public import Mathlib.Algebra.GroupWithZero.Basic
public import Mathlib.Algebra.Homology.Homotopy
public import Mathlib.Algebra.Order.Ring.Int
public import Mathlib.Data.ZMod.Basic
public import Mathlib.LinearAlgebra.Matrix.Kronecker
public import Mathlib.Tactic.LinearCombination

/-!
# `HSFormal.Cubical.Part01`

Consolidated from 10 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: HSFormal.Cubical.Based
section _Consolidated_001

@[expose] public section

/-!
# Based rational chain complexes (cubical chain model, module C1)

A `BasedComplex` is a finite type of cells with degrees and one boundary matrix in the
target-row convention of `HSFormal.prop`: `d σ τ` is the coefficient of `σ` in `∂τ`.  Chain
maps, homotopies and homotopy equivalences are matrices subject to one exact identity each.
The tensor product has the Koszul differential `d ⊗ₖ 1 + sgn ⊗ₖ d` with `sgn = diag (-1)^deg`,
and maps and homotopies tensor with the matching signs.  `restrict` cuts out subcomplexes,
quotients and relative complexes; a `CellEmbedding` is a cellular inclusion onto a subcomplex
(the boxes of a grid).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.Cubical

open Matrix
open scoped Kronecker

/-- A finite based rational chain complex in total-matrix form. -/
structure BasedComplex where
  X : Type
  [fin : Fintype X]
  [dec : DecidableEq X]
  deg : X → ℕ
  d : Matrix X X ℚ
  d_deg : ∀ σ τ, d σ τ ≠ 0 → deg τ = deg σ + 1
  d_d : d * d = 0

attribute [instance] BasedComplex.fin BasedComplex.dec

theorem exists_mul_apply_ne_zero {l m n : Type*} [Fintype m] {v : Matrix l m ℚ}
    {u : Matrix m n ℚ} {a : l} {b : n} (h : (v * u) a b ≠ 0) : ∃ c, v a c ≠ 0 ∧ u c b ≠ 0 := by
  obtain ⟨c, -, hc⟩ := Finset.exists_ne_zero_of_sum_ne_zero h
  exact ⟨c, left_ne_zero_of_mul hc, right_ne_zero_of_mul hc⟩

theorem exists_mulVec_ne_zero {m n : Type*} [Fintype n] {u : Matrix m n ℚ} {γ : n → ℚ} {a : m}
    (h : (u *ᵥ γ) a ≠ 0) : ∃ c, u a c ≠ 0 ∧ γ c ≠ 0 := by
  obtain ⟨c, -, hc⟩ := Finset.exists_ne_zero_of_sum_ne_zero h
  exact ⟨c, left_ne_zero_of_mul hc, right_ne_zero_of_mul hc⟩

namespace BasedComplex

variable {A B C C' C'' D D' D'' : BasedComplex}

/-- The Koszul sign matrix `diag (-1)^deg`. -/
def sgn (C : BasedComplex) : Matrix C.X C.X ℚ := diagonal fun σ ↦ (-1) ^ C.deg σ

/-- `u : C → D` raises degrees by exactly `k` on its support. -/
def HasDeg (C D : BasedComplex) (k : ℤ) (u : Matrix D.X C.X ℚ) : Prop :=
  ∀ σ τ, u σ τ ≠ 0 → (D.deg σ : ℤ) = C.deg τ + k

namespace HasDeg

variable {k l : ℤ} {u v : Matrix D.X C.X ℚ}

theorem zero : HasDeg C D k 0 := fun _ _ h ↦ (h rfl).elim

theorem one : HasDeg C C 0 1 := fun σ τ h ↦ by
  rw [Matrix.one_apply] at h; split_ifs at h with hst
  · simp [hst]
  · exact (h rfl).elim

theorem add (hu : HasDeg C D k u) (hv : HasDeg C D k v) : HasDeg C D k (u + v) := fun σ τ h ↦ by
  by_cases h' : u σ τ = 0
  · exact hv σ τ (by simpa [h'] using h)
  · exact hu σ τ h'

theorem smul (c : ℚ) (hu : HasDeg C D k u) : HasDeg C D k (c • u) :=
  fun σ τ h ↦ hu σ τ (right_ne_zero_of_mul h)

theorem neg (hu : HasDeg C D k u) : HasDeg C D k (-u) := by
  simpa using hu.smul (-1)

theorem sub (hu : HasDeg C D k u) (hv : HasDeg C D k v) : HasDeg C D k (u - v) := by
  rw [sub_eq_add_neg]; exact hu.add hv.neg

theorem mul {w : Matrix A.X D.X ℚ} (hw : HasDeg D A l w) (hu : HasDeg C D k u) :
    HasDeg C A (k + l) (w * u) := fun σ τ h ↦ by
  obtain ⟨c, h₁, h₂⟩ := exists_mul_apply_ne_zero h
  rw [hw σ c h₁, hu c τ h₂]; ring

theorem of_eq {k' : ℤ} (hu : HasDeg C D k u) (h : k = k') : HasDeg C D k' u := h ▸ hu

/-- Koszul signs: `sgn_D u = (-1)^k u sgn_C`. -/
theorem sgn_mul (hu : HasDeg C D k u) : D.sgn * u = ((-1 : ℚ) ^ k) • (u * C.sgn) := by
  ext σ τ
  simp only [sgn, diagonal_mul, mul_diagonal, Matrix.smul_apply, smul_eq_mul]
  by_cases h : u σ τ = 0
  · simp [h]
  · rw [← zpow_natCast, hu σ τ h, zpow_add₀ (by norm_num), zpow_natCast]; ring

end HasDeg

theorem d_hasDeg (C : BasedComplex) : HasDeg C C (-1) C.d := fun σ τ h ↦ by
  rw [C.d_deg σ τ h]; push_cast; ring

/-- The augmentation `ε`: the coefficient sum over vertices. -/
def aug (C : BasedComplex) (σ : C.X) : ℚ := if C.deg σ = 0 then 1 else 0

/-- `i ε` with base vertex `b`: the matrix `σ ↦ ε(σ) b`. -/
def augAt (C : BasedComplex) (b : C.X) : Matrix C.X C.X ℚ :=
  Matrix.of fun σ τ ↦ if σ = b then C.aug τ else 0

theorem d_mul_augAt {b : C.X} (hb : C.deg b = 0) : C.d * C.augAt b = 0 := by
  ext σ τ
  simp only [Matrix.mul_apply, augAt, of_apply, mul_ite, mul_zero, Finset.sum_ite_eq',
    Finset.mem_univ, ite_true, Matrix.zero_apply]
  by_cases h : C.d σ b = 0
  · simp [h]
  · have := C.d_deg σ b h; omega

/-! ### Koszul sign -/

theorem sgn_hasDeg (C : BasedComplex) : HasDeg C C 0 C.sgn := fun σ τ h ↦ by
  by_cases hs : σ = τ
  · simp [hs]
  · exact (h (diagonal_apply_ne _ hs)).elim

theorem sgn_mul_sgn (C : BasedComplex) : C.sgn * C.sgn = 1 := by
  simp only [sgn, diagonal_mul_diagonal, ← pow_add, ← two_mul, pow_mul]; simp

theorem HasDeg.sgn_comm {u : Matrix D.X C.X ℚ} (hu : HasDeg C D 0 u) :
    D.sgn * u = u * C.sgn := by simpa using hu.sgn_mul

theorem HasDeg.sgn_anticomm {u : Matrix D.X C.X ℚ} (hu : HasDeg C D 1 u) :
    D.sgn * u = -(u * C.sgn) := by simpa using hu.sgn_mul

theorem d_sgn (C : BasedComplex) : C.d * C.sgn = -(C.sgn * C.d) := by
  rw [C.d_hasDeg.sgn_mul]; simp

theorem sgn_augAt {b : C.X} (hb : C.deg b = 0) : C.sgn * C.augAt b = C.augAt b := by
  ext σ τ; simp only [sgn, diagonal_mul, augAt, of_apply]; split_ifs with h <;> simp [h, hb]

theorem augAt_sgn (b : C.X) : C.augAt b * C.sgn = C.augAt b := by
  ext σ τ; simp only [sgn, mul_diagonal, augAt, aug, of_apply]; split_ifs with h h' <;> simp_all

/-! ### Chain maps, homotopies, equivalences -/

/-- A chain map `C → D`. -/
@[ext]
structure Hom (C D : BasedComplex) where
  f : Matrix D.X C.X ℚ
  deg0 : HasDeg C D 0 f
  comm : D.d * f = f * C.d

/-- An exact chain homotopy `f - g = d h + h d`. -/
structure Htpy {C D : BasedComplex} (f g : Hom C D) where
  h : Matrix D.X C.X ℚ
  deg1 : HasDeg C D 1 h
  eq : f.f - g.f = D.d * h + h * C.d

namespace Hom

/-- The identity chain map. -/
def id (C : BasedComplex) : Hom C C := ⟨1, HasDeg.one, by simp⟩

/-- Composition `g ∘ f` (matrix product `g.f * f.f`). -/
def comp (g : Hom D D') (f : Hom C D) : Hom C D' :=
  ⟨g.f * f.f, by simpa using g.deg0.mul f.deg0, by
    rw [← Matrix.mul_assoc, g.comm, Matrix.mul_assoc, f.comm, Matrix.mul_assoc]⟩

@[simp] theorem id_f : (id C).f = 1 := rfl
@[simp] theorem comp_f (g : Hom D D') (f : Hom C D) : (g.comp f).f = g.f * f.f := rfl

theorem comp_id (f : Hom C D) : f.comp (id C) = f := Hom.ext (Matrix.mul_one _)
theorem id_comp (f : Hom C D) : (id D).comp f = f := Hom.ext (Matrix.one_mul _)
theorem comp_assoc (h : Hom D' D'') (g : Hom D D') (f : Hom C D) :
    (h.comp g).comp f = h.comp (g.comp f) := Hom.ext (Matrix.mul_assoc _ _ _)

/-- The sum of chain maps. -/
def add (f g : Hom C D) : Hom C D :=
  ⟨f.f + g.f, f.deg0.add g.deg0, by rw [Matrix.mul_add, Matrix.add_mul, f.comm, g.comm]⟩

/-- A scalar multiple of a chain map. -/
def smul (c : ℚ) (f : Hom C D) : Hom C D :=
  ⟨c • f.f, f.deg0.smul c, by rw [Matrix.mul_smul, Matrix.smul_mul, f.comm]⟩

end Hom

namespace Htpy

variable {f g k : Hom C D}

/-- The zero homotopy. -/
def refl (f : Hom C D) : Htpy f f := ⟨0, HasDeg.zero, by simp⟩

/-- Equal maps are homotopic. -/
def ofEq (h : f = g) : Htpy f g := h ▸ refl f

/-- The reversed homotopy `-h`. -/
def symm (H : Htpy f g) : Htpy g f :=
  ⟨-H.h, H.deg1.neg, by rw [Matrix.mul_neg, Matrix.neg_mul, ← neg_add, ← H.eq, neg_sub]⟩

/-- The concatenated homotopy `h + h'`. -/
def trans (H : Htpy f g) (H' : Htpy g k) : Htpy f k :=
  ⟨H.h + H'.h, H.deg1.add H'.deg1, by
    rw [Matrix.mul_add, Matrix.add_mul, ← sub_add_sub_cancel f.f g.f k.f, H.eq, H'.eq]; abel⟩

/-- Postcomposition `p ∘ H`. -/
def compLeft (p : Hom D D') (H : Htpy f g) : Htpy (p.comp f) (p.comp g) :=
  ⟨p.f * H.h, by simpa using p.deg0.mul H.deg1, by
    simp only [Hom.comp_f, ← Matrix.mul_sub, H.eq, Matrix.mul_add, ← Matrix.mul_assoc, p.comm]⟩

/-- Precomposition `H ∘ p`. -/
def compRight (H : Htpy f g) (p : Hom C' C) : Htpy (f.comp p) (g.comp p) :=
  ⟨H.h * p.f, by simpa using H.deg1.mul p.deg0, by
    simp only [Hom.comp_f, ← Matrix.sub_mul, H.eq, Matrix.add_mul, Matrix.mul_assoc, p.comm]⟩

/-- Homotopic maps compose to homotopic maps. -/
def comp {f' g' : Hom D D'} (H' : Htpy f' g') (H : Htpy f g) : Htpy (f'.comp f) (g'.comp g) :=
  (H'.compRight f).trans (H.compLeft g')

/-- Transport a homotopy along equalities of its endpoints. -/
def congr {f' g' : Hom C D} (H : Htpy f g) (hf : f = f') (hg : g = g') : Htpy f' g' :=
  hf ▸ hg ▸ H

end Htpy

/-- A chain homotopy equivalence with explicit homotopies. -/
structure HtpyEquiv (C D : BasedComplex) where
  hom : Hom C D
  inv : Hom D C
  homInv : Htpy (inv.comp hom) (Hom.id C)
  invHom : Htpy (hom.comp inv) (Hom.id D)

namespace HtpyEquiv

/-- The identity equivalence. -/
def refl (C : BasedComplex) : HtpyEquiv C C :=
  ⟨Hom.id C, Hom.id C, Htpy.ofEq (Hom.id_comp _), Htpy.ofEq (Hom.id_comp _)⟩

/-- The inverse equivalence. -/
def symm (e : HtpyEquiv C D) : HtpyEquiv D C := ⟨e.inv, e.hom, e.invHom, e.homInv⟩

/-- Composition of homotopy equivalences. -/
def trans (e : HtpyEquiv C D) (e' : HtpyEquiv D D') : HtpyEquiv C D' where
  hom := e'.hom.comp e.hom
  inv := e.inv.comp e'.inv
  homInv := by
    refine (((e'.homInv.compRight e.hom).compLeft e.inv).congr ?_ ?_).trans e.homInv
    · simp only [Hom.comp_assoc]
    · rw [Hom.id_comp]
  invHom := by
    refine (((e.invHom.compRight e'.inv).compLeft e'.hom).congr ?_ ?_).trans e'.invHom
    · simp only [Hom.comp_assoc]
    · rw [Hom.id_comp]

end HtpyEquiv

/-! ### Tensor products -/

/-- The point: one vertex, `d = 0`. -/
@[reducible]
def point : BasedComplex where
  X := Unit
  deg _ := 0
  d := 0
  d_deg _ _ h := (h rfl).elim
  d_d := by simp

/-- Tensor product, `d(a ⊗ b) = da ⊗ b + (-1)^|a| a ⊗ db`. -/
@[reducible]
def tensor (C D : BasedComplex) : BasedComplex where
  X := C.X × D.X
  deg p := C.deg p.1 + D.deg p.2
  d := C.d ⊗ₖ (1 : Matrix D.X D.X ℚ) + C.sgn ⊗ₖ D.d
  d_deg := by
    rintro ⟨σ, σ'⟩ ⟨τ, τ'⟩ h
    rw [Matrix.add_apply, kronecker_apply, kronecker_apply] at h
    by_cases h₁ : C.d σ τ * (1 : Matrix D.X D.X ℚ) σ' τ' = 0
    · rw [h₁, zero_add] at h
      have hs : σ = τ := by
        by_contra hs; exact h (by simp [sgn, diagonal_apply_ne _ hs])
      have := D.d_deg σ' τ' (right_ne_zero_of_mul h)
      simp only [hs, this]; omega
    · have hs : σ' = τ' := by
        by_contra hs; exact h₁ (by simp [one_apply_ne hs])
      have := C.d_deg σ τ (left_ne_zero_of_mul h₁)
      simp only [hs, this]; omega
  d_d := by
    have hS : C.sgn * C.d + C.d * C.sgn = 0 := by rw [d_sgn]; abel
    simp only [add_mul, mul_add, ← mul_kronecker_mul, C.d_d, D.d_d, Matrix.mul_one,
      Matrix.one_mul, zero_kronecker, kronecker_zero, zero_add, add_zero, sgn_mul_sgn]
    rw [← add_kronecker, hS, zero_kronecker]

theorem tensor_d : (C.tensor D).d = C.d ⊗ₖ (1 : Matrix D.X D.X ℚ) + C.sgn ⊗ₖ D.d := rfl

theorem tensor_sgn : (C.tensor D).sgn = C.sgn ⊗ₖ D.sgn := by
  simp [sgn, diagonal_kronecker_diagonal, pow_add]

theorem tensor_aug (p : (C.tensor D).X) : (C.tensor D).aug p = C.aug p.1 * D.aug p.2 := by
  simp only [aug, Nat.add_eq_zero_iff]; split_ifs <;> simp_all

theorem tensor_augAt (b : C.X) (b' : D.X) :
    (C.tensor D).augAt (b, b') = C.augAt b ⊗ₖ D.augAt b' := by
  ext ⟨σ, σ'⟩ ⟨τ, τ'⟩
  simp only [augAt, of_apply, kronecker_apply, tensor_aug, Prod.mk.injEq]
  split_ifs <;> simp_all

theorem sub_kronecker {l m n p : Type*} (A A' : Matrix l m ℚ) (B : Matrix n p ℚ) :
    (A - A') ⊗ₖ B = A ⊗ₖ B - A' ⊗ₖ B := by ext; simp [sub_mul]

theorem neg_kronecker {l m n p : Type*} (A : Matrix l m ℚ) (B : Matrix n p ℚ) :
    (-A) ⊗ₖ B = -(A ⊗ₖ B) := by ext; simp

theorem kronecker_sub {l m n p : Type*} (A : Matrix l m ℚ) (B B' : Matrix n p ℚ) :
    A ⊗ₖ (B - B') = A ⊗ₖ B - A ⊗ₖ B' := by ext; simp [mul_sub]

theorem HasDeg.kronecker {k l : ℤ} {u : Matrix C'.X C.X ℚ} {v : Matrix D'.X D.X ℚ}
    (hu : HasDeg C C' k u) (hv : HasDeg D D' l v) :
    HasDeg (C.tensor D) (C'.tensor D') (k + l) (u ⊗ₖ v) := by
  rintro ⟨σ, σ'⟩ ⟨τ, τ'⟩ h
  rw [kronecker_apply] at h
  have h₁ := hu σ τ (left_ne_zero_of_mul h)
  have h₂ := hv σ' τ' (right_ne_zero_of_mul h)
  simp only [Nat.cast_add, h₁, h₂]; ring

/-- Tensor product of chain maps. -/
def Hom.tensor (f : Hom C C') (g : Hom D D') : Hom (C.tensor D) (C'.tensor D') where
  f := f.f ⊗ₖ g.f
  deg0 := (f.deg0.kronecker g.deg0).of_eq (by simp)
  comm := by
    simp only [Matrix.add_mul, Matrix.mul_add, ← mul_kronecker_mul, Matrix.mul_one,
      Matrix.one_mul, f.comm, g.comm, f.deg0.sgn_comm]

@[simp] theorem Hom.tensor_f (f : Hom C C') (g : Hom D D') : (f.tensor g).f = f.f ⊗ₖ g.f := rfl

theorem Hom.tensor_comp (f' : Hom C' C'') (f : Hom C C') (g' : Hom D' D'') (g : Hom D D') :
    (f'.comp f).tensor (g'.comp g) = (f'.tensor g').comp (f.tensor g) :=
  Hom.ext (mul_kronecker_mul _ _ _ _)

theorem Hom.tensor_id : (Hom.id C).tensor (Hom.id D) = Hom.id (C.tensor D) :=
  Hom.ext one_kronecker_one

/-- `H ⊗ g : f ⊗ g ≃ f' ⊗ g`. -/
def Htpy.tensorRight {f f' : Hom C C'} (H : Htpy f f') (g : Hom D D') :
    Htpy (f.tensor g) (f'.tensor g) where
  h := H.h ⊗ₖ g.f
  deg1 := (H.deg1.kronecker g.deg0).of_eq (by simp)
  eq := by
    rw [Hom.tensor_f, Hom.tensor_f, ← sub_kronecker, H.eq, tensor_d, tensor_d, Matrix.add_mul,
      Matrix.mul_add,
      ← mul_kronecker_mul, ← mul_kronecker_mul, ← mul_kronecker_mul, ← mul_kronecker_mul, g.comm,
      H.deg1.sgn_anticomm, Matrix.mul_one, Matrix.one_mul, neg_kronecker, add_kronecker]
    abel

/-- `f ⊗ H : f ⊗ g ≃ f ⊗ g'`, with the Koszul sign `(f sgn) ⊗ H`. -/
def Htpy.tensorLeft (f : Hom C C') {g g' : Hom D D'} (H : Htpy g g') :
    Htpy (f.tensor g) (f.tensor g') where
  h := (f.f * C.sgn) ⊗ₖ H.h
  deg1 := by simpa using (f.deg0.mul C.sgn_hasDeg).kronecker H.deg1
  eq := by
    have e₁ : C'.d * (f.f * C.sgn) = -(f.f * C.sgn * C.d) := by
      rw [← Matrix.mul_assoc, f.comm, Matrix.mul_assoc, d_sgn, Matrix.mul_neg, Matrix.mul_assoc]
    have e₂ : C'.sgn * (f.f * C.sgn) = f.f := by
      rw [← Matrix.mul_assoc, f.deg0.sgn_comm, Matrix.mul_assoc, sgn_mul_sgn, Matrix.mul_one]
    have e₃ : f.f * C.sgn * C.sgn = f.f := by rw [Matrix.mul_assoc, sgn_mul_sgn, Matrix.mul_one]
    rw [Hom.tensor_f, Hom.tensor_f, ← kronecker_sub, H.eq, tensor_d, tensor_d, Matrix.add_mul,
      Matrix.mul_add, ← mul_kronecker_mul, ← mul_kronecker_mul, ← mul_kronecker_mul,
      ← mul_kronecker_mul, e₁, e₂, e₃, Matrix.mul_one, Matrix.one_mul, neg_kronecker,
      kronecker_add]
    abel

/-- Tensor product of homotopy equivalences. -/
def HtpyEquiv.tensor (e : HtpyEquiv C C') (e' : HtpyEquiv D D') :
    HtpyEquiv (C.tensor D) (C'.tensor D') where
  hom := e.hom.tensor e'.hom
  inv := e.inv.tensor e'.inv
  homInv := (((e.homInv.tensorRight _).trans (Htpy.tensorLeft _ e'.homInv)).congr
    (Hom.tensor_comp _ _ _ _) Hom.tensor_id)
  invHom := (((e.invHom.tensorRight _).trans (Htpy.tensorLeft _ e'.invHom)).congr
    (Hom.tensor_comp _ _ _ _) Hom.tensor_id)

theorem tensor_d_ne_zero {σ τ : C.X} {σ' τ' : D.X} (h : (C.tensor D).d (σ, σ') (τ, τ') ≠ 0) :
    (C.d σ τ ≠ 0 ∧ σ' = τ') ∨ (σ = τ ∧ D.d σ' τ' ≠ 0) := by
  rw [tensor_d, Matrix.add_apply, kronecker_apply, kronecker_apply] at h
  by_cases h₁ : C.d σ τ * (1 : Matrix D.X D.X ℚ) σ' τ' = 0
  · rw [h₁, zero_add] at h
    refine .inr ⟨by_contra fun hs ↦ h ?_, right_ne_zero_of_mul h⟩
    simp [sgn, diagonal_apply_ne _ hs]
  · exact .inl ⟨left_ne_zero_of_mul h₁, by_contra fun hs ↦ h₁ (by simp [one_apply_ne hs])⟩

/-! ### Subcomplexes, quotients and relative complexes -/

/-- `P` is a subcomplex: closed under faces. -/
def IsSub (C : BasedComplex) (P : C.X → Prop) : Prop := ∀ σ τ, C.d σ τ ≠ 0 → P τ → P σ

/-- `Q` is a difference of subcomplexes: it contains each cell on a boundary path between two
of its cells.  Subcomplexes, quotients and relative complexes all qualify. -/
def IsLocallyClosed (C : BasedComplex) (Q : C.X → Prop) : Prop :=
  ∀ ρ κ τ, Q ρ → Q τ → C.d ρ κ ≠ 0 → C.d κ τ ≠ 0 → Q κ

variable {P P' : C.X → Prop}

theorem IsSub.isLocallyClosed (h : C.IsSub P) : C.IsLocallyClosed P :=
  fun _ _ _ _ hτ _ h₂ ↦ h _ _ h₂ hτ

theorem IsSub.isLocallyClosed_diff (h : C.IsSub P) (h' : C.IsSub P') :
    C.IsLocallyClosed fun σ ↦ P σ ∧ ¬P' σ :=
  fun _ _ _ hρ hτ h₁ h₂ ↦ ⟨h _ _ h₂ hτ.1, fun hκ ↦ hρ.2 (h' _ _ h₁ hκ)⟩

theorem IsSub.isLocallyClosed_compl (h : C.IsSub P) : C.IsLocallyClosed fun σ ↦ ¬P σ :=
  fun _ _ _ hρ _ h₁ _ hκ ↦ hρ (h _ _ h₁ hκ)

/-- The complex spanned by a locally closed set of cells. -/
abbrev restrict (C : BasedComplex) (Q : C.X → Prop) [DecidablePred Q] (hQ : C.IsLocallyClosed Q) :
    BasedComplex where
  X := {σ // Q σ}
  deg σ := C.deg σ
  d := C.d.submatrix Subtype.val Subtype.val
  d_deg σ τ h := C.d_deg _ _ h
  d_d := by
    ext ρ τ
    have h := congr_fun (congr_fun C.d_d ρ.1) τ.1
    rw [Matrix.mul_apply, ← Fintype.sum_subtype_add_sum_subtype Q] at h
    have h₂ : ∑ κ : {κ // ¬Q κ}, C.d ρ κ * C.d κ τ = 0 := Finset.sum_eq_zero fun κ _ ↦ by
      by_contra hne
      exact κ.2 (hQ _ _ _ ρ.2 τ.2 (left_ne_zero_of_mul hne) (right_ne_zero_of_mul hne))
    rw [h₂, add_zero] at h
    simpa [Matrix.mul_apply] using h

/-- Inclusion of a subcomplex. -/
def inclHom [DecidablePred P] (hP : C.IsSub P) : Hom (C.restrict P hP.isLocallyClosed) C where
  f := Matrix.of fun ρ σ ↦ if ρ = σ.1 then 1 else 0
  deg0 σ τ h := by
    simp only [of_apply, ne_eq, ite_eq_right_iff, one_ne_zero, imp_false, not_not] at h
    simp [h]
  comm := by
    ext ρ σ
    simp only [Matrix.mul_apply, of_apply, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq',
      Finset.mem_univ, ite_true, ite_mul, one_mul, zero_mul]
    by_cases hρ : P ρ
    · rw [Finset.sum_eq_single_of_mem (⟨ρ, hρ⟩ : {σ // P σ}) (Finset.mem_univ _)
        fun κ _ hκ ↦ ite_eq_right fun (h : ρ = κ.1) ↦ hκ (Subtype.ext h.symm)]
      simp
    · rw [Finset.sum_eq_zero fun κ _ ↦ ite_eq_right fun (h : ρ = κ.1) ↦ hρ (h ▸ κ.2)]
      by_contra h'; exact hρ (hP _ _ h' σ.2)

/-- Projection onto the quotient by a subcomplex. -/
def projHom [DecidablePred P] (hP : C.IsSub P) :
    Hom C (C.restrict (fun σ ↦ ¬P σ) hP.isLocallyClosed_compl) where
  f := Matrix.of fun σ ρ ↦ if σ.1 = ρ then 1 else 0
  deg0 σ τ h := by
    simp only [of_apply, ne_eq, ite_eq_right_iff, one_ne_zero, imp_false, not_not] at h
    simp [h]
  comm := by
    ext σ ρ
    simp only [Matrix.mul_apply, of_apply, mul_ite, mul_one, mul_zero, ite_mul, one_mul, zero_mul,
      Finset.sum_ite_eq, Finset.mem_univ, ite_true]
    by_cases hρ : P ρ
    · rw [Finset.sum_eq_zero fun κ _ ↦ ite_eq_right fun (h : κ.1 = ρ) ↦ κ.2 (h ▸ hρ)]
      by_contra h'; exact σ.2 (hP _ _ (Ne.symm h') hρ)
    · rw [Finset.sum_eq_single_of_mem (⟨ρ, hρ⟩ : {σ // ¬P σ}) (Finset.mem_univ _)
        fun κ _ hκ ↦ ite_eq_right fun (h : κ.1 = ρ) ↦ hκ (Subtype.ext h)]
      simp

/-! ### Cellular embeddings -/

/-- A cellular embedding onto a subcomplex, e.g. a box of a grid. -/
structure CellEmbedding (Y C : BasedComplex) where
  toFun : Y.X → C.X
  inj : Function.Injective toFun
  deg_eq : ∀ σ, C.deg (toFun σ) = Y.deg σ
  d_eq : ∀ σ τ, C.d (toFun σ) (toFun τ) = Y.d σ τ
  closed : ∀ ρ τ, C.d ρ (toFun τ) ≠ 0 → ∃ σ, toFun σ = ρ

namespace CellEmbedding

variable {Y Y' : BasedComplex} (e : CellEmbedding Y C)

/-- The image, a subcomplex. -/
def range (ρ : C.X) : Prop := ∃ σ, e.toFun σ = ρ

theorem isSub_range : C.IsSub e.range := fun ρ _ h ⟨τ', hτ'⟩ ↦ e.closed ρ τ' (hτ' ▸ h)

/-- The inclusion matrix. -/
def mat : Matrix C.X Y.X ℚ := Matrix.of fun ρ σ ↦ if ρ = e.toFun σ then 1 else 0

theorem mul_mat_apply {Z : Type*} (M : Matrix Z C.X ℚ) (z : Z) (σ : Y.X) :
    (M * e.mat) z σ = M z (e.toFun σ) := by
  simp [mat, Matrix.mul_apply]

theorem transpose_mat_mul_mat : e.matᵀ * e.mat = 1 := by
  ext σ τ; rw [mul_mat_apply]; simp [mat, Matrix.one_apply, e.inj.eq_iff, eq_comm]

theorem mat_hasDeg : HasDeg Y C 0 e.mat := fun ρ σ h ↦ by
  simp only [mat, of_apply, ne_eq, ite_eq_right_iff, one_ne_zero, imp_false, not_not] at h
  simp [h, e.deg_eq]

theorem transpose_mat_hasDeg : HasDeg C Y 0 e.matᵀ := fun σ ρ h ↦ by
  simp only [mat, transpose_apply, of_apply, ne_eq, ite_eq_right_iff, one_ne_zero, imp_false,
    not_not] at h
  simp [h, e.deg_eq]

theorem transpose_mat_mul_d_mul_mat : e.matᵀ * C.d * e.mat = Y.d := by
  ext σ τ; rw [mul_mat_apply]; simp [mat, Matrix.mul_apply, e.d_eq]

theorem d_mul_mat : C.d * e.mat = e.mat * Y.d := by
  ext ρ τ
  rw [mul_mat_apply]
  simp only [mat, Matrix.mul_apply, of_apply, ite_mul, one_mul, zero_mul]
  by_cases h : ∃ σ, e.toFun σ = ρ
  · obtain ⟨σ, rfl⟩ := h
    rw [Finset.sum_eq_single σ (fun κ _ hκ ↦ ite_eq_right (e.inj.ne (Ne.symm hκ))) (by simp)]
    simp [e.d_eq]
  · rw [Finset.sum_eq_zero fun σ _ ↦ ite_eq_right fun h' ↦ h ⟨σ, h'.symm⟩]
    by_contra h'; exact h (e.closed _ _ h')

theorem mat_mul_augAt (b : Y.X) : e.mat * Y.augAt b = C.augAt (e.toFun b) * e.mat := by
  ext ρ τ
  rw [mul_mat_apply]
  simp only [mat, augAt, aug, Matrix.mul_apply, of_apply, ite_mul, one_mul, zero_mul, e.deg_eq]
  rw [Finset.sum_eq_single b (fun κ _ hκ ↦ by simp [hκ]) (by simp)]
  simp

/-- The inclusion chain map. -/
def hom : Hom Y C := ⟨e.mat, e.mat_hasDeg, e.d_mul_mat⟩

/-- Products of embeddings embed into the tensor product. -/
def tensor (e : CellEmbedding Y C) (e' : CellEmbedding Y' D) :
    CellEmbedding (Y.tensor Y') (C.tensor D) where
  toFun := Prod.map e.toFun e'.toFun
  inj := e.inj.prodMap e'.inj
  deg_eq p := by simp [e.deg_eq, e'.deg_eq]
  d_eq p q := by
    simp [sgn, diagonal_apply, Matrix.one_apply, e.d_eq, e'.d_eq, e.inj.eq_iff,
      e'.inj.eq_iff, e.deg_eq]
  closed := by
    rintro ⟨ρ, ρ'⟩ ⟨τ, τ'⟩ h
    rcases tensor_d_ne_zero h with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩
    · obtain ⟨σ, rfl⟩ := e.closed _ _ h₁; exact ⟨(σ, τ'), by simp [h₂]⟩
    · obtain ⟨σ', rfl⟩ := e'.closed _ _ h₂; exact ⟨(τ, σ'), by simp [h₁]⟩

/-- Composition of embeddings. -/
def comp (e' : CellEmbedding C D) (e : CellEmbedding Y C) : CellEmbedding Y D where
  toFun := e'.toFun ∘ e.toFun
  inj := e'.inj.comp e.inj
  deg_eq σ := by simp [e'.deg_eq, e.deg_eq]
  d_eq σ τ := by simp [e'.d_eq, e.d_eq]
  closed ρ τ h := by
    obtain ⟨κ, rfl⟩ := e'.closed _ _ h
    obtain ⟨σ, rfl⟩ := e.closed κ τ (by rwa [← e'.d_eq])
    exact ⟨σ, rfl⟩

end CellEmbedding

end BasedComplex

end HSFormal.Cubical

end

end _Consolidated_001

-- Source: HSFormal.Cubical.Contraction
section _Consolidated_002

@[expose] public section

/-!
# Contractions of based complexes and cubical boxes (module C1)

A `Contraction` of `C` is an exact augmented contraction `d s + s d = 1 - i ε` to a base
vertex.  Contractions tensor by `s ⊗ 1 + (i ε) ⊗ s'` (manuscript l.566).  A `SubContraction`
is the same identity on the chains of a subcomplex, written on the ambient complex; it is the
transport of a contraction along a cellular embedding, and fills augmentation-zero cycles of
the subcomplex (`SubContraction.fill`).

The one-dimensional complexes `oneDim` (graphs) give the interval `interval ℓ` with its cone
contraction and the circle `circle m`; sub-paths and arcs are cellular embeddings.  Boxes are
iterated tensor products of intervals (`prodComplex`), contracted by `Contraction.prod`, and
embed into cubes and tori by `CellEmbedding.prod`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.Cubical

open Matrix
open scoped Kronecker

namespace BasedComplex

variable {C D Y : BasedComplex}

theorem augAt_hasDeg {b : C.X} (hb : C.deg b = 0) : HasDeg C C 0 (C.augAt b) := fun σ τ h ↦ by
  simp only [augAt, aug, of_apply] at h
  split_ifs at h with h₁ h₂ <;> simp_all

theorem augAt_mulVec (b : C.X) (γ : C.X → ℚ) :
    C.augAt b *ᵥ γ = fun σ ↦ if σ = b then ∑ τ, C.aug τ * γ τ else 0 := by
  ext σ; simp only [mulVec, dotProduct, augAt, of_apply]; split_ifs <;> simp

theorem sum_aug_mul_eq_zero {γ : C.X → ℚ} (h : ∀ σ, γ σ ≠ 0 → C.deg σ ≠ 0) :
    ∑ σ, C.aug σ * γ σ = 0 :=
  Finset.sum_eq_zero fun σ _ ↦ by
    by_cases hσ : γ σ = 0
    · simp [hσ]
    · simp [aug, h σ hσ]

/-! ### Contractions -/

/-- An exact augmented contraction `d s + s d = 1 - i ε` with base vertex `base`. -/
structure Contraction (C : BasedComplex) where
  s : Matrix C.X C.X ℚ
  deg1 : HasDeg C C 1 s
  base : C.X
  base_deg : C.deg base = 0
  eq : C.d * s + s * C.d = 1 - C.augAt base

namespace Contraction

variable (S : Contraction C)

theorem augAt_mul_d : C.augAt S.base * C.d = 0 := by
  have h : C.augAt S.base = 1 - (C.d * S.s + S.s * C.d) := by rw [S.eq]; abel
  calc C.augAt S.base * C.d = C.d - C.d * S.s * C.d := by
        rw [h, Matrix.sub_mul, Matrix.one_mul, Matrix.add_mul, Matrix.mul_assoc S.s, C.d_d,
          Matrix.mul_zero, add_zero]
    _ = C.d * C.augAt S.base := by
        rw [h, Matrix.mul_sub, Matrix.mul_one, Matrix.mul_add, ← Matrix.mul_assoc C.d C.d, C.d_d,
          Matrix.zero_mul, zero_add, Matrix.mul_assoc]
    _ = 0 := d_mul_augAt S.base_deg

/-- A contractible complex is augmented: `ε ∘ d = 0`. -/
theorem sum_aug_mul_d (S : Contraction C) (τ : C.X) : ∑ σ, C.aug σ * C.d σ τ = 0 := by
  have := congr_fun (congr_fun S.augAt_mul_d S.base) τ
  simpa [augAt, Matrix.mul_apply] using this

/-- The point is contractible. -/
def point : Contraction BasedComplex.point where
  s := 0
  deg1 := HasDeg.zero
  base := ()
  base_deg := rfl
  eq := by ext ⟨⟩ ⟨⟩; simp [augAt, aug, BasedComplex.point]

/-- The tensor contraction `s ⊗ 1 + (i ε) ⊗ s'`. -/
def tensor (S : Contraction C) (T : Contraction D) : Contraction (C.tensor D) where
  s := S.s ⊗ₖ 1 + C.augAt S.base ⊗ₖ T.s
  deg1 := by
    simpa using (S.deg1.kronecker HasDeg.one).add
      (by simpa using (augAt_hasDeg S.base_deg).kronecker T.deg1)
  base := (S.base, T.base)
  base_deg := by simp [S.base_deg, T.base_deg]
  eq := by
    have hs : C.sgn * S.s + S.s * C.sgn = 0 := by rw [S.deg1.sgn_anticomm]; abel
    rw [tensor_augAt, tensor_d]
    calc _ = (C.d * S.s + S.s * C.d) ⊗ₖ 1 + (C.sgn * S.s + S.s * C.sgn) ⊗ₖ D.d +
          (C.d * C.augAt S.base + C.augAt S.base * C.d) ⊗ₖ T.s +
          C.augAt S.base ⊗ₖ (D.d * T.s + T.s * D.d) := by
          simp only [Matrix.add_mul, Matrix.mul_add, ← mul_kronecker_mul, add_kronecker,
            kronecker_add, Matrix.mul_one, Matrix.one_mul, sgn_augAt S.base_deg, augAt_sgn]
          abel
      _ = 1 - C.augAt S.base ⊗ₖ D.augAt T.base := by
          rw [S.eq, T.eq, hs, S.augAt_mul_d, d_mul_augAt S.base_deg, add_zero, zero_kronecker,
            zero_kronecker, add_zero, add_zero, sub_kronecker, kronecker_sub, one_kronecker_one]
          abel

end Contraction

/-! ### Contractions of subcomplexes -/

/-- An augmented contraction of the subcomplex spanned by `P`, written on `C`: `s` lives on
`P × P` and `d s + s d = 1 - i ε` on every column in `P`. -/
structure SubContraction (C : BasedComplex) (P : C.X → Prop) where
  s : Matrix C.X C.X ℚ
  deg1 : HasDeg C C 1 s
  supp : ∀ σ τ, s σ τ ≠ 0 → P σ ∧ P τ
  base : C.X
  base_mem : P base
  base_deg : C.deg base = 0
  eq : ∀ σ τ, P τ → (C.d * s + s * C.d) σ τ = (1 - C.augAt base) σ τ

namespace SubContraction

variable {P : C.X → Prop} (S : SubContraction C P)

/-- **Filling in a contractible carrier.** An augmentation-zero cycle supported in `P` is the
boundary of `s γ`, which is again supported in `P`. -/
theorem fill {γ : C.X → ℚ} (hsupp : ∀ σ, γ σ ≠ 0 → P σ) (hcyc : C.d *ᵥ γ = 0)
    (haug : ∑ σ, C.aug σ * γ σ = 0) : C.d *ᵥ (S.s *ᵥ γ) = γ := by
  have key : (C.d * S.s) *ᵥ γ = (1 - C.augAt S.base - S.s * C.d) *ᵥ γ := by
    ext σ
    simp only [mulVec, dotProduct]
    refine Finset.sum_congr rfl fun τ _ ↦ ?_
    by_cases hγ : γ τ = 0
    · simp [hγ]
    have := S.eq σ τ (hsupp τ hγ)
    rw [Matrix.add_apply] at this
    rw [Matrix.sub_apply, ← this]; ring
  rw [mulVec_mulVec, key, sub_mulVec, sub_mulVec, one_mulVec, ← mulVec_mulVec, hcyc,
    mulVec_zero, sub_zero, augAt_mulVec]
  ext σ; simp [haug]

theorem mulVec_supp {γ : C.X → ℚ} {σ : C.X} (h : (S.s *ᵥ γ) σ ≠ 0) : P σ := by
  obtain ⟨κ, hκ, -⟩ := exists_mulVec_ne_zero h
  exact (S.supp σ κ hκ).1

/-- `s` vanishes on columns at or above the top degree of the carrier. -/
theorem s_eq_zero {k : ℕ} (hdim : ∀ ρ, P ρ → C.deg ρ ≤ k) {σ τ : C.X} (hτ : k ≤ C.deg τ) :
    S.s σ τ = 0 := by
  by_contra h
  have := S.deg1 σ τ h
  have := hdim σ (S.supp σ τ h).1
  omega

end SubContraction

/-- Transport of a contraction along a cellular embedding: `e s eᵀ` contracts the image. -/
def Contraction.toSub (S : Contraction Y) (e : CellEmbedding Y C) : SubContraction C e.range where
  s := e.mat * S.s * e.matᵀ
  deg1 := by simpa using (e.mat_hasDeg.mul S.deg1).mul e.transpose_mat_hasDeg
  supp σ τ h := by
    obtain ⟨κ, h₁, h₂⟩ := exists_mul_apply_ne_zero h
    obtain ⟨κ', h₃, -⟩ := exists_mul_apply_ne_zero h₁
    simp only [CellEmbedding.mat, transpose_apply, of_apply, ne_eq, ite_eq_right_iff,
      one_ne_zero, imp_false, not_not] at h₂ h₃
    exact ⟨⟨κ', h₃.symm⟩, ⟨κ, h₂.symm⟩⟩
  base := e.toFun S.base
  base_mem := ⟨S.base, rfl⟩
  base_deg := by rw [e.deg_eq, S.base_deg]
  eq σ τ := by
    rintro ⟨τ, rfl⟩
    have h : (C.d * (e.mat * S.s * e.matᵀ) + e.mat * S.s * e.matᵀ * C.d) * e.mat =
        (1 - C.augAt (e.toFun S.base)) * e.mat := by
      have h₁ := e.transpose_mat_mul_mat
      have h₂ := e.transpose_mat_mul_d_mul_mat
      calc _ = C.d * e.mat * S.s * (e.matᵀ * e.mat) + e.mat * S.s * (e.matᵀ * C.d * e.mat) := by
            simp only [Matrix.add_mul, Matrix.mul_assoc]
        _ = e.mat * (Y.d * S.s + S.s * Y.d) := by
            rw [h₁, h₂, e.d_mul_mat]; simp only [Matrix.mul_one, Matrix.mul_add, Matrix.mul_assoc]
        _ = _ := by rw [S.eq, Matrix.mul_sub, Matrix.sub_mul, e.mat_mul_augAt]; simp
    simpa only [e.mul_mat_apply] using congr_fun (congr_fun h σ) τ

/-! ### One-dimensional complexes: intervals, circles, arcs -/

section OneDim

variable (V E : Type) [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] (src tgt : E → V)

/-- The cellular chains of a finite graph: vertices `inl v`, edges `inr e` with
`∂ e = tgt e - src e`. -/
abbrev oneDim : BasedComplex where
  X := V ⊕ E
  deg := Sum.elim (fun _ ↦ 0) fun _ ↦ 1
  d := Matrix.of fun σ τ ↦ match σ, τ with
    | .inl v, .inr e => (if v = tgt e then 1 else 0) - if v = src e then 1 else 0
    | _, _ => 0
  d_deg := by rintro (v | e) (w | f) h <;> simp_all
  d_d := by ext (v | e) (w | f) <;> simp [Matrix.mul_apply, Fintype.sum_sum_type]

variable {V E src tgt}

@[simp] theorem oneDim_d_inl_inr (v : V) (e : E) :
    (oneDim V E src tgt).d (.inl v) (.inr e) =
      (if v = tgt e then 1 else 0) - if v = src e then 1 else 0 := rfl
@[simp] theorem oneDim_d_inr (e : E) (τ : V ⊕ E) : (oneDim V E src tgt).d (.inr e) τ = 0 := by
  cases τ <;> rfl
@[simp] theorem oneDim_d_inl_inl (v w : V) : (oneDim V E src tgt).d (.inl v) (.inl w) = 0 := rfl

variable {V' E' : Type} [Fintype V'] [DecidableEq V'] [Fintype E'] [DecidableEq E']
  {src' tgt' : E' → V'}

/-- A graph embedding respecting endpoints is a cellular embedding. -/
def oneDimEmb (fV : V → V') (fE : E → E') (hV : Function.Injective fV)
    (hE : Function.Injective fE) (hs : ∀ e, src' (fE e) = fV (src e))
    (ht : ∀ e, tgt' (fE e) = fV (tgt e)) :
    CellEmbedding (oneDim V E src tgt) (oneDim V' E' src' tgt') where
  toFun := Sum.map fV fE
  inj := hV.sumMap hE
  deg_eq := by rintro (v | e) <;> rfl
  d_eq := by rintro (v | e) (w | f) <;> simp [hs, ht, hV.eq_iff]
  closed := by
    rintro (v | e) (w | f) h
    · simp at h
    · by_cases h₁ : v = fV (tgt f)
      · exact ⟨.inl (tgt f), by simp [h₁]⟩
      · by_cases h₂ : v = fV (src f)
        · exact ⟨.inl (src f), by simp [h₂]⟩
        · simp [h₁, h₂, hs, ht] at h
    · simp at h
    · simp at h

end OneDim

/-- The interval `I_ℓ`: vertices `0, …, ℓ` and edges `[j, j+1]`. -/
abbrev interval (ℓ : ℕ) : BasedComplex := oneDim (Fin (ℓ + 1)) (Fin ℓ) Fin.castSucc Fin.succ

/-- The circle `C_m`: vertices and edges `Fin m`, edge `i` from `i` to `i + 1`. -/
abbrev circle (m : ℕ) [NeZero m] : BasedComplex := oneDim (Fin m) (Fin m) id (· + 1)

private theorem telescope (f : ℕ → ℚ) {j ℓ : ℕ} (h : j ≤ ℓ) :
    ∑ i ∈ Finset.range ℓ, (if i < j then f (i + 1) - f i else 0) = f j - f 0 := by
  induction ℓ with
  | zero => obtain rfl : j = 0 := by omega
            simp
  | succ ℓ ih =>
    rw [Finset.sum_range_succ]
    rcases Nat.lt_or_ge j (ℓ + 1) with hj | hj
    · rw [ih (by omega), ite_eq_right (by omega), add_zero]
    · obtain rfl : j = ℓ + 1 := by omega
      rw [Finset.sum_congr rfl fun i hi ↦ ite_eq_left (by simp at hi; omega), Finset.sum_range_sub,
        ite_eq_left (by omega)]
      ring

private theorem interval_sum_vertex {ℓ : ℕ} (k j : Fin (ℓ + 1)) :
    ∑ x : Fin ℓ, ((if k = x.succ then (1 : ℚ) else 0) - if k = x.castSucc then 1 else 0) *
      (if (x : ℕ) < j then 1 else 0) = (if k = j then 1 else 0) - if k = 0 then 1 else 0 := by
  have h := telescope (fun n : ℕ ↦ if (k : ℕ) = n then (1 : ℚ) else 0) (Nat.lt_succ_iff.mp j.2)
  rw [← Fin.sum_univ_eq_sum_range] at h
  convert h using 1
  · refine Finset.sum_congr rfl fun i _ ↦ ?_
    have e1 : k = i.succ ↔ (k : ℕ) = i + 1 := by rw [Fin.ext_iff, Fin.val_succ]
    have e2 : k = i.castSucc ↔ (k : ℕ) = i := by rw [Fin.ext_iff, Fin.val_castSucc]
    by_cases hi : (i : ℕ) < j
    · simp only [hi, ite_true, mul_one, e1, e2]
    · simp only [hi, ite_false, mul_zero]
  · simp only [Fin.ext_iff, Fin.val_zero]

private theorem interval_sum_edge {ℓ : ℕ} (k j : Fin ℓ) :
    ∑ x : Fin (ℓ + 1), (if (k : ℕ) < x then (1 : ℚ) else 0) *
      ((if x = j.succ then 1 else 0) - if x = j.castSucc then 1 else 0) =
      if k = j then 1 else 0 := by
  simp only [mul_sub, mul_ite, mul_one, mul_zero, Finset.sum_sub_distrib, Finset.sum_ite_eq',
    Finset.mem_univ, ite_true]
  simp only [Fin.val_succ, Fin.val_castSucc, Fin.ext_iff]

  split_ifs <;> first | (exfalso; omega) | norm_num

/-- The cone contraction matrix of `I_ℓ`: `s(v_j) = e_0 + ⋯ + e_{j-1}`. -/
def interval.coneMat (ℓ : ℕ) : Matrix (interval ℓ).X (interval ℓ).X ℚ :=
  Matrix.of fun σ τ ↦ match σ, τ with
    | .inr i, .inl j => if (i : ℕ) < j then 1 else 0
    | _, _ => 0

@[simp] theorem interval.coneMat_inr_inl (ℓ : ℕ) (i : Fin ℓ) (j : Fin (ℓ + 1)) :
    interval.coneMat ℓ (.inr i) (.inl j) = if (i : ℕ) < j then 1 else 0 := rfl
@[simp] theorem interval.coneMat_inl (ℓ : ℕ) (k : Fin (ℓ + 1)) (τ : (interval ℓ).X) :
    interval.coneMat ℓ (.inl k) τ = 0 := by cases τ <;> rfl
@[simp] theorem interval.coneMat_inr_inr (ℓ : ℕ) (i j : Fin ℓ) :
    interval.coneMat ℓ (.inr i) (.inr j) = 0 := rfl

/-- The cone contraction of `I_ℓ` to the vertex `0`. -/
def interval.contraction (ℓ : ℕ) : Contraction (interval ℓ) where
  s := interval.coneMat ℓ
  deg1 := by rintro (k | k) (j | j) h <;> simp_all
  base := .inl 0
  base_deg := rfl
  eq := by
    ext (k | k) (j | j) <;>
      simp only [Matrix.add_apply, Matrix.mul_apply, Fintype.sum_sum_type, Matrix.sub_apply, Matrix.one_apply, augAt, aug,
        of_apply, interval.coneMat_inl,
        interval.coneMat_inr_inl, interval.coneMat_inr_inr, mul_zero, zero_mul,
        Finset.sum_const_zero, add_zero, zero_add, Sum.inl.injEq, Sum.inr.injEq,
        reduceCtorEq, ite_false, Sum.elim_inl, Sum.elim_inr, one_ne_zero, ite_true, sub_zero]
    all_goals first | exact interval_sum_vertex _ _ | exact interval_sum_edge _ _ | simp

/-- The sub-path `[a, a + ℓ]` of `I_m`. -/
def interval.subpath (m a ℓ : ℕ) (h : a + ℓ ≤ m) : CellEmbedding (interval ℓ) (interval m) :=
  oneDimEmb (fun j ↦ ⟨a + j, by have := j.2; omega⟩) (fun i ↦ ⟨a + i, by have := i.2; omega⟩)
    (fun x y hxy ↦ by simpa [Fin.ext_iff] using hxy)
    (fun x y hxy ↦ by simpa [Fin.ext_iff] using hxy)
    (fun e ↦ by ext; simp) (fun e ↦ by ext; simp; omega)

/-- The arc `[a, a + ℓ]` of `C_m`, for `ℓ < m`. -/
def circle.arc (m : ℕ) [NeZero m] (a : Fin m) (ℓ : ℕ) (h : ℓ < m) :
    CellEmbedding (interval ℓ) (circle m) :=
  oneDimEmb (fun j ↦ a + Fin.castLE (by omega) j) (fun i ↦ a + Fin.castLE (by omega) i)
    (fun x y hxy ↦ Fin.castLE_injective _ (add_left_cancel hxy))
    (fun x y hxy ↦ Fin.castLE_injective _ (add_left_cancel hxy))
    (fun e ↦ by simp only [id]; congr 1)
    (fun e ↦ by
      rw [add_assoc]; congr 1
      ext; simp only [Fin.val_add, Fin.val_castLE, Fin.val_succ, Fin.val_one', Nat.add_mod_mod]
      exact Nat.mod_eq_of_lt (by have := e.2; omega))

/-! ### Boxes, cubes and tori -/

/-- The iterated tensor product `C 0 ⊗ (C 1 ⊗ ⋯ ⊗ point)`. -/
@[reducible]
def prodComplex : (n : ℕ) → (Fin n → BasedComplex) → BasedComplex
  | 0, _ => point
  | n + 1, C => (C 0).tensor (prodComplex n fun i ↦ C i.succ)

/-- Iterated tensor contraction. -/
def Contraction.prod : (n : ℕ) → {C : Fin n → BasedComplex} → (∀ i, Contraction (C i)) →
    Contraction (prodComplex n C)
  | 0, _, _ => Contraction.point
  | n + 1, _, S => (S 0).tensor (Contraction.prod n fun i ↦ S i.succ)

/-- The identity embedding. -/
def CellEmbedding.id (C : BasedComplex) : CellEmbedding C C :=
  ⟨_root_.id, Function.injective_id, fun _ ↦ rfl, fun _ _ ↦ rfl, fun ρ _ _ ↦ ⟨ρ, rfl⟩⟩

/-- Products of embeddings. -/
def CellEmbedding.prod : (n : ℕ) → {Y C : Fin n → BasedComplex} →
    (∀ i, CellEmbedding (Y i) (C i)) → CellEmbedding (prodComplex n Y) (prodComplex n C)
  | 0, _, _, _ => CellEmbedding.id _
  | n + 1, _, _, e => (e 0).tensor (CellEmbedding.prod n fun i ↦ e i.succ)

/-- The cubical grid `I_m^{⊗n}` on `[0, m]^n`. -/
abbrev cube (m n : ℕ) : BasedComplex := prodComplex n fun _ ↦ interval m

/-- The cubical torus `C_m^{⊗n}`. -/
abbrev torus (m n : ℕ) [NeZero m] : BasedComplex := prodComplex n fun _ ↦ circle m

/-- The box `I_{ℓ 0} ⊗ ⋯ ⊗ I_{ℓ (n-1)}`. -/
abbrev box {n : ℕ} (ℓ : Fin n → ℕ) : BasedComplex := prodComplex n fun i ↦ interval (ℓ i)

/-- The product cone contraction of a box. -/
def box.contraction {n : ℕ} (ℓ : Fin n → ℕ) : Contraction (box ℓ) :=
  Contraction.prod n fun i ↦ interval.contraction (ℓ i)

/-- The box `∏ [a i, a i + ℓ i]` in the cube. -/
def cube.boxEmb (m : ℕ) {n : ℕ} (a ℓ : Fin n → ℕ) (h : ∀ i, a i + ℓ i ≤ m) :
    CellEmbedding (box ℓ) (cube m n) :=
  CellEmbedding.prod n fun i ↦ interval.subpath m (a i) (ℓ i) (h i)

/-- The box `∏ [a i, a i + ℓ i]` (arcs) in the torus. -/
def torus.boxEmb (m : ℕ) [NeZero m] {n : ℕ} (a : Fin n → Fin m) (ℓ : Fin n → ℕ)
    (h : ∀ i, ℓ i < m) : CellEmbedding (box ℓ) (torus m n) :=
  CellEmbedding.prod n fun i ↦ circle.arc m (a i) (ℓ i) (h i)

/-- Exact contraction of a box of the cube. -/
def cube.boxContraction (m : ℕ) {n : ℕ} (a ℓ : Fin n → ℕ) (h : ∀ i, a i + ℓ i ≤ m) :
    SubContraction (cube m n) (cube.boxEmb m a ℓ h).range :=
  (box.contraction ℓ).toSub _

/-- Exact contraction of a box of the torus. -/
def torus.boxContraction (m : ℕ) [NeZero m] {n : ℕ} (a : Fin n → Fin m) (ℓ : Fin n → ℕ)
    (h : ∀ i, ℓ i < m) : SubContraction (torus m n) (torus.boxEmb m a ℓ h).range :=
  (box.contraction ℓ).toSub _

/-! ### Augmented complexes -/

/-- `ε ∘ d = 0`. -/
def IsAugmented (C : BasedComplex) : Prop := ∀ σ, ∑ τ, C.aug τ * C.d τ σ = 0

theorem Contraction.isAugmented (S : Contraction C) : C.IsAugmented := S.sum_aug_mul_d

theorem isAugmented_point : point.IsAugmented := fun _ ↦ by simp [point]

theorem isAugmented_oneDim (V E : Type) [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E]
    (src tgt : E → V) : (oneDim V E src tgt).IsAugmented := by
  rintro (v | e) <;> simp [Fintype.sum_sum_type, aug]

theorem IsAugmented.tensor (hC : C.IsAugmented) (hD : D.IsAugmented) :
    (C.tensor D).IsAugmented := by
  rintro ⟨σ, σ'⟩
  simp only [tensor_aug, Matrix.add_apply, kronecker_apply, Fintype.sum_prod_type, mul_add,
    Finset.sum_add_distrib]
  have e₁ : ∀ τ : C.X, ∑ τ' : D.X, C.aug τ * D.aug τ' * (C.d τ σ * (1 : Matrix D.X D.X ℚ) τ' σ') =
      D.aug σ' * (C.aug τ * C.d τ σ) := fun τ ↦ by
    rw [Finset.sum_eq_single σ' (fun τ' _ h ↦ by simp [one_apply_ne h]) (by simp)]
    simp; ring
  have e₂ : ∀ τ : C.X, ∑ τ' : D.X, C.aug τ * D.aug τ' * (C.sgn τ σ * D.d τ' σ') =
      C.aug τ * C.sgn τ σ * ∑ τ', D.aug τ' * D.d τ' σ' := fun τ ↦ by
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun _ _ ↦ by ring
  simp only [e₁, e₂, hD σ', ← Finset.mul_sum, hC σ, mul_zero, Finset.sum_const_zero, add_zero]

theorem IsAugmented.prod : (n : ℕ) → {C : Fin n → BasedComplex} → (∀ i, (C i).IsAugmented) →
    (prodComplex n C).IsAugmented
  | 0, _, _ => isAugmented_point
  | n + 1, _, h => (h 0).tensor (IsAugmented.prod n fun i ↦ h i.succ)

/-! ### Contractible complexes are equivalent to a point -/

/-- The augmentation `C → point`. -/
def augHom (hC : C.IsAugmented) : Hom C point where
  f := Matrix.of fun _ σ ↦ C.aug σ
  deg0 _ σ h := by
    simp only [of_apply, aug, ne_eq, ite_eq_right_iff, one_ne_zero, imp_false, not_not] at h
    simp [h]
  comm := by
    ext _ σ
    simp only [point, Matrix.zero_apply, Matrix.mul_apply, of_apply, zero_mul, Finset.sum_const_zero]
    exact (hC σ).symm

/-- The inclusion of a vertex `point → C`. -/
def vertexHom {b : C.X} (hb : C.deg b = 0) : Hom point C where
  f := Matrix.of fun σ _ ↦ if σ = b then 1 else 0
  deg0 σ _ h := by
    simp only [of_apply, ne_eq, ite_eq_right_iff, one_ne_zero, imp_false, not_not] at h
    simp [h, hb]
  comm := by
    ext σ _
    simp only [point, Matrix.zero_apply, Matrix.mul_apply, of_apply, mul_ite, mul_one, mul_zero,
      Finset.sum_ite_eq', Finset.mem_univ, ite_true, Finset.sum_const_zero]
    by_contra h
    have := C.d_deg σ b h
    omega

/-- A contraction is a homotopy equivalence with the point. -/
def Contraction.htpyEquivPoint (S : Contraction C) : HtpyEquiv C BasedComplex.point where
  hom := augHom S.isAugmented
  inv := vertexHom S.base_deg
  homInv :=
    { h := -S.s
      deg1 := S.deg1.neg
      eq := by
        have e : (vertexHom S.base_deg).f * (augHom S.isAugmented).f = C.augAt S.base := by
          ext σ τ; simp [vertexHom, augHom, augAt, Matrix.mul_apply, BasedComplex.point]
        rw [Hom.comp_f, e, Hom.id_f, Matrix.mul_neg, Matrix.neg_mul, ← neg_add, S.eq]; abel }
  invHom := Htpy.ofEq <| Hom.ext <| by
    ext ⟨⟩ ⟨⟩
    simp [vertexHom, augHom, Matrix.mul_apply, aug, S.base_deg, Hom.id, BasedComplex.point]

end BasedComplex

end HSFormal.Cubical

end

end _Consolidated_002

-- Source: HSFormal.Cubical.Carrier
section _Consolidated_003

@[expose] public section

/-!
# Acyclic carriers: chain maps and homotopies by residual filling (module C1)

Given contractible carriers `car σ` in a target complex `D`, one for each source cell `σ` and
nested along faces, `fillMat` builds a matrix column by column in order of degree: on
`fixed` cells it is prescribed, otherwise column `σ` is `s_σ (R σ + c · u(∂σ))`, the filling of
the residual in the carrier of `σ` (manuscript (8.5), §2.4 of the design).  Every entry is
supported in the carriers.  Two instances:

* `carrierHom`: a chain map extending a prescribed one on a face-closed set containing all
  vertices (`a_h` with `a_1 = 1`);
* `carrierHtpy`: an exact homotopy `F - G = d h + h d` between carried chain maps agreeing on
  vertex augmentations (`B_{g,h}`, `U_g`); it vanishes wherever `F = G` on a face-closed set.

Residuals in the top degree of a box vanish automatically (`SubContraction.s_eq_zero`).
`Geometry` records cell centres and closed carriers in a space `E`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.Cubical

open Matrix

namespace BasedComplex

variable {C D Y : BasedComplex}

section Fill

variable {car : C.X → D.X → Prop} (S : ∀ σ, SubContraction D (car σ))
  (fixed : C.X → Prop) [DecidablePred fixed] (pre R : Matrix D.X C.X ℚ) (c : ℚ)

/-- One column of the acyclic-carrier recursion. -/
def fillCol (σ : C.X) : D.X → ℚ :=
  if fixed σ then fun ρ ↦ pre ρ σ else
    (S σ).s *ᵥ fun κ ↦ R κ σ + c * ∑ τ, if h : C.d τ σ = 0 then 0 else fillCol τ κ * C.d τ σ
termination_by C.deg σ
decreasing_by have := C.d_deg τ σ h; omega

/-- The matrix produced by the acyclic-carrier recursion. -/
def fillMat : Matrix D.X C.X ℚ := Matrix.of fun ρ σ ↦ fillCol S fixed pre R c σ ρ

/-- The residual of column `σ`: `R σ + c · u(∂σ)`. -/
def fillRes (σ : C.X) : D.X → ℚ := fun κ ↦ (R + c • (fillMat S fixed pre R c * C.d)) κ σ

theorem fillMat_apply (ρ : D.X) (σ : C.X) :
    fillMat S fixed pre R c ρ σ =
      if fixed σ then pre ρ σ else ((S σ).s *ᵥ fillRes S fixed pre R c σ) ρ := by
  simp only [fillMat, of_apply]
  rw [fillCol]
  split_ifs with hf
  · rfl
  · congr 2
    ext κ
    simp only [fillRes, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, Matrix.mul_apply, fillMat, of_apply]
    congr 2
    refine Finset.sum_congr rfl fun τ _ ↦ ?_
    split_ifs with h <;> simp [h]

variable {S fixed pre R c}

theorem fillMat_supp (hpre : ∀ ρ σ, fixed σ → pre ρ σ ≠ 0 → car σ ρ) {ρ : D.X} {σ : C.X}
    (h : fillMat S fixed pre R c ρ σ ≠ 0) : car σ ρ := by
  rw [fillMat_apply] at h
  split_ifs at h with hf
  · exact hpre ρ σ hf h
  · exact (S σ).mulVec_supp h

theorem fillMat_hasDeg {k : ℤ} (hpre : ∀ ρ σ, fixed σ → pre ρ σ ≠ 0 → (D.deg ρ : ℤ) = C.deg σ + k)
    (hR : ∀ ρ σ, ¬fixed σ → R ρ σ ≠ 0 → (D.deg ρ : ℤ) = C.deg σ + k - 1) :
    HasDeg C D k (fillMat S fixed pre R c) := by
  suffices ∀ n σ, C.deg σ = n → ∀ ρ, fillMat S fixed pre R c ρ σ ≠ 0 →
      (D.deg ρ : ℤ) = C.deg σ + k from fun ρ σ ↦ this _ σ rfl ρ
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rintro σ rfl ρ h
    rw [fillMat_apply] at h
    split_ifs at h with hf
    · exact hpre ρ σ hf h
    obtain ⟨κ, h₁, h₂⟩ := exists_mulVec_ne_zero h
    have e₁ := (S σ).deg1 ρ κ h₁
    have e₂ : (D.deg κ : ℤ) = C.deg σ + k - 1 := by
      simp only [fillRes, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul] at h₂
      by_cases hR0 : R κ σ = 0
      · rw [hR0, zero_add] at h₂
        obtain ⟨τ, h₃, h₄⟩ := exists_mul_apply_ne_zero (right_ne_zero_of_mul h₂)
        have := C.d_deg τ σ h₄
        rw [ih (C.deg τ) (by omega) τ rfl κ h₃, this]; push_cast; ring
      · exact hR κ σ hf hR0
    rw [e₁, e₂]; ring

/-- **Acyclic-carrier construction.** The recursion solves `d u = R + c · u d`, provided the
prescribed columns do, everything is carried by the nested carriers, `d R + c · R d = 0`, and
the residuals of the filled columns have augmentation zero. -/
theorem d_mul_fillMat (hnest : ∀ τ σ, C.d τ σ ≠ 0 → ∀ ρ, car τ ρ → car σ ρ)
    (hfix : ∀ τ σ, C.d τ σ ≠ 0 → fixed σ → fixed τ)
    (hpre_supp : ∀ ρ σ, fixed σ → pre ρ σ ≠ 0 → car σ ρ)
    (hpre : ∀ ρ σ, fixed σ → (D.d * pre) ρ σ = R ρ σ + c * (pre * C.d) ρ σ)
    (hR_supp : ∀ ρ σ, ¬fixed σ → R ρ σ ≠ 0 → car σ ρ) (hR : D.d * R + c • (R * C.d) = 0)
    (haug : ∀ σ, ¬fixed σ → ∑ ρ, D.aug ρ * fillRes S fixed pre R c σ ρ = 0) :
    D.d * fillMat S fixed pre R c = R + c • (fillMat S fixed pre R c * C.d) := by
  set u := fillMat S fixed pre R c with hu
  suffices ∀ n σ, C.deg σ = n → ∀ ρ, (D.d * u) ρ σ = (R + c • (u * C.d)) ρ σ by
    ext ρ σ; exact this _ σ rfl ρ
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rintro σ rfl ρ
    have face : ∀ τ, C.d τ σ ≠ 0 → ∀ ρ, (D.d * u) ρ τ = (R + c • (u * C.d)) ρ τ :=
      fun τ h ↦ ih _ (by have := C.d_deg τ σ h; omega) τ rfl
    by_cases hf : fixed σ
    · have hcol : ∀ κ, u κ σ = pre κ σ := fun κ ↦ by rw [hu, fillMat_apply, ite_eq_left hf]
      have hud : ∀ κ, (u * C.d) κ σ = (pre * C.d) κ σ := fun κ ↦ by
        simp only [Matrix.mul_apply]
        refine Finset.sum_congr rfl fun τ _ ↦ ?_
        by_cases h : C.d τ σ = 0
        · simp [h]
        · rw [hu, fillMat_apply, ite_eq_left (hfix τ σ h hf)]
      rw [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, hud, ← hpre ρ σ hf]
      simp only [Matrix.mul_apply, hcol]
    · have hcol : (fun κ ↦ u κ σ) = (S σ).s *ᵥ fillRes S fixed pre R c σ := by
        ext κ; rw [hu, fillMat_apply, ite_eq_right hf]
      have hsupp : ∀ κ, fillRes S fixed pre R c σ κ ≠ 0 → car σ κ := fun κ h ↦ by
        simp only [fillRes, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul] at h
        by_cases hR0 : R κ σ = 0
        · rw [hR0, zero_add] at h
          obtain ⟨τ, h₃, h₄⟩ := exists_mul_apply_ne_zero (right_ne_zero_of_mul h)
          exact hnest τ σ h₄ κ (fillMat_supp hpre_supp h₃)
        · exact hR_supp κ σ hf hR0
      have hcyc : D.d *ᵥ fillRes S fixed pre R c σ = 0 := by
        ext ρ'
        have h₁ : ((D.d * u) * C.d) ρ' σ = ((R + c • (u * C.d)) * C.d) ρ' σ := by
          simp only [Matrix.mul_apply (M := D.d * u), Matrix.mul_apply (M := R + c • (u * C.d))]
          refine Finset.sum_congr rfl fun τ _ ↦ ?_
          by_cases h : C.d τ σ = 0
          · simp [h]
          · rw [face τ h ρ']
        have h₂ : (R + c • (u * C.d)) * C.d = R * C.d := by
          rw [Matrix.add_mul, Matrix.smul_mul, Matrix.mul_assoc, C.d_d, Matrix.mul_zero,
            smul_zero, add_zero]
        have h₃ := congr_fun (congr_fun hR ρ') σ
        change (D.d * (R + c • (u * C.d))) ρ' σ = 0
        rw [Matrix.mul_add, Matrix.mul_smul, ← Matrix.mul_assoc, Matrix.add_apply, Matrix.smul_apply, h₁, h₂]
        simpa using h₃
      change (D.d *ᵥ fun κ ↦ u κ σ) ρ = _
      rw [hcol, (S σ).fill hsupp hcyc (haug σ hf)]
      rfl

/-- Columns vanish on a face-closed set of unprescribed cells where `R` vanishes. -/
theorem fillMat_eq_zero {Z : C.X → Prop} (hZ : ∀ τ σ, C.d τ σ ≠ 0 → Z σ → Z τ)
    (hZf : ∀ σ, Z σ → ¬fixed σ) (hZR : ∀ ρ σ, Z σ → R ρ σ = 0) :
    ∀ σ, Z σ → ∀ ρ, fillMat S fixed pre R c ρ σ = 0 := by
  suffices ∀ n σ, C.deg σ = n → Z σ → ∀ ρ, fillMat S fixed pre R c ρ σ = 0 from
    fun σ ↦ this _ σ rfl
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rintro σ rfl hσ ρ
    have hres : fillRes S fixed pre R c σ = 0 := by
      ext κ
      simp only [fillRes, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, hZR κ σ hσ, zero_add, Matrix.mul_apply,
        Pi.zero_apply]
      refine mul_eq_zero_of_right _ (Finset.sum_eq_zero fun τ _ ↦ ?_)
      by_cases h : C.d τ σ = 0
      · simp [h]
      · rw [ih _ (by have := C.d_deg τ σ h; omega) τ rfl (hZ τ σ h hσ), zero_mul]
    rw [fillMat_apply, ite_eq_right (hZf σ hσ), hres, mulVec_zero, Pi.zero_apply]

end Fill

section Builders

variable {car : C.X → D.X → Prop} (S : ∀ σ, SubContraction D (car σ))

/-- **Carrier homotopy** (manuscript (8.5), (8.6)): chain maps carried by nested contractible
carriers, with equal vertex augmentations, are homotopic by a carried homotopy. -/
def carrierHtpy (F G : Hom C D) (hnest : ∀ τ σ, C.d τ σ ≠ 0 → ∀ ρ, car τ ρ → car σ ρ)
    (hF : ∀ ρ σ, F.f ρ σ ≠ 0 → car σ ρ) (hG : ∀ ρ σ, G.f ρ σ ≠ 0 → car σ ρ)
    (haug : ∀ σ, C.deg σ = 0 → ∑ ρ, D.aug ρ * F.f ρ σ = ∑ ρ, D.aug ρ * G.f ρ σ) :
    Htpy F G :=
  have hdeg : HasDeg C D 1 (fillMat S (fun _ ↦ False) 0 (F.f - G.f) (-1)) :=
    fillMat_hasDeg (fun _ _ h ↦ h.elim) fun ρ σ _ h ↦ by
      simpa using (F.deg0.sub G.deg0) ρ σ h
  { h := fillMat S (fun _ ↦ False) 0 (F.f - G.f) (-1)
    deg1 := hdeg
    eq := by
      have := d_mul_fillMat (S := S) (fixed := fun _ ↦ False) (pre := 0) (R := F.f - G.f)
        (c := -1) hnest (fun _ _ _ h ↦ h) (fun _ _ h ↦ h.elim) (fun _ _ h ↦ h.elim)
        (fun ρ σ _ h ↦ by
          rw [Matrix.sub_apply] at h
          by_cases hF0 : F.f ρ σ = 0
          · exact hG ρ σ (by simpa [hF0] using h)
          · exact hF ρ σ hF0)
        (by rw [Matrix.sub_mul, Matrix.mul_sub, F.comm, G.comm]; simp)
        (fun σ _ ↦ by
          rcases Nat.eq_zero_or_pos (C.deg σ) with h0 | hpos
          · have : ∀ κ, (fillMat S (fun _ ↦ False) 0 (F.f - G.f) (-1) * C.d) κ σ = 0 :=
              fun κ ↦ Finset.sum_eq_zero fun τ _ ↦ by
                by_cases h : C.d τ σ = 0
                · simp [h]
                · have := C.d_deg τ σ h; omega
            simp only [fillRes, Matrix.add_apply, Matrix.smul_apply, this, smul_zero, add_zero, Matrix.sub_apply,
              mul_sub, Finset.sum_sub_distrib, haug σ h0, sub_self]
          · refine sum_aug_mul_eq_zero fun ρ h ↦ ?_
            simp only [fillRes, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul] at h
            by_cases hR0 : (F.f - G.f) ρ σ = 0
            · rw [hR0, zero_add] at h
              obtain ⟨τ, h₃, h₄⟩ := exists_mul_apply_ne_zero (right_ne_zero_of_mul h)
              have := hdeg ρ τ h₃
              omega
            · have := (F.deg0.sub G.deg0) ρ σ hR0
              omega)
      rw [this]; simp only [neg_smul, one_smul]; abel }

theorem carrierHtpy_h (F G : Hom C D) (hnest) (hF) (hG) (haug) :
    (carrierHtpy S F G hnest hF hG haug).h = fillMat S (fun _ ↦ False) 0 (F.f - G.f) (-1) :=
  rfl

theorem carrierHtpy_supp (F G : Hom C D) (hnest) (hF) (hG) (haug) {ρ : D.X} {σ : C.X}
    (h : (carrierHtpy S F G hnest hF hG haug).h ρ σ ≠ 0) : car σ ρ :=
  fillMat_supp (fun _ _ h ↦ h.elim) h

/-- The carrier homotopy vanishes on a face-closed set where `F = G`. -/
theorem carrierHtpy_eq_zero (F G : Hom C D) (hnest) (hF) (hG) (haug) {Z : C.X → Prop}
    (hZ : ∀ τ σ, C.d τ σ ≠ 0 → Z σ → Z τ) (hFG : ∀ ρ σ, Z σ → F.f ρ σ = G.f ρ σ) {σ : C.X}
    (hσ : Z σ) (ρ : D.X) : (carrierHtpy S F G hnest hF hG haug).h ρ σ = 0 :=
  fillMat_eq_zero hZ (fun _ _ h ↦ h) (fun ρ σ h ↦ by simp [hFG ρ σ h]) σ hσ ρ

/-- **Carrier chain map** (`a_h`, design §2.4): extend a chain map prescribed on a face-closed
set `fixed` containing every vertex by filling the other cells in their carriers. -/
def carrierHom (fixed : C.X → Prop) [DecidablePred fixed] (pre : Matrix D.X C.X ℚ)
    (hnest : ∀ τ σ, C.d τ σ ≠ 0 → ∀ ρ, car τ ρ → car σ ρ)
    (hfix : ∀ τ σ, C.d τ σ ≠ 0 → fixed σ → fixed τ) (hvert : ∀ σ, C.deg σ = 0 → fixed σ)
    (hpre_deg : ∀ ρ σ, fixed σ → pre ρ σ ≠ 0 → D.deg ρ = C.deg σ)
    (hpre_supp : ∀ ρ σ, fixed σ → pre ρ σ ≠ 0 → car σ ρ)
    (hpre_comm : ∀ ρ σ, fixed σ → (D.d * pre) ρ σ = (pre * C.d) ρ σ)
    (hpre_aug : ∀ σ, C.deg σ = 0 → ∑ ρ, D.aug ρ * pre ρ σ = 1) (hC : C.IsAugmented) :
    Hom C D :=
  have hdeg : HasDeg C D 0 (fillMat S fixed pre 0 1) :=
    fillMat_hasDeg (fun ρ σ hf h ↦ by simp [hpre_deg ρ σ hf h]) fun _ _ _ h ↦ (h rfl).elim
  { f := fillMat S fixed pre 0 1
    deg0 := hdeg
    comm := by
      have := d_mul_fillMat (S := S) (R := 0) (c := 1) hnest hfix hpre_supp
        (fun ρ σ hf ↦ by simp [hpre_comm ρ σ hf]) (fun _ _ _ h ↦ (h rfl).elim) (by simp)
        (fun σ hf ↦ by
          have hres : fillRes S fixed pre 0 1 σ =
              fun ρ ↦ (fillMat S fixed pre 0 1 * C.d) ρ σ := by
            ext ρ; simp [fillRes]
          rw [hres]
          by_cases h1 : C.deg σ = 1
          · simp only [Matrix.mul_apply, Finset.mul_sum]
            rw [Finset.sum_comm, ← hC σ]
            refine Finset.sum_congr rfl fun τ _ ↦ ?_
            by_cases h : C.d τ σ = 0
            · simp [h]
            have hτ : C.deg τ = 0 := by have := C.d_deg τ σ h; omega
            have e : ∑ ρ, D.aug ρ * fillMat S fixed pre 0 1 ρ τ = 1 := by
              simp only [fillMat_apply, ite_eq_left (hvert τ hτ)]; exact hpre_aug τ hτ
            calc ∑ ρ, D.aug ρ * (fillMat S fixed pre 0 1 ρ τ * C.d τ σ)
                = (∑ ρ, D.aug ρ * fillMat S fixed pre 0 1 ρ τ) * C.d τ σ := by
                  rw [Finset.sum_mul]; exact Finset.sum_congr rfl fun _ _ ↦ by ring
              _ = C.aug τ * C.d τ σ := by rw [e]; simp [aug, hτ]
          · have hpos : C.deg σ ≠ 0 := fun h ↦ hf (hvert σ h)
            refine sum_aug_mul_eq_zero fun ρ h ↦ ?_
            obtain ⟨τ, h₃, h₄⟩ := exists_mul_apply_ne_zero h
            have := hdeg ρ τ h₃
            have := C.d_deg τ σ h₄
            omega)
      simpa using this }

theorem carrierHom_f (fixed : C.X → Prop) [DecidablePred fixed] (pre) (hnest) (hfix) (hvert)
    (hpre_deg) (hpre_supp) (hpre_comm) (hpre_aug) (hC) :
    (carrierHom S fixed pre hnest hfix hvert hpre_deg hpre_supp hpre_comm hpre_aug hC).f =
      fillMat S fixed pre 0 1 := rfl

theorem carrierHom_f_of_fixed (fixed : C.X → Prop) [DecidablePred fixed] (pre) (hnest) (hfix)
    (hvert) (hpre_deg) (hpre_supp) (hpre_comm) (hpre_aug) (hC) {σ : C.X} (hσ : fixed σ)
    (ρ : D.X) :
    (carrierHom S fixed pre hnest hfix hvert hpre_deg hpre_supp hpre_comm hpre_aug hC).f ρ σ =
      pre ρ σ := by
  rw [carrierHom_f, fillMat_apply, ite_eq_left hσ]

theorem carrierHom_supp (fixed : C.X → Prop) [DecidablePred fixed] (pre) (hnest) (hfix) (hvert)
    (hpre_deg) (hpre_supp) (hpre_comm) (hpre_aug) (hC) {ρ : D.X} {σ : C.X}
    (h : (carrierHom S fixed pre hnest hfix hvert hpre_deg hpre_supp hpre_comm hpre_aug hC).f
      ρ σ ≠ 0) : car σ ρ :=
  fillMat_supp hpre_supp h

end Builders

/-! ### Centres and carriers -/

/-- Cell centres and closed carriers in `E`, nested along faces.  For the torus take `E` a
product of circles (or carriers that are unions of lifts), so that nesting holds at the seam;
propagation is measured through labels `λ ∘ center`. -/
structure Geometry (C : BasedComplex) (E : Type*) where
  center : C.X → E
  carrier : C.X → Set E
  center_mem : ∀ σ, center σ ∈ carrier σ
  face_sub : ∀ σ τ, C.d σ τ ≠ 0 → carrier σ ⊆ carrier τ

namespace Geometry

variable {E F : Type*}

/-- Product geometry of a tensor product. -/
def tensor (g : Geometry C E) (g' : Geometry D F) : Geometry (C.tensor D) (E × F) where
  center p := (g.center p.1, g'.center p.2)
  carrier p := g.carrier p.1 ×ˢ g'.carrier p.2
  center_mem p := ⟨g.center_mem p.1, g'.center_mem p.2⟩
  face_sub := by
    rintro ⟨σ, σ'⟩ ⟨τ, τ'⟩ h
    rcases tensor_d_ne_zero h with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩
    · simp only [h₂]; exact Set.prod_mono (g.face_sub _ _ h₁) le_rfl
    · simp only [h₁]; exact Set.prod_mono le_rfl (g'.face_sub _ _ h₂)

/-- Product geometry of an iterated tensor product, in `Fin n → E`. -/
def pi : (n : ℕ) → {C : Fin n → BasedComplex} → (∀ i, Geometry (C i) E) →
    Geometry (prodComplex n C) (Fin n → E)
  | 0, _, _ => ⟨fun _ ↦ Fin.elim0, fun _ ↦ Set.univ, fun _ ↦ trivial, fun _ _ _ ↦ le_rfl⟩
  | n + 1, _, g =>
    let g' := pi n fun i ↦ g i.succ
    { center := fun p ↦ Fin.cons ((g 0).center p.1) (g'.center p.2)
      carrier := fun p ↦ {x | x 0 ∈ (g 0).carrier p.1 ∧ Fin.tail x ∈ g'.carrier p.2}
      center_mem := fun p ↦ ⟨by simpa using (g 0).center_mem p.1,
        by simpa [Fin.tail] using g'.center_mem p.2⟩
      face_sub := by
        rintro ⟨σ, σ'⟩ ⟨τ, τ'⟩ h x ⟨hx₁, hx₂⟩
        rcases tensor_d_ne_zero h with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩
        · exact ⟨(g 0).face_sub _ _ h₁ hx₁, h₂ ▸ hx₂⟩
        · exact ⟨h₁ ▸ hx₁, g'.face_sub _ _ h₂ hx₂⟩ }

/-- Restriction along a cellular embedding. -/
def comap (g : Geometry C E) (e : CellEmbedding Y C) : Geometry Y E where
  center := g.center ∘ e.toFun
  carrier := g.carrier ∘ e.toFun
  center_mem _ := g.center_mem _
  face_sub σ τ h := g.face_sub _ _ (by rwa [e.d_eq])

/-- The union of the carriers of a set of cells, e.g. of a box. -/
def hull (g : Geometry C E) (P : C.X → Prop) : Set E := ⋃ (σ) (_ : P σ), g.carrier σ

theorem carrier_subset_hull (g : Geometry C E) {P : C.X → Prop} {σ : C.X} (h : P σ) :
    g.carrier σ ⊆ g.hull P :=
  Set.subset_biUnion_of_mem (u := g.carrier) h

theorem hull_mono (g : Geometry C E) {P Q : C.X → Prop} (h : ∀ σ, P σ → Q σ) :
    g.hull P ⊆ g.hull Q :=
  Set.biUnion_subset_biUnion_left h

end Geometry

end BasedComplex

end HSFormal.Cubical

end

end _Consolidated_003

-- Source: HSFormal.Cubical.Bridge
section _Consolidated_004

@[expose] public section

/-!
# Bridges from based complexes to `𝒜_G(X)` (module C1)

Propagation bounds for the Koszul tensor, and the passage from sequences of based complexes
with control labels to chain complexes over the prequotient asymptotic category
`AsymptoticObject π X` (the setting of `HSFormal.Compression` and the L-theory modules).
A `ControlledSeq` is a sequence `C i` of based complexes with labels `label i : (C i).X → X`
whose boundary propagation tends to zero.  Its degree-`r` object has one free `G i`-orbit per
`r`-cell, labelled through `Fintype.equivFin`; matrix sequences become free-sheet families
(`sheetFamily 1`).  Exact identities of matrices become identities of morphisms, so controlled
chain maps, homotopies and homotopy equivalences go to their mathlib counterparts.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal.Cubical

open Filter Matrix CategoryTheory
open scoped ENNReal Topology Kronecker

namespace BasedComplex

/-! ### Propagation of Koszul tensors -/

section Propagation

variable {E F : Type*} [PseudoEMetricSpace E] [PseudoEMetricSpace F]

theorem prop_kronecker_le {l m n p : Type*} (A : Matrix l m ℚ) (B : Matrix n p ℚ) (a : m → E)
    (a' : l → E) (b : p → F) (b' : n → F) :
    prop (A ⊗ₖ B) (fun q ↦ (a q.1, b q.2)) (fun q ↦ (a' q.1, b' q.2)) ≤
      max (prop A a a') (prop B b b') := by
  refine prop_le_iff.mpr fun x y h ↦ ?_
  rw [kronecker_apply] at h
  rw [Prod.edist_eq]
  exact max_le_max (edist_le_prop (left_ne_zero_of_mul h)) (edist_le_prop (right_ne_zero_of_mul h))

/-- Entries carried by `car` propagate at most `r` if every carrier is `r`-close to its cell. -/
theorem prop_le_of_carrier {A B : Type*} {u : Matrix B A ℚ} {a : A → E} {b : B → E}
    {car : A → B → Prop} {r : ℝ≥0∞} (hu : ∀ ρ σ, u ρ σ ≠ 0 → car σ ρ)
    (hr : ∀ σ ρ, car σ ρ → edist (b ρ) (a σ) ≤ r) : prop u a b ≤ r :=
  prop_le_iff.mpr fun ρ σ h ↦ hr σ ρ (hu ρ σ h)

theorem prop_tensor_d_le {C D : BasedComplex} (a : C.X → E) (b : D.X → F) :
    prop (C.tensor D).d (fun q ↦ (a q.1, b q.2)) (fun q ↦ (a q.1, b q.2)) ≤
      max (prop C.d a a) (prop D.d b b) := by
  refine (prop_add_le).trans (max_le ?_ ?_)
  · refine (prop_kronecker_le _ _ _ _ _ _).trans ?_
    rw [prop_one]; simp
  · refine (prop_kronecker_le _ _ _ _ _ _).trans ?_
    rw [sgn, prop_diagonal]; simp

/-- Tensor products of maps: propagation is the larger of the two factors'. -/
theorem prop_hom_tensor_le {C C' D D' : BasedComplex} (u : Matrix C'.X C.X ℚ)
    (v : Matrix D'.X D.X ℚ) (a : C.X → E) (a' : C'.X → E) (b : D.X → F) (b' : D'.X → F) :
    prop (u ⊗ₖ v) (fun q ↦ (a q.1, b q.2)) (fun q ↦ (a' q.1, b' q.2)) ≤
      max (prop u a a') (prop v b b') :=
  prop_kronecker_le u v a a' b b'

end Propagation

/-! ### Sequences of based complexes in `𝒜_G(X)` -/

universe u

/-- The cells of degree `r`. -/
abbrev Cells (C : BasedComplex) (r : ℤ) : Type := {σ : C.X // (C.deg σ : ℤ) = r}

/-- The enumeration of the `r`-cells. -/
def cellEquiv (C : BasedComplex) (r : ℤ) : Cells C r ≃ Fin (Fintype.card (Cells C r)) :=
  Fintype.equivFin _

theorem sum_cells (C : BasedComplex) (r : ℤ) (f : C.X → ℚ)
    (hf : ∀ κ, f κ ≠ 0 → (C.deg κ : ℤ) = r) : ∑ k, f ((cellEquiv C r).symm k).1 = ∑ κ, f κ := by
  rw [Equiv.sum_comp (cellEquiv C r).symm (fun κ ↦ f κ.1),
    ← Fintype.sum_subtype_add_sum_subtype (fun κ ↦ (C.deg κ : ℤ) = r) f]
  have h₀ : ∑ κ : {κ // ¬(C.deg κ : ℤ) = r}, f κ = 0 :=
    Finset.sum_eq_zero fun κ _ ↦ by_contra fun h ↦ κ.2 (hf _ h)
  rw [h₀, add_zero]

/-- Matrix sequences whose propagation tends to zero. -/
def PropTendsto {X : Type u} [PseudoEMetricSpace X] {C D : ℕ → BasedComplex}
    (u : ∀ i, Matrix (D i).X (C i).X ℚ) (a : ∀ i, (C i).X → X) (b : ∀ i, (D i).X → X) :
    Prop :=
  Tendsto (fun i ↦ prop (u i) (a i) (b i)) atTop (𝓝 0)

namespace PropTendsto

variable {X : Type u} [PseudoEMetricSpace X] {C D D' : ℕ → BasedComplex}
  {a : ∀ i, (C i).X → X} {b : ∀ i, (D i).X → X} {b' : ∀ i, (D' i).X → X}
  {u v : ∀ i, Matrix (D i).X (C i).X ℚ}

theorem add (hu : PropTendsto u a b) (hv : PropTendsto v a b) :
    PropTendsto (fun i ↦ u i + v i) a b :=
  tendsto_zero_of_le (by simpa using hu.max hv) fun _ ↦ prop_add_le

theorem smul (c : ℚ) (hu : PropTendsto u a b) : PropTendsto (fun i ↦ c • u i) a b :=
  tendsto_zero_of_le hu fun _ ↦ prop_smul_le c

theorem neg (hu : PropTendsto u a b) : PropTendsto (fun i ↦ -u i) a b := by
  simpa [PropTendsto] using hu

theorem sub (hu : PropTendsto u a b) (hv : PropTendsto v a b) :
    PropTendsto (fun i ↦ u i - v i) a b := by
  simpa [sub_eq_add_neg] using hu.add hv.neg

theorem mul {w : ∀ i, Matrix (D' i).X (D i).X ℚ} (hw : PropTendsto w b b')
    (hu : PropTendsto u a b) : PropTendsto (fun i ↦ w i * u i) a b' :=
  tendsto_zero_of_le (by simpa using Filter.Tendsto.add hu hw) fun _ ↦ prop_mul_le _ _ _ _

theorem one : PropTendsto (fun i ↦ (1 : Matrix (C i).X (C i).X ℚ)) a a :=
  tendsto_zero_of_forall_eq_zero fun _ ↦ prop_one _

theorem zero : PropTendsto (fun i ↦ (0 : Matrix (D i).X (C i).X ℚ)) a b :=
  tendsto_zero_of_forall_eq_zero fun _ ↦ prop_zero

end PropTendsto

/-- A sequence of based complexes with control labels and shrinking boundary propagation. -/
structure ControlledSeq (X : Type u) [PseudoEMetricSpace X] where
  C : ℕ → BasedComplex
  label : ∀ i, (C i).X → X
  tendsto_d : PropTendsto (fun i ↦ (C i).d) label label

namespace ControlledSeq

variable {X : Type u} [PseudoEMetricSpace X] (A B B' : ControlledSeq X)

/-- Controlled chain maps. -/
structure Hom where
  f : ∀ i, BasedComplex.Hom (A.C i) (B.C i)
  tendsto : PropTendsto (fun i ↦ (f i).f) A.label B.label

/-- Controlled exact homotopies. -/
structure Htpy {A B : ControlledSeq X} (F G : Hom A B) where
  h : ∀ i, BasedComplex.Htpy (F.f i) (G.f i)
  tendsto : PropTendsto (fun i ↦ (h i).h) A.label B.label

variable {A B B'}

/-- The identity. -/
def Hom.id (A : ControlledSeq X) : Hom A A := ⟨fun _ ↦ BasedComplex.Hom.id _, PropTendsto.one⟩

/-- Composition. -/
def Hom.comp (G : Hom B B') (F : Hom A B) : Hom A B' :=
  ⟨fun i ↦ (G.f i).comp (F.f i), G.tendsto.mul F.tendsto⟩

/-- Controlled homotopy equivalences. -/
structure HtpyEquiv (A B : ControlledSeq X) where
  hom : Hom A B
  inv : Hom B A
  homInv : Htpy (inv.comp hom) (Hom.id A)
  invHom : Htpy (hom.comp inv) (Hom.id B)

section Asymptotic

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] (π : ∀ i, G i →* H)
  [MulAction H X] [IsIsometricSMul H X] [∀ i, Fintype (G i)]

/-- The degree-`r` object: one free orbit per `r`-cell, labelled by the cell's label. -/
@[reducible]
def obj (A : ControlledSeq X) (r : ℤ) : AsymptoticObject π X where
  rank i := Fintype.card (Cells (A.C i) r)
  label i k := A.label i ((cellEquiv (A.C i) r).symm k).1

/-- The block of a matrix sequence from degree `r` to degree `r'`, on one sheet. -/
def block (u : ∀ i, Matrix (B.C i).X (A.C i).X ℚ) (r r' : ℤ) :
    AsymptoticObject.ScalarFamily (A.obj π r) (B.obj π r') :=
  fun i ↦ (u i).submatrix (fun k ↦ ((cellEquiv (B.C i) r').symm k).1)
    (fun k ↦ ((cellEquiv (A.C i) r).symm k).1)

/-- A controlled matrix sequence as a morphism of `𝒜_G(X)` (free sheets, graph type `1`). -/
def hom (u : ∀ i, Matrix (B.C i).X (A.C i).X ℚ) (hu : PropTendsto u A.label B.label)
    (r r' : ℤ) : A.obj π r ⟶ B.obj π r' :=
  ⟨AsymptoticObject.sheetFamily 1 (block π u r r'),
    AsymptoticObject.isControlled_sheetFamily_iff.mpr <| tendsto_zero_of_le hu fun i ↦ by
      simp only [Pi.one_apply, map_one, graphProp_one]; exact prop_submatrix_le _ _⟩

variable {π}

theorem hom_val (u : ∀ i, Matrix (B.C i).X (A.C i).X ℚ) (hu) (r r' : ℤ) (i : ℕ) :
    (hom π u hu r r').1 i = sheet 1 (block π u r r' i) := rfl

theorem hom_congr {u v : ∀ i, Matrix (B.C i).X (A.C i).X ℚ} (huv : u = v) (hu hv) (r r' : ℤ) :
    hom π u hu r r' = hom π v hv r r' := by subst huv; rfl

theorem hom_add (u v : ∀ i, Matrix (B.C i).X (A.C i).X ℚ) (hu hv) (r r' : ℤ) :
    hom π (fun i ↦ u i + v i) (hu.add hv) r r' = hom π u hu r r' + hom π v hv r r' :=
  AsymptoticObject.hom_ext fun i ↦ by
    simp only [hom_val, AsymptoticObject.add_val, ← sheet_add]; rfl

theorem hom_eq_zero (u : ∀ i, Matrix (B.C i).X (A.C i).X ℚ) (hu) {r r' : ℤ}
    (h : ∀ i κ σ, (A.C i).deg σ = r → (B.C i).deg κ = r' → u i κ σ = 0) :
    hom π u hu r r' = 0 :=
  AsymptoticObject.hom_ext fun i ↦ by
    rw [hom_val, AsymptoticObject.zero_val, ← sheet_zero (1 : G i)]
    congr 1
    ext k' k
    exact h i _ _ ((cellEquiv (A.C i) r).symm k).2 ((cellEquiv (B.C i) r').symm k').2

theorem hom_comp (u : ∀ i, Matrix (B.C i).X (A.C i).X ℚ) (v : ∀ i, Matrix (B'.C i).X (B.C i).X ℚ)
    (hu hv) {r r' r'' : ℤ}
    (h : ∀ i κ σ, u i κ σ ≠ 0 → (A.C i).deg σ = r → (B.C i).deg κ = r') :
    hom π u hu r r' ≫ hom π v hv r' r'' = hom π (fun i ↦ v i * u i) (hv.mul hu) r r'' :=
  AsymptoticObject.hom_ext fun i ↦ by
    simp only [AsymptoticObject.comp_val, hom_val, sheet_mul, mul_one]
    congr 1
    ext k'' k
    simp only [block, submatrix_apply, Matrix.mul_apply]
    exact sum_cells _ _ (fun κ ↦ v i _ κ * u i κ _) fun κ hκ ↦
      h i κ _ (right_ne_zero_of_mul hκ) ((cellEquiv (A.C i) r).symm k).2

theorem hom_one {r : ℤ} : hom π (fun i ↦ (1 : Matrix (A.C i).X (A.C i).X ℚ)) PropTendsto.one r r =
    𝟙 (A.obj π r) :=
  AsymptoticObject.hom_ext fun i ↦ by
    ext ⟨k', g'⟩ ⟨k, g⟩
    simp only [hom_val, sheet_apply, block, submatrix_apply, AsymptoticObject.id_val, mul_one,
      Matrix.one_apply, Subtype.val_inj, Equiv.apply_eq_iff_eq, Prod.mk.injEq]
    split_ifs <;> simp_all

variable (π) in
/-- The chain complex over `𝒜_G(X)` of a controlled sequence. -/
@[reducible]
def toComplex (A : ControlledSeq X) : ChainComplex (AsymptoticObject π X) ℤ where
  X r := A.obj π r
  d r r' := hom π (fun i ↦ (A.C i).d) A.tendsto_d r r'
  shape r r' h := hom_eq_zero _ _ fun i κ σ hσ hκ ↦ by_contra fun hne ↦ h (by
    have := (A.C i).d_deg κ σ hne; change r' + 1 = r; omega)
  d_comp_d' r r' r'' (h : r' + 1 = r) _ := by
    rw [hom_comp _ _ _ _ fun i κ σ hne hσ ↦ by have := (A.C i).d_deg κ σ hne; omega]
    exact hom_eq_zero _ _ fun i κ σ _ _ ↦ by rw [(A.C i).d_d]; rfl

variable (π) in
/-- A controlled chain map as a chain map over `𝒜_G(X)`. -/
def Hom.toComplex (F : Hom A B) : A.toComplex π ⟶ B.toComplex π where
  f r := hom π (fun i ↦ (F.f i).f) F.tendsto r r
  comm' r r' (h : r' + 1 = r) := by
    change hom π _ F.tendsto r r ≫ hom π (fun i ↦ (B.C i).d) B.tendsto_d r r' =
      hom π (fun i ↦ (A.C i).d) A.tendsto_d r r' ≫ hom π _ F.tendsto r' r'
    rw [hom_comp _ _ _ _ fun i κ σ hne hσ ↦ by have := (F.f i).deg0 κ σ hne; omega,
      hom_comp _ _ _ _ fun i κ σ hne hσ ↦ by have := (A.C i).d_deg κ σ hne; omega]
    exact hom_congr (funext fun i ↦ (F.f i).comm) _ _ _ _

theorem Hom.toComplex_f (F : Hom A B) (r : ℤ) :
    (F.toComplex π).f r = hom π (fun i ↦ (F.f i).f) F.tendsto r r := rfl

theorem Hom.toComplex_id (A : ControlledSeq X) : (Hom.id A).toComplex π = 𝟙 (A.toComplex π) := by
  ext r; exact hom_one

theorem Hom.toComplex_comp (G : Hom B B') (F : Hom A B) :
    (G.comp F).toComplex π = F.toComplex π ≫ G.toComplex π := by
  ext r
  exact (hom_comp _ _ F.tendsto G.tendsto fun i κ σ hne hσ ↦ by
    have := (F.f i).deg0 κ σ hne; omega).symm

variable (π) in
/-- A controlled exact homotopy as a mathlib `Homotopy` over `𝒜_G(X)`. -/
def Htpy.toHomotopy {F G : Hom A B} (H : Htpy F G) : Homotopy (F.toComplex π) (G.toComplex π) where
  hom r r' := hom π (fun i ↦ (H.h i).h) H.tendsto r r'
  zero r r' h := hom_eq_zero _ _ fun i κ σ hσ hκ ↦ by_contra fun hne ↦ h (by
    have := (H.h i).deg1 κ σ hne; change r + 1 = r'; omega)
  comm r := by
    rw [dNext_eq _ (show (ComplexShape.down ℤ).Rel r (r - 1) by simp),
      prevD_eq _ (show (ComplexShape.down ℤ).Rel (r + 1) r by simp)]
    change hom π _ F.tendsto r r =
      hom π (fun i ↦ (A.C i).d) A.tendsto_d r (r - 1) ≫ hom π _ H.tendsto (r - 1) r +
        hom π _ H.tendsto r (r + 1) ≫ hom π (fun i ↦ (B.C i).d) B.tendsto_d (r + 1) r +
          hom π _ G.tendsto r r
    rw [hom_comp _ _ _ _ fun i κ σ hne hσ ↦ by have := (A.C i).d_deg κ σ hne; omega,
      hom_comp _ _ _ _ fun i κ σ hne hσ ↦ by have := (H.h i).deg1 κ σ hne; omega,
      ← hom_add, ← hom_add]
    refine hom_congr (funext fun i ↦ ?_) _ _ _ _
    have := (H.h i).eq
    rw [sub_eq_iff_eq_add] at this
    rw [this]; abel

variable (π) in
/-- A controlled homotopy equivalence as a mathlib `HomotopyEquiv` over `𝒜_G(X)`. -/
def HtpyEquiv.toHomotopyEquiv (e : HtpyEquiv A B) :
    HomotopyEquiv (A.toComplex π) (B.toComplex π) where
  hom := e.hom.toComplex π
  inv := e.inv.toComplex π
  homotopyHomInvId := (Homotopy.ofEq (Hom.toComplex_comp _ _).symm).trans
    ((e.homInv.toHomotopy π).trans (Homotopy.ofEq (Hom.toComplex_id A)))
  homotopyInvHomId := (Homotopy.ofEq (Hom.toComplex_comp _ _).symm).trans
    ((e.invHom.toHomotopy π).trans (Homotopy.ofEq (Hom.toComplex_id B)))

end Asymptotic

end ControlledSeq

end BasedComplex

end HSFormal.Cubical

end
end

end _Consolidated_004

-- Source: HSFormal.Cubical.CutLift
section _Consolidated_005

@[expose] public section

/-!
# Lifting Poincaré pairs to full subcategories (cubical module C8, support categories)

The cut steps of Lemma 11.2 need Poincaré pairs over the support categories `𝒜_A(X)`, the full
subcategories of `𝒜(X)` of objects supported in `A`; the pairs are built in `𝒜(X)`.  Here a
pair with identity idempotents all of whose objects lie in a full additive subcategory `U` is
lifted to `U` (`SymPair.liftSub`): the relative duality map is reflected along the inclusion
through the cone comparison of `SymPair.map`.  Homotopy isometries lift as well
(`SymPoincare.HomotopyIsometry.lift`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber

universe u

variable {A : InvCat} {U : ObjectProperty A} [IsAdditiveSub U]

local notation "ι" => (A.subIncl U : A.sub U ⟶ A)

/-- The inclusion of a full subcategory reflects homotopy equivalences. -/
def homotopyEquivLift {K L : ChainComplex U.FullSubcategory ℤ}
    (e : HomotopyEquiv ((U.ι.mapHomologicalComplex _).obj K) ((U.ι.mapHomologicalComplex _).obj L)) :
    HomotopyEquiv K L where
  hom := liftHom e.hom
  inv := liftHom e.inv
  homotopyHomInvId := liftHomotopy (homotopyCongr e.homotopyHomInvId rfl rfl)
  homotopyInvHomId := liftHomotopy (homotopyCongr e.homotopyInvHomId rfl rfl)

omit [IsAdditiveSub U] in
theorem isKarEquiv_of_map {K L : ChainComplex U.FullSubcategory ℤ} (f : K ⟶ L)
    (h : IsKarEquiv (𝟙 _) (𝟙 _) ((U.ι.mapHomologicalComplex _).map f)) :
    IsKarEquiv (𝟙 K) (𝟙 L) f := by
  obtain ⟨e, he⟩ := (isKarEquiv_id_iff _).mp h
  refine (isKarEquiv_id_iff _).mpr ⟨homotopyEquivLift e, ?_⟩
  ext r
  exact congrArg (fun g ↦ g.f r) he

variable {N : ℤ}

/-- **Lifting a Poincaré pair** with identity idempotents whose objects all lie in `U`. -/
def SymPair.liftSub (X : SymPair A.inv N) (hp : X.bd.p = 𝟙 _) (hpD : X.pD = 𝟙 _)
    (hC : ∀ r, U (X.bd.C.X r)) (hD : ∀ r, U (X.D.X r)) : SymPair (A.sub U).inv N where
  bd := X.bd.lift hC
  D := liftComplex U X.D hD
  pD := 𝟙 _
  pD_idem := by simp
  support r hr := ObjectProperty.hom_ext _ (by
    have := X.support r hr
    rw [hpD] at this
    exact this)
  j := liftHom (K := liftComplex U X.bd.C hC) (L := liftComplex U X.D hD) X.j
  j_kar := by
    ext r
    apply ObjectProperty.hom_ext
    simp only [SymPoincare.lift, hp, comp_f, Category.comp_id]
    change 𝟙 _ ≫ X.j.f r = X.j.f r
    exact Category.id_comp _
  δφ := liftHomotopy (homotopyCongr X.δφ rfl rfl)
  δφ_kar r r' := ObjectProperty.hom_ext _ (by
    have := X.δφ_kar r r'
    rw [hpD, dualHom_id] at this
    simp)
  symm := by
    have hs := X.symm
    rw [IsSymmHomotopy, transposeHomotopy_hom] at hs ⊢
    funext r r'
    have h := congrFun (congrFun hs r) r'
    refine ObjectProperty.hom_ext _ ?_
    simp only [transposeHomFamily] at h ⊢
    erw [ObjectProperty.units_smul_hom, ObjectProperty.FullSubcategory.comp_hom, bidual_hom_f,
      ObjectProperty.units_smul_hom, ObjectProperty.eqToHom_hom]
    simp only [bidual_hom_f] at h
    exact h
  poincare := by
    have hp' : (X.bd.lift hC).p = 𝟙 _ := by
      ext r
      change X.bd.p.f r = 𝟙 (X.bd.C.X r)
      rw [hp]; rfl
    simp only [hp']
    erw [coneMap_id, dualHom_id]
    apply isKarEquiv_of_map
    have hX := X.poincare
    simp only [hp, hpD, coneMap_id, dualHom_id] at hX
    have e₂ := (A.subIncl U).dualHom_coneComparison_comp_relDuality
      (liftHomotopy (homotopyCongr X.δφ rfl rfl) :
        Homotopy (dualHom (A.sub U).inv N (liftHom (K := liftComplex U X.bd.C hC)
          (L := liftComplex U X.D hD) X.j) ≫ (X.bd.lift hC).φ ≫
            liftHom (K := liftComplex U X.bd.C hC) (L := liftComplex U X.D hD) X.j) 0)
    have e₃ : (A.subIncl U).mapRel (liftHomotopy (homotopyCongr X.δφ rfl rfl) :
        Homotopy (dualHom (A.sub U).inv N (liftHom (K := liftComplex U X.bd.C hC)
          (L := liftComplex U X.D hD) X.j) ≫ (X.bd.lift hC).φ ≫
            liftHom (K := liftComplex U X.bd.C hC) (L := liftComplex U X.D hD) X.j) 0) =
        X.δφ := by
      ext r r'
      erw [InvFunctor.mapRel_hom]
      rfl
    rw [e₃] at e₂
    have e₅ : (A.subIncl U).mapH (relDuality (liftHomotopy (homotopyCongr X.δφ rfl rfl) :
        Homotopy (dualHom (A.sub U).inv N (liftHom (K := liftComplex U X.bd.C hC)
          (L := liftComplex U X.D hD) X.j) ≫ (X.bd.lift hC).φ ≫
            liftHom (K := liftComplex U X.bd.C hC) (L := liftComplex U X.D hD) X.j) 0)) =
        ((A.subIncl U).mapDualIso (N + 1) _).hom ≫
          dualHom A.inv (N + 1) ((A.subIncl U).coneComparison _) ≫ relDuality X.δφ := by
      erw [e₂, InvFunctor.mapDual_eq, Iso.hom_inv_id_assoc]
    change IsKarEquiv _ _ ((A.subIncl U).mapH _)
    erw [e₅]
    have : IsIso (dualHom A.inv (N + 1) ((A.subIncl U).coneComparison (liftHom
        (K := liftComplex U X.bd.C hC) (L := liftComplex U X.D hD) X.j))) :=
      inferInstanceAs (IsIso (LTheory.dualIso A.inv (N + 1)
        (asIso ((A.subIncl U).coneComparison _))).hom)
    exact (@IsKarEquiv.of_isIso _ _ _ _ _ _ (Iso.isIso_hom _)).comp
      ((IsKarEquiv.of_isIso _).comp hX (Category.id_comp _)
      (Category.id_comp _) (Category.id_comp _)) (Category.id_comp _) (Category.id_comp _)
      (Category.id_comp _)

variable (X : SymPair A.inv N) (hp : X.bd.p = 𝟙 _) (hpD : X.pD = 𝟙 _)
  (hC : ∀ r, U (X.bd.C.X r)) (hD : ∀ r, U (X.D.X r))

@[simp] theorem SymPair.liftSub_bd : (X.liftSub hp hpD hC hD).bd = X.bd.lift hC := rfl
@[simp] theorem SymPair.liftSub_pD : (X.liftSub hp hpD hC hD).pD = 𝟙 _ := rfl

theorem SymPair.liftSub_top (r : ℤ) : ((X.liftSub hp hpD hC hD).top r).hom = X.top r := by
  simp only [SymPair.top, relTop, SymPair.liftSub, XIsoOfEq, eqToIso.hom]
  erw [ObjectProperty.FullSubcategory.comp_hom, ObjectProperty.eqToHom_hom]
  · rfl
  · exact congrArg _ (by omega)

theorem SymPair.liftSub_map_top (r : ℤ) :
    ((X.liftSub hp hpD hC hD).map (A.subIncl U)).top r = X.top r := by
  rw [SymPair.map_top]
  exact X.liftSub_top hp hpD hC hD r

/-- **R3 for a lifted pair** (exterior form): the excision isometry of `isometric_toQuot_of_split`
for the image in `A` of a pair lifted to `U`. -/
theorem SymPair.isometric_toQuot_liftSub (F : KaroubiFiltration A)
    (hU : ∀ r, F.U (((X.liftSub hp hpD hC hD).map (A.subIncl U)).bd.C.X r))
    (P : SymPoincare A.inv (N + 1)) (i : X.D ⟶ P.C) (hP : P.p = 𝟙 _)
    (t : ∀ r, P.C.X r ⟶ X.D.X r) (ht : ∀ r, i.f r ≫ t r = 𝟙 _)
    (hc : ∀ r, FactorsThrough F.U (𝟙 _ - t r ≫ i.f r))
    (hcap : ∀ r, FactorsThrough F.U ((dualHom A.inv (N + 1) i).f r ≫ X.top r ≫ i.f r - P.φ.f r)) :
    SymPoincare.Isometric (((X.liftSub hp hpD hC hD).map (A.subIncl U)).toQuot F hU)
      (P.map F.proj) := by
  refine SymPair.isometric_toQuot_of_split F _ hU P i ?_ hP t ht hc fun r ↦ ?_
  · ext r; rfl
  · rw [SymPair.liftSub_map_top]
    exact hcap r

/-- **R3 for a lifted pair inside a full subcategory** (Mayer–Vietoris form): pair lifted to
`U₁ ⊆ U₂`, closed complex lifted to `U₃ ⊆ U₂`, the filtration `F` restricted to `U₂`; all
hypotheses in `A`. -/
theorem SymPair.isometric_toQuot_liftSub_sub {U₂ U₃ : ObjectProperty A} [IsAdditiveSub U₂]
    [U₂.IsStableUnderRetracts] [IsAdditiveSub U₃] (h₁₂ : ∀ x, U x → U₂ x)
    (h₃₂ : ∀ x, U₃ x → U₂ x) (F : KaroubiFiltration A) (hF : ∀ x, F.U x → U₂ x)
    (hU : ∀ r, (F.restrict U₂).U
      (((X.liftSub hp hpD hC hD).map (A.subMap h₁₂)).bd.C.X r))
    (P : SymPoincare A.inv (N + 1)) (hP₃ : ∀ r, U₃ (P.C.X r)) (i : X.D ⟶ P.C) (hP : P.p = 𝟙 _)
    (t : ∀ r, P.C.X r ⟶ X.D.X r) (ht : ∀ r, i.f r ≫ t r = 𝟙 _)
    (hc : ∀ r, FactorsThrough F.U (𝟙 _ - t r ≫ i.f r))
    (hcap : ∀ r, FactorsThrough F.U ((dualHom A.inv (N + 1) i).f r ≫ X.top r ≫ i.f r - P.φ.f r)) :
    SymPoincare.Isometric (((X.liftSub hp hpD hC hD).map (A.subMap h₁₂)).toQuot (F.restrict U₂) hU)
      (((P.lift hP₃).map (A.subMap h₃₂)).map (F.restrict U₂).proj) := by
  refine SymPair.isometric_toQuot_of_split (F.restrict U₂) _ hU _
    (liftHom (K := ((X.liftSub hp hpD hC hD).map (A.subMap h₁₂)).D)
      (L := ((P.lift hP₃).map (A.subMap h₃₂)).C) i) ?_ ?_ (fun r ↦ ObjectProperty.homMk (t r))
    (fun r ↦ ObjectProperty.hom_ext _ (ht r)) (fun r ↦ ?_) (fun r ↦ ?_)
  · ext r; rfl
  · ext r
    apply ObjectProperty.hom_ext
    change P.p.f r = 𝟙 _
    rw [hP]; rfl
  · rw [KaroubiFiltration.factorsThrough_restrict_iff F hF]
    exact hc r
  · rw [KaroubiFiltration.factorsThrough_restrict_iff F hF]
    refine (congrArg (FactorsThrough F.U) ?_).mpr (hcap r)
    have hT : (((X.liftSub hp hpD hC hD).map (A.subMap h₁₂)).top r).hom = X.top r := by
      rw [SymPair.map_top]; exact X.liftSub_top hp hpD hC hD r
    change (dualHom A.inv (N + 1) i).f r ≫
      (((X.liftSub hp hpD hC hD).map (A.subMap h₁₂)).top r).hom ≫ i.f r - P.φ.f r = _
    rw [hT]
    rfl

namespace SymPoincare

variable {P Q : SymPoincare A.inv N} (hP : ∀ r, U (P.C.X r)) (hQ : ∀ r, U (Q.C.X r))

/-- Homotopy isometries lift to full subcategories. -/
def HomotopyIsometry.lift (e : HomotopyIsometry P Q) : HomotopyIsometry (P.lift hP) (Q.lift hQ) where
  f := liftHom (K := liftComplex U P.C hP) (L := liftComplex U Q.C hQ) e.f
  g := liftHom (K := liftComplex U Q.C hQ) (L := liftComplex U P.C hP) e.g
  f_kar := by ext r; exact congrArg (fun g ↦ g.f r) e.f_kar
  g_kar := by ext r; exact congrArg (fun g ↦ g.f r) e.g_kar
  fg := liftHomotopy (homotopyCongr e.fg rfl rfl)
  gf := liftHomotopy (homotopyCongr e.gf rfl rfl)
  conj := liftHomotopy (homotopyCongr e.conj rfl rfl)

omit [IsAdditiveSub U] in
theorem Isometric.lift (h : Isometric P Q) : Isometric (P.lift hP) (Q.lift hQ) :=
  ⟨h.some.lift hP hQ⟩

end SymPoincare

end HSFormal.LTheory

end
end

end _Consolidated_005

-- Source: HSFormal.Cubical.Dual
section _Consolidated_006

@[expose] public section

/-!
# Shifted duals, transposition and symmetric dualities (cubical module C2)

The `N`-dual of a based complex of dimension `≤ N` in the sign conventions of
`HSFormal.Compression` (manuscript l. 245–253): the same cells with `deg = N - deg`, and the
transposed boundary `δ_r = (-1)^r d^*_{N-r+1}`, written `δ = (-1)^N dᵀ sgn`.  Chain maps
dualize by transposition (no sign), homotopies by `K = -(-1)^N Hᵀ sgn` (`K_r = (-1)^{r+1}T^*`).
Ranicki's transposition of `φ : C^{N-*} → D` is `Tφ = ε φᵀ` with `ε = diag (-1)^{(N+1) deg}`
(which equals `(-1)^{r(N-r)}` in degree `r`); it is the bidual `ε` composed with `φ^{N-*}`.

A `SymDuality` is a strictly symmetric `φ` with an explicit homotopy inverse; `ofFlip`
symmetrizes `φ₀` to `(φ₀ + Tφ₀)/2` along a flip homotopy `φ₀ ≃ Tφ₀`, keeping the inverse.

The right slant `λ(t)(τ^*) = Σ_σ t(σ, τ) σ` (l. 257) turns homogeneous cycles of the Koszul
tensor `C ⊗ C` into chain maps `C^{N-*} → C`; caps `z ∩ = λ(Δ z)` of diagonals satisfy
`ε ∘ (z ∩) = ⟨-, z⟩`.  Tensor products: the Koszul isomorphism
`(C ⊗ D)^{N+M-*} ≅ C^{N-*} ⊗ D^{M-*}`, `(c ⊗ d)^* ↦ (-1)^{|c| |d^*|} c^* ⊗ d^*`, makes
`φ_{C⊗D} = (φ_C ⊗ φ_D) Θ` strictly symmetric, and it is the slant of the shuffled tensor
(`slant_shuffle`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.Cubical

open Matrix
open scoped Kronecker

theorem neg_one_pow_eq_of_zmod {m n : ℕ} (h : (m : ZMod 2) = n) : (-1 : ℚ) ^ m = (-1) ^ n := by
  rw [neg_one_pow_eq_pow_mod_two, neg_one_pow_eq_pow_mod_two (n := n),
    (ZMod.natCast_eq_natCast_iff' m n 2).mp h]

theorem neg_one_pow_sub {N k : ℕ} (h : k ≤ N) : (-1 : ℚ) ^ (N - k) = (-1) ^ N * (-1) ^ k := by
  rw [← pow_add]
  refine neg_one_pow_eq_of_zmod ?_
  push_cast [Nat.cast_sub h]
  generalize (N : ZMod 2) = a
  generalize (k : ZMod 2) = b
  revert a b; decide

theorem sign_dual_tensor₁ (N M a b : ℕ) :
    (-1 : ℚ) ^ N * (-1) ^ a * (-1) ^ (a * (b + M)) =
      (-1) ^ ((a + 1) * (b + M)) * (-1) ^ (N + M) * (-1) ^ (a + b) := by
  simp only [← pow_add]
  refine neg_one_pow_eq_of_zmod ?_
  push_cast
  generalize (N : ZMod 2) = x₁; generalize (M : ZMod 2) = x₂
  generalize (a : ZMod 2) = x₃; generalize (b : ZMod 2) = x₄
  revert x₁ x₂ x₃ x₄; decide

theorem sign_dual_tensor₂ (N M a b : ℕ) :
    (-1 : ℚ) ^ N * (-1) ^ a * (-1) ^ M * (-1) ^ b * (-1) ^ (a * (b + M)) =
      (-1) ^ (a * (b + 1 + M)) * (-1) ^ (N + M) * (-1) ^ (a + b) * (-1) ^ a := by
  simp only [← pow_add]
  refine neg_one_pow_eq_of_zmod ?_
  push_cast
  generalize (N : ZMod 2) = x₁; generalize (M : ZMod 2) = x₂
  generalize (a : ZMod 2) = x₃; generalize (b : ZMod 2) = x₄
  revert x₁ x₂ x₃ x₄; decide

theorem sign_transpose_tensor {N M a a' b b' : ℕ} (hN : a + a' = N) (hM : b + b' = M) :
    ((-1 : ℚ) ^ (N + M + 1)) ^ (a + b) * (-1) ^ (a * (b + M)) =
      ((-1 : ℚ) ^ (N + 1)) ^ a * ((-1 : ℚ) ^ (M + 1)) ^ b * (-1) ^ (a' * (b' + M)) := by
  subst hN hM
  simp only [← pow_mul, ← pow_add]
  refine neg_one_pow_eq_of_zmod ?_
  push_cast
  generalize (a : ZMod 2) = x₁; generalize (a' : ZMod 2) = x₂
  generalize (b : ZMod 2) = x₃; generalize (b' : ZMod 2) = x₄
  revert x₁ x₂ x₃ x₄; decide

theorem neg_one_pow_mul_self (N : ℕ) : (-1 : ℚ) ^ N * (-1) ^ N = 1 := by
  rw [← mul_pow]; norm_num

namespace BasedComplex

variable {C D C' D' E : BasedComplex} {N M : ℕ}

/-! ### The shifted dual -/

/-- All cells have degree `≤ N`. -/
def DimLE (C : BasedComplex) (N : ℕ) : Prop := ∀ σ, C.deg σ ≤ N

theorem sgn_transpose (C : BasedComplex) : C.sgnᵀ = C.sgn := diagonal_transpose _

theorem sgn_mul_d_transpose (C : BasedComplex) : C.sgn * C.dᵀ = -(C.dᵀ * C.sgn) := by
  have := congrArg transpose C.d_sgn
  rwa [transpose_mul, transpose_neg, transpose_mul, sgn_transpose] at this

/-- The `N`-dual `C^{N-*}`: the same cells in degree `N - deg`, with `δ = (-1)^N dᵀ sgn`,
i.e. `δ_r = (-1)^r d^*_{N-r+1}` (Ranicki; `Compression.dualComplex`). -/
@[reducible]
def dual (C : BasedComplex) (N : ℕ) (hN : C.DimLE N) : BasedComplex where
  X := C.X
  deg σ := N - C.deg σ
  d := (-1 : ℚ) ^ N • (C.dᵀ * C.sgn)
  d_deg σ τ h := by
    have h' : C.d τ σ ≠ 0 := fun h₀ ↦ h (by simp [sgn, mul_diagonal, h₀])
    have := C.d_deg τ σ h'
    have := hN σ
    show N - C.deg τ = N - C.deg σ + 1
    omega
  d_d := by
    rw [Matrix.smul_mul, Matrix.mul_smul, smul_smul, ← Matrix.mul_assoc, Matrix.mul_assoc _ C.sgn,
      sgn_mul_d_transpose, Matrix.mul_neg, Matrix.neg_mul, ← Matrix.mul_assoc,
      ← transpose_mul, C.d_d, Matrix.mul_assoc, sgn_mul_sgn]
    simp

theorem dual_d (hN : C.DimLE N) : (C.dual N hN).d = (-1 : ℚ) ^ N • (C.dᵀ * C.sgn) := rfl

theorem dual_d_apply (hN : C.DimLE N) (σ τ : C.X) :
    (C.dual N hN).d σ τ = (-1) ^ N * ((-1) ^ C.deg τ * C.d τ σ) := by
  simp [sgn, mul_diagonal, mul_comm]

theorem dimLE_dual (hN : C.DimLE N) : (C.dual N hN).DimLE N := fun _ ↦ Nat.sub_le _ _

theorem dual_sgn (hN : C.DimLE N) : (C.dual N hN).sgn = (-1 : ℚ) ^ N • C.sgn := by
  ext σ τ
  simp only [sgn, Matrix.smul_apply, diagonal_apply, smul_eq_mul]
  split_ifs with h
  · subst h; exact neg_one_pow_sub (hN σ)
  · simp

theorem dual_aug (hN : C.DimLE N) (σ : C.X) :
    (C.dual N hN).aug σ = if C.deg σ = N then 1 else 0 := by
  have := hN σ
  change (if N - C.deg σ = 0 then (1 : ℚ) else 0) = _
  by_cases h : C.deg σ = N
  · rw [ite_eq_left h, ite_eq_left (by omega)]
  · rw [ite_eq_right h, ite_eq_right (by omega)]

/-- Every diagonal matrix has degree `0`. -/
theorem hasDeg_diagonal (v : C.X → ℚ) : HasDeg C C 0 (diagonal v) := fun σ τ h ↦ by
  by_cases hs : σ = τ
  · simp [hs]
  · exact (h (diagonal_apply_ne _ hs)).elim

theorem HasDeg.transpose {k : ℤ} {u : Matrix D.X C.X ℚ} (hC : C.DimLE N) (hD : D.DimLE N)
    (hu : HasDeg C D k u) : HasDeg (D.dual N hD) (C.dual N hC) k uᵀ := fun σ τ h ↦ by
  have := hu τ σ h
  have := hC σ
  have := hD τ
  change ((N - C.deg σ : ℕ) : ℤ) = ((N - D.deg τ : ℕ) : ℤ) + k
  omega

/-- The dual chain map `f^{N-*} = fᵀ` (no sign). -/
def Hom.dual (f : Hom C D) (N : ℕ) (hC : C.DimLE N) (hD : D.DimLE N) :
    Hom (D.dual N hD) (C.dual N hC) where
  f := f.fᵀ
  deg0 := f.deg0.transpose hC hD
  comm := by
    have h₁ : C.sgn * f.fᵀ = f.fᵀ * D.sgn := by
      have := congrArg Matrix.transpose f.deg0.sgn_comm
      rw [transpose_mul, transpose_mul, sgn_transpose, sgn_transpose] at this
      exact this.symm
    rw [dual_d, dual_d, Matrix.smul_mul, Matrix.mul_smul, Matrix.mul_assoc, h₁,
      ← Matrix.mul_assoc, ← transpose_mul, ← f.comm, transpose_mul, Matrix.mul_assoc]

@[simp] theorem Hom.dual_f (f : Hom C D) (hC : C.DimLE N) (hD : D.DimLE N) :
    (f.dual N hC hD).f = f.fᵀ := rfl

theorem Hom.dual_comp (g : Hom D E) (f : Hom C D) (hC : C.DimLE N) (hD : D.DimLE N)
    (hE : E.DimLE N) : (g.comp f).dual N hC hE = (f.dual N hC hD).comp (g.dual N hD hE) :=
  Hom.ext (transpose_mul _ _)

theorem Hom.dual_id (hC : C.DimLE N) : (Hom.id C).dual N hC hC = Hom.id (C.dual N hC) :=
  Hom.ext transpose_one

/-- The dual homotopy `K = -(-1)^N Hᵀ sgn`, i.e. `K_r = (-1)^{r+1} T^*_{N-r-1}`
(`Compression.dualHomotopy`). -/
def Htpy.dual {f g : Hom C D} (H : Htpy f g) (hC : C.DimLE N) (hD : D.DimLE N) :
    Htpy (f.dual N hC hD) (g.dual N hC hD) where
  h := (-(-1 : ℚ) ^ N) • (H.hᵀ * D.sgn)
  deg1 := by
    have h₁ : HasDeg (D.dual N hD) (D.dual N hD) 0 D.sgn := hasDeg_diagonal _
    simpa using ((H.deg1.transpose hC hD).mul h₁).smul (-(-1 : ℚ) ^ N)
  eq := by
    have h₁ : C.sgn * H.hᵀ = -(H.hᵀ * D.sgn) := by
      have := congrArg Matrix.transpose H.deg1.sgn_anticomm
      rw [transpose_mul, transpose_neg, transpose_mul, sgn_transpose, sgn_transpose] at this
      rw [this, neg_neg]
    have e₁ : C.dᵀ * C.sgn * (H.hᵀ * D.sgn) = -(C.dᵀ * H.hᵀ) := by
      rw [Matrix.mul_assoc, ← Matrix.mul_assoc C.sgn, h₁, Matrix.neg_mul, Matrix.mul_assoc,
        sgn_mul_sgn, Matrix.mul_one, Matrix.mul_neg]
    have e₂ : H.hᵀ * D.sgn * (D.dᵀ * D.sgn) = -(H.hᵀ * D.dᵀ) := by
      rw [Matrix.mul_assoc, ← Matrix.mul_assoc D.sgn, sgn_mul_d_transpose, Matrix.neg_mul,
        Matrix.mul_assoc, sgn_mul_sgn, Matrix.mul_one, Matrix.mul_neg]
    rw [Hom.dual_f, Hom.dual_f, ← transpose_sub, H.eq, transpose_add, transpose_mul,
      transpose_mul, dual_d, dual_d]
    have hs := neg_one_pow_mul_self N
    generalize (-1 : ℚ) ^ N = s at hs ⊢
    simp only [Matrix.smul_mul, Matrix.mul_smul, smul_smul]
    rw [e₁, e₂, show s * -s = -1 by rw [mul_neg, hs], show -s * s = -1 by rw [neg_mul, hs],
      neg_one_smul, neg_one_smul, neg_neg, neg_neg, add_comm]

/-- The dual of a homotopy equivalence. -/
def HtpyEquiv.dual (e : HtpyEquiv C D) (hC : C.DimLE N) (hD : D.DimLE N) :
    HtpyEquiv (D.dual N hD) (C.dual N hC) where
  hom := e.hom.dual N hC hD
  inv := e.inv.dual N hD hC
  homInv := (e.invHom.dual hD hD).congr (Hom.dual_comp _ _ _ _ _) (Hom.dual_id _)
  invHom := (e.homInv.dual hC hC).congr (Hom.dual_comp _ _ _ _ _) (Hom.dual_id _)

/-- A chain map with a two-sided inverse matrix of degree `0`: the inverse is a chain map. -/
def Hom.ofInverse (f : Hom C D) (g : Matrix C.X D.X ℚ) (hg : HasDeg D C 0 g)
    (h₁ : g * f.f = 1) (h₂ : f.f * g = 1) : Hom D C where
  f := g
  deg0 := hg
  comm := by
    calc C.d * g = g * f.f * C.d * g := by rw [h₁, Matrix.one_mul]
      _ = g * D.d * (f.f * g) := by rw [Matrix.mul_assoc g, ← f.comm]; simp only [Matrix.mul_assoc]
      _ = g * D.d := by rw [h₂, Matrix.mul_one]

/-- A chain isomorphism as a homotopy equivalence with zero homotopies. -/
def HtpyEquiv.ofIso (f : Hom C D) (g : Matrix C.X D.X ℚ) (hg : HasDeg D C 0 g)
    (h₁ : g * f.f = 1) (h₂ : f.f * g = 1) : HtpyEquiv C D :=
  ⟨f, f.ofInverse g hg h₁ h₂, Htpy.ofEq (Hom.ext h₁), Htpy.ofEq (Hom.ext h₂)⟩

/-! ### Transposition -/

/-- The bidual sign `ε = diag (-1)^{(N+1) deg}`; in degree `r` it is `(-1)^{r(N-r)}`. -/
def eps (C : BasedComplex) (N : ℕ) : Matrix C.X C.X ℚ :=
  diagonal fun σ ↦ ((-1 : ℚ) ^ (N + 1)) ^ C.deg σ

theorem eps_transpose (C : BasedComplex) (N : ℕ) : (C.eps N)ᵀ = C.eps N := diagonal_transpose _

theorem eps_mul_eps (C : BasedComplex) (N : ℕ) : C.eps N * C.eps N = 1 := by
  rw [eps, diagonal_mul_diagonal, ← diagonal_one]
  congr 1
  ext σ
  rw [← mul_pow, ← mul_pow]
  norm_num

theorem eps_eq_neg_one_pow (C : BasedComplex) {N : ℕ} (hN : C.DimLE N) (σ : C.X) :
    ((-1 : ℚ) ^ (N + 1)) ^ C.deg σ = (-1) ^ (C.deg σ * (N - C.deg σ)) := by
  rw [← pow_mul]
  refine neg_one_pow_eq_of_zmod ?_
  have := hN σ
  push_cast [Nat.cast_sub this]
  generalize (N : ZMod 2) = a
  generalize (C.deg σ : ZMod 2) = b
  revert a b; decide

/-- `ε_a ε_b = 1` when `a + b = N`. -/
theorem eps_pow_mul_eps_pow {a b : ℕ} (h : a + b = N) :
    ((-1 : ℚ) ^ (N + 1)) ^ a * ((-1 : ℚ) ^ (N + 1)) ^ b = 1 := by
  rw [← pow_add, h, ← pow_mul]
  rw [show (1 : ℚ) = (-1) ^ 0 by simp]
  refine neg_one_pow_eq_of_zmod ?_
  push_cast
  generalize (N : ZMod 2) = a
  revert a; decide

theorem dual_dual_d (hN : C.DimLE N) :
    ((C.dual N hN).dual N (dimLE_dual hN)).d = (-1 : ℚ) ^ (N + 1) • C.d := by
  have e : C.sgn * C.d * C.sgn = -C.d := by
    rw [Matrix.mul_assoc, C.d_sgn, Matrix.mul_neg, ← Matrix.mul_assoc, sgn_mul_sgn,
      Matrix.one_mul]
  rw [dual_d, dual_sgn, dual_d, transpose_smul, transpose_mul, transpose_transpose,
    sgn_transpose]
  simp only [Matrix.smul_mul, Matrix.mul_smul, smul_smul]
  rw [e, smul_neg, ← neg_smul]
  congr 1
  have := neg_one_pow_mul_self N
  rw [pow_succ]
  linear_combination (-(-1 : ℚ) ^ N) * this

/-- The bidual isomorphism `C^{N-(N-*)} → C`, multiplication by `ε`. -/
def bidual (C : BasedComplex) (N : ℕ) (hN : C.DimLE N) :
    Hom ((C.dual N hN).dual N (dimLE_dual hN)) C where
  f := C.eps N
  deg0 σ τ h := by
    by_cases hs : σ = τ
    · subst hs; have := hN σ
      show (C.deg σ : ℤ) = ((N - (N - C.deg σ) : ℕ) : ℤ) + 0; omega
    · exact (h (diagonal_apply_ne _ hs)).elim
  comm := by
    rw [dual_dual_d, Matrix.mul_smul]
    ext σ τ
    simp only [eps, mul_diagonal, diagonal_mul, Matrix.smul_apply, smul_eq_mul]
    by_cases h : C.d σ τ = 0
    · simp [h]
    · rw [C.d_deg σ τ h, pow_succ]; ring

/-- The inverse bidual map, again multiplication by `ε`. -/
def bidualInv (C : BasedComplex) (N : ℕ) (hN : C.DimLE N) :
    Hom C ((C.dual N hN).dual N (dimLE_dual hN)) where
  f := C.eps N
  deg0 σ τ h := by
    by_cases hs : σ = τ
    · subst hs; have := hN σ
      show ((N - (N - C.deg σ) : ℕ) : ℤ) = (C.deg σ : ℤ) + 0; omega
    · exact (h (diagonal_apply_ne _ hs)).elim
  comm := by
    rw [dual_dual_d, Matrix.smul_mul]
    ext σ τ
    simp only [eps, mul_diagonal, diagonal_mul, Matrix.smul_apply, smul_eq_mul]
    by_cases h : C.d σ τ = 0
    · simp [h]
    · have := neg_one_pow_mul_self (N + 1)
      rw [C.d_deg σ τ h, pow_succ ((-1 : ℚ) ^ (N + 1)) (C.deg σ)]
      linear_combination (C.d σ τ * ((-1 : ℚ) ^ (N + 1)) ^ C.deg σ) * this

/-- The bidual isomorphism as a homotopy equivalence (with zero homotopies). -/
def bidualEquiv (C : BasedComplex) (N : ℕ) (hN : C.DimLE N) :
    HtpyEquiv ((C.dual N hN).dual N (dimLE_dual hN)) C where
  hom := bidual C N hN
  inv := bidualInv C N hN
  homInv := Htpy.ofEq (Hom.ext (C.eps_mul_eps N))
  invHom := Htpy.ofEq (Hom.ext (C.eps_mul_eps N))

/-- Ranicki's transposition `Tφ = ε ∘ φ^{N-*} : D^{N-*} → C` of `φ : C^{N-*} → D`,
`(Tφ)_r = (-1)^{r(N-r)} φ^*_{N-r}`. -/
def transpose (hC : C.DimLE N) (hD : D.DimLE N) (φ : Hom (C.dual N hC) D) :
    Hom (D.dual N hD) C :=
  (bidual C N hC).comp (φ.dual N (dimLE_dual hC) hD)

theorem transpose_f (hC : C.DimLE N) (hD : D.DimLE N) (φ : Hom (C.dual N hC) D) :
    (transpose hC hD φ).f = C.eps N * φ.fᵀ := rfl

theorem transpose_f_apply (hC : C.DimLE N) (hD : D.DimLE N) (φ : Hom (C.dual N hC) D)
    (σ : C.X) (τ : D.X) :
    (transpose hC hD φ).f σ τ = ((-1 : ℚ) ^ (N + 1)) ^ C.deg σ * φ.f τ σ := by
  simp [transpose_f, eps, diagonal_mul]

/-- `T² = 1`. -/
@[simp]
theorem transpose_transpose (hC : C.DimLE N) (hD : D.DimLE N) (φ : Hom (C.dual N hC) D) :
    transpose hD hC (transpose hC hD φ) = φ := by
  ext σ τ
  rw [transpose_f_apply, transpose_f_apply, ← mul_assoc]
  by_cases h : φ.f σ τ = 0
  · simp [h]
  · have := φ.deg0 σ τ h
    have := hC τ
    rw [eps_pow_mul_eps_pow (a := D.deg σ) (b := C.deg τ) (by simp only [dual] at *; omega),
      one_mul]

theorem transpose_add (hC : C.DimLE N) (hD : D.DimLE N) (φ ψ : Hom (C.dual N hC) D) :
    transpose hC hD (φ.add ψ) = (transpose hC hD φ).add (transpose hC hD ψ) :=
  Hom.ext (by simp [transpose_f, Hom.add, Matrix.mul_add])

theorem transpose_smul (hC : C.DimLE N) (hD : D.DimLE N) (c : ℚ) (φ : Hom (C.dual N hC) D) :
    transpose hC hD (φ.smul c) = (transpose hC hD φ).smul c :=
  Hom.ext (by simp [transpose_f, Hom.smul])

/-- `T(g φ a^{N-*}) = a (Tφ) g^{N-*}`. -/
theorem transpose_comp {C₁ D₁ : BasedComplex} (hC : C.DimLE N) (hD : D.DimLE N)
    (hC₁ : C₁.DimLE N) (hD₁ : D₁.DimLE N) (a : Hom C C₁) (φ : Hom (C.dual N hC) D)
    (g : Hom D D₁) :
    transpose hC₁ hD₁ (g.comp (φ.comp (a.dual N hC hC₁))) =
      a.comp ((transpose hC hD φ).comp (g.dual N hD hD₁)) := by
  have h : C₁.eps N * a.f = a.f * C.eps N := by
    ext σ τ
    simp only [eps, diagonal_mul, mul_diagonal]
    by_cases h : a.f σ τ = 0
    · simp [h]
    · rw [show C₁.deg σ = C.deg τ by have := a.deg0 σ τ h; omega]; ring
  apply Hom.ext
  simp only [transpose_f, Hom.comp_f, Hom.dual_f, transpose_mul, Matrix.transpose_transpose,
    ← Matrix.mul_assoc, h]

/-- The transpose of a homotopy. -/
def Htpy.transpose (hC : C.DimLE N) (hD : D.DimLE N) {φ ψ : Hom (C.dual N hC) D}
    (H : Htpy φ ψ) : Htpy (BasedComplex.transpose hC hD φ) (BasedComplex.transpose hC hD ψ) :=
  (H.dual (dimLE_dual hC) hD).compLeft (bidual C N hC)

/-- The transpose of a duality homotopy equivalence is one. -/
def HtpyEquiv.transpose (hC : C.DimLE N) (hD : D.DimLE N) (e : HtpyEquiv (C.dual N hC) D) :
    HtpyEquiv (D.dual N hD) C :=
  (e.dual (dimLE_dual hC) hD).trans (bidualEquiv C N hC)

theorem HtpyEquiv.transpose_hom (hC : C.DimLE N) (hD : D.DimLE N)
    (e : HtpyEquiv (C.dual N hC) D) :
    (e.transpose hC hD).hom = BasedComplex.transpose hC hD e.hom := rfl

/-! ### Strictly symmetric dualities -/

variable (hN : C.DimLE N)

/-- Strict symmetry `Tφ = φ`. -/
def IsSymm (φ : Hom (C.dual N hN) C) : Prop := transpose hN hN φ = φ

variable {hN}

theorem isSymm_iff (φ : Hom (C.dual N hN) C) :
    IsSymm hN φ ↔ ∀ σ τ, ((-1 : ℚ) ^ (N + 1)) ^ C.deg σ * φ.f τ σ = φ.f σ τ := by
  refine ⟨fun h σ τ ↦ ?_, fun h ↦ Hom.ext (Matrix.ext fun σ τ ↦ ?_)⟩
  · rw [← transpose_f_apply hN hN]; exact congrFun (congrFun (congrArg Hom.f h) σ) τ
  · rw [transpose_f_apply]; exact h σ τ

variable (hN) in
/-- The symmetrization `(φ + Tφ)/2` (l. 271). -/
def sym (φ : Hom (C.dual N hN) C) : Hom (C.dual N hN) C :=
  (φ.add (transpose hN hN φ)).smul (1 / 2)

theorem isSymm_sym (φ : Hom (C.dual N hN) C) : IsSymm hN (sym hN φ) := by
  rw [IsSymm, sym, transpose_smul, transpose_add, transpose_transpose]
  exact Hom.ext (by simp [Hom.smul, Hom.add, add_comm])

theorem IsSymm.sym_eq {φ : Hom (C.dual N hN) C} (h : IsSymm hN φ) : sym hN φ = φ := by
  rw [sym, h]
  exact Hom.ext (by simp only [Hom.smul, Hom.add, ← two_smul ℚ φ.f, smul_smul]; norm_num)

/-- A flip homotopy `U : φ ≃ Tφ` gives `U/2 : φ ≃ (φ + Tφ)/2`. -/
def Htpy.toSym {φ : Hom (C.dual N hN) C} (U : Htpy φ (BasedComplex.transpose hN hN φ)) :
    Htpy φ (sym hN φ) where
  h := (1 / 2 : ℚ) • U.h
  deg1 := U.deg1.smul _
  eq := by
    simp only [sym, Hom.smul, Hom.add]
    rw [Matrix.mul_smul, Matrix.smul_mul, ← smul_add, ← U.eq]
    module

/-- A homotopy `e.hom ≃ f` makes `f` a homotopy equivalence with the same inverse. -/
def HtpyEquiv.ofHtpy {A B : BasedComplex} (e : HtpyEquiv A B) {f : Hom A B}
    (H : Htpy e.hom f) : HtpyEquiv A B where
  hom := f
  inv := e.inv
  homInv := (H.symm.compLeft e.inv).trans e.homInv
  invHom := (H.symm.compRight e.inv).trans e.invHom

variable (C N hN) in
/-- An `N`-dimensional strictly symmetric chain duality: a strictly symmetric `φ : C^{N-*} → C`
with an explicit homotopy inverse and explicit homotopies. -/
structure SymDuality extends HtpyEquiv (C.dual N hN) C where
  symm : IsSymm hN hom

/-- Symmetrize a duality equivalence along a flip homotopy `U : φ₀ ≃ Tφ₀`: the duality
`(φ₀ + Tφ₀)/2` keeps the inverse `b` of `φ₀`; its homotopies are those of `φ₀` corrected by
`∓ U b / 2` (for an isomorphism `φ₀`, `H = -½ U b`). -/
def SymDuality.ofFlip (e : HtpyEquiv (C.dual N hN) C) (U : Htpy e.hom (transpose hN hN e.hom)) :
    SymDuality C N hN where
  toHtpyEquiv := e.ofHtpy U.toSym
  symm := isSymm_sym _

theorem SymDuality.ofFlip_hom (e : HtpyEquiv (C.dual N hN) C)
    (U : Htpy e.hom (transpose hN hN e.hom)) : (SymDuality.ofFlip e U).hom = sym hN e.hom := rfl

theorem SymDuality.ofFlip_inv (e : HtpyEquiv (C.dual N hN) C)
    (U : Htpy e.hom (transpose hN hN e.hom)) : (SymDuality.ofFlip e U).inv = e.inv := rfl

/-- The middle form `b(x, y) = ⟨x, φ y⟩` on cochains of the middle degree `m` (`N = 2m`),
as a Gram matrix in the cell basis. -/
def middleForm (φ : Matrix C.X C.X ℚ) (m : ℕ) :
    Matrix {σ // C.deg σ = m} {σ // C.deg σ = m} ℚ :=
  φ.submatrix Subtype.val Subtype.val

/-! ### Slant products, diagonals and caps -/

variable (hN)

/-- The right slant `λ(t)(τ^*) = Σ_σ t(σ, τ) σ` of `t ∈ C ⊗ C` (l. 257), as a matrix. -/
def slant (t : C.X × C.X → ℚ) : Matrix C.X C.X ℚ := Matrix.of fun σ τ ↦ t (σ, τ)

@[simp] theorem slant_apply (t : C.X × C.X → ℚ) (σ τ : C.X) : slant t σ τ = t (σ, τ) := rfl

theorem slant_add (t t' : C.X × C.X → ℚ) : slant (t + t') = slant t + slant t' := rfl

theorem slant_kronecker_mulVec (A B : Matrix C.X C.X ℚ) (t : C.X × C.X → ℚ) :
    slant ((A ⊗ₖ B) *ᵥ t) = A * slant t * Bᵀ := by
  ext σ τ
  simp only [slant_apply, mulVec, dotProduct, kronecker_apply, Fintype.sum_prod_type, Matrix.mul_apply,
    transpose_apply, Finset.sum_mul]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun _ _ ↦ Finset.sum_congr rfl fun _ _ ↦ by ring

variable (C N) in
/-- `t` is homogeneous of degree `N`. -/
def IsHomog (t : C.X × C.X → ℚ) : Prop := ∀ σ τ, t (σ, τ) ≠ 0 → C.deg σ + C.deg τ = N

theorem sgn_mul_slant {t : C.X × C.X → ℚ} (ht : IsHomog C N t) :
    C.sgn * slant t = (-1 : ℚ) ^ N • (slant t * C.sgn) := by
  ext σ τ
  simp only [sgn, diagonal_mul, mul_diagonal, slant_apply, Matrix.smul_apply, smul_eq_mul]
  by_cases h : t (σ, τ) = 0
  · simp [h]
  · rw [← ht σ τ h, pow_add]
    have := neg_one_pow_mul_self (C.deg τ)
    linear_combination (-(-1 : ℚ) ^ C.deg σ * t (σ, τ)) * this

/-- The chain-map defect of a slant is the slant of the boundary:
`d λ(t) - λ(t) δ = λ(d t)` for homogeneous `t`. -/
theorem d_mul_slant_sub {t : C.X × C.X → ℚ} (ht : IsHomog C N t) :
    C.d * slant t - slant t * (C.dual N hN).d = slant ((C.tensor C).d *ᵥ t) := by
  rw [tensor_d, add_mulVec, slant_add, slant_kronecker_mulVec, slant_kronecker_mulVec,
    transpose_one, Matrix.mul_one, sgn_mul_slant ht, Matrix.smul_mul, Matrix.mul_assoc,
    sgn_mul_d_transpose, dual_d, Matrix.mul_smul, Matrix.mul_neg, smul_neg, sub_eq_add_neg]

/-- The slant of a homogeneous `N`-cycle of the Koszul tensor `C ⊗ C` is a chain map
`C^{N-*} → C`: the Koszul sign of `d (x ⊗ y)` matches `δ_r = (-1)^r d^*`, with no extra sign. -/
def slantHom (t : C.X × C.X → ℚ) (ht : IsHomog C N t) (hc : (C.tensor C).d *ᵥ t = 0) :
    Hom (C.dual N hN) C where
  f := slant t
  deg0 σ τ h := by
    have := ht σ τ h
    have := hN τ
    change (C.deg σ : ℤ) = ((N - C.deg τ : ℕ) : ℤ) + 0
    omega
  comm := by
    have h := d_mul_slant_sub hN ht
    rw [hc] at h
    exact sub_eq_zero.mp (h.trans (by ext; rfl))

@[simp] theorem slantHom_f (t : C.X × C.X → ℚ) (ht : IsHomog C N t)
    (hc : (C.tensor C).d *ᵥ t = 0) : (slantHom hN t ht hc).f = slant t := rfl

/-- The graded flip `(x ⊗ y) ↦ (-1)^{|x||y|} y ⊗ x`. -/
def flipT (t : C.X × C.X → ℚ) : C.X × C.X → ℚ :=
  fun p ↦ (-1) ^ (C.deg p.1 * C.deg p.2) * t (p.2, p.1)

/-- Transposition is the graded flip (l. 259). -/
theorem transpose_slantHom (t : C.X × C.X → ℚ) (ht : IsHomog C N t)
    (hc : (C.tensor C).d *ᵥ t = 0) :
    (transpose hN hN (slantHom hN t ht hc)).f = slant (flipT t) := by
  ext σ τ
  rw [transpose_f_apply, slant_apply, flipT, slantHom_f, slant_apply]
  by_cases h : t (τ, σ) = 0
  · simp [h]
  · congr 1
    rw [← pow_mul]
    refine neg_one_pow_eq_of_zmod ?_
    rw [← ht τ σ h]
    push_cast
    generalize (C.deg σ : ZMod 2) = x
    generalize (C.deg τ : ZMod 2) = y
    revert x y; decide

/-- A cellular diagonal `C → C ⊗ C`. -/
abbrev Diagonal (C : BasedComplex) := Hom C (C.tensor C)

variable (C N) in
/-- A homogeneous `N`-cycle. -/
structure IsCycle (z : C.X → ℚ) : Prop where
  deg : ∀ σ, z σ ≠ 0 → C.deg σ = N
  cycle : C.d *ᵥ z = 0

/-- The cap product `z ∩ = λ(Δ z) : C^{N-*} → C` with an `N`-cycle `z`. -/
def cap (Δ : Diagonal C) {z : C.X → ℚ} (hz : IsCycle C N z) : Hom (C.dual N hN) C :=
  slantHom hN (Δ.f *ᵥ z)
    (fun σ τ h ↦ by
      obtain ⟨ρ, h₁, h₂⟩ := exists_mulVec_ne_zero h
      have := Δ.deg0 (σ, τ) ρ h₁
      have := hz.deg ρ h₂
      simp only [tensor] at *
      omega)
    (by rw [mulVec_mulVec, Δ.comm, ← mulVec_mulVec, hz.cycle, mulVec_zero])

theorem cap_f_apply (Δ : Diagonal C) {z : C.X → ℚ} (hz : IsCycle C N z) (σ τ : C.X) :
    (cap hN Δ hz).f σ τ = ∑ ρ, Δ.f (σ, τ) ρ * z ρ := rfl

/-- `(ε ⊗ 1) Δ = 1`. -/
def IsLeftCounital (Δ : Diagonal C) : Prop :=
  ∀ τ ρ, ∑ σ, C.aug σ * Δ.f (σ, τ) ρ = if τ = ρ then 1 else 0

/-- `(1 ⊗ ε) Δ = 1`. -/
def IsRightCounital (Δ : Diagonal C) : Prop :=
  ∀ σ ρ, ∑ τ, C.aug τ * Δ.f (σ, τ) ρ = if σ = ρ then 1 else 0

theorem sum_aug_mulVec {Δ : Diagonal C} (hΔ : IsLeftCounital Δ) (z : C.X → ℚ) (τ : C.X) :
    ∑ σ, C.aug σ * (Δ.f *ᵥ z) (σ, τ) = z τ := by
  simp_rw [mulVec, dotProduct, Finset.mul_sum, ← mul_assoc]
  rw [Finset.sum_comm]
  simp_rw [← Finset.sum_mul, hΔ τ]
  simp

/-- `ε ∘ (z ∩) = ⟨-, z⟩` (the degree-0 augmentation of (8.6)). -/
theorem aug_cap {Δ : Diagonal C} (hΔ : IsLeftCounital Δ) {z : C.X → ℚ} (hz : IsCycle C N z)
    (τ : C.X) : ∑ σ, C.aug σ * (cap hN Δ hz).f σ τ = z τ :=
  sum_aug_mulVec hΔ z τ

theorem aug_transpose_cap {Δ : Diagonal C} (hΔ : IsRightCounital Δ) {z : C.X → ℚ}
    (hz : IsCycle C N z) (τ : C.X) :
    ∑ σ, C.aug σ * (transpose hN hN (cap hN Δ hz)).f σ τ = z τ := by
  have h : ∀ σ, C.aug σ * (transpose hN hN (cap hN Δ hz)).f σ τ =
      C.aug σ * (cap hN Δ hz).f τ σ := fun σ ↦ by
    rw [transpose_f_apply]
    by_cases h : C.deg σ = 0
    · rw [h, pow_zero, one_mul]
    · simp [aug, h]
  simp_rw [h, cap_f_apply, Finset.mul_sum, ← mul_assoc]
  rw [Finset.sum_comm]
  simp_rw [← Finset.sum_mul, hΔ τ]
  simp

theorem aug_sym_cap {Δ : Diagonal C} (hΔ : IsLeftCounital Δ) (hΔ' : IsRightCounital Δ)
    {z : C.X → ℚ} (hz : IsCycle C N z) (τ : C.X) :
    ∑ σ, C.aug σ * (sym hN (cap hN Δ hz)).f σ τ = z τ := by
  have h₁ := aug_cap hN hΔ hz τ
  have h₂ := aug_transpose_cap hN hΔ' hz τ
  have e : ∀ σ, C.aug σ * (sym hN (cap hN Δ hz)).f σ τ =
      1 / 2 * (C.aug σ * (cap hN Δ hz).f σ τ) +
        1 / 2 * (C.aug σ * (transpose hN hN (cap hN Δ hz)).f σ τ) := fun σ ↦ by
    simp only [sym, Hom.smul, Hom.add, Matrix.smul_apply, Matrix.add_apply, smul_eq_mul]; ring
  rw [Finset.sum_congr rfl fun σ _ ↦ e σ, Finset.sum_add_distrib, ← Finset.mul_sum,
    ← Finset.mul_sum, h₁, h₂]
  ring

/-! ### Tensor products of dualities -/

theorem DimLE.tensor (hC : C.DimLE N) (hD : D.DimLE M) : (C.tensor D).DimLE (N + M) :=
  fun p ↦ Nat.add_le_add (hC p.1) (hD p.2)

variable (C D M) in
/-- The Koszul sign `(-1)^{|c| |d^*|}` of `(c ⊗ d)^* ↦ c^* ⊗ d^*` (`|d^*| ≡ |d| + M`). -/
def koszul : Matrix (C.X × D.X) (C.X × D.X) ℚ :=
  diagonal fun p ↦ (-1) ^ (C.deg p.1 * (D.deg p.2 + M))

theorem koszul_mul_koszul : koszul C D M * koszul C D M = 1 := by
  rw [koszul, diagonal_mul_diagonal, ← diagonal_one]
  congr 1
  ext p
  rw [← mul_pow]
  norm_num

theorem d_self (C : BasedComplex) (σ : C.X) : C.d σ σ = 0 :=
  by_contra fun h ↦ by have := C.d_deg σ σ h; omega

variable (hC : C.DimLE N) (hD : D.DimLE M)

/-- `(C ⊗ D)^{N+M-*} → C^{N-*} ⊗ D^{M-*}`. -/
def dualTensor :
    Hom ((C.tensor D).dual (N + M) (hC.tensor hD)) ((C.dual N hC).tensor (D.dual M hD)) where
  f := koszul C D M
  deg0 x y h := by
    by_cases hxy : x = y
    · subst hxy; have := hC x.1; have := hD x.2
      change (((N - C.deg x.1) + (M - D.deg x.2) : ℕ) : ℤ) =
        ((N + M - (C.deg x.1 + D.deg x.2) : ℕ) : ℤ) + 0
      omega
    · exact (h (diagonal_apply_ne _ hxy)).elim
  comm := by
    ext ⟨c', d'⟩ ⟨c, d⟩
    rw [koszul, mul_diagonal, diagonal_mul, tensor_d, dual_sgn]
    simp only [Matrix.add_apply, kronecker_apply, Matrix.smul_apply, smul_eq_mul, sgn, diagonal_apply,
      Matrix.one_apply, mul_diagonal, transpose_apply]
    by_cases hc : c' = c <;> by_cases hd : d' = d
    · subst hc hd; simp [d_self]
    · subst hc
      simp only [ite_true, ite_eq_right hd, ite_eq_right (Ne.symm hd), mul_zero, zero_add]
      by_cases h : D.d d d' = 0
      · simp [h]
      · rw [D.d_deg d d' h]
        linear_combination D.d d d' * sign_dual_tensor₂ N M (C.deg c') (D.deg d)
    · subst hd
      simp only [ite_true, ite_eq_right hc, ite_eq_right (Ne.symm hc), mul_zero, add_zero, mul_one, zero_mul]
      by_cases h : C.d c c' = 0
      · simp [h]
      · rw [C.d_deg c c' h]
        linear_combination C.d c c' * sign_dual_tensor₁ N M (C.deg c) (D.deg d')
    · simp [hc, hd, Ne.symm hc, Ne.symm hd]

/-- `C^{N-*} ⊗ D^{M-*} → (C ⊗ D)^{N+M-*}`, the inverse Koszul isomorphism. -/
def tensorDual :
    Hom ((C.dual N hC).tensor (D.dual M hD)) ((C.tensor D).dual (N + M) (hC.tensor hD)) where
  f := koszul C D M
  deg0 x y h := by
    have := (dualTensor hC hD).deg0 x y h
    have hxy : x = y := by_contra fun hxy ↦ h (diagonal_apply_ne _ hxy)
    subst hxy; omega
  comm := by
    have h := (dualTensor hC hD).comm
    have e := koszul_mul_koszul (C := C) (D := D) (M := M)
    change _ * koszul C D M = koszul C D M * _
    change _ * koszul C D M = koszul C D M * _ at h
    calc _ = koszul C D M * (koszul C D M * ((C.tensor D).dual (N + M) (hC.tensor hD)).d) *
          koszul C D M := by rw [← Matrix.mul_assoc, e, Matrix.one_mul]
      _ = _ := by rw [← h, ← Matrix.mul_assoc, Matrix.mul_assoc _ _ (koszul C D M), e,
          Matrix.mul_one]

/-- The Koszul isomorphism `(C ⊗ D)^{N+M-*} ≅ C^{N-*} ⊗ D^{M-*}`. -/
def dualTensorEquiv :
    HtpyEquiv ((C.tensor D).dual (N + M) (hC.tensor hD)) ((C.dual N hC).tensor (D.dual M hD)) where
  hom := dualTensor hC hD
  inv := tensorDual hC hD
  homInv := Htpy.ofEq (Hom.ext koszul_mul_koszul)
  invHom := Htpy.ofEq (Hom.ext koszul_mul_koszul)

/-- Transposition commutes with tensor products: `T((φ ⊗ ψ)Θ) = (Tφ ⊗ Tψ)Θ`. -/
theorem transpose_tensor (φ : Hom (C.dual N hC) C) (ψ : Hom (D.dual M hD) D) :
    transpose (hC.tensor hD) (hC.tensor hD) ((φ.tensor ψ).comp (dualTensor hC hD)) =
      ((transpose hC hC φ).tensor (transpose hD hD ψ)).comp (dualTensor hC hD) := by
  ext ⟨c, d⟩ ⟨c', d'⟩
  rw [transpose_f_apply]
  simp only [Hom.comp_f, Hom.tensor_f, dualTensor, koszul, mul_diagonal, kronecker_apply,
    transpose_f_apply]
  by_cases h : φ.f c' c * ψ.f d' d = 0
  · rcases mul_eq_zero.mp h with h | h <;> simp [h]
  · have h₁ := φ.deg0 c' c (left_ne_zero_of_mul h)
    have h₂ := ψ.deg0 d' d (right_ne_zero_of_mul h)
    have := hC c; have := hD d
    change (C.deg c' : ℤ) = ((N - C.deg c : ℕ) : ℤ) + 0 at h₁
    change (D.deg d' : ℤ) = ((M - D.deg d : ℕ) : ℤ) + 0 at h₂
    have hN : C.deg c + C.deg c' = N := by omega
    have hM : D.deg d + D.deg d' = M := by omega
    linear_combination φ.f c' c * ψ.f d' d * sign_transpose_tensor hN hM

variable {hC hD}

/-- The tensor product of symmetric dualities, `φ_{C⊗D} = (φ_C ⊗ φ_D) Θ`. -/
def SymDuality.tensor (P : SymDuality C N hC) (Q : SymDuality D M hD) :
    SymDuality (C.tensor D) (N + M) (hC.tensor hD) where
  toHtpyEquiv := (dualTensorEquiv hC hD).trans (P.toHtpyEquiv.tensor Q.toHtpyEquiv)
  symm := by
    change transpose _ _ ((P.hom.tensor Q.hom).comp (dualTensor hC hD)) = _
    rw [transpose_tensor, show transpose hC hC P.hom = P.hom from P.symm,
      show transpose hD hD Q.hom = Q.hom from Q.symm]
    rfl

theorem SymDuality.tensor_hom_f (P : SymDuality C N hC) (Q : SymDuality D M hD) :
    (P.tensor Q).hom.f = (P.hom.f ⊗ₖ Q.hom.f) * koszul C D M := rfl

theorem kronecker_mulVec_tmul {l m n p : Type*} [Fintype m] [Fintype p] (A : Matrix l m ℚ)
    (B : Matrix n p ℚ) (u : m → ℚ) (v : p → ℚ) :
    (A ⊗ₖ B) *ᵥ (fun q ↦ u q.1 * v q.2) = fun q ↦ (A *ᵥ u) q.1 * (B *ᵥ v) q.2 := by
  ext ⟨i, j⟩
  simp only [mulVec, dotProduct, kronecker_apply, Fintype.sum_prod_type, Finset.sum_mul_sum]
  exact Finset.sum_congr rfl fun _ _ ↦ Finset.sum_congr rfl fun _ _ ↦ by ring

/-- The tensor product of cycles is a cycle (the product fundamental cycle). -/
theorem IsCycle.tensor {z : C.X → ℚ} {z' : D.X → ℚ} (hz : IsCycle C N z)
    (hz' : IsCycle D M z') : IsCycle (C.tensor D) (N + M) fun p ↦ z p.1 * z' p.2 where
  deg p h := by
    change C.deg p.1 + D.deg p.2 = N + M
    rw [hz.deg _ (left_ne_zero_of_mul h), hz'.deg _ (right_ne_zero_of_mul h)]
  cycle := by
    rw [tensor_d, add_mulVec, kronecker_mulVec_tmul, kronecker_mulVec_tmul, hz.cycle, hz'.cycle]
    ext; simp

/-- `ε ∘ φ_{C⊗D} = ⟨-, z ⊗ z'⟩` when `ε ∘ φ_C = ⟨-, z⟩` and `ε ∘ φ_D = ⟨-, z'⟩`. -/
theorem SymDuality.aug_tensor (P : SymDuality C N hC) (Q : SymDuality D M hD) {z : C.X → ℚ}
    {z' : D.X → ℚ} (hz : IsCycle C N z) (hz' : IsCycle D M z')
    (hP : ∀ τ, ∑ σ, C.aug σ * P.hom.f σ τ = z τ) (hQ : ∀ τ, ∑ σ, D.aug σ * Q.hom.f σ τ = z' τ)
    (τ : C.X × D.X) :
    ∑ σ, (C.tensor D).aug σ * (P.tensor Q).hom.f σ τ = z τ.1 * z' τ.2 := by
  obtain ⟨c', d'⟩ := τ
  rw [SymDuality.tensor_hom_f]
  simp only [koszul, mul_diagonal, kronecker_apply, tensor_aug, Fintype.sum_prod_type]
  have e : ∀ c d, C.aug c * D.aug d * (P.hom.f c c' * Q.hom.f d d' *
      (-1) ^ (C.deg c' * (D.deg d' + M))) = (C.aug c * P.hom.f c c') * (D.aug d * Q.hom.f d d') *
      (-1) ^ (C.deg c' * (D.deg d' + M)) := fun _ _ ↦ by ring
  simp only [e, ← Finset.sum_mul, ← Finset.mul_sum, hP, hQ]
  by_cases h : z c' * z' d' = 0
  · simp [h]
  · rw [hz.deg _ (left_ne_zero_of_mul h), hz'.deg _ (right_ne_zero_of_mul h), ← two_mul,
      mul_left_comm, pow_mul]
    norm_num

/-! ### Slants of shuffled tensors -/

/-- The shuffle `(x ⊗ y) ⊗ (x' ⊗ y') ↦ (-1)^{|y| |x'|} (x ⊗ x') ⊗ (y ⊗ y')` of `t ⊗ t'`. -/
def shuffle (t : C.X × C.X → ℚ) (t' : D.X × D.X → ℚ) : (C.X × D.X) × (C.X × D.X) → ℚ :=
  fun p ↦ (-1) ^ (C.deg p.2.1 * D.deg p.1.2) * (t (p.1.1, p.2.1) * t' (p.1.2, p.2.2))

/-- The slant of the shuffled tensor is the tensor of slants twisted by the Koszul
isomorphism: `λ(sh(t ⊗ t')) = (λt ⊗ λt') Θ`.  For `t = Δz`, `t' = Δ'z'` this identifies
`(φ_C ⊗ φ_D) Θ` with the cap of the Serre diagonal. -/
theorem slant_shuffle {t : C.X × C.X → ℚ} {t' : D.X × D.X → ℚ} (ht' : IsHomog D M t') :
    slant (C := C.tensor D) (shuffle t t') = (slant t ⊗ₖ slant t') * koszul C D M := by
  ext ⟨c₁, d₁⟩ ⟨c₂, d₂⟩
  simp only [slant_apply, shuffle, koszul, mul_diagonal, kronecker_apply]
  by_cases h : t' (d₁, d₂) = 0
  · simp [h]
  · rw [← ht' d₁ d₂ h, mul_comm]
    congr 1
    refine neg_one_pow_eq_of_zmod ?_
    push_cast
    generalize (C.deg c₂ : ZMod 2) = x₁; generalize (D.deg d₁ : ZMod 2) = x₂
    generalize (D.deg d₂ : ZMod 2) = x₃
    revert x₁ x₂ x₃; decide

end BasedComplex

end HSFormal.Cubical

end

end _Consolidated_006

-- Source: HSFormal.Cubical.DualLadder
section _Consolidated_007

@[expose] public section

/-!
# Relative caps and the strict excision ladder (cubical module C2)

For a duality map `φ : W^{N-*} → W` and subcomplexes `A, B` covering `W` (`Σ = A ∩ B`), the
restriction of `φ` to cochains vanishing on `B` lands in `A` when `φ` is *local*
(`φ σ τ ≠ 0`, `τ ∉ B` ⟹ `σ ∈ A`).  Caps of cellular diagonals and their symmetrizations are
local (`IsCellLocal.local`).  Then (design §2.5, review fix 3)
```
0 → C^{N-*}(W, W_B) → C^{N-*}(W) → C^{N-*}(W_B) → 0
        ↓ ladderLeft        ↓ φ          ↓ ladderRight
0 →     C(W_A)      →     C(W)     →  C(W_B, Σ)   → 0
```
commutes *strictly* (`ladderLeft_comm`, `ladderRight_comm`), with both rows split by bases.
`C^{N-*}(W, W_B)` is the dual of the quotient `W/B` and `C(W_B, Σ) = W/A` (cells of `B` not
in `A`).  The right column is the B-pair map from absolute cochains to relative chains; the
opposite B-pair map `relB : C^{N-*}(W_B, Σ) → C(W_B)` is its transpose (`transpose_relB`), so
equivalence data for one gives the other (`HtpyEquiv.transpose`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.Cubical

open Matrix
open scoped Kronecker

namespace BasedComplex

variable {C W : BasedComplex} {N : ℕ}

theorem DimLE.restrict (hW : W.DimLE N) (Q : W.X → Prop) [DecidablePred Q]
    (hQ : W.IsLocallyClosed Q) : (W.restrict Q hQ).DimLE N := fun σ ↦ hW σ.1

theorem sum_subtype_eq {α : Type*} [Fintype α] {P : α → Prop} [DecidablePred P] (f : α → ℚ)
    (h : ∀ a, f a ≠ 0 → P a) : ∑ a : {a // P a}, f a = ∑ a, f a := by
  rw [← Fintype.sum_subtype_add_sum_subtype P f,
    Finset.sum_eq_zero (s := Finset.univ) (f := fun a : {a // ¬P a} ↦ f a)
      fun a _ ↦ by_contra fun ha ↦ a.2 (h _ ha), add_zero]

theorem mul_submatrix_apply {l m n l' n' : Type*} [Fintype m] {P : m → Prop} [DecidablePred P]
    (A : Matrix l m ℚ) (B : Matrix m n ℚ) (f : l' → l) (g : n' → n) (i : l') (j : n')
    (h : ∀ κ, A (f i) κ * B κ (g j) ≠ 0 → P κ) :
    (A.submatrix f (Subtype.val : {κ // P κ} → m) * B.submatrix Subtype.val g : Matrix l' n' ℚ)
      i j = (A * B) (f i) (g j) := by
  simp only [Matrix.mul_apply]
  exact sum_subtype_eq (fun κ ↦ A (f i) κ * B κ (g j)) h

theorem restrict_dual_d (hW : W.DimLE N) (Q : W.X → Prop) [DecidablePred Q]
    (hQ : W.IsLocallyClosed Q) :
    ((W.restrict Q hQ).dual N (hW.restrict Q hQ)).d =
      (W.dual N hW).d.submatrix Subtype.val Subtype.val := by
  ext σ τ
  simp [sgn, mul_diagonal]

/-! ### Restricted duality maps -/

variable (hW : W.DimLE N)

/-- The restriction of `φ : W^{N-*} → W` to cochains on `Q` and chains on `P`; it is a chain map
when no boundary path leaves `P` or `Q` through a nonzero entry of `φ`. -/
def Hom.restrictDual (φ : Hom (W.dual N hW) W) (P Q : W.X → Prop) [DecidablePred P]
    [DecidablePred Q] (hP : W.IsLocallyClosed P) (hQ : W.IsLocallyClosed Q)
    (hP' : ∀ σ κ τ, P σ → Q τ → W.d σ κ ≠ 0 → φ.f κ τ ≠ 0 → P κ)
    (hQ' : ∀ σ κ τ, P σ → Q τ → φ.f σ κ ≠ 0 → W.d τ κ ≠ 0 → Q κ) :
    Hom ((W.restrict Q hQ).dual N (hW.restrict Q hQ)) (W.restrict P hP) where
  f := φ.f.submatrix Subtype.val Subtype.val
  deg0 σ τ h := φ.deg0 σ.1 τ.1 h
  comm := by
    ext σ τ
    change (W.d.submatrix Subtype.val Subtype.val * φ.f.submatrix Subtype.val Subtype.val :
        Matrix {σ // P σ} {σ // Q σ} ℚ) σ τ =
      (φ.f.submatrix Subtype.val Subtype.val * ((W.restrict Q hQ).dual N (hW.restrict Q hQ)).d :
        Matrix {σ // P σ} {σ // Q σ} ℚ) σ τ
    rw [restrict_dual_d hW, mul_submatrix_apply, mul_submatrix_apply, φ.comm]
    · intro κ hκ
      refine hQ' _ _ _ σ.2 τ.2 (left_ne_zero_of_mul hκ) fun h₀ ↦ right_ne_zero_of_mul hκ ?_
      rw [dual_d_apply, h₀]; ring
    · exact fun κ hκ ↦ hP' _ _ _ σ.2 τ.2 (left_ne_zero_of_mul hκ) (right_ne_zero_of_mul hκ)

@[simp] theorem Hom.restrictDual_f (φ : Hom (W.dual N hW) W) (P Q : W.X → Prop)
    [DecidablePred P] [DecidablePred Q] (hP hQ hP' hQ') :
    (φ.restrictDual hW P Q hP hQ hP' hQ').f = φ.f.submatrix Subtype.val Subtype.val := rfl

/-! ### Locality of caps -/

/-- Every nonzero entry `u σ τ` lies over one cell `ρ`: every subcomplex containing `ρ`
contains `σ` and `τ`. -/
def IsCellLocal (u : Matrix C.X C.X ℚ) : Prop :=
  ∀ σ τ, u σ τ ≠ 0 → ∃ ρ, ∀ Q : C.X → Prop, C.IsSub Q → Q ρ → Q σ ∧ Q τ

namespace IsCellLocal

variable {u v : Matrix C.X C.X ℚ}

theorem add (hu : IsCellLocal u) (hv : IsCellLocal v) : IsCellLocal (u + v) := fun σ τ h ↦ by
  by_cases h' : u σ τ = 0
  · exact hv σ τ (by simpa [h'] using h)
  · exact hu σ τ h'

theorem smul (c : ℚ) (hu : IsCellLocal u) : IsCellLocal (c • u) :=
  fun σ τ h ↦ hu σ τ (right_ne_zero_of_mul h)

theorem transpose (hu : IsCellLocal u) : IsCellLocal uᵀ := fun σ τ h ↦ by
  obtain ⟨ρ, hρ⟩ := hu τ σ h
  exact ⟨ρ, fun Q hQ h ↦ (hρ Q hQ h).symm⟩

theorem diagonal_mul (v : C.X → ℚ) (hu : IsCellLocal u) : IsCellLocal (diagonal v * u) :=
  fun σ τ h ↦ hu σ τ (right_ne_zero_of_mul (by simpa [Matrix.diagonal_mul] using h))

theorem mul_diagonal (v : C.X → ℚ) (hu : IsCellLocal u) : IsCellLocal (u * diagonal v) :=
  fun σ τ h ↦ hu σ τ (left_ne_zero_of_mul (by simpa [Matrix.mul_diagonal] using h))

/-- Tensor products of cell-local maps are cell-local (over product cells). -/
theorem kronecker {D : BasedComplex} {v : Matrix D.X D.X ℚ} (hu : IsCellLocal u)
    (hv : IsCellLocal v) : IsCellLocal (C := C.tensor D) (u ⊗ₖ v) := by
  rintro ⟨c, d⟩ ⟨c', d'⟩ h
  rw [kronecker_apply] at h
  obtain ⟨ρ₁, h₁⟩ := hu c c' (left_ne_zero_of_mul h)
  obtain ⟨ρ₂, h₂⟩ := hv d d' (right_ne_zero_of_mul h)
  refine ⟨(ρ₁, ρ₂), fun Q hQ hρ ↦ ?_⟩
  have hC : ∀ y, C.IsSub fun x ↦ Q (x, y) := fun y σ τ hd hτ ↦ by
    have hne : σ ≠ τ := fun h ↦ hd (by rw [h, d_self])
    exact hQ (σ, y) (τ, y) (by simpa [tensor_d, sgn, d_self, diagonal_apply_ne _ hne] using hd) hτ
  have hD : ∀ x, D.IsSub fun y ↦ Q (x, y) := fun x σ τ hd hτ ↦ by
    have hne : σ ≠ τ := fun h ↦ hd (by rw [h, d_self])
    exact hQ (x, σ) (x, τ) (by simpa [tensor_d, sgn, d_self, one_apply_ne hne] using hd) hτ
  obtain ⟨hc, hc'⟩ := h₁ _ (hC ρ₂) hρ
  exact ⟨(h₂ _ (hD c) hc).1, (h₂ _ (hD c') hc').2⟩

/-- A cell-local map is local for every cover `A ∪ B` by subcomplexes: cochains vanishing on
`B` go to chains of `A`. -/
theorem «local» (hu : IsCellLocal u) {A B : C.X → Prop} (hA : C.IsSub A) (hB : C.IsSub B)
    (hcov : ∀ σ, A σ ∨ B σ) : ∀ σ τ, u σ τ ≠ 0 → ¬B τ → A σ := fun σ τ h hτ ↦ by
  obtain ⟨ρ, hρ⟩ := hu σ τ h
  rcases hcov ρ with h' | h'
  · exact (hρ A hA h').1
  · exact (hτ (hρ B hB h').2).elim

end IsCellLocal

/-- A diagonal is cellular: `Δρ` lies in `Q ⊗ Q` for every subcomplex `Q ∋ ρ`. -/
def IsCellular (Δ : Diagonal C) : Prop :=
  ∀ Q : C.X → Prop, C.IsSub Q → ∀ σ τ ρ, Δ.f (σ, τ) ρ ≠ 0 → Q ρ → Q σ ∧ Q τ

variable {hW}

theorem isCellLocal_cap {Δ : Diagonal W} (hΔ : IsCellular Δ) {z : W.X → ℚ}
    (hz : IsCycle W N z) : IsCellLocal (cap hW Δ hz).f := fun σ τ h ↦ by
  rw [cap_f_apply] at h
  obtain ⟨ρ, -, hρ⟩ := Finset.exists_ne_zero_of_sum_ne_zero h
  exact ⟨ρ, fun Q hQ h' ↦ hΔ Q hQ σ τ ρ (left_ne_zero_of_mul hρ) h'⟩

theorem IsCellLocal.transpose_f {φ : Hom (W.dual N hW) W} (h : IsCellLocal φ.f) :
    IsCellLocal (BasedComplex.transpose hW hW φ).f :=
  h.transpose.diagonal_mul _

theorem IsCellLocal.sym_f {φ : Hom (W.dual N hW) W} (h : IsCellLocal φ.f) :
    IsCellLocal (sym hW φ).f :=
  (h.add h.transpose_f).smul _

/-! ### Relative caps of pairs -/

variable (hW) in
/-- The relative cap of a pair `(W, P)`: for a homogeneous `N`-chain `z` with `∂z` in `P` and a
cellular diagonal, `λ(Δ z)` on cochains vanishing on `P` is a chain map
`C^{N-*}(W, P) → C(W)` (relative cochains to absolute chains). -/
def relCap (Δ : Diagonal W) (hΔ : IsCellular Δ) {P : W.X → Prop} [DecidablePred P]
    (hP : W.IsSub P) {z : W.X → ℚ} (hz : ∀ σ, z σ ≠ 0 → W.deg σ = N)
    (hdz : ∀ σ, (W.d *ᵥ z) σ ≠ 0 → P σ) :
    Hom ((W.restrict (fun σ ↦ ¬P σ) hP.isLocallyClosed_compl).dual N (hW.restrict _ _)) W where
  f := (slant (Δ.f *ᵥ z)).submatrix id Subtype.val
  deg0 σ τ h := by
    obtain ⟨ρ, h₁, h₂⟩ := exists_mulVec_ne_zero h
    have := Δ.deg0 (σ, τ.1) ρ h₁
    have := hz ρ h₂
    have := hW τ.1
    change (W.deg σ : ℤ) = ((N - W.deg τ.1 : ℕ) : ℤ) + 0
    change ((W.deg σ + W.deg τ.1 : ℕ) : ℤ) = _ + 0 at *
    omega
  comm := by
    have ht : IsHomog W N (Δ.f *ᵥ z) := fun σ τ h ↦ by
      obtain ⟨ρ, h₁, h₂⟩ := exists_mulVec_ne_zero h
      have := Δ.deg0 (σ, τ) ρ h₁
      have := hz ρ h₂
      change ((W.deg σ + W.deg τ : ℕ) : ℤ) = _ + 0 at *
      omega
    ext σ τ
    change (W.d * slant (Δ.f *ᵥ z)) σ τ.1 =
      ((slant (Δ.f *ᵥ z)).submatrix id Subtype.val *
        ((W.restrict (fun σ ↦ ¬P σ) _).dual N (hW.restrict _ _)).d : Matrix W.X _ ℚ) σ τ
    rw [restrict_dual_d hW, mul_submatrix_apply, ← sub_eq_zero, id, ← Matrix.sub_apply,
      d_mul_slant_sub hW ht,
      slant_apply, mulVec_mulVec, Δ.comm, ← mulVec_mulVec]
    · refine Finset.sum_eq_zero fun ρ _ ↦ by_contra fun h ↦ τ.2 ?_
      exact (hΔ P hP σ τ.1 ρ (left_ne_zero_of_mul h) (hdz ρ (right_ne_zero_of_mul h))).2
    · intro κ hκ hPκ
      refine τ.2 (hP _ _ (fun h₀ ↦ right_ne_zero_of_mul hκ ?_) hPκ)
      rw [dual_d_apply, h₀]; ring

theorem relCap_f_apply (Δ : Diagonal W) (hΔ : IsCellular Δ) {P : W.X → Prop} [DecidablePred P]
    (hP : W.IsSub P) {z : W.X → ℚ} (hz) (hdz) (σ : W.X) (τ : {σ // ¬P σ}) :
    (relCap hW Δ hΔ hP (z := z) hz hdz).f σ τ = (Δ.f *ᵥ z) (σ, τ.1) := rfl

theorem IsCellLocal.tensor_hom {D : BasedComplex} {M : ℕ} {hD : D.DimLE M}
    {P : SymDuality W N hW} {Q : SymDuality D M hD} (hP : IsCellLocal P.hom.f)
    (hQ : IsCellLocal Q.hom.f) : IsCellLocal (P.tensor Q).hom.f := by
  rw [SymDuality.tensor_hom_f]
  exact (hP.kronecker hQ).mul_diagonal _

/-! ### The excision ladder -/

variable (hW) {A B : W.X → Prop} [DecidablePred A] [DecidablePred B]

/-- Left column: `C^{N-*}(W, W_B) → C(W_A)`. -/
def ladderLeft (φ : Hom (W.dual N hW) W) (hA : W.IsSub A) (hB : W.IsSub B)
    (hloc : ∀ σ τ, φ.f σ τ ≠ 0 → ¬B τ → A σ) :
    Hom ((W.restrict (fun σ ↦ ¬B σ) hB.isLocallyClosed_compl).dual N (hW.restrict _ _))
      (W.restrict A hA.isLocallyClosed) :=
  φ.restrictDual hW A (fun σ ↦ ¬B σ) _ _ (fun _ κ τ _ hτ _ h ↦ hloc κ τ h hτ)
    (fun _ _ _ _ hτ _ h hκ ↦ hτ (hB _ _ h hκ))

/-- Right column: the B-pair map `C^{N-*}(W_B) → C(W_B, Σ) = W/A` (absolute cochains to
relative chains). -/
def ladderRight (φ : Hom (W.dual N hW) W) (hA : W.IsSub A) (hB : W.IsSub B)
    (hloc : ∀ σ τ, φ.f σ τ ≠ 0 → ¬B τ → A σ) :
    Hom ((W.restrict B hB.isLocallyClosed).dual N (hW.restrict _ _))
      (W.restrict (fun σ ↦ ¬A σ) hA.isLocallyClosed_compl) :=
  φ.restrictDual hW (fun σ ↦ ¬A σ) B _ _ (fun _ _ _ hσ _ h _ hκ ↦ hσ (hA _ _ h hκ))
    (fun σ κ _ hσ _ h _ ↦ by_contra fun hκ ↦ hσ (hloc σ κ h hκ))

/-- The opposite B-pair map `C^{N-*}(W_B, Σ) → C(W_B)` (relative cochains to absolute chains). -/
def relB (φ : Hom (W.dual N hW) W) (hA : W.IsSub A) (hB : W.IsSub B)
    (hloc' : ∀ σ τ, φ.f σ τ ≠ 0 → ¬A τ → B σ) :
    Hom ((W.restrict (fun σ ↦ ¬A σ) hA.isLocallyClosed_compl).dual N (hW.restrict _ _))
      (W.restrict B hB.isLocallyClosed) :=
  ladderLeft hW φ hB hA hloc'

theorem inclHom_mul_apply {Z : Type*} {P : W.X → Prop} [DecidablePred P] (hP : W.IsSub P)
    (M : Matrix {σ // P σ} Z ℚ) (ρ : W.X) (z : Z) :
    ((inclHom hP).f * M) ρ z = if h : P ρ then M ⟨ρ, h⟩ z else 0 := by
  simp only [inclHom, Matrix.mul_apply, of_apply, ite_mul, one_mul, zero_mul]
  split_ifs with h
  · rw [Finset.sum_eq_single_of_mem (⟨ρ, h⟩ : {σ // P σ}) (Finset.mem_univ _)
      fun κ _ hκ ↦ ite_eq_right fun h' ↦ hκ (Subtype.ext h'.symm)]
    simp
  · exact Finset.sum_eq_zero fun κ _ ↦ ite_eq_right fun (h' : ρ = κ.1) ↦ h (h' ▸ κ.2)

theorem mul_inclHom_transpose_apply {Z : Type*} {P : W.X → Prop} [DecidablePred P]
    (hP : W.IsSub P) (M : Matrix Z {σ // P σ} ℚ) (z : Z) (ρ : W.X) :
    (M * (inclHom hP).fᵀ) z ρ = if h : P ρ then M z ⟨ρ, h⟩ else 0 := by
  rw [← Matrix.transpose_transpose (M * _), transpose_apply, transpose_mul,
    Matrix.transpose_transpose, inclHom_mul_apply]
  rfl

theorem projHom_mul_apply {Z : Type*} {P : W.X → Prop} [DecidablePred P] (hP : W.IsSub P)
    (M : Matrix W.X Z ℚ) (σ : {σ // ¬P σ}) (z : Z) : ((projHom hP).f * M) σ z = M σ.1 z := by
  simp [projHom, Matrix.mul_apply]

theorem mul_projHom_transpose_apply {Z : Type*} {P : W.X → Prop} [DecidablePred P]
    (hP : W.IsSub P) (M : Matrix Z W.X ℚ) (z : Z) (σ : {σ // ¬P σ}) :
    (M * (projHom hP).fᵀ) z σ = M z σ.1 := by
  simp [projHom, Matrix.mul_apply]

/-- The left square commutes strictly: `z∩` on `C^{N-*}(W, W_B)` is `z∩` into `C(W_A)`. -/
theorem ladderLeft_comm (φ : Hom (W.dual N hW) W) (hA : W.IsSub A) (hB : W.IsSub B)
    (hloc : ∀ σ τ, φ.f σ τ ≠ 0 → ¬B τ → A σ) :
    (inclHom hA).comp (ladderLeft hW φ hA hB hloc) =
      φ.comp ((projHom hB).dual N hW (hW.restrict _ _)) := by
  ext ρ τ
  rw [Hom.comp_f, Hom.comp_f, Hom.dual_f, inclHom_mul_apply,
    show (φ.f * (projHom hB).fᵀ) ρ τ = φ.f ρ τ.1 from mul_projHom_transpose_apply hB φ.f ρ τ]
  split_ifs with h
  · rfl
  · exact (by_contra fun h' ↦ h (hloc ρ τ.1 h' τ.2) : φ.f ρ τ.1 = 0).symm

/-- The right square commutes strictly: `(z∩ξ) mod W_A` depends only on `ξ|W_B`. -/
theorem ladderRight_comm (φ : Hom (W.dual N hW) W) (hA : W.IsSub A) (hB : W.IsSub B)
    (hloc : ∀ σ τ, φ.f σ τ ≠ 0 → ¬B τ → A σ) :
    (projHom hA).comp φ =
      (ladderRight hW φ hA hB hloc).comp ((inclHom hB).dual N (hW.restrict _ _) hW) := by
  ext σ τ
  rw [Hom.comp_f, Hom.comp_f, Hom.dual_f, projHom_mul_apply,
    show ((ladderRight hW φ hA hB hloc).f * (inclHom hB).fᵀ) σ τ = _ from
      mul_inclHom_transpose_apply hB (ladderRight hW φ hA hB hloc).f σ τ]
  split_ifs with h
  · rfl
  · exact by_contra fun h' ↦ σ.2 (hloc σ.1 τ h' h)

/-- For symmetric `φ`, the two B-pair maps are transposes of each other. -/
theorem transpose_relB {φ : Hom (W.dual N hW) W} (hφ : IsSymm hW φ) (hA : W.IsSub A)
    (hB : W.IsSub B) (hloc : ∀ σ τ, φ.f σ τ ≠ 0 → ¬B τ → A σ)
    (hloc' : ∀ σ τ, φ.f σ τ ≠ 0 → ¬A τ → B σ) :
    BasedComplex.transpose (hW.restrict _ _) (hW.restrict _ _) (relB hW φ hA hB hloc') =
      ladderRight hW φ hA hB hloc := by
  ext σ τ
  rw [transpose_f_apply]
  exact (isSymm_iff φ).mp hφ σ.1 τ.1

/-- The bottom row is a short exact sequence split by bases: `W/A ∘ W_A = 0` and
`i iᵀ + pᵀ p = 1`. -/
theorem projHom_comp_inclHom (hA : W.IsSub A) : ((projHom hA).comp (inclHom hA)).f = 0 := by
  ext σ τ
  rw [Hom.comp_f, projHom_mul_apply]
  exact ite_eq_right fun (h : σ.1 = τ.1) ↦ σ.2 (h ▸ τ.2)

theorem projHom_transpose_mul_apply {Z : Type*} {P : W.X → Prop} [DecidablePred P]
    (hP : W.IsSub P) (M : Matrix {σ // ¬P σ} Z ℚ) (ρ : W.X) (z : Z) :
    ((projHom hP).fᵀ * M) ρ z = if h : ¬P ρ then M ⟨ρ, h⟩ z else 0 := by
  simp only [projHom, Matrix.mul_apply, transpose_apply, of_apply, ite_mul, one_mul, zero_mul]
  by_cases h : P ρ
  · rw [dite_eq_right (not_not.mpr h)]
    exact Finset.sum_eq_zero fun κ _ ↦ ite_eq_right fun (h' : κ.1 = ρ) ↦ κ.2 (h' ▸ h)
  · rw [dite_eq_left h, Finset.sum_eq_single_of_mem (⟨ρ, h⟩ : {σ // ¬P σ}) (Finset.mem_univ _)
      fun κ _ hκ ↦ ite_eq_right fun h' ↦ hκ (Subtype.ext h')]
    simp

theorem inclHom_split (hA : W.IsSub A) :
    (inclHom hA).f * (inclHom hA).fᵀ + (projHom hA).fᵀ * (projHom hA).f = 1 := by
  ext ρ ρ'
  rw [Matrix.add_apply, inclHom_mul_apply, projHom_transpose_mul_apply]
  by_cases h : A ρ <;> simp [h, inclHom, projHom, Matrix.one_apply, eq_comm]

end BasedComplex

end HSFormal.Cubical

end

end _Consolidated_007

-- Source: HSFormal.Cubical.GraphBridge
section _Consolidated_008

@[expose] public section

/-!
# Graph-type families of controlled sequences (manuscript §§8–10)

* `propOn`, `graphPropOn`, `GraphTendsto`: the graph error of §8 (l.544–548) on entries whose
  source lies in a buffered region, for families `u i j` (`j ∈ J i`) of types `θ i j`, uniformly.
  The raw `a_g`, `B_{g,h}` have graph type only there; on regions eventually inside the buffers
  (the retained cells, l.721) it is honest graph type (`GraphTendsto.restrict`,
  `GraphTendsto.quotOfBuffer`).
* `ControlledSeq.graphHom`: the sheet-shifted sum `∑_j u_j ⊗ R_{τ_j⁻¹}` of the degree blocks, a
  morphism of `𝒜_G(X)`, with composition, sums and transposes; `GraphHom.toComplex` and
  `GraphHtpy.toHomotopy` for honest families of chain maps and homotopies.
* `chainMapOfMod`, `homotopyOfMod`: chain maps and homotopies modulo an additive functor; for
  `ℬ_{G,Z}(X)`: `extComplex`, `graphChainMap`, `graphHomotopy`, and `inIdeal_graphHom`.
* Compression (9.1)–(9.6): `quotOfBuffer`/`quot` (`C_i = D_i/F_i`), the matrix identities
  `nearMat_mul`, `nearMat_comm`, `nearMat_htpy` and their family forms
  `commFamily_quotOfBuffer`, `htpyFamily_quotOfBuffer`; the far subcomplex may be `carrierFar`
  (closed carriers missing a set, l.710).
* `nearPart`: the near part of a controlled sequence as a `Compression.NearPart` in `𝒜_G(X)`, with
  `farClosed_nearPart`, `compressed_nearPart`, `far_nearPart`, `compress_graphHom` and the
  residual words `nearPart_word`; `graphHom_relabel` transfers identities between labellings.
* `freeSheet_toComplex`, `exteriorFreeSheet_extComplex`: `Ind` of (10.1) on these complexes.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal

open Filter Matrix CategoryTheory
open scoped ENNReal Topology

/-! ### Graph errors on a buffered region -/

section PropOn

variable {H X A B C : Type*} [PseudoEMetricSpace X] {u v : Matrix B A ℚ} {source : A → X}
  {target : B → X} {buf buf' : A → Prop}

/-- Propagation over the entries whose source lies in `buf`. -/
def propOn (buf : A → Prop) (u : Matrix B A ℚ) (source : A → X) (target : B → X) : ℝ≥0∞ :=
  ⨆ (b) (a) (_ : buf a) (_ : u b a ≠ 0), edist (target b) (source a)

theorem propOn_le_iff {r : ℝ≥0∞} :
    propOn buf u source target ≤ r ↔
      ∀ b a, buf a → u b a ≠ 0 → edist (target b) (source a) ≤ r := by
  simp only [propOn, iSup_le_iff]

theorem edist_le_propOn {b : B} {a : A} (ha : buf a) (h : u b a ≠ 0) :
    edist (target b) (source a) ≤ propOn buf u source target :=
  propOn_le_iff.mp le_rfl b a ha h

theorem propOn_le_prop : propOn buf u source target ≤ prop u source target :=
  propOn_le_iff.mpr fun _ _ _ h ↦ edist_le_prop h

@[simp]
theorem propOn_true : propOn (fun _ ↦ True) u source target = prop u source target :=
  le_antisymm propOn_le_prop (prop_le_iff.mpr fun _ _ h ↦ edist_le_propOn trivial h)

theorem propOn_mono (h : ∀ a, buf a → buf' a) :
    propOn buf u source target ≤ propOn buf' u source target :=
  propOn_le_iff.mpr fun _ _ ha hu ↦ edist_le_propOn (h _ ha) hu

@[simp]
theorem propOn_zero : propOn buf (0 : Matrix B A ℚ) source target = 0 :=
  le_antisymm (propOn_le_iff.mpr fun _ _ _ h ↦ (h rfl).elim) bot_le

theorem propOn_add_le :
    propOn buf (u + v) source target ≤
      max (propOn buf u source target) (propOn buf v source target) :=
  propOn_le_iff.mpr fun b a ha h ↦ by
    by_cases hu : u b a = 0
    · exact (edist_le_propOn ha (by simpa [hu] using h)).trans (le_max_right _ _)
    · exact (edist_le_propOn ha hu).trans (le_max_left _ _)

theorem propOn_smul_le (c : ℚ) : propOn buf (c • u) source target ≤ propOn buf u source target :=
  propOn_le_iff.mpr fun _ _ ha h ↦ edist_le_propOn ha (right_ne_zero_of_mul h)

@[simp]
theorem propOn_neg : propOn buf (-u) source target = propOn buf u source target := by
  simp [propOn]

theorem propOn_sub_le :
    propOn buf (u - v) source target ≤
      max (propOn buf u source target) (propOn buf v source target) := by
  simpa [sub_eq_add_neg] using propOn_add_le (u := u) (v := -v)

/-- **Restriction to a region inside the buffer gives honest control.** -/
theorem prop_submatrix_le_propOn {A' B' : Type*} (f : A' → A) (g : B' → B) (hf : ∀ a, buf (f a)) :
    prop (u.submatrix g f) (source ∘ f) (target ∘ g) ≤ propOn buf u source target :=
  prop_le_iff.mpr fun _ a h ↦ edist_le_propOn (hf a) h

theorem propOn_submatrix_le {A' B' : Type*} (f : A' → A) (g : B' → B) :
    propOn (buf ∘ f) (u.submatrix g f) (source ∘ f) (target ∘ g) ≤ propOn buf u source target :=
  propOn_le_iff.mpr fun b a ha h ↦ edist_le_propOn (u := u) (b := g b) (a := f a) ha h

/-- Composition, when `u` maps the buffer `buf` into the buffer `buf'`. -/
theorem propOn_mul_le [Fintype B] {bufB : B → Prop} (w : Matrix C B ℚ) (middle : B → X)
    (target' : C → X) (hbuf : ∀ b a, buf a → u b a ≠ 0 → bufB b) :
    propOn buf (w * u) source target' ≤ propOn buf u source middle + propOn bufB w middle target' :=
  propOn_le_iff.mpr fun c a ha h ↦ by
    obtain ⟨b, hw, hu⟩ := matrix_mul_entry_nonzero_witness u w c a h
    calc edist (target' c) (source a)
        ≤ edist (target' c) (middle b) + edist (middle b) (source a) := edist_triangle _ _ _
      _ ≤ _ := by
          rw [add_comm]
          exact add_le_add (edist_le_propOn ha hu) (edist_le_propOn (hbuf b a ha hu) hw)

theorem propOn_sum_le {ι : Type*} (s : Finset ι) (w : ι → Matrix B A ℚ) :
    propOn buf (∑ j ∈ s, w j) source target ≤ ⨆ j ∈ s, propOn buf (w j) source target :=
  propOn_le_iff.mpr fun b a ha hba ↦ by
    rw [Matrix.sum_apply] at hba
    obtain ⟨j, hj, hne⟩ := Finset.exists_ne_zero_of_sum_ne_zero hba
    exact (edist_le_propOn ha hne).trans (le_iSup₂_of_le j hj le_rfl)

variable [Group H] [MulAction H X]

/-- The graph-type-`h` error of §8 (l.546) on the entries whose source lies in the buffered
region `buf`; for `buf = ⊤` it is `graphProp`. -/
def graphPropOn (buf : A → Prop) (h : H) (u : Matrix B A ℚ) (source : A → X) (target : B → X) :
    ℝ≥0∞ :=
  propOn buf u (fun a ↦ h • source a) target

theorem graphPropOn_le_iff {h : H} {r : ℝ≥0∞} :
    graphPropOn buf h u source target ≤ r ↔
      ∀ b a, buf a → u b a ≠ 0 → edist (target b) (h • source a) ≤ r :=
  propOn_le_iff

theorem graphPropOn_le_graphProp (h : H) :
    graphPropOn buf h u source target ≤ graphProp h u source target :=
  propOn_le_prop

@[simp]
theorem graphPropOn_true (h : H) :
    graphPropOn (fun _ ↦ True) h u source target = graphProp h u source target :=
  propOn_true

@[simp]
theorem graphPropOn_one : graphPropOn buf (1 : H) u source target = propOn buf u source target := by
  simp [graphPropOn]

/-- **Graph type on the buffer becomes honest graph type on a region inside the buffer**, e.g.
the retained cells of `C_i = D_i/F_i` (§9, l.721). -/
theorem graphProp_submatrix_le_graphPropOn {A' B' : Type*} (f : A' → A) (g : B' → B)
    (hf : ∀ a, buf (f a)) (h : H) :
    graphProp h (u.submatrix g f) (source ∘ f) (target ∘ g) ≤ graphPropOn buf h u source target :=
  prop_submatrix_le_propOn (source := fun a ↦ h • source a) f g hf

/-- For `X = T × Y` with `H` acting trivially on `Y`: the `Y`-coordinates approach each other and
`d_T(target, h • source)` is small, on the buffer (l.546). -/
theorem graphPropOn_prod_le_iff {T Y : Type*} [PseudoEMetricSpace T] [PseudoEMetricSpace Y]
    [MulAction H T] [MulAction H Y] (htriv : ∀ (h : H) (y : Y), h • y = y)
    {source : A → T × Y} {target : B → T × Y} {h : H} {r : ℝ≥0∞} :
    graphPropOn buf h u source target ≤ r ↔ ∀ b a, buf a → u b a ≠ 0 →
      edist (target b).1 (h • (source a).1) ≤ r ∧ edist (target b).2 (source a).2 ≤ r := by
  simp only [graphPropOn_le_iff, Prod.edist_eq, max_le_iff, Prod.smul_fst, Prod.smul_snd, htriv]

/-- **Graph types multiply** on buffers preserved by the first factor. -/
theorem graphPropOn_mul_le [IsIsometricSMul H X] [Fintype B] {bufB : B → Prop} (g h : H)
    (w : Matrix C B ℚ) (middle : B → X) (target' : C → X)
    (hbuf : ∀ b a, buf a → u b a ≠ 0 → bufB b) :
    graphPropOn buf (g * h) (w * u) source target' ≤
      graphPropOn buf h u source middle + graphPropOn bufB g w middle target' :=
  graphPropOn_le_iff.mpr fun c a ha hca ↦ by
    obtain ⟨b, hw, hu⟩ := matrix_mul_entry_nonzero_witness u w c a hca
    calc edist (target' c) ((g * h) • source a)
        ≤ edist (target' c) (g • middle b) + edist (g • middle b) ((g * h) • source a) :=
          edist_triangle _ _ _
      _ = edist (target' c) (g • middle b) + edist (middle b) (h • source a) := by
          rw [← smul_smul, edist_smul_left]
      _ ≤ _ := by
          rw [add_comm]
          exact add_le_add (graphPropOn_le_iff.mp le_rfl b a ha hu)
            (graphPropOn_le_iff.mp le_rfl c b (hbuf b a ha hu) hw)

end PropOn

/-! ### Families of uniform graph type on buffers -/

section Seq

variable {H X : Type*} [Group H] [MulAction H X] [PseudoEMetricSpace X]
  {α β γ : ℕ → Type*} {J J' : ℕ → Type*}

/-- Propagation tending to zero on the buffers `buf i`. -/
def PropTendstoOn (buf : ∀ i, α i → Prop) (u : ∀ i, Matrix (β i) (α i) ℚ) (a : ∀ i, α i → X)
    (b : ∀ i, β i → X) : Prop :=
  Tendsto (fun i ↦ propOn (buf i) (u i) (a i) (b i)) atTop (𝓝 0)

/-- The uniform graph error `sup_j` of a family `u i j` of types `θ i j` on the buffers. -/
def graphErr (buf : ∀ i, α i → Prop) (θ : ∀ i, J i → H) (u : ∀ i, J i → Matrix (β i) (α i) ℚ)
    (a : ∀ i, α i → X) (b : ∀ i, β i → X) (i : ℕ) : ℝ≥0∞ :=
  ⨆ j, graphPropOn (buf i) (θ i j) (u i j) (a i) (b i)

/-- Manuscript §8 (l.544–548, 633, 664): `u i j` has graph type `θ i j` on the buffered regions
`buf i`, uniformly in `j` and `i`.  For `buf = ⊤` this is honest graph type. -/
def GraphTendsto (buf : ∀ i, α i → Prop) (θ : ∀ i, J i → H)
    (u : ∀ i, J i → Matrix (β i) (α i) ℚ) (a : ∀ i, α i → X) (b : ∀ i, β i → X) : Prop :=
  Tendsto (graphErr buf θ u a b) atTop (𝓝 0)

variable {buf buf' : ∀ i, α i → Prop} {θ θ' : ∀ i, J i → H}
  {u u' : ∀ i, J i → Matrix (β i) (α i) ℚ} {a : ∀ i, α i → X} {b : ∀ i, β i → X}
  {c : ∀ i, γ i → X}

theorem graphPropOn_le_graphErr (i : ℕ) (j : J i) :
    graphPropOn (buf i) (θ i j) (u i j) (a i) (b i) ≤ graphErr buf θ u a b i :=
  le_iSup (fun j ↦ graphPropOn (buf i) (θ i j) (u i j) (a i) (b i)) j

theorem graphErr_le_iff {i : ℕ} {r : ℝ≥0∞} :
    graphErr buf θ u a b i ≤ r ↔
      ∀ j y x, buf i x → u i j y x ≠ 0 → edist (b i y) (θ i j • a i x) ≤ r := by
  simp only [graphErr, iSup_le_iff, graphPropOn_le_iff]

namespace GraphTendsto

/-- Graph type from explicit carrier bounds, eventually in `i`. -/
theorem of_le {e : ℕ → ℝ≥0∞} (he : Tendsto e atTop (𝓝 0))
    (h : ∀ᶠ i in atTop, ∀ j y x, buf i x → u i j y x ≠ 0 → edist (b i y) (θ i j • a i x) ≤ e i) :
    GraphTendsto buf θ u a b :=
  tendsto_zero_of_eventually_le he (h.mono fun _ ↦ graphErr_le_iff.mpr)

theorem mono_buf (hu : GraphTendsto buf θ u a b) (h : ∀ᶠ i in atTop, ∀ x, buf' i x → buf i x) :
    GraphTendsto buf' θ u a b :=
  tendsto_zero_of_eventually_le hu <| h.mono fun _ hi ↦ iSup_mono fun _ ↦ propOn_mono hi

theorem reindex (hu : GraphTendsto buf θ u a b) (e : ∀ i, J' i → J i) :
    GraphTendsto buf (fun i j ↦ θ i (e i j)) (fun i j ↦ u i (e i j)) a b :=
  tendsto_zero_of_le hu fun i ↦ iSup_le fun j ↦ graphPropOn_le_graphErr (θ := θ) (u := u) i (e i j)

theorem add (hu : GraphTendsto buf θ u a b) (hu' : GraphTendsto buf θ u' a b) :
    GraphTendsto buf θ (fun i j ↦ u i j + u' i j) a b :=
  tendsto_zero_of_le (by simpa using hu.max hu') fun i ↦ iSup_le fun j ↦
    propOn_add_le.trans (max_le_max (graphPropOn_le_graphErr i j) (graphPropOn_le_graphErr i j))

/-- Coefficients are unrestricted (manuscript §2). -/
theorem smul (k : ∀ i, J i → ℚ) (hu : GraphTendsto buf θ u a b) :
    GraphTendsto buf θ (fun i j ↦ k i j • u i j) a b :=
  tendsto_zero_of_le hu fun i ↦ iSup_le fun j ↦
    (propOn_smul_le _).trans (graphPropOn_le_graphErr i j)

theorem neg (hu : GraphTendsto buf θ u a b) : GraphTendsto buf θ (fun i j ↦ -u i j) a b := by
  have : graphErr buf θ (fun i j ↦ -u i j) a b = graphErr buf θ u a b :=
    funext fun _ ↦ by simp [graphErr, graphPropOn]
  rwa [GraphTendsto, this]

theorem sub (hu : GraphTendsto buf θ u a b) (hu' : GraphTendsto buf θ u' a b) :
    GraphTendsto buf θ (fun i j ↦ u i j - u' i j) a b := by
  simpa [sub_eq_add_neg] using hu.add hu'.neg

theorem zero : GraphTendsto buf θ (fun _ _ ↦ (0 : Matrix (β _) (α _) ℚ)) a b :=
  tendsto_zero_of_forall_eq_zero fun _ ↦ le_antisymm (iSup_le fun _ ↦ by simp [graphPropOn]) bot_le

theorem congr (hu : GraphTendsto buf θ u a b) (hθ : θ = θ') (hu' : u = u') :
    GraphTendsto buf θ' u' a b := hθ ▸ hu' ▸ hu

/-- **Restriction to regions eventually inside the buffers gives honest graph type** (§9,
l.721: retained cells eventually lie in the domain of `ρ̃`). -/
theorem restrict {α' β' : ℕ → Type*} (hu : GraphTendsto buf θ u a b) (f : ∀ i, α' i → α i)
    (g : ∀ i, β' i → β i) (hf : ∀ᶠ i in atTop, ∀ x, buf i (f i x)) :
    GraphTendsto (fun _ _ ↦ True) θ (fun i j ↦ (u i j).submatrix (g i) (f i))
      (fun i ↦ a i ∘ f i) (fun i ↦ b i ∘ g i) :=
  tendsto_zero_of_eventually_le hu <| hf.mono fun i hi ↦ iSup_le fun j ↦ by
    rw [graphPropOn_true]
    exact (graphProp_submatrix_le_graphPropOn (f i) (g i) hi _).trans
      (graphPropOn_le_graphErr i j)

variable [IsIsometricSMul H X] [∀ i, Fintype (β i)]

/-- **Graph types multiply**, for all composites `v_{j'} u_j`, provided the first factors map the
buffers into the buffers of the second. -/
theorem prodMul {bufB : ∀ i, β i → Prop} {θ' : ∀ i, J' i → H}
    {v : ∀ i, J' i → Matrix (γ i) (β i) ℚ} (hu : GraphTendsto buf θ u a b)
    (hv : GraphTendsto bufB θ' v b c)
    (hbuf : ∀ᶠ i in atTop, ∀ j y x, buf i x → u i j y x ≠ 0 → bufB i y) :
    GraphTendsto (J := fun i ↦ J i × J' i) buf (fun i p ↦ θ' i p.2 * θ i p.1)
      (fun i p ↦ v i p.2 * u i p.1) a c :=
  tendsto_zero_of_eventually_le (by simpa using Filter.Tendsto.add hu hv) <| hbuf.mono fun i hi ↦
    iSup_le fun p ↦ (graphPropOn_mul_le _ _ _ (b i) _ (hi p.1)).trans
      (add_le_add (graphPropOn_le_graphErr i p.1) (graphPropOn_le_graphErr i p.2))

/-- **Graph types multiply**, index by index. -/
theorem mul {bufB : ∀ i, β i → Prop} {v : ∀ i, J i → Matrix (γ i) (β i) ℚ}
    (hu : GraphTendsto buf θ u a b) (hv : GraphTendsto bufB θ' v b c)
    (hbuf : ∀ᶠ i in atTop, ∀ j y x, buf i x → u i j y x ≠ 0 → bufB i y) :
    GraphTendsto buf (fun i j ↦ θ' i j * θ i j) (fun i j ↦ v i j * u i j) a c :=
  tendsto_zero_of_le (hu.prodMul hv hbuf) fun _ ↦ iSup_le fun j ↦
    le_iSup_of_le (j, j) le_rfl

omit [∀ i, Fintype (β i)] in
/-- **Duality inverts graph types** (honest families). -/
theorem transpose (hu : GraphTendsto (fun _ _ ↦ True) θ u a b) :
    GraphTendsto (fun _ _ ↦ True) (fun i j ↦ (θ i j)⁻¹) (fun i j ↦ (u i j)ᵀ) b a := by
  have : graphErr (fun _ _ ↦ True) (fun i j ↦ (θ i j)⁻¹) (fun i j ↦ (u i j)ᵀ) b a =
      graphErr (fun _ _ ↦ True) θ u a b :=
    funext fun _ ↦ by simp [graphErr]
  rwa [GraphTendsto, this]

end GraphTendsto

namespace PropTendstoOn

variable {w : ∀ i, Matrix (β i) (α i) ℚ}

theorem mono_buf (hw : PropTendstoOn buf w a b) (h : ∀ᶠ i in atTop, ∀ x, buf' i x → buf i x) :
    PropTendstoOn buf' w a b :=
  tendsto_zero_of_eventually_le hw <| h.mono fun _ hi ↦ propOn_mono hi

/-- A type-`1` sequence as a constant family. -/
theorem graphTendsto (hw : PropTendstoOn buf w a b) :
    GraphTendsto (J := J) buf (fun _ _ ↦ (1 : H)) (fun i _ ↦ w i) a b :=
  tendsto_zero_of_le hw fun _ ↦ iSup_le fun _ ↦ graphPropOn_one.le

/-- Restriction to regions eventually inside the buffers gives honest control. -/
theorem restrict {α' β' : ℕ → Type*} (hw : PropTendstoOn buf w a b) (f : ∀ i, α' i → α i)
    (g : ∀ i, β' i → β i) (hf : ∀ᶠ i in atTop, ∀ x, buf i (f i x)) :
    Tendsto (fun i ↦ prop ((w i).submatrix (g i) (f i)) (a i ∘ f i) (b i ∘ g i)) atTop (𝓝 0) :=
  tendsto_zero_of_eventually_le hw <| hf.mono fun _ hi ↦ prop_submatrix_le_propOn _ _ hi

end PropTendstoOn

namespace GraphTendsto

variable [IsIsometricSMul H X] [∀ i, Fintype (β i)]

/-- A type-`1` factor on the left. -/
theorem mul_left {bufB : ∀ i, β i → Prop} {w : ∀ i, Matrix (γ i) (β i) ℚ}
    (hw : PropTendstoOn bufB w b c) (hu : GraphTendsto buf θ u a b)
    (hbuf : ∀ᶠ i in atTop, ∀ j y x, buf i x → u i j y x ≠ 0 → bufB i y) :
    GraphTendsto buf θ (fun i j ↦ w i * u i j) a c := by
  simpa using hu.mul (hw.graphTendsto (H := H)) hbuf

omit [∀ i, Fintype (β i)] in
/-- A type-`1` factor on the right. -/
theorem mul_right {w : ∀ i, Matrix (α i) (γ i) ℚ} [∀ i, Fintype (α i)] {bufC : ∀ i, γ i → Prop}
    {d : ∀ i, γ i → X} (hw : PropTendstoOn bufC w d a) (hu : GraphTendsto buf θ u a b)
    (hbuf : ∀ᶠ i in atTop, ∀ x z, bufC i z → w i x z ≠ 0 → buf i x) :
    GraphTendsto bufC θ (fun i j ↦ u i j * w i) d b := by
  simpa using (hw.graphTendsto (J := J) (H := H)).mul hu (hbuf.mono fun _ hi _ ↦ hi)

end GraphTendsto

end Seq

namespace AsymptoticObject

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] {π : ∀ i, G i →* H}
  {X : Type*} [MulAction H X] [PseudoEMetricSpace X] {M N : AsymptoticObject π X}
  {J : ℕ → Type*} {τ : ∀ i, J i → G i}

theorem hasGraphType_iff_graphTendsto {a : GraphFamily J M N} :
    HasGraphType τ a ↔
      GraphTendsto (fun _ _ ↦ True) (fun i j ↦ π i (τ i j)) a M.label N.label := by
  have : graphPropSeq τ a = graphErr (fun _ _ ↦ True) (fun i j ↦ π i (τ i j)) a M.label N.label :=
    funext fun _ ↦ by simp [graphPropSeq, graphErr]
  rw [HasGraphType, GraphTendsto, this]

end AsymptoticObject

/-! ### Chain maps and homotopies modulo an additive functor -/

section Mod

variable {V W : Type*} [Category V] [Category W] [Preadditive V] [Preadditive W] (F : V ⥤ W)
  [F.Additive] {ι : Type*} {c : ComplexShape ι} {K L : HomologicalComplex V c}

/-- Degreewise maps commuting with the differentials after `F` (e.g. modulo `I_Z`) give a chain
map of the image complexes. -/
@[simps]
def chainMapOfMod (f : ∀ i, K.X i ⟶ L.X i)
    (hf : ∀ i j, c.Rel i j → F.map (f i ≫ L.d i j) = F.map (K.d i j ≫ f j)) :
    (F.mapHomologicalComplex c).obj K ⟶ (F.mapHomologicalComplex c).obj L where
  f i := F.map (f i)
  comm' i j hij := by
    simp only [Functor.mapHomologicalComplex_obj_d, ← F.map_comp]
    exact hf i j hij

/-- Homotopies modulo `F`: `F (f - g - (dh + hd)) = 0`. -/
@[simps]
def homotopyOfMod {f g : ∀ i, K.X i ⟶ L.X i} (hf hg) (h : ∀ i j, K.X i ⟶ L.X j)
    (hzero : ∀ i j, ¬c.Rel j i → h i j = 0)
    (hcomm : ∀ i, F.map (f i) = F.map (dNext i h + prevD i h + g i)) :
    Homotopy (chainMapOfMod F f hf) (chainMapOfMod F g hg) where
  hom i j := F.map (h i j)
  zero i j hij := by rw [hzero i j hij, F.map_zero]
  comm i := by
    have H := hcomm i
    dsimp [dNext, prevD] at H ⊢
    simp [H]

theorem chainMapOfMod_comp {M : HomologicalComplex V c} {f : ∀ i, K.X i ⟶ L.X i}
    {g : ∀ i, L.X i ⟶ M.X i} (hf hg) (hfg) :
    chainMapOfMod F f hf ≫ chainMapOfMod F g hg = chainMapOfMod F (fun i ↦ f i ≫ g i) hfg := by
  ext i; simp

theorem chainMapOfMod_add {f g : ∀ i, K.X i ⟶ L.X i} (hf hg) (hfg) :
    chainMapOfMod F f hf + chainMapOfMod F g hg = chainMapOfMod F (fun i ↦ f i + g i) hfg := by
  ext i; simp

theorem chainMapOfMod_ext {f g : ∀ i, K.X i ⟶ L.X i} (hf hg) (h : ∀ i, F.map (f i) = F.map (g i)) :
    chainMapOfMod F f hf = chainMapOfMod F g hg := by
  ext i; exact h i

/-- A chain map before `F`. -/
theorem chainMapOfMod_hom (φ : K ⟶ L) (hf) :
    chainMapOfMod F φ.f hf = (F.mapHomologicalComplex c).map φ := rfl

end Mod

namespace AsymptoticObject

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] (π : ∀ i, G i →* H)
  {X : Type*} [MulAction H X] [PseudoEMetricSpace X] [∀ i, Fintype (G i)] (Z : Set X)

/-- The quotient functor `𝒜_G(X) → ℬ_{G,Z}(X)` on honest controlled families. -/
abbrev extFunctor : AsymptoticObject π X ⥤ ExteriorCategory π Z :=
  AsymptoticCategory.functor ⋙ ExteriorCategory.functor

variable {π Z}

/-- Equality in `ℬ_{G,Z}(X)` is an exterior witness for the difference. -/
theorem extFunctor_map_eq_iff {M N : AsymptoticObject π X} (f g : M ⟶ N) :
    (extFunctor π Z).map f = (extFunctor π Z).map g ↔
      AsymptoticCategory.InIdeal Z (AsymptoticCategory.functor.map (f - g)) := by
  rw [Functor.comp_map, Functor.comp_map, ExteriorCategory.functor_map_eq_iff, Functor.map_sub]

theorem extFunctor_map_eq_zero_iff {M N : AsymptoticObject π X} (f : M ⟶ N) :
    (extFunctor π Z).map f = 0 ↔
      AsymptoticCategory.InIdeal Z (AsymptoticCategory.functor.map f) := by
  rw [← (extFunctor π Z).map_zero, extFunctor_map_eq_iff, sub_zero]

end AsymptoticObject

end HSFormal

namespace HSFormal.Cubical

open Filter Matrix CategoryTheory HSFormal.AsymptoticObject
open scoped ENNReal Topology Pointwise

namespace BasedComplex

/-! ### Degree blocks -/

section Block

variable {C D E : BasedComplex}

/-- The degree-`r → r'` block of a matrix, on the enumerated cells. -/
def blockMat (u : Matrix D.X C.X ℚ) (r r' : ℤ) :
    Matrix (Fin (Fintype.card (Cells D r'))) (Fin (Fintype.card (Cells C r))) ℚ :=
  u.submatrix (fun k ↦ ((cellEquiv D r').symm k).1) (fun k ↦ ((cellEquiv C r).symm k).1)

theorem blockMat_mul (u : Matrix D.X C.X ℚ) (v : Matrix E.X D.X ℚ) {r r' r'' : ℤ}
    (h : ∀ κ σ, u κ σ ≠ 0 → (C.deg σ : ℤ) = r → (D.deg κ : ℤ) = r') :
    blockMat (v * u) r r'' = blockMat v r' r'' * blockMat u r r' := by
  ext k'' k
  simp only [blockMat, submatrix_apply, Matrix.mul_apply]
  exact (sum_cells _ _ (fun κ ↦ v _ κ * u κ _) fun κ hκ ↦
    h κ _ (right_ne_zero_of_mul hκ) ((cellEquiv C r).symm k).2).symm

theorem blockMat_one (r : ℤ) : blockMat (1 : Matrix C.X C.X ℚ) r r = 1 := by
  ext k' k
  simp only [blockMat, submatrix_apply, Matrix.one_apply, Subtype.val_inj, Equiv.apply_eq_iff_eq]

theorem blockMat_eq_zero {u : Matrix D.X C.X ℚ} {r r' : ℤ}
    (h : ∀ κ σ, (C.deg σ : ℤ) = r → (D.deg κ : ℤ) = r' → u κ σ = 0) : blockMat u r r' = 0 := by
  ext k' k
  exact h _ _ ((cellEquiv C r).symm k).2 ((cellEquiv D r').symm k').2

theorem blockMat_transpose (u : Matrix D.X C.X ℚ) (r r' : ℤ) :
    blockMat uᵀ r' r = (blockMat u r r')ᵀ := rfl

end Block

namespace ControlledSeq

variable {X : Type*} [PseudoEMetricSpace X] {A B B' : ControlledSeq X}

theorem _root_.HSFormal.Cubical.BasedComplex.PropTendsto.on {C D : ℕ → BasedComplex}
    {u : ∀ i, Matrix (D i).X (C i).X ℚ} {a : ∀ i, (C i).X → X} {b : ∀ i, (D i).X → X}
    (hu : PropTendsto u a b) (buf : ∀ i, (C i).X → Prop) : PropTendstoOn buf u a b :=
  tendsto_zero_of_le hu fun _ ↦ propOn_le_prop

/-! ### Shifted graph-type families of blocks in `𝒜_G(X)` -/

section GraphHom

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] (π : ∀ i, G i →* H)
  [MulAction H X] [IsIsometricSMul H X] [∀ i, Fintype (G i)] {J J' : ℕ → Type*}
  [∀ i, Fintype (J i)] [∀ i, Fintype (J' i)] {τ τ' : ∀ i, J i → G i}

/-- The family of degree blocks of `u i j`. -/
def gblock (u : ∀ i, J i → Matrix (B.C i).X (A.C i).X ℚ) (r r' : ℤ) :
    GraphFamily J (A.obj π r) (B.obj π r') :=
  fun i j ↦ blockMat (u i j) r r'

omit [IsIsometricSMul H X] [∀ i, Fintype (G i)] [∀ i, Fintype (J i)] in
theorem hasGraphType_gblock {u : ∀ i, J i → Matrix (B.C i).X (A.C i).X ℚ}
    (hu : GraphTendsto (fun _ _ ↦ True) (fun i j ↦ π i (τ i j)) u A.label B.label) (r r' : ℤ) :
    HasGraphType τ (gblock π u r r') :=
  hasGraphType_iff_graphTendsto.mpr <| hu.restrict _ _ (Eventually.of_forall fun _ _ ↦ trivial)

/-- The sheet-shifted sum `∑_j u i j ⊗ R_{(τ i j)⁻¹}` of the degree blocks (§10): honest graph
types become morphisms of `𝒜_G(X)`. -/
def graphHom (τ : ∀ i, J i → G i) (u : ∀ i, J i → Matrix (B.C i).X (A.C i).X ℚ)
    (hu : GraphTendsto (fun _ _ ↦ True) (fun i j ↦ π i (τ i j)) u A.label B.label) (r r' : ℤ) :
    A.obj π r ⟶ B.obj π r' :=
  graphSum τ (gblock π u r r') (hasGraphType_gblock π hu r r')

variable {π} {u u' : ∀ i, J i → Matrix (B.C i).X (A.C i).X ℚ}

theorem graphHom_val (hu) (r r' : ℤ) (i : ℕ) :
    (graphHom π τ u hu r r').1 i = ∑ j, sheet (τ i j) (blockMat (u i j) r r') := rfl

/-- Morphisms built from the same blocks are equal; blocks do not see the labels. -/
theorem graphHom_eq_of_blockMat {r r' : ℤ} (hu hu')
    (h : ∀ i j, blockMat (u i j) r r' = blockMat (u' i j) r r') :
    graphHom π τ u hu r r' = graphHom π τ u' hu' r r' :=
  hom_ext fun i ↦ by simp only [graphHom_val, h]

theorem graphHom_congr (hτ : τ = τ') (hu' : u = u') (hu h') (r r' : ℤ) :
    graphHom π τ u hu r r' = graphHom π τ' u' h' r r' := by
  subst hτ hu'; rfl

theorem graphHom_eq_zero (hu) {r r' : ℤ}
    (h : ∀ i j κ σ, (A.C i).deg σ = r → (B.C i).deg κ = r' → u i j κ σ = 0) :
    graphHom π τ u hu r r' = 0 :=
  hom_ext fun i ↦ by
    simp [graphHom_val, blockMat_eq_zero (h i _)]

/-- A sequence on one sheet is the type-`1` shifted sum over a point. -/
theorem hom_eq_graphHom (u : ∀ i, Matrix (B.C i).X (A.C i).X ℚ) (hu : PropTendsto u A.label B.label)
    (r r' : ℤ) :
    hom π u hu r r' = graphHom π (J := fun _ ↦ Unit) (fun _ _ ↦ 1) (fun i _ ↦ u i)
      (by simpa using (hu.on (fun _ _ ↦ True)).graphTendsto (H := H)) r r' :=
  hom_ext fun i ↦ by simp [graphHom_val, hom_val]; rfl

theorem graphHom_add (hu hu') (r r' : ℤ) :
    graphHom π τ u hu r r' + graphHom π τ u' hu' r r' =
      graphHom π τ (fun i j ↦ u i j + u' i j) (hu.add hu') r r' :=
  graphSum_add _ _

theorem graphHom_sub (hu hu') (r r' : ℤ) :
    graphHom π τ u hu r r' - graphHom π τ u' hu' r r' =
      graphHom π τ (fun i j ↦ u i j - u' i j) (hu.sub hu') r r' :=
  graphSum_sub _ _

theorem graphHom_neg (hu) (r r' : ℤ) :
    -graphHom π τ u hu r r' = graphHom π τ (fun i j ↦ -u i j) hu.neg r r' :=
  hom_ext fun i ↦ by simp [graphHom_val, sheet_neg, blockMat, submatrix_neg]

theorem graphHom_smul (c : ℚ) (hu) (r r' : ℤ) :
    c • graphHom π τ u hu r r' = graphHom π τ (fun i j ↦ c • u i j) (hu.smul fun _ _ ↦ c) r r' :=
  graphSum_smul _ _

/-- A type-`1` map followed by a shifted family. -/
theorem hom_comp_graphHom (w : ∀ i, Matrix (B.C i).X (A.C i).X ℚ) (hw)
    {v : ∀ i, J i → Matrix (B'.C i).X (B.C i).X ℚ} (hv) {r r' r'' : ℤ}
    (h : ∀ i κ σ, w i κ σ ≠ 0 → (A.C i).deg σ = r → (B.C i).deg κ = r') :
    hom π w hw r r' ≫ graphHom π τ v hv r' r'' =
      graphHom π τ (fun i j ↦ v i j * w i)
        (hv.mul_right (hw.on _) (Eventually.of_forall fun _ _ _ _ _ ↦ trivial)) r r'' :=
  hom_ext fun i ↦ by
    rw [comp_val, graphHom_val, graphHom_val, hom_val, Matrix.sum_mul]
    refine Finset.sum_congr rfl fun j _ ↦ ?_
    rw [sheet_mul, mul_one, blockMat_mul _ _ (h i)]
    rfl

/-- A shifted family followed by a type-`1` map. -/
theorem graphHom_comp_hom (hu) (w : ∀ i, Matrix (B'.C i).X (B.C i).X ℚ) (hw) {r r' r'' : ℤ}
    (h : ∀ i j κ σ, u i j κ σ ≠ 0 → (A.C i).deg σ = r → (B.C i).deg κ = r') :
    graphHom π τ u hu r r' ≫ hom π w hw r' r'' =
      graphHom π τ (fun i j ↦ w i * u i j)
        (hu.mul_left (hw.on _) (Eventually.of_forall fun _ _ _ _ _ _ ↦ trivial)) r r'' :=
  hom_ext fun i ↦ by
    rw [comp_val, graphHom_val, graphHom_val, hom_val, Matrix.mul_sum]
    refine Finset.sum_congr rfl fun j _ ↦ ?_
    rw [sheet_mul, one_mul, blockMat_mul _ _ (h i j)]
    rfl

/-- Shifted families compose over the product index, with types `τ' τ`. -/
theorem graphHom_comp (hu) {τ' : ∀ i, J' i → G i} {v : ∀ i, J' i → Matrix (B'.C i).X (B.C i).X ℚ}
    (hv) {r r' r'' : ℤ} (h : ∀ i j κ σ, u i j κ σ ≠ 0 → (A.C i).deg σ = r → (B.C i).deg κ = r') :
    graphHom π τ u hu r r' ≫ graphHom π τ' v hv r' r'' =
      graphHom π (J := fun i ↦ J i × J' i) (fun i p ↦ τ' i p.2 * τ i p.1)
        (fun i p ↦ v i p.2 * u i p.1)
        (by simpa using hu.prodMul hv (Eventually.of_forall fun _ _ _ _ _ _ ↦ trivial)) r r'' := by
  rw [graphHom, graphHom, graphSum_comp]
  refine hom_ext fun i ↦ ?_
  rw [graphSum_val, graphHom_val]
  refine Finset.sum_congr rfl fun p _ ↦ ?_
  rw [blockMat_mul _ _ (h i p.1)]
  rfl

/-- Duality inverts graph types and reverses the sheet translation. -/
theorem transpose_graphHom (hu) (r r' : ℤ) :
    AsymptoticObject.transpose (graphHom π τ u hu r r') =
      graphHom π (fun i j ↦ (τ i j)⁻¹) (fun i j ↦ (u i j)ᵀ) (by simpa using hu.transpose) r' r :=
  transpose_graphSum _

end GraphHom

/-! ### Graph-type chain maps and homotopies -/

section Families

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] (π : ∀ i, G i →* H)
  [MulAction H X] {J J' : ℕ → Type*} {τ : ∀ i, J i → G i}

/-- Families of controlled chain maps `F i j : A_i → B_i` of uniform graph type `τ i j` (§8),
e.g. the raw `a_g` (`J i = G i`, `τ i = id`) in the `f`-labels. -/
structure GraphHom (τ : ∀ i, J i → G i) (A B : ControlledSeq X) where
  f : ∀ i, J i → BasedComplex.Hom (A.C i) (B.C i)
  tendsto : GraphTendsto (fun _ _ ↦ True) (fun i j ↦ π i (τ i j)) (fun i j ↦ (f i j).f)
    A.label B.label

/-- Families of controlled exact homotopies of uniform graph type, e.g. `B_{g,h}` of (8.5). -/
structure GraphHtpy (F F' : GraphHom π τ A B) where
  h : ∀ i j, BasedComplex.Htpy (F.f i j) (F'.f i j)
  tendsto : GraphTendsto (fun _ _ ↦ True) (fun i j ↦ π i (τ i j)) (fun i j ↦ (h i j).h)
    A.label B.label

namespace GraphHom

variable {π}

/-- A controlled chain map as a constant family of type `1`. -/
def ofHom (F : Hom A B) : GraphHom π (J := J) (fun _ _ ↦ 1) A B :=
  ⟨fun i _ ↦ F.f i, by simpa using (F.tendsto.on fun _ _ ↦ True).graphTendsto (J := J) (H := H)⟩

/-- Sums of families of the same types. -/
def add (F F' : GraphHom π τ A B) : GraphHom π τ A B :=
  ⟨fun i j ↦ (F.f i j).add (F'.f i j), F.tendsto.add F'.tendsto⟩

/-- Rescaling, e.g. by `|G_i|⁻¹` in (10.2). -/
def smul (c : ∀ i, J i → ℚ) (F : GraphHom π τ A B) : GraphHom π τ A B :=
  ⟨fun i j ↦ (F.f i j).smul (c i j), F.tendsto.smul c⟩

/-- Reindexing, e.g. `(g, h) ↦ gh`. -/
def reindex (F : GraphHom π τ A B) (e : ∀ i, J' i → J i) :
    GraphHom π (fun i j ↦ τ i (e i j)) A B :=
  ⟨fun i j ↦ F.f i (e i j), F.tendsto.reindex e⟩

/-- All composites `F'_{j'} F_j`, of types `τ' τ`. -/
def comp [IsIsometricSMul H X] {τ' : ∀ i, J' i → G i} (F' : GraphHom π τ' B B')
    (F : GraphHom π τ A B) :
    GraphHom π (J := fun i ↦ J i × J' i) (fun i p ↦ τ' i p.2 * τ i p.1) A B' :=
  ⟨fun i p ↦ (F'.f i p.2).comp (F.f i p.1), by
    simpa using F.tendsto.prodMul F'.tendsto (Eventually.of_forall fun _ _ _ _ _ _ ↦ trivial)⟩

variable [IsIsometricSMul H X] [∀ i, Fintype (G i)] [∀ i, Fintype (J i)] [∀ i, Fintype (J' i)]

variable (π) in
/-- The shifted sum `∑_j F_j ⊗ R_{τ_j⁻¹}` as a chain map of `𝒜_G(X)`. -/
def toComplex (F : GraphHom π τ A B) : A.toComplex π ⟶ B.toComplex π where
  f r := graphHom π τ (fun i j ↦ (F.f i j).f) F.tendsto r r
  comm' r r' (h : r' + 1 = r) := by
    change graphHom π τ _ F.tendsto r r ≫ hom π (fun i ↦ (B.C i).d) B.tendsto_d r r' =
      hom π (fun i ↦ (A.C i).d) A.tendsto_d r r' ≫ graphHom π τ _ F.tendsto r' r'
    rw [graphHom_comp_hom _ _ _ fun i j κ σ hne hσ ↦ by have := (F.f i j).deg0 κ σ hne; omega,
      hom_comp_graphHom _ _ _ fun i κ σ hne hσ ↦ by have := (A.C i).d_deg κ σ hne; omega]
    exact graphHom_congr rfl (funext₂ fun i j ↦ (F.f i j).comm) _ _ _ _

theorem toComplex_f (F : GraphHom π τ A B) (r : ℤ) :
    (F.toComplex π).f r = graphHom π τ (fun i j ↦ (F.f i j).f) F.tendsto r r := rfl

theorem toComplex_ofHom (F : Hom A B) :
    (ofHom (J := fun _ ↦ Unit) F).toComplex π = F.toComplex π := by
  ext r; exact (hom_eq_graphHom _ F.tendsto _ _).symm

theorem toComplex_add (F F' : GraphHom π τ A B) :
    (F.add F').toComplex π = F.toComplex π + F'.toComplex π := by
  ext r
  rw [HomologicalComplex.add_f_apply]
  exact (graphHom_add F.tendsto F'.tendsto _ _).symm

theorem toComplex_smul (c : ℚ) (F : GraphHom π τ A B) :
    (F.smul fun _ _ ↦ c).toComplex π = c • F.toComplex π := by
  ext r
  rw [HomologicalComplex.smul_f_apply]
  exact (graphHom_smul _ F.tendsto _ _).symm

theorem toComplex_comp {τ' : ∀ i, J' i → G i} (F' : GraphHom π τ' B B') (F : GraphHom π τ A B) :
    (F'.comp F).toComplex π = F.toComplex π ≫ F'.toComplex π := by
  ext r
  rw [HomologicalComplex.comp_f]
  exact (graphHom_comp F.tendsto F'.tendsto fun i j κ σ hne hσ ↦ by
    have := (F.f i j).deg0 κ σ hne; omega).symm

end GraphHom

variable [IsIsometricSMul H X] [∀ i, Fintype (G i)] [∀ i, Fintype (J i)]

variable {π} in
/-- A uniform family of exact homotopies as a mathlib `Homotopy` of the shifted sums. -/
def GraphHtpy.toHomotopy {F F' : GraphHom π τ A B} (K : GraphHtpy π F F') :
    Homotopy (F.toComplex π) (F'.toComplex π) where
  hom r r' := graphHom π τ (fun i j ↦ (K.h i j).h) K.tendsto r r'
  zero r r' h := graphHom_eq_zero _ fun i j κ σ hσ hκ ↦ by_contra fun hne ↦ h (by
    have := (K.h i j).deg1 κ σ hne; change r + 1 = r'; omega)
  comm r := by
    rw [dNext_eq _ (show (ComplexShape.down ℤ).Rel r (r - 1) by simp),
      prevD_eq _ (show (ComplexShape.down ℤ).Rel (r + 1) r by simp)]
    change graphHom π τ _ F.tendsto r r =
      hom π (fun i ↦ (A.C i).d) A.tendsto_d r (r - 1) ≫ graphHom π τ _ K.tendsto (r - 1) r +
        graphHom π τ _ K.tendsto r (r + 1) ≫ hom π (fun i ↦ (B.C i).d) B.tendsto_d (r + 1) r +
          graphHom π τ _ F'.tendsto r r
    rw [hom_comp_graphHom _ _ _ fun i κ σ hne hσ ↦ by have := (A.C i).d_deg κ σ hne; omega,
      graphHom_comp_hom _ _ _ fun i j κ σ hne hσ ↦ by have := (K.h i j).deg1 κ σ hne; omega,
      graphHom_add, graphHom_add]
    refine graphHom_congr rfl (funext₂ fun i j ↦ ?_) _ _ _ _
    have := (K.h i j).eq
    rw [sub_eq_iff_eq_add] at this
    rw [this]; abel

/-! ### Chain maps and homotopies modulo the exterior `ℬ_{G,Z}(X)` -/

section Exterior

variable (Z : Set X) {u u' h : ∀ i, J i → Matrix (B.C i).X (A.C i).X ℚ}

/-- The image of the complex of a controlled sequence in `ℬ_{G,Z}(X)`. -/
abbrev extComplex (A : ControlledSeq X) : ChainComplex (ExteriorCategory π Z) ℤ :=
  ((extFunctor π Z).mapHomologicalComplex _).obj (A.toComplex π)

/-- The commutator family `d u - u d` (the left sides of (9.5)). -/
def commFamily (u : ∀ i, J i → Matrix (B.C i).X (A.C i).X ℚ) :
    ∀ i, J i → Matrix (B.C i).X (A.C i).X ℚ :=
  fun i j ↦ (B.C i).d * u i j - u i j * (A.C i).d

/-- The residual family `u - u' - (d h + h d)` (the left sides of (9.6)). -/
def htpyFamily (u u' h : ∀ i, J i → Matrix (B.C i).X (A.C i).X ℚ) :
    ∀ i, J i → Matrix (B.C i).X (A.C i).X ℚ :=
  fun i j ↦ u i j - u' i j - ((B.C i).d * h i j + h i j * (A.C i).d)

variable {π Z}

omit [∀ i, Fintype (G i)] [∀ i, Fintype (J i)] in
theorem graphTendsto_commFamily
    (hu : GraphTendsto (fun _ _ ↦ True) (fun i j ↦ π i (τ i j)) u A.label B.label) :
    GraphTendsto (fun _ _ ↦ True) (fun i j ↦ π i (τ i j)) (commFamily u) A.label B.label :=
  (hu.mul_left (B.tendsto_d.on _) (Eventually.of_forall fun _ _ _ _ _ _ ↦ trivial)).sub
    (hu.mul_right (A.tendsto_d.on _) (Eventually.of_forall fun _ _ _ _ _ ↦ trivial))

omit [∀ i, Fintype (G i)] [∀ i, Fintype (J i)] in
theorem graphTendsto_htpyFamily
    (hu : GraphTendsto (fun _ _ ↦ True) (fun i j ↦ π i (τ i j)) u A.label B.label)
    (hu' : GraphTendsto (fun _ _ ↦ True) (fun i j ↦ π i (τ i j)) u' A.label B.label)
    (hh : GraphTendsto (fun _ _ ↦ True) (fun i j ↦ π i (τ i j)) h A.label B.label) :
    GraphTendsto (fun _ _ ↦ True) (fun i j ↦ π i (τ i j)) (htpyFamily u u' h) A.label B.label :=
  (hu.sub hu').sub ((hh.mul_left (B.tendsto_d.on _)
    (Eventually.of_forall fun _ _ _ _ _ _ ↦ trivial)).add
      (hh.mul_right (A.tendsto_d.on _) (Eventually.of_forall fun _ _ _ _ _ ↦ trivial)))

variable (Z) in
/-- **Graph-type chain maps modulo the exterior** (§10): a family `u` of degree `0` and uniform
graph type whose commutators `d u - u d` have exterior witnesses after the sheet shift gives a
chain map `∑_j u_j ⊗ R_{τ_j⁻¹}` of `ℬ_{G,Z}(X)`, e.g. `E` of (10.2) from `A_g`. -/
def graphChainMap (hu : GraphTendsto (fun _ _ ↦ True) (fun i j ↦ π i (τ i j)) u A.label B.label)
    (hdeg : ∀ i j, HasDeg (A.C i) (B.C i) 0 (u i j))
    (hcomm : ∀ r, AsymptoticCategory.InIdeal Z (AsymptoticCategory.functor.map
      (graphHom π τ (commFamily u) (graphTendsto_commFamily hu) r (r - 1)))) :
    A.extComplex π Z ⟶ B.extComplex π Z :=
  chainMapOfMod (extFunctor π Z) (fun r ↦ graphHom π τ u hu r r) fun r r' (hr : r' + 1 = r) ↦ by
    obtain rfl : r' = r - 1 := by omega
    rw [extFunctor_map_eq_iff]
    convert hcomm r using 2
    change graphHom π τ u hu r r ≫ hom π (fun i ↦ (B.C i).d) B.tendsto_d r (r - 1) -
      hom π (fun i ↦ (A.C i).d) A.tendsto_d r (r - 1) ≫ graphHom π τ u hu (r - 1) (r - 1) = _
    rw [graphHom_comp_hom _ _ _ fun i j κ σ hne hσ ↦ by have := hdeg i j κ σ hne; omega,
      hom_comp_graphHom _ _ _ fun i κ σ hne hσ ↦ by have := (A.C i).d_deg κ σ hne; omega,
      graphHom_sub]
    rfl

theorem graphChainMap_f (hu) (hdeg) (hcomm) (r : ℤ) :
    (graphChainMap (A := A) (B := B) Z hu hdeg hcomm).f r =
      (extFunctor π Z).map (graphHom π τ u hu r r) := rfl

/-- An honest graph-type chain map, pushed to `ℬ_{G,Z}(X)`. -/
theorem GraphHom.map_toComplex (F : GraphHom π τ A B) (hcomm) :
    ((extFunctor π Z).mapHomologicalComplex _).map (F.toComplex π) =
      graphChainMap Z F.tendsto (fun i j ↦ (F.f i j).deg0) hcomm := rfl

/-- **Graph-type homotopies modulo the exterior** (§10): if `u - u' - (dh + hd)` has exterior
witnesses after the sheet shift, the shifted sums are homotopic in `ℬ_{G,Z}(X)`, e.g. `E² ≃ E`
from `B̂_{g,h}`. -/
def graphHomotopy (hu hu') (hdeg hdeg') (hcomm hcomm')
    (hh : GraphTendsto (fun _ _ ↦ True) (fun i j ↦ π i (τ i j)) h A.label B.label)
    (hhdeg : ∀ i j, HasDeg (A.C i) (B.C i) 1 (h i j))
    (hres : ∀ r, AsymptoticCategory.InIdeal Z (AsymptoticCategory.functor.map
      (graphHom π τ (htpyFamily u u' h) (graphTendsto_htpyFamily hu hu' hh) r r))) :
    Homotopy (graphChainMap (A := A) (B := B) Z hu hdeg hcomm) (graphChainMap Z hu' hdeg' hcomm') :=
  homotopyOfMod _ _ _ (fun r r' ↦ graphHom π τ h hh r r')
    (fun r r' hr ↦ graphHom_eq_zero _ fun i j κ σ hσ hκ ↦ by_contra fun hne ↦ hr (by
      have := hhdeg i j κ σ hne; change r + 1 = r'; omega))
    fun r ↦ by
      rw [dNext_eq _ (show (ComplexShape.down ℤ).Rel r (r - 1) by simp),
        prevD_eq _ (show (ComplexShape.down ℤ).Rel (r + 1) r by simp), extFunctor_map_eq_iff]
      convert hres r using 2
      change graphHom π τ u hu r r - (hom π (fun i ↦ (A.C i).d) A.tendsto_d r (r - 1) ≫
        graphHom π τ h hh (r - 1) r + graphHom π τ h hh r (r + 1) ≫
          hom π (fun i ↦ (B.C i).d) B.tendsto_d (r + 1) r + graphHom π τ u' hu' r r) = _
      rw [hom_comp_graphHom _ _ _ fun i κ σ hne hσ ↦ by have := (A.C i).d_deg κ σ hne; omega,
        graphHom_comp_hom _ _ _ fun i j κ σ hne hσ ↦ by have := hhdeg i j κ σ hne; omega,
        graphHom_add, graphHom_add, graphHom_sub]
      refine graphHom_congr rfl (funext₂ fun i j ↦ ?_) _ _ _ _
      simp only [htpyFamily]; abel

/-- **Exterior witnesses**: a family whose nonzero entries have endpoints approaching an invariant
`Z` uniformly lies in `I_Z` after the sheet shift, however many terms it has. -/
theorem inIdeal_graphHom (hZ : ∀ h : H, h • Z = Z) (hu) {e : ℕ → ℝ≥0∞}
    (he : Tendsto e atTop (𝓝 0)) (hend : ∀ i j κ σ, u i j κ σ ≠ 0 →
      Metric.infEDist (B.label i κ) Z ≤ e i ∧ Metric.infEDist (A.label i σ) Z ≤ e i)
    (r r' : ℤ) :
    AsymptoticCategory.InIdeal Z (AsymptoticCategory.functor.map (graphHom π τ u hu r r')) :=
  inIdeal_graphSum hZ _ he fun i j _ _ hne ↦ hend i j _ _ hne

theorem extFunctor_map_graphHom_eq_zero (hZ : ∀ h : H, h • Z = Z) (hu) {e : ℕ → ℝ≥0∞}
    (he : Tendsto e atTop (𝓝 0)) (hend : ∀ i j κ σ, u i j κ σ ≠ 0 →
      Metric.infEDist (B.label i κ) Z ≤ e i ∧ Metric.infEDist (A.label i σ) Z ≤ e i)
    (r r' : ℤ) : (extFunctor π Z).map (graphHom π τ u hu r r') = 0 :=
  (extFunctor_map_eq_zero_iff _).mpr (inIdeal_graphHom hZ hu he hend r r')

end Exterior

end Families

end ControlledSeq

/-! ### Retained cells: the based section and projection of (9.1) -/

section Near

variable {α : Type*} [DecidableEq α] {P : α → Prop}

variable (P) in
/-- The based section `σ : C/F → C` of the retained cells `P` (9.1). -/
def nearIncl : Matrix α {a // P a} ℚ := Matrix.of fun ρ σ ↦ if σ.1 = ρ then 1 else 0

variable (P) in
/-- The based projection `π : C → C/F` onto the retained cells `P` (9.1). -/
def nearProj : Matrix {a // P a} α ℚ := Matrix.of fun σ ρ ↦ if σ.1 = ρ then 1 else 0

theorem nearIncl_ne_zero {ρ : α} {σ : {a // P a}} (h : nearIncl P ρ σ ≠ 0) : σ.1 = ρ := by
  by_contra h'; simp [nearIncl, h'] at h

theorem nearProj_ne_zero {ρ : α} {σ : {a // P a}} (h : nearProj P σ ρ ≠ 0) : σ.1 = ρ := by
  by_contra h'; simp [nearProj, h'] at h

theorem nearProj_mul [Fintype α] {β : Type*} (u : Matrix α β ℚ) :
    nearProj P * u = u.submatrix Subtype.val id := by
  ext σ b; simp [nearProj, Matrix.mul_apply]

theorem mul_nearIncl [Fintype α] {β : Type*} (u : Matrix β α ℚ) :
    u * nearIncl P = u.submatrix id Subtype.val := by
  ext b σ; simp [nearIncl, Matrix.mul_apply]

/-- `π u σ` is the restriction of `u` to the retained cells. -/
theorem nearProj_mul_mul_nearIncl [Fintype α] {β : Type*} [DecidableEq β] [Fintype β]
    {Q : β → Prop} (u : Matrix α β ℚ) :
    nearProj P * u * nearIncl Q = u.submatrix Subtype.val Subtype.val := by
  rw [nearProj_mul, mul_nearIncl]; rfl

/-- `πσ = 1`. -/
theorem nearProj_mul_nearIncl [Fintype α] : nearProj P * nearIncl P = 1 := by
  rw [nearProj_mul]
  ext σ σ'
  simp [nearIncl, Matrix.one_apply, Subtype.ext_iff, eq_comm]

theorem nearIncl_mul_nearProj_apply [DecidablePred P] [Fintype {a // P a}] (ρ ρ' : α) :
    (nearIncl P * nearProj P) ρ ρ' = if P ρ ∧ ρ = ρ' then 1 else 0 := by
  rw [Matrix.mul_apply]
  by_cases hρ : P ρ
  · rw [Finset.sum_eq_single ⟨ρ, hρ⟩ (fun σ _ hσ ↦ ?_) (by simp)]
    · by_cases h : ρ = ρ'
      · subst h; simp [nearIncl, nearProj, hρ]
      · simp [nearIncl, nearProj, h]
    · have : σ.1 ≠ ρ := fun h ↦ hσ (Subtype.ext h)
      simp [nearIncl, this]
  · rw [Finset.sum_eq_zero fun σ _ ↦ ?_]
    · simp [hρ]
    · have : σ.1 ≠ ρ := fun h ↦ hρ (h ▸ σ.2)
      simp [nearIncl, this]

/-- `P = 1 - σπ` is the diagonal far projection of Lemma 9.1. -/
theorem one_sub_nearIncl_mul_nearProj [Fintype α] (far : α → Prop) [DecidablePred far] :
    1 - nearIncl (fun a ↦ ¬far a) * nearProj (fun a ↦ ¬far a) = farProj far := by
  ext ρ ρ'
  rw [Matrix.sub_apply, nearIncl_mul_nearProj_apply]
  by_cases h : ρ = ρ'
  · subst h; by_cases hf : far ρ <;> simp [farProj, hf]
  · simp [farProj, h]

variable {Y : Type*} [PseudoEMetricSpace Y]

theorem prop_nearIncl (ℓ : α → Y) : prop (nearIncl P) (fun σ ↦ ℓ σ.1) ℓ = 0 :=
  le_antisymm (prop_le_iff.mpr fun ρ σ h ↦ by obtain rfl := nearIncl_ne_zero h; simp) bot_le

theorem prop_nearProj (ℓ : α → Y) : prop (nearProj P) ℓ (fun σ ↦ ℓ σ.1) = 0 :=
  le_antisymm (prop_le_iff.mpr fun σ ρ h ↦ by obtain rfl := nearProj_ne_zero h; simp) bot_le

theorem prop_farProj [Fintype α] (far : α → Prop) (ℓ : α → Y) : prop (farProj far) ℓ ℓ = 0 := by
  rw [farProj]; convert prop_diagonal _ ℓ

end Near

/-- The restriction `π u σ` of a matrix to the retained cells (9.3). -/
abbrev nearMat {α β : Type*} (P : α → Prop) (Q : β → Prop) (u : Matrix α β ℚ) :
    Matrix {a // P a} {b // Q b} ℚ :=
  u.submatrix Subtype.val Subtype.val

/-! ### The compression identities (9.4)–(9.6) for based matrices -/

section CompressMat

variable {C C' C'' : BasedComplex} {far : C.X → Prop} {far' : C'.X → Prop}
  {far'' : C''.X → Prop} [DecidablePred far] [DecidablePred far'] [DecidablePred far'']

/-- `π d P = 0` (l.719): the far cells form a subcomplex. -/
theorem nearProj_mul_d_mul_farProj (hfar : C.IsSub far) :
    nearProj (fun σ ↦ ¬far σ) * C.d * farProj far = 0 := by
  ext σ ρ
  simp only [nearProj_mul, farProj, mul_diagonal, submatrix_apply, id, Matrix.zero_apply]
  by_cases hρ : far ρ
  · rw [ite_eq_left hρ, mul_one]
    by_contra h
    exact σ.2 (hfar σ.1 ρ h hρ)
  · rw [ite_eq_right hρ, mul_zero]

theorem nearMat_d_mul_farProj_mul (hfar : C.IsSub far) {β : Type*} [DecidableEq β] [Fintype β]
    {Q : β → Prop} (u : Matrix C.X β ℚ) :
    nearMat (fun σ ↦ ¬far σ) Q (C.d * (farProj far * u)) = 0 := by
  rw [nearMat, ← nearProj_mul_mul_nearIncl, ← Matrix.mul_assoc, ← Matrix.mul_assoc,
    nearProj_mul_d_mul_farProj hfar, Matrix.zero_mul, Matrix.zero_mul]

omit [DecidablePred far] [DecidablePred far''] in
/-- **(9.4)**: `(v u)^ = v̂ û + π v P u σ`. -/
theorem nearMat_mul (u : Matrix C'.X C.X ℚ) (v : Matrix C''.X C'.X ℚ) :
    nearMat (fun σ ↦ ¬far'' σ) (fun σ ↦ ¬far σ) (v * u) =
      nearMat (fun σ ↦ ¬far'' σ) (fun σ ↦ ¬far' σ) v *
          nearMat (fun σ ↦ ¬far' σ) (fun σ ↦ ¬far σ) u +
        nearMat (fun σ ↦ ¬far'' σ) (fun σ ↦ ¬far σ) (v * (farProj far' * u)) := by
  have h := one_sub_nearIncl_mul_nearProj far'
  simp only [nearMat, ← nearProj_mul_mul_nearIncl (P := fun σ ↦ ¬far'' σ)
    (Q := fun σ ↦ ¬far σ), ← nearProj_mul_mul_nearIncl (P := fun σ ↦ ¬far'' σ)
    (Q := fun σ ↦ ¬far' σ), ← nearProj_mul_mul_nearIncl (P := fun σ ↦ ¬far' σ)
    (Q := fun σ ↦ ¬far σ), ← h]
  simp only [Matrix.mul_assoc, Matrix.sub_mul, Matrix.mul_sub, Matrix.one_mul]
  abel

/-- **(9.5)**: for a chain map `a`, `d̂ â - â d̂ = π a P d σ`. -/
theorem nearMat_comm (hfar' : C'.IsSub far') (a : Hom C C') :
    nearMat (fun σ ↦ ¬far' σ) (fun σ ↦ ¬far' σ) C'.d *
          nearMat (fun σ ↦ ¬far' σ) (fun σ ↦ ¬far σ) a.f -
        nearMat (fun σ ↦ ¬far' σ) (fun σ ↦ ¬far σ) a.f *
          nearMat (fun σ ↦ ¬far σ) (fun σ ↦ ¬far σ) C.d =
      nearMat (fun σ ↦ ¬far' σ) (fun σ ↦ ¬far σ) (a.f * (farProj far * C.d)) := by
  have h₁ := nearMat_mul (far := far) (far' := far') (far'' := far') a.f C'.d
  have h₂ := nearMat_mul (far := far) (far' := far) (far'' := far') C.d a.f
  rw [nearMat_d_mul_farProj_mul hfar', add_zero, a.comm] at h₁
  rw [← h₁, h₂]
  abel

/-- **(9.6)**, homotopy part: from `f - g = d H + H d`, `f̂ - ĝ - (d̂ Ĥ + Ĥ d̂) = π H P d σ`. -/
theorem nearMat_htpy (hfar' : C'.IsSub far') {f g : Hom C C'} (H : Htpy f g) :
    nearMat (fun σ ↦ ¬far' σ) (fun σ ↦ ¬far σ) f.f -
        nearMat (fun σ ↦ ¬far' σ) (fun σ ↦ ¬far σ) g.f -
        (nearMat (fun σ ↦ ¬far' σ) (fun σ ↦ ¬far' σ) C'.d *
            nearMat (fun σ ↦ ¬far' σ) (fun σ ↦ ¬far σ) H.h +
          nearMat (fun σ ↦ ¬far' σ) (fun σ ↦ ¬far σ) H.h *
            nearMat (fun σ ↦ ¬far σ) (fun σ ↦ ¬far σ) C.d) =
      nearMat (fun σ ↦ ¬far' σ) (fun σ ↦ ¬far σ) (H.h * (farProj far * C.d)) := by
  have h₁ := nearMat_mul (far := far) (far' := far') (far'' := far') H.h C'.d
  have h₂ := nearMat_mul (far := far) (far' := far) (far'' := far') C.d H.h
  rw [nearMat_d_mul_farProj_mul hfar', add_zero] at h₁
  have hH : f.f - g.f = C'.d * H.h + H.h * C.d := H.eq
  rw [← h₁, ← sub_eq_zero]
  have : nearMat (fun σ ↦ ¬far' σ) (fun σ ↦ ¬far σ) f.f -
      nearMat (fun σ ↦ ¬far' σ) (fun σ ↦ ¬far σ) g.f =
      nearMat (fun σ ↦ ¬far' σ) (fun σ ↦ ¬far σ) (C'.d * H.h) +
        nearMat (fun σ ↦ ¬far' σ) (fun σ ↦ ¬far σ) (H.h * C.d) :=
    congrArg (nearMat (fun σ ↦ ¬far' σ) (fun σ ↦ ¬far σ)) hH
  rw [this, h₂]
  abel

end CompressMat

/-! ### Carrier-defined far subcomplexes (l.710) -/

namespace Geometry

variable {C : BasedComplex} {E : Type*} (g : Geometry C E) (K : Set E)

/-- The far cells of l.710: closed carriers missing `K`, e.g. `K = f⁻¹(B̄(y,t))`.  Unlike a
threshold on labels, this is a subcomplex (`isSub_carrierFar`). -/
def carrierFar (σ : C.X) : Prop := Disjoint (g.carrier σ) K

theorem isSub_carrierFar : C.IsSub (g.carrierFar K) :=
  fun σ τ h hτ ↦ hτ.mono_left (g.face_sub σ τ h)

variable {g K}

theorem center_notMem_of_carrierFar {σ : C.X} (h : g.carrierFar K σ) : g.center σ ∉ K :=
  Set.disjoint_left.mp h (g.center_mem σ)

variable {Y : Type*} [PseudoMetricSpace Y] {lab : E → Y} {y : Y} {t : ℝ}

/-- Far cells are labelled beyond `t` (the hypothesis on `far` in Lemma 9.1). -/
theorem lt_dist_of_carrierFar (hK : lab ⁻¹' Metric.closedBall y t ⊆ K) {σ : C.X}
    (h : g.carrierFar K σ) : t < dist (lab (g.center σ)) y :=
  lt_of_not_ge fun h' ↦ center_notMem_of_carrierFar h (hK h')

/-- Retained cells are labelled within `t + κ` if the label oscillates by at most `κ` on their
carriers (the bound `t + κ_i` of §9, l.721). -/
theorem dist_le_of_not_carrierFar (hK : K ⊆ lab ⁻¹' Metric.closedBall y t) {σ : C.X} {κ : ℝ}
    (hosc : ∀ x ∈ g.carrier σ, dist (lab (g.center σ)) (lab x) ≤ κ) (h : ¬g.carrierFar K σ) :
    dist (lab (g.center σ)) y ≤ t + κ := by
  obtain ⟨x, hx, hxK⟩ := Set.not_disjoint_iff.mp h
  calc dist (lab (g.center σ)) y ≤ dist (lab (g.center σ)) (lab x) + dist (lab x) y :=
        dist_triangle _ _ _
    _ ≤ κ + t := add_le_add (hosc x hx) (hK hxK)
    _ = t + κ := add_comm _ _

end Geometry

namespace ControlledSeq

variable {X : Type*} [PseudoEMetricSpace X]

/-! ### Compression `C_i = D_i/F_i` of a controlled sequence -/

/-- **Compression** `C_i = D_i/F_i` of (9.1) by far subcomplexes `F_i`, labelled on the retained
cells.  The differential need only be controlled on buffers that eventually contain the
retained cells (§9, l.721), as for the `(ρ̃, f)`-labels of `D_i`. -/
def quotOfBuffer (D : ℕ → BasedComplex) (label : ∀ i, (D i).X → X) (buf : ∀ i, (D i).X → Prop)
    (far : ∀ i, (D i).X → Prop) [∀ i, DecidablePred (far i)] (hfar : ∀ i, (D i).IsSub (far i))
    (hd : PropTendstoOn buf (fun i ↦ (D i).d) label label)
    (hnear : ∀ᶠ i in atTop, ∀ σ, ¬far i σ → buf i σ) : ControlledSeq X where
  C i := (D i).restrict (fun σ ↦ ¬far i σ) (hfar i).isLocallyClosed_compl
  label i σ := label i σ.1
  tendsto_d := hd.restrict (fun _ ↦ Subtype.val) (fun _ ↦ Subtype.val)
    (hnear.mono fun _ h σ ↦ h σ.1 σ.2)

/-- The compression of an honest controlled sequence. -/
def quot (D : ControlledSeq X) (far : ∀ i, (D.C i).X → Prop) [∀ i, DecidablePred (far i)]
    (hfar : ∀ i, (D.C i).IsSub (far i)) : ControlledSeq X :=
  quotOfBuffer D.C D.label (fun _ _ ↦ True) far hfar (D.tendsto_d.on _)
    (Eventually.of_forall fun _ _ _ ↦ trivial)

/-- The same complexes with new labels. -/
def relabel {Y : Type*} [PseudoEMetricSpace Y] (A : ControlledSeq X) (ℓ : ∀ i, (A.C i).X → Y)
    (h : PropTendsto (fun i ↦ (A.C i).d) ℓ ℓ) : ControlledSeq Y :=
  ⟨A.C, ℓ, h⟩

/-- The buffered compression is the honest one, relabelled: identities of compressed matrices
proved in the `f`-labels transfer to the `(ρ̃, f)`-labels (`graphHom_relabel`). -/
theorem quotOfBuffer_eq_relabel (D : ControlledSeq X) {Y : Type*} [PseudoEMetricSpace Y]
    (ℓ : ∀ i, (D.C i).X → Y) (buf : ∀ i, (D.C i).X → Prop) (far : ∀ i, (D.C i).X → Prop)
    [∀ i, DecidablePred (far i)] (hfar : ∀ i, (D.C i).IsSub (far i)) (hd) (hnear) :
    quotOfBuffer D.C ℓ buf far hfar hd hnear =
      (D.quot far hfar).relabel (fun i σ ↦ ℓ i σ.1)
        (quotOfBuffer D.C ℓ buf far hfar hd hnear).tendsto_d :=
  rfl

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] {π : ∀ i, G i →* H}
  [MulAction H X] {J J' : ℕ → Type*} {τ : ∀ i, J i → G i}

/-- **Buffered graph type becomes honest after compression** (§9, l.721): on the retained
cells, eventually inside the buffers, the compressed matrices `π u σ` have graph type. -/
theorem _root_.HSFormal.GraphTendsto.quotOfBuffer {D D' : ℕ → BasedComplex} {ℓ : ∀ i, (D i).X → X}
    {ℓ' : ∀ i, (D' i).X → X} {buf : ∀ i, (D i).X → Prop} {buf' : ∀ i, (D' i).X → Prop}
    {far : ∀ i, (D i).X → Prop} {far' : ∀ i, (D' i).X → Prop} [∀ i, DecidablePred (far i)]
    [∀ i, DecidablePred (far' i)] {hfar : ∀ i, (D i).IsSub (far i)}
    {hfar' : ∀ i, (D' i).IsSub (far' i)} {hd hnear hd' hnear'} {θ : ∀ i, J i → H}
    {u : ∀ i, J i → Matrix (D' i).X (D i).X ℚ} (hu : GraphTendsto buf θ u ℓ ℓ') :
    GraphTendsto (fun _ _ ↦ True) θ (fun i j ↦ (u i j).submatrix Subtype.val Subtype.val)
      (quotOfBuffer D ℓ buf far hfar hd hnear).label
      (quotOfBuffer D' ℓ' buf' far' hfar' hd' hnear').label :=
  hu.restrict _ _ (hnear.mono fun _ h σ ↦ h σ.1 σ.2)

section QuotFamilies

variable {D D' D'' : ℕ → BasedComplex} {ℓ : ∀ i, (D i).X → X} {ℓ' : ∀ i, (D' i).X → X}
  {ℓ'' : ∀ i, (D'' i).X → X} {buf : ∀ i, (D i).X → Prop} {buf' : ∀ i, (D' i).X → Prop}
  {buf'' : ∀ i, (D'' i).X → Prop} {far : ∀ i, (D i).X → Prop} {far' : ∀ i, (D' i).X → Prop}
  {far'' : ∀ i, (D'' i).X → Prop} [∀ i, DecidablePred (far i)] [∀ i, DecidablePred (far' i)]
  [∀ i, DecidablePred (far'' i)] {hfar : ∀ i, (D i).IsSub (far i)}
  {hfar' : ∀ i, (D' i).IsSub (far' i)} {hfar'' : ∀ i, (D'' i).IsSub (far'' i)}
  {hd hnear hd' hnear' hd'' hnear''}

/-- **(9.5) for compressed families**: the commutators of `Â = π a σ` with `d̂` are the words
`π a P d σ`, which factor through the reachable band (Lemma 9.1). -/
theorem commFamily_quotOfBuffer (a : ∀ i, J i → BasedComplex.Hom (D i) (D' i)) :
    commFamily (A := quotOfBuffer D ℓ buf far hfar hd hnear)
        (B := quotOfBuffer D' ℓ' buf' far' hfar' hd' hnear')
        (fun i j ↦ nearMat (fun σ ↦ ¬far' i σ) (fun σ ↦ ¬far i σ) (a i j).f) =
      fun i j ↦ nearMat (fun σ ↦ ¬far' i σ) (fun σ ↦ ¬far i σ)
        ((a i j).f * (farProj (far i) * (D i).d)) :=
  funext₂ fun i j ↦ nearMat_comm (hfar' i) (a i j)

/-- **(9.6) for compressed families**: from `a'a - b = dB + Bd` (8.5),
`Â'Â - B̂ - (d̂B̂ + B̂d̂) = π B P d σ - π a' P a σ`. -/
theorem htpyFamily_quotOfBuffer (a : ∀ i, J i → BasedComplex.Hom (D i) (D' i))
    (a' : ∀ i, J i → BasedComplex.Hom (D' i) (D'' i))
    (b : ∀ i, J i → BasedComplex.Hom (D i) (D'' i))
    (B : ∀ i j, BasedComplex.Htpy ((a' i j).comp (a i j)) (b i j)) :
    htpyFamily (A := quotOfBuffer D ℓ buf far hfar hd hnear)
        (B := quotOfBuffer D'' ℓ'' buf'' far'' hfar'' hd'' hnear'')
        (fun i j ↦ nearMat (fun σ ↦ ¬far'' i σ) (fun σ ↦ ¬far' i σ) (a' i j).f *
          nearMat (fun σ ↦ ¬far' i σ) (fun σ ↦ ¬far i σ) (a i j).f)
        (fun i j ↦ nearMat (fun σ ↦ ¬far'' i σ) (fun σ ↦ ¬far i σ) (b i j).f)
        (fun i j ↦ nearMat (fun σ ↦ ¬far'' i σ) (fun σ ↦ ¬far i σ) (B i j).h) =
      fun i j ↦ nearMat (fun σ ↦ ¬far'' i σ) (fun σ ↦ ¬far i σ)
          ((B i j).h * (farProj (far i) * (D i).d)) -
        nearMat (fun σ ↦ ¬far'' i σ) (fun σ ↦ ¬far i σ)
          ((a' i j).f * (farProj (far' i) * (a i j).f)) :=
  funext₂ fun i j ↦ by
    have h := nearMat_htpy (far := far i) (hfar'' i) (B i j)
    have hm := nearMat_mul (far := far i) (far' := far' i) (far'' := far'' i) (a i j).f (a' i j).f
    rw [Hom.comp_f] at h
    rw [hm] at h
    rw [← h]
    simp only [htpyFamily]
    abel

end QuotFamilies

variable [IsIsometricSMul H X] [∀ i, Fintype (G i)] [∀ i, Fintype (J i)]

/-- **Transfer between labellings**: shifted families are label-independent matrices, so an
identity proved over one labelling of the complexes holds over any other. -/
theorem graphHom_relabel {A B : ControlledSeq X} {Y : Type*} [PseudoEMetricSpace Y]
    [MulAction H Y] [IsIsometricSMul H Y] {ℓA : ∀ i, (A.C i).X → Y} {ℓB : ∀ i, (B.C i).X → Y}
    {hA hB}
    {J₁ J₂ : ℕ → Type*} [∀ i, Fintype (J₁ i)] [∀ i, Fintype (J₂ i)] {τ₁ : ∀ i, J₁ i → G i}
    {τ₂ : ∀ i, J₂ i → G i} {u : ∀ i, J₁ i → Matrix (B.C i).X (A.C i).X ℚ}
    {v : ∀ i, J₂ i → Matrix (B.C i).X (A.C i).X ℚ} {hu hv hu' hv'} {r r' : ℤ}
    (h : graphHom π τ₁ u hu r r' = graphHom π τ₂ v hv r r') :
    graphHom π (A := A.relabel ℓA hA) (B := B.relabel ℓB hB) τ₁ u hu' r r' =
      graphHom π (A := A.relabel ℓA hA) (B := B.relabel ℓB hB) τ₂ v hv' r r' :=
  hom_ext fun i ↦ by
    have := congrArg (fun φ ↦ φ.1 i) h
    simp only [graphHom_val] at this ⊢
    exact this

/-! ### The near part in `𝒜_G(X)` -/

section NearPart

variable (π) (D : ControlledSeq X) (far : ∀ i, (D.C i).X → Prop) [∀ i, DecidablePred (far i)]
  (hfar : ∀ i, (D.C i).IsSub (far i))

/-- The quotient chain map `π : D → D/F`, controlled since `F` is a subcomplex. -/
def toQuot : Hom D (D.quot far hfar) :=
  ⟨fun i ↦ projHom (hfar i), tendsto_zero_of_forall_eq_zero fun _ ↦ prop_nearProj _⟩

theorem tendsto_nearIncl :
    PropTendsto (C := (D.quot far hfar).C) (D := D.C) (fun i ↦ nearIncl fun σ ↦ ¬far i σ)
      (D.quot far hfar).label D.label :=
  tendsto_zero_of_forall_eq_zero fun _ ↦ prop_nearIncl _

/-- **The near part** `(σ, π)` of `D` in `𝒜_G(X)`: degreewise retracts onto the retained
cells of the far subcomplexes `F_i` (9.1). -/
def nearPart : Compression.NearPart (fun r ↦ (D.quot far hfar).obj π r) (D.toComplex π) :=
  fun r ↦
    { i := hom π (A := D.quot far hfar) (B := D) (fun i ↦ nearIncl fun σ ↦ ¬far i σ)
        (tendsto_nearIncl D far hfar) r r
      r := ((D.toQuot far hfar).toComplex π).f r
      retract := by
        erw [Hom.toComplex_f, hom_comp _ _ _ _ fun i κ σ h hσ ↦ by
          rw [← nearIncl_ne_zero h]; exact hσ]
        exact (hom_congr (funext fun _ ↦ nearProj_mul_nearIncl) _ _ _ _).trans hom_one }

theorem nearPart_i (r : ℤ) :
    (nearPart π D far hfar r).i = hom π (A := D.quot far hfar) (B := D)
      (fun i ↦ nearIncl fun σ ↦ ¬far i σ) (tendsto_nearIncl D far hfar) r r := rfl

theorem nearPart_r (r : ℤ) :
    (nearPart π D far hfar r).r = hom π (A := D) (B := D.quot far hfar)
      (fun i ↦ nearProj fun σ ↦ ¬far i σ) (D.toQuot far hfar).tendsto r r := rfl

/-- `πdP = 0` (l.719): the far part is a subcomplex. -/
theorem farClosed_nearPart : Compression.FarClosed (nearPart π D far hfar) :=
  Compression.farClosed_of_hom (C := (D.quot far hfar).toComplex π) _
    ((D.toQuot far hfar).toComplex π) fun _ ↦ rfl

/-- The compressed complex `(C, d̂)` of Compression is the complex of the compression. -/
theorem compressed_nearPart :
    Compression.compressed (nearPart π D far hfar) (.inl (farClosed_nearPart π D far hfar)) =
      (D.quot far hfar).toComplex π :=
  HomologicalComplex.ext rfl fun r r' _ ↦
    (Category.comp_id _).trans ((Compression.hatD_eq_of_hom (C := (D.quot far hfar).toComplex π)
      (nearPart π D far hfar) ((D.toQuot far hfar).toComplex π) (fun _ ↦ rfl) r r').trans
        (Category.id_comp _).symm)

theorem quotientMap_nearPart_f (r : ℤ) :
    (Compression.quotientMap (nearPart π D far hfar) (farClosed_nearPart π D far hfar)).f r =
      ((D.toQuot far hfar).toComplex π).f r := rfl

theorem hom_sub {A B : ControlledSeq X} (u v : ∀ i, Matrix (B.C i).X (A.C i).X ℚ) (hu hv)
    (r r' : ℤ) : hom π u hu r r' - hom π v hv r r' = hom π (fun i ↦ u i - v i) (hu.sub hv) r r' :=
  hom_ext fun i ↦ by simp only [sub_val, hom_val, ← sheet_sub]; rfl

omit [∀ i, DecidablePred (far i)] in
theorem tendsto_farProj : PropTendsto (fun i ↦ farProj (far i)) D.label D.label :=
  tendsto_zero_of_forall_eq_zero fun _ ↦ prop_farProj _ _

/-- The far projection `P = 1 - σπ` is the diagonal projection onto the far cells. -/
theorem far_nearPart (r : ℤ) :
    Compression.far (nearPart π D far hfar r) =
      hom π (fun i ↦ farProj (far i)) (tendsto_farProj D far) r r := by
  rw [Compression.far, nearPart_i, nearPart_r]
  erw [hom_comp _ _ _ _ fun i κ σ h hσ ↦ by
    obtain rfl := nearProj_ne_zero h; exact hσ]
  refine (congrArg (· - _) (hom_one (A := D) (π := π) (r := r)).symm).trans ?_
  rw [hom_sub]
  exact hom_congr (funext fun _ ↦ one_sub_nearIncl_mul_nearProj _) _ _ _ _

section Compress

variable {D D' D'' : ControlledSeq X} {far : ∀ i, (D.C i).X → Prop}
  {far' : ∀ i, (D'.C i).X → Prop} {far'' : ∀ i, (D''.C i).X → Prop} [∀ i, DecidablePred (far i)]
  [∀ i, DecidablePred (far' i)] [∀ i, DecidablePred (far'' i)] {hfar : ∀ i, (D.C i).IsSub (far i)}
  {hfar' : ∀ i, (D'.C i).IsSub (far' i)} {hfar'' : ∀ i, (D''.C i).IsSub (far'' i)}
  [∀ i, Fintype (J' i)] {τ' : ∀ i, J' i → G i}

/-- **Compression of shifted families** (9.3): `π (∑_j u_j ⊗ R_{τ_j⁻¹}) σ` is the shifted sum of
the restrictions `π u_j σ` to the retained cells. -/
theorem compress_graphHom (u : ∀ i, J i → Matrix (D'.C i).X (D.C i).X ℚ) (hu) {r r' : ℤ}
    (hdeg : ∀ i j κ σ, u i j κ σ ≠ 0 → (D.C i).deg σ = r → (D'.C i).deg κ = r') :
    Compression.compress (nearPart π D far hfar r) (nearPart π D' far' hfar' r')
        (graphHom π τ u hu r r') =
      graphHom π (A := D.quot far hfar) (B := D'.quot far' hfar') τ
        (fun i j ↦ (u i j).submatrix Subtype.val Subtype.val)
        (hu.restrict _ _ (Eventually.of_forall fun _ _ ↦ trivial)) r r' := by
  rw [Compression.compress, nearPart_i, nearPart_r]
  erw [graphHom_comp_hom _ _ _ hdeg,
    hom_comp_graphHom _ _ _ fun i κ σ h hσ ↦ by obtain rfl := nearIncl_ne_zero h; exact hσ]
  exact graphHom_congr rfl (funext₂ fun _ _ ↦ nearProj_mul_mul_nearIncl _) _ _ _ _

theorem farProj_ne_zero {α : Type*} [Fintype α] {far : α → Prop} {κ σ : α}
    (h : farProj far κ σ ≠ 0) : κ = σ := by
  by_contra h'; exact h (by simp [farProj, h'])

/-- **Residual words through the far projection** (Lemma 9.1): the word `σ u P v π` of
Compression's formulas is the shifted sum of the restricted matrices `π v P u σ`, over all pairs
of sheets, with types `τ' τ`. -/
theorem nearPart_word (u : ∀ i, J i → Matrix (D'.C i).X (D.C i).X ℚ)
    (v : ∀ i, J' i → Matrix (D''.C i).X (D'.C i).X ℚ) (hu hv) {r r' r'' : ℤ}
    (hdu : ∀ i j κ σ, u i j κ σ ≠ 0 → (D.C i).deg σ = r → (D'.C i).deg κ = r')
    (hdv : ∀ i j κ σ, v i j κ σ ≠ 0 → (D'.C i).deg σ = r' → (D''.C i).deg κ = r'') :
    (nearPart π D far hfar r).i ≫ graphHom π τ u hu r r' ≫
        Compression.far (nearPart π D' far' hfar' r') ≫ graphHom π τ' v hv r' r'' ≫
          (nearPart π D'' far'' hfar'' r'').r =
      graphHom π (A := D.quot far hfar) (B := D''.quot far'' hfar'') (J := fun i ↦ J i × J' i)
        (fun i p ↦ τ' i p.2 * τ i p.1)
        (fun i p ↦ (v i p.2 * (farProj (far' i) * u i p.1)).submatrix Subtype.val Subtype.val)
        (by simp only [map_mul]
            exact ((hu.mul_left ((tendsto_farProj D' far').on fun _ _ ↦ True)
          (Eventually.of_forall fun _ _ _ _ _ _ ↦ trivial)).prodMul hv
            (Eventually.of_forall fun _ _ _ _ _ _ ↦ trivial)).restrict
              (fun _ ↦ Subtype.val) (fun _ ↦ Subtype.val)
                (Eventually.of_forall fun _ _ ↦ trivial)) r r'' := by
  rw [far_nearPart, nearPart_i, nearPart_r]
  erw [graphHom_comp_hom _ _ _ hdv,
    hom_comp_graphHom _ _ _ fun i κ σ h hσ ↦ by rw [farProj_ne_zero h]; exact hσ,
    graphHom_comp _ _ hdu,
    hom_comp_graphHom _ _ _ fun i κ σ h hσ ↦ by obtain rfl := nearIncl_ne_zero h; exact hσ]
  refine graphHom_congr rfl (funext₂ fun i p ↦ ?_) _ _ _ _
  erw [← nearProj_mul_mul_nearIncl (P := fun σ ↦ ¬far'' i σ) (Q := fun σ ↦ ¬far i σ)]
  simp only [Matrix.mul_assoc]
  repeat erw [Matrix.mul_assoc]

/-- `nearPart_word` with a first factor of type `1`, e.g. `π a P d σ` of (9.5). -/
theorem nearPart_word_hom (u : ∀ i, Matrix (D'.C i).X (D.C i).X ℚ) (hu : PropTendsto u _ _)
    (v : ∀ i, J' i → Matrix (D''.C i).X (D'.C i).X ℚ) (hv) {r r' r'' : ℤ}
    (hdu : ∀ i κ σ, u i κ σ ≠ 0 → (D.C i).deg σ = r → (D'.C i).deg κ = r')
    (hdv : ∀ i j κ σ, v i j κ σ ≠ 0 → (D'.C i).deg σ = r' → (D''.C i).deg κ = r'') :
    (nearPart π D far hfar r).i ≫ hom π u hu r r' ≫
        Compression.far (nearPart π D' far' hfar' r') ≫ graphHom π τ' v hv r' r'' ≫
          (nearPart π D'' far'' hfar'' r'').r =
      graphHom π (A := D.quot far hfar) (B := D''.quot far'' hfar'') τ'
        (fun i j ↦ (v i j * (farProj (far' i) * u i)).submatrix Subtype.val Subtype.val)
        ((hv.mul_right (((tendsto_farProj D' far').mul hu).on fun _ _ ↦ True)
          (Eventually.of_forall fun _ _ _ _ _ ↦ trivial)).restrict
            (fun _ ↦ Subtype.val) (fun _ ↦ Subtype.val) (Eventually.of_forall fun _ _ ↦ trivial))
        r r'' := by
  rw [far_nearPart, nearPart_i, nearPart_r]
  erw [graphHom_comp_hom _ _ _ hdv,
    hom_comp_graphHom _ _ _ fun i κ σ h hσ ↦ by rw [farProj_ne_zero h]; exact hσ,
    hom_comp_graphHom _ _ _ hdu,
    hom_comp_graphHom _ _ _ fun i κ σ h hσ ↦ by obtain rfl := nearIncl_ne_zero h; exact hσ]
  refine graphHom_congr rfl (funext₂ fun i j ↦ ?_) _ _ _ _
  erw [← nearProj_mul_mul_nearIncl (P := fun σ ↦ ¬far'' i σ) (Q := fun σ ↦ ¬far i σ)]
  simp only [Matrix.mul_assoc]
  repeat erw [Matrix.mul_assoc]

end Compress

end NearPart

/-! ### Free sheets (l.849) -/

section FreeSheet

variable {A B : ControlledSeq X}

variable (π) in
/-- The free-sheet functor copies the one-sheet matrices of a controlled sequence. -/
theorem freeSheet_map_hom (u : ∀ i, Matrix (B.C i).X (A.C i).X ℚ) (hu) (r r' : ℤ) :
    (AsymptoticObject.freeSheet π).map (hom (scalarHom H) u hu r r') = hom π u hu r r' :=
  hom_ext fun i ↦ by
    rw [freeSheet_map, sheetHom_val, hom_val]
    congr 1
    ext k' k
    simp [scalarMatrix, hom_val, sheet_apply, block]

variable (π) in
/-- `Ind`: the free sheets over the scalar complex of a controlled sequence are its complex in
`𝒜_G(X)` (§10, (10.1)). -/
theorem freeSheet_toComplex (A : ControlledSeq X) :
    ((AsymptoticObject.freeSheet π).mapHomologicalComplex _).obj (A.toComplex (scalarHom H)) =
      A.toComplex π :=
  HomologicalComplex.ext rfl fun r r' _ ↦
    (Category.comp_id _).trans ((freeSheet_map_hom π (fun i ↦ (A.C i).d) A.tendsto_d r r').trans
      (Category.id_comp _).symm)

variable (π) in
/-- `Ind` in the exterior quotient: `ℬ_{1,Z} → ℬ_{G,Z}` sends the scalar complex of `A` to its
complex in `ℬ_{G,Z}(X)`, on which the shifted graph-type families act. -/
theorem exteriorFreeSheet_extComplex {Z : Set X} (hZ : ∀ h : H, h • Z = Z) (A : ControlledSeq X) :
    ((ExteriorCategory.freeSheet π hZ).mapHomologicalComplex _).obj
        (A.extComplex (scalarHom H) Z) = A.extComplex π Z :=
  HomologicalComplex.ext rfl fun r r' _ ↦
    (Category.comp_id _).trans ((congrArg (fun f ↦ (extFunctor π Z).map f)
      (freeSheet_map_hom π (fun i ↦ (A.C i).d) A.tendsto_d r r')).trans (Category.id_comp _).symm)

end FreeSheet

end ControlledSeq

end BasedComplex

end HSFormal.Cubical

end
end

end _Consolidated_008

-- Source: HSFormal.Cubical.OneDim
section _Consolidated_009

@[expose] public section

/-!
# One-dimensional dualities: graphs, circles, interval pairs (cubical module C3)

On a graph (`oneDim`) the Alexander–Whitney diagonal `Δv = v ⊗ v`, `Δe = src e ⊗ e + e ⊗ tgt e`
is a counital cellular chain map.  For a `1`-cycle `z` the cap `φ₀ = z ∩` sends
`e^* ↦ z_e src e` and `v^* ↦ Σ_{tgt e = v} z_e e`, and the flip homotopy `φ₀ ≃ Tφ₀` is the
cellwise `U = -diag(z)` on edges (`oneDim.flip`).

* The circle `C_m` with `z = Σ e`: `φ₀` is a monomial chain isomorphism
  (`e_k^* ↦ v_k`, `v_k^* ↦ e_{k-1}`) with inverse `b` (`v_k ↦ e_k^*`, `e_k ↦ v_{k+1}^*`), and
  `circle.duality` is the symmetric duality `(φ₀ + Tφ₀)/2` with inverse `b` and homotopies
  `-½ U b`, `-½ b U`.
* The interval pair `(I_{m+1}, ∂)`: the relative cap `F : C^{1-*}(I, ∂I) → C(I)`
  (`e_k^* ↦ v_k`, `v_j^* ↦ e_{j-1}`) is a homotopy equivalence with inverse `g = e_0^* ε`,
  homotopies `-s` (the cone contraction) and `k(e_i^*) = -(v_1^* + ⋯ + v_i^*)`
  (`interval.relDuality`); its transpose `C^{1-*}(I) → C(I, ∂I)` is the opposite pair map
  (`interval.absDuality`).
* The cellular `CP²` (`CPcell`: `e₀, e₂, e₄`, `d = 0`) with the diagonal whose `e₂ ⊗ e₂`
  coefficient in `Δe₄` is `+1` (complex orientation, l. 1093) and `z = e₄`: the cap is the
  antidiagonal `e_{2i}^* ↦ e_{4-2i}`, a strictly symmetric isomorphism (`CPcell.duality`), whose
  middle form is `⟨1⟩` (`CPcell.middleForm_eq`), so `σ = 1` (`CPcell.ratSignature_middleForm`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.Cubical

open Matrix
open scoped Kronecker

namespace BasedComplex

/-! ### Graphs -/

section Graph

variable {V E : Type} [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] {src tgt : E → V}

theorem dimLE_oneDim : (oneDim V E src tgt).DimLE 1 := by
  rintro (v | e) <;> simp

/-- The Alexander–Whitney diagonal of a graph. -/
def oneDim.aw : Diagonal (oneDim V E src tgt) where
  f := Matrix.of fun p ρ ↦ match ρ with
    | .inl v => if p.1 = .inl v then (if p.2 = .inl v then 1 else 0) else 0
    | .inr e => (if p.1 = .inl (src e) then (if p.2 = .inr e then 1 else 0) else 0) +
        if p.1 = .inr e then (if p.2 = .inl (tgt e) then 1 else 0) else 0
  deg0 := by
    rintro ⟨x, y⟩ (v | e) h
    · simp only [of_apply] at h
      split_ifs at h with h₁ h₂ <;> simp_all
    · simp only [of_apply] at h
      split_ifs at h with h₁ h₂ h₃ h₄ h₃ h₄ <;> simp_all
  comm := by
    ext ⟨x, y⟩ (v | e) <;> rcases x with a | a <;> rcases y with b | b <;>
      simp [Matrix.mul_apply, Fintype.sum_prod_type, Fintype.sum_sum_type, mul_add, mul_ite,
        Finset.sum_add_distrib, sgn, Matrix.one_apply, diagonal_apply]
    split_ifs <;> simp_all

local notation "𝒢" => oneDim V E src tgt

theorem oneDim.isLeftCounital_aw : IsLeftCounital (oneDim.aw : Diagonal 𝒢) := by
  rintro (w | e) (v | e') <;> simp [oneDim.aw, aug, eq_comm]

theorem oneDim.isRightCounital_aw : IsRightCounital (oneDim.aw : Diagonal 𝒢) := by
  rintro (w | e) (v | e') <;> simp [oneDim.aw, aug, eq_comm]

/-- Without loops the diagonal is cellular. -/
theorem oneDim.isCellular_aw (hloop : ∀ e, src e ≠ tgt e) :
    IsCellular (oneDim.aw : Diagonal 𝒢) := by
  intro Q hQ σ τ ρ h hρ
  rcases ρ with v | e
  · simp only [oneDim.aw, of_apply] at h
    split_ifs at h with h₁ h₂
    · exact ⟨h₁ ▸ hρ, h₂ ▸ hρ⟩
    all_goals simp at h
  · have hs : Q (.inl (src e)) := hQ _ _ (by simp [hloop e]) hρ
    have ht : Q (.inl (tgt e)) := hQ _ _ (by simp [(hloop e).symm]) hρ
    simp only [oneDim.aw, of_apply] at h
    split_ifs at h with h₁ h₂ h₃ h₄ h₃ h₄ <;> simp_all

variable {z : (oneDim V E src tgt).X → ℚ}

theorem oneDim.aw_mulVec (h₀ : ∀ v, z (.inl v) = 0) (σ τ : (oneDim V E src tgt).X) :
    ((oneDim.aw : Diagonal 𝒢).f *ᵥ z) (σ, τ) = match σ, τ with
      | .inl v, .inr e => if v = src e then z (.inr e) else 0
      | .inr e, .inl v => if v = tgt e then z (.inr e) else 0
      | _, _ => 0 := by
  rcases σ with a | a <;> rcases τ with b | b <;>
    simp [mulVec, dotProduct, oneDim.aw, Fintype.sum_sum_type, h₀]
  rw [Finset.sum_eq_single b (fun x _ hx ↦ by simp [Ne.symm hx]) (by simp)]
  simp

theorem IsCycle.oneDim_inl {z : (oneDim V E src tgt).X → ℚ} (hz : IsCycle 𝒢 1 z) (v : V) :
    z (.inl v) = 0 :=
  by_contra fun h ↦ by simpa using hz.deg _ h

theorem oneDim.cap_f (hz : IsCycle 𝒢 1 z) (σ τ : (oneDim V E src tgt).X) :
    (cap dimLE_oneDim oneDim.aw hz).f σ τ = match σ, τ with
      | .inl v, .inr e => if v = src e then z (.inr e) else 0
      | .inr e, .inl v => if v = tgt e then z (.inr e) else 0
      | _, _ => 0 :=
  oneDim.aw_mulVec hz.oneDim_inl σ τ

/-- The flip homotopy `U : φ₀ ≃ Tφ₀` of the graph cap, `U(e^*) = -z_e e`. -/
def oneDim.flip (hz : IsCycle 𝒢 1 z) :
    Htpy (cap dimLE_oneDim oneDim.aw hz)
      (transpose dimLE_oneDim dimLE_oneDim (cap dimLE_oneDim oneDim.aw hz)) where
  h := Matrix.of fun σ τ ↦ match σ, τ with
    | .inr e, .inr e' => if e = e' then -z (.inr e) else 0
    | _, _ => 0
  deg1 := by
    rintro (a | a) (b | b) h <;> simp at h
    · obtain rfl := h.1; rfl
  eq := by
    ext σ τ
    rw [Matrix.sub_apply, transpose_f_apply, oneDim.cap_f, oneDim.cap_f]
    rcases σ with a | a <;> rcases τ with b | b <;>
      simp [Matrix.mul_apply, Fintype.sum_sum_type, sgn, diagonal_apply, Function.swap]
    all_goals split_ifs <;> simp_all

end Graph

/-! ### The circle -/

section Circle

variable (m : ℕ) [NeZero m]

theorem sum_ite_eq_add_one (a : Fin m) (f : Fin m → ℚ) :
    ∑ x, (if a = x + 1 then f x else 0) = f (a - 1) := by
  rw [Finset.sum_eq_single (a - 1)
    (fun x _ hx ↦ ite_eq_right fun h ↦ hx (by rw [h, add_sub_cancel_right])) (by simp)]
  simp

/-- The fundamental cycle `Σ e` of `C_m`. -/
def circle.z : (circle m).X → ℚ := Sum.elim 0 1

theorem circle.isCycle_z : IsCycle (circle m) 1 (circle.z m) where
  deg := by rintro (v | e) h <;> simp_all [circle.z]
  cycle := by
    ext (v | e)
    · have h : ∑ e : Fin m, (if v = e + 1 then (1 : ℚ) else 0) = 1 := by
        rw [Fintype.sum_equiv (Equiv.addRight 1) (fun e ↦ if v = e + 1 then (1 : ℚ) else 0)
          (fun e ↦ if v = e then 1 else 0) fun _ ↦ rfl]
        simp
      simp [mulVec, dotProduct, circle.z, h]
    · simp [mulVec, dotProduct]

/-- The circle cap `φ₀ = z ∩`: `e_k^* ↦ v_k`, `v_k^* ↦ e_{k-1}`. -/
abbrev circle.cap : Hom ((circle m).dual 1 dimLE_oneDim) (circle m) :=
  BasedComplex.cap dimLE_oneDim oneDim.aw (circle.isCycle_z m)

/-- The inverse `b = φ₀⁻¹`: `v_k ↦ e_k^*`, `e_k ↦ v_{k+1}^*`. -/
def circle.bMat : Matrix (circle m).X (circle m).X ℚ := Matrix.of fun σ τ ↦ match σ, τ with
  | .inr e, .inl v => if e = v then 1 else 0
  | .inl v, .inr e => if v = e + 1 then 1 else 0
  | _, _ => 0

/-- `φ₀` is a chain isomorphism with inverse `b`. -/
def circle.capEquiv : HtpyEquiv ((circle m).dual 1 dimLE_oneDim) (circle m) :=
  HtpyEquiv.ofIso (circle.cap m) (circle.bMat m)
    (by rintro (a | a) (b | b) h <;> simp [circle.bMat] at h <;> rfl)
    (by
      ext (a | a) (b | b) <;>
        simp [Matrix.mul_apply, Fintype.sum_sum_type, oneDim.cap_f, circle.bMat, circle.z, Matrix.one_apply,
          sum_ite_eq_add_one])
    (by
      ext (a | a) (b | b) <;>
        simp [Matrix.mul_apply, Fintype.sum_sum_type, oneDim.cap_f, circle.bMat, circle.z, Matrix.one_apply]
      exact if_congr eq_comm rfl rfl)

/-- The symmetric duality of `C_m`: `φ = (φ₀ + Tφ₀)/2` with inverse `b = φ₀⁻¹`. -/
def circle.duality : SymDuality (circle m) 1 dimLE_oneDim :=
  SymDuality.ofFlip (circle.capEquiv m) (oneDim.flip (circle.isCycle_z m))

theorem circle.duality_hom : (circle.duality m).hom = sym dimLE_oneDim (circle.cap m) := rfl

theorem circle.duality_inv_f : (circle.duality m).inv.f = circle.bMat m := rfl

/-- For `m ≥ 2` the circle duality is cell-local (local for every cover by subcomplexes). -/
theorem circle.isCellLocal_duality (hm : 2 ≤ m) : IsCellLocal (circle.duality m).hom.f := by
  refine (isCellLocal_cap (oneDim.isCellular_aw fun e h ↦ ?_) (circle.isCycle_z m)).sym_f
  have h₁ : (0 : Fin m) = 1 := by simpa using congrArg (· - e) h
  have := congrArg Fin.val h₁
  rw [Fin.val_zero, Fin.val_one', Nat.mod_eq_of_lt (by omega)] at this
  omega

/-- `ε ∘ φ = ⟨-, z⟩`. -/
theorem circle.aug_duality (τ : (circle m).X) :
    ∑ σ, (circle m).aug σ * (circle.duality m).hom.f σ τ = circle.z m τ :=
  aug_sym_cap dimLE_oneDim oneDim.isLeftCounital_aw oneDim.isRightCounital_aw
    (circle.isCycle_z m) τ

end Circle

/-! ### The interval pair `(I, ∂I)` -/

section Interval

theorem sum_ite_succ_eq {n : ℕ} (j : Fin (n + 1)) (f : Fin n → ℚ) :
    ∑ i : Fin n, (if j = i.succ then f i else 0) = if h : j = 0 then 0 else f (j.pred h) := by
  cases j using Fin.cases with
  | zero => simp [(Fin.succ_ne_zero _).symm]
  | succ a => simp [Fin.succ_inj]

theorem sum_ite_castSucc_eq {n : ℕ} (j : Fin (n + 1)) (f : Fin n → ℚ) :
    ∑ i : Fin n, (if j = i.castSucc then f i else 0) =
      if h : j = Fin.last n then 0 else f (j.castPred h) := by
  cases j using Fin.lastCases with
  | last => simp [(Fin.castSucc_ne_last _).symm]
  | cast a => simp [Fin.castSucc_inj, (Fin.castSucc_ne_last a)]

variable (m : ℕ)

/-- The boundary `∂I = {v₀, v_{m+1}}` of `I_{m+1}`. -/
def interval.IsEnd (σ : (interval (m + 1)).X) : Prop :=
  σ = .inl 0 ∨ σ = .inl (Fin.last (m + 1))

instance : DecidablePred (interval.IsEnd m) := fun _ ↦ instDecidableOr

theorem interval.isSub_isEnd : (interval (m + 1)).IsSub (interval.IsEnd m) := by
  intro σ τ h hτ
  rcases hτ with rfl | rfl <;> rcases σ with _ | _ <;> simp at h

/-- The relative complex `C(I, ∂I)`. -/
abbrev interval.rel : BasedComplex :=
  (interval (m + 1)).restrict (fun σ ↦ ¬interval.IsEnd m σ)
    (interval.isSub_isEnd m).isLocallyClosed_compl

theorem interval.dimLE_rel : (interval.rel m).DimLE 1 := dimLE_oneDim.restrict _ _

/-- The chain `Σ e`, with `∂ = v_{m+1} - v_0`. -/
def interval.z : (interval (m + 1)).X → ℚ := Sum.elim 0 1

theorem interval.d_z_supp (σ : (interval (m + 1)).X)
    (h : ((interval (m + 1)).d *ᵥ interval.z m) σ ≠ 0) : interval.IsEnd m σ := by
  rcases σ with v | e
  · by_contra hv
    simp only [interval.IsEnd, not_or, Sum.inl.injEq] at hv
    apply h
    have h₁ := sum_ite_succ_eq v (fun _ ↦ (1 : ℚ))
    have h₂ := sum_ite_castSucc_eq v (fun _ ↦ (1 : ℚ))
    rw [dite_eq_right hv.1] at h₁
    rw [dite_eq_right hv.2] at h₂
    simp only [mulVec, dotProduct, Fintype.sum_sum_type, interval.z, Sum.elim_inl, Sum.elim_inr,
      Pi.zero_apply, Pi.one_apply, mul_zero, mul_one, Finset.sum_const_zero, zero_add, of_apply,
      Finset.sum_sub_distrib, h₁, h₂, sub_self]
  · simp [mulVec, dotProduct] at h

/-- The relative cap `F : C^{1-*}(I, ∂I) → C(I)`: `e_k^* ↦ v_k`, `v_j^* ↦ e_{j-1}`. -/
def interval.capRel : Hom ((interval.rel m).dual 1 (interval.dimLE_rel m)) (interval (m + 1)) :=
  relCap dimLE_oneDim oneDim.aw (oneDim.isCellular_aw fun _ ↦ Fin.castSucc_lt_succ.ne)
    (interval.isSub_isEnd m) (z := interval.z m)
    (by rintro (v | e) h <;> simp_all [interval.z]) (interval.d_z_supp m)

theorem interval.capRel_f (σ : (interval (m + 1)).X) (τ : (interval.rel m).X) :
    (interval.capRel m).f σ τ = match σ, τ.1 with
      | .inl v, .inr e => if v = e.castSucc then 1 else 0
      | .inr e, .inl v => if v = e.succ then 1 else 0
      | _, _ => 0 := by
  rw [interval.capRel, relCap_f_apply, oneDim.aw_mulVec (fun _ ↦ rfl)]
  rcases σ with a | a <;> rcases τ with ⟨b | b, hb⟩ <;> rfl

/-- The inverse `g = e_0^* ε : C(I) → C^{1-*}(I, ∂I)`. -/
def interval.g : Hom (interval (m + 1)) ((interval.rel m).dual 1 (interval.dimLE_rel m)) where
  f := Matrix.of fun τ σ ↦ if τ.1 = .inr 0 then (interval (m + 1)).aug σ else 0
  deg0 τ σ h := by
    simp only [of_apply, ne_eq, ite_eq_right_iff, Classical.not_imp] at h
    obtain ⟨h₁, h₂⟩ := h
    have : (interval (m + 1)).deg σ = 0 := by by_contra h₀; simp [aug, h₀] at h₂
    change ((1 - (interval (m + 1)).deg τ.1 : ℕ) : ℤ) = ((interval (m + 1)).deg σ : ℤ) + 0
    rw [h₁, this]; rfl
  comm := by
    ext τ σ
    rw [Matrix.mul_apply, Matrix.mul_apply, Finset.sum_eq_zero]
    · by_cases h : (τ : (interval (m + 1)).X) = .inr 0
      · simp only [of_apply, h, ite_true]
        exact (isAugmented_oneDim _ _ _ _ σ).symm
      · simp [h]
    · intro κ _
      rw [dual_d_apply]
      simp only [of_apply, mul_ite, mul_zero]
      split_ifs with h
      · simp [h]
      · rfl

theorem interval.capRel_mul_g :
    (interval.capRel m).f * (interval.g m).f = (interval (m + 1)).augAt (.inl 0) := by
  ext σ σ'
  rw [Matrix.mul_apply, Finset.sum_eq_single (⟨.inr 0, by simp [interval.IsEnd]⟩ : (interval.rel m).X)
    (fun κ _ hκ ↦ by
      simp only [interval.g, of_apply, mul_ite, mul_zero]
      exact ite_eq_right fun h ↦ hκ (Subtype.ext h)) (by simp)]
  rcases σ with a | a <;> by_cases ha : a = 0 <;> simp [interval.capRel_f, interval.g, augAt, ha]

/-- The homotopy `k(e_i^*) = -(v_1^* + ⋯ + v_i^*)` on all cells of `I`. -/
def interval.kFull : Matrix (interval (m + 1)).X (interval (m + 1)).X ℚ :=
  Matrix.of fun τ σ ↦ match τ, σ with
    | .inl j, .inr i => if 0 < (j : ℕ) ∧ (j : ℕ) ≤ i then -1 else 0
    | _, _ => 0

theorem interval.kFull_ne_zero {τ σ : (interval (m + 1)).X} (h : interval.kFull m τ σ ≠ 0) :
    ∃ j i, τ = .inl j ∧ σ = .inr i ∧ 0 < (j : ℕ) ∧ (j : ℕ) ≤ i := by
  rcases τ with j | j <;> rcases σ with i | i <;> simp [interval.kFull] at h
  exact ⟨j, i, rfl, rfl, h⟩

theorem interval.not_isEnd_of_kFull {τ σ : (interval (m + 1)).X}
    (h : interval.kFull m τ σ ≠ 0) : ¬interval.IsEnd m τ ∧ ¬interval.IsEnd m σ := by
  obtain ⟨j, i, rfl, rfl, h₁, h₂⟩ := interval.kFull_ne_zero m h
  refine ⟨?_, by simp [interval.IsEnd]⟩
  rintro (h | h) <;> simp only [Sum.inl.injEq, Fin.ext_iff, Fin.val_zero, Fin.val_last] at h
  · omega
  · have := i.2; omega

/-- The pair duality `F : C^{1-*}(I, ∂I) ≃ C(I)` with inverse `g = e_0^* ε`, homotopies `-s`
(the cone contraction) and `k`. -/
def interval.relDuality :
    HtpyEquiv ((interval.rel m).dual 1 (interval.dimLE_rel m)) (interval (m + 1)) where
  hom := interval.capRel m
  inv := interval.g m
  homInv :=
    { h := (interval.kFull m).submatrix Subtype.val Subtype.val
      deg1 := by
        intro τ σ h
        obtain ⟨j, i, h₁, h₂, -⟩ := interval.kFull_ne_zero m h
        change ((1 - (interval (m + 1)).deg τ.1 : ℕ) : ℤ) =
          ((1 - (interval (m + 1)).deg σ.1 : ℕ) : ℤ) + 1
        rw [h₁, h₂]; rfl
      eq := by
        ext ⟨τ, hτ⟩ ⟨σ, hσ⟩
        have e₃ : ((interval.g m).comp (interval.capRel m)).f ⟨τ, hτ⟩ ⟨σ, hσ⟩ =
            if τ = .inr 0 then interval.z m σ else 0 := by
          simp only [Hom.comp_f, Matrix.mul_apply, interval.g, of_apply, ite_mul, zero_mul]
          split_ifs
          · exact sum_aug_mulVec oneDim.isLeftCounital_aw (interval.z m) σ
          · simp
        rw [Matrix.sub_apply, Matrix.add_apply, e₃, Hom.id_f, restrict_dual_d dimLE_oneDim,
          mul_submatrix_apply, mul_submatrix_apply]
        rotate_left
        · exact fun κ h ↦ (interval.not_isEnd_of_kFull m (left_ne_zero_of_mul h)).2
        · exact fun κ h ↦ (interval.not_isEnd_of_kFull m (right_ne_zero_of_mul h)).1
        simp only [interval.IsEnd, not_or] at hτ hσ
        simp only [Matrix.mul_apply]
        rcases τ with j | e <;> rcases σ with j' | i <;>
          simp [Fintype.sum_sum_type, interval.kFull, interval.z, Matrix.one_apply, sgn, mul_diagonal]
        · simp only [Sum.inl.injEq] at hτ hσ
          have hsum : ∀ x : Fin (m + 1), (if 0 < j ∧ (j : ℕ) ≤ x then
              (if j' = x.castSucc then (1 : ℚ) else 0) - (if j' = x.succ then 1 else 0) else 0) =
              (if j' = x.castSucc then (if 0 < j ∧ (j : ℕ) ≤ x then 1 else 0) else 0) -
                (if j' = x.succ then (if 0 < j ∧ (j : ℕ) ≤ x then 1 else 0) else 0) :=
            fun x ↦ by split_ifs <;> simp
          rw [Finset.sum_congr rfl fun x _ ↦ hsum x, Finset.sum_sub_distrib, sum_ite_castSucc_eq,
            sum_ite_succ_eq, dite_eq_right hσ.2, dite_eq_right hσ.1]
          have h₁ : (j : ℕ) ≠ 0 := fun h ↦ hτ.1 (Fin.ext h)
          have h₂ : (j' : ℕ) ≠ 0 := fun h ↦ hσ.1 (Fin.ext h)
          simp only [Fin.coe_castPred, Fin.val_pred, Fin.lt_def, Fin.ext_iff, Fin.val_zero]
          split_ifs <;> first | (exfalso; omega) | norm_num
        · have hsum : ∀ x : Fin (m + 1 + 1), (if 0 < x ∧ (x : ℕ) ≤ i then
              (if x = e.castSucc then (1 : ℚ) else 0) - (if x = e.succ then 1 else 0) else 0) =
              (if x = e.castSucc then (if 0 < x ∧ (x : ℕ) ≤ i then 1 else 0) else 0) -
                (if x = e.succ then (if 0 < x ∧ (x : ℕ) ≤ i then 1 else 0) else 0) :=
            fun x ↦ by split_ifs <;> simp_all
          rw [Finset.sum_congr rfl fun x _ ↦ hsum x, Finset.sum_sub_distrib, Finset.sum_ite_eq',
            Finset.sum_ite_eq', ite_eq_left (Finset.mem_univ _), ite_eq_left (Finset.mem_univ _)]
          simp only [Fin.val_castSucc, Fin.val_succ, Fin.lt_def, Fin.ext_iff, Fin.val_zero]
          split_ifs <;> first | (exfalso; omega) | norm_num }
  invHom :=
    { h := -(interval.contraction (m + 1)).s
      deg1 := (interval.contraction (m + 1)).deg1.neg
      eq := by
        rw [Hom.comp_f, interval.capRel_mul_g, Hom.id_f, Matrix.mul_neg, Matrix.neg_mul, ← neg_add,
          (interval.contraction (m + 1)).eq, neg_sub]
        rfl }

theorem interval.relDuality_hom : (interval.relDuality m).hom = interval.capRel m := rfl

/-- The opposite pair map `C^{1-*}(I) → C(I, ∂I)`, the transpose of `F`, with the transposed
inverse and homotopies (review fix 3: both B-pair directions). -/
def interval.absDuality :
    HtpyEquiv ((interval (m + 1)).dual 1 dimLE_oneDim) (interval.rel m) :=
  (interval.relDuality m).transpose (interval.dimLE_rel m) dimLE_oneDim

theorem interval.absDuality_hom_f (σ : (interval.rel m).X) (τ : (interval (m + 1)).X) :
    (interval.absDuality m).hom.f σ τ = (interval.capRel m).f τ σ := by
  rw [interval.absDuality, HtpyEquiv.transpose_hom, transpose_f_apply]
  norm_num
  rfl

end Interval

/-! ### The cellular `CP²` and its signature -/

/-- The cellular `CP²` of l. 1093 (`CP⁰ ⊂ CP¹ ⊂ CP²`): cells `e₀, e₂, e₄` (index `i ↦ e_{2i}`),
zero differential. -/
abbrev CPcell : BasedComplex where
  X := Fin 3
  deg i := 2 * i
  d := 0
  d_deg _ _ h := (h rfl).elim
  d_d := by simp

theorem CPcell.dimLE : CPcell.DimLE 4 := fun i ↦ by
  have := i.2; change 2 * (i : ℕ) ≤ 4; omega

/-- The cellular diagonal `Δ e_{2k} = Σ_{i+j=k} e_{2i} ⊗ e_{2j}`.  The coefficient `+1` of
`e₂ ⊗ e₂` in `Δ e₄` is the complex orientation: `⟨e₂^* ∪ e₂^*, e₄⟩ = +1`, i.e. two projective
lines meet in one positive point (l. 1093). -/
def CPcell.diag : Diagonal CPcell where
  f := Matrix.of fun p k ↦ if (p.1 : ℕ) + p.2 = k then 1 else 0
  deg0 p k h := by
    simp only [of_apply, ne_eq, ite_eq_right_iff, one_ne_zero, imp_false, not_not] at h
    change ((2 * (p.1 : ℕ) + 2 * (p.2 : ℕ) : ℕ) : ℤ) = ((2 * (k : ℕ) : ℕ) : ℤ) + 0
    omega
  comm := by
    rw [tensor_d]
    simp [CPcell]

/-- The complex fundamental class `z = e₄`. -/
def CPcell.z : CPcell.X → ℚ := fun k ↦ if k = 2 then 1 else 0

theorem CPcell.isCycle_z : IsCycle CPcell 4 CPcell.z where
  deg k h := by
    have : k = 2 := by by_contra h'; simp [CPcell.z, h'] at h
    subst this; rfl
  cycle := by simp [CPcell]

/-- The cap `φ = z ∩ : e_{2i}^* ↦ e_{4-2i}`. -/
def CPcell.φ : Hom (CPcell.dual 4 CPcell.dimLE) CPcell :=
  cap CPcell.dimLE CPcell.diag CPcell.isCycle_z

theorem CPcell.φ_f (i j : CPcell.X) : CPcell.φ.f i j = if (i : ℕ) + j = 2 then 1 else 0 := by
  rw [CPcell.φ, cap_f_apply, Finset.sum_eq_single (2 : Fin 3) (fun k _ hk ↦ by simp [CPcell.z, hk])
    (by simp)]
  simp [CPcell.diag, CPcell.z]

theorem CPcell.φ_mul_φ : CPcell.φ.f * CPcell.φ.f = 1 := by
  ext i j
  simp only [Matrix.mul_apply, CPcell.φ_f, Fin.sum_univ_three, Matrix.one_apply]
  fin_cases i <;> fin_cases j <;> simp

/-- `T φ = φ`: all cells are even, so `ε = 1` and `φ` is the symmetric antidiagonal. -/
theorem CPcell.isSymm_φ : IsSymm CPcell.dimLE CPcell.φ := by
  rw [isSymm_iff]
  intro i j
  rw [CPcell.φ_f, CPcell.φ_f, show CPcell.deg i = 2 * (i : ℕ) from rfl, pow_mul]
  norm_num [add_comm]

/-- The symmetric `4`-dimensional duality of `CPcell`; `φ` is an isomorphism, its own inverse. -/
def CPcell.duality : SymDuality CPcell 4 CPcell.dimLE where
  toHtpyEquiv := HtpyEquiv.ofIso CPcell.φ CPcell.φ.f
    (fun i j h ↦ by
      have h' := CPcell.φ.deg0 i j h
      change ((2 * (i : ℕ) : ℕ) : ℤ) = ((4 - 2 * (j : ℕ) : ℕ) : ℤ) + 0 at h'
      change ((4 - 2 * (i : ℕ) : ℕ) : ℤ) = ((2 * (j : ℕ) : ℕ) : ℤ) + 0
      have := i.2; have := j.2; omega)
    CPcell.φ_mul_φ CPcell.φ_mul_φ
  symm := CPcell.isSymm_φ

theorem CPcell.duality_hom : CPcell.duality.hom = CPcell.φ := rfl

/-- `ε ∘ φ = ⟨-, e₄⟩`. -/
theorem CPcell.aug_φ (τ : CPcell.X) : ∑ σ, CPcell.aug σ * CPcell.φ.f σ τ = CPcell.z τ := by
  simp only [CPcell.φ_f, Fin.sum_univ_three, CPcell.z, aug]
  fin_cases τ <;> simp

/-- **The middle form of `CPcell` is `⟨1⟩`**: on the middle cochains `C^2 = ℚ e₂^*`,
`b(e₂^*, e₂^*) = ⟨e₂^*, φ e₂^*⟩ = +1`. -/
theorem CPcell.middleForm_eq : middleForm CPcell.φ.f 2 = 1 := by
  ext ⟨i, hi⟩ ⟨j, hj⟩
  change 2 * (i : ℕ) = 2 at hi
  change 2 * (j : ℕ) = 2 at hj
  have hi' : i = 1 := Fin.ext (by simp; omega)
  have hj' : j = 1 := Fin.ext (by simp; omega)
  subst hi' hj'
  simp [middleForm, CPcell.φ_f]

theorem ratSignature_toBilin'_one (ι : Type) [Fintype ι] [DecidableEq ι] :
    ratSignature (Matrix.toBilin' (1 : Matrix ι ι ℚ)) = Fintype.card ι := by
  set B := (Pi.basisFun ℚ ι).baseChange ℝ
  set bc := LinearMap.BilinForm.baseChange ℝ (Matrix.toBilin' (1 : Matrix ι ι ℚ))
  have hM : LinearMap.BilinForm.toMatrix B bc = 1 := by
    ext i j
    simp [LinearMap.BilinForm.toMatrix_apply, B, bc, Matrix.one_apply, Matrix.toBilin'_apply',
      Algebra.smul_def]
  have hb : ∀ x, bc x x = ∑ i, B.repr x i * B.repr x i := fun x ↦ by
    rw [← Matrix.toBilin_toMatrix B bc, hM]
    simp [Matrix.toBilin_apply, Matrix.one_apply]
  have hpos : PosDefOn bc ⊤ := fun x _ hx ↦ by
    rw [hb]
    obtain ⟨i, hi⟩ : ∃ i, B.repr x i ≠ 0 := by
      by_contra h
      push Not at h
      exact hx (B.repr.injective (Finsupp.ext fun i ↦ by simp [h i]))
    exact lt_of_lt_of_le (mul_self_pos.mpr hi)
      (Finset.single_le_sum (fun j _ ↦ mul_self_nonneg (B.repr x j)) (Finset.mem_univ i))
  have h₁ : posIndex bc = Fintype.card ι := by
    rw [posIndex_eq_finrank isCompl_top_bot hpos
      (fun x hx hx' ↦ (hx' ((Submodule.mem_bot ℝ).mp hx)).elim), finrank_top,
      Module.finrank_eq_card_basis B]
  have h₂ : posIndex (-bc) = 0 := by
    rw [posIndex_eq_finrank isCompl_bot_top
      (fun x hx hx' ↦ (hx' ((Submodule.mem_bot ℝ).mp hx)).elim)
      (fun v hv hv₀ ↦ by simpa using hpos v hv hv₀), finrank_bot]
  simp [ratSignature, signature, h₁, h₂, bc]

/-- **`σ(CPcell) = 1`**: the signature of the middle form, computed over `ℝ` (Sylvester). -/
theorem CPcell.ratSignature_middleForm :
    ratSignature (Matrix.toBilin' (middleForm CPcell.φ.f 2)) = 1 := by
  rw [CPcell.middleForm_eq, ratSignature_toBilin'_one]
  rfl

end BasedComplex

end HSFormal.Cubical

end

end _Consolidated_009

-- Source: HSFormal.Cubical.DualBridge
section _Consolidated_010

@[expose] public section

/-!
# From based symmetric dualities to `SymPoincare` (cubical module C2, bridge to M1)

A `MatRealization J` realizes finite rational matrices in a preadditive category `V` with strict
involution `J`: an object `obj ι` for each finite cell type, additive and multiplicative
`mat`, and `J.star (mat A) = mat Aᵀ` (manuscript §2: the dual uses the same basis and the
transpose matrix).  Intended instances: based permutation modules (M9a) and the controlled
category over one point.

A based complex becomes `R.complex C : ChainComplex V ℤ` (degree `r` = the `r`-cells), maps
and homotopies are realized blockwise, and `R.dualIso` identifies `Compression.dualComplex` of
the realization with the realization of `C.dual N` (the signs `δ_r = (-1)^r d^*` agree).
A `SymDuality` thereby becomes an M1 `SymPoincare J N` with `p = 1` (`MatRealization.symPoincare`;
the based transposition `ε φᵀ` is Ranicki's `transposeHom`).  `CPcell.symPoincare` is the final
signature-one class; its middle duality component is the identity on `e₂`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.Cubical

open CategoryTheory Category Limits Preadditive Matrix HSFormal.Compression HSFormal.LTheory

universe v u

/-- A realization of finite rational matrices in `V`, compatible with the involution. -/
structure MatRealization {V : Type u} [Category.{v} V] [Preadditive V]
    (J : StrictInvolution V) where
  /-- The object with basis `ι`. -/
  obj : (ι : Type) → [Fintype ι] → V
  /-- The morphism of a matrix (target rows). -/
  mat : {ι κ : Type} → [Fintype ι] → [Fintype κ] → Matrix κ ι ℚ → (obj ι ⟶ obj κ)
  mat_add : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] (A B : Matrix κ ι ℚ),
    mat (A + B) = mat A + mat B
  mat_mul : ∀ {ι κ μ : Type} [Fintype ι] [Fintype κ] [Fintype μ] (A : Matrix μ κ ℚ)
    (B : Matrix κ ι ℚ), mat (A * B) = mat B ≫ mat A
  mat_one : ∀ {ι : Type} [Fintype ι] [DecidableEq ι], mat (1 : Matrix ι ι ℚ) = 𝟙 (obj ι)
  star_mat : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] (A : Matrix κ ι ℚ), J.star (mat A) = mat Aᵀ

namespace MatRealization

variable {V : Type u} [Category.{v} V] [Preadditive V] {J : StrictInvolution V}
  (R : MatRealization J)

/-- `mat` as an additive map. -/
def matHom {ι κ : Type} [Fintype ι] [Fintype κ] : Matrix κ ι ℚ →+ (R.obj ι ⟶ R.obj κ) :=
  AddMonoidHom.mk' R.mat R.mat_add

theorem mat_zero {ι κ : Type} [Fintype ι] [Fintype κ] : R.mat (0 : Matrix κ ι ℚ) = 0 :=
  map_zero R.matHom

theorem mat_units_smul {ι κ : Type} [Fintype ι] [Fintype κ] (u : ℤˣ) (A : Matrix κ ι ℚ) :
    u • R.mat A = R.mat ((((u : ℤ) : ℚ)) • A) := by
  rw [Units.smul_def]
  change (u : ℤ) • R.matHom A = R.matHom _
  rw [← map_zsmul]
  congr 1

/-! ### Blocks -/

open BasedComplex

/-- The block of `u` from the cells `P` to the cells `Q`. -/
abbrev blk {X Y : Type} (u : Matrix Y X ℚ) (P : X → Prop) (Q : Y → Prop) :
    Matrix {y // Q y} {x // P x} ℚ :=
  u.submatrix Subtype.val Subtype.val

theorem blk_mul {X Y Z : Type} [Fintype Y] {P : X → Prop} {Q : Y → Prop} {S : Z → Prop}
    [DecidablePred Q] (u : Matrix Z Y ℚ) (w : Matrix Y X ℚ)
    (h : ∀ κ σ, w κ σ ≠ 0 → P σ → Q κ) : blk u Q S * blk w P Q = blk (u * w) P S := by
  ext σ τ
  simp only [Matrix.mul_apply, submatrix_apply]
  exact sum_subtype_eq (fun κ ↦ u σ.1 κ * w κ τ.1) fun κ hκ ↦ h κ τ.1 (right_ne_zero_of_mul hκ) τ.2

theorem blk_mul' {X Y Z : Type} [Fintype Y] {P : X → Prop} {Q : Y → Prop} {S : Z → Prop}
    [DecidablePred Q] (u : Matrix Z Y ℚ) (w : Matrix Y X ℚ)
    (h : ∀ κ σ, u σ κ ≠ 0 → S σ → Q κ) : blk u Q S * blk w P Q = blk (u * w) P S := by
  ext σ τ
  simp only [Matrix.mul_apply, submatrix_apply]
  exact sum_subtype_eq (fun κ ↦ u σ.1 κ * w κ τ.1) fun κ hκ ↦ h κ σ.1 (left_ne_zero_of_mul hκ) σ.2

theorem blk_eq_zero {X Y : Type} {P : X → Prop} {Q : Y → Prop} (u : Matrix Y X ℚ)
    (h : ∀ κ σ, u κ σ ≠ 0 → P σ → Q κ → False) : blk u P Q = 0 := by
  ext σ τ; exact by_contra fun h' ↦ h _ _ h' τ.2 σ.2

theorem blk_add {X Y : Type} (u w : Matrix Y X ℚ) (P : X → Prop) (Q : Y → Prop) :
    blk (u + w) P Q = blk u P Q + blk w P Q := rfl

theorem blk_transpose {X Y : Type} (u : Matrix Y X ℚ) (P : X → Prop) (Q : Y → Prop) :
    (blk u P Q)ᵀ = blk uᵀ Q P := rfl

theorem blk_one {X : Type} [DecidableEq X] (P : X → Prop) : blk (1 : Matrix X X ℚ) P P = 1 := by
  ext σ τ; simp [Matrix.one_apply, Subtype.ext_iff]

/-! ### Complexes, maps and homotopies -/

/-- The realization of a based complex: degree `r` has the basis `Cells C r`. -/
@[simps, reducible]
def complex (C : BasedComplex) : ChainComplex V ℤ where
  X r := R.obj (Cells C r)
  d r r' := R.mat (blk C.d (fun σ ↦ (C.deg σ : ℤ) = r) fun σ ↦ (C.deg σ : ℤ) = r')
  shape r r' h := by
    rw [blk_eq_zero, R.mat_zero]
    intro κ σ h' hσ hκ
    have := C.d_deg κ σ h'
    exact h (by change r' + 1 = r; omega)
  d_comp_d' r r' r'' h _ := by
    rw [← R.mat_mul, blk_mul _ _ fun κ σ h' hσ ↦ by
      have := C.d_deg κ σ h'; change r' + 1 = r at h; omega, C.d_d]
    exact R.mat_zero

variable {C D E : BasedComplex}

/-- The realization of a chain map. -/
@[simps]
def hom (f : BasedComplex.Hom C D) : R.complex C ⟶ R.complex D where
  f r := R.mat (blk f.f (fun σ ↦ (C.deg σ : ℤ) = r) fun σ ↦ (D.deg σ : ℤ) = r)
  comm' r r' h := by
    simp only [complex_X]
    rw [← R.mat_mul, ← R.mat_mul, blk_mul _ _ fun κ σ h' hσ ↦ by
      have := f.deg0 κ σ h'; omega, blk_mul _ _ fun κ σ h' hσ ↦ by
      have := C.d_deg κ σ h'; change r' + 1 = r at h; omega, f.comm]

theorem hom_comp (g : BasedComplex.Hom D E) (f : BasedComplex.Hom C D) :
    R.hom (g.comp f) = R.hom f ≫ R.hom g := by
  ext r
  simp only [hom_f, HomologicalComplex.comp_f, ← R.mat_mul, Hom.comp_f]
  rw [blk_mul _ _ fun κ σ h' hσ ↦ by have := f.deg0 κ σ h'; omega]

theorem hom_id (C : BasedComplex) : R.hom (BasedComplex.Hom.id C) = 𝟙 (R.complex C) := by
  ext r
  rw [hom_f, Hom.id_f, blk_one, R.mat_one]
  rfl

/-- The realization of an exact homotopy. -/
def htpy {f g : BasedComplex.Hom C D} (H : Htpy f g) : Homotopy (R.hom f) (R.hom g) where
  hom r r' := R.mat (blk H.h (fun σ ↦ (C.deg σ : ℤ) = r) fun σ ↦ (D.deg σ : ℤ) = r')
  zero r r' h := by
    rw [blk_eq_zero, R.mat_zero]
    intro κ σ h' hσ hκ
    have := H.deg1 κ σ h'
    exact h (by change r + 1 = r'; omega)
  comm r := by
    rw [dNext_eq _ (show (ComplexShape.down ℤ).Rel r (r - 1) by simp),
      prevD_eq _ (show (ComplexShape.down ℤ).Rel (r + 1) r by simp)]
    simp only [hom_f]
    rw [← R.mat_mul, ← R.mat_mul, blk_mul _ _ fun κ σ h' hσ ↦ by
        have := C.d_deg κ σ h'; omega,
      blk_mul _ _ fun κ σ h' hσ ↦ by have := H.deg1 κ σ h'; omega, ← R.mat_add, ← R.mat_add]
    congr 1
    rw [← blk_add, ← blk_add]
    congr 1
    have := H.eq
    rw [sub_eq_iff_eq_add] at this
    rw [this]
    abel

theorem negOnePow_cast_eq {N : ℕ} {r : ℤ} {k : ℕ} (hk : (k : ℤ) = N - r) :
    (((r.negOnePow : ℤˣ) : ℤ) : ℚ) = (-1) ^ N * (-1) ^ k := by
  obtain rfl : r = N - k := by omega
  rw [Int.negOnePow_sub, Units.val_mul, Int.cast_mul, Int.cast_negOnePow_natCast,
    Int.cast_negOnePow_natCast]

theorem eqToHom_complex_X (C : BasedComplex) {a b : ℤ} (h : a = b) :
    eqToHom (congrArg (R.complex C).X h) =
      R.mat (blk 1 (fun σ ↦ (C.deg σ : ℤ) = a) fun σ ↦ (C.deg σ : ℤ) = b) := by
  subst h
  rw [eqToHom_refl, blk_one, R.mat_one]

/-! ### Duals and symmetric dualities -/

variable (N : ℕ)

/-- `Compression.dualComplex` of the realization is the realization of the based dual: the
cells of `C^{N-*}` in degree `r` are the `(N - r)`-cells of `C`, and `δ_r = (-1)^r d^*`. -/
def dualIso (C : BasedComplex) (hN : C.DimLE N) :
    dualComplex J N (R.complex C) ≅ R.complex (C.dual N hN) :=
  HomologicalComplex.Hom.isoOfComponents
    (fun r ↦
      { hom := R.mat (blk 1 (fun σ ↦ (C.deg σ : ℤ) = N - r)
          fun σ ↦ ((C.dual N hN).deg σ : ℤ) = r)
        inv := R.mat (blk 1 (fun σ ↦ ((C.dual N hN).deg σ : ℤ) = r)
          fun σ ↦ (C.deg σ : ℤ) = N - r)
        hom_inv_id := by
          rw [← R.mat_mul, blk_mul _ _ fun κ σ h hσ ↦ by
            obtain rfl : κ = σ := by by_contra h'; exact h (one_apply_ne h')
            have := hN κ; change ((N - C.deg κ : ℕ) : ℤ) = r; omega, Matrix.one_mul, blk_one,
            R.mat_one]
        inv_hom_id := by
          rw [← R.mat_mul, blk_mul _ _ fun κ σ h hσ ↦ by
            obtain rfl : κ = σ := by by_contra h'; exact h (one_apply_ne h')
            have := hN κ; change ((N - C.deg κ : ℕ) : ℤ) = r at hσ; omega, Matrix.one_mul,
            blk_one, R.mat_one] })
    (fun r r' h ↦ by
      change r' + 1 = r at h
      simp only [R.star_mat, R.mat_units_smul, ← R.mat_mul]
      rw [blk_mul _ _ fun κ σ h₁ hσ ↦ by
          obtain rfl : κ = σ := by by_contra h'; exact h₁ (one_apply_ne h')
          have := hN κ; change ((N - C.deg κ : ℕ) : ℤ) = r; omega, Matrix.mul_one]
      rw [show ((((r.negOnePow : ℤˣ) : ℤ) : ℚ) • (blk C.d (fun σ ↦ (C.deg σ : ℤ) = N - r')
          fun σ ↦ (C.deg σ : ℤ) = N - r)ᵀ) = blk ((((r.negOnePow : ℤˣ) : ℤ) : ℚ) • C.dᵀ)
          (fun σ ↦ (C.deg σ : ℤ) = N - r) (fun σ ↦ (C.deg σ : ℤ) = N - r') from rfl,
        blk_mul' _ _ fun κ σ h₁ hσ ↦ by
          obtain rfl : κ = σ := by by_contra h'; exact h₁ (one_apply_ne (Ne.symm h'))
          have := hN κ; change ((N - C.deg κ : ℕ) : ℤ) = r' at hσ; omega, Matrix.one_mul]
      congr 1
      ext σ τ
      have hτ : (C.deg τ.1 : ℤ) = N - r := τ.2
      simp only [submatrix_apply, Matrix.smul_apply, transpose_apply, smul_eq_mul, sgn, mul_diagonal,
        negOnePow_cast_eq hτ]
      ring)

variable {N}

theorem dualIso_hom_f (C : BasedComplex) (hN : C.DimLE N) (r : ℤ) :
    (R.dualIso N C hN).hom.f r = R.mat (blk 1 (fun σ ↦ (C.deg σ : ℤ) = N - r)
      fun σ ↦ ((C.dual N hN).deg σ : ℤ) = r) := rfl

variable {C : BasedComplex} {hN : C.DimLE N}

/-- The realized duality map `φ : (R C)^{N-*} → R C` of `φ : C^{N-*} → C`. -/
def dualityMap (φ : BasedComplex.Hom (C.dual N hN) C) :
    dualComplex J N (R.complex C) ⟶ R.complex C :=
  (R.dualIso N C hN).hom ≫ R.hom φ

theorem dualityMap_f (φ : BasedComplex.Hom (C.dual N hN) C) (r : ℤ) :
    (R.dualityMap φ).f r = R.mat (blk φ.f (fun σ ↦ (C.deg σ : ℤ) = N - r)
      fun σ ↦ (C.deg σ : ℤ) = r) := by
  rw [dualityMap, HomologicalComplex.comp_f, dualIso_hom_f, hom_f, ← R.mat_mul,
    blk_mul _ _ fun κ σ h hσ ↦ by
      obtain rfl : κ = σ := by by_contra h'; exact h (one_apply_ne h')
      have := hN κ; change ((N - C.deg κ : ℕ) : ℤ) = r; omega, Matrix.mul_one]

/-- Based strict symmetry `ε φᵀ = φ` is Ranicki's `Tφ = φ` (`transposeHom`). -/
theorem isStrictSymm_dualityMap {φ : BasedComplex.Hom (C.dual N hN) C} (h : IsSymm hN φ) :
    IsStrictSymm J N (R.dualityMap φ) := by
  show transposeHom J N (R.dualityMap φ) = R.dualityMap φ
  ext r
  rw [transposeHom_f, dualityMap_f, dualityMap_f, R.star_mat, eqToHom_complex_X,
    ← R.mat_mul, blk_transpose, blk_mul' _ _ fun κ σ h₁ hσ ↦ by
      obtain rfl : κ = σ := by by_contra h'; exact h₁ (one_apply_ne (Ne.symm h'))
      change (C.deg κ : ℤ) = r at hσ; omega, Matrix.one_mul, R.mat_units_smul]
  congr 1
  ext σ τ
  have hσ : (C.deg σ.1 : ℤ) = r := σ.2
  have hle := hN σ.1
  have hc : (((r * (N - r)).negOnePow : ℤˣ) : ℤ) =
      (((C.deg σ.1 * (N - C.deg σ.1) : ℕ) : ℤ).negOnePow : ℤˣ) := by
    congr 2; push_cast [Nat.cast_sub hle]; rw [hσ]
  simp only [Matrix.smul_apply, submatrix_apply, transpose_apply, smul_eq_mul, hc,
    Int.cast_negOnePow_natCast, ← eps_eq_neg_one_pow C hN]
  · exact (isSymm_iff φ).mp h σ.1 τ.1
  · omega

/-- A based symmetric duality as an M1 strictly symmetric Poincaré complex, with `p = 1`. -/
@[implicit_reducible] def symPoincare (P : SymDuality C N hN) : SymPoincare J N where
  C := R.complex C
  p := 𝟙 _
  p_idem := by simp
  support r hr := by
    show 𝟙 (R.obj (Cells C r)) = 0
    rw [← R.mat_one, show (1 : Matrix (Cells C r) (Cells C r) ℚ) = 0 from ?_, R.mat_zero]
    ext σ
    have := hN σ.1
    have : (C.deg σ.1 : ℤ) = r := σ.2
    omega
  φ := R.dualityMap P.hom
  φ_kar := by simp
  symm := R.isStrictSymm_dualityMap P.symm
  poincare := by
    refine ⟨R.hom P.inv ≫ (R.dualIso N C hN).inv, by simp, ⟨?_⟩, ⟨?_⟩⟩
    · refine homotopyCongr (R.htpy P.invHom) ?_ (R.hom_id C)
      rw [R.hom_comp]; simp [dualityMap]
    · refine homotopyCongr (((R.htpy P.homInv).compRight (R.dualIso N C hN).inv).compLeft
        (R.dualIso N C hN).hom) ?_ ?_
      · rw [R.hom_comp]; simp [dualityMap]
      · simp [R.hom_id]

theorem symPoincare_φ (P : SymDuality C N hN) : (R.symPoincare P).φ = R.dualityMap P.hom := rfl

end MatRealization

namespace BasedComplex

variable {V : Type u} [Category.{v} V] [Preadditive V] {J : StrictInvolution V}
  (R : MatRealization J)

/-- The final signature-one class (l. 1093): `CPcell` as an M1 strictly symmetric Poincaré
complex of dimension `4`. -/
def CPcell.symPoincare : SymPoincare J 4 := R.symPoincare CPcell.duality

/-- The middle component of its duality map is the identity on the middle cell `e₂`: the
middle form is `⟨1⟩` (`CPcell.middleForm_eq`, `CPcell.ratSignature_middleForm`). -/
theorem CPcell.symPoincare_φ_middle :
    (CPcell.symPoincare R).φ.f 2 = R.mat (MatRealization.blk 1
      (fun σ ↦ (CPcell.deg σ : ℤ) = 4 - 2) fun σ ↦ (CPcell.deg σ : ℤ) = 2) := by
  show (R.symPoincare CPcell.duality).φ.f 2 = _
  rw [MatRealization.symPoincare_φ, MatRealization.dualityMap_f]
  congr 1
  ext ⟨i, hi⟩ ⟨j, hj⟩
  change ((2 * (i : ℕ) : ℕ) : ℤ) = 2 at hi
  change ((2 * (j : ℕ) : ℕ) : ℤ) = (4 : ℕ) - 2 at hj
  have hi' : i = 1 := Fin.ext (by simp; omega)
  have hj' : j = 1 := Fin.ext (by simp; omega)
  subst hi' hj'
  simp [CPcell.duality_hom, CPcell.φ_f]

end BasedComplex

end HSFormal.Cubical

end

end _Consolidated_010
