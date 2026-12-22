/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Layer023
public import HSFormal.Layer028
public import HSFormal.Layer030
public import HSFormal.Layer031

/-!
# `HSFormal.Layer034`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HSFormal.Cubical.DualBridge
section _Consolidated_001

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

end _Consolidated_001

-- Source: HSFormal.LTheory.Isometry
section _Consolidated_002

@[expose] public section

/-!
# Functoriality and homotopy isometries of symmetric Poincaré complexes (L-theory module M1)

Duality-preserving functors `InvFunctor` and the image `SymPoincare.map` of a Poincaré complex,
and homotopy isometries `(C, φ) ≃ (C', φ')` (the hypothesis of [Ran89, 3.10]): Kar-homotopy
equivalences `f` with `f φ f^* ≃ φ'`.  Homotopy isometry is an equivalence relation, compatible
with negation and functors; direct sums commute with functors up to isometry.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression

noncomputable section

universe v v' v'' u u' u''

variable {V : Type u} [Category.{v} V] [Preadditive V] (J : StrictInvolution V) (N : ℤ)

section InvFunctor

variable {W : Type u'} [Category.{v'} W] [Preadditive W] {W' : Type u''} [Category.{v''} W']
  [Preadditive W']

/-- A strictly duality-preserving additive functor between categories with object-fixing strict
involutions. -/
structure InvFunctor (J' : StrictInvolution W) where
  F : V ⥤ W
  [additive : F.Additive]
  map_star : ∀ {X Y : V} (f : X ⟶ Y), F.map (J.star f) = J'.star (F.map f)

attribute [instance] InvFunctor.additive

namespace InvFunctor

variable {J N} {J' : StrictInvolution W} {J'' : StrictInvolution W'}

variable (J) in
/-- The identity functor. -/
@[simps]
def id : InvFunctor J J where
  F := 𝟭 V
  map_star _ := rfl

/-- Composition of duality-preserving functors. -/
@[simps]
def comp (Φ : InvFunctor J J') (Ψ : InvFunctor J' J'') : InvFunctor J J'' where
  F := Φ.F ⋙ Ψ.F
  map_star f := by simp [Φ.map_star, Ψ.map_star]

variable (Φ : InvFunctor J J')

/-- The image of a complex. -/
abbrev mapC (C : ChainComplex V ℤ) : ChainComplex W ℤ :=
  (Φ.F.mapHomologicalComplex _).obj C

/-- The image of a chain map. -/
abbrev mapH {C D : ChainComplex V ℤ} (f : C ⟶ D) : Φ.mapC C ⟶ Φ.mapC D :=
  (Φ.F.mapHomologicalComplex _).map f

variable (N)

/-- `F(C^{N-*}) = (FC)^{N-*}`, with identity components. -/
def mapDualIso (C : ChainComplex V ℤ) : Φ.mapC (dualComplex J N C) ≅ dualComplex J' N (Φ.mapC C) :=
  Hom.isoOfComponents (fun _ ↦ Iso.refl _) (fun r r' _ ↦ by simp [Φ.map_star])

@[simp]
lemma mapDualIso_hom_f (C : ChainComplex V ℤ) (r : ℤ) : (Φ.mapDualIso N C).hom.f r = 𝟙 _ := rfl

@[simp]
lemma mapDualIso_inv_f (C : ChainComplex V ℤ) (r : ℤ) : (Φ.mapDualIso N C).inv.f r = 𝟙 _ := rfl

variable {N}

/-- `F φ : (FC)^{N-*} ⟶ FD` for `φ : C^{N-*} ⟶ D`, componentwise `F φ_r`. -/
@[simps]
def mapDual {C D : ChainComplex V ℤ} (φ : dualComplex J N C ⟶ D) :
    dualComplex J' N (Φ.mapC C) ⟶ Φ.mapC D where
  f r := Φ.F.map (φ.f r)
  comm' r r' h := by simpa using ((Φ.mapDualIso N C).inv ≫ Φ.mapH φ).comm r r'

/-- `F ψ : FC ⟶ (FD)^{N-*}` for `ψ : C ⟶ D^{N-*}`, componentwise `F ψ_r`. -/
@[simps]
def mapToDual {C D : ChainComplex V ℤ} (ψ : C ⟶ dualComplex J N D) :
    Φ.mapC C ⟶ dualComplex J' N (Φ.mapC D) where
  f r := Φ.F.map (ψ.f r)
  comm' r r' h := by simpa using (Φ.mapH ψ ≫ (Φ.mapDualIso N D).hom).comm r r'

variable {C D : ChainComplex V ℤ}

lemma mapDual_eq (φ : dualComplex J N C ⟶ D) :
    Φ.mapDual φ = (Φ.mapDualIso N C).inv ≫ Φ.mapH φ := by
  ext; simp

lemma mapToDual_eq (ψ : C ⟶ dualComplex J N D) :
    Φ.mapToDual ψ = Φ.mapH ψ ≫ (Φ.mapDualIso N D).hom := by
  ext; simp

lemma dualHom_mapH (f : C ⟶ D) :
    dualHom J' N (Φ.mapH f) = (Φ.mapDualIso N D).inv ≫ Φ.mapH (dualHom J N f) ≫
      (Φ.mapDualIso N C).hom := by
  ext; simp [Φ.map_star]

lemma transposeHom_mapDual (φ : dualComplex J N C ⟶ D) :
    transposeHom J' N (Φ.mapDual φ) = Φ.mapDual (transposeHom J N φ) := by
  ext r; simp [transposeHom_f, Φ.map_star, eqToHom_map]

end InvFunctor

namespace SymPoincare

variable {J N} {J' : StrictInvolution W} (Φ : InvFunctor J J')

/-- The image `F(C, φ) = (FC, Fφ)` of a Poincaré complex under a duality-preserving functor. -/
@[simps, reducible]
def map (P : SymPoincare J N) : SymPoincare J' N where
  C := Φ.mapC P.C
  p := Φ.mapH P.p
  p_idem := by rw [← Functor.map_comp, P.p_idem]
  support r hr := by simp [P.support r hr]
  φ := Φ.mapDual P.φ
  φ_kar := by
    rw [Φ.mapDual_eq, Φ.dualHom_mapH]
    simp only [assoc, Iso.hom_inv_id_assoc, ← Functor.map_comp, P.φ_kar]
  symm := by rw [IsStrictSymm, Φ.transposeHom_mapDual, P.symm]
  poincare := by
    obtain ⟨ψ, hψ, ⟨H₁⟩, ⟨H₂⟩⟩ := P.poincare
    refine ⟨Φ.mapToDual ψ, ?_, ⟨homotopyCongr (Φ.F.mapHomotopy H₁) ?_ rfl⟩,
      ⟨homotopyCongr (((Φ.F.mapHomotopy H₂).compLeft (Φ.mapDualIso N P.C).inv).compRight
        (Φ.mapDualIso N P.C).hom) ?_ ?_⟩⟩
    · rw [Φ.mapToDual_eq, Φ.dualHom_mapH]
      simp only [assoc, Iso.hom_inv_id_assoc]
      rw [← Functor.map_comp_assoc, ← Functor.map_comp_assoc, assoc, hψ]
    · rw [Φ.mapToDual_eq, Φ.mapDual_eq]
      simp only [assoc, Iso.hom_inv_id_assoc, ← Functor.map_comp]
    · rw [Φ.mapToDual_eq, Φ.mapDual_eq]
      simp only [assoc, ← Functor.map_comp_assoc]
    · rw [Φ.dualHom_mapH, assoc]

@[simp]
lemma map_id (P : SymPoincare J N) : P.map (InvFunctor.id J) = P := rfl

lemma map_comp {J'' : StrictInvolution W'}
    (Ψ : InvFunctor J' J'') (P : SymPoincare J N) : P.map (Φ.comp Ψ) = (P.map Φ).map Ψ := rfl

@[simp]
lemma map_neg (P : SymPoincare J N) : P.neg.map Φ = (P.map Φ).neg := by
  cases P
  simp only [map, neg]
  congr 1
  ext; simp

end SymPoincare

end InvFunctor

section Isometry

variable {J N} {W : Type u'} [Category.{v'} W] [Preadditive W] {J' : StrictInvolution W}

/-- Conjugation `f φ f^*` respects homotopies in both arguments. -/
def conjHomotopy {C C' : ChainComplex V ℤ} {f f' : C ⟶ C'} {φ φ' : dualComplex J N C ⟶ C}
    (Hf : Homotopy f f') (Hφ : Homotopy φ φ') :
    Homotopy (dualHom J N f ≫ φ ≫ f) (dualHom J N f' ≫ φ' ≫ f') :=
  (dualHomotopy J N Hf).comp (Hφ.comp Hf)

namespace SymPoincare

/-- A homotopy isometry `(C, p, φ) ≃ (C', p', φ')`, the hypothesis of [Ran89, 3.10]: a homotopy
equivalence `f : (C, p) ⟶ (C', p')` in `Kar V` with `f φ f^* ≃ φ'`.  By `exists_symm_homotopy`
the last homotopy may be taken symmetric over `ℚ`, so this is Ranicki's `f^%(φ) = φ' ∈ Q^N(C')`. -/
structure HomotopyIsometry (P Q : SymPoincare J N) where
  f : P.C ⟶ Q.C
  g : Q.C ⟶ P.C
  f_kar : P.p ≫ f ≫ Q.p = f
  g_kar : Q.p ≫ g ≫ P.p = g
  fg : Homotopy (f ≫ g) P.p
  gf : Homotopy (g ≫ f) Q.p
  conj : Homotopy (dualHom J N f ≫ P.φ ≫ f) Q.φ

namespace HomotopyIsometry

variable {P Q R : SymPoincare J N} (e : HomotopyIsometry P Q)

@[reassoc (attr := simp)]
lemma p_comp_f : P.p ≫ e.f = e.f := by rw [← e.f_kar]; simp

@[reassoc (attr := simp)]
lemma f_comp_p : e.f ≫ Q.p = e.f := by rw [← e.f_kar]; simp

@[reassoc (attr := simp)]
lemma p_comp_g : Q.p ≫ e.g = e.g := by rw [← e.g_kar]; simp

@[reassoc (attr := simp)]
lemma g_comp_p : e.g ≫ P.p = e.g := by rw [← e.g_kar]; simp

/-- The identity isometry. -/
@[simps]
def refl (P : SymPoincare J N) : HomotopyIsometry P P where
  f := P.p
  g := P.p
  f_kar := by simp
  g_kar := by simp
  fg := Homotopy.ofEq P.p_idem
  gf := Homotopy.ofEq P.p_idem
  conj := Homotopy.ofEq P.φ_kar

/-- The inverse isometry: `g φ' g^* ≃ (gf) φ (gf)^* ≃ φ`. -/
@[simps]
def symm : HomotopyIsometry Q P where
  f := e.g
  g := e.f
  f_kar := e.g_kar
  g_kar := e.f_kar
  fg := e.gf
  gf := e.fg
  conj := (conjHomotopy (Homotopy.refl e.g) e.conj.symm).trans
    (homotopyCongr (conjHomotopy e.fg (Homotopy.refl P.φ)) (by simp) P.φ_kar)

/-- Composition of isometries. -/
@[simps]
def trans (e' : HomotopyIsometry Q R) : HomotopyIsometry P R where
  f := e.f ≫ e'.f
  g := e'.g ≫ e.g
  f_kar := by simp
  g_kar := by simp
  fg := (homotopyCongr ((Homotopy.refl e.f).comp (e'.fg.comp (Homotopy.refl e.g))) (by simp)
    (by simp)).trans e.fg
  gf := (homotopyCongr ((Homotopy.refl e'.g).comp (e.gf.comp (Homotopy.refl e'.f))) (by simp)
    (by simp)).trans e'.gf
  conj := (homotopyCongr (conjHomotopy (Homotopy.refl e'.f) e.conj) (by simp) rfl).trans e'.conj

/-- A strict isomorphism `e : C ≅ C'` with `e p = p' e` and `e φ e^* = φ'`. -/
def ofIso (e : P.C ≅ Q.C) (hp : e.hom ≫ Q.p = P.p ≫ e.hom)
    (hφ : dualHom J N e.hom ≫ P.φ ≫ e.hom = Q.φ) : HomotopyIsometry P Q :=
  have hinv : e.inv ≫ P.p = Q.p ≫ e.inv := by
    rw [← cancel_epi e.hom, e.hom_inv_id_assoc, reassoc_of% hp, e.hom_inv_id, comp_id]
  { f := P.p ≫ e.hom
    g := Q.p ≫ e.inv
    f_kar := by simp [hp]
    g_kar := by simp [hinv]
    fg := Homotopy.ofEq (by simp [reassoc_of% hp])
    gf := Homotopy.ofEq (by simp [reassoc_of% hinv])
    conj := Homotopy.ofEq (by simp [hφ]) }

/-- An isometry `P ≃ Q` gives `-P ≃ -Q`. -/
@[simps]
def neg : HomotopyIsometry P.neg Q.neg where
  f := e.f
  g := e.g
  f_kar := e.f_kar
  g_kar := e.g_kar
  fg := e.fg
  gf := e.gf
  conj := homotopyCongr (e.conj.smul (-1 : ℤ)) (by simp) (by simp)

/-- The image of an isometry under a duality-preserving functor. -/
@[simps]
def map (Φ : InvFunctor J J') : HomotopyIsometry (P.map Φ) (Q.map Φ) where
  f := Φ.mapH e.f
  g := Φ.mapH e.g
  f_kar := by simp only [← Functor.map_comp, e.f_kar]
  g_kar := by simp only [← Functor.map_comp, e.g_kar]
  fg := homotopyCongr (Φ.F.mapHomotopy e.fg) (Functor.map_comp _ _ _) rfl
  gf := homotopyCongr (Φ.F.mapHomotopy e.gf) (Functor.map_comp _ _ _) rfl
  conj := homotopyCongr ((Φ.F.mapHomotopy e.conj).compLeft (Φ.mapDualIso N Q.C).inv)
    (by rw [Φ.dualHom_mapH, map_φ, Φ.mapDual_eq]; simp) (by rw [map_φ, Φ.mapDual_eq])

end HomotopyIsometry

/-- `P` and `Q` are homotopy isometric. -/
def Isometric (P Q : SymPoincare J N) : Prop :=
  Nonempty (HomotopyIsometry P Q)

theorem isometric_equivalence : Equivalence (Isometric (J := J) (N := N)) :=
  ⟨fun P ↦ ⟨.refl P⟩, fun ⟨e⟩ ↦ ⟨e.symm⟩, fun ⟨e⟩ ⟨e'⟩ ↦ ⟨e.trans e'⟩⟩

/-- Functors commute with direct sums up to a strict isometry. -/
def mapSum (Φ : InvFunctor J J') (P Q : SymPoincare J N)
    (b : ∀ r, BinaryBicone (P.C.X r) (Q.C.X r)) :
    HomotopyIsometry ((P.sum Q b).map Φ)
      ((P.map Φ).sum (Q.map Φ) fun r ↦ Φ.F.mapBinaryBicone (b r)) :=
  .ofIso (Hom.isoOfComponents (fun _ ↦ Iso.refl _) (fun r r' _ ↦ by
      simp [sum]))
    (by ext; simp [sum])
    (by ext; simp [sum, Φ.map_star])

end SymPoincare

/-- The image of a unitary bicone under a duality-preserving functor. -/
@[simps toBinaryBicone]
def UnitaryBicone.map (Φ : InvFunctor J J') {X Y : V} (b : UnitaryBicone J X Y) :
    UnitaryBicone J' (Φ.F.obj X) (Φ.F.obj Y) where
  toBinaryBicone := Φ.F.mapBinaryBicone b.toBinaryBicone
  isBilimit := isBinaryBilimitOfTotal _ (by
    have : Φ.F.map b.fst ≫ Φ.F.map b.inl + Φ.F.map b.snd ≫ Φ.F.map b.inr = 𝟙 (Φ.F.obj b.pt) := by
      rw [← Φ.F.map_comp, ← Φ.F.map_comp, ← Φ.F.map_add, IsBilimit.binary_total b.isBilimit,
        Φ.F.map_id]
    exact this)
  star_inl := (Φ.map_star b.inl).symm.trans (congrArg Φ.F.map b.star_inl)
  star_inr := (Φ.map_star b.inr).symm.trans (congrArg Φ.F.map b.star_inr)

end Isometry

end

end HSFormal.LTheory

end

end _Consolidated_002

-- Source: HSFormal.Newman.Main
section _Consolidated_003

@[expose] public section

/-!
# N9. Newman's theorem for prime order (Newman blueprint, module N9)

`newmanPrimeOrder_of_degreeEqZeroOfFree : DegreeEqZeroOfFree → NewmanPrimeOrder`: the transfer
vanishing lemma (N7, `HSFormal/Newman/TransferStatement.lean`) implies
`HSFormal.NewmanPrimeOrder` (blueprint §2.7).

* `subsingleton_of_chartedSpace_zero`: a connected manifold modelled on `ℝ⁰` is a point.
* `chartDom φ f q`, `chartConj φ f`: the transport of a periodic `f` to a chart `φ`
  (`chartConj φ f = φ ∘ f ∘ φ⁻¹` on `φ (chartDom φ f q)`, the points whose first `q` iterates
  stay in the chart source).
* `exists_uniform_radius`: the uniform `ε` for `(M, U)`, chosen from one chart ball in `U`
  before `q` and `f`; Claim 1 then gives a nonempty open set of fixed points.
* `isClosed_interior_fixedPoints`: the interior of the fixed point set is closed (Claim 2′ at a
  point of the closure of the non-fixed locus nearest to the centre of a fixed ball).
* `newmanPrimeOrder_of_degreeEqZeroOfFree`: connectedness concludes.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open Set Function Metric Topology Filter

namespace HSFormal.Newman

/-! ### Dimension zero -/

/-- A connected Hausdorff manifold modelled on `ℝ⁰` is a point. -/
theorem subsingleton_of_chartedSpace_zero (M : Type*) [TopologicalSpace M] [T1Space M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 0)) M] [ConnectedSpace M] : Subsingleton M := by
  refine ⟨fun x y => ?_⟩
  have hsrc : (chartAt (EuclideanSpace ℝ (Fin 0)) x).source = {x} := by
    ext z
    constructor
    · intro hz
      exact (chartAt (EuclideanSpace ℝ (Fin 0)) x).injOn hz (mem_chart_source _ x)
        (Subsingleton.elim _ _)
    · rintro rfl
      exact mem_chart_source _ z
  have hopen : IsOpen ({x} : Set M) := hsrc ▸ (chartAt (EuclideanSpace ℝ (Fin 0)) x).open_source
  rcases isClopen_iff.1 ⟨isClosed_singleton, hopen⟩ with h | h
  · exact absurd h (singleton_nonempty x).ne_empty
  · have : y ∈ ({x} : Set M) := h ▸ mem_univ y
    exact (mem_singleton_iff.1 this).symm

/-! ### Transport of a periodic map to a chart -/

section Transport

variable {M : Type*} [TopologicalSpace M] {H : Type*} [TopologicalSpace H]

/-- The points whose first `q` iterates under `f` lie in the source of `φ`. -/
def chartDom (φ : OpenPartialHomeomorph M H) (f : M → M) (q : ℕ) : Set M :=
  {x | ∀ k < q, f^[k] x ∈ φ.source}

/-- The conjugate `φ ∘ f ∘ φ⁻¹`. -/
def chartConj (φ : OpenPartialHomeomorph M H) (f : M → M) : H → H :=
  fun z => φ (f (φ.symm z))

variable {φ : OpenPartialHomeomorph M H} {f : M → M} {q : ℕ}

lemma isOpen_chartDom (hf : Continuous f) : IsOpen (chartDom φ f q) := by
  have : chartDom φ f q = ⋂ k ∈ Iio q, f^[k] ⁻¹' φ.source := by
    ext x
    simp [chartDom]
  rw [this]
  exact (finite_Iio q).isOpen_biInter fun k _ => φ.open_source.preimage (hf.iterate k)

lemma chartDom_subset (hq : 0 < q) : chartDom φ f q ⊆ φ.source := fun _ hx => hx 0 hq

lemma mapsTo_chartDom (hper : ∀ x, f^[q] x = x) :
    MapsTo f (chartDom φ f q) (chartDom φ f q) := by
  intro x hx k hk
  rw [← iterate_succ_apply]
  rcases Nat.lt_or_ge (k + 1) q with h | h
  · exact hx _ h
  · rw [show k.succ = q by omega, hper x]
    exact hx 0 (by omega)

lemma isOpen_image_chartDom (hf : Continuous f) (hq : 0 < q) : IsOpen (φ '' chartDom φ f q) :=
  φ.isOpen_image_of_subset_source (isOpen_chartDom hf) (chartDom_subset hq)

lemma image_chartDom_subset_target (hq : 0 < q) : φ '' chartDom φ f q ⊆ φ.target := by
  rintro _ ⟨x, hx, rfl⟩
  exact φ.map_source (chartDom_subset hq hx)

lemma symm_mem_chartDom (hq : 0 < q) {z : H} (hz : z ∈ φ '' chartDom φ f q) :
    φ.symm z ∈ chartDom φ f q := by
  obtain ⟨x, hx, rfl⟩ := hz
  rwa [φ.left_inv (chartDom_subset hq hx)]

lemma mapsTo_chartConj (hq : 0 < q) (hper : ∀ x, f^[q] x = x) :
    MapsTo (chartConj φ f) (φ '' chartDom φ f q) (φ '' chartDom φ f q) := fun _ hz =>
  ⟨_, mapsTo_chartDom hper (symm_mem_chartDom hq hz), rfl⟩

lemma chartConj_iterate (hq : 0 < q) (hper : ∀ x, f^[q] x = x) (k : ℕ) {z : H}
    (hz : z ∈ φ '' chartDom φ f q) : (chartConj φ f)^[k] z = φ (f^[k] (φ.symm z)) := by
  induction k generalizing z with
  | zero => exact (φ.right_inv (image_chartDom_subset_target hq hz)).symm
  | succ k ih =>
    rw [iterate_succ_apply, ih (mapsTo_chartConj hq hper hz)]
    change φ (f^[k] (φ.symm (φ (f (φ.symm z))))) = _
    rw [φ.left_inv (chartDom_subset hq (mapsTo_chartDom hper (symm_mem_chartDom hq hz))),
      ← iterate_succ_apply]

lemma chartConj_iterate_self (hq : 0 < q) (hper : ∀ x, f^[q] x = x) {z : H}
    (hz : z ∈ φ '' chartDom φ f q) : (chartConj φ f)^[q] z = z := by
  rw [chartConj_iterate hq hper q hz, hper, φ.right_inv (image_chartDom_subset_target hq hz)]

lemma continuousOn_chartConj (hf : Continuous f) (hq : 0 < q) (hper : ∀ x, f^[q] x = x) :
    ContinuousOn (chartConj φ f) (φ '' chartDom φ f q) := by
  have h1 : ContinuousOn φ.symm (φ '' chartDom φ f q) :=
    φ.continuousOn_symm.mono (image_chartDom_subset_target hq)
  have h2 : ContinuousOn (fun z => f (φ.symm z)) (φ '' chartDom φ f q) :=
    hf.comp_continuousOn h1
  exact φ.continuousOn.comp h2 fun z hz =>
    chartDom_subset hq (mapsTo_chartDom hper (symm_mem_chartDom hq hz))

lemma chartConj_eq_iff (hq : 0 < q) (hper : ∀ x, f^[q] x = x) {z : H}
    (hz : z ∈ φ '' chartDom φ f q) : chartConj φ f z = z ↔ f (φ.symm z) = φ.symm z := by
  have hx := symm_mem_chartDom hq hz
  have hzt := φ.right_inv (image_chartDom_subset_target hq hz)
  constructor
  · intro h
    refine φ.injOn (chartDom_subset hq (mapsTo_chartDom hper hx)) (chartDom_subset hq hx) ?_
    change chartConj φ f z = φ (φ.symm z)
    rw [h, hzt]
  · intro h
    change φ (f (φ.symm z)) = z
    rw [h, hzt]

end Transport

/-! ### The uniform `ε` and Claim 1 -/

section Main

/-- **The uniform `ε`** (§2.7). For a nonempty open `U` there is `ε > 0`, chosen before `q` and
`f`, such that every `f` of prime period `q` moving the points of `U` by less than `ε` along
their orbits fixes a nonempty open set pointwise. -/
theorem exists_uniform_radius (hT : DegreeEqZeroOfFree) {m : ℕ} {M : Type*} [MetricSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin (m + 1))) M] {U : Set M} (hU : IsOpen U)
    (hne : U.Nonempty) :
    ∃ ε > 0, ∀ q : ℕ, q.Prime → ∀ f : M ≃ₜ M, (∀ x, f^[q] x = x) →
      (∀ k : ℕ, ∀ x ∈ U, dist (f^[k] x) x < ε) → (interior {x | f x = x}).Nonempty := by
  obtain ⟨x₀, hx₀⟩ := hne
  set φ := chartAt (EuclideanSpace ℝ (Fin (m + 1))) x₀ with hφ
  have hsrc : x₀ ∈ φ.source := mem_chart_source _ x₀
  have hUo : IsOpen (φ '' (U ∩ φ.source)) :=
    φ.isOpen_image_of_subset_source (hU.inter φ.open_source) inter_subset_right
  obtain ⟨r₀, hr₀, hr₀U⟩ := Metric.isOpen_iff.1 hUo (φ x₀) ⟨x₀, ⟨hx₀, hsrc⟩, rfl⟩
  have hr : 0 < r₀ / 2 := by positivity
  have hcU : closedBall (φ x₀) (r₀ / 2) ⊆ φ '' (U ∩ φ.source) :=
    (closedBall_subset_ball (by linarith)).trans hr₀U
  generalize r₀ / 2 = r at hr hcU
  have htgt : closedBall (φ x₀) r ⊆ φ.target := by
    intro z hz
    obtain ⟨x, hx, rfl⟩ := hcU hz
    exact φ.map_source hx.2
  -- the compact `D₁ = φ⁻¹ B̄(c, r) ⊆ U`
  have hD₁c : IsCompact (φ.symm '' closedBall (φ x₀) r) :=
    (isCompact_closedBall _ r).image_of_continuousOn (φ.continuousOn_symm.mono htgt)
  have hD₁U : φ.symm '' closedBall (φ x₀) r ⊆ U ∩ φ.source := by
    rintro _ ⟨z, hz, rfl⟩
    obtain ⟨x, hx, rfl⟩ := hcU hz
    rwa [φ.left_inv hx.2]
  obtain ⟨δ₁, hδ₁, hδ₁s⟩ :=
    hD₁c.exists_thickening_subset_open φ.open_source (hD₁U.trans inter_subset_right)
  have hunif := hD₁c.uniformContinuousAt_of_continuousAt φ
    (fun x hx => φ.continuousAt (hD₁U hx).2)
    (Metric.dist_mem_uniformity (show (0 : ℝ) < r / 32 by positivity))
  obtain ⟨δ₂, hδ₂, hδ₂'⟩ := Metric.mem_uniformity_dist.1 hunif
  refine ⟨min δ₁ δ₂, lt_min hδ₁ hδ₂, fun q hq f hfq hsmall => ?_⟩
  have hq0 : 0 < q := hq.pos
  -- transport to the chart
  have hD₁dom : φ.symm '' closedBall (φ x₀) r ⊆ chartDom φ f q := fun x hx k _ =>
    hδ₁s (mem_thickening_iff.2 ⟨x, hx, (hsmall k x (hD₁U hx).1).trans_le (min_le_left _ _)⟩)
  have hballV : closedBall (φ x₀) r ⊆ φ '' chartDom φ f q := fun z hz =>
    ⟨φ.symm z, hD₁dom ⟨z, hz, rfl⟩, φ.right_inv (htgt hz)⟩
  have hsmall' : ∀ z ∈ closedBall (φ x₀) r, ∀ k,
      dist ((chartConj φ f)^[k] z) z ≤ r / 32 := by
    intro z hz k
    rw [chartConj_iterate hq0 hfq k (hballV hz)]
    have hx : φ.symm z ∈ φ.symm '' closedBall (φ x₀) r := ⟨z, hz, rfl⟩
    have hd : dist (φ.symm z) (f^[k] (φ.symm z)) < δ₂ := by
      rw [dist_comm]
      exact (hsmall k _ (hD₁U hx).1).trans_le (min_le_right _ _)
    have h' : dist (φ (φ.symm z)) (φ (f^[k] (φ.symm z))) < r / 32 := hδ₂' hd hx
    rw [φ.right_inv (htgt hz)] at h'
    rw [dist_comm]
    exact h'.le
  have hfixball := fixed_of_small_orbits hT hq (isOpen_image_chartDom f.continuous hq0)
    (mapsTo_chartConj hq0 hfq) (continuousOn_chartConj f.continuous hq0 hfq)
    (fun z hz => chartConj_iterate_self hq0 hfq hz) (by positivity) hballV hsmall'
  -- `f` fixes `φ⁻¹ B(c, r / 2)`
  have hbt : ball (φ x₀) (r / 2) ⊆ closedBall (φ x₀) r :=
    ball_subset_closedBall.trans (closedBall_subset_closedBall (by linarith))
  refine ⟨x₀, mem_interior.2 ⟨φ.symm '' ball (φ x₀) (r / 2), ?_,
    φ.isOpen_image_symm_of_subset_target isOpen_ball (hbt.trans htgt),
    ⟨φ x₀, mem_ball_self (by positivity), φ.left_inv hsrc⟩⟩⟩
  rintro _ ⟨z, hz, rfl⟩
  exact (chartConj_eq_iff hq0 hfq (hballV (hbt hz))).1 (hfixball z hz)

/-! ### Closedness of the interior of the fixed point set (Claim 2′) -/

/-- The interior of the fixed point set of a homeomorphism of prime period is closed (§2.7). -/
theorem isClosed_interior_fixedPoints (hT : DegreeEqZeroOfFree) {m : ℕ} {M : Type*}
    [MetricSpace M] [ChartedSpace (EuclideanSpace ℝ (Fin (m + 1))) M] {q : ℕ} (hq : q.Prime)
    (f : M ≃ₜ M) (hfq : ∀ x, f^[q] x = x) : IsClosed (interior {x | f x = x}) := by
  have hq0 : 0 < q := hq.pos
  rw [← closure_subset_iff_isClosed]
  intro x₁ hx₁
  by_contra hx₁O
  have hFcl : IsClosed {x | f x = x} := isClosed_eq f.continuous continuous_id
  have hfx₁ : f x₁ = x₁ := by
    have := closure_mono interior_subset hx₁
    rwa [hFcl.closure_eq] at this
  set ψ := chartAt (EuclideanSpace ℝ (Fin (m + 1))) x₁ with hψ
  have hx₁src : x₁ ∈ ψ.source := mem_chart_source _ x₁
  have hx₁dom : x₁ ∈ chartDom ψ f q := fun k _ => by rw [iterate_fixed hfx₁]; exact hx₁src
  have hV : IsOpen (ψ '' chartDom ψ f q) := isOpen_image_chartDom f.continuous hq0
  have hgc : ContinuousOn (chartConj ψ f) (ψ '' chartDom ψ f q) :=
    continuousOn_chartConj f.continuous hq0 hfq
  have hz₁V : ψ x₁ ∈ ψ '' chartDom ψ f q := ⟨x₁, hx₁dom, rfl⟩
  obtain ⟨η, hη, hηV⟩ := Metric.isOpen_iff.1 hV (ψ x₁) hz₁V
  -- a point `x'` of `O = interior (Fix f)` with `ψ x'` within `η / 4` of `ψ x₁`
  have hnhd : chartDom ψ f q ∩ ψ ⁻¹' ball (ψ x₁) (η / 4) ∈ 𝓝 x₁ :=
    inter_mem ((isOpen_chartDom f.continuous).mem_nhds hx₁dom)
      ((ψ.continuousAt hx₁src).preimage_mem_nhds (ball_mem_nhds _ (by positivity)))
  obtain ⟨x', ⟨hx'dom, hx'b⟩, hx'O⟩ := mem_closure_iff_nhds.1 hx₁ _ hnhd
  have hOV : IsOpen (ψ '' (interior {x | f x = x} ∩ chartDom ψ f q)) :=
    ψ.isOpen_image_of_subset_source (isOpen_interior.inter (isOpen_chartDom f.continuous))
      (inter_subset_right.trans (chartDom_subset hq0))
  obtain ⟨t₀, ht₀, ht₀O⟩ := Metric.isOpen_iff.1 hOV (ψ x') ⟨x', ⟨hx'O, hx'dom⟩, rfl⟩
  have ha₀ : dist (ψ x') (ψ x₁) < η / 4 := hx'b
  generalize ψ x' = a₀ at ha₀ ht₀O
  -- `B(a₀, t₀)` is fixed by the conjugate `g`
  have hfixO : ∀ z ∈ ball a₀ t₀, z ∈ ψ '' chartDom ψ f q ∧ chartConj ψ f z = z := by
    intro z hz
    obtain ⟨x, ⟨hxO, hxdom⟩, rfl⟩ := ht₀O hz
    have hzV : ψ x ∈ ψ '' chartDom ψ f q := ⟨x, hxdom, rfl⟩
    refine ⟨hzV, (chartConj_eq_iff hq0 hfq hzV).2 ?_⟩
    rw [ψ.left_inv (chartDom_subset hq0 hxdom)]
    have h2 : x ∈ {x | f x = x} := interior_subset hxO
    exact h2
  -- the non-fixed locus `NF` of `g`, and `ψ x₁ ∈ closure NF`
  have hNFo : IsOpen ((ψ '' chartDom ψ f q) \ {z | chartConj ψ f z = z}) :=
    isOpen_diff_fixedPoints hV hgc
  have hz₁NF : ψ x₁ ∈ closure ((ψ '' chartDom ψ f q) \ {z | chartConj ψ f z = z}) := by
    rw [Metric.mem_closure_iff]
    intro s hs
    have hopen : IsOpen (ψ.symm '' (ball (ψ x₁) s ∩ ψ '' chartDom ψ f q)) :=
      ψ.isOpen_image_symm_of_subset_target (isOpen_ball.inter hV)
        (inter_subset_right.trans (image_chartDom_subset_target hq0))
    have hmem : x₁ ∈ ψ.symm '' (ball (ψ x₁) s ∩ ψ '' chartDom ψ f q) :=
      ⟨ψ x₁, ⟨mem_ball_self hs, hz₁V⟩, ψ.left_inv hx₁src⟩
    have hns : ¬ (ψ.symm '' (ball (ψ x₁) s ∩ ψ '' chartDom ψ f q) ⊆ {x | f x = x}) :=
      fun hsub => hx₁O (mem_interior.2 ⟨_, hsub, hopen, hmem⟩)
    obtain ⟨_, ⟨z, ⟨hzb, hzV⟩, rfl⟩, hnf⟩ := not_subset.1 hns
    exact ⟨z, ⟨hzV, fun hgz => hnf ((chartConj_eq_iff hq0 hfq hzV).1 hgz)⟩, by
      rw [dist_comm]; exact hzb⟩
  generalize hNFdef : (ψ '' chartDom ψ f q) \ {z | chartConj ψ f z = z} = NF at hNFo hz₁NF
  have hNF : ∀ z, z ∈ NF ↔ z ∈ ψ '' chartDom ψ f q ∧ chartConj ψ f z ≠ z := by
    intro z; rw [← hNFdef]; rfl
  -- the point `b` of `closure NF ∩ B̄(a₀, η / 2)` nearest to `a₀`
  have hNc : IsCompact (closure NF ∩ closedBall a₀ (η / 2)) :=
    (isCompact_closedBall a₀ (η / 2)).inter_left isClosed_closure
  have hz₁N : ψ x₁ ∈ closure NF ∩ closedBall a₀ (η / 2) :=
    ⟨hz₁NF, mem_closedBall.2 (by rw [dist_comm]; linarith)⟩
  obtain ⟨b, hbN, hbmin⟩ := hNc.exists_isMinOn ⟨_, hz₁N⟩
    (f := fun z => dist z a₀) (continuous_id.dist continuous_const).continuousOn
  have hrz : dist b a₀ ≤ dist (ψ x₁) a₀ := hbmin hz₁N
  have hrt : t₀ ≤ dist b a₀ := by
    by_contra hlt'
    have hlt := not_le.1 hlt'
    have hdisj : Disjoint (ball a₀ t₀) NF :=
      disjoint_left.2 fun z hz hzNF => ((hNF z).1 hzNF).2 (hfixO z hz).2
    exact disjoint_left.1 (hdisj.closure_right isOpen_ball) (mem_ball.2 hlt) hbN.1
  generalize hrdef : dist b a₀ = r at hrz hrt
  have hr : 0 < r := ht₀.trans_le hrt
  have hballNF : Disjoint (ball a₀ r) NF := by
    refine disjoint_left.2 fun z hz hzNF => ?_
    have hza := mem_ball.1 hz
    have hzN : z ∈ closure NF ∩ closedBall a₀ (η / 2) :=
      ⟨subset_closure hzNF, mem_closedBall.2 (by rw [dist_comm] at ha₀; linarith)⟩
    have h1 : dist b a₀ ≤ dist z a₀ := hbmin hzN
    linarith
  have hcballNF : Disjoint (closedBall a₀ r) NF := by
    rw [← closure_ball a₀ hr.ne']
    exact (hballNF.symm.closure_right hNFo).symm
  have hcballV : closedBall a₀ r ⊆ ψ '' chartDom ψ f q := fun z hz => hηV (mem_ball.2 (by
    have h1 := mem_closedBall.1 hz
    have h2 := dist_triangle z a₀ (ψ x₁)
    have h3 := dist_comm (ψ x₁) a₀
    linarith))
  have hfixball : ∀ z ∈ closedBall a₀ r, chartConj ψ f z = z := fun z hz => by
    by_contra h
    exact disjoint_left.1 hcballNF hz ((hNF z).2 ⟨hcballV hz, h⟩)
  have hb : b ∈ sphere a₀ r := mem_sphere.2 hrdef
  have hacc : ∀ s > 0, ∃ z ∈ ψ '' chartDom ψ f q ∩ ball b s, chartConj ψ f z ≠ z := by
    intro s hs
    obtain ⟨z, hzNF, hzb⟩ := Metric.mem_closure_iff.1 hbN.1 s hs
    obtain ⟨hzV, hgz⟩ := (hNF z).1 hzNF
    exact ⟨z, ⟨hzV, mem_ball.2 (by rw [dist_comm]; exact hzb)⟩, hgz⟩
  exact false_of_fixed_ball_touching hT hq hV (mapsTo_chartConj hq0 hfq) hgc
    (fun z hz => chartConj_iterate_self hq0 hfq hz) hr hcballV hfixball hb hacc

end Main

/-! ### Newman's theorem for prime order -/

/-- **Newman's theorem for prime order**, from the transfer vanishing lemma (N7). -/
theorem newmanPrimeOrder_of_degreeEqZeroOfFree (hT : DegreeEqZeroOfFree) : NewmanPrimeOrder := by
  intro n M _ _ _ _ U hU hUne
  cases n with
  | zero =>
    have := subsingleton_of_chartedSpace_zero M
    exact ⟨1, one_pos, fun _ _ _ _ _ _ => Subsingleton.elim _ _⟩
  | succ m =>
    obtain ⟨ε, hε, hfix⟩ := exists_uniform_radius (m := m) hT hU hUne
    refine ⟨ε, hε, fun q hq f hfq hsmall => ?_⟩
    rcases isClopen_iff.1 ⟨isClosed_interior_fixedPoints (m := m) hT hq f hfq, isOpen_interior⟩
      with h | h
    · exact absurd h (hfix q hq f hfq hsmall).ne_empty
    · intro x
      have h1 : x ∈ interior {x | f x = x} := h ▸ mem_univ x
      have h2 : x ∈ {x | f x = x} := interior_subset h1
      exact h2

end HSFormal.Newman

end

end _Consolidated_003
