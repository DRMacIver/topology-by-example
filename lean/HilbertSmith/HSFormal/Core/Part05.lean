/-
Copyright (c) 2026 A. Dabrowski, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Core.Part03
public import HSFormal.Core.Part04
public import HSFormal.Cubical.Part01
public import HSFormal.Cubical.Part02
public import HSFormal.Cubical.Part03
public import HSFormal.LTheory.Part03
public import HSFormal.LTheory.Part11

/-!
# `HSFormal.Core.Part05`

Consolidated from 2 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: HSFormal.Bridges
section _Consolidated_001

@[expose] public section

/-!
# Bridges between committed modules

* `FixedData.toTailGroups`: the tail groups `Gᵢ = PadicTail / Kᵢ ≅ ℤ/p^{i+1}` with `πᵢ : Gᵢ ↠ C_p`
  of `TailGroups.lean`, packaged as the `TailGroups` input of `Assembly`.
* `PermRep.matRealization G S`: a based rational matrix `A` acts on `PermRep G S` as `A ⊗ 1_S`
  (a `MatRealization` of the transpose duality).  Hence the cellular `ℂP²` is a symmetric
  Poincaré complex `PermRep.cpSymPoincare` over `PermRep G S`; its ordinary signature is `|S|`
  (`cpSymPoincare_sign₄_one`).  For `G = S = Unit` (`Free(ℚ)`) this is the final signature-one
  class (`cpSymPoincare_unit_sign₄_one`), and its class in `Lconc_4` is nonzero
  (`cls_cpSymPoincare_ne_zero`): the concrete L-group `L_4` is not degenerate.
* `AsymptoticCategory.forgetControl π X : 𝒜_G(X) ⟶ 𝒜_G(pt)` (push-forward to a point) and
  `AsymptoticCategory.toPointInvCat`, as morphisms of `InvCat`, so that `Lconc.map` and `𝕃.map`
  apply; `ControlData.forgetControlT` is the instance `𝒜_G(T) ⟶ 𝒜_G(pt)`.
* `PermRep.karHomologyEquiv`: for an idempotent chain map `e`, the Kar homology `H_r(E, e)` (cycles
  modulo boundaries and `ker e`) is the homology of the subcomplex `im e`, via `[z] ↦ [e z]`;
  `SymPoincare.middleEquiv`: `H^m(C, p) ≅ H_m(im p^*)`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open CategoryTheory HSFormal.LTheory HSFormal.Compression
open scoped Matrix Kronecker

noncomputable section

/-! ### `FixedData` provides `TailGroups` -/

namespace HSFormal.FixedData

variable {p : ℕ} [Fact p.Prime] {n : ℕ} {M : Type*} [TopologicalSpace M] [AddAction ℤ_[p] M]
  (d : FixedData p n M)

/-- The tail groups `Gᵢ = PadicTail / Kᵢ` (cyclic of order `p^{i+1}`) with the surjections
`πᵢ : Gᵢ → C_p` of `TailGroups.lean`, as the `TailGroups` of `Assembly`. -/
def toTailGroups : TailGroups p d.Cp where
  G := d.G
  π := d.π
  isCyclic _ := inferInstance
  isPGroup i := IsPGroup.of_card (n := i + 1) (d.natCard_G i)
  surjective := d.π_surjective

@[simp] lemma toTailGroups_G : d.toTailGroups.G = d.G := rfl

@[simp] lemma toTailGroups_π (i : ℕ) : d.toTailGroups.π i = d.π i := rfl

/-- The control data carry the same `C_p`. -/
lemma control_Cp : d.control.Cp = d.Cp := rfl

end HSFormal.FixedData

/-! ### Based matrices in `PermRep G S` -/

namespace HSFormal.LTheory.PermRep

open HSFormal.Cubical

section MatReal

variable (G S : Type) [Group G] [MulAction G S] [Fintype S] [DecidableEq S]

/-- The based matrix `A` acting as `A ⊗ 1_S` on `ℚ^{Fin |ι| × S}`. -/
def kronOne {ι κ : Type} [Fintype ι] [Fintype κ] (A : Matrix κ ι ℚ) :
    Matrix (Fin (Fintype.card κ) × S) (Fin (Fintype.card ι) × S) ℚ :=
  A.submatrix (Fintype.equivFin κ).symm (Fintype.equivFin ι).symm ⊗ₖ (1 : Matrix S S ℚ)

omit [Fintype S] in
lemma kronOne_mem {ι κ : Type} [Fintype ι] [Fintype κ] (A : Matrix κ ι ℚ) :
    kronOne S A ∈ homSubmodule (G := G) ⟨Fintype.card ι⟩ ⟨Fintype.card κ⟩ := fun g i s j t ↦ by
  simp [kronOne, Matrix.one_apply]

/-- Based rational matrices act on `PermRep G S` as `A ⊗ 1_S`, compatibly with transposition:
a `MatRealization` of `PermRep.inv G S` (for `S = G`, of `Free(ℚ[G])`). -/
def matRealization : MatRealization (inv G S) where
  obj ι _ := ⟨Fintype.card ι⟩
  mat A := ⟨kronOne S A, kronOne_mem G S A⟩
  mat_add A B := hom_ext (by
    change kronOne S (A + B) = kronOne S A + kronOne S B
    simp [kronOne, Matrix.submatrix_add, Matrix.add_kronecker])
  mat_mul {ι κ μ} _ _ _ A B := hom_ext (by
    change kronOne S (A * B) = kronOne S A * kronOne S B
    simp only [kronOne]
    rw [← Matrix.mul_kronecker_mul, Matrix.one_mul, Matrix.submatrix_mul_equiv])
  mat_one {ι} _ _ := hom_ext (by
    change kronOne S (1 : Matrix ι ι ℚ) = 1
    simp only [kronOne]
    rw [Matrix.submatrix_one_equiv, Matrix.one_kronecker_one])
  star_mat A := hom_ext (by
    change (kronOne S A)ᵀ = kronOne S Aᵀ
    simp only [kronOne]
    rw [← Matrix.kroneckerMap_transpose, Matrix.transpose_one, Matrix.transpose_submatrix])

