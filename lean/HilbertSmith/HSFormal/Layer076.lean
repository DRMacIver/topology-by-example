/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Layer040
public import HSFormal.Layer049
public import HSFormal.Layer059
public import HSFormal.Layer063
public import HSFormal.Layer064
public import HSFormal.Layer066
public import HSFormal.Layer067
public import HSFormal.Layer069

/-!
# `HSFormal.Layer076`

DAG-level consolidated bundle of 2 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HSFormal.Cubical.EndClass
section _Consolidated_001

@[expose] public section

/-!
# The end class `[pt ⊗ CPcell]` and `σ_tail = 1` (manuscript (11.5), §12; S12a)

The last stage of the cube-cut iteration (`CubeCutSteps.last`, `PinchSignature.lean`): the class
of the constant sequence `pt ⊗ CPcell`, pushed to `𝒜_1(pt)` (scalar group `scalarHom H`), has
`σ_tail = 1`, for every `LowerLTheory`.

* `ControlledSeq.cpConst ℓ` / `cpConstDuality ℓ`: the constant sequence `CPcell` over `Y`, all
  cells of the `i`-th term at `ℓ i`, with `CPcell.duality` at every index.
* `SymDuality.symPoincare_map_forgetControl`: forgetting control of a chain model is the chain
  model with labels at the point (`toPt`), by `rfl`.
* `FreeQG.evalFactorIso`: `evalQG i ≫ factorFS i ≅ factor i` (unitary); `factorIsometry`: the
  `i`-th factor of a chain model over the point is the based realization (`matRealization`) of
  its `i`-th term in `Free(ℚ) = PermRep Unit Unit`.
* `SymDuality.basedSig`: the ordinary signature of a based `4`-dimensional symmetric duality;
  `CPcell.basedSig_duality : σ(CPcell) = 1` (`cpSymPoincare_unit_sign₄_one`), invariance under
  bijections of cells (`basedSig_eq_of_equiv`).
* **`σtail_forgetControl_symPoincare`**: `σ_tail` of a chain model over any `Y`, pushed to the
  point, is the germ of the signatures of its terms (`toPoint`, `σtail_toPoint`, `coord_cls`).
* **`endClass`**, **`σtail_endClass`** (`= 1`), **`endClass_isSignTail`**, and the forms used at
  the last stage of `CubeCutSteps`: `isSignTail_σtail_map_forgetControl(_cpConst)`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal.Cubical

open Filter Matrix CategoryTheory HSFormal.LTheory HSFormal.Compression AsymptoticCategory

namespace BasedComplex

/-- Every action on a point is isometric. -/
instance EndClass.isIsometricSMul_punit (H : Type*) [SMul H PUnit] [PseudoEMetricSpace PUnit] :
    IsIsometricSMul H PUnit := ⟨fun _ ↦ isometry_subsingleton⟩

namespace ControlledSeq

/-- Over a point every matrix sequence is controlled. -/
theorem PropTendsto.punit {C D : ℕ → BasedComplex} (u : ∀ i, Matrix (D i).X (C i).X ℚ)
    (a : ∀ i, (C i).X → PUnit.{1}) (b : ∀ i, (D i).X → PUnit.{1}) : PropTendsto u a b :=
  tendsto_zero_of_forall_eq_zero fun _ ↦ prop_punit _ _ _

variable {Y : Type} [PseudoEMetricSpace Y]

/-- Forgetting the control of a sequence: the same complexes, labelled by the point. -/
def toPt (A : ControlledSeq Y) : ControlledSeq PUnit.{1} where
  C := A.C
  label _ _ := PUnit.unit
  tendsto_d := PropTendsto.punit _ _ _

variable {A : ControlledSeq Y} {N : ℕ} {hN : A.DimLE N}

/-- The same symmetric duality on the sequence with forgotten control. -/
def SymDuality.toPt (P : A.SymDuality N hN) : A.toPt.SymDuality N hN :=
  SymDuality.ofSeq P.term (PropTendsto.punit _ _ _) (PropTendsto.punit _ _ _)
    (PropTendsto.punit _ _ _) (PropTendsto.punit _ _ _)

/-- Matrix sequences between cells all labelled by the same point `ℓ i` have propagation `0`. -/
theorem PropTendsto.const {C D : ℕ → BasedComplex} (u : ∀ i, Matrix (D i).X (C i).X ℚ)
    (ℓ : ℕ → Y) : PropTendsto u (fun i (_ : (C i).X) ↦ ℓ i) (fun i (_ : (D i).X) ↦ ℓ i) :=
  tendsto_zero_of_forall_eq_zero fun _ ↦
    le_antisymm (prop_le_iff.mpr fun _ _ _ ↦ by simp only [edist_self, Std.le_refl]) bot_le

/-- **The constant sequence `pt ⊗ CPcell`** over `Y`, all cells of the `i`-th term at `ℓ i`. -/
def cpConst (ℓ : ℕ → Y) : ControlledSeq Y where
  C _ := CPcell
  label i _ := ℓ i
  tendsto_d := PropTendsto.const _ ℓ

theorem cpConst_dimLE (ℓ : ℕ → Y) : (cpConst ℓ).DimLE 4 := fun _ ↦ CPcell.dimLE

/-- Its symmetric duality, `CPcell.duality` at every index. -/
def cpConstDuality (ℓ : ℕ → Y) : (cpConst ℓ).SymDuality 4 (cpConst_dimLE ℓ) :=
  SymDuality.ofSeq (fun _ ↦ CPcell.duality) (PropTendsto.const _ ℓ) (PropTendsto.const _ ℓ)
    (PropTendsto.const _ ℓ) (PropTendsto.const _ ℓ)

variable {H : Type} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  (π : ∀ i, G i →* H) [MulAction H Y] [IsIsometricSMul H Y]

/-- Forgetting control on the controlled Poincaré complex of a chain model. -/
theorem SymDuality.symPoincare_map_forgetControl (P : A.SymDuality N hN) :
    (P.symPoincare π).map (forgetControl π Y) = P.toPt.symPoincare π :=
  rfl

end ControlledSeq

end BasedComplex
end HSFormal.Cubical

/-! ### The `i`-th factor through the coordinate projection -/

namespace HSFormal.LTheory.FreeQG

open CategoryTheory AsymptoticObject

variable {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)] [∀ i, DecidableEq (G i)]

lemma factor_map_idem_self (M : prodFreeQG G) (i : ℕ) :
    (factor G i).F.map (idem M {i}) = 𝟙 _ := by
  classical
  refine PermRep.hom_ext ?_
  change (idem M {i}).1 i = _
  rw [idem_val, ite_eq_left (Set.mem_singleton i)]
  exact one_eq_one

/-- The coordinate projection followed by the factor `L^p_*(ℚ[Gᵢ]) → Free(ℚ[Gᵢ])` is unitarily
isomorphic to the `i`-th factor itself (via `inc`/`prj`). -/
def evalFactorIso (i : ℕ) :
    InvCat.UnitaryIso (evalQG G i ≫ factorFS G i) (factor G i) where
  iso := NatIso.ofComponents (fun M ↦
    { hom := (factor G i).F.map (inc M {i})
      inv := (factor G i).F.map (prj M {i})
      hom_inv_id := by
        erw [← CategoryTheory.Functor.map_comp, inc_prj]; exact (factor G i).F.map_id _
      inv_hom_id := by
        erw [← CategoryTheory.Functor.map_comp, prj_inc, factor_map_idem_self] })
    fun {M N} f ↦ by
      change (factor G i).F.map (inc M {i} ≫ f ≫ prj N {i}) ≫ (factor G i).F.map (inc N {i}) =
        (factor G i).F.map (inc M {i}) ≫ (factor G i).F.map f
      rw [← CategoryTheory.Functor.map_comp, ← CategoryTheory.Functor.map_comp, Category.assoc,
        Category.assoc, prj_inc, ← idem_comm, ← Category.assoc, inc_idem]
  star_hom M := by
    change (PermRep.invCat (G i) (G i)).inv.star ((factor G i).F.map (inc M {i})) =
      (factor G i).F.map (prj M {i})
    rw [← (factor G i).map_star, star_inc]

end HSFormal.LTheory.FreeQG

/-! ### The factors of a sequence over a point are the based realizations -/

namespace HSFormal.Cubical.BasedComplex.ControlledSeq

open CategoryTheory HSFormal.LTheory HSFormal.LTheory.FreeQG HSFormal.Compression
open scoped Kronecker

/-- The trivial homomorphisms `Unit →* Unit` of `∏ᵢ Free(ℚ)`. -/
abbrev πpt : ∀ _ : ℕ, Unit →* Unit := fun _ ↦ 1

variable {A B : ControlledSeq PUnit.{1}}