end MatReal

/-! ### The cellular `ℂP²` over `PermRep G S` -/

section CP

variable {G S : Type} [Group G] [MulAction G S] [Fintype S] [DecidableEq S]

variable (G S) in
/-- The cellular `ℂP²` (`CPcell.symPoincare`) over `PermRep G S`. -/
abbrev cpSymPoincare : SymPoincare (inv G S) 4 :=
  BasedComplex.CPcell.symPoincare (matRealization G S)

/-- The dual complex `C^{4-*}`. -/
private abbrev cpE : ChainComplex (PermRep G S) ℤ :=
  dualComplex (inv G S) 4 (cpSymPoincare G S).C

private lemma cp_d (r r' : ℤ) : (cpSymPoincare G S).C.d r r' = 0 := by
  change (matRealization G S).mat _ = 0
  simp only [MatRealization.blk, Matrix.submatrix_zero]
  exact (matRealization G S).mat_zero

private lemma cpE_d (r r' : ℤ) : (cpE (G := G) (S := S)).d r r' = 0 := by
  rw [dualComplex_d, cp_d, (inv G S).star_zero, smul_zero]

private lemma cp_mem_cycles (x : ((cpE (G := G) (S := S)).X 2).Sp) : x ∈ cycles cpE 2 := by
  rw [cycles, LinearMap.mem_ker, cpE_d, toLin_zero]

private lemma cp_karBoundaries (x : ((cpE (G := G) (S := S)).X 2).Sp)
    (hx : x ∈ karBoundaries cpE (dualHom (inv G S) 4 (cpSymPoincare G S).p) 2) : x = 0 := by
  obtain ⟨_, ⟨w, rfl⟩, z, hz, rfl⟩ := Submodule.mem_sup.mp hx
  have h2 : (dualHom (inv G S) 4 (cpSymPoincare G S).p).f 2 = 𝟙 _ := by
    rw [dualHom_f]
    exact (inv G S).star_id _
  rw [LinearMap.mem_ker, h2, toLin_id] at hz
  rw [cpE_d, hz, toLin_zero, zero_add]

/-- `ℚ^{cells} → H^2`. -/
private def cpF : ((cpE (G := G) (S := S)).X 2).Sp →ₗ[ℚ] (cpSymPoincare G S).middle 2 :=
  (Submodule.mkQ _).comp (LinearMap.id.codRestrict (cycles cpE 2) cp_mem_cycles)

private def cpG : (cpSymPoincare G S).middle 2 →ₗ[ℚ] ((cpE (G := G) (S := S)).X 2).Sp :=
  Submodule.liftQ _ (cycles cpE 2).subtype fun x hx ↦ by
    rw [Submodule.mem_comap] at hx
    rw [LinearMap.mem_ker]
    exact cp_karBoundaries _ hx

private lemma cpG_cpF (x : ((cpE (G := G) (S := S)).X 2).Sp) : cpG (cpF x) = x := rfl

private lemma cpF_surj : Function.Surjective (cpF (G := G) (S := S)) := fun u ↦ by
  obtain ⟨x, rfl⟩ := Submodule.Quotient.mk_surjective _ u
  exact ⟨x.1, rfl⟩

private lemma cp_comp_id : (cpSymPoincare G S).φ.f 2 ≫
    eqToHom (congrArg (cpSymPoincare G S).C.X (show (2 : ℤ) = 4 - 2 by norm_num)) =
      𝟙 ((cpE (G := G) (S := S)).X 2) := by
  have h1 := BasedComplex.CPcell.symPoincare_φ_middle (matRealization G S)
  have h2 := MatRealization.eqToHom_complex_X (matRealization G S) BasedComplex.CPcell
    (show (2 : ℤ) = 4 - 2 by norm_num)
  erw [h1, h2, ← (matRealization G S).mat_mul]
  rw [MatRealization.blk_mul _ _ (fun κ σ h hσ ↦ by
    obtain rfl : κ = σ := by by_contra h'; exact h (Matrix.one_apply_ne h')
    change _ = _ at hσ ⊢; omega), Matrix.one_mul, MatRealization.blk_one,
    (matRealization G S).mat_one]
  rfl

private lemma cp_pairing (x y : ((cpE (G := G) (S := S)).X 2).Sp) :
    pairing 2 (by norm_num) (cpSymPoincare G S).φ x y = x ⬝ᵥ y := by
  rw [pairing_apply, ← toLin_comp_eq (f_comp_eqToHom (cpSymPoincare G S).φ
    (show (2 : ℤ) = 4 - 2 by norm_num)), ← toLin_comp, cp_comp_id]
  exact congrArg _ (toLin_id y)

/-- The standard form on `ℚ^{cells}`. -/
private def cpB : LinearMap.BilinForm ℚ ((cpE (G := G) (S := S)).X 2).Sp := Matrix.toBilin' 1

private lemma cpB_apply (x y : ((cpE (G := G) (S := S)).X 2).Sp) : cpB x y = x ⬝ᵥ y := by
  simp [cpB, Matrix.toBilin'_apply']

private lemma cp_hf (x y : ((cpE (G := G) (S := S)).X 2).Sp) :
    (cpSymPoincare G S).middleForm 2 (by norm_num) (cpF x) (cpF y) = cpB x y := by
  rw [cpB_apply, ← cp_pairing]; rfl

private lemma cp_card : Fintype.card ((cpE (G := G) (S := S)).X 2).Idx = Fintype.card S := by
  have : ((cpE (G := G) (S := S)).X 2).rank = 1 := rfl
  rw [Fintype.card_prod, Fintype.card_fin, this, one_mul]

private lemma cpB_inv : IsInvariantForm ((cpE (G := G) (S := S)).X 2).act cpB where
  isSymm := ⟨fun x y ↦ by rw [cpB_apply, cpB_apply, dotProduct_comm]⟩
  nondegenerate := Matrix.Nondegenerate.toBilin' (Matrix.Nondegenerate.of_det_ne_zero (by simp))
  map_map g x y := by rw [cpB_apply, cpB_apply]; exact dotProduct_act _ g x y

variable [Fintype G]

/-- The ordinary signature of the cellular `ℂP²` over `PermRep G S` is `|S|`: its middle form is
the standard form on `ℚ^{e₂ × S}`. -/
theorem cpSymPoincare_sign₄_one : (cpSymPoincare G S).sign₄ 1 = Fintype.card S := by
  have h := ratEquivariantSignature_eq_of_isometries cpB_inv
    ((cpSymPoincare G S).isInvariantForm_middleForm 2 _ even_two) cpF cpG cp_hf (fun u v ↦ by
      obtain ⟨x, rfl⟩ := cpF_surj u; obtain ⟨y, rfl⟩ := cpF_surj v
      rw [cpG_cpF, cpG_cpF, cp_hf]) (fun σ v ↦ rfl)
  rw [SymPoincare.sign₄, SymPoincare.sign, h, ratEquivariantSignature_one cpB_inv.isSymm
    cpB_inv.nondegenerate cpB_inv.map_map, cpB, BasedComplex.ratSignature_toBilin'_one, cp_card]
  simp

/-- For `S` nonempty the class of the cellular `ℂP²` in `Lconc_4(PermRep G S)` is nonzero. -/
theorem cls_cpSymPoincare_ne_zero [Nonempty S] :
    Lconc.cls (A := invCat G S) (cpSymPoincare G S) ≠ 0 := by
  intro h
  have := congrFun (congrArg sign₄Hom h) 1
  rw [signHom_cls, map_zero] at this
  have h1 : (cpSymPoincare G S).sign 2 (by norm_num) 1 = Fintype.card S :=
    cpSymPoincare_sign₄_one
  rw [h1] at this
  exact Fintype.card_ne_zero (Nat.cast_eq_zero.mp this)

/-- **The final signature-one class** (l. 1093) at the `SymPoincare` level: over
`Free(ℚ) = PermRep Unit Unit` the cellular `ℂP²` has signature `1`. -/
theorem cpSymPoincare_unit_sign₄_one : (cpSymPoincare Unit Unit).sign₄ 1 = 1 := by
  rw [cpSymPoincare_sign₄_one, Fintype.card_unit, Nat.cast_one]

/-- Non-vacuity of `Lconc_4`: the class of the cellular `ℂP²` over `Free(ℚ)` is nonzero. -/
theorem cls_cpSymPoincare_unit_ne_zero :
    Lconc.cls (A := invCat Unit Unit) (cpSymPoincare Unit Unit) ≠ 0 :=
  cls_cpSymPoincare_ne_zero

end CP

end HSFormal.LTheory.PermRep

/-! ### Forgetting control as an `InvCat` morphism -/

namespace HSFormal.AsymptoticCategory

variable {H : Type} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  (π : ∀ i, G i →* H) {X : Type} [MulAction H X] [PseudoEMetricSpace X]
  {Y : Type} [MulAction H Y] [PseudoEMetricSpace Y]

/-- Push-forward along an equivariant uniformly continuous `j : Y → X` (`pushTailInv`) as a
morphism `𝒜_G(Y) ⟶ 𝒜_G(X)` of `InvCat`. -/
def pushTailInvCat {j : Y → X} (hjeq : ∀ (h : H) (y : Y), j (h • y) = h • j y)
    (hj : UniformContinuous j) : asymptoticInvCat π Y ⟶ asymptoticInvCat π X :=
  pushTailInv hjeq hj

@[simp]
lemma pushTailInvCat_F {j : Y → X} (hjeq : ∀ (h : H) (y : Y), j (h • y) = h • j y)
    (hj : UniformContinuous j) :
    (pushTailInvCat π hjeq hj : InvFunctor _ _).F = pushTail hjeq hj := rfl

variable (X) in
/-- **Forget control** `𝒜_G(X) ⟶ 𝒜_G(pt)`: push forward along `X → pt`, keeping the groups. -/
def forgetControl : asymptoticInvCat π X ⟶ asymptoticInvCat π PUnit :=
  pushTailInvCat π (j := fun _ : X ↦ PUnit.unit) (fun _ _ ↦ rfl) uniformContinuous_const

variable (X) in
/-- `toPointInv` (forget the group and push to a point, `𝒜_G(X) → 𝒜_1(pt)`) as an `InvCat`
morphism. -/
def toPointInvCat : asymptoticInvCat π X ⟶ asymptoticInvCat (scalarHom H) PUnit :=
  toPointInv π X

/-- Forgetting control, then the group, is `toPointInv`. -/
lemma forgetControl_comp_forgetInv :
    forgetControl π X ≫ (forgetInv : asymptoticInvCat π PUnit ⟶ _) = toPointInvCat π X :=
  InvCat.hom_ext (CategoryTheory.Quotient.lift_unique' _ _ _ rfl)

/-- `Lconc_N` is functorial along forgetting control. -/
example (N : ℤ) : Lconc (asymptoticInvCat π X) N →+ Lconc (asymptoticInvCat π PUnit) N :=
  Lconc.map (forgetControl π X)

end HSFormal.AsymptoticCategory

namespace HSFormal.ControlData

variable {p : ℕ} (cd : ControlData p) (Γ : TailGroups p cd.Cp)

/-- `𝒜_G(T) ⟶ 𝒜_G(pt)` for the free `C_p`-sphere `T = S^{2m-1} ⊆ ℂ^m` of the control data. -/
abbrev forgetControlT :
    asymptoticInvCat Γ.π (Metric.sphere (0 : EuclideanSpace ℂ (Fin cd.m)) 1) ⟶
      asymptoticInvCat Γ.π PUnit :=
  AsymptoticCategory.forgetControl Γ.π _

end HSFormal.ControlData

/-! ### Kar homology is the homology of the image -/

namespace HSFormal.LTheory.PermRep

variable {G S : Type} [Group G] [MulAction G S] [Fintype S] [DecidableEq S]
  (E : ChainComplex (PermRep G S) ℤ) (e : E ⟶ E) (r : ℤ)

/-- The cycles of the subcomplex `im e`. -/
def imCycles : Submodule ℚ (E.X r).Sp :=
  LinearMap.range (toLin (e.f r)) ⊓ cycles E r

/-- The boundaries `d(e w)` of the subcomplex `im e`. -/
def imBoundaries : Submodule ℚ (E.X r).Sp :=
  LinearMap.range ((toLin (E.d (r + 1) r)).comp (toLin (e.f (r + 1))))

/-- The homology `H_r(im e)` of the subcomplex `im e`. -/
abbrev imHomology : Type :=
  imCycles E e r ⧸ (imBoundaries E e r).comap (imCycles E e r).subtype

variable {E e r}

private lemma toLin_d_e (r' : ℤ) (x : (E.X r).Sp) :
    toLin (E.d r r') (toLin (e.f r) x) = toLin (e.f r') (toLin (E.d r r') x) :=
  toLin_comp_eq (e.comm r r') x

private lemma toLin_e_e (he : e ≫ e = e) (x : (E.X r).Sp) :
    toLin (e.f r) (toLin (e.f r) x) = toLin (e.f r) x := by
  rw [← toLin_comp, ← HomologicalComplex.comp_f, he]

lemma e_mem_imCycles {x : (E.X r).Sp} (hx : x ∈ cycles E r) :
    toLin (e.f r) x ∈ imCycles E e r := by
  refine ⟨⟨x, rfl⟩, ?_⟩
  rw [cycles, LinearMap.mem_ker] at hx
  change toLin (E.d r (r - 1)) (toLin (e.f r) x) = 0
  rw [toLin_d_e, hx, map_zero]

lemma e_mem_imBoundaries {x : (E.X r).Sp} (hx : x ∈ karBoundaries E e r) :
    toLin (e.f r) x ∈ imBoundaries E e r := by
  obtain ⟨_, ⟨w, rfl⟩, z, hz, rfl⟩ := Submodule.mem_sup.mp hx
  rw [LinearMap.mem_ker] at hz
  rw [map_add, hz, add_zero, ← toLin_d_e]
  exact ⟨w, rfl⟩

lemma imBoundaries_le : imBoundaries E e r ≤ karBoundaries E e r := by
  rintro _ ⟨w, rfl⟩
  exact Submodule.mem_sup_left ⟨_, rfl⟩

variable (r) in
/-- For an idempotent chain map `e`, the Kar homology `H_r(E, e)` (cycles modulo boundaries and
`ker e`) is the homology of the subcomplex `im e`, via `[z] ↦ [e z]`. -/
def karHomologyEquiv (he : e ≫ e = e) : karHomology E e r ≃ₗ[ℚ] imHomology E e r :=
  LinearEquiv.ofLinearMap
    (Submodule.mapQ _ _ ((toLin (e.f r)).restrict fun _ hx ↦ e_mem_imCycles hx)
      fun _ hx ↦ e_mem_imBoundaries hx)
    (Submodule.mapQ _ _ (Submodule.inclusion inf_le_right) fun _ hx ↦ imBoundaries_le hx)
    (Submodule.linearMap_qext _ (LinearMap.ext fun y ↦ congrArg Submodule.Quotient.mk
      (Subtype.ext (by
        obtain ⟨w, hw⟩ := y.2.1
        change toLin (e.f r) y.1 = y.1
        rw [← hw, toLin_e_e he]))))
    (Submodule.linearMap_qext _ (LinearMap.ext fun x ↦ (Submodule.Quotient.eq _).mpr
      (Submodule.mem_sup_right (by
        change toLin (e.f r) (toLin (e.f r) x.1 - x.1) = 0
        rw [map_sub, toLin_e_e he, sub_self]))))

@[simp]
lemma karHomologyEquiv_mk (he : e ≫ e = e) (x : cycles E r) :
    karHomologyEquiv r he (Submodule.Quotient.mk x) =
      Submodule.Quotient.mk ⟨toLin (e.f r) x, e_mem_imCycles x.2⟩ := rfl

end HSFormal.LTheory.PermRep

namespace HSFormal.LTheory.SymPoincare

open PermRep

variable {G S : Type} [Group G] [MulAction G S] [Fintype S] [DecidableEq S] {N : ℤ}
  (P : SymPoincare (inv G S) N) (m : ℤ)

/-- The middle `H^m(C, p)` (cycles of `C^{N-*}` modulo boundaries and `ker p^*`) is the homology
`H_m(im p^*)` of the image of `p^*`, via `[z] ↦ [p^* z]`. -/
def middleEquiv : P.middle m ≃ₗ[ℚ]
    imHomology (dualComplex (inv G S) N P.C) (dualHom (inv G S) N P.p) m :=
  karHomologyEquiv m (by rw [← dualHom_comp, P.p_idem])

end HSFormal.LTheory.SymPoincare

end
end

end _Consolidated_001

-- Source: HSFormal.Germ
section _Consolidated_002

@[expose] public section

/-!
# The manifold germ `Tⁿ_{m_i} ⊗ CPcell` and its homotopy invariance (cubical modules C5, C7)

The interface `ManifoldGerm` of `HSFormal.Assembly`, realized by the cubical torus model, and the
step `GermHomotopyInvariance` (Lemma 11.1, (11.3)).

* `chartCollapse : Sⁿ → Sⁿ`: `v ↦ v / d(v)` with `d(v) = min 1 ((6 - ‖v‖_∞)/2)`, `∞ ↦ ∞`; the
  identity on the cube `‖v‖_∞ ≤ 4`, `∞` on `‖v‖_∞ ≥ 6`, and it pushes points outwards
  (`‖v‖_∞ ≤ ‖w‖_∞` if `v ↦ w`). Here `‖v‖_∞ = ‖WithLp.ofLp v‖` is the sup norm of the chart
  coordinates.
* `germCollapse n : (ℝ/16ℤ)ⁿ → Sⁿ`: `chartCollapse` of the chart lift `liftVec 16` to
  `[-8, 8)ⁿ`; continuous across the seam (`continuous_comp_liftVec_supNorm`). It equals the chart
  lift on the cube `‖x‖ ≤ 4` (`germCollapse_of_norm_le`; `‖x‖` is the sup norm of the torus,
  `= ‖liftVec x‖_∞`, `norm_ofLp_liftVec`), maps `‖x‖ ≥ 4` into `{‖w‖_∞ ≥ 4} ∪ {∞}`
  (`germCollapse_far`), so control maps that are `∞` on `‖w‖_∞ ≥ 4` see only the lift
  (`comp_germCollapse`); in particular `f̂ ∘ q = FixedData.torusLabel` (`fhatS_germCollapse`).
* `manifoldGerm`: the class in `Lconc_{n+4}(𝒜_1(Sⁿ))` of `W_i = Tⁿ_{m_i} ⊗ CPcell` on
  `(ℝ/16ℤ)ⁿ`, mesh `16/m_i`, `m_i = i + 2` (`germMesh`, `≥ 2` for cell locality, `→ ∞`), the cell
  `σ ⊗ e` labelled by `(c ∘ q)(centre σ)`. The asymptotic category is `cd.A1S` on the nose
  (`scalarHom cd.Cp`, label space `RoundSphere cd.n` with the trivial isometric action), and
  `↑(n + 4) = ↑n + 4 = cd.N` holds by `rfl`, so no relabelling or cast is needed.
* `germHomotopyInvariance : GermHomotopyInvariance manifoldGerm` (from
  `torusCP.cls_eq_of_homotopic`, applied to `c₀ ∘ q ≃ c₁ ∘ q`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal

open Filter Topology OnePoint Metric LTheory Cubical Cubical.BasedComplex

/-! ### The collapse of the chart sphere -/

section ChartCollapse

variable {n : ℕ}

local notation "E" => EuclideanSpace ℝ (Fin n)

theorem norm_ofLp_le_norm (v : E) : ‖WithLp.ofLp v‖ ≤ ‖v‖ :=
  (pi_norm_le_iff_of_nonneg (norm_nonneg v)).2 fun i ↦ PiLp.norm_apply_le v i

/-- The radial factor `d(v) = min 1 ((6 - ‖v‖_∞) / 2)`: `1` on `‖v‖_∞ ≤ 4`, `≤ 0` exactly on
`‖v‖_∞ ≥ 6`. -/
def collapseDen (v : E) : ℝ := min 1 ((6 - ‖WithLp.ofLp v‖) / 2)

theorem continuous_collapseDen : Continuous (collapseDen (n := n)) :=
  continuous_const.min ((continuous_const.sub
    (continuous_norm.comp (PiLp.continuous_ofLp 2 _))).div_const 2)

theorem collapseDen_le_one (v : E) : collapseDen v ≤ 1 := min_le_left _ _

theorem collapseDen_of_le {v : E} (hv : ‖WithLp.ofLp v‖ ≤ 4) : collapseDen v = 1 :=
  min_eq_left (by linarith)

theorem collapseDen_pos_iff {v : E} : 0 < collapseDen v ↔ ‖WithLp.ofLp v‖ < 6 := by
  rw [collapseDen, lt_min_iff]
  constructor
  · rintro ⟨-, h⟩; linarith
  · intro h; exact ⟨one_pos, by linarith⟩

/-- **The collapse `Sⁿ → Sⁿ`**: `v ↦ v / d(v)` on `‖v‖_∞ < 6`, `∞` elsewhere. -/
def chartCollapse : C(OnePoint E, OnePoint E) where
  toFun z := z.elim ∞ fun v ↦ divOrInfty (collapseDen v) v
  continuous_toFun := by
    refine continuous_elim (continuous_divOrInfty continuous_collapseDen continuous_id
      fun v hv h0 ↦ ?_) fun s hs ↦ ?_
    · subst h0
      have : 0 < collapseDen (0 : E) := collapseDen_pos_iff.2 (by simp)
      linarith
    · have hK : IsCompact (WithLp.toLp 2 '' closedBall (0 : Fin n → ℝ) 6 : Set E) :=
        (isCompact_closedBall _ _).image (PiLp.continuous_toLp 2 _)
      refine ⟨_, hK.isClosed, hK, fun v hv ↦ ?_⟩
      have h6 : 6 ≤ ‖WithLp.ofLp v‖ := by
        by_contra h
        exact hv ⟨WithLp.ofLp v, mem_closedBall_zero_iff.2 (not_le.1 h).le, rfl⟩
      rw [divOrInfty_of_nonpos (not_lt.1 (mt collapseDen_pos_iff.1 (not_lt.2 h6)))]
      exact mem_of_mem_nhds hs

@[simp]
theorem chartCollapse_infty : chartCollapse (n := n) ∞ = ∞ := rfl

theorem chartCollapse_coe (v : E) :
    chartCollapse (v : OnePoint E) = divOrInfty (collapseDen v) v := rfl

/-- The collapse is the identity on the cube `‖v‖_∞ ≤ 4`. -/
theorem chartCollapse_coe_of_le {v : E} (hv : ‖WithLp.ofLp v‖ ≤ 4) :
    chartCollapse (v : OnePoint E) = v := by
  rw [chartCollapse_coe, collapseDen_of_le hv, divOrInfty_of_pos one_pos, inv_one, one_smul]

/-- The collapse is `∞` on `‖v‖_∞ ≥ 6`. -/
theorem chartCollapse_coe_of_ge {v : E} (hv : 6 ≤ ‖WithLp.ofLp v‖) :
    chartCollapse (v : OnePoint E) = ∞ := by
  rw [chartCollapse_coe, divOrInfty_of_nonpos (not_lt.1 (mt collapseDen_pos_iff.1 (not_lt.2 hv)))]

/-- The collapse pushes points outwards: `v ↦ w` implies `‖v‖_∞ ≤ ‖w‖_∞`. -/
theorem norm_le_of_chartCollapse_eq {v w : E} (h : chartCollapse (v : OnePoint E) = w) :
    ‖WithLp.ofLp v‖ ≤ ‖WithLp.ofLp w‖ := by
  rw [chartCollapse_coe] at h
  rcases lt_or_ge 0 (collapseDen v) with hd | hd
  · rw [divOrInfty_of_pos hd, OnePoint.coe_eq_coe] at h
    subst h
    rw [WithLp.ofLp_smul, norm_smul, Real.norm_of_nonneg (inv_nonneg.2 hd.le)]
    exact le_mul_of_one_le_left (norm_nonneg _) (one_le_inv₀ hd |>.2 (collapseDen_le_one v))
  · rw [divOrInfty_of_nonpos hd] at h
    exact absurd h.symm (OnePoint.coe_ne_infty w)

/-- `{‖v‖_∞ ≥ 4}` is mapped into `{‖w‖_∞ ≥ 4} ∪ {∞}`. -/
theorem chartCollapse_far {v : E} (hv : 4 ≤ ‖WithLp.ofLp v‖) :
    chartCollapse (v : OnePoint E) = ∞ ∨
      ∃ w : E, chartCollapse (v : OnePoint E) = w ∧ 4 ≤ ‖WithLp.ofLp w‖ := by
  induction h : chartCollapse (v : OnePoint E) using OnePoint.rec with
  | infty => exact .inl rfl
  | coe w => exact .inr ⟨w, rfl, hv.trans (norm_le_of_chartCollapse_eq h)⟩

/-- A map that is constant on `{‖w‖_∞ ≥ 4} ∪ {∞}` does not see the collapse. -/
theorem comp_chartCollapse {Z : Type*} (c : OnePoint E → Z)
    (hc : ∀ w : E, 4 ≤ ‖WithLp.ofLp w‖ → c w = c ∞) (z : OnePoint E) :
    c (chartCollapse z) = c z := by
  induction z using OnePoint.rec with
  | infty => rfl
  | coe v =>
    rcases le_or_gt ‖WithLp.ofLp v‖ 4 with hv | hv
    · rw [chartCollapse_coe_of_le hv]
    · rw [hc v hv.le]
      rcases chartCollapse_far hv.le with h | ⟨w, h, hw⟩
      · rw [h]
      · rw [h, hc w hw]

end ChartCollapse

/-! ### Chart lifts across the seam, sup-norm version -/

section Lift

variable (L : ℝ) [Fact (0 < L)] {n : ℕ}

/-- The sup norm of the lift is the sup norm on the torus. -/
theorem norm_ofLp_liftVec (x : Fin n → AddCircle L) : ‖WithLp.ofLp (liftVec L x)‖ = ‖x‖ := by
  have h : ∀ i, ‖WithLp.ofLp (liftVec L x) i‖ = ‖x i‖ := fun i ↦ by
    rw [← abs_liftHalf, ← Real.norm_eq_abs]; rfl
  refine le_antisymm ((pi_norm_le_iff_of_nonneg (norm_nonneg x)).2 fun i ↦ ?_)
    ((pi_norm_le_iff_of_nonneg (norm_nonneg _)).2 fun i ↦ ?_)
  · rw [h]; exact norm_le_pi_norm x i
  · rw [← h]; exact norm_le_pi_norm _ i

/-- **Labels across the seam, sup-norm version** of `continuous_comp_liftVec`: a continuous map on
`Sⁿ = OnePoint ℝⁿ` that is constant on `‖v‖_∞ ≥ r`, `r < L/2`, gives a continuous label on
`(ℝ/Lℤ)ⁿ` through the lift. -/
theorem continuous_comp_liftVec_supNorm {Z : Type*} [TopologicalSpace Z]
    {F : OnePoint (EuclideanSpace ℝ (Fin n)) → Z} (hF : Continuous F) {r : ℝ} (hr : r < L / 2)
    (hconst : ∀ v : EuclideanSpace ℝ (Fin n), r ≤ ‖WithLp.ofLp v‖ → F v = F ∞) :
    Continuous fun x ↦ F (liftVec L x : EuclideanSpace ℝ (Fin n)) := by
  have hL : (0 : ℝ) < L := Fact.out
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  rcases lt_or_ge r ‖x‖ with hx | hx
  · have hev : ∀ᶠ y in 𝓝 x, F (liftVec L y : EuclideanSpace ℝ (Fin n)) = F ∞ := by
      filter_upwards [continuous_norm.continuousAt.eventually (lt_mem_nhds hx)] with y hy
      exact hconst _ (by rw [norm_ofLp_liftVec]; exact hy.le)
    exact (continuousAt_const (y := F ∞)).congr (hev.mono fun _ h ↦ h.symm)
  · have hseam : ∀ i, x i ≠ ((-(L / 2) : ℝ) : AddCircle L) := fun i hi ↦ by
      have hnorm : ‖x i‖ = L / 2 := by
        rw [hi, (AddCircle.norm_coe_eq_abs_iff L hL.ne').mpr (by
          rw [abs_neg, abs_of_pos hL, abs_of_pos (by linarith)]), abs_neg,
          abs_of_pos (by linarith)]
      linarith [norm_le_pi_norm x i]
    have h₁ : ∀ i, ContinuousAt (fun y : Fin n → AddCircle L ↦ liftHalf L (y i)) x := fun i ↦
      (continuous_subtypeVal.continuousAt.comp
        (AddCircle.continuousAt_equivIco L _ (hseam i))).comp
        (f := fun y : Fin n → AddCircle L ↦ y i) (continuous_apply i).continuousAt
    have h : ContinuousAt (liftVec L) x :=
      (PiLp.continuous_toLp 2 _).continuousAt.comp (continuousAt_pi.mpr h₁)
    exact hF.continuousAt.comp (OnePoint.continuous_coe.continuousAt.comp h)

end Lift

/-! ### The torus-to-sphere collapse `q` -/

section GermCollapse

variable (n : ℕ)

/-- **The collapse `q : (ℝ/16ℤ)ⁿ → Sⁿ`**: the chart lift to `[-8, 8)ⁿ` followed by
`chartCollapse`; the identity of the chart on the cube `‖x‖ ≤ 4`, `∞` on `‖x‖ ≥ 6`. -/
def germCollapse : C(Fin n → AddCircle (16 : ℝ), RoundSphere n) where
  toFun x := RoundSphere.toOnePoint.symm (chartCollapse (liftVec 16 x : OnePoint _))
  continuous_toFun := RoundSphere.toOnePoint.symm.continuous.comp <|
    continuous_comp_liftVec_supNorm 16 chartCollapse.continuous (r := 6) (by norm_num)
      fun _ hv ↦ chartCollapse_coe_of_ge hv

variable {n}

theorem germCollapse_apply (x : Fin n → AddCircle (16 : ℝ)) :
    germCollapse n x = RoundSphere.toOnePoint.symm (chartCollapse (liftVec 16 x : OnePoint _)) :=
  rfl

/-- `q` is the chart lift on the cube `‖x‖ ≤ 4` of the torus. -/
theorem germCollapse_of_norm_le {x : Fin n → AddCircle (16 : ℝ)} (hx : ‖x‖ ≤ 4) :
    germCollapse n x = RoundSphere.toOnePoint.symm (liftVec 16 x : OnePoint _) := by
  rw [germCollapse_apply, chartCollapse_coe_of_le (by rwa [norm_ofLp_liftVec])]

/-- `q = ∞` on `‖x‖ ≥ 6`. -/
theorem germCollapse_of_le_norm {x : Fin n → AddCircle (16 : ℝ)} (hx : 6 ≤ ‖x‖) :
    germCollapse n x = RoundSphere.infty := by
  rw [germCollapse_apply, chartCollapse_coe_of_ge (by rwa [norm_ofLp_liftVec])]; rfl

/-- `q` pushes outwards: `q x = w` implies `‖x‖ ≤ ‖w‖_∞`. -/
theorem norm_le_of_germCollapse_eq {x : Fin n → AddCircle (16 : ℝ)} {w : EuclideanSpace ℝ (Fin n)}
    (h : germCollapse n x = RoundSphere.toOnePoint.symm (w : OnePoint _)) :
    ‖x‖ ≤ ‖WithLp.ofLp w‖ := by
  rw [← norm_ofLp_liftVec 16]
  exact norm_le_of_chartCollapse_eq h

/-- `q x = w` with `‖w‖_∞ ≤ 4` forces `x` into the cube, with lift `w`. -/
theorem liftVec_eq_of_germCollapse_eq {x : Fin n → AddCircle (16 : ℝ)}
    {w : EuclideanSpace ℝ (Fin n)}
    (h : germCollapse n x = RoundSphere.toOnePoint.symm (w : OnePoint _))
    (hw : ‖WithLp.ofLp w‖ ≤ 4) : ‖x‖ ≤ 4 ∧ liftVec 16 x = w := by
  have hx := (norm_le_of_germCollapse_eq h).trans hw
  refine ⟨hx, ?_⟩
  rw [germCollapse_of_norm_le hx] at h
  exact OnePoint.coe_injective (RoundSphere.toOnePoint.symm.injective h)

/-- `q` maps `‖x‖ ≥ 4` into `{‖w‖_∞ ≥ 4} ∪ {∞}`. -/
theorem germCollapse_far {x : Fin n → AddCircle (16 : ℝ)} (hx : 4 ≤ ‖x‖) :
    germCollapse n x = RoundSphere.infty ∨ ∃ w : EuclideanSpace ℝ (Fin n),
      germCollapse n x = RoundSphere.toOnePoint.symm (w : OnePoint _) ∧ 4 ≤ ‖WithLp.ofLp w‖ :=
  chartCollapse_far (by rwa [norm_ofLp_liftVec])

/-- A control map that is constant on `{‖w‖_∞ ≥ 4} ∪ {∞}` sees only the chart lift: `c ∘ q` is
`c ∘ lift`. -/
theorem comp_germCollapse {Z : Type*} (c : RoundSphere n → Z)
    (hc : ∀ w : EuclideanSpace ℝ (Fin n), 4 ≤ ‖WithLp.ofLp w‖ →
      c (RoundSphere.toOnePoint.symm (w : OnePoint _)) = c RoundSphere.infty)
    (x : Fin n → AddCircle (16 : ℝ)) :
    c (germCollapse n x) = c (RoundSphere.toOnePoint.symm (liftVec 16 x : OnePoint _)) :=
  comp_chartCollapse (fun z ↦ c (RoundSphere.toOnePoint.symm z)) hc _

end GermCollapse

/-- `f̂ ∘ q = FixedData.torusLabel`: `f̂ = ∞` on `‖v‖ ≥ 2`, hence on `‖v‖_∞ ≥ 4`. -/
theorem FixedData.fhatS_germCollapse {p : ℕ} [Fact p.Prime] {n : ℕ} {M : Type*}
    [TopologicalSpace M] [AddAction ℤ_[p] M] [ContinuousVAdd ℤ_[p] M] [LocallyCompactSpace M]
    [FirstCountableTopology M] (d : FixedData p n M) (x : Fin n → AddCircle (16 : ℝ)) :
    d.fhatS (germCollapse n x) = d.torusLabel x :=
  comp_germCollapse d.fhatS (fun w hw ↦ by
    change d.fhat w = ∞
    rw [d.fhat_coe, ite_eq_right (not_lt.2 (by linarith [norm_ofLp_le_norm w]))]) x

/-! ### The manifold germ -/

/-- The mesh sequence `m_i = i + 2` of the germ: `≥ 2` (cell locality, `torusCP.local`) and
`→ ∞`. -/
def germMesh (i : ℕ) : ℕ := i + 2

instance (i : ℕ) : NeZero (germMesh i) := ⟨Nat.succ_ne_zero _⟩

theorem two_le_germMesh (i : ℕ) : 2 ≤ germMesh i := Nat.le_add_left 2 i

theorem tendsto_germMesh : Tendsto germMesh atTop atTop :=
  tendsto_add_atTop_nat 2

/-- The germ `W_i = Tⁿ_{m_i} ⊗ CPcell` labelled by `(c ∘ q)(centre σ)` is controlled over `Sⁿ`. -/
theorem germ_isControlledDuality (n : ℕ) (c : C(RoundSphere n, RoundSphere n)) :
    IsControlledDuality (fun i ↦ torusCP.duality (germMesh i) n)
      fun i σ ↦ c (germCollapse n (torus.center 16 (germMesh i) n σ.1)) :=
  (torusCP.isControlledDuality 16 n tendsto_germMesh).comp
    (CompactSpace.uniformContinuous_of_continuous (c.comp (germCollapse n)).continuous)

/-- **The manifold germ** (`ManifoldGerm`): the class in `Lconc_{n+4}(𝒜_1(Sⁿ))` of the cubical
torus model `W_i = Tⁿ_{m_i} ⊗ CPcell` on `(ℝ/16ℤ)ⁿ`, `m_i = i + 2` (mesh `16/m_i`), with the
torus Serre cap tensored with the duality of `CPcell`, the cell `σ ⊗ e` labelled by
`(c ∘ q)(centre σ)`, `q = germCollapse`. -/
def manifoldGerm : ManifoldGerm := fun _ cd c ↦
  Lconc.cls ((germ_isControlledDuality cd.n c).toAsymptotic (scalarHom cd.Cp))

theorem manifoldGerm_def {p : ℕ} (cd : ControlData p) (c : C(RoundSphere cd.n, RoundSphere cd.n)) :
    manifoldGerm cd c =
      Lconc.cls ((germ_isControlledDuality cd.n c).toAsymptotic (scalarHom cd.Cp)) :=
  rfl

/-- **S10: Lemma 11.1 and (11.3)** for the cubical germ: homotopic control maps `c₀ ≃ c₁` give
homotopic labels `c₀ ∘ q ≃ c₁ ∘ q` on the torus, hence equal classes
(`torusCP.cls_eq_of_homotopic`). -/
theorem germHomotopyInvariance : GermHomotopyInvariance manifoldGerm := by
  intro p _ cd c₀ c₁ h
  have := torusCP.cls_eq_of_homotopic (scalarHom cd.Cp) 16 cd.n tendsto_germMesh
    (h.comp (ContinuousMap.Homotopic.refl (germCollapse cd.n)))
  rw [manifoldGerm_def, manifoldGerm_def]
  exact this

/-- The germ of `f̂` for the control data of the fixed data is labelled by
`FixedData.torusLabel ∘ centre` (`f̂ ∘ q = f̂ ∘ lift`). -/
theorem FixedData.manifoldGerm_fhatS {p : ℕ} [Fact p.Prime] {n : ℕ} {M : Type*}
    [TopologicalSpace M] [AddAction ℤ_[p] M] [ContinuousVAdd ℤ_[p] M] [LocallyCompactSpace M]
    [FirstCountableTopology M] (d : FixedData p n M) :
    manifoldGerm d.control d.fhatS =
      Lconc.cls (((torusCP.isControlledDuality 16 n tendsto_germMesh).comp
        (CompactSpace.uniformContinuous_of_continuous d.continuous_torusLabel)).toAsymptotic
          (scalarHom d.Cp)) :=
  IsControlledDuality.cls_toAsymptotic_congr _ _ _
    (funext fun _ ↦ funext fun _ ↦ d.fhatS_germCollapse _)

end HSFormal

end
end

end _Consolidated_002