/-- The `i`-th factor of a controlled matrix sequence over a point is the based realization
`blk u_i ⊗ 1` of its `i`-th term in `Free(ℚ) = PermRep Unit Unit`. -/
theorem factor_map_hom (u : ∀ i, Matrix (B.C i).X (A.C i).X ℚ) (hu : PropTendsto u A.label B.label)
    (r r' : ℤ) (i : ℕ) :
    (factor (fun _ ↦ Unit) i).F.map (hom πpt u hu r r') =
      (PermRep.matRealization Unit Unit).mat (MatRealization.blk (u i)
        (fun σ ↦ ((A.C i).deg σ : ℤ) = r) fun σ ↦ ((B.C i).deg σ : ℤ) = r') := by
  refine PermRep.hom_ext ?_
  ext ⟨k, ⟨⟩⟩ ⟨k', ⟨⟩⟩
  change (hom πpt u hu r r').1 i (k, ()) (k', ()) = PermRep.kronOne Unit _ (k, ()) (k', ())
  simp only [hom_val, PUnit.one_eq, block, cellEquiv, sheet_apply, ↓reduceIte,
      Matrix.submatrix_apply, PermRep.kronOne, Matrix.submatrix_submatrix,
      Matrix.kroneckerMap_apply, Function.comp_apply, Matrix.one_apply_eq, mul_one]

variable {N : ℕ} {hN : A.DimLE N}

/-- The controlled Poincaré complex of a chain model over a point, as a complex over
`∏ᵢ Free(ℚ)`. -/
abbrev SymDuality.prodSymPoincare (P : A.SymDuality N hN) :
    SymPoincare (prodFreeQG fun _ ↦ Unit).inv N :=
  P.symPoincareObj πpt

lemma SymDuality.prodSymPoincare_map_factor_p (P : A.SymDuality N hN) (i : ℕ) :
    (P.prodSymPoincare.map (factor (fun _ ↦ Unit) i)).p = 𝟙 _ := by
  ext r : 1
  exact (factor (fun _ ↦ Unit) i).F.map_id _

/-- **The `i`-th factor** of the controlled Poincaré complex of a chain model over a point is the
based realization of its `i`-th term in `Free(ℚ)` (identity components). -/
def SymDuality.factorIsometry (P : A.SymDuality N hN) (i : ℕ) :
    (P.prodSymPoincare.map (factor (fun _ ↦ Unit) i)).HomotopyIsometry
      ((PermRep.matRealization Unit Unit).symPoincare (P.term i)) := by
  let e : (P.prodSymPoincare.map (factor (fun _ ↦ Unit) i)).C ≅
      ((PermRep.matRealization Unit Unit).symPoincare (P.term i)).C :=
    HomologicalComplex.Hom.isoOfComponents (fun r ↦ Iso.refl _) fun r r' _ ↦ by
      change 𝟙 _ ≫ (PermRep.matRealization Unit Unit).mat _ =
        (factor _ i).F.map (hom πpt _ A.tendsto_d r r') ≫ 𝟙 _
      erw [factor_map_hom, Category.id_comp, Category.comp_id]
  have hp := P.prodSymPoincare_map_factor_p i
  have hp' : ((PermRep.matRealization Unit Unit).symPoincare (P.term i)).p = 𝟙 _ := rfl
  refine SymPoincare.HomotopyIsometry.ofEq e.hom e.inv ?_ ?_ ?_ ?_ ?_
  · rw [hp, hp', Category.id_comp, Category.comp_id]
  · rw [hp, hp', Category.id_comp, Category.comp_id]
  · rw [e.hom_inv_id, hp]
  · rw [e.inv_hom_id, hp']
  · ext r : 1
    change (PermRep.inv Unit Unit).star (𝟙 _) ≫ (factor _ i).F.map ((dualityMap πpt hN P.hom).f r) ≫
      𝟙 _ = ((PermRep.matRealization Unit Unit).dualityMap (P.term i).hom).f r
    erw [(PermRep.inv Unit Unit).star_id, Category.id_comp, Category.comp_id, dualityMap_f,
      MatRealization.dualityMap_f, factor_map_hom]
    rfl

end HSFormal.Cubical.BasedComplex.ControlledSeq

/-! ### `σ_tail` of a chain model over a point -/

namespace HSFormal.Cubical.BasedComplex

open HSFormal.LTheory

/-- The ordinary signature of a based `4`-dimensional symmetric duality, i.e. of its realization
in `Free(ℚ) = PermRep Unit Unit`. -/
def SymDuality.basedSig {C : BasedComplex} {hC : C.DimLE 4} (D : SymDuality C 4 hC) : ℤ :=
  PermRep.sigHom 2 (by norm_num) even_two
    (Lconc.cls ((PermRep.matRealization Unit Unit).symPoincare D))

/-- `σ(CPcell) = 1`. -/
theorem CPcell.basedSig_duality : CPcell.duality.basedSig = 1 := by
  apply Int.cast_injective (α := ℂ)
  rw [SymDuality.basedSig, ← PermRep.signHom_apply_one, PermRep.signHom_cls, Int.cast_one]
  exact PermRep.cpSymPoincare_unit_sign₄_one

end HSFormal.Cubical.BasedComplex

/-! ### Invariance of the based signature under bijections of cells -/

namespace HSFormal.Cubical

open Matrix CategoryTheory HSFormal.Compression HSFormal.LTheory

namespace BasedComplex

variable {C C' : BasedComplex}

/-- The permutation matrix `e_* : ℚ^{C.X} → ℚ^{C'.X}` of a bijection of cells. -/
def permMat (e : C.X ≃ C'.X) : Matrix C'.X C.X ℚ := Matrix.of fun a b ↦ if a = e b then 1 else 0

theorem mul_permMat (e : C.X ≃ C'.X) {κ : Type*} (M : Matrix κ C'.X ℚ) :
    M * permMat e = Matrix.of fun a b ↦ M a (e b) := by
  ext a b; simp only [permMat, Matrix.mul_apply, of_apply, mul_ite, mul_one, mul_zero,
      Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte]

theorem permMat_mul (e : C.X ≃ C'.X) {κ : Type*} (M : Matrix C.X κ ℚ) :
    permMat e * M = Matrix.of fun a b ↦ M (e.symm a) b := by
  ext a b
  simp only [permMat, Matrix.mul_apply, of_apply, ite_mul, one_mul, zero_mul]
  rw [Finset.sum_eq_single (e.symm a) (fun x _ hx ↦ ite_eq_right fun h ↦ hx (by simp [h]))
    (by simp), ite_eq_left (e.apply_symm_apply a).symm]

theorem permMat_transpose (e : C.X ≃ C'.X) : (permMat e)ᵀ = permMat e.symm := by
  ext a b; simp only [permMat, transpose_apply, of_apply, Equiv.eq_symm_apply, eq_comm]

/-- The based isomorphism of a degree- and boundary-preserving bijection of cells. -/
def Hom.ofEquiv (e : C.X ≃ C'.X) (hdeg : ∀ σ, C'.deg (e σ) = C.deg σ)
    (hd : ∀ σ τ, C'.d (e σ) (e τ) = C.d σ τ) : Hom C C' where
  f := permMat e
  deg0 σ τ h := by
    obtain rfl : σ = e τ := by by_contra h'; exact h (by simp [permMat, h'])
    simp only [hdeg, add_zero]
  comm := by
    rw [mul_permMat, permMat_mul]
    ext a b
    simp only [of_apply]
    rw [← hd, e.apply_symm_apply]

end BasedComplex
end HSFormal.Cubical

namespace HSFormal.Cubical.MatRealization

open CategoryTheory Matrix HSFormal.Compression HSFormal.LTheory BasedComplex

universe v u

variable {V : Type u} [Category.{v} V] [Preadditive V] {J : StrictInvolution V}
  (R : MatRealization J) {N : ℕ} {C C' : BasedComplex} {hC : C.DimLE N} {hC' : C'.DimLE N}

/-- A based isomorphism `F` (exact inverse `G`) with `F φ Fᵀ = φ'` realizes to a homotopy
isometry of the realized symmetric Poincaré complexes. -/
def symPoincareIsometry (D : SymDuality C N hC) (D' : SymDuality C' N hC') (F : Hom C C')
    (G : Hom C' C) (hGF : G.f * F.f = 1) (hFG : F.f * G.f = 1)
    (hφ : F.f * D.hom.f * F.fᵀ = D'.hom.f) :
    (R.symPoincare D).HomotopyIsometry (R.symPoincare D') :=
  SymPoincare.HomotopyIsometry.ofEq (R.hom F) (R.hom G)
    (by change 𝟙 _ ≫ R.hom F ≫ 𝟙 _ = _; simp only [Category.comp_id, Category.id_comp])
    (by change 𝟙 _ ≫ R.hom G ≫ 𝟙 _ = _; simp only [Category.comp_id, Category.id_comp])
    (by erw [← R.hom_comp, show G.comp F = Hom.id C from Hom.ext hGF, R.hom_id]; rfl)
    (by erw [← R.hom_comp, show F.comp G = Hom.id C' from Hom.ext hFG, R.hom_id]; rfl)
    (by
      ext r
      simp only [HomologicalComplex.comp_f, dualHom_f, symPoincare_φ, dualityMap_f, hom_f,
        R.star_mat, blk_transpose]
      erw [← R.mat_mul, ← R.mat_mul, blk_mul _ _ fun κ σ h hσ ↦ ?_, blk_mul _ _ fun κ σ h hσ ↦ ?_,
        ← hφ, Matrix.mul_assoc]
      · have h₁ := F.deg0 σ κ h
        change (C'.deg σ : ℤ) = _ at hσ
        change (C.deg κ : ℤ) = _
        omega
      · have h₁ : (C.deg κ : ℤ) = ((N - C.deg σ : ℕ) : ℤ) + 0 := D.hom.deg0 κ σ h
        have h₂ := hC σ
        change (C.deg σ : ℤ) = _ at hσ
        change (C.deg κ : ℤ) = _
        omega)

end HSFormal.Cubical.MatRealization

namespace HSFormal.Cubical.BasedComplex

open Matrix HSFormal.LTheory

variable {C C' : BasedComplex}

theorem permMat_symm_mul (e : C.X ≃ C'.X) : permMat e.symm * permMat e = 1 := by
  rw [permMat_mul]
  ext a b
  simp only [permMat, Equiv.symm_symm, of_apply, e.injective.eq_iff, Matrix.one_apply]

/-- **Invariance of the based signature** under a bijection of cells preserving degrees, boundary
and duality. -/
theorem SymDuality.basedSig_eq_of_equiv {hC : C.DimLE 4} {hC' : C'.DimLE 4}
    (D : SymDuality C 4 hC) (D' : SymDuality C' 4 hC') (e : C.X ≃ C'.X)
    (hdeg : ∀ σ, C'.deg (e σ) = C.deg σ) (hd : ∀ σ τ, C'.d (e σ) (e τ) = C.d σ τ)
    (hφ : ∀ σ τ, D'.hom.f (e σ) (e τ) = D.hom.f σ τ) : D'.basedSig = D.basedSig := by
  have hdeg' (σ : C'.X) : C.deg (e.symm σ) = C'.deg σ := by
    rw [← hdeg, e.apply_symm_apply]
  have hd' (σ τ : C'.X) : C.d (e.symm σ) (e.symm τ) = C'.d σ τ := by
    rw [← hd, e.apply_symm_apply, e.apply_symm_apply]
  refine (congrArg (PermRep.sigHom 2 (by norm_num) even_two) (Lconc.cls_eq_of_isometry
    ((PermRep.matRealization Unit Unit).symPoincareIsometry D D' (Hom.ofEquiv e hdeg hd)
      (Hom.ofEquiv e.symm hdeg' hd') (permMat_symm_mul e) (by simpa [Hom.ofEquiv] using permMat_symm_mul e.symm)
      ?_))).symm
  have key (M : Matrix C.X C.X ℚ) :
      permMat e * M * (permMat e)ᵀ = of fun a b ↦ M (e.symm a) (e.symm b) := by
    rw [permMat_transpose, mul_permMat, permMat_mul]
    rfl
  refine (key D.hom.f).trans ?_
  ext a b
  rw [of_apply, ← hφ, e.apply_symm_apply, e.apply_symm_apply]

/-- A based symmetric duality isomorphic (by a bijection of cells) to `CPcell` has signature `1`. -/
theorem SymDuality.basedSig_eq_one_of_equiv_CPcell {hC' : C'.DimLE 4} (D' : SymDuality C' 4 hC')
    (e : CPcell.X ≃ C'.X) (hdeg : ∀ σ, C'.deg (e σ) = CPcell.deg σ)
    (hd : ∀ σ τ, C'.d (e σ) (e τ) = CPcell.d σ τ)
    (hφ : ∀ σ τ, D'.hom.f (e σ) (e τ) = CPcell.φ.f σ τ) : D'.basedSig = 1 :=
  (SymDuality.basedSig_eq_of_equiv CPcell.duality D' e hdeg hd hφ).trans CPcell.basedSig_duality

end HSFormal.Cubical.BasedComplex

namespace HSFormal.LTheory.LowerLTheory

open CategoryTheory Filter HSFormal.Cubical HSFormal.Cubical.BasedComplex
  HSFormal.Cubical.BasedComplex.ControlledSeq
  FreeQG AsymptoticCategory

variable (𝕃 : LowerLTheory) {H : Type} [Group H]

/-- **`σ_tail` of a chain model over a point** (scalar group): the sequence of the signatures of
its terms. -/
theorem σtail_symPoincare_pt {A : ControlledSeq PUnit.{1}} {hN : A.DimLE 4}
    (P : A.SymDuality 4 hN) :
    𝕃.σtail (scalarHom H) (𝕃.cls _ 4 (Lconc.cls (P.symPoincare (scalarHom H)))) =
      ((fun i ↦ (P.term i).basedSig : ℕ → ℤ) : Germ atTop ℤ) := by
  have h : P.symPoincare (scalarHom H) = P.prodSymPoincare.map (toPoint _ (scalarHom H)) := rfl
  rw [h, ← Lconc.map_cls, 𝕃.cls_map, σtail_toPoint]
  congr 1
  funext i
  rw [coord_cls, sigAt, AddMonoidHom.comp_apply, ← AddMonoidHom.comp_apply (Lconc.map _),
    ← Lconc.map_comp, Lconc.map_eq_of_unitaryIso (evalFactorIso i), Lconc.map_cls,
    Lconc.cls_eq_of_isometry (P.factorIsometry i)]
  rfl

/-- **`σ_tail` after forgetting control** (scalar group): for the controlled Poincaré complex of
a chain model over any `Y`, pushed to the point, `σ_tail` is the sequence of the signatures of
its terms. -/
theorem σtail_forgetControl_symPoincare {Y : Type} [PseudoEMetricSpace Y] [MulAction H Y]
    [IsIsometricSMul H Y] {A : ControlledSeq Y} {hN : A.DimLE 4} (P : A.SymDuality 4 hN) :
    𝕃.σtail (scalarHom H) (𝕃.map (forgetControl (scalarHom H) Y) 4
        (𝕃.cls _ 4 (Lconc.cls (P.symPoincare (scalarHom H))))) =
      ((fun i ↦ (P.term i).basedSig : ℕ → ℤ) : Germ atTop ℤ) := by
  erw [← 𝕃.cls_map, Lconc.map_cls, P.symPoincare_map_forgetControl, σtail_symPoincare_pt]
  rfl

/-- A chain model over `Y` whose terms have signature `±1` eventually has a sign tail after
forgetting control. -/
theorem isSignTail_σtail_forgetControl {Y : Type} [PseudoEMetricSpace Y] [MulAction H Y]
    [IsIsometricSMul H Y] {A : ControlledSeq Y} {hN : A.DimLE 4} (P : A.SymDuality 4 hN)
    (h : ∀ᶠ i in atTop, IsUnit (P.term i).basedSig) :
    IsSignTail (𝕃.σtail (scalarHom H) (𝕃.map (forgetControl (scalarHom H) Y) 4
        (𝕃.cls _ 4 (Lconc.cls (P.symPoincare (scalarHom H)))))) := by
  rw [σtail_forgetControl_symPoincare]
  exact isSignTail_coe.mpr h

/-! ### The end class `[pt ⊗ CPcell]` -/

variable (H) in
/-- **The end class** `[pt ⊗ CPcell] ∈ L_4(𝒜_1(pt))` of the cube-cut iteration (11.5): the class of
the constant sequence `CPcell` over the point (scalar group `1 → H`). -/
def endClass : 𝕃.L (asymptoticInvCat (scalarHom H) PUnit) 4 :=
  𝕃.cls _ 4 (Lconc.cls ((cpConstDuality fun _ ↦ PUnit.unit).symPoincare (scalarHom H)))

/-- Forgetting the control of the constant sequence `pt ⊗ CPcell` at points `ℓ i` of any `Y`
gives the end class. -/
theorem map_forgetControl_cpConst {Y : Type} [PseudoEMetricSpace Y] [MulAction H Y]
    [IsIsometricSMul H Y] (ℓ : ℕ → Y) :
    𝕃.map (forgetControl (scalarHom H) Y) 4
        (𝕃.cls _ 4 (Lconc.cls ((cpConstDuality ℓ).symPoincare (scalarHom H)))) =
      𝕃.endClass H := by
  rw [← 𝕃.cls_map, Lconc.map_cls]
  rfl

/-- **(11.5), equality form**: `σ_tail[pt ⊗ CPcell] = 1` (the constant germ `1`), for every
`LowerLTheory`. -/
theorem σtail_endClass : 𝕃.σtail (scalarHom H) (𝕃.endClass H) = 1 := by
  rw [endClass, σtail_symPoincare_pt]
  exact congrArg _ (funext fun _ ↦ CPcell.basedSig_duality)

/-- **(11.5)**: `σ_tail[pt ⊗ CPcell]` is a sign tail (the last stage of `CubeCutSteps`). -/
theorem endClass_isSignTail : IsSignTail (𝕃.σtail (scalarHom H) (𝕃.endClass H)) := by
  rw [σtail_endClass]
  exact isSignTail_coe.mpr (Eventually.of_forall fun _ ↦ isUnit_one)

/-- **The last stage of `CubeCutSteps`, general form**: if a class `z` maps (e.g. under the
inclusion `𝒜_P(Y) ⊂ 𝒜_1(Y)` of a support filtration) to `±` the class of a chain model whose terms
eventually have signature `±1`, then `σ_tail` of `z` pushed to the point is a sign tail. -/
theorem isSignTail_σtail_map_forgetControl {Y : Type} [PseudoEMetricSpace Y] [MulAction H Y]
    [IsIsometricSMul H Y] {B : InvCat} (Φ : B ⟶ asymptoticInvCat (scalarHom H) Y)
    (z : 𝕃.L B 4) {A : ControlledSeq Y} {hN : A.DimLE 4} (P : A.SymDuality 4 hN) (u : ℤˣ)
    (hz : 𝕃.map Φ 4 z = u • 𝕃.cls _ 4 (Lconc.cls (P.symPoincare (scalarHom H))))
    (h : ∀ᶠ i in atTop, IsUnit (P.term i).basedSig) :
    IsSignTail (𝕃.σtail (scalarHom H) (𝕃.map (Φ ≫ forgetControl (scalarHom H) Y) 4 z)) := by
  rw [← map_map, hz, Units.smul_def, map_zsmul, map_zsmul, ← Units.smul_def]
  exact (𝕃.isSignTail_σtail_forgetControl P h).units_smul u

/-- **The last stage of `CubeCutSteps`**: if `z` maps to `±[pt ⊗ CPcell]` (the constant sequence
`CPcell` at points `ℓ i` of `Y`), then `σ_tail` of `z` pushed to the point is a sign tail. -/
theorem isSignTail_σtail_map_forgetControl_cpConst {Y : Type} [PseudoEMetricSpace Y]
    [MulAction H Y] [IsIsometricSMul H Y] {B : InvCat} (Φ : B ⟶ asymptoticInvCat (scalarHom H) Y)
    (z : 𝕃.L B 4) (ℓ : ℕ → Y) (u : ℤˣ)
    (hz : 𝕃.map Φ 4 z = u • 𝕃.cls _ 4 (Lconc.cls ((cpConstDuality ℓ).symPoincare (scalarHom H)))) :
    IsSignTail (𝕃.σtail (scalarHom H) (𝕃.map (Φ ≫ forgetControl (scalarHom H) Y) 4 z)) :=
  𝕃.isSignTail_σtail_map_forgetControl Φ z _ u hz
    (Eventually.of_forall fun _ ↦ CPcell.basedSig_duality ▸ isUnit_one)

end HSFormal.LTheory.LowerLTheory

end
end

end _Consolidated_001

-- Source: HSFormal.LTheory.Model.CutComplex
section _Consolidated_002

@[expose] public section

/-!
# Threshold cuts of free Poincaré complexes over `C_ℤ(A)` and their Thom complexes

Lower L-theory model, module 22 (`DecBij`), part 2: algebraic transversality, the half that does
not need the line complex.

* `SplitCx.quot`: for degreewise splittings `C_r = E_r ⊕ U_r` whose `U`-parts form a subcomplex
  (`SplitCx.IsSubU`: the `U → E` components of `d` vanish), the quotient complex
  `(E_r, π_E d ι_E)` with the chain map `toQuot = π_E : C ⟶ E`.
* **Threshold cuts.**  For a complex `C` over `C_ℤ(A)` whose differentials have propagation
  `≤ b` and thresholds `t` with `t (r - 1) + b ≤ t r` (the blueprint's `t_{r-1} ≤ t_r - b`), the
  upper parts `C_r|_{[t_r, ∞)}` (the `U`-parts of the self-dual cuts `CZ.cut (C.X r) (· < t r)`)
  form a subcomplex (`CZ.isSubU_lowCut`); the quotient is the **lower part**
  `C|_{(-∞, t_r)}`, all of whose chain objects lie in `negHalf` (`CutData.thomC_negHalf`).
* **The lower Thom complex** `CutData.thom` of a free Poincaré complex `P` (idempotent `0` or `1`
  in each degree) with cut data `D` (bound `b` for `d` and `φ`, thresholds `t`): the quotient
  complex `T = C|_{(-∞, t_*)}` with the pushforward structure `θ = q_% φ = q^* φ q`
  (`q = π_E : C ⟶ T`), a strictly symmetric (not Poincaré) complex over `C_ℤ(A)` supported in
  `[0, n]`.  Geometrically `T = C(M⁻, ∂M⁻)` for the lower half `M⁻` of the cut.
* **Poincaré modulo bounded objects** (`CutData.thom_isPoincare_mod`): the image of `(T, θ)` in
  `C_ℤ(A)/C_ℤ^{bdd}(A)` (`CZ.bddFiltration`) is Poincaré.  Proof: modulo bounded objects the
  cut idempotent `e_r = diag(χ_{v < t_r})` commutes with `d` and is `φ`-self-adjoint (the
  defects have bounded row support: `d` and `φ` have propagation `≤ b` and only finitely many
  thresholds are involved), so it is a reducing idempotent of `P` in the quotient
  (`SymPoincare.cut`, Poincaré), and `π_E`, `ι_E p` form a strict Kar isomorphism between that
  cut and the image of `(T, θ)` which carries the cut structure to `θ`
  (`SymPoincare.transport`).

By `KaroubiFiltration.contractibleMod_bd`, the boundary `∂T = Σ⁻¹Cone(θ)` of the Thom complex is
therefore contractible modulo bounded objects, which is the input for its window (Kar) model
(`Model/CutBoundary.lean`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression

noncomputable section

attribute [local implicit_reducible] CZ.cut CZ.diagSplitting

/-! ### Quotient complexes along degreewise splittings -/

namespace SplitCx

variable {V : Type*} [Category V] [Preadditive V] (C : ChainComplex V ℤ)
  (σ : ∀ r, Splitting (C.X r))

/-- The `U`-parts form a subcomplex: all `U → E` components of `d` vanish. -/
def IsSubU : Prop := ∀ r r', (σ r).ιU ≫ C.d r r' ≫ (σ r').πE = 0

variable {C σ}

lemma πE_ιE (r : ℤ) : (σ r).πE ≫ (σ r).ιE = 𝟙 _ - (σ r).πU ≫ (σ r).ιU := by
  rw [← (σ r).total]; abel

/-- **The quotient complex** `(E_r, π_E d ι_E)` by the subcomplex of `U`-parts. -/
@[simps, implicit_reducible]
def quot (h : IsSubU C σ) : ChainComplex V ℤ where
  X r := (σ r).E
  d r r' := (σ r).ιE ≫ C.d r r' ≫ (σ r').πE
  shape r r' hr := by rw [C.shape r r' hr]; simp only [zero_comp, comp_zero]
  d_comp_d' r r' r'' _ _ := by
    simp only [assoc]
    rw [← assoc (σ r').πE, πE_ιE, sub_comp, id_comp, comp_sub, comp_sub, C.d_comp_d_assoc,
      assoc, h r' r'']
    simp only [zero_comp, comp_zero, sub_self]

/-- The quotient map `π_E : C ⟶ E`. -/
@[simps]
def toQuot (h : IsSubU C σ) : C ⟶ quot h where
  f r := (σ r).πE
  comm' r r' _ := by
    change (σ r).πE ≫ (σ r).ιE ≫ C.d r r' ≫ (σ r').πE = C.d r r' ≫ (σ r').πE
    rw [← assoc, πE_ιE, sub_comp, id_comp, assoc, h r r', comp_zero, sub_zero]

/-- **The subcomplex of `U`-parts** `(U_r, π_U d ι_U)`. -/
@[simps, implicit_reducible]
def sub (h : IsSubU C σ) : ChainComplex V ℤ where
  X r := (σ r).U
  d r r' := (σ r).ιU ≫ C.d r r' ≫ (σ r').πU
  shape r r' hr := by rw [C.shape r r' hr]; simp only [zero_comp, comp_zero]
  d_comp_d' r r' r'' _ _ := by
    have e : (σ r').πU ≫ (σ r').ιU = 𝟙 _ - (σ r').πE ≫ (σ r').ιE := by
      rw [← (σ r').total]; abel
    simp only [assoc]
    rw [← assoc (σ r').πU, e, sub_comp, id_comp, comp_sub, comp_sub, C.d_comp_d_assoc]
    simp only [assoc, reassoc_of% (h r r'), zero_comp, comp_zero, sub_zero]

/-- The inclusion `ι_U : U ⟶ C`. -/
@[simps]
def fromSub (h : IsSubU C σ) : sub h ⟶ C where
  f r := (σ r).ιU
  comm' r r' _ := by
    change (σ r).ιU ≫ C.d r r' = ((σ r).ιU ≫ C.d r r' ≫ (σ r').πU) ≫ (σ r').ιU
    have e : (σ r').πU ≫ (σ r').ιU = 𝟙 _ - (σ r').πE ≫ (σ r').ιE := by
      rw [← (σ r').total]; abel
    rw [assoc, assoc, e, comp_sub, comp_sub, comp_id]
    simp only [reassoc_of% (h r r'), zero_comp, sub_zero]

/-- The crossing components `ι_E d π_U : E_r ⟶ U_{r'}` (the extension class of
`0 ⟶ U ⟶ C ⟶ E ⟶ 0`). -/
def cross (r r' : ℤ) : (σ r).E ⟶ (σ r').U := (σ r).ιE ≫ C.d r r' ≫ (σ r').πU

end SplitCx

/-! ### Threshold cuts in `C_ℤ(A)` -/

namespace CZ

variable {A : InvCat}

lemma isZero_cut_U (X : A.cz) (p : ℤ → Prop) [DecidablePred p] {v : ℤ} (h : p v) :
    IsZero ((cut X p).U.obj v) := by
  change IsZero (if p v then splitE (X.obj v) else splitU (X.obj v)).U
  rw [ite_eq_left h]
  exact isZero_zero A

/-- The cut of degree `r` at the threshold `t r`: `E = C_r|_{(-∞, t_r)}`, `U = C_r|_{[t_r, ∞)}`. -/
abbrev lowCut (C : ChainComplex A.cz ℤ) (t : ℤ → ℤ) (r : ℤ) : Splitting (C.X r) :=
  cut (C.X r) (fun v ↦ v < t r)

/-- **Upper parts form a subcomplex** when `d` has propagation `≤ b` and `t (r - 1) + b ≤ t r`:
a position `v ≥ t_r` is moved by `d` to positions `≥ v - b ≥ t_{r-1}`. -/
lemma isSubU_lowCut (C : ChainComplex A.cz ℤ) (b : ℕ) (hd : ∀ r, PropLE (C.d r (r - 1)).1 b)
    (t : ℤ → ℤ) (ht : ∀ r, t (r - 1) + b ≤ t r) : SplitCx.IsSubU C (lowCut C t) := by
  intro r r'
  by_cases hr : r' = r - 1
  · subst hr
    ext w v
    rw [zero_apply]
    by_cases hv : v < t r
    · exact (isZero_cut_U (C.X r) (fun x ↦ x < t r) hv).eq_of_src _ _
    · by_cases hw : w < t (r - 1)
      · rw [cut_ιU_eq_diag, diag_comp_apply, cut_πE_eq_diag, comp_diag_apply,
          hd r w v (by rw [lt_abs]; have := ht r; omega), zero_comp, comp_zero]
      · exact (isZero_cut_E (C.X (r - 1)) (fun x ↦ x < t (r - 1)) hw).eq_of_tgt _ _
  · rw [C.shape r r' (by simp only [ComplexShape.down_Rel]; omega), zero_comp, comp_zero]

/-- A morphism of `C_ℤ(A)` agrees modulo bounded objects with another one if their entries agree
outside finitely many rows. -/
lemma proj_map_eq_of_rows {X Y : A.cz} (f g : X ⟶ Y) (lo hi : ℤ)
    (h : ∀ w v, w < lo ∨ hi < w → f.1 w v = g.1 w v) :
    (bddFiltration A).proj.F.map f = (bddFiltration A).proj.F.map g :=
  ((bddFiltration A).proj_map_eq_iff f g).2 (factorsThrough_bdd_of_rows (f - g) lo hi
    fun w v hw ↦ by rw [sub_apply, h w v hw, sub_self])

variable (A) in
/-- The projection `C_ℤ(A) ⟶ C_ℤ(A)/C_ℤ^{bdd}(A)` (germs at `±∞`). -/
abbrev projB : A.cz ⟶ (bddFiltration A).quot := (bddFiltration A).proj

/-! ### Cut data and the lower Thom complex -/

variable {n : ℤ}

/-- **Cut data** for a free Poincaré complex `P` over `C_ℤ(A)`: a bound `b` for the propagation
of `d` and `φ` (in all degrees), thresholds `t` with `t (r - 1) + b ≤ t r`, and freeness: the
Kar idempotent is `1` or `0` in each degree. -/
structure CutData (P : SymPoincare A.cz.inv n) where
  /-- A common propagation bound for `d` and `φ`. -/
  b : ℕ
  /-- The degree-dependent thresholds. -/
  t : ℤ → ℤ
  hd : ∀ r, PropLE (P.C.d r (r - 1)).1 b
  hφ : ∀ r, PropLE (P.φ.f r).1 b
  ht : ∀ r, t (r - 1) + b ≤ t r
  hp : ∀ r, P.p.f r = 𝟙 _ ∨ P.p.f r = 0

namespace CutData

variable {P : SymPoincare A.cz.inv n} (D : CutData P)

/-- The cut of degree `r`. -/
abbrev σ (r : ℤ) : Splitting (P.C.X r) := lowCut P.C D.t r

lemma isSubU : SplitCx.IsSubU P.C D.σ := isSubU_lowCut P.C D.b D.hd D.t D.ht

/-- The lower part `T = C|_{(-∞, t_*)}` (a quotient complex of `C`). -/
abbrev thomC : ChainComplex A.cz ℤ := SplitCx.quot D.isSubU

/-- The quotient map `q = π_E : C ⟶ T`. -/
abbrev q : P.C ⟶ D.thomC := SplitCx.toQuot D.isSubU

/-- The cut idempotent `e_r = diag(χ_{v < t_r})` of `C_r`. -/
abbrev e (r : ℤ) : P.C.X r ⟶ P.C.X r := (D.σ r).idem

lemma e_eq (r : ℤ) : D.e r = diag fun v ↦ if v < D.t r then 𝟙 ((P.C.X r).obj v) else 0 :=
  cut_idem _ _

include D in
lemma p_comm (r : ℤ) (x : P.C.X r ⟶ P.C.X r) : P.p.f r ≫ x = x ≫ P.p.f r := by
  rcases D.hp r with h | h <;> rw [h] <;> simp

include D in
lemma star_p (r : ℤ) : A.cz.inv.star (P.p.f r) = P.p.f r := by
  rcases D.hp r with h | h <;> rw [h]
  · exact A.cz.inv.star_id _
  · exact A.cz.inv.star_zero

@[reassoc]
lemma ιE_p_πE_ιE (r : ℤ) :
    (D.σ r).ιE ≫ P.p.f r ≫ (D.σ r).πE ≫ (D.σ r).ιE = (D.σ r).ιE ≫ P.p.f r := by
  rw [← Splitting.idem, D.p_comm, Casc.ιE_idem_assoc]

@[reassoc]
lemma πE_ιE_p_πE (r : ℤ) :
    (D.σ r).πE ≫ (D.σ r).ιE ≫ P.p.f r ≫ (D.σ r).πE = P.p.f r ≫ (D.σ r).πE := by
  rw [← assoc, ← Splitting.idem, ← reassoc_of% D.p_comm, Casc.idem_πE]

/-- The Kar idempotent of `T` induced by `p`. -/
def pT : D.thomC ⟶ D.thomC where
  f r := (D.σ r).ιE ≫ P.p.f r ≫ (D.σ r).πE
  comm' r r' _ := by
    change ((D.σ r).ιE ≫ P.p.f r ≫ (D.σ r).πE) ≫ ((D.σ r).ιE ≫ P.C.d r r' ≫ (D.σ r').πE) =
      ((D.σ r).ιE ≫ P.C.d r r' ≫ (D.σ r').πE) ≫ ((D.σ r').ιE ≫ P.p.f r' ≫ (D.σ r').πE)
    simp only [assoc]
    rw [D.ιE_p_πE_ιE_assoc, D.πE_ιE_p_πE, P.p.comm_assoc]

@[simp]
lemma pT_f (r : ℤ) : D.pT.f r = (D.σ r).ιE ≫ P.p.f r ≫ (D.σ r).πE := rfl

lemma pT_idem : D.pT ≫ D.pT = D.pT := by
  ext r : 1
  simp only [comp_f, pT_f, assoc]
  rw [D.ιE_p_πE_ιE_assoc, ← assoc (P.p.f r), idem_f P.p_idem]

lemma pT_support : SupportedIn D.pT 0 n := fun r hr ↦ by
  rw [pT_f, P.support r hr, zero_comp, comp_zero]

@[reassoc]
lemma q_pT : D.q ≫ D.pT = P.p ≫ D.q := by
  ext r : 1
  simp only [comp_f, pT_f, SplitCx.toQuot_f]
  exact D.πE_ιE_p_πE r

/-- The pushforward structure `θ = q^* φ q` on `T`. -/
abbrev θ : dualComplex A.cz.inv n D.thomC ⟶ D.thomC := dualHom A.cz.inv n D.q ≫ P.φ ≫ D.q

lemma θ_kar : dualHom A.cz.inv n D.pT ≫ D.θ ≫ D.pT = D.θ := by
  rw [θ, assoc, assoc, D.q_pT, ← assoc (dualHom _ _ D.pT), ← dualHom_comp, D.q_pT, dualHom_comp,
    assoc, ← assoc P.φ, ← assoc (dualHom _ _ P.p), P.φ_kar]

/-- **The lower Thom complex** `(T, p_T, q^* φ q)`: the lower part of the cut with the
pushforward structure, a strictly symmetric `n`-dimensional complex over `C_ℤ(A)` (not Poincaré;
Poincaré modulo bounded objects by `thom_isPoincare_mod`). -/
@[implicit_reducible]
def thom : SymComplex A.cz.inv n where
  C := D.thomC
  p := D.pT
  p_idem := D.pT_idem
  φ := D.θ
  φ_kar := D.θ_kar
  symm := P.symm.conj D.q

@[simp] lemma thom_C : D.thom.C = D.thomC := rfl

@[simp] lemma thom_p : D.thom.p = D.pT := rfl

@[simp] lemma thom_φ : D.thom.φ = D.θ := rfl

/-- All chain objects of the lower Thom complex lie in the negative half-line. -/
lemma thomC_negHalf (r : ℤ) : negHalf A (D.thomC.X r) :=
  ⟨D.t r - 1, fun v hv ↦ isZero_cut_E (P.C.X r) (fun x ↦ x < D.t r) (by omega)⟩

/-! ### The Thom complex is Poincaré modulo bounded objects -/

/-- Modulo bounded objects, the cut idempotent commutes with `d`. -/
lemma proj_e_d (r r' : ℤ) :
    (projB A).F.map (D.e r ≫ P.C.d r r') = (projB A).F.map (P.C.d r r' ≫ D.e r') := by
  by_cases hr : r' = r - 1
  · subst hr
    refine proj_map_eq_of_rows _ _ (D.t (r - 1)) (D.t r + D.b) fun w v hw ↦ ?_
    rw [D.e_eq, D.e_eq, diag_comp_apply, comp_diag_apply]
    have ht := D.ht r
    rcases hw with hw | hw
    · rw [ite_eq_left hw, comp_id]
      split_ifs with hv
      · rw [id_comp]
      · rw [zero_comp, D.hd r w v (by rw [lt_abs]; omega)]
    · rw [ite_eq_right (show ¬ w < D.t (r - 1) by omega), comp_zero]
      split_ifs with hv
      · rw [id_comp, D.hd r w v (by rw [lt_abs]; omega)]
      · rw [zero_comp]
  · rw [P.C.shape r r' (by simp only [ComplexShape.down_Rel]; omega), comp_zero, zero_comp]

/-- The cut idempotent, as a chain endomorphism of `C` modulo bounded objects. -/
def eBar : (projB A).mapC P.C ⟶ (projB A).mapC P.C where
  f r := (projB A).F.map (D.e r)
  comm' r r' _ := by
    simp only [Functor.mapHomologicalComplex_obj_d, ← Functor.map_comp]
    exact D.proj_e_d r r'

@[simp] lemma eBar_f (r : ℤ) : D.eBar.f r = (projB A).F.map (D.e r) := rfl

/-- Modulo bounded objects, the cut idempotent is `φ`-self-adjoint. -/
lemma proj_e_φ (r : ℤ) :
    (projB A).F.map (D.e (n - r) ≫ P.φ.f r) = (projB A).F.map (P.φ.f r ≫ D.e r) := by
  refine proj_map_eq_of_rows _ _ (min (D.t r) (D.t (n - r) - D.b))
    (max (D.t r) (D.t (n - r) + D.b)) fun w v hw ↦ ?_
  rw [D.e_eq, D.e_eq, diag_comp_apply, comp_diag_apply]
  rcases hw with hw | hw
  · rw [ite_eq_left (show w < D.t r by omega), comp_id]
    split_ifs with hv
    · rw [id_comp]
    · rw [zero_comp, D.hφ r w v (by rw [lt_abs]; omega)]
  · rw [ite_eq_right (show ¬ w < D.t r by omega), comp_zero]
    split_ifs with hv
    · rw [id_comp, D.hφ r w v (by rw [lt_abs]; omega)]
    · rw [zero_comp]

/-- **The cut idempotent is reducing for `P` modulo bounded objects.** -/
lemma isReducing : (P.map (projB A)).IsReducing D.eBar where
  idem := by
    ext r : 1
    simp only [comp_f, eBar_f, ← Functor.map_comp, Casc.idem_idem]
  comm := by
    ext r : 1
    simp only [comp_f, eBar_f, Functor.mapHomologicalComplex_map_f,
      ← Functor.map_comp, D.p_comm]
  adj := by
    ext r : 1
    simp only [comp_f, dualHom_f, eBar_f, InvFunctor.mapDual_f]
    rw [← (projB A).map_star, star_cut_idem, ← Functor.map_comp, ← Functor.map_comp]
    exact D.proj_e_φ r

/-- `ι_E ≫ p : T ⟶ C`, a chain map modulo bounded objects. -/
lemma proj_ιE_p_d (r r' : ℤ) :
    (projB A).F.map (((D.σ r).ιE ≫ P.p.f r) ≫ P.C.d r r') =
      (projB A).F.map (D.thomC.d r r' ≫ (D.σ r').ιE ≫ P.p.f r') := by
  by_cases hr : r' = r - 1
  · subst hr
    have e₁ : ((D.σ r).ιE ≫ P.p.f r) ≫ P.C.d r (r - 1) =
        (D.σ r).ιE ≫ P.C.d r (r - 1) ≫ P.p.f (r - 1) := by
      rw [assoc, P.p.comm]
    have e₂ : D.thomC.d r (r - 1) ≫ (D.σ (r - 1)).ιE ≫ P.p.f (r - 1) =
        ((D.σ r).ιE ≫ P.C.d r (r - 1) ≫ P.p.f (r - 1)) ≫ D.e (r - 1) := by
      rw [SplitCx.quot_d]
      simp only [assoc]
      rw [← assoc (D.σ (r - 1)).πE, ← Splitting.idem, ← D.p_comm (r - 1) (D.σ (r - 1)).idem]
    rw [e₁, e₂]
    refine proj_map_eq_of_rows _ _ (D.t (r - 1)) (D.t r + D.b) fun w v hw ↦ ?_
    rw [D.e_eq, comp_diag_apply]
    have ht := D.ht r
    rcases hw with hw | hw
    · rw [ite_eq_left hw, comp_id]
    · rw [ite_eq_right (show ¬ w < D.t (r - 1) by omega), comp_zero]
      by_cases hv : v < D.t r
      · rw [cut_ιE_eq_diag, diag_comp_apply]
        rcases D.hp (r - 1) with h | h <;> rw [h]
        · rw [comp_id, D.hd r w v (by rw [lt_abs]; omega), comp_zero]
        · rw [comp_zero, zero_apply, comp_zero]
      · exact (isZero_cut_E (P.C.X r) (fun x ↦ x < D.t r) hv).eq_of_src _ _
  · rw [P.C.shape r r' (by simp only [ComplexShape.down_Rel]; omega), comp_zero,
      D.thomC.shape r r' (by simp only [ComplexShape.down_Rel]; omega), zero_comp]

/-- The inclusion `T ⟶ C` modulo bounded objects. -/
def incl : (projB A).mapC D.thomC ⟶ (projB A).mapC P.C where
  f r := (projB A).F.map ((D.σ r).ιE ≫ P.p.f r)
  comm' r r' _ := by
    simp only [Functor.mapHomologicalComplex_obj_d, ← Functor.map_comp]
    exact D.proj_ιE_p_d r r'

@[simp] lemma incl_f (r : ℤ) : D.incl.f r = (projB A).F.map ((D.σ r).ιE ≫ P.p.f r) := rfl

/-- **The strict Kar isomorphism** between the cut of `P` along `ē` and the image of the Thom
complex, modulo bounded objects: `q p : (C, p ē) ⟶ (T, p_T)` and `ι_E p` back. -/
def thomEquiv : KarHtpyEquiv ((P.map (projB A)).cut D.isReducing).p ((projB A).mapH D.pT) where
  f := (projB A).mapH (P.p ≫ D.q)
  g := D.incl
  pf := by
    ext r : 1
    simp only [comp_f, eBar_f,
      Functor.mapHomologicalComplex_map_f, SplitCx.toQuot_f, ← Functor.map_comp, assoc]
    rw [← assoc (D.e r) (P.p.f r), ← D.p_comm r (D.e r), assoc (P.p.f r) (D.e r),
      Casc.idem_πE, ← assoc (P.p.f r) (P.p.f r), idem_f P.p_idem]
  fp := by
    ext r : 1
    simp only [comp_f, Functor.mapHomologicalComplex_map_f, SplitCx.toQuot_f, pT_f,
      ← Functor.map_comp, assoc, D.πE_ιE_p_πE]
    rw [← assoc (P.p.f r), idem_f P.p_idem]
  pg := by
    ext r : 1
    simp only [comp_f, Functor.mapHomologicalComplex_map_f, incl_f, pT_f, ← Functor.map_comp,
      assoc, D.ιE_p_πE_ιE_assoc]
    rw [idem_f P.p_idem]
  gp := by
    ext r : 1
    simp only [comp_f, eBar_f,
      Functor.mapHomologicalComplex_map_f, incl_f, ← Functor.map_comp, assoc]
    rw [← assoc (P.p.f r) (P.p.f r), idem_f P.p_idem, D.p_comm r (D.e r), ← assoc,
      Casc.ιE_idem]
  fg := Homotopy.ofEq (by
    ext r : 1
    simp only [comp_f, eBar_f,
      Functor.mapHomologicalComplex_map_f, incl_f, SplitCx.toQuot_f, ← Functor.map_comp, assoc]
    rw [← assoc (D.σ r).πE, ← Splitting.idem, ← D.p_comm, idem_f_assoc P.p_idem])
  gf := Homotopy.ofEq (by
    ext r : 1
    simp only [comp_f, Functor.mapHomologicalComplex_map_f, incl_f, SplitCx.toQuot_f, pT_f,
      ← Functor.map_comp, assoc]
    rw [idem_f_assoc P.p_idem])

lemma thomEquiv_conj :
    dualHom (bddFiltration A).quot.inv n D.thomEquiv.f ≫ ((P.map (projB A)).cut D.isReducing).φ ≫
      D.thomEquiv.f = (projB A).mapDual D.θ := by
  ext r : 1
  have hk : P.p.f (n - r) ≫ P.φ.f r ≫ P.p.f r = P.φ.f r := by
    have := congrArg (fun g ↦ g.f r) P.φ_kar
    simp only [comp_f, dualHom_f] at this
    rwa [D.star_p] at this
  simp only [thomEquiv, θ, comp_f, dualHom_f, eBar_f,
    InvFunctor.mapDual_f, Functor.mapHomologicalComplex_map_f, SplitCx.toQuot_f]
  rw [← (projB A).map_star, ← Functor.map_comp, ← Functor.map_comp, ← Functor.map_comp]
  congr 1
  change A.cz.inv.star (P.p.f (n - r) ≫ (D.σ (n - r)).πE) ≫ (P.φ.f r ≫ D.e r) ≫ P.p.f r ≫
    (D.σ r).πE = A.cz.inv.star (D.σ (n - r)).πE ≫ P.φ.f r ≫ (D.σ r).πE
  rw [A.cz.inv.star_comp, star_cut_πE, D.star_p]
  simp only [assoc]
  rw [← assoc (D.e r) (P.p.f r), ← D.p_comm r (D.e r), assoc (P.p.f r) (D.e r), Casc.idem_πE,
    reassoc_of% hk]

/-- **The lower Thom complex is Poincaré modulo bounded objects**: its image in
`C_ℤ(A)/C_ℤ^{bdd}(A)` is (by `thomEquiv`, `thomEquiv_conj`) the transport of the cut
`P.cut ē` of `P` along the reducing idempotent `ē`, which is Poincaré. -/
theorem thom_isPoincare_mod :
    IsPoincare (bddFiltration A).quot.inv n ((projB A).mapH D.pT) ((projB A).mapDual D.θ) := by
  have hp' : (projB A).mapH D.pT ≫ (projB A).mapH D.pT = (projB A).mapH D.pT := by
    rw [← Functor.map_comp, D.pT_idem]
  have hs : SupportedIn ((projB A).mapH D.pT) 0 n := fun r hr ↦ by
    rw [Functor.mapHomologicalComplex_map_f, D.pT_support r hr, Functor.map_zero]
  have h := (((P.map (projB A)).cut D.isReducing).transport hp' hs D.thomEquiv).poincare
  simp only [SymPoincare.transport_p, SymPoincare.transport_φ, D.thomEquiv_conj] at h
  exact h

end CutData

end CZ

end

end HSFormal.LTheory

end

end _Consolidated_002
