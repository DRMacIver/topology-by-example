/-
Copyright (c) 2026 A. Dabrowski, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.LTheory.Part01
public import HSFormal.LTheory.Part02
public import HSFormal.LTheory.Part03
public import Mathlib.Algebra.Colimit.Module
public import Mathlib.RepresentationTheory.Maschke

/-!
# `HSFormal.LTheory.Part04`

Consolidated from 9 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: HSFormal.LTheory.Model.LineComplex
section _Consolidated_001

@[expose] public section

/-!
# Tensoring with the cellular real line (lower L-theory model, module 4)

Abstractly, the cellular line is encoded by **line data** `L = (Δ, s)`: a duality-preserving
functor `Δ : A ⟶ B` with a unitary natural automorphism `s` (the shift of the line).  For
`C_ℤ(A)` this is the constant functor and the shift by one (`CZ.lineData`).

For a complex `C` over `A`, `L.cx C = Cone(s - 1 : ΔC ⟶ ΔC)` is `C ⊗ C(ℝ)`: the `ΔC` summand of
the cone is the vertex part `v ⊗ C`, the shifted summand the edge part `e ⊗ C`.  Chain maps and
homotopies act diagonally (`L.map`, `L.htpy`).

The duality of the line enters through the chain maps
`L.θ a b M C : (L.cx C)^{M+1-*} ⟶ L.cx (C^{M-*})`, `(e', v') ↦ (x s⁻¹ v', (-1)^r x e')` for
`x = a + b s` (`cf`, `cf'`): natural (`θ_natural`), with transpose `θ b a` (`θ_transpose`);
`θ 1 0` is an isomorphism (`θIso`) and `θ a b ≃ θ (a + b) 0` (`θHtpy`).  The strictly
symmetric choice `a = b = ½` (`L.θs`) is the `ℚ`-averaged duality `½([v-1, v] + [v, v+1])`.

`L.sym P = (L.cx P.C, L.map P.p, θs ≫ L.map P.φ)` is `P ⊗ ℝ` (Poincaré via `θ 1 0`), with
`symSumIsometry : (P ⊕ Q) ⊗ ℝ ≃ P ⊗ ℝ ⊕ Q ⊗ ℝ`.  Component identities are proved by the
normal-form tactic `line_simp`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber

noncomputable section

/-! ### Homotopies of cone maps -/

section ConeHomotopy

variable {V : Type*} [Category V] [Preadditive V] [HasBinaryBiproducts V]
  {K L K' L' : ChainComplex V ℤ} {a : K ⟶ L} {b : K' ⟶ L'}
  {m m' : K ⟶ K'} {n n' : L ⟶ L'} (h : m ≫ b = a ≫ n) (h' : m' ≫ b = a ≫ n')

/-- Compatible homotopies of the components of two squares give a homotopy of the induced maps
of cones, `(x, y) ↦ (-H_m x, H_n y)`. -/
def coneMapHomotopy (Hm : Homotopy m m') (Hn : Homotopy n n')
    (hc : ∀ i k, Hm.hom i k ≫ b.f k = a.f i ≫ Hn.hom i k) :
    Homotopy (coneMap m n h) (coneMap m' n' h') where
  hom i i' := if hi : (ComplexShape.down ℤ).Rel i' i then
      -(fstX a i (i - 1) (by simp) ≫ Hm.hom (i - 1) i ≫ inlX b i i' hi) +
        sndX a i ≫ Hn.hom i i' ≫ inrX b i'
    else 0
  zero i i' hi := dite_eq_right hi
  comm i := by
    have h₁ : (ComplexShape.down ℤ).Rel i (i - 1) := by simp
    have h₂ : (ComplexShape.down ℤ).Rel (i - 1) (i - 1 - 1) := by simp
    have h₃ : (ComplexShape.down ℤ).Rel (i + 1) i := by simp
    rw [dNext_eq _ h₁, prevD_eq _ h₃, dite_eq_left h₁, dite_eq_left h₃]
    have em := Hm.comm (i - 1)
    have en := Hn.comm i
    rw [dNext_eq _ h₂, prevD_eq _ h₁] at em
    rw [dNext_eq _ h₁, prevD_eq _ h₃] at en
    apply ext_from_X a (i - 1) i h₁
    · apply ext_to_X b i (i - 1) h₁
      · simp only [homotopyCofiber_d, coneMap_f_fstX, add_comp, assoc,
          comp_add, inlX_d_assoc a i (i - 1) (i - 1 - 1) h₁ h₂, neg_comp, inlX_fstX_assoc,
          inlX_sndX_assoc, zero_comp, add_zero, inrX_fstX_assoc, neg_neg, comp_neg,
          d_fstX b (i + 1) i (i - 1) h₃ h₁, inlX_fstX, comp_zero, neg_zero,
          zero_add]
        rw [em]
        simp only [comp_id, inrX_fstX, comp_zero, add_zero]
      · simp only [homotopyCofiber_d, coneMap_f_sndX, add_comp, assoc,
          comp_add, inlX_d_assoc a i (i - 1) (i - 1 - 1) h₁ h₂, neg_comp, inlX_fstX_assoc,
          inlX_sndX_assoc, zero_comp, add_zero, inrX_fstX_assoc, comp_neg,
          d_sndX b (i + 1) i h₃, inlX_sndX, inrX_sndX_assoc, comp_zero,
          neg_zero, zero_add, inrX_sndX, comp_id]
        rw [hc, add_neg_cancel]
    · apply ext_to_X b i (i - 1) h₁
      · simp only [homotopyCofiber_d, coneMap_f_fstX, add_comp, assoc,
          comp_add, inrX_d_assoc, inrX_fstX_assoc, zero_comp, neg_comp, inrX_sndX_assoc,
          comp_neg, d_fstX b (i + 1) i (i - 1) h₃ h₁, inrX_fstX, comp_zero, neg_zero,
          zero_add, add_zero]
      · simp only [homotopyCofiber_d, coneMap_f_sndX, add_comp, assoc,
          comp_add, inrX_d_assoc, inrX_fstX_assoc, zero_comp, neg_comp, inrX_sndX_assoc,
          comp_neg, d_sndX b (i + 1) i h₃, inrX_sndX, comp_zero, neg_zero, zero_add, comp_id]
        exact en

end ConeHomotopy

lemma coneMap_congr {V : Type*} [Category V] [Preadditive V] [HasBinaryBiproducts V]
    {K L K' L' : ChainComplex V ℤ} {a : K ⟶ L} {b : K' ⟶ L'} {m m' : K ⟶ K'} {n n' : L ⟶ L'}
    (h : m ≫ b = a ≫ n) (hm : m = m') (hn : n = n') :
    coneMap m n h = coneMap m' n' (hm ▸ hn ▸ h) := by
  subst hm hn; rfl



lemma negOnePow_sub_one' (r : ℤ) : (r - 1).negOnePow = -r.negOnePow := by
  rw [show r = r - 1 + 1 by ring, Int.negOnePow_succ]; simp

@[simp]
lemma units_smul_units_smul_self {V : Type*} [Category V] [Preadditive V] {X Y : V} (u : ℤˣ)
    (f : X ⟶ Y) : u • u • f = f := by
  rw [smul_smul, Int.units_mul_self, one_smul]

@[reassoc]
lemma XIsoOfEq_comp_star_d {V : Type*} [Category V] [Preadditive V] (J : StrictInvolution V)
    (K : ChainComplex V ℤ) (a : ℤ) {b b' : ℤ} (h : b = b') :
    (K.XIsoOfEq h).hom ≫ J.star (K.d a b') = J.star (K.d a b) := by
  subst h; simp


@[simp]
lemma star_XIsoOfEq_hom {V : Type*} [Category V] [Preadditive V] (J : StrictInvolution V)
    (K : ChainComplex V ℤ) {a b : ℤ} (h : a = b) : J.star (K.XIsoOfEq h).hom = (K.XIsoOfEq h).inv := by
  subst h; simp

@[simp]
lemma star_XIsoOfEq_inv {V : Type*} [Category V] [Preadditive V] (J : StrictInvolution V)
    (K : ChainComplex V ℤ) {a b : ℤ} (h : a = b) : J.star (K.XIsoOfEq h).inv = (K.XIsoOfEq h).hom := by
  subst h; simp

lemma XIsoOfEq_inv_eq {V : Type*} [Category V] [Preadditive V]
    (K : ChainComplex V ℤ) {a b : ℤ} (h : a = b) : (K.XIsoOfEq h).inv = (K.XIsoOfEq h.symm).hom := by
  subst h; simp

section ConeIdx

variable {V : Type*} [Category V] [Preadditive V] [HasBinaryBiproducts V]
  {K L' : ChainComplex V ℤ} (φ : K ⟶ L')

@[reassoc (attr := simp)]
lemma inlX_fstX' {i k k' : ℤ} (h : (ComplexShape.down ℤ).Rel i k)
    (h' : (ComplexShape.down ℤ).Rel i k') :
    inlX φ k i h ≫ fstX φ i k' h' =
      (K.XIsoOfEq (by simp only [ComplexShape.down_Rel] at h h'; omega)).hom := by
  obtain rfl : k' = k := by simp only [ComplexShape.down_Rel] at h h'; omega
  simp

/-- `inlX_d` with the next index fixed to `j - 1`. -/
@[reassoc]
lemma inlX_d'' {i j : ℤ} (hij : (ComplexShape.down ℤ).Rel i j) :
    inlX φ j i hij ≫ homotopyCofiber.d φ i j =
      -K.d j (j - 1) ≫ inlX φ (j - 1) j (by simp) + φ.f j ≫ inrX φ j :=
  inlX_d φ i j (j - 1) hij (by simp)

variable (J : StrictInvolution V)

@[reassoc]
lemma star_fstX_star_d {i i' k : ℤ} (hi : (ComplexShape.down ℤ).Rel i i')
    (hk : (ComplexShape.down ℤ).Rel i' k) :
    J.star (fstX φ i' k hk) ≫ J.star (homotopyCofiber.d φ i i') =
      -(J.star (K.d i' k) ≫ J.star (fstX φ i i' hi)) := by
  rw [← J.star_comp, d_fstX φ i i' k hi hk, J.star_neg, J.star_comp]

@[reassoc]
lemma star_sndX_star_d {i i' : ℤ} (hi : (ComplexShape.down ℤ).Rel i i') :
    J.star (sndX φ i') ≫ J.star (homotopyCofiber.d φ i i') =
      J.star (φ.f i') ≫ J.star (fstX φ i i' hi) + J.star (L'.d i i') ≫ J.star (sndX φ i) := by
  rw [← J.star_comp, d_sndX φ i i' hi, J.star_add, J.star_comp, J.star_comp]

/-- Maps into `Cone(φ)_i` seen as a dual object are determined by `inlX^*`, `inrX^*`. -/
lemma ext_to_star {i k : ℤ} (h : (ComplexShape.down ℤ).Rel i k) {Z : V}
    {f g : Z ⟶ (homotopyCofiber φ).X i}
    (h₁ : f ≫ J.star (inlX φ k i h) = g ≫ J.star (inlX φ k i h))
    (h₂ : f ≫ J.star (inrX φ i) = g ≫ J.star (inrX φ i)) : f = g := by
  have e (x : Z ⟶ (homotopyCofiber φ).X i) : x = x ≫ J.star (inlX φ k i h) ≫
      J.star (fstX φ i k h) + x ≫ J.star (inrX φ i) ≫ J.star (sndX φ i) := by
    rw [← J.star_comp, ← J.star_comp, ← comp_add, ← J.star_add, ← cone.id_X]
    simp
  rw [e f, e g, reassoc_of% h₁, reassoc_of% h₂]

end ConeIdx


section ConeEqToHom

variable {V : Type*} [Category V] [Preadditive V] [HasBinaryBiproducts V]
  {K L' : ChainComplex V ℤ} (φ : K ⟶ L')

@[reassoc]
lemma inrX_eqToHom' {i i' : ℤ} (h : i = i') :
    inrX φ i ≫ eqToHom (congrArg (homotopyCofiber φ).X h) = (L'.XIsoOfEq h).hom ≫ inrX φ i' := by
  subst h; simp

@[reassoc]
lemma inlX_eqToHom' {k i i' : ℤ} (hk : (ComplexShape.down ℤ).Rel i k) (h : i = i') :
    inlX φ k i hk ≫ eqToHom (congrArg (homotopyCofiber φ).X h) =
      (K.XIsoOfEq (show k = i' - 1 by simp only [ComplexShape.down_Rel] at hk; omega)).hom ≫
        inlX φ (i' - 1) i' (by simp) := by
  subst h
  obtain rfl : k = i - 1 := by simp only [ComplexShape.down_Rel] at hk; omega
  simp

end ConeEqToHom

/-- Discharger for the shape side conditions `(ComplexShape.down ℤ).Rel i j`. -/
macro "down_rel" : tactic => `(tactic| first | omega | (simp only [ComplexShape.down_Rel]; omega))


/-! ### Line data and the line complex -/

/-- **Line data** `(Δ, s)`: a duality-preserving functor with a unitary natural automorphism
(the shift of the cellular line). -/
structure LineData (A B : InvCat) where
  /-- The functor placing an object along the line. -/
  Δ : A ⟶ B
  /-- The shift by one cell. -/
  s : InvCat.UnitaryIso Δ Δ

namespace LineData

variable {A B : InvCat} (L : LineData A B)

@[reassoc (attr := simp)]
lemma s_hom_inv (X : A) : L.s.iso.hom.app X ≫ L.s.iso.inv.app X = 𝟙 _ :=
  L.s.iso.hom_inv_id_app X

@[reassoc (attr := simp)]
lemma s_inv_hom (X : A) : L.s.iso.inv.app X ≫ L.s.iso.hom.app X = 𝟙 _ :=
  L.s.iso.inv_hom_id_app X

@[reassoc (attr := simp)]
lemma s_hom_nat {X Y : A} (f : X ⟶ Y) :
    L.Δ.F.map f ≫ L.s.iso.hom.app Y = L.s.iso.hom.app X ≫ L.Δ.F.map f :=
  L.s.iso.hom.naturality f

@[reassoc (attr := simp)]
lemma s_inv_nat {X Y : A} (f : X ⟶ Y) :
    L.Δ.F.map f ≫ L.s.iso.inv.app Y = L.s.iso.inv.app X ≫ L.Δ.F.map f :=
  L.s.iso.inv.naturality f

@[simp]
lemma star_s_hom (X : A) : B.inv.star (L.s.iso.hom.app X) = L.s.iso.inv.app X :=
  L.s.star_hom X

@[simp]
lemma star_s_inv (X : A) : B.inv.star (L.s.iso.inv.app X) = L.s.iso.hom.app X :=
  L.s.star_inv X

/-- `s - 1 : ΔC ⟶ ΔC`, the differential of the line. -/
def g (C : ChainComplex A ℤ) : L.Δ.mapC C ⟶ L.Δ.mapC C where
  f i := L.s.iso.hom.app (C.X i) - 𝟙 _
  comm' i j _ := by simp [sub_comp, comp_sub]

@[simp] lemma g_f (C : ChainComplex A ℤ) (i : ℤ) :
    (L.g C).f i = L.s.iso.hom.app (C.X i) - 𝟙 _ := rfl

/-- **The line complex** `C ⊗ C(ℝ) = Cone(s - 1 : ΔC ⟶ ΔC)`. -/
abbrev cx (C : ChainComplex A ℤ) : ChainComplex B ℤ := cone (L.g C)

lemma mapH_comp_g {C D : ChainComplex A ℤ} (f : C ⟶ D) :
    L.Δ.mapH f ≫ L.g D = L.g C ≫ L.Δ.mapH f := by
  ext i; simp [sub_comp, comp_sub]

/-- A chain map acts diagonally on the line complexes. -/
def map {C D : ChainComplex A ℤ} (f : C ⟶ D) : L.cx C ⟶ L.cx D :=
  coneMap (L.Δ.mapH f) (L.Δ.mapH f) (L.mapH_comp_g f)

variable {L}

@[reassoc (attr := simp)]
lemma inlX_map {C D : ChainComplex A ℤ} (f : C ⟶ D) (i k : ℤ)
    (hk : (ComplexShape.down ℤ).Rel i k) :
    inlX (L.g C) k i hk ≫ (L.map f).f i = L.Δ.F.map (f.f k) ≫ inlX (L.g D) k i hk :=
  inlX_coneMap_f _ i k hk

@[reassoc (attr := simp)]
lemma inrX_map {C D : ChainComplex A ℤ} (f : C ⟶ D) (i : ℤ) :
    inrX (L.g C) i ≫ (L.map f).f i = L.Δ.F.map (f.f i) ≫ inrX (L.g D) i :=
  inrX_coneMap_f _ i

@[reassoc (attr := simp)]
lemma map_fstX {C D : ChainComplex A ℤ} (f : C ⟶ D) (i k : ℤ)
    (hk : (ComplexShape.down ℤ).Rel i k) :
    (L.map f).f i ≫ fstX (L.g D) i k hk = fstX (L.g C) i k hk ≫ L.Δ.F.map (f.f k) :=
  coneMap_f_fstX _ i k hk

@[reassoc (attr := simp)]
lemma map_sndX {C D : ChainComplex A ℤ} (f : C ⟶ D) (i : ℤ) :
    (L.map f).f i ≫ sndX (L.g D) i = sndX (L.g C) i ≫ L.Δ.F.map (f.f i) :=
  coneMap_f_sndX _ i

variable (L)

@[reassoc (attr := simp)]
lemma map_comp {C D E : ChainComplex A ℤ} (f : C ⟶ D) (f' : D ⟶ E) :
    L.map (f ≫ f') = L.map f ≫ L.map f' := by
  rw [map, map, map, coneMap_comp]
  exact coneMap_congr _ (Functor.map_comp _ _ _) (Functor.map_comp _ _ _)

@[simp]
lemma map_id (C : ChainComplex A ℤ) : L.map (𝟙 C) = 𝟙 _ := by
  rw [map, coneMap_congr _ ((L.Δ.F.mapHomologicalComplex _).map_id C)
    ((L.Δ.F.mapHomologicalComplex _).map_id C)]
  exact coneMap_id _

@[simp]
lemma map_add {C D : ChainComplex A ℤ} (f f' : C ⟶ D) :
    L.map (f + f') = L.map f + L.map f' := by
  rw [map, map, map, ← coneMap_add]
  exact coneMap_congr _ (Functor.map_add _) (Functor.map_add _)

@[simp]
lemma map_zero (C D : ChainComplex A ℤ) : L.map (0 : C ⟶ D) = 0 := by
  rw [map, ← coneMap_zero]
  exact coneMap_congr _ (Functor.map_zero _ _ _) (Functor.map_zero _ _ _)

@[simp]
lemma map_neg {C D : ChainComplex A ℤ} (f : C ⟶ D) : L.map (-f) = -L.map f := by
  rw [eq_neg_iff_add_eq_zero, ← map_add, neg_add_cancel, map_zero]

/-- A homotopy acts diagonally on the line complexes. -/
def htpy {C D : ChainComplex A ℤ} {f f' : C ⟶ D} (H : Homotopy f f') :
    Homotopy (L.map f) (L.map f') :=
  coneMapHomotopy _ _ (L.Δ.F.mapHomotopy H) (L.Δ.F.mapHomotopy H) fun i k ↦ by
    simp [sub_comp, comp_sub]


@[reassoc]
lemma s_hom_XIsoOfEq (C : ChainComplex A ℤ) {a b : ℤ} (h : a = b) :
    L.s.iso.hom.app (C.X a) ≫ ((L.Δ.mapC C).XIsoOfEq h).hom =
      ((L.Δ.mapC C).XIsoOfEq h).hom ≫ L.s.iso.hom.app (C.X b) := by
  subst h; simp

@[reassoc]
lemma s_inv_XIsoOfEq (C : ChainComplex A ℤ) {a b : ℤ} (h : a = b) :
    L.s.iso.inv.app (C.X a) ≫ ((L.Δ.mapC C).XIsoOfEq h).hom =
      ((L.Δ.mapC C).XIsoOfEq h).hom ≫ L.s.iso.inv.app (C.X b) := by
  subst h; simp

@[reassoc]
lemma s_hom_XIsoOfEq_inv (C : ChainComplex A ℤ) {a b : ℤ} (h : b = a) :
    L.s.iso.hom.app (C.X a) ≫ ((L.Δ.mapC C).XIsoOfEq h).inv =
      ((L.Δ.mapC C).XIsoOfEq h).inv ≫ L.s.iso.hom.app (C.X b) := by
  subst h; simp

@[reassoc]
lemma s_inv_XIsoOfEq_inv (C : ChainComplex A ℤ) {a b : ℤ} (h : b = a) :
    L.s.iso.inv.app (C.X a) ≫ ((L.Δ.mapC C).XIsoOfEq h).inv =
      ((L.Δ.mapC C).XIsoOfEq h).inv ≫ L.s.iso.inv.app (C.X b) := by
  subst h; simp

@[reassoc]
lemma s_hom_map {X Y : A} (f : X ⟶ Y) :
    L.s.iso.hom.app X ≫ L.Δ.F.map f = L.Δ.F.map f ≫ L.s.iso.hom.app Y :=
  (L.s.iso.hom.naturality f).symm

@[reassoc]
lemma s_inv_map {X Y : A} (f : X ⟶ Y) :
    L.s.iso.inv.app X ≫ L.Δ.F.map f = L.Δ.F.map f ≫ L.s.iso.inv.app Y :=
  (L.s.iso.inv.naturality f).symm

@[reassoc]
lemma s_hom_star_map {X Y : A} (f : X ⟶ Y) :
    L.s.iso.hom.app Y ≫ B.inv.star (L.Δ.F.map f) = B.inv.star (L.Δ.F.map f) ≫ L.s.iso.hom.app X := by
  rw [← L.Δ.map_star]; exact (L.s.iso.hom.naturality _).symm

@[reassoc]
lemma s_inv_star_map {X Y : A} (f : X ⟶ Y) :
    L.s.iso.inv.app Y ≫ B.inv.star (L.Δ.F.map f) = B.inv.star (L.Δ.F.map f) ≫ L.s.iso.inv.app X := by
  rw [← L.Δ.map_star]; exact (L.s.iso.inv.naturality _).symm

@[reassoc]
lemma XIsoOfEq_map {C D : ChainComplex A ℤ} (f : C ⟶ D) {a b : ℤ} (h : a = b) :
    ((L.Δ.mapC C).XIsoOfEq h).hom ≫ L.Δ.F.map (f.f b) =
      L.Δ.F.map (f.f a) ≫ ((L.Δ.mapC D).XIsoOfEq h).hom := by
  subst h; simp

@[reassoc]
lemma XIsoOfEq_star_map {C D : ChainComplex A ℤ} (f : C ⟶ D) {a b : ℤ} (h : a = b) :
    ((L.Δ.mapC D).XIsoOfEq h).hom ≫ B.inv.star (L.Δ.F.map (f.f b)) =
      B.inv.star (L.Δ.F.map (f.f a)) ≫ ((L.Δ.mapC C).XIsoOfEq h).hom := by
  subst h; simp

@[reassoc]
lemma XIsoOfEq_inv_star_map {C D : ChainComplex A ℤ} (f : C ⟶ D) {a b : ℤ} (h : b = a) :
    ((L.Δ.mapC D).XIsoOfEq h).inv ≫ B.inv.star (L.Δ.F.map (f.f b)) =
      B.inv.star (L.Δ.F.map (f.f a)) ≫ ((L.Δ.mapC C).XIsoOfEq h).inv := by
  subst h; simp

@[reassoc]
lemma XIsoOfEq_inv_map {C D : ChainComplex A ℤ} (f : C ⟶ D) {a b : ℤ} (h : b = a) :
    ((L.Δ.mapC C).XIsoOfEq h).inv ≫ L.Δ.F.map (f.f b) =
      L.Δ.F.map (f.f a) ≫ ((L.Δ.mapC D).XIsoOfEq h).inv := by
  subst h; simp

variable {L} in
@[reassoc]
lemma star_fstX_star_map {C D : ChainComplex A ℤ} (f : C ⟶ D) {i k : ℤ}
    (hk : (ComplexShape.down ℤ).Rel i k) :
    B.inv.star (fstX (L.g D) i k hk) ≫ B.inv.star ((L.map f).f i) =
      B.inv.star (L.Δ.F.map (f.f k)) ≫ B.inv.star (fstX (L.g C) i k hk) := by
  rw [← B.inv.star_comp, map_fstX, B.inv.star_comp]

variable {L} in
@[reassoc]
lemma star_sndX_star_map {C D : ChainComplex A ℤ} (f : C ⟶ D) (i : ℤ) :
    B.inv.star (sndX (L.g D) i) ≫ B.inv.star ((L.map f).f i) =
      B.inv.star (L.Δ.F.map (f.f i)) ≫ B.inv.star (sndX (L.g C) i) := by
  rw [← B.inv.star_comp, map_sndX, B.inv.star_comp]

@[reassoc]
lemma XIsoOfEq_map_fam {C D : ChainComplex A ℤ} (F : ∀ i j, C.X i ⟶ D.X j) {a a' : ℤ}
    (h : a = a') (b : ℤ) :
    ((L.Δ.mapC C).XIsoOfEq h).hom ≫ L.Δ.F.map (F a' b) = L.Δ.F.map (F a b) := by
  subst h; simp

@[reassoc]
lemma map_fam_XIsoOfEq {C D : ChainComplex A ℤ} (F : ∀ i j, C.X i ⟶ D.X j) (a : ℤ) {b b' : ℤ}
    (h : b = b') :
    L.Δ.F.map (F a b) ≫ ((L.Δ.mapC D).XIsoOfEq h).hom = L.Δ.F.map (F a b') := by
  subst h; simp

@[reassoc]
lemma XIsoOfEq_star_map_fam {C D : ChainComplex A ℤ} (F : ∀ i j, C.X i ⟶ D.X j) {b b' : ℤ}
    (h : b = b') (a : ℤ) :
    ((L.Δ.mapC D).XIsoOfEq h).hom ≫ B.inv.star (L.Δ.F.map (F a b')) =
      B.inv.star (L.Δ.F.map (F a b)) := by
  subst h; simp

@[reassoc]
lemma star_map_fam_XIsoOfEq {C D : ChainComplex A ℤ} (F : ∀ i j, C.X i ⟶ D.X j) (b : ℤ)
    {a a' : ℤ} (h : a = a') :
    B.inv.star (L.Δ.F.map (F a b)) ≫ ((L.Δ.mapC C).XIsoOfEq h).hom =
      B.inv.star (L.Δ.F.map (F a' b)) := by
  subst h; simp


lemma mapC_dual_XIsoOfEq (C : ChainComplex A ℤ) {a b : ℤ} (h : a = b) :
    (L.Δ.mapC (dualComplex A.inv M C)).XIsoOfEq h =
      (L.Δ.mapC C).XIsoOfEq (show M - a = M - b by omega) := by
  subst h; rfl

lemma map_eqToHom_X (C : ChainComplex A ℤ) {a b : ℤ} (h : a = b) :
    L.Δ.F.map (eqToHom (congrArg C.X h)) = ((L.Δ.mapC C).XIsoOfEq h).hom := by
  subst h; simp

lemma mapC_dual_d (M : ℤ) (C : ChainComplex A ℤ) (r r' : ℤ) :
    (L.Δ.mapC (dualComplex A.inv M C)).d r r' =
      r.negOnePow • B.inv.star ((L.Δ.mapC C).d (M - r') (M - r)) := by
  simp [Functor.map_units_smul, L.Δ.map_star]


@[reassoc]
lemma s_hom_star_d (C : ChainComplex A ℤ) (a b : ℤ) :
    L.s.iso.hom.app (C.X b) ≫ B.inv.star ((L.Δ.mapC C).d a b) =
      B.inv.star ((L.Δ.mapC C).d a b) ≫ L.s.iso.hom.app (C.X a) := by
  simp only [InvFunctor.mapC, Functor.mapHomologicalComplex_obj_d, ← L.Δ.map_star]
  exact (L.s.iso.hom.naturality _).symm

@[reassoc]
lemma s_inv_star_d (C : ChainComplex A ℤ) (a b : ℤ) :
    L.s.iso.inv.app (C.X b) ≫ B.inv.star ((L.Δ.mapC C).d a b) =
      B.inv.star ((L.Δ.mapC C).d a b) ≫ L.s.iso.inv.app (C.X a) := by
  simp only [InvFunctor.mapC, Functor.mapHomologicalComplex_obj_d, ← L.Δ.map_star]
  exact (L.s.iso.inv.naturality _).symm

/-! ### The duality of the line -/

variable (a b : ℚ)

/-- The coefficient `a + b s`. -/
abbrev cf (X : A) : L.Δ.F.obj X ⟶ L.Δ.F.obj X := a • 𝟙 _ + b • L.s.iso.hom.app X

/-- The coefficient `(a + b s) s⁻¹ = a s⁻¹ + b`. -/
abbrev cf' (X : A) : L.Δ.F.obj X ⟶ L.Δ.F.obj X := a • L.s.iso.inv.app X + b • 𝟙 _

variable (M : ℤ)

/-- `θ_{a+bs} : (C ⊗ ℝ)^{M+1-*} ⟶ C^{M-*} ⊗ ℝ`, `(e', v') ↦ ((a + bs)s⁻¹ v', (-1)^r (a + bs) e')`:
the dual of the line, with the cap `e^* ↦ (a + b s) v`. -/
def θ (C : ChainComplex A ℤ) :
    dualComplex B.inv (M + 1) (L.cx C) ⟶ L.cx (dualComplex A.inv M C) where
  f r := B.inv.star (inrX (L.g C) (M + 1 - r)) ≫
      ((L.Δ.mapC C).XIsoOfEq (show M + 1 - r = M - (r - 1) by omega)).hom ≫
        L.cf' a b (C.X (M - (r - 1))) ≫ inlX (L.g (dualComplex A.inv M C)) (r - 1) r (by simp) +
    r.negOnePow • (B.inv.star (inlX (L.g C) (M - r) (M + 1 - r) (down_rel_sub M r)) ≫
      L.cf a b (C.X (M - r)) ≫ inrX (L.g (dualComplex A.inv M C)) r)
  comm' r r' h := by
    obtain rfl : r' = r - 1 := by simp only [ComplexShape.down_Rel] at h; omega
    have h₁ : (ComplexShape.down ℤ).Rel (M + 1 - (r - 1)) (M + 1 - r) := by
      simp only [ComplexShape.down_Rel]; omega
    have h₂ : (ComplexShape.down ℤ).Rel (r - 1) (r - 1 - 1) := by simp
    apply cone.ext_star (J := B.inv) (L.g C) _ _ (down_rel_sub M r)
    all_goals apply ext_to_X (L.g (dualComplex A.inv M C)) (r - 1) (r - 1 - 1) h₂
    all_goals simp only [comp_add, add_comp, assoc, Linear.comp_units_smul,
          Linear.units_smul_comp, cone.star_fstX_inrX_assoc, cone.star_fstX_inlX_assoc,
          cone.star_sndX_inrX_assoc, cone.star_sndX_inlX_assoc,
          cone.star_fstX_d_assoc _ _ _ _ h₁ (down_rel_sub M r),
          cone.star_sndX_d_assoc _ _ _ h₁,
          cone.star_fstX_inlX'_assoc (L.g C) h₁ (down_rel_sub M (r - 1)), neg_comp, zero_comp,
          comp_zero, smul_zero, zero_add, add_zero]
    all_goals simp only [homotopyCofiber_d, comp_add, inrX_fstX, inrX_sndX,
          inlX_fstX, inlX_sndX, inrX_fstX_assoc, inrX_sndX_assoc,
          inlX_fstX_assoc, inlX_sndX_assoc, d_fstX _ _ _ _ h h₂, d_sndX _ _ _ h, Linear.smul_comp,
          comp_id, Linear.comp_smul, Linear.comp_units_smul, zero_comp, comp_neg, comp_zero, smul_zero, zero_add, add_zero, smul_neg,
          neg_zero, mapC_dual_d, g_f, B.inv.star_sub, star_s_hom, sub_comp,
          comp_sub]
    all_goals dsimp only [dualComplex_X, InvFunctor.mapC, Functor.mapHomologicalComplex_obj_X]
    all_goals simp only [comp_id, id_comp, B.inv.star_id, sub_self, zero_add, star_d_XIsoOfEq, star_d_XIsoOfEq_assoc, s_inv_XIsoOfEq_assoc,
      s_inv_hom, s_hom_star_d, s_inv_star_d, s_inv_XIsoOfEq,
      XIsoOfEq_comp_star_d, XIsoOfEq_comp_star_d_assoc, negOnePow_sub_one', Units.neg_smul,
      units_smul_units_smul_self, neg_neg, smul_neg, smul_add, smul_sub]
    erw [Category.comp_id]; abel

@[simp]
lemma θ_f (C : ChainComplex A ℤ) (r : ℤ) :
    (L.θ a b M C).f r = B.inv.star (inrX (L.g C) (M + 1 - r)) ≫
      ((L.Δ.mapC C).XIsoOfEq (show M + 1 - r = M - (r - 1) by omega)).hom ≫
        L.cf' a b (C.X (M - (r - 1))) ≫ inlX (L.g (dualComplex A.inv M C)) (r - 1) r (by simp) +
    r.negOnePow • (B.inv.star (inlX (L.g C) (M - r) (M + 1 - r) (down_rel_sub M r)) ≫
      L.cf a b (C.X (M - r)) ≫ inrX (L.g (dualComplex A.inv M C)) r) := rfl

/-- `θ_{a+bs} ≃ θ_{a+b}`: the difference `b θ_{s-1}` is null-homotopic via
`(e', v') ↦ ((-1)^r b e', 0)`. -/
def θHtpy (C : ChainComplex A ℤ) : Homotopy (L.θ a b M C) (L.θ (a + b) 0 M C) where
  hom r r' := if hr : (ComplexShape.down ℤ).Rel r' r then
      b • r.negOnePow • (B.inv.star (inlX (L.g C) (M - r) (M + 1 - r) (down_rel_sub M r)) ≫
        inlX (L.g (dualComplex A.inv M C)) r r' hr)
    else 0
  zero r r' hr := dite_eq_right hr
  comm r := by
    have h₀ : (ComplexShape.down ℤ).Rel r (r - 1) := by simp
    have h₃ : (ComplexShape.down ℤ).Rel (r + 1) r := by simp
    have h₁ : (ComplexShape.down ℤ).Rel (M + 1 - (r - 1)) (M + 1 - r) := by
      simp only [ComplexShape.down_Rel]; omega
    have h₁' : (ComplexShape.down ℤ).Rel (M + 1 - r) (M + 1 - (r + 1)) := by
      simp only [ComplexShape.down_Rel]; omega
    rw [dNext_eq _ h₀, prevD_eq _ h₃, dite_eq_left h₀, dite_eq_left h₃]
    apply cone.ext_star (J := B.inv) (L.g C) _ _ (down_rel_sub M r)
    all_goals apply ext_to_X (L.g (dualComplex A.inv M C)) r (r - 1) h₀
    all_goals simp only [comp_add, add_comp, assoc, Linear.comp_units_smul,
          Linear.units_smul_comp, Linear.comp_smul, Linear.smul_comp, θ_f,
          cone.star_fstX_inrX_assoc, cone.star_fstX_inlX_assoc,
          cone.star_sndX_inrX_assoc, cone.star_sndX_inlX_assoc,
          cone.star_fstX_d_assoc _ _ _ _ h₁ (down_rel_sub M r),
          cone.star_sndX_d_assoc _ _ _ h₁,
          cone.star_fstX_inlX'_assoc (L.g C) h₁ (down_rel_sub M (r - 1)), neg_comp, zero_comp,
          comp_zero, smul_zero, zero_add, add_zero]
    all_goals simp only [homotopyCofiber_d, comp_add, inrX_fstX, inrX_sndX,
          inlX_fstX, inlX_sndX, inlX_fstX_assoc, inlX_sndX_assoc, d_fstX _ _ _ _ h₃ h₀, d_sndX _ _ _ h₃, Linear.comp_units_smul, zero_comp, comp_neg, comp_zero, smul_zero, zero_add, add_zero, smul_neg,
          neg_zero, mapC_dual_d, g_f, B.inv.star_sub, star_s_hom, sub_comp,
          comp_sub, zero_smul]
    all_goals dsimp only [dualComplex_X, Functor.mapHomologicalComplex_obj_X]
    all_goals simp only [comp_id, id_comp, B.inv.star_id, star_d_XIsoOfEq, s_inv_XIsoOfEq,
      negOnePow_sub_one', Units.neg_smul,
      units_smul_units_smul_self, neg_neg, smul_neg, smul_add, smul_sub, add_smul,
      units_smul_rat_smul]
    all_goals abel

/-- Normal form for components of maps between line complexes and their duals: expand
compositions into cone coordinates, move shifts to the right and absorb index casts. -/
macro "line_simp_core" : tactic => `(tactic|
  simp (disch := down_rel) only [dualComplex_d, homotopyCofiber_d, comp_add, add_comp, assoc,
    comp_sub, sub_comp, Linear.comp_units_smul, Linear.units_smul_comp, Linear.comp_smul,
    Linear.smul_comp, neg_comp, comp_neg, zero_comp, comp_zero, smul_zero, smul_neg, zero_add,
    add_zero, neg_zero, neg_neg, id_comp, comp_id, sub_self, zero_smul, one_smul, smul_add,
    smul_sub, add_smul, Units.neg_smul, units_smul_units_smul_self, units_smul_rat_smul,
    negOnePow_sub_one', Int.negOnePow_succ, neg_add_rev, sub_neg_eq_add, sub_zero, zero_sub,
    cone.star_fstX_inlX_assoc, cone.star_fstX_inlX, cone.star_fstX_inrX_assoc,
    cone.star_fstX_inrX, cone.star_sndX_inlX_assoc, cone.star_sndX_inlX,
    cone.star_sndX_inrX_assoc, cone.star_sndX_inrX, cone.star_fstX_inlX'_assoc,
    cone.star_fstX_inlX', star_fstX_star_d_assoc, star_fstX_star_d, star_sndX_star_d_assoc,
    star_sndX_star_d, inlX_fstX_assoc, inlX_fstX, inlX_sndX_assoc, inlX_sndX, inrX_fstX_assoc,
    inrX_fstX, inrX_sndX_assoc, inrX_sndX, inlX_fstX'_assoc, inlX_fstX', d_fstX_assoc, d_fstX,
    d_sndX_assoc, d_sndX, inlX_d''_assoc, inlX_d'', inrX_d_assoc, inrX_d,
    LineData.g_f, LineData.mapC_dual_d, StrictInvolution.star_sub, StrictInvolution.star_neg,
    LineData.star_s_hom, LineData.star_s_inv, StrictInvolution.star_id,
    StrictInvolution.star_zero, star_d_XIsoOfEq_assoc, star_d_XIsoOfEq,
    XIsoOfEq_comp_star_d_assoc, XIsoOfEq_comp_star_d, LineData.s_hom_XIsoOfEq_assoc,
    LineData.s_hom_XIsoOfEq, LineData.s_inv_XIsoOfEq_assoc, LineData.s_inv_XIsoOfEq,
    LineData.s_hom_star_d_assoc, LineData.s_hom_star_d, LineData.s_inv_star_d_assoc,
    LineData.s_inv_star_d, LineData.s_hom_inv_assoc, LineData.s_hom_inv,
    LineData.s_inv_hom_assoc, LineData.s_inv_hom, LineData.s_hom_XIsoOfEq_inv_assoc,
    LineData.s_hom_XIsoOfEq_inv, LineData.s_inv_XIsoOfEq_inv_assoc, LineData.s_inv_XIsoOfEq_inv,
    Iso.inv_hom_id, Iso.hom_inv_id, Iso.inv_hom_id_assoc, Iso.hom_inv_id_assoc,
    LineData.s_hom_map_assoc, LineData.s_hom_map, LineData.s_inv_map_assoc, LineData.s_inv_map,
    LineData.s_hom_star_map_assoc, LineData.s_hom_star_map, LineData.s_inv_star_map_assoc,
    LineData.s_inv_star_map, LineData.XIsoOfEq_map_assoc, LineData.XIsoOfEq_map,
    LineData.XIsoOfEq_star_map_assoc, LineData.XIsoOfEq_star_map,
    LineData.XIsoOfEq_inv_star_map_assoc, LineData.XIsoOfEq_inv_star_map,
    LineData.XIsoOfEq_inv_map_assoc, LineData.XIsoOfEq_inv_map,
    LineData.star_fstX_star_map_assoc, LineData.star_fstX_star_map,
    LineData.star_sndX_star_map_assoc, LineData.star_sndX_star_map,
    LineData.inlX_map_assoc, LineData.inlX_map, LineData.inrX_map_assoc, LineData.inrX_map,
    LineData.map_fstX_assoc, LineData.map_fstX, LineData.map_sndX_assoc, LineData.map_sndX,
    InvFunctor.map_star, dualHom_f, comp_f, bidual_hom_f, Functor.map_units_smul,
    LineData.map_eqToHom_X, LineData.mapC_dual_XIsoOfEq, star_XIsoOfEq_hom, star_XIsoOfEq_inv,
    XIsoOfEq_inv_eq, XIsoOfEq_hom_comp_XIsoOfEq_hom_assoc, XIsoOfEq_hom_comp_XIsoOfEq_hom,
    XIsoOfEq_rfl, Iso.refl_hom, LineData.XIsoOfEq_map_fam_assoc, LineData.XIsoOfEq_map_fam,
    LineData.map_fam_XIsoOfEq_assoc, LineData.map_fam_XIsoOfEq,
    LineData.XIsoOfEq_star_map_fam_assoc, LineData.XIsoOfEq_star_map_fam,
    LineData.star_map_fam_XIsoOfEq_assoc, LineData.star_map_fam_XIsoOfEq])

/-- `line_simp_core`, then normalize objects and repeat. -/
macro "line_simp" : tactic => `(tactic| (
  (try line_simp_core) <;>
  (try dsimp only [dualComplex_X, Functor.mapHomologicalComplex_obj_X, homotopyCofiber_X]) <;>
  (try line_simp_core) <;>
  (try (dsimp only [dualComplex_X, InvFunctor.mapC, Functor.mapHomologicalComplex_obj_X,
    homotopyCofiber_X]; done))))

/-- The inverse of `θ_1`: `(e, v) ↦ ((-1)^r v, s e)`. -/
def θinvf (C : ChainComplex A ℤ) (r : ℤ) :
    (L.cx (dualComplex A.inv M C)).X r ⟶ (dualComplex B.inv (M + 1) (L.cx C)).X r :=
  r.negOnePow • (sndX (L.g (dualComplex A.inv M C)) r ≫
      B.inv.star (fstX (L.g C) (M + 1 - r) (M - r) (down_rel_sub M r))) +
    fstX (L.g (dualComplex A.inv M C)) r (r - 1) (by simp) ≫
      ((L.Δ.mapC C).XIsoOfEq (show M + 1 - r = M - (r - 1) by omega)).inv ≫
        L.s.iso.hom.app (C.X (M + 1 - r)) ≫ B.inv.star (sndX (L.g C) (M + 1 - r))

lemma θ_θinvf (C : ChainComplex A ℤ) (r : ℤ) : (L.θ 1 0 M C).f r ≫ L.θinvf M C r = 𝟙 _ := by
  apply cone.ext_star (J := B.inv) (L.g C) _ _ (down_rel_sub M r)
  all_goals apply ext_to_star (L.g C) B.inv (down_rel_sub M r)
  all_goals simp only [θ_f, θinvf]
  all_goals line_simp

lemma θinvf_θ (C : ChainComplex A ℤ) (r : ℤ) : L.θinvf M C r ≫ (L.θ 1 0 M C).f r = 𝟙 _ := by
  apply ext_from_X (L.g (dualComplex A.inv M C)) (r - 1) r (by simp)
  all_goals apply ext_to_X (L.g (dualComplex A.inv M C)) r (r - 1) (by simp)
  all_goals simp only [θ_f, θinvf]
  all_goals line_simp

/-- `θ_1` is an isomorphism. -/
def θIso (C : ChainComplex A ℤ) :
    dualComplex B.inv (M + 1) (L.cx C) ≅ L.cx (dualComplex A.inv M C) :=
  Hom.isoOfComponents (fun r ↦ ⟨(L.θ 1 0 M C).f r, L.θinvf M C r, L.θ_θinvf M C r,
    L.θinvf_θ M C r⟩) (fun r r' _ ↦ (L.θ 1 0 M C).comm r r')

@[simp]
lemma θIso_hom (C : ChainComplex A ℤ) : (L.θIso M C).hom = L.θ 1 0 M C := by ext; rfl

/-- Naturality of `θ`. -/
lemma θ_natural {C D : ChainComplex A ℤ} (f : C ⟶ D) :
    dualHom B.inv (M + 1) (L.map f) ≫ L.θ a b M C = L.θ a b M D ≫ L.map (dualHom A.inv M f) := by
  ext r
  apply cone.ext_star (J := B.inv) (L.g D) _ _ (down_rel_sub M r)
  all_goals apply ext_to_X (L.g (dualComplex A.inv M C)) r (r - 1) (by simp)
  all_goals simp only [comp_f, dualHom_f, θ_f]
  all_goals line_simp

lemma θ_natural_assoc {C D : ChainComplex A ℤ} (f : C ⟶ D) {Z : ChainComplex B ℤ}
    (h : L.cx (dualComplex A.inv M C) ⟶ Z) :
    dualHom B.inv (M + 1) (L.map f) ≫ L.θ a b M C ≫ h =
      L.θ a b M D ≫ L.map (dualHom A.inv M f) ≫ h := by
  rw [← assoc, θ_natural, assoc]


/-- The transpose of `θ_{a+bs}` is `θ_{b+as}`. -/
lemma θ_transpose (C : ChainComplex A ℤ) :
    dualHom B.inv (M + 1) (L.θ a b M C) ≫ (bidual B.inv (M + 1) (L.cx C)).hom =
      L.θ b a M (dualComplex A.inv M C) ≫ L.map (bidual A.inv M C).hom := by
  ext r
  apply cone.ext_star (J := B.inv) (L.g (dualComplex A.inv M C)) _ _ (down_rel_sub M r)
  all_goals apply ext_to_X (L.g C) r (r - 1) (by simp)
  all_goals simp only [comp_f, dualHom_f, θ_f, bidual_hom_f, B.inv.star_add, B.inv.star_comp,
    B.inv.star_units_smul, B.inv.star_star, star_rat_smul, Linear.units_smul_comp,
    Linear.comp_units_smul, assoc, add_comp, Linear.smul_comp]
  all_goals simp (disch := down_rel) only [inrX_eqToHom'_assoc, inlX_eqToHom'_assoc,
    mapC_dual_XIsoOfEq]
  all_goals line_simp
  · rw [show (r * (M + 1 - r)).negOnePow = r.negOnePow * (r * (M - r)).negOnePow by
      rw [← Int.negOnePow_add]; congr 1; ring]
    simp only [mul_smul]
    abel
  · have e : (r * (M + 1 - r)).negOnePow * (M + 1 - r).negOnePow =
        ((r - 1) * (M - (r - 1))).negOnePow := by
      rw [← Int.negOnePow_add]; exact negOnePow_eq_of_eq (M + 1 - r) (by ring)
    simp only [smul_smul, e]
    abel

/-! ### The symmetric duality and Poincaré complexes over the line -/

/-- The strictly symmetric duality `θ_{(1+s)/2}` of the line. -/
abbrev θs (C : ChainComplex A ℤ) :
    dualComplex B.inv (M + 1) (L.cx C) ⟶ L.cx (dualComplex A.inv M C) :=
  L.θ (1 / 2) (1 / 2) M C

lemma θs_transpose (C : ChainComplex A ℤ) :
    dualHom B.inv (M + 1) (L.θs M C) ≫ (bidual B.inv (M + 1) (L.cx C)).hom =
      L.θs M (dualComplex A.inv M C) ≫ L.map (bidual A.inv M C).hom :=
  L.θ_transpose _ _ M C

/-- `θ_{(1+s)/2} ≃ θ_1`. -/
def θsHtpy (C : ChainComplex A ℤ) : Homotopy (L.θs M C) (L.θ 1 0 M C) :=
  homotopyCongr (L.θHtpy (1 / 2) (1 / 2) M C) rfl (by norm_num)

lemma transposeHom_θs_map {C : ChainComplex A ℤ} {N : ℤ} (φ : dualComplex A.inv N C ⟶ C) :
    transposeHom B.inv (N + 1) (L.θs N C ≫ L.map φ) =
      L.θs N C ≫ L.map (transposeHom A.inv N φ) := by
  rw [transposeHom, dualHom_comp, assoc, θs_transpose, θ_natural_assoc, ← map_comp,
    transposeHom]

lemma map_supportedIn {C : ChainComplex A ℤ} {p : C ⟶ C} {lo hi : ℤ}
    (hp : SupportedIn p lo hi) : SupportedIn (L.map p) lo (hi + 1) := fun r hr ↦ by
  apply ext_from_X (L.g C) (r - 1) r (by simp)
  · simp [hp (r - 1) (by omega)]
  · simp [hp r (by omega)]

/-- The inverse of `θ_1` is natural. -/
@[reassoc]
lemma θIso_inv_natural {C D : ChainComplex A ℤ} (f : C ⟶ D) :
    (L.θIso M D).inv ≫ dualHom B.inv (M + 1) (L.map f) =
      L.map (dualHom A.inv M f) ≫ (L.θIso M C).inv := by
  rw [Iso.inv_comp_eq, ← assoc, Iso.eq_comp_inv, θIso_hom, θIso_hom, θ_natural]

variable {M} in
/-- `θ_1 ≫ Φ` is a Kar equivalence when `Φ` is. -/
lemma isKarEquiv_θ_map {C D : ChainComplex A ℤ} {e : dualComplex A.inv M C ⟶ dualComplex A.inv M C}
    {e' : D ⟶ D} {Ψ : dualComplex A.inv M C ⟶ D} (h : IsKarEquiv e e' Ψ) :
    IsKarEquiv (L.map e) (L.map e') (L.map Ψ) := by
  obtain ⟨g, hg, ⟨H₁⟩, ⟨H₂⟩⟩ := h
  exact ⟨L.map g, by rw [← map_comp, ← map_comp, hg],
    ⟨homotopyCongr (L.htpy H₁) (map_comp _ _ _) rfl⟩,
    ⟨homotopyCongr (L.htpy H₂) (map_comp _ _ _) rfl⟩⟩

variable {N : ℤ}

/-- **`P ⊗ ℝ`**: the line complex of a Poincaré complex with the averaged duality
`θ_{(1+s)/2} ≫ (φ ⊗ 1)`. -/
@[implicit_reducible]
def sym (P : SymPoincare A.inv N) : SymPoincare B.inv (N + 1) where
  C := L.cx P.C
  p := L.map P.p
  p_idem := by rw [← map_comp, P.p_idem]
  support := L.map_supportedIn P.support
  φ := L.θs N P.C ≫ L.map P.φ
  φ_kar := by simp only [assoc]; rw [θ_natural_assoc, ← map_comp, ← map_comp, P.φ_kar]
  symm := by rw [IsStrictSymm, transposeHom_θs_map, P.transposeHom_φ]
  poincare := by
    obtain ⟨ψ, hψ, ⟨H₁⟩, ⟨H₂⟩⟩ := P.poincare
    refine IsPoincare.of_homotopy (φ := L.θ 1 0 N P.C ≫ L.map P.φ) ?_
      (((L.θsHtpy N P.C).compRight (L.map P.φ)).symm)
    refine ⟨L.map ψ ≫ (L.θIso N P.C).inv, ?_, ⟨?_⟩, ⟨?_⟩⟩
    · rw [assoc, θIso_inv_natural, ← map_comp_assoc, ← map_comp_assoc, assoc, hψ]
    · refine homotopyCongr (L.htpy H₁) ?_ rfl
      rw [map_comp, assoc, ← θIso_hom, Iso.inv_hom_id_assoc]
    · refine homotopyCongr (((L.htpy H₂).compLeft (L.θIso N P.C).hom).compRight
        (L.θIso N P.C).inv) ?_ ?_
      · simp only [θIso_hom, map_comp, assoc]
      · rw [θIso_hom, ← θ_natural, assoc, ← θIso_hom, Iso.hom_inv_id, comp_id]

@[simp] lemma sym_C (P : SymPoincare A.inv N) : (L.sym P).C = L.cx P.C := rfl
@[simp] lemma sym_p (P : SymPoincare A.inv N) : (L.sym P).p = L.map P.p := rfl
@[simp] lemma sym_φ (P : SymPoincare A.inv N) : (L.sym P).φ = L.θs N P.C ≫ L.map P.φ := rfl

/-- The underlying complex of `P ⊕ Q` (the `simps` lemma `SymPoincare.sum_C` of v4.27; on v4.35
`sumComplex` is reducible and `simps` only generates `sum_C_X`, `sum_C_d`). -/
lemma _root_.HSFormal.LTheory.SymPoincare.sum_C {V : Type*} [Category V] [Preadditive V]
    {J : StrictInvolution V} {N : ℤ} (P Q : SymPoincare J N)
    (b : ∀ r, BinaryBicone (P.C.X r) (Q.C.X r)) : (P.sum Q b).C = sumComplex b := rfl

/-- `(P ⊕ Q) ⊗ ℝ ≃ P ⊗ ℝ ⊕ Q ⊗ ℝ`. -/
def symSumIsometry (P Q : SymPoincare A.inv N) (b : ∀ r, BinaryBicone (P.C.X r) (Q.C.X r))
    (b' : ∀ r, BinaryBicone ((L.sym P).C.X r) ((L.sym Q).C.X r)) :
    (L.sym (P.sum Q b)).HomotopyIsometry ((L.sym P).sum (L.sym Q) b') := by
  have hθ {X Y : ChainComplex A ℤ} (x : X ⟶ Y) {Z : ChainComplex B ℤ} (y : _ ⟶ Z) :
      dualHom B.inv (N + 1) (L.map x) ≫ L.θs N X ≫ y =
        L.θs N Y ≫ L.map (dualHom A.inv N x) ≫ y := θ_natural_assoc _ _ _ _ _ _
  refine .ofEq (L.map (sumFst b ≫ P.p) ≫ sumInl b' + L.map (sumSnd b ≫ Q.p) ≫ sumInr b')
    (sumFst b' ≫ L.map (P.p ≫ sumInl b) + sumSnd b' ≫ L.map (Q.p ≫ sumInr b)) ?_ ?_ ?_ ?_ ?_
  · simp only [sym_p, add_comp, comp_add, assoc, sumInl_sumFst_assoc,
      sumInl_sumSnd_assoc, sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero,
      add_zero, zero_add, ← map_comp_assoc, P.p_idem, Q.p_idem]
  · simp only [sym_p, add_comp, comp_add, assoc, sumInl_sumFst_assoc,
      sumInl_sumSnd_assoc, sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero,
      add_zero, zero_add, ← map_comp, P.p_idem_assoc,
      Q.p_idem_assoc]
  · simp only [sym_p, add_comp, comp_add, assoc, sumInl_sumFst_assoc,
      sumInl_sumSnd_assoc, sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero,
      add_zero, zero_add, ← map_comp, P.p_idem_assoc,
      Q.p_idem_assoc, map_add]
  · simp only [sym_p, add_comp, comp_add, assoc, sumInl_sumFst_assoc,
      sumInl_sumSnd_assoc, sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero,
      add_zero, zero_add, ← map_comp_assoc, P.p_idem, Q.p_idem, map_zero]
  · simp only [sym_φ, SymPoincare.sum_C, dualHom_add, dualHom_comp, add_comp, comp_add, assoc,
      hθ, ← map_comp_assoc, dualHom_sumFst_dualHom_sumInl_assoc,
      dualHom_sumSnd_dualHom_sumInl_assoc, dualHom_sumFst_dualHom_sumInr_assoc,
      dualHom_sumSnd_dualHom_sumInr_assoc, sumInl_sumFst_assoc, sumInl_sumSnd_assoc,
      sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero, add_zero, zero_add,
      map_add, map_zero, P.φ_comp_p, Q.φ_comp_p,
      SymPoincare.dualHom_p_comp_φ]

end LineData

/-! ### The line data of `C_ℤ(A)` -/

namespace CZ

variable (A : InvCat)

/-- The constant object at `X`. -/
abbrev constObj (X : A) : Obj A := ⟨fun _ ↦ X⟩

/-- The constant functor `A ⥤ C_ℤ(A)`: constant objects and diagonal matrices. -/
@[implicit_reducible]
def constFunctor : A ⥤ Obj A where
  obj := constObj A
  map {X Y} f := diag (X := constObj A X) (Y := constObj A Y) fun _ ↦ f
  map_id _ := diag_id _
  map_comp {X Y Z} _ _ :=
    (diag_comp_diag (X := constObj A X) (Y := constObj A Y) (Z := constObj A Z) _ _).symm

@[simp] lemma constFunctor_obj (X : A) : (constFunctor A).obj X = constObj A X := rfl

lemma constFunctor_map {X Y : A} (f : X ⟶ Y) :
    (constFunctor A).map f = diag (X := constObj A X) (Y := constObj A Y) fun _ ↦ f := rfl

/-- The constant functor as a duality-preserving functor `A ⟶ C_ℤ(A)`. -/
@[implicit_reducible]
def const : A ⟶ A.cz where
  F := constFunctor A
  additive := ⟨fun {X Y f g} ↦ diag_add (X := constObj A X) (Y := constObj A Y)
    (fun _ ↦ f) (fun _ ↦ g)⟩
  map_star {X Y} f := (star_diag (X := constObj A X) (Y := constObj A Y) fun _ ↦ f).symm

variable {A}

/-- The shift matrix `(w, v) ↦ [w = v + k]`. -/
def shiftMat (k : ℤ) (X : A) : Mat (constObj A X) (constObj A X) :=
  fun w v ↦ if w = v + k then 𝟙 X else 0

lemma propLE_shiftMat (k : ℤ) (X : A) : PropLE (shiftMat k X) k.natAbs := fun w v h ↦ by
  simp only [shiftMat]
  rw [ite_eq_right]
  intro hw
  subst hw
  simp at h

/-- The shift by `k` positions. -/
def constShift (k : ℤ) (X : A) : constObj A X ⟶ constObj A X :=
  homMk (shiftMat k X) _ (propLE_shiftMat k X)

@[simp] lemma shift_apply (k : ℤ) (X : A) (w v : ℤ) :
    (constShift k X).1 w v = if w = v + k then 𝟙 X else 0 := rfl

lemma shift_comp_shift (k l : ℤ) (X : A) : constShift k X ≫ constShift l X = constShift (k + l) X := by
  ext w v
  rw [comp_apply, finsum_eq_single _ (v + k) fun u hu ↦ by simp [hu]]
  simp only [shift_apply, ite_true, id_comp, add_assoc]

lemma shift_zero (X : A) : constShift 0 X = 𝟙 _ := by
  ext w v
  rw [shift_apply, id_mat, matId, diagMat]
  by_cases h : v = w
  · subst h; simp
  · rw [ite_eq_right (by omega), dite_eq_right h]

@[reassoc]
lemma shift_natural (k : ℤ) {X Y : A} (f : X ⟶ Y) :
    (constFunctor A).map f ≫ constShift k Y = constShift k X ≫ (constFunctor A).map f := by
  ext w v
  rw [constFunctor_map, diag_comp_apply, comp_diag_apply, shift_apply, shift_apply]
  split_ifs <;> simp

lemma star_shift (k : ℤ) (X : A) : involution.star (constShift k X) = constShift (-k) X := by
  ext w v
  rw [star_apply, shift_apply, shift_apply]
  by_cases h : v = w + k
  · rw [ite_eq_left h, ite_eq_left (by omega), A.inv.star_id]
  · rw [ite_eq_right h, ite_eq_right (by omega), A.inv.star_zero]

variable (A)

/-- **The line data of `C_ℤ(A)`**: the constant functor with the shift by one. -/
def lineData : LineData A A.cz where
  Δ := const A
  s :=
    { iso := NatIso.ofComponents
        (fun X ↦ ⟨constShift 1 X, constShift (-1) X, by rw [shift_comp_shift]; exact shift_zero X,
          by rw [shift_comp_shift]; exact shift_zero X⟩)
        fun f ↦ shift_natural 1 f
      star_hom := fun X ↦ star_shift 1 X }

@[simp] lemma lineData_Δ_obj (X : A) : ((lineData A).Δ.F.obj X).obj = fun _ ↦ X := rfl

@[simp] lemma lineData_s_hom (X : A) : (lineData A).s.iso.hom.app X = constShift 1 X := rfl

@[simp] lemma lineData_s_inv (X : A) : (lineData A).s.iso.inv.app X = constShift (-1) X := rfl

end CZ

end

end HSFormal.LTheory

end

end _Consolidated_001

-- Source: HSFormal.LTheory.Model.LinePairs
section _Consolidated_002

@[expose] public section

/-!
# Poincaré pairs over the line and the transfer (lower L-theory model, module 5)

For a Poincaré pair `X = (j : C ⟶ D, (δφ, φ))` over `A`, `L.pair X` is the pair
`(j ⊗ 1 : C ⊗ ℝ ⟶ D ⊗ ℝ, (θ ≫ δφ ⊗ 1, θ ≫ φ ⊗ 1))` over `B` (`pairδφ`, symmetric by
`θ_natural_htpy`), whose boundary is *exactly* `L.sym X.bd` (`pair_bd`; boundary sign `+1`).
Its relative duality map is `-(κ^* ≫ θ ≫ Ψ ⊗ 1)` (`relDuality_pair`) for the cone interchange
`κ : Cone(j) ⊗ ℝ ≅ Cone(j ⊗ 1)`, hence a Kar equivalence: `P ↦ P ⊗ ℝ` preserves
null-cobordisms (`NullCobordant.sym`).

`L.transfer N : Lconc A N →+ Lconc B (N + 1)`, `[P] ↦ [P ⊗ ℝ]`, descends along `Lconc.lift`
(sums: `symSumIsometry`); for `C_ℤ(A)` it is `Lconc.tensorLine A N` (naturality:
`Lconc.tensorLine_map` in `LineNatural.lean`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber

noncomputable section

namespace LineData

variable {A B : InvCat} (L : LineData A B)

/-! ### Maps out of and into `Δ(Cone j)` -/

section DeltaCone

variable {C D : ChainComplex A ℤ} (j : C ⟶ D)

lemma ext_from_map_cone {i k : ℤ} (h : (ComplexShape.down ℤ).Rel i k) {Z : B}
    {f g : L.Δ.F.obj ((cone j).X i) ⟶ Z}
    (h₁ : L.Δ.F.map (inlX j k i h) ≫ f = L.Δ.F.map (inlX j k i h) ≫ g)
    (h₂ : L.Δ.F.map (inrX j i) ≫ f = L.Δ.F.map (inrX j i) ≫ g) : f = g := by
  have e (x : L.Δ.F.obj ((cone j).X i) ⟶ Z) : x = L.Δ.F.map (fstX j i k h) ≫
      L.Δ.F.map (inlX j k i h) ≫ x + L.Δ.F.map (sndX j i) ≫ L.Δ.F.map (inrX j i) ≫ x := by
    rw [← Functor.map_comp_assoc, ← Functor.map_comp_assoc, ← add_comp, ← Functor.map_add,
      ← cone.id_X]
    simp
  rw [e f, e g, h₁, h₂]

lemma ext_to_map_cone {i k : ℤ} (h : (ComplexShape.down ℤ).Rel i k) {Z : B}
    {f g : Z ⟶ L.Δ.F.obj ((cone j).X i)}
    (h₁ : f ≫ L.Δ.F.map (fstX j i k h) = g ≫ L.Δ.F.map (fstX j i k h))
    (h₂ : f ≫ L.Δ.F.map (sndX j i) = g ≫ L.Δ.F.map (sndX j i)) : f = g := by
  have e (x : Z ⟶ L.Δ.F.obj ((cone j).X i)) : x = x ≫ L.Δ.F.map (fstX j i k h) ≫
      L.Δ.F.map (inlX j k i h) + x ≫ L.Δ.F.map (sndX j i) ≫ L.Δ.F.map (inrX j i) := by
    rw [← Functor.map_comp, ← Functor.map_comp, ← comp_add, ← Functor.map_add, ← cone.id_X]
    simp
  rw [e f, e g, reassoc_of% h₁, reassoc_of% h₂]

lemma ext_from_map_cone' (i : ℤ) {Z : B} {f g : L.Δ.F.obj ((cone j).X i) ⟶ Z}
    (h₁ : L.Δ.F.map (inlX j (i - 1) i (by simp)) ≫ f = L.Δ.F.map (inlX j (i - 1) i (by simp)) ≫ g)
    (h₂ : L.Δ.F.map (inrX j i) ≫ f = L.Δ.F.map (inrX j i) ≫ g) : f = g :=
  L.ext_from_map_cone j _ h₁ h₂

lemma ext_to_map_cone' (i : ℤ) {Z : B} {f g : Z ⟶ L.Δ.F.obj ((cone j).X i)}
    (h₁ : f ≫ L.Δ.F.map (fstX j i (i - 1) (by simp)) = g ≫ L.Δ.F.map (fstX j i (i - 1) (by simp)))
    (h₂ : f ≫ L.Δ.F.map (sndX j i) = g ≫ L.Δ.F.map (sndX j i)) : f = g :=
  L.ext_to_map_cone j _ h₁ h₂

end DeltaCone

end LineData

/-- Normal form for components of maps between line complexes of cones. -/
macro "kappa_simp_core" : tactic => `(tactic|
  simp (disch := down_rel) only [homotopyCofiber_d, Functor.mapHomologicalComplex_obj_d,
    InvFunctor.mapC, comp_add, add_comp, assoc, neg_comp, comp_neg, zero_comp, comp_zero,
    add_zero, zero_add, neg_zero, neg_neg, sub_comp, comp_sub, id_comp, comp_id, neg_add_rev,
    inlX_fstX_assoc, inlX_fstX, inlX_sndX_assoc, inlX_sndX, inrX_fstX_assoc, inrX_fstX,
    inrX_sndX_assoc, inrX_sndX, inlX_fstX'_assoc, inlX_fstX', d_fstX_assoc, d_fstX,
    d_sndX_assoc, d_sndX, inlX_d''_assoc, inlX_d'', inrX_d_assoc, inrX_d,
    LineData.inlX_map_assoc, LineData.inlX_map, LineData.inrX_map_assoc, LineData.inrX_map,
    LineData.map_fstX_assoc, LineData.map_fstX, LineData.map_sndX_assoc, LineData.map_sndX,
    LineData.g_f, LineData.s_hom_map_assoc, LineData.s_hom_map, ← Functor.map_comp,
    ← Functor.map_comp_assoc, Functor.map_add, Functor.map_neg, Functor.map_zero,
    Functor.map_sub, CategoryTheory.Functor.map_id, Functor.mapHomologicalComplex_map_f,
    InvFunctor.mapH, Iso.hom_inv_id, Iso.inv_hom_id, Iso.hom_inv_id_assoc,
    Iso.inv_hom_id_assoc, XIsoOfEq_hom_comp_XIsoOfEq_hom, XIsoOfEq_hom_comp_XIsoOfEq_hom_assoc,
    XIsoOfEq_rfl, Iso.refl_hom, sub_self, sub_zero, zero_sub, inlX_coneMap_f_assoc,
    inlX_coneMap_f, inrX_coneMap_f_assoc, inrX_coneMap_f, coneMap_f_fstX_assoc, coneMap_f_fstX,
    coneMap_f_sndX_assoc, coneMap_f_sndX])

/-- `kappa_simp_core`, then normalize objects and repeat. -/
macro "kappa_simp" : tactic => `(tactic| (
  (try kappa_simp_core) <;>
  (try dsimp only [Functor.mapHomologicalComplex_obj_X, homotopyCofiber_X]) <;>
  (try kappa_simp_core) <;>
  (try (dsimp only [dualComplex_X, InvFunctor.mapC, Functor.mapHomologicalComplex_obj_X,
    homotopyCofiber_X]; done)) <;>
  (try (first | (erw [Category.comp_id]; done) | (erw [Category.id_comp]; done)))))


section ConeCast

variable {V : Type*} [Category V] [Preadditive V] [HasBinaryBiproducts V]
  {K L' : ChainComplex V ℤ} (φ : K ⟶ L') (J : StrictInvolution V)

@[reassoc]
lemma XIsoOfEq_star_inrX {i i' : ℤ} (h : i = i') :
    ((homotopyCofiber φ).XIsoOfEq h).hom ≫ J.star (inrX φ i') =
      J.star (inrX φ i) ≫ (L'.XIsoOfEq h).hom := by
  subst h; simp

@[reassoc]
lemma XIsoOfEq_star_inlX {i i' k' : ℤ} (h : i = i') (hk' : (ComplexShape.down ℤ).Rel i' k') :
    ((homotopyCofiber φ).XIsoOfEq h).hom ≫ J.star (inlX φ k' i' hk') =
      J.star (inlX φ (i - 1) i (by simp)) ≫
        (K.XIsoOfEq (by simp only [ComplexShape.down_Rel] at hk'; omega)).hom := by
  subst h
  obtain rfl : k' = i - 1 := by simp only [ComplexShape.down_Rel] at hk'; omega
  simp

@[reassoc]
lemma star_sndX_XIsoOfEq {i i' : ℤ} (h : i = i') :
    J.star (sndX φ i) ≫ ((homotopyCofiber φ).XIsoOfEq h).hom =
      (L'.XIsoOfEq h).hom ≫ J.star (sndX φ i') := by
  subst h; simp

@[reassoc]
lemma star_fstX_XIsoOfEq {i i' k : ℤ} (hk : (ComplexShape.down ℤ).Rel i k) (h : i = i') :
    J.star (fstX φ i k hk) ≫ ((homotopyCofiber φ).XIsoOfEq h).hom =
      (K.XIsoOfEq (show k = i' - 1 by simp only [ComplexShape.down_Rel] at hk; omega)).hom ≫
        J.star (fstX φ i' (i' - 1) (by simp)) := by
  subst h
  obtain rfl : k = i - 1 := by simp only [ComplexShape.down_Rel] at hk; omega
  simp

end ConeCast

namespace LineData

variable {A B : InvCat} (L : LineData A B)

section Kappa

variable {C D : ChainComplex A ℤ} (j : C ⟶ D)

/-- The cone interchange `Cone(j) ⊗ ℝ ⟶ Cone(j ⊗ 1)`,
`(c_e, d_e, c_v, d_v) ↦ ((-c_e, c_v), (d_e, d_v))`. -/
def κf (r : ℤ) : (L.cx (cone j)).X r ⟶ (cone (L.map j)).X r :=
  -(fstX (L.g (cone j)) r (r - 1) (by simp) ≫ L.Δ.F.map (fstX j (r - 1) (r - 1 - 1) (by simp)) ≫
      inlX (L.g C) (r - 1 - 1) (r - 1) (by simp) ≫ inlX (L.map j) (r - 1) r (by simp)) +
    sndX (L.g (cone j)) r ≫ L.Δ.F.map (fstX j r (r - 1) (by simp)) ≫ inrX (L.g C) (r - 1) ≫
      inlX (L.map j) (r - 1) r (by simp) +
    fstX (L.g (cone j)) r (r - 1) (by simp) ≫ L.Δ.F.map (sndX j (r - 1)) ≫
      inlX (L.g D) (r - 1) r (by simp) ≫ inrX (L.map j) r +
    sndX (L.g (cone j)) r ≫ L.Δ.F.map (sndX j r) ≫ inrX (L.g D) r ≫ inrX (L.map j) r

/-- The inverse cone interchange. -/
def κinvf (r : ℤ) : (cone (L.map j)).X r ⟶ (L.cx (cone j)).X r :=
  -(fstX (L.map j) r (r - 1) (by simp) ≫ fstX (L.g C) (r - 1) (r - 1 - 1) (by simp) ≫
      L.Δ.F.map (inlX j (r - 1 - 1) (r - 1) (by simp)) ≫ inlX (L.g (cone j)) (r - 1) r (by simp)) +
    fstX (L.map j) r (r - 1) (by simp) ≫ sndX (L.g C) (r - 1) ≫
      L.Δ.F.map (inlX j (r - 1) r (by simp)) ≫ inrX (L.g (cone j)) r +
    sndX (L.map j) r ≫ fstX (L.g D) r (r - 1) (by simp) ≫ L.Δ.F.map (inrX j (r - 1)) ≫
      inlX (L.g (cone j)) (r - 1) r (by simp) +
    sndX (L.map j) r ≫ sndX (L.g D) r ≫ L.Δ.F.map (inrX j r) ≫ inrX (L.g (cone j)) r


lemma inlX_κf_κinvf (r : ℤ) :
    inlX (L.g (cone j)) (r - 1) r (by simp) ≫ L.κf j r ≫ L.κinvf j r =
      inlX (L.g (cone j)) (r - 1) r (by simp) := by
  apply L.ext_from_map_cone' j (r - 1) <;> apply ext_to_X (L.g (cone j)) r (r - 1) (by simp)
  · apply L.ext_to_map_cone' j (r - 1) <;> (simp only [κf, κinvf]; kappa_simp)
  · apply L.ext_to_map_cone' j r <;> (simp only [κf, κinvf]; kappa_simp)
  · apply L.ext_to_map_cone' j (r - 1) <;> (simp only [κf, κinvf]; kappa_simp)
  · apply L.ext_to_map_cone' j r <;> (simp only [κf, κinvf]; kappa_simp)

lemma inrX_κf_κinvf (r : ℤ) :
    inrX (L.g (cone j)) r ≫ L.κf j r ≫ L.κinvf j r = inrX (L.g (cone j)) r := by
  apply L.ext_from_map_cone' j r <;> apply ext_to_X (L.g (cone j)) r (r - 1) (by simp)
  · apply L.ext_to_map_cone' j (r - 1) <;> (simp only [κf, κinvf]; kappa_simp)
  · apply L.ext_to_map_cone' j r <;> (simp only [κf, κinvf]; kappa_simp)
  · apply L.ext_to_map_cone' j (r - 1) <;> (simp only [κf, κinvf]; kappa_simp)
  · apply L.ext_to_map_cone' j r <;> (simp only [κf, κinvf]; kappa_simp)

lemma κf_κinvf (r : ℤ) : L.κf j r ≫ L.κinvf j r = 𝟙 _ := by
  apply ext_from_X (L.g (cone j)) (r - 1) r (by simp)
  · rw [inlX_κf_κinvf]; erw [comp_id]
  · rw [inrX_κf_κinvf]; erw [comp_id]

lemma inlX_κinvf_κf (r : ℤ) :
    inlX (L.map j) (r - 1) r (by simp) ≫ L.κinvf j r ≫ L.κf j r =
      inlX (L.map j) (r - 1) r (by simp) := by
  apply ext_from_X (L.g C) (r - 1 - 1) (r - 1) (by simp) <;>
    apply ext_to_X (L.map j) r (r - 1) (by simp)
  · apply ext_to_X (L.g C) (r - 1) (r - 1 - 1) (by simp) <;> (simp only [κf, κinvf]; kappa_simp)
  · apply ext_to_X (L.g D) r (r - 1) (by simp) <;> (simp only [κf, κinvf]; kappa_simp)
  · apply ext_to_X (L.g C) (r - 1) (r - 1 - 1) (by simp) <;> (simp only [κf, κinvf]; kappa_simp)
  · apply ext_to_X (L.g D) r (r - 1) (by simp) <;> (simp only [κf, κinvf]; kappa_simp)

lemma inrX_κinvf_κf (r : ℤ) :
    inrX (L.map j) r ≫ L.κinvf j r ≫ L.κf j r = inrX (L.map j) r := by
  apply ext_from_X (L.g D) (r - 1) r (by simp) <;>
    apply ext_to_X (L.map j) r (r - 1) (by simp)
  · apply ext_to_X (L.g C) (r - 1) (r - 1 - 1) (by simp) <;> (simp only [κf, κinvf]; kappa_simp)
  · apply ext_to_X (L.g D) r (r - 1) (by simp) <;> (simp only [κf, κinvf]; kappa_simp)
  · apply ext_to_X (L.g C) (r - 1) (r - 1 - 1) (by simp) <;> (simp only [κf, κinvf]; kappa_simp)
  · apply ext_to_X (L.g D) r (r - 1) (by simp) <;> (simp only [κf, κinvf]; kappa_simp)

lemma κinvf_κf (r : ℤ) : L.κinvf j r ≫ L.κf j r = 𝟙 _ := by
  apply ext_from_X (L.map j) (r - 1) r (by simp)
  · rw [inlX_κinvf_κf]; erw [comp_id]
  · rw [inrX_κinvf_κf]; erw [comp_id]

lemma inlX_κf_comm (r : ℤ) :
    inlX (L.g (cone j)) (r - 1) r (by simp) ≫ L.κf j r ≫ (cone (L.map j)).d r (r - 1) =
      inlX (L.g (cone j)) (r - 1) r (by simp) ≫ (L.cx (cone j)).d r (r - 1) ≫
        L.κf j (r - 1) := by
  apply L.ext_from_map_cone' j (r - 1) <;>
    apply ext_to_X (L.map j) (r - 1) (r - 1 - 1) (by simp)
  · apply ext_to_X (L.g C) (r - 1 - 1) (r - 1 - 1 - 1) (by simp) <;> (simp only [κf]; kappa_simp)
  · apply ext_to_X (L.g D) (r - 1) (r - 1 - 1) (by simp) <;> (simp only [κf]; kappa_simp)
  · apply ext_to_X (L.g C) (r - 1 - 1) (r - 1 - 1 - 1) (by simp) <;> (simp only [κf]; kappa_simp)
  · apply ext_to_X (L.g D) (r - 1) (r - 1 - 1) (by simp) <;> (simp only [κf]; kappa_simp)

lemma inrX_κf_comm (r : ℤ) :
    inrX (L.g (cone j)) r ≫ L.κf j r ≫ (cone (L.map j)).d r (r - 1) =
      inrX (L.g (cone j)) r ≫ (L.cx (cone j)).d r (r - 1) ≫ L.κf j (r - 1) := by
  apply L.ext_from_map_cone' j r <;>
    apply ext_to_X (L.map j) (r - 1) (r - 1 - 1) (by simp)
  · apply ext_to_X (L.g C) (r - 1 - 1) (r - 1 - 1 - 1) (by simp) <;> (simp only [κf]; kappa_simp)
  · apply ext_to_X (L.g D) (r - 1) (r - 1 - 1) (by simp) <;> (simp only [κf]; kappa_simp)
  · apply ext_to_X (L.g C) (r - 1 - 1) (r - 1 - 1 - 1) (by simp) <;> (simp only [κf]; kappa_simp)
  · apply ext_to_X (L.g D) (r - 1) (r - 1 - 1) (by simp) <;> (simp only [κf]; kappa_simp)

/-- **The cone interchange** `κ : Cone(j) ⊗ ℝ ≅ Cone(j ⊗ 1)`. -/
def κ : L.cx (cone j) ≅ cone (L.map j) :=
  Hom.isoOfComponents (fun r ↦ ⟨L.κf j r, L.κinvf j r, L.κf_κinvf j r, L.κinvf_κf j r⟩)
    fun r r' h ↦ by
      obtain rfl : r' = r - 1 := by simp only [ComplexShape.down_Rel] at h; omega
      exact ext_from_X (L.g (cone j)) (r - 1) r (by simp) (by simpa using L.inlX_κf_comm j r)
        (by simpa using L.inrX_κf_comm j r)

@[simp] lemma κ_hom_f (r : ℤ) : (L.κ j).hom.f r = L.κf j r := rfl

@[simp] lemma κ_inv_f (r : ℤ) : (L.κ j).inv.f r = L.κinvf j r := rfl

section Natural

variable {C' D' : ChainComplex A ℤ} {j' : C' ⟶ D'} {m : C ⟶ C'} {n : D ⟶ D'}
  (h : m ≫ j' = j ≫ n)

include h in
lemma map_comp_map_eq : L.map m ≫ L.map j' = L.map j ≫ L.map n := by
  rw [← map_comp, h, map_comp]

lemma inlX_map_coneMap_κf (r : ℤ) :
    inlX (L.g (cone j)) (r - 1) r (by simp) ≫ (L.map (coneMap m n h)).f r ≫ L.κf j' r =
      inlX (L.g (cone j)) (r - 1) r (by simp) ≫ L.κf j r ≫
        (coneMap (L.map m) (L.map n) (L.map_comp_map_eq j h)).f r := by
  apply L.ext_from_map_cone' j (r - 1) <;> apply ext_to_X (L.map j') r (r - 1) (by simp)
  · apply ext_to_X (L.g C') (r - 1) (r - 1 - 1) (by simp) <;> (simp only [κf]; kappa_simp)
  · apply ext_to_X (L.g D') r (r - 1) (by simp) <;> (simp only [κf]; kappa_simp)
  · apply ext_to_X (L.g C') (r - 1) (r - 1 - 1) (by simp) <;> (simp only [κf]; kappa_simp)
  · apply ext_to_X (L.g D') r (r - 1) (by simp) <;> (simp only [κf]; kappa_simp)

lemma inrX_map_coneMap_κf (r : ℤ) :
    inrX (L.g (cone j)) r ≫ (L.map (coneMap m n h)).f r ≫ L.κf j' r =
      inrX (L.g (cone j)) r ≫ L.κf j r ≫
        (coneMap (L.map m) (L.map n) (L.map_comp_map_eq j h)).f r := by
  apply L.ext_from_map_cone' j r <;> apply ext_to_X (L.map j') r (r - 1) (by simp)
  · apply ext_to_X (L.g C') (r - 1) (r - 1 - 1) (by simp) <;> (simp only [κf]; kappa_simp)
  · apply ext_to_X (L.g D') r (r - 1) (by simp) <;> (simp only [κf]; kappa_simp)
  · apply ext_to_X (L.g C') (r - 1) (r - 1 - 1) (by simp) <;> (simp only [κf]; kappa_simp)
  · apply ext_to_X (L.g D') r (r - 1) (by simp) <;> (simp only [κf]; kappa_simp)

/-- Naturality of the cone interchange. -/
lemma κ_natural : L.map (coneMap m n h) ≫ (L.κ j').hom =
    (L.κ j).hom ≫ coneMap (L.map m) (L.map n) (L.map_comp_map_eq j h) := by
  ext r
  apply ext_from_X (L.g (cone j)) (r - 1) r (by simp)
  · simpa using L.inlX_map_coneMap_κf j h r
  · simpa using L.inrX_map_coneMap_κf j h r

end Natural

end Kappa

/-! ### Homotopies over the line -/

section Htpy

variable (a b : ℚ) (M : ℤ)

lemma htpy_hom {C D : ChainComplex A ℤ} {f f' : C ⟶ D} (H : Homotopy f f') (i i' : ℤ) :
    (L.htpy H).hom i i' = if hi : (ComplexShape.down ℤ).Rel i' i then
      -(fstX (L.g C) i (i - 1) (by simp) ≫ L.Δ.F.map (H.hom (i - 1) i) ≫ inlX (L.g D) i i' hi) +
        sndX (L.g C) i ≫ L.Δ.F.map (H.hom i i') ≫ inrX (L.g D) i'
    else 0 := rfl

lemma htpy_hom_succ {C D : ChainComplex A ℤ} {f f' : C ⟶ D} (H : Homotopy f f') (i : ℤ) :
    (L.htpy H).hom i (i + 1) =
      -(fstX (L.g C) i (i - 1) (by simp) ≫ L.Δ.F.map (H.hom (i - 1) i) ≫
        inlX (L.g D) i (i + 1) (by simp)) +
        sndX (L.g C) i ≫ L.Δ.F.map (H.hom i (i + 1)) ≫ inrX (L.g D) (i + 1) := by
  rw [htpy_hom, dite_eq_left (by simp)]

lemma htpy_hom_eq_zero {C D : ChainComplex A ℤ} {f f' : C ⟶ D} (H : Homotopy f f') {i i' : ℤ}
    (h : ¬ (ComplexShape.down ℤ).Rel i' i) : (L.htpy H).hom i i' = 0 := by
  rw [htpy_hom, dite_eq_right h]

/-- `L.htpy` only depends on the homotopy family. -/
lemma htpy_hom_congr {C D : ChainComplex A ℤ} {f f' g g' : C ⟶ D} {H : Homotopy f f'}
    {H' : Homotopy g g'} (h : H.hom = H'.hom) : (L.htpy H).hom = (L.htpy H').hom := by
  funext i i'; simp only [htpy_hom, h]

set_option maxHeartbeats 400000 in
/-- Naturality of `θ` for homotopies. -/
lemma θ_natural_htpy {C D : ChainComplex A ℤ} {f f' : C ⟶ D} (H : Homotopy f f') (r r' : ℤ) :
    (dualHomotopy B.inv (M + 1) (L.htpy H)).hom r r' ≫ (L.θ a b M C).f r' =
      (L.θ a b M D).f r ≫ (L.htpy (dualHomotopy A.inv M H)).hom r r' := by
  by_cases hr : (ComplexShape.down ℤ).Rel r' r
  · obtain rfl : r' = r + 1 := by simp only [ComplexShape.down_Rel] at hr; omega
    rw [dualHomotopy_hom, htpy_hom_succ, htpy_hom, dite_eq_left (by down_rel)]
    apply cone.ext_star (J := B.inv) (L.g D) _ _ (down_rel_sub M r)
    all_goals apply ext_to_X (L.g (dualComplex A.inv M C)) (r + 1) r (by simp)
    all_goals simp only [θ_f, dualHomotopy_hom, B.inv.star_add, B.inv.star_neg, B.inv.star_comp]
    all_goals line_simp
    all_goals try simp only [Functor.map_neg, Functor.map_units_smul, InvFunctor.map_star, smul_neg,
      units_smul_units_smul_self, Linear.units_smul_comp, neg_comp]
    abel
  · rw [(dualHomotopy B.inv (M + 1) (L.htpy H)).zero r r' hr,
      (L.htpy (dualHomotopy A.inv M H)).zero r r' hr, zero_comp, comp_zero]

/-- `L.htpy` commutes with pre- and post-composition. -/
lemma htpy_comp_hom {C D C' D' : ChainComplex A ℤ} {f f' : C ⟶ D} (H : Homotopy f f')
    (e : C' ⟶ C) (e' : D ⟶ D') (i i' : ℤ) :
    (L.map e).f i ≫ (L.htpy H).hom i i' ≫ (L.map e').f i' =
      (L.htpy ((H.compRight e').compLeft e)).hom i i' := by
  by_cases hi : (ComplexShape.down ℤ).Rel i' i
  · obtain rfl : i' = i + 1 := by simp only [ComplexShape.down_Rel] at hi; omega
    rw [htpy_hom_succ, htpy_hom_succ]
    apply ext_from_X (L.g C') (i - 1) i (by simp)
    all_goals apply ext_to_X (L.g D') (i + 1) i (by simp)
    all_goals simp only [Homotopy.compLeft_hom, Homotopy.compRight_hom, comp_add, add_comp,
      assoc, comp_neg, neg_comp, inlX_map_assoc, inrX_map_assoc, map_fstX, map_sndX,
      inlX_fstX_assoc, inlX_sndX_assoc, inrX_fstX_assoc, inrX_sndX_assoc, inlX_fstX, inlX_sndX,
      inrX_fstX, inrX_sndX, zero_comp, comp_zero, add_zero, zero_add, neg_zero, Functor.map_comp]
    all_goals erw [comp_id]
  · rw [htpy_hom_eq_zero _ _ hi, htpy_hom_eq_zero _ _ hi, zero_comp, comp_zero]

end Htpy

/-! ### Homotopy families over the line -/

lemma htpy_hom_of_rel {C D : ChainComplex A ℤ} {f f' : C ⟶ D} (H : Homotopy f f') {i i' : ℤ}
    (hi : (ComplexShape.down ℤ).Rel i' i) :
    (L.htpy H).hom i i' =
      -(fstX (L.g C) i (i - 1) (by simp) ≫ L.Δ.F.map (H.hom (i - 1) i) ≫ inlX (L.g D) i i' hi) +
        sndX (L.g C) i ≫ L.Δ.F.map (H.hom i i') ≫ inrX (L.g D) i' := by
  rw [htpy_hom, dite_eq_left hi]

lemma htpy_compRight_hom {C D D' : ChainComplex A ℤ} {f f' : C ⟶ D} (H : Homotopy f f')
    (e : D ⟶ D') (i i' : ℤ) :
    (L.htpy H).hom i i' ≫ (L.map e).f i' = (L.htpy (H.compRight e)).hom i i' := by
  have := L.htpy_comp_hom H (𝟙 C) e i i'
  rw [map_id, id_f] at this
  erw [id_comp] at this
  rw [this]
  exact congrFun (congrFun (L.htpy_hom_congr (by ext; simp)) i) i'

variable {N : ℤ}

/-- The relative structure `θ ≫ δφ ⊗ 1` of the pair `X ⊗ ℝ`. -/
def pairδφ (X : SymPair A.inv N) :
    Homotopy (dualHom B.inv (N + 1) (L.map X.j) ≫ (L.sym X.bd).φ ≫ L.map X.j) 0 :=
  homotopyCongr ((L.htpy X.δφ).compLeft (L.θs N X.D))
    (by simp only [sym_φ, map_comp, assoc]; rw [θ_natural_assoc])
    (by rw [map_zero, comp_zero])

lemma pairδφ_hom (X : SymPair A.inv N) (r r' : ℤ) :
    (L.pairδφ X).hom r r' = (L.θs N X.D).f r ≫ (L.htpy X.δφ).hom r r' := rfl

lemma pairδφ_kar (X : SymPair A.inv N) (r r' : ℤ) :
    (dualHom B.inv (N + 1) (L.map X.pD)).f r ≫ (L.pairδφ X).hom r r' ≫ (L.map X.pD).f r' =
      (L.pairδφ X).hom r r' := by
  have e := congrArg (fun φ ↦ φ.f r) (L.θ_natural (1 / 2) (1 / 2) N X.pD)
  simp only [comp_f] at e
  rw [pairδφ_hom]
  dsimp only [θs] at e ⊢
  simp only [assoc]
  rw [reassoc_of% e, L.htpy_comp_hom]
  congr 1
  refine congrFun (congrFun (L.htpy_hom_congr ?_) r) r'
  funext i k
  simp only [Homotopy.compLeft_hom, Homotopy.compRight_hom]
  exact X.δφ_kar i k


lemma mapC_XIsoOfEq_hom (C : ChainComplex A ℤ) {a b : ℤ} (h : a = b) :
    ((L.Δ.mapC C).XIsoOfEq h).hom = L.Δ.F.map (C.XIsoOfEq h).hom := by
  subst h; simp

/-- Normal form for the comparison of relative duality maps. -/
macro "pair_simp_core" : tactic => `(tactic|
  simp (disch := down_rel) only [comp_add, add_comp, assoc, neg_comp, comp_neg, zero_comp,
    comp_zero, add_zero, zero_add, neg_zero, neg_neg, sub_comp, comp_sub, id_comp, comp_id,
    neg_add_rev, smul_add, smul_neg, smul_zero, Linear.comp_units_smul, Linear.units_smul_comp,
    Linear.comp_smul, Linear.smul_comp, one_smul, zero_smul, add_smul,
    StrictInvolution.star_add, StrictInvolution.star_neg, StrictInvolution.star_comp,
    StrictInvolution.star_units_smul, StrictInvolution.star_star, star_rat_smul,
    StrictInvolution.star_zero, StrictInvolution.star_id, star_XIsoOfEq_hom, star_XIsoOfEq_inv,
    XIsoOfEq_inv_eq,
    inlX_fstX_assoc, inlX_fstX, inlX_sndX_assoc, inlX_sndX, inrX_fstX_assoc, inrX_fstX,
    inrX_sndX_assoc, inrX_sndX, inlX_fstX'_assoc, inlX_fstX',
    cone.star_fstX_inlX_assoc, cone.star_fstX_inlX, cone.star_fstX_inrX_assoc,
    cone.star_fstX_inrX, cone.star_sndX_inlX_assoc, cone.star_sndX_inlX,
    cone.star_sndX_inrX_assoc, cone.star_sndX_inrX, cone.star_fstX_inlX'_assoc,
    cone.star_fstX_inlX', XIsoOfEq_star_inrX_assoc, XIsoOfEq_star_inrX,
    XIsoOfEq_star_inlX_assoc, XIsoOfEq_star_inlX,
    LineData.inlX_map_assoc, LineData.inlX_map, LineData.inrX_map_assoc, LineData.inrX_map,
    LineData.map_fstX_assoc, LineData.map_fstX, LineData.map_sndX_assoc, LineData.map_sndX,
    LineData.star_fstX_star_map_assoc, LineData.star_fstX_star_map,
    LineData.star_sndX_star_map_assoc, LineData.star_sndX_star_map,
    ← InvFunctor.map_star, ← Functor.map_comp, ← Functor.map_comp_assoc, Functor.map_add,
    Functor.map_neg, Functor.map_zero, Functor.map_units_smul, CategoryTheory.Functor.map_id,
    LineData.mapC_XIsoOfEq_hom, LineData.s_hom_map_assoc, LineData.s_hom_map,
    LineData.s_inv_map_assoc, LineData.s_inv_map, LineData.s_hom_inv_assoc,
    LineData.s_hom_inv, LineData.s_inv_hom_assoc, LineData.s_inv_hom,
    XIsoOfEq_hom_comp_XIsoOfEq_hom, XIsoOfEq_hom_comp_XIsoOfEq_hom_assoc, XIsoOfEq_rfl,
    Iso.refl_hom, Int.negOnePow_succ, negOnePow_sub_one', Units.neg_smul,
    units_smul_units_smul_self, units_smul_rat_smul, dualHom_f, comp_f,
    star_sndX_XIsoOfEq_assoc, star_sndX_XIsoOfEq, star_fstX_XIsoOfEq_assoc, star_fstX_XIsoOfEq,
    LineData.htpy_hom_of_rel, relDuality_f, relTop])

/-- `pair_simp_core`, then normalize objects and repeat. -/
macro "pair_simp" : tactic => `(tactic| (
  (try pair_simp_core) <;>
  (try dsimp only [dualComplex_X, Functor.mapHomologicalComplex_obj_X, homotopyCofiber_X]) <;>
  (try pair_simp_core) <;>
  (try (dsimp only [dualComplex_X, InvFunctor.mapC, Functor.mapHomologicalComplex_obj_X,
    homotopyCofiber_X]; done)) <;>
  (try (first | (erw [Category.comp_id]; done) | (erw [Category.id_comp]; done)))))

set_option maxHeartbeats 400000 in
lemma relDuality_pair_fst (X : SymPair A.inv N) (r : ℤ) :
    B.inv.star (fstX (L.map X.j) (N + 1 + 1 - r) (N + 1 - r) (down_rel_sub (N + 1) r)) ≫
        (relDuality (L.pairδφ X)).f r =
      B.inv.star (fstX (L.map X.j) (N + 1 + 1 - r) (N + 1 - r) (down_rel_sub (N + 1) r)) ≫
        (-(dualHom B.inv (N + 1 + 1) (L.κ X.j).hom ≫ L.θs (N + 1) (cone X.j) ≫
          L.map (relDuality X.δφ))).f r := by
  apply cone.ext_star (J := B.inv) (L.g X.bd.C) _ _ (down_rel_sub N r) <;>
    apply ext_to_X (L.g X.D) r (r - 1) (by simp)
  all_goals simp only [relDuality_f, relTop, pairδφ_hom, sym_φ, θ_f, κ_hom_f, κf, cf, cf',
    neg_f_apply, comp_f, dualHom_f]
  all_goals pair_simp
  all_goals abel

set_option maxHeartbeats 400000 in
lemma relDuality_pair_snd (X : SymPair A.inv N) (r : ℤ) :
    B.inv.star (sndX (L.map X.j) (N + 1 + 1 - r)) ≫ (relDuality (L.pairδφ X)).f r =
      B.inv.star (sndX (L.map X.j) (N + 1 + 1 - r)) ≫
        (-(dualHom B.inv (N + 1 + 1) (L.κ X.j).hom ≫ L.θs (N + 1) (cone X.j) ≫
          L.map (relDuality X.δφ))).f r := by
  apply cone.ext_star (J := B.inv) (L.g X.D) _ _ (down_rel_sub (N + 1) r) <;>
    apply ext_to_X (L.g X.D) r (r - 1) (by simp)
  all_goals simp only [relDuality_f, relTop, pairδφ_hom, sym_φ, θ_f, κ_hom_f, κf, cf, cf',
    neg_f_apply, comp_f, dualHom_f]
  all_goals pair_simp
  abel

/-- **The relative duality map of `X ⊗ ℝ`** is `-(κ^* ≫ θ ≫ Ψ ⊗ 1)`. -/
lemma relDuality_pair (X : SymPair A.inv N) :
    relDuality (L.pairδφ X) = -(dualHom B.inv (N + 1 + 1) (L.κ X.j).hom ≫
      L.θs (N + 1) (cone X.j) ≫ L.map (relDuality X.δφ)) := by
  ext r
  exact cone.ext_star (J := B.inv) (L.map X.j) _ _ (down_rel_sub (N + 1) r)
    (L.relDuality_pair_fst X r) (L.relDuality_pair_snd X r)

lemma pairδφ_symm (X : SymPair A.inv N) : IsSymmHomotopy B.inv (N + 1) (L.pairδφ X) := by
  rw [IsSymmHomotopy, transposeHomotopy_hom]
  funext r r'
  have e₁ := congrArg (fun φ ↦ φ.f r') (L.θs_transpose N X.D)
  simp only [comp_f, dualHom_f] at e₁
  have e₂ := L.θ_natural_htpy (1 / 2) (1 / 2) N X.δφ r r'
  rw [dualHomotopy_hom] at e₂
  have e₃ := L.htpy_compRight_hom (dualHomotopy A.inv N X.δφ) (bidual A.inv N X.D).hom r r'
  have e₄ := congrFun (congrFun (L.htpy_hom_congr (H := (dualHomotopy A.inv N X.δφ).compRight
    (bidual A.inv N X.D).hom) (H' := X.δφ) (by rw [← X.symm, transposeHomotopy])) r) r'
  simp only [transposeHomFamily, pairδφ_hom, B.inv.star_comp, assoc]
  rw [e₁, ← Linear.units_smul_comp]
  dsimp only [θs] at e₂ ⊢
  rw [reassoc_of% e₂, e₃, e₄]

lemma θ_conj {M : ℤ} {C : ChainComplex A ℤ} (f : C ⟶ C) :
    L.θ 1 0 M C ≫ L.map (dualHom A.inv M f) ≫ (L.θIso M C).inv =
      dualHom B.inv (M + 1) (L.map f) := by
  rw [← θIso_inv_natural, ← θIso_hom, Iso.hom_inv_id_assoc]

/-- **`X ⊗ ℝ`**: the line pair of a Poincaré pair, with boundary `X.bd ⊗ ℝ`. -/
def pair (X : SymPair A.inv N) : SymPair B.inv (N + 1) where
  bd := L.sym X.bd
  D := L.cx X.D
  pD := L.map X.pD
  pD_idem := by rw [← map_comp, X.pD_idem]
  support := L.map_supportedIn X.support
  j := L.map X.j
  j_kar := by rw [sym_p, ← map_comp, ← map_comp, X.j_kar]
  δφ := L.pairδφ X
  δφ_kar := L.pairδφ_kar X
  symm := L.pairδφ_symm X
  poincare := by
    have h := ((((L.isKarEquiv_θ_map X.poincare).conjIso (L.θIso (N + 1) (cone X.j)).symm).of_homotopy
      (((L.θsHtpy (N + 1) (cone X.j)).symm).compRight
        (L.map (relDuality X.δφ)))).conjIso (dualIso B.inv (N + 1 + 1) (L.κ X.j)).symm).neg
    rw [Iso.symm_inv, dualIso_hom, ← relDuality_pair] at h
    convert h using 1
    simp only [Iso.symm_inv, Iso.symm_hom, dualIso_inv, θIso_hom, assoc, θ_conj,
      ← dualHom_comp]
    congr 1
    rw [L.κ_natural X.j (comm_of_kar X.bd.p_idem X.pD_idem X.j_kar), Iso.inv_hom_id_assoc]
    rfl

@[simp] lemma pair_bd (X : SymPair A.inv N) : (L.pair X).bd = L.sym X.bd := rfl

/-- `P ⊗ ℝ` is null-cobordant when `P` is. -/
lemma NullCobordant.sym {P : SymPoincare A.inv N} (h : NullCobordant P) :
    NullCobordant (L.sym P) := by
  obtain ⟨X, rfl⟩ := h
  exact ⟨L.pair X, rfl⟩

end LineData

/-! ### The transfer `[P] ↦ [P ⊗ ℝ]` -/

namespace LineData

variable {A B : InvCat} (L : LineData A B)

/-- **The transfer** `[P] ↦ [P ⊗ ℝ]`. -/
def transfer (N : ℤ) : Lconc A N →+ Lconc B (N + 1) :=
  Lconc.lift (fun P ↦ Lconc.cls (L.sym P))
    (fun P Q b ↦ by
      rw [Lconc.cls_eq_of_isometry (L.symSumIsometry P Q _
        fun r ↦ (Lconc.ub (L.sym P) (L.sym Q) r).toBinaryBicone), Lconc.cls_sum])
    (fun _ hP ↦ Lconc.cls_eq_zero (NullCobordant.sym L hP))

@[simp]
lemma transfer_cls {N : ℤ} (P : SymPoincare A.inv N) :
    L.transfer N (Lconc.cls P) = Lconc.cls (L.sym P) :=
  Lconc.lift_cls _ _ _ P

end LineData

/-- **The transition map** `Lconc A N → Lconc C_ℤ(A) (N+1)`, `[P] ↦ [P ⊗ ℝ]`. -/
def Lconc.tensorLine (A : InvCat) (N : ℤ) : Lconc A N →+ Lconc A.cz (N + 1) :=
  (CZ.lineData A).transfer N

@[simp]
lemma Lconc.tensorLine_cls {A : InvCat} {N : ℤ} (P : SymPoincare A.inv N) :
    Lconc.tensorLine A N (Lconc.cls P) = Lconc.cls ((CZ.lineData A).sym P) :=
  LineData.transfer_cls _ P

end

end HSFormal.LTheory

end

end _Consolidated_002

-- Source: HSFormal.LTheory.Model.LineNatural
section _Consolidated_003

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
    simp
  rw [e f, e g, h₁, h₂]

omit [HasBinaryBiproducts W] in
lemma ext_to_functor_cone {i k : ℤ} (h : (ComplexShape.down ℤ).Rel i k) {Z : W}
    {f g : Z ⟶ F.obj ((homotopyCofiber φ).X i)}
    (h₁ : f ≫ F.map (fstX φ i k h) = g ≫ F.map (fstX φ i k h))
    (h₂ : f ≫ F.map (sndX φ i) = g ≫ F.map (sndX φ i)) : f = g := by
  have e (x : Z ⟶ F.obj ((homotopyCofiber φ).X i)) : x = x ≫ F.map (fstX φ i k h) ≫
      F.map (inlX φ k i h) + x ≫ F.map (sndX φ i) ≫ F.map (inrX φ i) := by
    rw [← Functor.map_comp, ← Functor.map_comp, ← comp_add, ← Functor.map_add, ← cone.id_X]
    simp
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
    simp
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
  simp [Functor.map_sub, ηi_s_hom, sub_comp, comp_sub]

lemma ηC'_comp_g : h.ηC' C ≫ L'.g (h.Φ.mapC C) = h.Ψ.mapH (L.g C) ≫ h.ηC' C := by
  ext i
  simp [Functor.map_sub, h.s_comm', sub_comp, comp_sub]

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
  simp [cmp]

@[reassoc (attr := simp)]
lemma inrX_cmp (i : ℤ) :
    inrX (L'.g (h.Φ.mapC C)) i ≫ (h.cmp C).f i = h.ηi (C.X i) ≫ h.Ψ.F.map (inrX (L.g C) i) := by
  simp [cmp]

@[reassoc (attr := simp)]
lemma cmp_map_fstX {i k : ℤ} (hk : (ComplexShape.down ℤ).Rel i k) :
    (h.cmp C).f i ≫ h.Ψ.F.map (fstX (L.g C) i k hk) =
      fstX (L'.g (h.Φ.mapC C)) i k hk ≫ h.ηi (C.X k) := by
  simp [cmp]

@[reassoc (attr := simp)]
lemma cmp_map_sndX (i : ℤ) :
    (h.cmp C).f i ≫ h.Ψ.F.map (sndX (L.g C) i) = sndX (L'.g (h.Φ.mapC C)) i ≫ h.ηi (C.X i) := by
  simp [cmp]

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
  subst hab; simp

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
  ext; simp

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
  simp [h.cls_sym_map]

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
  subst hh; simp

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
  have hi : (ComplexShape.down ℤ).Rel i (i - 1) := by simp
  let b : BinaryBicone (K.X (i - 1)) (L'.X i) :=
    { pt := (homotopyCofiber φ).X i
      fst := fstX φ i (i - 1) hi
      snd := sndX φ i
      inl := inlX φ (i - 1) i hi
      inr := inrX φ i
      inl_fst := by simp
      inl_snd := by simp
      inr_fst := by simp
      inr_snd := by simp }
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

end _Consolidated_003

-- Source: HSFormal.LTheory.Model.NegK.FreeQGMat
section _Consolidated_004

@[expose] public section

/-!
# Morphisms of `finSuppFreeQG G T` as `ℚ[Gᵢ]`-linear maps (NegK level 1, module 1)

`blueprint/negK-proof.md` §1 "Per-fibre dictionary".

A morphism `f : M ⟶ N` of `prodFreeQG G` is a family over `i : ℕ` of equivariant rational
matrices `f.1 i : Matrix (Fin (N.rank i) × G i) (Fin (M.rank i) × G i) ℚ`.  With
`Λᵢ = ℚ[Gᵢ] = MonoidAlgebra ℚ (G i)`:

* `toMat f k k' = ∑_g f (k', g) (k, 1) g` is a `Λᵢ`-matrix, and `linOf f : x ↦ x ᵥ* toMat f` is
  left `Λᵢ`-linear on `Fin m → Λᵢ`.  Under the flattening `flat : (Fin m → Λᵢ) ≅ ℚ^{Fin m × Gᵢ}`
  it is the original matrix action (`flat_linOf`, for equivariant `f`), whence functoriality.
* `ofMat C (k', h') (k, h) = C k k' (h⁻¹ h')` is equivariant with `toMat (ofMat C) = C`, and every
  `Λᵢ`-linear map is `x ↦ x ᵥ* C` (`linearMap_eq_vecMul`).

For `B = finSuppFreeQG G T` this gives the fibre functors `lin f i : Fib M i →ₗ[Λᵢ] Fib N i`
(`lin_comp`, `lin_id`, `lin_add`, `lin_zero`, `lin_sum`), jointly faithful (`lin_ext`) and full:
any family over **all** `i` of `Λᵢ`-linear maps is `lin (ofLin L)` (`lin_ofLin`).  Control is
vacuous over `PUnit`.  `instNeZeroCard` supplies the hypothesis of Maschke's theorem, so every
`Λᵢ`-module is semisimple.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory.FreeQGMat

open CategoryTheory Matrix

noncomputable section

/-! ### One group -/

section Generic

variable {Γ : Type} [Group Γ] [Fintype Γ] {l m n : ℕ}

/-- Maschke's hypothesis over `ℚ`. -/
instance instNeZeroCard : NeZero (Fintype.card Γ : ℚ) :=
  ⟨Nat.cast_ne_zero.mpr Fintype.card_ne_zero⟩

/-- The `ℚ[Γ]`-matrix of a `ℚ`-matrix on free `Γ`-bases: `toMat f k k' = ∑_g f (k', g) (k, 1) g`. -/
def toMat (f : Matrix (Fin n × Γ) (Fin m × Γ) ℚ) : Matrix (Fin m) (Fin n) (MonoidAlgebra ℚ Γ) :=
  fun k k' ↦ MonoidAlgebra.ofCoeff (Finsupp.equivFunOnFinite.symm fun g ↦ f (k', g) (k, 1))

lemma toMat_apply (f : Matrix (Fin n × Γ) (Fin m × Γ) ℚ) (k : Fin m) (k' : Fin n) (g : Γ) :
    (toMat f k k').coeff g = f (k', g) (k, 1) := rfl

lemma toMat_add (f f' : Matrix (Fin n × Γ) (Fin m × Γ) ℚ) :
    toMat (f + f') = toMat f + toMat f' := by
  ext k k' g
  change (toMat (f + f') k k').coeff g = ((toMat f k k').coeff + (toMat f' k k').coeff) g
  rw [Finsupp.add_apply]
  rfl

lemma toMat_zero : toMat (0 : Matrix (Fin n × Γ) (Fin m × Γ) ℚ) = 0 := by
  ext k k' g
  change (toMat 0 k k').coeff g = (0 : Γ →₀ ℚ) g
  rfl

/-- A `ℚ[Γ]`-matrix as an equivariant `ℚ`-matrix: `ofMat C (k', h') (k, h) = C k k' (h⁻¹ h')`. -/
def ofMat (C : Matrix (Fin m) (Fin n) (MonoidAlgebra ℚ Γ)) : Matrix (Fin n × Γ) (Fin m × Γ) ℚ :=
  fun b' b ↦ (C b.1 b'.1).coeff (b.2⁻¹ * b'.2)

omit [Fintype Γ] in
lemma ofMat_equivariant (C : Matrix (Fin m) (Fin n) (MonoidAlgebra ℚ Γ)) :
    IsEquivariant (ofMat C) := by
  intro g b' b
  simp only [ofMat, _root_.mul_inv_rev, mul_assoc, inv_mul_cancel_left]

lemma toMat_ofMat (C : Matrix (Fin m) (Fin n) (MonoidAlgebra ℚ Γ)) : toMat (ofMat C) = C := by
  ext k k' g
  rw [toMat_apply, ofMat]
  simp

/-- Flattening `(Fin m → ℚ[Γ]) → (Fin m × Γ → ℚ)`. -/
def flat (x : Fin m → MonoidAlgebra ℚ Γ) : Fin m × Γ → ℚ := fun b ↦ (x b.1).coeff b.2

omit [Group Γ] [Fintype Γ] in
lemma flat_injective : Function.Injective (flat : (Fin m → MonoidAlgebra ℚ Γ) → Fin m × Γ → ℚ) :=
  fun _ _ h ↦ funext fun k ↦ MonoidAlgebra.ext (Finsupp.ext fun g ↦ congrFun h (k, g))

omit [Group Γ] in
lemma flat_surjective :
    Function.Surjective (flat : (Fin m → MonoidAlgebra ℚ Γ) → Fin m × Γ → ℚ) :=
  fun φ ↦ ⟨fun k ↦ MonoidAlgebra.ofCoeff (Finsupp.equivFunOnFinite.symm fun g ↦ φ (k, g)), rfl⟩

/-- **The dictionary**: for equivariant `f`, `x ᵥ* toMat f` is the `ℚ`-action of `f`. -/
theorem flat_vecMul {f : Matrix (Fin n × Γ) (Fin m × Γ) ℚ} (hf : IsEquivariant f)
    (x : Fin m → MonoidAlgebra ℚ Γ) : flat (x ᵥ* toMat f) = f *ᵥ flat x := by
  funext ⟨k', h'⟩
  simp only [flat, vecMul, dotProduct, mulVec]
  rw [MonoidAlgebra.coeff_sum, Finsupp.finsetSum_apply, Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun k _ ↦ ?_
  rw [MonoidAlgebra.coeff_mul_apply_left, Finsupp.sum_fintype _ _ fun _ ↦ zero_mul _]
  refine Finset.sum_congr rfl fun a _ ↦ ?_
  rw [toMat_apply, mul_comm]
  congr 1
  simpa using (hf a (k', a⁻¹ * h') (k, 1)).symm

variable (Γ) in
/-- The left `ℚ[Γ]`-linear map `x ↦ x ᵥ* toMat f`. -/
def linOf (f : Matrix (Fin n × Γ) (Fin m × Γ) ℚ) :
    (Fin m → MonoidAlgebra ℚ Γ) →ₗ[MonoidAlgebra ℚ Γ] (Fin n → MonoidAlgebra ℚ Γ) where
  toFun x := x ᵥ* toMat f
  map_add' x y := add_vecMul _ x y
  map_smul' c x := smul_vecMul c x _

lemma linOf_apply (f : Matrix (Fin n × Γ) (Fin m × Γ) ℚ) (x : Fin m → MonoidAlgebra ℚ Γ) :
    linOf Γ f x = x ᵥ* toMat f := rfl

lemma flat_linOf {f : Matrix (Fin n × Γ) (Fin m × Γ) ℚ} (hf : IsEquivariant f)
    (x : Fin m → MonoidAlgebra ℚ Γ) : flat (linOf Γ f x) = f *ᵥ flat x :=
  flat_vecMul hf x

lemma linOf_mul {f : Matrix (Fin n × Γ) (Fin m × Γ) ℚ} {g : Matrix (Fin l × Γ) (Fin n × Γ) ℚ}
    (hf : IsEquivariant f) (hg : IsEquivariant g) :
    linOf Γ (g * f) = (linOf Γ g).comp (linOf Γ f) := by
  refine LinearMap.ext fun x ↦ flat_injective ?_
  rw [LinearMap.comp_apply, flat_linOf (hg.mul hf), flat_linOf hg, flat_linOf hf, mulVec_mulVec]

lemma linOf_add (f f' : Matrix (Fin n × Γ) (Fin m × Γ) ℚ) :
    linOf Γ (f + f') = linOf Γ f + linOf Γ f' := by
  refine LinearMap.ext fun x ↦ ?_
  simp [linOf_apply, toMat_add, vecMul_add]

lemma linOf_zero : linOf Γ (0 : Matrix (Fin n × Γ) (Fin m × Γ) ℚ) = 0 := by
  refine LinearMap.ext fun x ↦ ?_
  simp [linOf_apply, toMat_zero]

lemma linOf_ofMat (C : Matrix (Fin m) (Fin n) (MonoidAlgebra ℚ Γ)) (x : Fin m → MonoidAlgebra ℚ Γ) :
    linOf Γ (ofMat C) x = x ᵥ* C := by
  rw [linOf_apply, toMat_ofMat]

/-- The matrix of a `ℚ[Γ]`-linear map: `repMat L k k' = (L (Pi.single k 1)) k'`. -/
def repMat (L : (Fin m → MonoidAlgebra ℚ Γ) →ₗ[MonoidAlgebra ℚ Γ] (Fin n → MonoidAlgebra ℚ Γ)) :
    Matrix (Fin m) (Fin n) (MonoidAlgebra ℚ Γ) :=
  fun k k' ↦ L (Pi.single k 1) k'

omit [Fintype Γ] in
lemma linearMap_eq_vecMul
    (L : (Fin m → MonoidAlgebra ℚ Γ) →ₗ[MonoidAlgebra ℚ Γ] (Fin n → MonoidAlgebra ℚ Γ))
    (x : Fin m → MonoidAlgebra ℚ Γ) : L x = x ᵥ* repMat L := by
  have hx : x = ∑ k, x k • (Pi.single k (1 : MonoidAlgebra ℚ Γ) : Fin m → MonoidAlgebra ℚ Γ) := by
    funext j
    simp [Finset.sum_apply, Pi.single_apply]
  conv_lhs => rw [hx]
  funext k'
  simp [map_sum, map_smul, vecMul, dotProduct, Finset.sum_apply, repMat]

lemma linOf_ofMat_repMat
    (L : (Fin m → MonoidAlgebra ℚ Γ) →ₗ[MonoidAlgebra ℚ Γ] (Fin n → MonoidAlgebra ℚ Γ)) :
    linOf Γ (ofMat (repMat L)) = L := by
  refine LinearMap.ext fun x ↦ ?_
  rw [linOf_ofMat, linearMap_eq_vecMul L x]

/-- Equivariant matrices with the same `linOf` are equal. -/
lemma eq_of_linOf_eq {f g : Matrix (Fin n × Γ) (Fin m × Γ) ℚ} (hf : IsEquivariant f)
    (hg : IsEquivariant g) (h : linOf Γ f = linOf Γ g) : f = g := by
  classical
  have h' : ∀ φ : Fin m × Γ → ℚ, f *ᵥ φ = g *ᵥ φ := fun φ ↦ by
    obtain ⟨x, rfl⟩ := flat_surjective φ
    rw [← flat_linOf hf, ← flat_linOf hg, h]
  ext b' b
  have := congrFun (h' (Pi.single b 1)) b'
  simpa [mulVec_single_one] using this

end Generic

/-! ### The fibre functors of `finSuppFreeQG G T` -/

section Category

variable {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)] {T : Set ℕ}

/-- The fibre `Λᵢ^{rank_i M}` of an object. -/
abbrev Fib (M : finSuppFreeQG G T) (i : ℕ) : Type := Fin (M.obj.rank i) → MonoidAlgebra ℚ (G i)

/-- The fibre map of a morphism: `x ↦ x ᵥ* toMat (f i)`. -/
def lin {M N : finSuppFreeQG G T} (f : M ⟶ N) (i : ℕ) :
    Fib M i →ₗ[MonoidAlgebra ℚ (G i)] Fib N i :=
  linOf (G i) (f.hom.1 i)

variable {M N P : finSuppFreeQG G T}

lemma lin_comp (f : M ⟶ N) (g : N ⟶ P) (i : ℕ) : lin (f ≫ g) i = (lin g i).comp (lin f i) :=
  linOf_mul (AsymptoticObject.equivariant f.hom i) (AsymptoticObject.equivariant g.hom i)

lemma lin_id (M : finSuppFreeQG G T) (i : ℕ) : lin (𝟙 M) i = LinearMap.id := by
  classical
  have h : (𝟙 M : M ⟶ M).hom = 𝟙 M.obj := rfl
  refine LinearMap.ext fun x ↦ flat_injective ?_
  rw [lin, h, flat_linOf (AsymptoticObject.equivariant (𝟙 M.obj) i), AsymptoticObject.id_val,
    one_mulVec]
  rfl

lemma lin_add (f g : M ⟶ N) (i : ℕ) : lin (f + g) i = lin f i + lin g i :=
  linOf_add (f.hom.1 i) (g.hom.1 i)

lemma lin_zero (i : ℕ) : lin (0 : M ⟶ N) i = 0 :=
  linOf_zero

lemma lin_sum {ι : Type*} (s : Finset ι) (f : ι → (M ⟶ N)) (i : ℕ) :
    lin (∑ j ∈ s, f j) i = ∑ j ∈ s, lin (f j) i := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [lin_zero]
  | insert j s hj ih => rw [Finset.sum_insert hj, Finset.sum_insert hj, lin_add, ih]

/-- The fibre functors are jointly faithful. -/
lemma lin_ext {f g : M ⟶ N} (h : ∀ i, lin f i = lin g i) : f = g :=
  ObjectProperty.hom_ext _ <| AsymptoticObject.hom_ext fun i ↦
    eq_of_linOf_eq (AsymptoticObject.equivariant f.hom i) (AsymptoticObject.equivariant g.hom i)
      (h i)

lemma lin_eq_zero {f : M ⟶ N} (h : ∀ i, lin f i = 0) : f = 0 :=
  lin_ext fun i ↦ (h i).trans (lin_zero (M := M) (N := N) i).symm

lemma prop_punit {A B : Type*} (u : Matrix B A ℚ) (s : A → PUnit) (t : B → PUnit) :
    prop u s t = 0 :=
  le_antisymm (prop_le_iff.mpr fun _ _ _ ↦ by simp) bot_le

/-- The morphism with prescribed fibre maps (all `i : ℕ`; control is vacuous). -/
def ofLin (L : ∀ i, Fib M i →ₗ[MonoidAlgebra ℚ (G i)] Fib N i) : M ⟶ N :=
  ObjectProperty.homMk
    ⟨fun i ↦ ofMat (repMat (L i)),
      ⟨fun _ ↦ ofMat_equivariant _,
        tendsto_zero_of_forall_eq_zero fun _ ↦ prop_punit _ _ _⟩⟩

lemma lin_ofLin (L : ∀ i, Fib M i →ₗ[MonoidAlgebra ℚ (G i)] Fib N i) (i : ℕ) :
    lin (ofLin L) i = L i :=
  linOf_ofMat_repMat (L i)

end Category

end

end HSFormal.LTheory.FreeQGMat

end

end _Consolidated_004

-- Source: HSFormal.LTheory.Model.NegK.KarDiagStatement
section _Consolidated_005

@[expose] public section

/-!
# Theorem A (two-flag bounded splitting): the statement

`blueprint/negK-proof.md` §2.4.  Let `B = finSuppFreeQG G T` (any `G`, any `T ⊆ ℕ`, in particular
infinite `T`), `X ∈ C_ℤ(B)` and `p : X ⟶ X` an idempotent of propagation `≤ b`.  Then `(X, p)` is
Kar-isomorphic to a **diagonal** idempotent `CZ.diag d` on some `Q ∈ C_ℤ(B)` (each `d v` an
idempotent of `B`), i.e. to an object of `C_ℤ(Kar B)`, through maps of propagation `≤ b`
(`α : X ⟶ Q`) and `≤ 2b` (`β : Q ⟶ X`).

The proof (`Model/NegK/KarDiag.lean`, `karDiag`) takes `Q_v = ⊞_{w ∈ [v - 2b, v]} X_w` (the
chosen unitary partial sums `CZ.Tower`); the statement only asserts existence of `Q`.

The four Kar conditions `p ≫ α = α`, `α ≫ diag d = α`, `diag d ≫ β = β`, `β ≫ p = β` are part of
the statement, so that `α, β` directly form a `Wall.KarIso p (CZ.diag d)`.  (They also follow
from `α ≫ β = p` and `β ≫ α = diag d` after replacing `α, β` by `α ≫ diag d`, `diag d ≫ β`,
which does not change the propagation bounds since `diag d` has propagation `0`.)

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive

/-- **Theorem A** (`blueprint/negK-proof.md` §2.4, two-flag bounded splitting).  For every
idempotent `p` of propagation `≤ b` on `X ∈ C_ℤ(finSuppFreeQG G T)` there are `Q ∈ C_ℤ(B)`,
idempotents `d v` on `Q_v`, and `α : X ⟶ Q` (propagation `≤ b`), `β : Q ⟶ X` (propagation
`≤ 2b`) with `α ≫ β = p`, `β ≫ α = CZ.diag d`, and the Kar conditions
`p ≫ α = α`, `α ≫ diag d = α`, `diag d ≫ β = β`, `β ≫ p = β`; i.e. `(α, β)` is a Kar
isomorphism `(X, p) ≅ (Q, diag d)` (`Wall.KarIso`). -/
def KarDiagStatement : Prop :=
  ∀ (G : ℕ → Type) [∀ i, Group (G i)] [∀ i, Fintype (G i)] (T : Set ℕ)
    (X : (finSuppFreeQG G T).cz) (p : X ⟶ X), p ≫ p = p → ∀ b : ℕ, CZ.PropLE p.1 b →
    ∃ (Q : (finSuppFreeQG G T).cz) (d : ∀ v, Q.obj v ⟶ Q.obj v) (α : X ⟶ Q) (β : Q ⟶ X),
      (∀ v, d v ≫ d v = d v) ∧ α ≫ β = p ∧ β ≫ α = CZ.diag d ∧
      p ≫ α = α ∧ α ≫ CZ.diag d = α ∧ CZ.diag d ≫ β = β ∧ β ≫ p = β ∧
      CZ.PropLE α.1 b ∧ CZ.PropLE β.1 (2 * b)

end HSFormal.LTheory

end

end _Consolidated_005

-- Source: HSFormal.LTheory.Model.Swindle
section _Consolidated_006

@[expose] public section

/-!
# Half-line categories and the Eilenberg swindle (lower L-theory model, module 20)

`blueprint/lower-L-construction.md` §3.2 "H5 from NegK", §4 row 20.

**Half-lines.**  `CZ.posHalf B` (`CZ.negHalf B`) are the objects of `C_ℤ(B)` supported in some
half-line `[c, ∞)` (`(-∞, c]`).  They are additive, replete and closed under retracts;
`InvCat.czPos B = C_{ℤ≥}(B)` and `InvCat.czNeg B = C_{ℤ≤}(B)` are the full sub-`InvCat`s.
`CZ.posFiltration B`, `CZ.negFiltration B` are the half-line Karoubi filtrations of `C_ℤ(B)`
([CP95, 1.27]).  Their splittings are the diagonal self-dual cuts `X = X|_{[c,∞)} ⊕ X|_{(-∞,c)}`
(`CZ.cut`).  A map of propagation `b` into or out of an object supported in `[c, ∞)` factors
through the cut at `c - b`.  Their `sub` is `czPos`/`czNeg` by `rfl`, and `C_ℤ(Φ)` maps them
(`posFiltrationHom`).

**Swindle.**  `CZ.reindex σ` reindexes `C_ℤ(B)` along an isometry `σ` of `ℤ`.  Reindexings at
bounded distance are unitarily isomorphic through identity matrices of bounded propagation
(`reindexIso`).  This gives the shift `S` (`(SX)_v = X_{v-1}`, `S ≅ 𝟙`) and the reflection `R`
(`R ≫ R ≅ 𝟙`).  On `C_{ℤ≥}(B)`, `CZ.PosSwindle.sigma` is the strict `InvFunctor`
`Σ = ⊕_{j ≥ 0} S^j` with `(ΣX)_v = ⊕_{start X ≤ u ≤ v} X_u`.  The sum is finite because `X`
vanishes below its chosen start, and it is built from chosen unitary partial sums (`CZ.Tower`).
On morphisms, `(Σf)_{w,v} = ∑_u π_u f_{u+(w-v),u} ι_{u+(w-v)}`.  `PosSwindle.isFinSum` is the
finite unitary sum `Σ = 𝟙 ⊕ (Σ ≫ S)`: one summand is `X` itself, the other is the shifted copy
`(ΣX)_{v-1} ↪ (ΣX)_v`.  `InvCat.Swindle A` packages `(Σ, S, S ≅ 𝟙, Σ ≅ 𝟙 ⊕ Σ ≫ S)`;
`sumShiftIso` gives `Σ ≫ S ≅ Σ`.  The swindle transports along `C_ℤ` (`Swindle.cz`,
`Swindle.czIter`) and along unitary equivalences (`Swindle.transport`, used with `R` to get
`CZ.negSwindle` from `CZ.posSwindle`).

**Main results.**
* `InvCat.Swindle.eq_zero_of_map`: every H4-type functor on endofunctors (identity, composition,
  `map_unitaryIso`, `map_finSum`) has trivial target on an `InvCat` with a swindle, because
  `m Σ = 1 + m S ∘ m Σ = 1 + m Σ`.  Instances: `lconc_eq_zero`, `lconc_czIter_eq_zero`,
  `lowerL_eq_zero`.
* `Lconc.czPos_eq_zero`, `Lconc.czNeg_eq_zero`: `Lconc (C_{ℤ≷} B) N = 0` for all `N` and every
  `InvCat` `B` (with `Subsingleton` instances).  The same holds at every level of the colimit
  model (`Lconc.czIter_czPos_eq_zero`, `Lconc.czIter_czNeg_eq_zero`).
* `Lconc.cls_eq_zero_of_posHalf` / `_negHalf`: a Poincaré complex over `C_ℤ(B)` whose chain
  objects all lie in `posHalf` (`negHalf`) has class `0` in `Lconc (C_ℤ B) N`.
* `LowerLTheory.L_czPos_eq_zero`, `L_czNeg_eq_zero`, and with H1
  `map_proj_posFiltration_bijective` / `map_proj_negFiltration_bijective`:
  `L(C_ℤ B) ≅ L(C_ℤ B / C_{ℤ≷} B)`.

**What module 22 (`DecBij`) consumes.**  For `A = C_ℤ^{∘k} B` the claim is that
`tensorLine : Lconc A N → Lconc (C_ℤ A) (N+1)` is bijective under `NegK`, for `N ≥ 0`.
* *Surjectivity.*  Wall (21) represents a class by a free `D` over `C_ℤ A`.  Cutting `D` at
  degree-dependent thresholds (`t_{r-1} ≤ t_r - b`, built from `CZ.cut`) gives pairs over
  `czPos A` and `czNeg A` with a common boundary `∂` over the bounded window.  Gluing (7,
  `Cobordism`) gives `[D] - [∂ ⊗ ℝ] = [X⁺] + [X⁻]`, where `X^±` are closed and all their chain
  objects lie in `posHalf`/`negHalf`.  Both classes vanish by `Lconc.cls_eq_zero_of_posHalf`
  and `_negHalf`; this is the only place the swindle enters.  With `Lconc.cls_eq_zero_iff`
  (`Cobordism`), `Lconc.czPos_eq_zero` also says that every closed complex over `czPos A` is
  null-cobordant.
* *Injectivity* cuts a null-cobordism of `Q ⊗ ℝ` and needs no swindle.
* For the colimit model (6, 19): `Swindle.czIter` with `eq_zero_of_map` (or levelwise
  `lconc_czIter_eq_zero`) gives `L_model(C_{ℤ≷} B) = 0`.  With H1 on `posFiltration` this yields
  the analogue of `map_proj_posFiltration_bijective`.

Still to be done in 22 (not swindle content): the bounded-window category (finite support
objects) `≃ A` by summing entries (the unitary partial sums `CZ.Tower` apply), the threshold cut
of a free Poincaré complex into Poincaré pairs (algebraic transversality), and the comparison of
the cut boundary with `tensorLine`.

**Deviations from the blueprint.**
1. "Supported in `ℤ_{≥0}`" is replaced by "supported in some `[c, ∞)`".  The `U` of a Karoubi
   filtration must be replete, and a bounded isomorphism of propagation `b` moves supports by
   `b`.  Both versions have the same Karoubi envelope up to shifts.
2. "`Σ ≅ id ⊕ shift∘Σ` and `shift∘Σ ≅ Σ`" is encoded as `IsFinSum` with summands `𝟙`, `Σ ≫ S`
   (diagrammatic order) together with `S ≅ 𝟙`; then `Σ ≫ S ≅ Σ` follows (`sumShiftIso`).
3. `Σ` depends on a per-object choice of support start (`Classical.choose`) and on chosen
   iterated unitary biproducts.  It is still a strict `InvFunctor`.
4. The swindle on `C_{ℤ≤}` is transported along the reflection, not constructed a second time.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HSFormal.Compression

noncomputable section

/-! ### Whiskering and restriction of duality-preserving functors -/

namespace InvCat

variable {A B C : InvCat}

namespace UnitaryIso

/-- Whiskering a unitary isomorphism on the left. -/
def whiskerLeft (Θ : C ⟶ A) {Φ Ψ : A ⟶ B} (e : UnitaryIso Φ Ψ) :
    UnitaryIso (Θ ≫ Φ) (Θ ≫ Ψ) where
  iso := Functor.isoWhiskerLeft Θ.F e.iso
  star_hom X := e.star_hom (Θ.F.obj X)

/-- Whiskering a unitary isomorphism on the right. -/
def whiskerRight {Φ Ψ : A ⟶ B} (e : UnitaryIso Φ Ψ) (Θ : B ⟶ C) :
    UnitaryIso (Φ ≫ Θ) (Ψ ≫ Θ) where
  iso := Functor.isoWhiskerRight e.iso Θ.F
  star_hom X := by
    change C.inv.star (Θ.F.map (e.iso.hom.app X)) = Θ.F.map (e.iso.inv.app X)
    rw [← Θ.map_star, e.star_hom]

end UnitaryIso

namespace IsFinSum

variable {ι : Type*} [Fintype ι] {Φ : ι → (A ⟶ B)} {S : A ⟶ B}

/-- Precomposing a finite unitary sum. -/
def whiskerLeft (Θ : C ⟶ A) (h : IsFinSum Φ S) : IsFinSum (fun i ↦ Θ ≫ Φ i) (Θ ≫ S) where
  inc i := Functor.whiskerLeft Θ.F (h.inc i)
  inc_star_self i X := h.inc_star_self i (Θ.F.obj X)
  inc_star_ne i j hij X := h.inc_star_ne i j hij (Θ.F.obj X)
  total X := h.total (Θ.F.obj X)

/-- Postcomposing a finite unitary sum. -/
def whiskerRight (h : IsFinSum Φ S) (Θ : B ⟶ C) : IsFinSum (fun i ↦ Φ i ≫ Θ) (S ≫ Θ) where
  inc i := Functor.whiskerRight (h.inc i) Θ.F
  inc_star_self i X := by
    change Θ.F.map _ ≫ C.inv.star (Θ.F.map _) = 𝟙 _
    rw [← Θ.map_star, ← Θ.F.map_comp, h.inc_star_self, Θ.F.map_id]
  inc_star_ne i j hij X := by
    change Θ.F.map _ ≫ C.inv.star (Θ.F.map _) = 0
    rw [← Θ.map_star, ← Θ.F.map_comp, h.inc_star_ne i j hij, Θ.F.map_zero]
  total X := by
    change ∑ i, C.inv.star (Θ.F.map _) ≫ Θ.F.map _ = 𝟙 _
    simp_rw [← Θ.map_star, ← Θ.F.map_comp]
    rw [← Θ.F.map_sum, h.total, Θ.F.map_id]

end IsFinSum

section Sub

variable {U : ObjectProperty A} [IsAdditiveSub U] {V : ObjectProperty B} [IsAdditiveSub V]

variable (U V) in
/-- The restriction `A.sub U ⟶ B.sub V` of a duality-preserving functor with `Φ(U) ⊆ V`. -/
@[implicit_reducible] def subHom (Φ : A ⟶ B) (h : ∀ X, U X → V (Φ.F.obj X)) : A.sub U ⟶ B.sub V where
  F := V.lift (U.ι ⋙ Φ.F) fun X ↦ h _ X.2
  additive := { map_add := ObjectProperty.hom_ext _ (Φ.F).map_add }
  map_star f := ObjectProperty.hom_ext _ (Φ.map_star f.hom)

@[simp] lemma subHom_obj_obj (Φ : A ⟶ B) (h : ∀ X, U X → V (Φ.F.obj X)) (X : A.sub U) :
    ((subHom U V Φ h).F.obj X).obj = Φ.F.obj X.obj := rfl

@[simp] lemma subHom_map_hom (Φ : A ⟶ B) (h : ∀ X, U X → V (Φ.F.obj X)) {X Y : A.sub U}
    (f : X ⟶ Y) : ((subHom U V Φ h).F.map f).hom = Φ.F.map f.hom := rfl

/-- Unitary isomorphisms restrict to the subcategories. -/
def UnitaryIso.subHom {Φ Ψ : A ⟶ B} (e : UnitaryIso Φ Ψ) (hΦ : ∀ X, U X → V (Φ.F.obj X))
    (hΨ : ∀ X, U X → V (Ψ.F.obj X)) : UnitaryIso (subHom U V Φ hΦ) (subHom U V Ψ hΨ) where
  iso := NatIso.ofComponents (fun X ↦ ObjectProperty.isoMk _ (e.iso.app X.obj))
    fun f ↦ ObjectProperty.hom_ext _ (e.iso.hom.naturality f.hom)
  star_hom X := ObjectProperty.hom_ext _ (e.star_hom X.obj)

end Sub

end InvCat

/-! ### Reindexing `C_ℤ(B)` along isometries of `ℤ` -/

namespace CZ

variable {B : InvCat}

lemma star_id_apply (X : B.cz) (w v : ℤ) :
    B.inv.star ((𝟙 X : X ⟶ X).1 v w) = (𝟙 X : X ⟶ X).1 w v := by
  by_cases h : v = w
  · subst h; rw [id_apply_self, B.inv.star_id]
  · rw [id_apply_ne X (Ne.symm h), id_apply_ne X h, B.inv.star_zero]

lemma id_comp_apply {X Y : B.cz} (f : X ⟶ Y) (u a : ℤ) :
    ∑ᶠ w, (𝟙 X : X ⟶ X).1 w a ≫ f.1 u w = f.1 u a := by
  rw [← comp_apply, id_comp]

lemma comp_id_apply {X Y : B.cz} (f : X ⟶ Y) (u a : ℤ) :
    ∑ᶠ w, f.1 w a ≫ (𝟙 Y : Y ⟶ Y).1 u w = f.1 u a := by
  rw [← comp_apply, comp_id]

/-- A composite through an object vanishing on the window of the first factor is zero. -/
lemma comp_apply_eq_zero {X Y Z : B.cz} (f : X ⟶ Y) (g : Y ⟶ Z) {b : ℕ} (hf : PropLE f.1 b)
    {u v : ℤ} (h : ∀ w ∈ window v b, IsZero (Y.obj w)) : (f ≫ g).1 u v = 0 := by
  rw [comp_apply_left f hf]
  exact Finset.sum_eq_zero fun w hw ↦ by rw [(h w hw).eq_of_tgt (f.1 w v) 0, zero_comp]

/-- A retract of an object vanishing near `v` (relative to the propagation of the section)
vanishes at `v`. -/
lemma isZero_of_comp_eq_id {X Y : B.cz} (f : X ⟶ Y) (g : Y ⟶ X) (h : f ≫ g = 𝟙 X) {b : ℕ}
    (hf : PropLE f.1 b) {v : ℤ} (hv : ∀ w ∈ window v b, IsZero (Y.obj w)) : IsZero (X.obj v) := by
  rw [IsZero.iff_id_eq_zero, ← id_apply_self, ← h]
  exact comp_apply_eq_zero f g hf hv

/-- An isometry of `ℤ`. -/
def IsIsometry (σ : ℤ ≃ ℤ) : Prop := ∀ w v, |σ w - σ v| = |w - v|

/-- The reindexed object `(X_{σ v})_v`. -/
@[implicit_reducible] def reindexObj (σ : ℤ ≃ ℤ) (X : Obj B) : Obj B := ⟨fun v ↦ X.obj (σ v)⟩

lemma PropLE.reindex {σ : ℤ ≃ ℤ} (hσ : IsIsometry σ) {X Y : Obj B} {f : Mat X Y} {b : ℕ}
    (hf : PropLE f b) :
    PropLE (X := reindexObj σ X) (Y := reindexObj σ Y) (fun w v ↦ f (σ w) (σ v)) b :=
  fun w v h ↦ hf _ _ (by rw [hσ]; exact h)

/-- The reindexed morphism `(f_{σ w, σ v})_{w, v}`. -/
def reindexHom {σ : ℤ ≃ ℤ} (hσ : IsIsometry σ) {X Y : Obj B} (f : X ⟶ Y) :
    reindexObj σ X ⟶ reindexObj σ Y :=
  ⟨fun w v ↦ f.1 (σ w) (σ v), f.2.elim fun _ hb ↦ ⟨_, hb.reindex hσ⟩⟩

lemma id_apply_reindex (σ : ℤ ≃ ℤ) (X : Obj B) (w v : ℤ) :
    (𝟙 X : X ⟶ X).1 (σ w) (σ v) = (𝟙 (reindexObj σ X) : _ ⟶ _).1 w v := by
  by_cases h : v = w
  · subst h; rw [id_apply_self, id_apply_self]; rfl
  · rw [id_apply_ne _ h, id_apply_ne _ fun h' ↦ h (σ.injective h')]

/-- **Reindexing** `C_ℤ(B)` along an isometry `σ` of `ℤ`: `(ρ_σ X)_v = X_{σ v}`. -/
@[implicit_reducible] def reindex (σ : ℤ ≃ ℤ) (hσ : IsIsometry σ) : B.cz ⟶ B.cz where
  F :=
    { obj := reindexObj σ
      map := reindexHom hσ
      map_id X := hom_ext fun w v ↦ id_apply_reindex σ X w v
      map_comp f g := hom_ext fun u v ↦
        (finsum_comp_equiv σ (f := fun w ↦ f.1 w (σ v) ≫ g.1 (σ u) w)).symm }
  additive := ⟨fun {_ _ _ _} ↦ hom_ext fun _ _ ↦ rfl⟩
  map_star _ := rfl

@[simp] lemma reindex_obj_obj (σ : ℤ ≃ ℤ) (hσ : IsIsometry σ) (X : B.cz) (v : ℤ) :
    ((reindex σ hσ).F.obj X).obj v = X.obj (σ v) := rfl

@[simp] lemma reindex_map_apply (σ : ℤ ≃ ℤ) (hσ : IsIsometry σ) {X Y : B.cz} (f : X ⟶ Y)
    (w v : ℤ) : ((reindex σ hσ).F.map f).1 w v = f.1 (σ w) (σ v) := rfl

/-- Reindexings along isometries of bounded distance are unitarily isomorphic: the components
are the identity matrices `X_{σ v} → X_{τ w}` (`σ v = τ w`), of propagation `≤ c`. -/
def reindexIso {σ τ : ℤ ≃ ℤ} (hσ : IsIsometry σ) (hτ : IsIsometry τ) (c : ℕ)
    (hc : ∀ v, |σ v - τ v| ≤ c) :
    InvCat.UnitaryIso (reindex σ hσ : B.cz ⟶ B.cz) (reindex τ hτ) where
  iso := NatIso.ofComponents
    (fun X ↦
      { hom := ⟨fun w v ↦ (𝟙 X : X ⟶ X).1 (τ w) (σ v), c, fun w v h ↦ id_apply_ne X fun h' ↦ by
          have h₁ := hτ w v
          have h₂ := hc v
          have h₃ := abs_sub_comm (τ v) (σ v)
          rw [← h', abs_sub_comm] at h₁
          omega⟩
        inv := ⟨fun w v ↦ (𝟙 X : X ⟶ X).1 (σ w) (τ v), c, fun w v h ↦ id_apply_ne X fun h' ↦ by
          have h₁ := hσ w v
          have h₂ := hc v
          have h₃ := abs_sub_comm (τ v) (σ v)
          rw [← h'] at h₁
          omega⟩
        hom_inv_id := hom_ext fun u v ↦ by
          refine (finsum_comp_equiv τ
            (f := fun w ↦ (𝟙 X : X ⟶ X).1 w (σ v) ≫ (𝟙 X : X ⟶ X).1 (σ u) w)).trans ?_
          rw [← comp_apply, id_comp]
          exact id_apply_reindex σ X u v
        inv_hom_id := hom_ext fun u v ↦ by
          refine (finsum_comp_equiv σ
            (f := fun w ↦ (𝟙 X : X ⟶ X).1 w (τ v) ≫ (𝟙 X : X ⟶ X).1 (τ u) w)).trans ?_
          rw [← comp_apply, id_comp]
          exact id_apply_reindex τ X u v })
    fun {X Y} f ↦ hom_ext fun u v ↦ by
      change ∑ᶠ w, f.1 (σ w) (σ v) ≫ (𝟙 Y : Y ⟶ Y).1 (τ u) (σ w) =
        ∑ᶠ w, (𝟙 X : X ⟶ X).1 (τ w) (σ v) ≫ f.1 (τ u) (τ w)
      rw [finsum_comp_equiv σ (f := fun w ↦ f.1 w (σ v) ≫ (𝟙 Y : Y ⟶ Y).1 (τ u) w),
        finsum_comp_equiv τ (f := fun w ↦ (𝟙 X : X ⟶ X).1 w (σ v) ≫ f.1 (τ u) w),
        comp_id_apply, id_comp_apply]
  star_hom X := hom_ext fun w v ↦ star_id_apply X _ _

/-! ### Half-line subcategories -/

variable (B) in
/-- Objects of `C_ℤ(B)` supported in a half-line `[c, ∞)` (the replete version of "supported in
`ℤ_{≥0}`": a bounded isomorphism of propagation `b` moves the support by at most `b`). -/
def posHalf : ObjectProperty B.cz := fun X ↦ ∃ c : ℤ, ∀ v < c, IsZero (X.obj v)

variable (B) in
/-- Objects of `C_ℤ(B)` supported in a half-line `(-∞, c]`. -/
def negHalf : ObjectProperty B.cz := fun X ↦ ∃ c : ℤ, ∀ v, c < v → IsZero (X.obj v)

lemma posHalf_of_comp_eq_id {X Y : B.cz} (f : X ⟶ Y) (g : Y ⟶ X) (h : f ≫ g = 𝟙 X)
    (hY : posHalf B Y) : posHalf B X := by
  obtain ⟨c, hc⟩ := hY
  obtain ⟨b, hb⟩ := f.2
  exact ⟨c - b, fun v hv ↦ isZero_of_comp_eq_id f g h hb fun w hw ↦ hc w <| by
    simp only [window, Finset.mem_Icc] at hw; omega⟩

lemma negHalf_of_comp_eq_id {X Y : B.cz} (f : X ⟶ Y) (g : Y ⟶ X) (h : f ≫ g = 𝟙 X)
    (hY : negHalf B Y) : negHalf B X := by
  obtain ⟨c, hc⟩ := hY
  obtain ⟨b, hb⟩ := f.2
  exact ⟨c + b, fun v hv ↦ isZero_of_comp_eq_id f g h hb fun w hw ↦ hc w <| by
    simp only [window, Finset.mem_Icc] at hw; omega⟩

open ZeroObject in
instance : IsAdditiveSub (posHalf B) where
  of_iso e h := posHalf_of_comp_eq_id e.inv e.hom e.inv_hom_id h
  exists_zero := ⟨zeroObj, isZero_of_forall fun _ ↦ isZero_zero _, 0, fun _ _ ↦ isZero_zero _⟩
  biprod_mem {X Y} b hb hX hY := by
    obtain ⟨c₁, h₁⟩ := hX
    obtain ⟨c₂, h₂⟩ := hY
    obtain ⟨b₁, hb₁⟩ := b.fst.2
    obtain ⟨b₂, hb₂⟩ := b.snd.2
    refine ⟨min (c₁ - b₁) (c₂ - b₂), fun v hv ↦ ?_⟩
    rw [IsZero.iff_id_eq_zero, ← id_apply_self, ← IsBilimit.binary_total hb, add_apply,
      comp_apply_eq_zero _ _ hb₁ fun w hw ↦ h₁ w ?_, comp_apply_eq_zero _ _ hb₂ fun w hw ↦ h₂ w ?_,
      add_zero] <;>
    · simp only [window, Finset.mem_Icc] at hw; omega

open ZeroObject in
instance : IsAdditiveSub (negHalf B) where
  of_iso e h := negHalf_of_comp_eq_id e.inv e.hom e.inv_hom_id h
  exists_zero := ⟨zeroObj, isZero_of_forall fun _ ↦ isZero_zero _, 0, fun _ _ ↦ isZero_zero _⟩
  biprod_mem {X Y} b hb hX hY := by
    obtain ⟨c₁, h₁⟩ := hX
    obtain ⟨c₂, h₂⟩ := hY
    obtain ⟨b₁, hb₁⟩ := b.fst.2
    obtain ⟨b₂, hb₂⟩ := b.snd.2
    refine ⟨max (c₁ + b₁) (c₂ + b₂), fun v hv ↦ ?_⟩
    rw [IsZero.iff_id_eq_zero, ← id_apply_self, ← IsBilimit.binary_total hb, add_apply,
      comp_apply_eq_zero _ _ hb₁ fun w hw ↦ h₁ w ?_, comp_apply_eq_zero _ _ hb₂ fun w hw ↦ h₂ w ?_,
      add_zero] <;>
    · simp only [window, Finset.mem_Icc] at hw; omega

instance : (posHalf B).IsStableUnderRetracts where
  of_retract r h := posHalf_of_comp_eq_id r.i r.r r.retract h

instance : (negHalf B).IsStableUnderRetracts where
  of_retract r h := negHalf_of_comp_eq_id r.i r.r r.retract h

/-! ### Unitary partial sums -/

namespace Tower

variable {B : InvCat} (x : ℤ → B) (s : ℤ)

/-- The chosen unitary bicone. -/
def ub (P Q : B) : UnitaryBicone B.inv P Q := (B.unitary P Q).some

open ZeroObject in
/-- `obj n = x_{s+n-1} ⊕ (⋯ ⊕ (x_s ⊕ 0))`, iterated chosen unitary biproducts. -/
@[implicit_reducible] def obj : ℕ → B
  | 0 => 0
  | n + 1 => (ub (x (s + n)) (obj n)).pt

/-- The inclusion of the summand `x_u` (zero unless `s ≤ u < s + n`). -/
def inc : ∀ (n : ℕ) (u : ℤ), x u ⟶ obj x s n
  | 0, _ => 0
  | n + 1, u => if h : u = s + n then eqToHom (congrArg x h) ≫ (ub (x (s + n)) (obj x s n)).inl
      else inc n u ≫ (ub (x (s + n)) (obj x s n)).inr

lemma inc_succ_self (n : ℕ) : inc x s (n + 1) (s + n) = (ub (x (s + n)) (obj x s n)).inl := by
  simp [inc]

lemma inc_succ_ne (n : ℕ) {u : ℤ} (h : u ≠ s + n) :
    inc x s (n + 1) u = inc x s n u ≫ (ub (x (s + n)) (obj x s n)).inr := by
  simp [inc, h]

lemma inc_eq_zero : ∀ (n : ℕ) {u : ℤ}, u < s ∨ s + n ≤ u → inc x s n u = 0
  | 0, _, _ => rfl
  | n + 1, u, h => by
    rw [inc_succ_ne x s n (by push_cast at h; omega), inc_eq_zero n (by push_cast at h; omega),
      zero_comp]

lemma inc_star_self : ∀ (n : ℕ) {u : ℤ}, s ≤ u → u < s + n →
    inc x s n u ≫ B.inv.star (inc x s n u) = 𝟙 _
  | 0, _, h₁, h₂ => by simp at h₂; omega
  | n + 1, u, h₁, h₂ => by
    by_cases hu : u = s + n
    · subst hu
      rw [inc_succ_self, (ub _ _).star_inl, (ub _ _).inl_fst]
    · rw [inc_succ_ne x s n hu, B.inv.star_comp, (ub _ _).star_inr, assoc,
        (ub _ _).inr_snd_assoc, inc_star_self n h₁ (by push_cast at h₂; omega)]

lemma inc_star_ne : ∀ (n : ℕ) {u u' : ℤ}, u ≠ u' → inc x s n u ≫ B.inv.star (inc x s n u') = 0
  | 0, _, _, _ => zero_comp
  | n + 1, u, u', h => by
    by_cases hu : u = s + n
    · subst hu
      rw [inc_succ_self, inc_succ_ne x s n (Ne.symm h), B.inv.star_comp, (ub _ _).star_inr,
        (ub _ _).inl_snd_assoc, zero_comp]
    · by_cases hu' : u' = s + n
      · subst hu'
        rw [inc_succ_self, inc_succ_ne x s n hu, (ub _ _).star_inl, assoc, (ub _ _).inr_fst,
          comp_zero]
      · rw [inc_succ_ne x s n hu, inc_succ_ne x s n hu', B.inv.star_comp, (ub _ _).star_inr,
          assoc, (ub _ _).inr_snd_assoc, inc_star_ne n h]

open ZeroObject in
lemma total : ∀ n : ℕ,
    ∑ u ∈ Finset.Ico s (s + n), B.inv.star (inc x s n u) ≫ inc x s n u = 𝟙 _
  | 0 => by
    rw [Nat.cast_zero, add_zero, Finset.Ico_self, Finset.sum_empty]
    exact (isZero_zero B).eq_of_src _ _
  | n + 1 => by
    have hI : Finset.Ico s (s + ((n + 1 : ℕ) : ℤ)) = insert (s + n) (Finset.Ico s (s + n)) := by
      ext u; simp only [Finset.mem_Ico, Finset.mem_insert]; push_cast; omega
    rw [hI, Finset.sum_insert (by simp), inc_succ_self, (ub _ _).star_inl]
    rw [Finset.sum_congr rfl fun u hu ↦ by
      rw [inc_succ_ne x s n (by simp only [Finset.mem_Ico] at hu; omega), B.inv.star_comp,
        (ub _ _).star_inr, assoc, ← assoc (B.inv.star _)]]
    rw [← comp_sum, ← sum_comp, total n, id_comp]
    exact IsBilimit.binary_total (ub _ _).isBilimit

end Tower

/-- Reindexing a composite along a coordinate change of a non-dependent function. -/
lemma comp_congr_index {P Q : B} {Y : ℤ → B} (F : ∀ a, P ⟶ Y a) (G : ∀ a, Y a ⟶ Q) {a b : ℤ}
    (h : a = b) : F a ≫ G a = F b ≫ G b := by
  subst h; rfl

lemma sum_window_shift {M : Type*} [AddCommMonoid M] (F : ℤ → M) (b : ℕ) (u v : ℤ) :
    ∑ w ∈ window v b, F (u + (w - v)) = ∑ w ∈ window u b, F w :=
  Finset.sum_equiv (Equiv.addRight (u - v))
    (fun w ↦ by simp only [window, Finset.mem_Icc, Equiv.coe_addRight]; omega)
    fun w _ ↦ by simp only [Equiv.coe_addRight]; congr 1; ring

/-! ### Shift and reflection -/

/-- The translation `v ↦ v - 1`. -/
def shiftEquiv : ℤ ≃ ℤ := Equiv.subRight 1

lemma isIsometry_shiftEquiv : IsIsometry shiftEquiv := fun w v ↦ by
  change |(w - 1) - (v - 1)| = |w - v|
  rw [sub_sub_sub_cancel_right]

/-- The reflection `v ↦ -v`. -/
def reflEquiv : ℤ ≃ ℤ := Equiv.neg ℤ

lemma isIsometry_reflEquiv : IsIsometry reflEquiv := fun w v ↦ by
  simp only [reflEquiv, Equiv.neg_apply, neg_sub_neg, abs_sub_comm]

lemma isIsometry_refl : IsIsometry (Equiv.refl ℤ) := fun _ _ ↦ rfl

variable (B) in
/-- The shift `(S X)_v = X_{v-1}` of `C_ℤ(B)`. -/
@[implicit_reducible] def shift : B.cz ⟶ B.cz := reindex shiftEquiv isIsometry_shiftEquiv

variable (B) in
/-- The reflection `(R X)_v = X_{-v}` of `C_ℤ(B)`. -/
def reflection : B.cz ⟶ B.cz := reindex reflEquiv isIsometry_reflEquiv

variable (B) in
/-- `S ≅ 𝟙` by the identity matrices of propagation `1`. -/
def shiftIso : InvCat.UnitaryIso (shift B) (𝟙 B.cz) :=
  reindexIso isIsometry_shiftEquiv isIsometry_refl 1 fun v ↦ by simp [shiftEquiv]

variable (B) in
/-- `R ≫ R ≅ 𝟙` by the identity matrices `X_{-(-v)} = X_v`. -/
def reflectionIso : InvCat.UnitaryIso (reflection B ≫ reflection B) (𝟙 B.cz) :=
  reindexIso (σ := reflEquiv.trans reflEquiv)
    (fun w v ↦ by simp [reflEquiv]) isIsometry_refl 0 fun v ↦ by simp [reflEquiv]

end CZ

/-- The **positive half-line category** `C_{ℤ≥}(B)`: objects of `C_ℤ(B)` supported in some
`[c, ∞)`, as a full subcategory (the `U` of `CZ.posFiltration B`). -/
abbrev InvCat.czPos (B : InvCat) : InvCat := B.cz.sub (CZ.posHalf B)

/-- The **negative half-line category** `C_{ℤ≤}(B)`: objects of `C_ℤ(B)` supported in some
`(-∞, c]` (the `U` of `CZ.negFiltration B`). -/
abbrev InvCat.czNeg (B : InvCat) : InvCat := B.cz.sub (CZ.negHalf B)

namespace CZ

variable (B : InvCat)

/-- The shift of `C_{ℤ≥}(B)`. -/
@[implicit_reducible] def posShift : B.czPos ⟶ B.czPos :=
  InvCat.subHom _ _ (shift B) fun _ ⟨c, hc⟩ ↦ ⟨c + 1, fun v hv ↦ hc (v - 1) (by omega)⟩

/-- `S ≅ 𝟙` on `C_{ℤ≥}(B)`. -/
def posShiftIso : InvCat.UnitaryIso (posShift B) (𝟙 B.czPos) :=
  InvCat.UnitaryIso.subHom (shiftIso B) _ fun _ h ↦ h

/-- The reflection `C_{ℤ≤}(B) ⟶ C_{ℤ≥}(B)`. -/
def negToPos : B.czNeg ⟶ B.czPos :=
  InvCat.subHom _ _ (reflection B) fun _ ⟨c, hc⟩ ↦ ⟨-c, fun v hv ↦ hc (-v) (by omega)⟩

/-- The reflection `C_{ℤ≥}(B) ⟶ C_{ℤ≤}(B)`. -/
def posToNeg : B.czPos ⟶ B.czNeg :=
  InvCat.subHom _ _ (reflection B) fun _ ⟨c, hc⟩ ↦ ⟨-c, fun v hv ↦ hc (-v) (by omega)⟩

/-- `R ≫ R ≅ 𝟙` on `C_{ℤ≤}(B)`. -/
def negToPosToNegIso : InvCat.UnitaryIso (negToPos B ≫ posToNeg B) (𝟙 B.czNeg) :=
  InvCat.UnitaryIso.subHom (reflectionIso B)
    (fun X h ↦ ((negToPos B ≫ posToNeg B).F.obj ⟨X, h⟩).2) fun _ h ↦ h

/-- `R ≫ R ≅ 𝟙` on `C_{ℤ≥}(B)`. -/
def posToNegToPosIso : InvCat.UnitaryIso (posToNeg B ≫ negToPos B) (𝟙 B.czPos) :=
  InvCat.UnitaryIso.subHom (reflectionIso B)
    (fun X h ↦ ((posToNeg B ≫ negToPos B).F.obj ⟨X, h⟩).2) fun _ h ↦ h

/-! ### The swindle functor `Σ = ⊕_{j ≥ 0} S^j` on `C_{ℤ≥}(B)` -/

namespace PosSwindle

variable {B : InvCat}

/-- A start of the support of `X ∈ C_{ℤ≥}(B)`, chosen once and for all. -/
def start (X : B.czPos) : ℤ := Classical.choose X.property

lemma isZero_of_lt_start (X : B.czPos) {v : ℤ} (h : v < start X) : IsZero (X.obj.obj v) :=
  Classical.choose_spec X.property v h

/-- The number of summands `X_u`, `start X ≤ u ≤ v`, of `(ΣX)_v`. -/
def len (X : B.czPos) (v : ℤ) : ℕ := (v - start X + 1).toNat

/-- `(ΣX)_v = ⊕_{u ≤ v} X_u = X_v ⊕ (X_{v-1} ⊕ ⋯)`, a chosen unitary sum. -/
def pt (X : B.czPos) (v : ℤ) : B := Tower.obj X.obj.obj (start X) (len X v)

/-- The inclusion `X_u → (ΣX)_v` (zero for `u > v`). -/
def ι (X : B.czPos) (v u : ℤ) : X.obj.obj u ⟶ pt X v :=
  Tower.inc X.obj.obj (start X) (len X v) u

/-- The projection `(ΣX)_v → X_u`, the dual of `ι`. -/
def π (X : B.czPos) (v u : ℤ) : pt X v ⟶ X.obj.obj u := B.inv.star (ι X v u)

lemma star_π (X : B.czPos) (v u : ℤ) : B.inv.star (π X v u) = ι X v u := B.inv.star_star _

lemma ι_eq_zero (X : B.czPos) {v u : ℤ} (h : u < start X ∨ v < u) : ι X v u = 0 :=
  Tower.inc_eq_zero _ _ _ (by unfold len; omega)

lemma π_eq_zero (X : B.czPos) {v u : ℤ} (h : u < start X ∨ v < u) : π X v u = 0 := by
  rw [π, ι_eq_zero X h, B.inv.star_zero]

lemma ι_π_self (X : B.czPos) {v u : ℤ} (h : u ≤ v) : ι X v u ≫ π X v u = 𝟙 _ := by
  by_cases hu : start X ≤ u
  · exact Tower.inc_star_self _ _ _ hu (by unfold len; omega)
  · exact (isZero_of_lt_start X (not_le.mp hu)).eq_of_src _ _

lemma ι_π_ne (X : B.czPos) (v : ℤ) {u u' : ℤ} (h : u ≠ u') : ι X v u ≫ π X v u' = 0 :=
  Tower.inc_star_ne _ _ _ h

/-- `∑_u π_u ≫ ι_u = 𝟙` over any finite set containing `[start X, v]`. -/
lemma total (X : B.czPos) (v : ℤ) (T : Finset ℤ) (hT : ∀ u, start X ≤ u → u ≤ v → u ∈ T) :
    ∑ u ∈ T, π X v u ≫ ι X v u = 𝟙 _ := by
  have hsub : Finset.Ico (start X) (start X + len X v) ⊆ T := fun u hu ↦ by
    simp only [Finset.mem_Ico] at hu
    exact hT u hu.1 (by unfold len at hu; omega)
  rw [← Finset.sum_subset hsub fun u _ hu ↦ ?_]
  · exact Tower.total _ _ _
  · simp only [Finset.mem_Ico, not_and_or, not_le, not_lt] at hu
    rw [ι_eq_zero X (by unfold len at hu; omega), comp_zero]

lemma isZero_pt (X : B.czPos) {v : ℤ} (h : v < start X) : IsZero (pt X v) := by
  have : len X v = 0 := by unfold len; omega
  rw [pt, this]
  exact isZero_zero B

/-- The basic absorption rule `ι_a ≫ ∑_u π_u ≫ G_u = G_a` (for `a ≤ w`, `a ∈ T`). -/
lemma ι_comp_sum (X : B.czPos) {w a : ℤ} (ha : a ≤ w) (T : Finset ℤ)
    (hT : start X ≤ a → a ∈ T) {Q : B} (G : ∀ u, X.obj.obj u ⟶ Q) :
    ι X w a ≫ ∑ u ∈ T, π X w u ≫ G u = G a := by
  by_cases hs : start X ≤ a
  · rw [comp_sum, Finset.sum_eq_single a
      (fun u _ hu ↦ by rw [← assoc, ι_π_ne X w (Ne.symm hu), zero_comp])
      (fun h ↦ absurd (hT hs) h), ← assoc, ι_π_self X ha, id_comp]
  · exact (isZero_of_lt_start X (not_le.mp hs)).eq_of_src _ _

/-- The swindle object `ΣX = ⊕_{j ≥ 0} S^j X`. -/
@[implicit_reducible] def sigmaObj (X : B.czPos) : (posHalf B).FullSubcategory :=
  ⟨⟨fun v ↦ pt X v⟩, start X, fun _ h ↦ isZero_pt X h⟩

/-- The swindle matrix: `f` acting diagonally on all shifted copies,
`(Σf)_{w,v} = ∑_{u ≤ v} π_u ≫ f_{u+(w-v),u} ≫ ι_{u+(w-v)}`. -/
def sigmaMat {X Y : B.czPos} (f : X ⟶ Y) : Mat (sigmaObj X).obj (sigmaObj Y).obj :=
  fun w v ↦ ∑ u ∈ Finset.Icc (start X) v,
    π X v u ≫ f.hom.1 (u + (w - v)) u ≫ ι Y w (u + (w - v))

lemma sigmaMat_eq {X Y : B.czPos} (f : X ⟶ Y) (w v : ℤ) (T : Finset ℤ)
    (hT : ∀ u, start X ≤ u → u ≤ v → u ∈ T) :
    sigmaMat f w v = ∑ u ∈ T, π X v u ≫ f.hom.1 (u + (w - v)) u ≫ ι Y w (u + (w - v)) :=
  Finset.sum_subset (fun u hu ↦ by simp only [Finset.mem_Icc] at hu; exact hT u hu.1 hu.2)
    fun u _ hu ↦ by
      rw [π_eq_zero X (by simp only [Finset.mem_Icc, not_and_or, not_le] at hu; omega),
        zero_comp]

lemma propLE_sigmaMat {X Y : B.czPos} (f : X ⟶ Y) {b : ℕ} (hf : PropLE f.hom.1 b) :
    PropLE (sigmaMat f) b := fun w v h ↦ Finset.sum_eq_zero fun u _ ↦ by
  rw [hf _ _ (by rwa [show u + (w - v) - u = w - v by ring]), zero_comp, comp_zero]

/-- The swindle morphism `Σf`. -/
def sigmaHom {X Y : B.czPos} (f : X ⟶ Y) : sigmaObj X ⟶ sigmaObj Y :=
  ObjectProperty.homMk ⟨sigmaMat f, f.hom.2.elim fun _ hb ↦ ⟨_, propLE_sigmaMat f hb⟩⟩

@[simp] lemma sigmaHom_apply {X Y : B.czPos} (f : X ⟶ Y) (w v : ℤ) :
    (sigmaHom f).hom.1 w v = sigmaMat f w v := rfl

lemma sigmaHom_id (X : B.czPos) : sigmaHom (𝟙 X) = 𝟙 (sigmaObj X) := by
  ext w v
  change ∑ u ∈ Finset.Icc (start X) v, π X v u ≫ (𝟙 X.obj : X.obj ⟶ X.obj).1 (u + (w - v)) u ≫
    ι X w (u + (w - v)) = (𝟙 (sigmaObj X).obj : _ ⟶ _).1 w v
  by_cases h : v = w
  · subst h
    rw [id_apply_self]
    refine (Finset.sum_congr rfl fun u _ ↦ ?_).trans
      (total X v _ fun u h₁ h₂ ↦ Finset.mem_Icc.mpr ⟨h₁, h₂⟩)
    rw [comp_congr_index (fun a ↦ (𝟙 X.obj : X.obj ⟶ X.obj).1 a u) (ι X v)
      (show u + (v - v) = u by ring), id_apply_self, id_comp]
  · rw [id_apply_ne _ h]
    exact Finset.sum_eq_zero fun u _ ↦ by
      rw [id_apply_ne _ (show u ≠ u + (w - v) by omega), zero_comp, comp_zero]

lemma sigmaHom_comp {X Y Z : B.czPos} (f : X ⟶ Y) (g : Y ⟶ Z) :
    sigmaHom (f ≫ g) = sigmaHom f ≫ sigmaHom g := by
  obtain ⟨b, hb⟩ := f.hom.2
  ext t v
  change sigmaMat (f ≫ g) t v = ((sigmaHom f).hom ≫ (sigmaHom g).hom).1 t v
  rw [comp_apply_left _ (propLE_sigmaMat f hb)]
  have key (w : ℤ) : (sigmaHom f).hom.1 w v ≫ (sigmaHom g).hom.1 t w =
      ∑ u ∈ Finset.Icc (start X) v, π X v u ≫
        (f.hom.1 (u + (w - v)) u ≫ g.hom.1 (u + (t - v)) (u + (w - v))) ≫ ι Z t (u + (t - v)) := by
    rw [sigmaHom_apply, sigmaHom_apply, sigmaMat, sum_comp]
    refine Finset.sum_congr rfl fun u hu ↦ ?_
    simp only [Finset.mem_Icc] at hu
    rw [assoc, assoc, sigmaMat, ι_comp_sum Y (a := u + (w - v)) (by omega) _
      (fun h ↦ Finset.mem_Icc.mpr ⟨h, by omega⟩)
      (fun u' ↦ g.hom.1 (u' + (t - w)) u' ≫ ι Z t (u' + (t - w))),
      comp_congr_index (fun a ↦ g.hom.1 a (u + (w - v))) (ι Z t)
        (show u + (w - v) + (t - w) = u + (t - v) by ring)]
    simp only [assoc]
  rw [Finset.sum_congr rfl fun w _ ↦ key w, Finset.sum_comm, sigmaMat]
  refine Finset.sum_congr rfl fun u _ ↦ ?_
  rw [← comp_sum, ← sum_comp]
  congr 2
  rw [sum_window_shift (fun w' ↦ f.hom.1 w' u ≫ g.hom.1 (u + (t - v)) w') b u v]
  exact comp_apply_left f.hom hb g.hom _ _

lemma sigmaHom_star {X Y : B.czPos} (f : X ⟶ Y) :
    sigmaHom (B.czPos.inv.star f) = B.czPos.inv.star (sigmaHom f) := by
  ext w v
  change ∑ u ∈ Finset.Icc (start Y) v,
      π Y v u ≫ B.inv.star (f.hom.1 u (u + (w - v))) ≫ ι X w (u + (w - v)) =
    B.inv.star (∑ u ∈ Finset.Icc (start X) w,
      π X w u ≫ f.hom.1 (u + (v - w)) u ≫ ι Y v (u + (v - w)))
  rw [star_finsetSum]
  simp only [B.inv.star_comp, star_π, assoc]
  change _ = ∑ u ∈ Finset.Icc (start X) w,
    π Y v (u + (v - w)) ≫ B.inv.star (f.hom.1 (u + (v - w)) u) ≫ ι X w u
  have h₁ : ∑ u ∈ Finset.Icc (start Y) v,
        π Y v u ≫ B.inv.star (f.hom.1 u (u + (w - v))) ≫ ι X w (u + (w - v)) =
      ∑ u ∈ Finset.Icc (min (start Y) (start X + (v - w))) v,
        π Y v u ≫ B.inv.star (f.hom.1 u (u + (w - v))) ≫ ι X w (u + (w - v)) :=
    Finset.sum_subset (fun u hu ↦ by simp only [Finset.mem_Icc] at hu ⊢; omega)
      fun u _ hu ↦ by
        rw [π_eq_zero Y (by simp only [Finset.mem_Icc, not_and_or, not_le] at hu; omega),
          zero_comp]
  have h₂ : ∑ u ∈ Finset.Icc (start X) w,
        π Y v (u + (v - w)) ≫ B.inv.star (f.hom.1 (u + (v - w)) u) ≫ ι X w u =
      ∑ u ∈ Finset.Icc (min (start Y) (start X + (v - w)) + (w - v)) w,
        π Y v (u + (v - w)) ≫ B.inv.star (f.hom.1 (u + (v - w)) u) ≫ ι X w u :=
    Finset.sum_subset (fun u hu ↦ by simp only [Finset.mem_Icc] at hu ⊢; omega)
      fun u hu hu' ↦ by
        simp only [Finset.mem_Icc] at hu hu'
        rw [ι_eq_zero X (by omega), comp_zero, comp_zero]
  rw [h₁, h₂]
  symm
  refine Finset.sum_equiv (Equiv.addRight (v - w))
    (fun u ↦ by simp only [Finset.mem_Icc, Equiv.coe_addRight]; omega) fun u _ ↦ ?_
  simp only [Equiv.coe_addRight]
  rw [← assoc, ← assoc, comp_congr_index (fun b ↦ π Y v (u + (v - w)) ≫
      B.inv.star (f.hom.1 (u + (v - w)) b)) (ι X w) (show u = u + (v - w) + (w - v) by ring)]

variable (B) in
/-- **The swindle functor** `Σ = ⊕_{j ≥ 0} S^j` on `C_{ℤ≥}(B)`: `(ΣX)_v = ⊕_{u ≤ v} X_u` is a
finite sum since `X` vanishes below `start X`. -/
def sigma : B.czPos ⟶ B.czPos where
  F :=
    { obj := sigmaObj
      map := sigmaHom
      map_id := sigmaHom_id
      map_comp := sigmaHom_comp }
  additive := ⟨fun {X Y f g} ↦ ObjectProperty.hom_ext _ <| hom_ext fun w v ↦ by
    change sigmaMat (f + g) w v = sigmaMat f w v + sigmaMat g w v
    simp only [sigmaMat, ← Finset.sum_add_distrib, ← add_comp, ← comp_add]
    rfl⟩
  map_star := sigmaHom_star

/-! #### The decomposition `Σ ≅ 𝟙 ⊕ (Σ ≫ S)` -/

/-- The inclusion `X → ΣX` of the summand `S⁰ X = X`. -/
def d₀ (X : B.czPos) : X.obj ⟶ (sigmaObj X).obj := diag fun v ↦ ι X v v

/-- `J_v : (ΣX)_{v-1} → (ΣX)_v`, the identity on each summand `X_u`, `u ≤ v - 1`. -/
def J (X : B.czPos) (v : ℤ) : pt X (v - 1) ⟶ pt X v :=
  ∑ u ∈ Finset.Icc (start X) (v - 1), π X (v - 1) u ≫ ι X v u

/-- The inclusion `S(ΣX) = ⊕_{j ≥ 1} S^j X → ΣX`. -/
def d₁ (X : B.czPos) : ((posShift B).F.obj (sigmaObj X)).obj ⟶ (sigmaObj X).obj :=
  diag fun v ↦ J X v

lemma star_J (X : B.czPos) (v : ℤ) :
    B.inv.star (J X v) = ∑ u ∈ Finset.Icc (start X) (v - 1), π X v u ≫ ι X (v - 1) u := by
  rw [J, star_finsetSum]
  simp only [B.inv.star_comp, star_π]
  rfl

lemma J_star_J (X : B.czPos) (v : ℤ) : J X v ≫ B.inv.star (J X v) = 𝟙 _ := by
  rw [star_J, J, sum_comp]
  refine (Finset.sum_congr rfl fun u hu ↦ ?_).trans
    (total X (v - 1) _ fun u h₁ h₂ ↦ Finset.mem_Icc.mpr ⟨h₁, h₂⟩)
  simp only [Finset.mem_Icc] at hu
  rw [assoc, ι_comp_sum X (by omega) _ (fun _ ↦ Finset.mem_Icc.mpr hu) (fun u' ↦ ι X (v - 1) u')]

lemma ι_star_J (X : B.czPos) (v : ℤ) : ι X v v ≫ B.inv.star (J X v) = 0 := by
  rw [star_J, comp_sum]
  exact Finset.sum_eq_zero fun u hu ↦ by
    simp only [Finset.mem_Icc] at hu
    rw [← assoc, ι_π_ne X v (by omega), zero_comp]

lemma J_π (X : B.czPos) (v : ℤ) : J X v ≫ π X v v = 0 := by
  rw [J, sum_comp]
  exact Finset.sum_eq_zero fun u hu ↦ by
    simp only [Finset.mem_Icc] at hu
    rw [assoc, ι_π_ne X v (by omega), comp_zero]

lemma total_J (X : B.czPos) (v : ℤ) :
    B.inv.star (J X v) ≫ J X v + π X v v ≫ ι X v v = 𝟙 _ := by
  have h : B.inv.star (J X v) ≫ J X v =
      ∑ u ∈ Finset.Icc (start X) (v - 1), π X v u ≫ ι X v u := by
    rw [star_J, sum_comp]
    refine Finset.sum_congr rfl fun u hu ↦ ?_
    simp only [Finset.mem_Icc] at hu
    rw [assoc, J, ι_comp_sum X (w := v - 1) (by omega) _ (fun _ ↦ Finset.mem_Icc.mpr hu)
      (fun u' ↦ ι X v u')]
  rw [h, add_comm, ← Finset.sum_insert (s := Finset.Icc (start X) (v - 1))
    (f := fun u ↦ π X v u ≫ ι X v u) (by simp)]
  exact total X v _ fun u h₁ h₂ ↦ by
    simp only [Finset.mem_insert, Finset.mem_Icc]; omega

variable (B) in
/-- The natural inclusion `𝟙 ⟶ Σ`. -/
def inc₀ : (𝟙 B.czPos : B.czPos ⟶ B.czPos).F ⟶ (sigma B).F where
  app X := ObjectProperty.homMk (d₀ X)
  naturality X Y f := ObjectProperty.hom_ext _ <| hom_ext fun w v ↦ by
    change (f.hom ≫ d₀ Y).1 w v = (d₀ X ≫ (sigmaHom f).hom).1 w v
    rw [d₀, d₀, comp_diag_apply, diag_comp_apply, sigmaHom_apply, sigmaMat,
      ι_comp_sum X le_rfl _ (fun h ↦ Finset.mem_Icc.mpr ⟨h, le_rfl⟩)
        (fun u ↦ f.hom.1 (u + (w - v)) u ≫ ι Y w (u + (w - v)))]
    exact comp_congr_index (fun a ↦ f.hom.1 a v) (ι Y w) (by ring)

variable (B) in
/-- The natural inclusion `Σ ≫ S ⟶ Σ`. -/
def inc₁ : (sigma B ≫ posShift B).F ⟶ (sigma B).F where
  app X := ObjectProperty.homMk (d₁ X)
  naturality X Y f := ObjectProperty.hom_ext _ <| hom_ext fun w v ↦ by
    change ((shift B).F.map (sigmaHom f).hom ≫ d₁ Y).1 w v = (d₁ X ≫ (sigmaHom f).hom).1 w v
    erw [d₁, d₁, comp_diag_apply, diag_comp_apply, sigmaHom_apply]
    change sigmaMat f (w - 1) (v - 1) ≫ J Y w = J X v ≫ sigmaMat f w v
    have lhs : sigmaMat f (w - 1) (v - 1) ≫ J Y w = ∑ u ∈ Finset.Icc (start X) (v - 1),
        π X (v - 1) u ≫ f.hom.1 (u + (w - v)) u ≫ ι Y w (u + (w - v)) := by
      rw [sigmaMat, sum_comp]
      refine Finset.sum_congr rfl fun u hu ↦ ?_
      simp only [Finset.mem_Icc] at hu
      rw [assoc, assoc, J, ι_comp_sum Y (by omega) _
        (fun h ↦ Finset.mem_Icc.mpr ⟨h, by omega⟩) (fun u' ↦ ι Y w u'),
        comp_congr_index (fun a ↦ f.hom.1 a u) (ι Y w)
          (show u + (w - 1 - (v - 1)) = u + (w - v) by ring)]
    have rhs : J X v ≫ sigmaMat f w v = ∑ u ∈ Finset.Icc (start X) (v - 1),
        π X (v - 1) u ≫ f.hom.1 (u + (w - v)) u ≫ ι Y w (u + (w - v)) := by
      rw [J, sum_comp]
      refine Finset.sum_congr rfl fun u hu ↦ ?_
      simp only [Finset.mem_Icc] at hu
      rw [assoc, sigmaMat, ι_comp_sum X (by omega) _
        (fun h ↦ Finset.mem_Icc.mpr ⟨h, by omega⟩)
        (fun u' ↦ f.hom.1 (u' + (w - v)) u' ≫ ι Y w (u' + (w - v)))]
    rw [lhs, rhs]

lemma inc₀_star_self (X : B.czPos) :
    (inc₀ B).app X ≫ B.czPos.inv.star ((inc₀ B).app X) = 𝟙 _ :=
  ObjectProperty.hom_ext _ <| by
    change d₀ X ≫ involution.star (d₀ X) = 𝟙 X.obj
    rw [d₀, star_diag, diag_comp_diag, ← diag_id]
    exact diag_ext fun v ↦ ι_π_self X le_rfl

lemma inc₁_star_self (X : B.czPos) :
    (inc₁ B).app X ≫ B.czPos.inv.star ((inc₁ B).app X) = 𝟙 _ :=
  ObjectProperty.hom_ext _ <| by
    change d₁ X ≫ involution.star (d₁ X) = 𝟙 _
    erw [d₁, star_diag, diag_comp_diag, ← diag_id]
    exact diag_ext fun v ↦ J_star_J X v

lemma inc₀_star_inc₁ (X : B.czPos) :
    (inc₀ B).app X ≫ B.czPos.inv.star ((inc₁ B).app X) = 0 :=
  ObjectProperty.hom_ext _ <| by
    change d₀ X ≫ involution.star (d₁ X) = 0
    erw [d₀, d₁, star_diag, diag_comp_diag, ← diag_zero]
    exact diag_ext fun v ↦ ι_star_J X v

lemma inc₁_star_inc₀ (X : B.czPos) :
    (inc₁ B).app X ≫ B.czPos.inv.star ((inc₀ B).app X) = 0 :=
  ObjectProperty.hom_ext _ <| by
    change d₁ X ≫ involution.star (d₀ X) = 0
    erw [d₀, d₁, star_diag, diag_comp_diag, ← diag_zero]
    exact diag_ext fun v ↦ J_π X v

lemma total_inc (X : B.czPos) :
    B.czPos.inv.star ((inc₁ B).app X) ≫ (inc₁ B).app X +
      B.czPos.inv.star ((inc₀ B).app X) ≫ (inc₀ B).app X = 𝟙 _ :=
  ObjectProperty.hom_ext _ <| by
    change involution.star (d₁ X) ≫ d₁ X + involution.star (d₀ X) ≫ d₀ X = 𝟙 _
    erw [d₀, d₁, star_diag, star_diag, diag_comp_diag, diag_comp_diag, ← diag_add, ← diag_id]
    exact diag_ext fun v ↦ total_J X v

variable (B) in
/-- The summands of the swindle decomposition: `false ↦ 𝟙`, `true ↦ Σ ≫ S`. -/
def summand (b : Bool) : B.czPos ⟶ B.czPos := cond b (sigma B ≫ posShift B) (𝟙 B.czPos)

variable (B) in
/-- **`Σ ≅ 𝟙 ⊕ (Σ ≫ S)`** as a finite unitary sum: `ΣX = X ⊕ ⊕_{j ≥ 1} S^j X`. -/
def isFinSum : InvCat.IsFinSum (summand B) (sigma B) where
  inc b := match b with
    | false => inc₀ B
    | true => inc₁ B
  inc_star_self b X := by
    cases b
    · exact inc₀_star_self X
    · exact inc₁_star_self X
  inc_star_ne b b' h X := by
    cases b <;> cases b'
    · exact absurd rfl h
    · exact inc₀_star_inc₁ X
    · exact inc₁_star_inc₀ X
    · exact absurd rfl h
  total X := by
    rw [Fintype.sum_bool]
    exact total_inc X

end PosSwindle

end CZ

/-! ### Eilenberg swindles -/

/-- An **Eilenberg swindle** on an `InvCat` `A`: an endofunctor `sum` (`Σ`) which is the finite
unitary sum (`IsFinSum`) of two summands, unitarily isomorphic to `𝟙` and to `Σ ≫ S`, for an
endofunctor `shift` (`S`) unitarily isomorphic to `𝟙`.  Any theory satisfying H4 (functoriality,
`map_unitaryIso`, `map_finSum`) vanishes on `A` (`InvCat.Swindle.eq_zero_of_map`). -/
structure InvCat.Swindle (A : InvCat) where
  /-- `Σ = ⊕_{j ≥ 0} S^j`. -/
  sum : A ⟶ A
  /-- `S`. -/
  shift : A ⟶ A
  shiftIso : InvCat.UnitaryIso shift (𝟙 A)
  /-- The two summands of `Σ`. -/
  summand : Bool → (A ⟶ A)
  isFinSum : InvCat.IsFinSum summand sum
  summandIsoId : InvCat.UnitaryIso (summand false) (𝟙 A)
  summandIsoShift : InvCat.UnitaryIso (summand true) (sum ≫ shift)

namespace InvCat.Swindle

variable {A B : InvCat}

/-- **The swindle argument**: for any H4-type functor `m` on endofunctors of `A` (identity,
composition, unitary invariance, additivity on finite unitary sums), `m Σ = 𝟙 + m S ∘ m Σ =
𝟙 + m Σ`, so the target group is trivial. -/
theorem eq_zero_of_map (s : A.Swindle) {M : Type*} [AddCommGroup M] (m : (A ⟶ A) → (M →+ M))
    (m_id : m (𝟙 A) = AddMonoidHom.id M)
    (m_comp : ∀ Φ Ψ : A ⟶ A, m (Φ ≫ Ψ) = (m Ψ).comp (m Φ))
    (m_iso : ∀ {Φ Ψ : A ⟶ A}, InvCat.UnitaryIso Φ Ψ → m Φ = m Ψ)
    (m_sum : ∀ {Φ : Bool → (A ⟶ A)} {S : A ⟶ A}, InvCat.IsFinSum Φ S → m S = ∑ b, m (Φ b))
    (x : M) : x = 0 := by
  have h := m_sum s.isFinSum
  rw [Fintype.sum_bool, m_iso s.summandIsoShift, m_iso s.summandIsoId, m_comp,
    m_iso s.shiftIso, m_id] at h
  have hx := DFunLike.congr_fun h x
  simp only [AddMonoidHom.add_apply, AddMonoidHom.comp_apply, AddMonoidHom.id_apply] at hx
  simpa using hx

/-- `Σ ≫ S ≅ Σ`, by whiskering `S ≅ 𝟙` ("`shift ∘ Σ ≅ Σ`"). -/
def sumShiftIso (s : A.Swindle) : InvCat.UnitaryIso (s.sum ≫ s.shift) s.sum :=
  s.shiftIso.whiskerLeft s.sum

/-- **`Lconc A N = 0`** for every `N` if `A` admits a swindle. -/
theorem lconc_eq_zero (s : A.Swindle) {N : ℤ} (x : Lconc A N) : x = 0 :=
  s.eq_zero_of_map (fun Φ ↦ Lconc.map Φ) Lconc.map_id (fun Φ Ψ ↦ Lconc.map_comp Φ Ψ)
    (fun e ↦ Lconc.map_eq_of_unitaryIso e) (fun h ↦ Lconc.map_finSum h) x

/-- The ultimate lower L-groups of an `InvCat` with a swindle vanish. -/
theorem lowerL_eq_zero (s : A.Swindle) (𝕃 : LowerLTheory) {n : ℤ} (x : 𝕃.L A n) : x = 0 :=
  s.eq_zero_of_map (fun Φ ↦ 𝕃.map Φ n) (𝕃.map_id A n) (fun Φ Ψ ↦ 𝕃.map_comp Φ Ψ n)
    (fun e ↦ 𝕃.map_unitaryIso e n) (fun h ↦ 𝕃.map_finSum h n) x

/-- A swindle on `A` induces one on `C_ℤ(A)`, entrywise. -/
def cz (s : A.Swindle) : A.cz.Swindle where
  sum := CZ.map s.sum
  shift := CZ.map s.shift
  shiftIso := CZ.mapUnitaryIso s.shiftIso
  summand b := CZ.map (s.summand b)
  isFinSum := CZ.mapIsFinSum s.isFinSum
  summandIsoId := CZ.mapUnitaryIso s.summandIsoId
  summandIsoShift := CZ.mapUnitaryIso s.summandIsoShift

/-- A swindle on `A` induces one on every iterate `C_ℤ^{∘k}(A)`. -/
def czIter : ∀ k : ℕ, A.Swindle → (A.czIter k).Swindle
  | 0, s => s
  | k + 1, s => (czIter k s).cz

/-- `Lconc (C_ℤ^{∘k} A) N = 0` for all `k`, `N` if `A` admits a swindle; this is the vanishing
of every level of the colimit model `colim_k Lconc (C_ℤ^{∘k} A) (n + k)`. -/
theorem lconc_czIter_eq_zero (s : A.Swindle) (k : ℕ) {N : ℤ} (x : Lconc (A.czIter k) N) :
    x = 0 :=
  (s.czIter k).lconc_eq_zero x

/-- Swindles transport along unitary equivalences `Φ : B ⇄ A : Ψ`. -/
def transport (Φ : B ⟶ A) (Ψ : A ⟶ B) (e₁ : InvCat.UnitaryIso (Φ ≫ Ψ) (𝟙 B))
    (e₂ : InvCat.UnitaryIso (Ψ ≫ Φ) (𝟙 A)) (s : A.Swindle) : B.Swindle where
  sum := Φ ≫ s.sum ≫ Ψ
  shift := Φ ≫ s.shift ≫ Ψ
  shiftIso := ((s.shiftIso.whiskerRight Ψ).whiskerLeft Φ).trans e₁
  summand b := Φ ≫ s.summand b ≫ Ψ
  isFinSum := (s.isFinSum.whiskerRight Ψ).whiskerLeft Φ
  summandIsoId := ((s.summandIsoId.whiskerRight Ψ).whiskerLeft Φ).trans e₁
  summandIsoShift := ((s.summandIsoShift.whiskerRight Ψ).whiskerLeft Φ).trans
    (((e₂.symm.whiskerLeft s.sum).whiskerRight (s.shift ≫ Ψ)).whiskerLeft Φ)

end InvCat.Swindle

/-! ### The half-line swindles and the vanishing of `Lconc` -/

namespace CZ

variable (B : InvCat)

/-- **The Eilenberg swindle on the positive half-line** `C_{ℤ≥}(B)`:
`Σ = ⊕_{j ≥ 0} S^j ≅ 𝟙 ⊕ (Σ ≫ S)` and `S ≅ 𝟙`. -/
def posSwindle : B.czPos.Swindle where
  sum := PosSwindle.sigma B
  shift := posShift B
  shiftIso := posShiftIso B
  summand := PosSwindle.summand B
  isFinSum := PosSwindle.isFinSum B
  summandIsoId := .refl _
  summandIsoShift := .refl _

/-- **The Eilenberg swindle on the negative half-line** `C_{ℤ≤}(B)`, transported along the
reflection `v ↦ -v`. -/
def negSwindle : B.czNeg.Swindle :=
  (posSwindle B).transport (negToPos B) (posToNeg B) (negToPosToNegIso B) (posToNegToPosIso B)

end CZ

/-! ### The half-line Karoubi filtrations `C_{ℤ≥}(B) ⊂ C_ℤ(B)` and `C_{ℤ≤}(B) ⊂ C_ℤ(B)` -/

namespace CZ

variable {B : InvCat}

open ZeroObject

/-- The splitting `P = P ⊕ 0`. -/
@[simps]
def splitE (P : B) : Splitting P where
  E := P
  U := 0
  ιE := 𝟙 P
  πE := 𝟙 P
  ιU := 0
  πU := 0
  ιE_πE := id_comp _
  ιU_πU := (isZero_zero B).eq_of_src _ _
  ιE_πU := comp_zero
  ιU_πE := zero_comp
  total := by simp

/-- The splitting `P = 0 ⊕ P`. -/
@[simps]
def splitU (P : B) : Splitting P where
  E := 0
  U := P
  ιE := 0
  πE := 0
  ιU := 𝟙 P
  πU := 𝟙 P
  ιE_πE := (isZero_zero B).eq_of_src _ _
  ιU_πU := id_comp _
  ιE_πU := zero_comp
  ιU_πE := comp_zero
  total := by simp

lemma star_ite_ιE (P : B) (c : Prop) [Decidable c] :
    B.inv.star (if c then splitE P else splitU P).ιE = (if c then splitE P else splitU P).πE := by
  by_cases h : c
  · rw [ite_eq_left h]; exact B.inv.star_id _
  · rw [ite_eq_right h]; exact B.inv.star_zero

lemma star_ite_ιU (P : B) (c : Prop) [Decidable c] :
    B.inv.star (if c then splitE P else splitU P).ιU = (if c then splitE P else splitU P).πU := by
  by_cases h : c
  · rw [ite_eq_left h]; exact B.inv.star_zero
  · rw [ite_eq_right h]; exact B.inv.star_id _

/-- The **cut** of `X : C_ℤ(B)` along a set of positions `p`: `E = X|_p`, `U = X|_{¬p}`
(diagonal, self-dual). -/
def cut (X : B.cz) (p : ℤ → Prop) [DecidablePred p] : Splitting X :=
  diagSplitting fun v ↦ if p v then splitE (X.obj v) else splitU (X.obj v)

lemma isZero_cut_E (X : B.cz) (p : ℤ → Prop) [DecidablePred p] {v : ℤ} (h : ¬p v) :
    IsZero ((cut X p).E.obj v) := by
  change IsZero (if p v then splitE (X.obj v) else splitU (X.obj v)).E
  rw [ite_eq_right h]
  exact isZero_zero B

lemma cut_idem (X : B.cz) (p : ℤ → Prop) [DecidablePred p] :
    (cut X p).idem = diag fun v ↦ if p v then 𝟙 (X.obj v) else 0 := by
  rw [cut, diagSplitting_idem]
  exact diag_ext fun v ↦ by
    split_ifs <;> simp [Splitting.idem] <;> first | exact Category.comp_id _ | exact zero_comp

lemma star_cut_ιE (X : B.cz) (p : ℤ → Prop) [DecidablePred p] :
    B.cz.inv.star (cut X p).ιE = (cut X p).πE := by
  erw [cut, diagSplitting_ιE, diagSplitting_πE, star_diag]
  exact diag_ext fun v ↦ star_ite_ιE (X.obj v) (p v)

lemma star_cut_ιU (X : B.cz) (p : ℤ → Prop) [DecidablePred p] :
    B.cz.inv.star (cut X p).ιU = (cut X p).πU := by
  erw [cut, diagSplitting_ιU, diagSplitting_πU, star_diag]
  exact diag_ext fun v ↦ star_ite_ιU (X.obj v) (p v)

lemma idemLE_cut (X : B.cz) {p q : ℤ → Prop} [DecidablePred p] [DecidablePred q]
    (h : ∀ v, p v → q v) : IdemLE (cut X p).idem (cut X q).idem := by
  rw [cut_idem, cut_idem]
  refine idemLE_diag fun v ↦ ?_
  by_cases hp : p v
  · simp [hp, h v hp, IdemLE]
  · by_cases hq : q v <;> simp [hp, hq, IdemLE]

/-- A map into `X` vanishing outside the cut is absorbed by the cut idempotent. -/
lemma comp_cut_idem {W X : B.cz} (f : W ⟶ X) (p : ℤ → Prop) [DecidablePred p]
    (h : ∀ w v, ¬p w → f.1 w v = 0) : f ≫ (cut X p).idem = f := by
  rw [cut_idem]
  ext w v
  rw [comp_diag_apply]
  by_cases hw : p w
  · rw [ite_eq_left hw, comp_id]
  · rw [ite_eq_right hw, comp_zero, h w v hw]

/-- A map out of `X` vanishing outside the cut is absorbed by the cut idempotent. -/
lemma cut_idem_comp {X W : B.cz} (f : X ⟶ W) (p : ℤ → Prop) [DecidablePred p]
    (h : ∀ w v, ¬p v → f.1 w v = 0) : (cut X p).idem ≫ f = f := by
  rw [cut_idem]
  ext w v
  rw [diag_comp_apply]
  by_cases hv : p v
  · rw [ite_eq_left hv, id_comp]
  · rw [ite_eq_right hv, zero_comp, h w v hv]

/-- The Karoubi filtration of `C_ℤ(B)` by cut splittings along the sets `p c`, given the
factorization estimates. -/
def cutFiltration (U : ObjectProperty B.cz) [IsAdditiveSub U] (p : ℤ → ℤ → Prop)
    [∀ c, DecidablePred (p c)] (mem : ∀ X c, U (cut X (p c)).E)
    (directed : ∀ c₁ c₂, ∃ c, (∀ v, p c₁ v → p c v) ∧ ∀ v, p c₂ v → p c v)
    (factor_to : ∀ {W X : B.cz}, U W → ∀ f : W ⟶ X, ∃ c, ∀ w v, ¬p c w → f.1 w v = 0)
    (factor_from : ∀ {X W : B.cz}, U W → ∀ f : X ⟶ W, ∃ c, ∀ w v, ¬p c v → f.1 w v = 0) :
    KaroubiFiltration B.cz where
  U := U
  filt := HSFormal.KaroubiFiltration.ofFactor U (fun X ↦ Set.range fun c ↦ cut X (p c))
    (by rintro X _ ⟨c, rfl⟩; exact mem X c)
    (fun X ↦ ⟨_, 0, rfl⟩)
    (by
      rintro X _ ⟨c₁, rfl⟩ _ ⟨c₂, rfl⟩
      obtain ⟨c, h₁, h₂⟩ := directed c₁ c₂
      exact ⟨_, ⟨c, rfl⟩, idemLE_cut X h₁, idemLE_cut X h₂⟩)
    (fun {W X} hW f ↦ by
      obtain ⟨c, hc⟩ := factor_to hW f
      exact ⟨_, ⟨c, rfl⟩, f ≫ (cut X (p c)).πE, by
        rw [assoc, ← Splitting.idem, comp_cut_idem f _ hc]⟩)
    (fun {X W} hW f ↦ by
      obtain ⟨c, hc⟩ := factor_from hW f
      exact ⟨_, ⟨c, rfl⟩, (cut X (p c)).ιE ≫ f, by
        rw [← assoc, ← Splitting.idem, cut_idem_comp f _ hc]⟩)
  star_ιE := by rintro X _ ⟨c, rfl⟩; exact star_cut_ιE X _
  star_ιU := by rintro X _ ⟨c, rfl⟩; exact star_cut_ιU X _

variable (B) in
/-- **The positive half-line filtration** `C_{ℤ≥}(B) ⊂ C_ℤ(B)` ([CP95, 1.27]): splittings
`X = X|_{[c, ∞)} ⊕ X|_{(-∞, c)}`; a map of propagation `b` into or out of an object supported in
`[c, ∞)` factors through the cut at `c - b`.  Its `sub` is `B.czPos`; its quotient is the
category of germs at `-∞`. -/
def posFiltration : KaroubiFiltration B.cz :=
  cutFiltration (posHalf B) (fun c v ↦ c ≤ v)
    (fun X c ↦ ⟨c, fun v hv ↦ isZero_cut_E X _ (by omega)⟩)
    (fun c₁ c₂ ↦ ⟨min c₁ c₂, fun v h ↦ by omega, fun v h ↦ by omega⟩)
    (fun {W X} ⟨c, hc⟩ f ↦ by
      obtain ⟨b, hb⟩ := f.2
      refine ⟨c - b, fun w v hw ↦ ?_⟩
      by_cases h : (b : ℤ) < |w - v|
      · exact hb w v h
      · exact (hc v (by rw [not_lt, abs_le] at h; omega)).eq_of_src _ _)
    (fun {X W} ⟨c, hc⟩ f ↦ by
      obtain ⟨b, hb⟩ := f.2
      refine ⟨c - b, fun w v hv ↦ ?_⟩
      by_cases h : (b : ℤ) < |w - v|
      · exact hb w v h
      · exact (hc w (by rw [not_lt, abs_le] at h; omega)).eq_of_tgt _ _)

variable (B) in
/-- **The negative half-line filtration** `C_{ℤ≤}(B) ⊂ C_ℤ(B)`: splittings
`X = X|_{(-∞, c]} ⊕ X|_{(c, ∞)}`.  Its `sub` is `B.czNeg`. -/
def negFiltration : KaroubiFiltration B.cz :=
  cutFiltration (negHalf B) (fun c v ↦ v ≤ c)
    (fun X c ↦ ⟨c, fun v hv ↦ isZero_cut_E X _ (by omega)⟩)
    (fun c₁ c₂ ↦ ⟨max c₁ c₂, fun v h ↦ by omega, fun v h ↦ by omega⟩)
    (fun {W X} ⟨c, hc⟩ f ↦ by
      obtain ⟨b, hb⟩ := f.2
      refine ⟨c + b, fun w v hw ↦ ?_⟩
      by_cases h : (b : ℤ) < |w - v|
      · exact hb w v h
      · exact (hc v (by rw [not_lt, abs_le] at h; omega)).eq_of_src _ _)
    (fun {X W} ⟨c, hc⟩ f ↦ by
      obtain ⟨b, hb⟩ := f.2
      refine ⟨c + b, fun w v hv ↦ ?_⟩
      by_cases h : (b : ℤ) < |w - v|
      · exact hb w v h
      · exact (hc w (by rw [not_lt, abs_le] at h; omega)).eq_of_tgt _ _)

lemma posFiltration_U : (posFiltration B).U = posHalf B := rfl

lemma negFiltration_U : (negFiltration B).U = negHalf B := rfl

lemma posFiltration_sub : (posFiltration B).sub = B.czPos := rfl

lemma negFiltration_sub : (negFiltration B).sub = B.czNeg := rfl

/-- `C_ℤ(Φ)` is a map of positive half-line filtrations. -/
def posFiltrationHom {B' : InvCat} (Φ : B ⟶ B') :
    FiltrationHom (posFiltration B) (posFiltration B') :=
  ⟨map Φ, fun _ ⟨c, hc⟩ ↦ ⟨c, fun v hv ↦ Φ.F.map_isZero (hc v hv)⟩⟩

/-- `C_ℤ(Φ)` is a map of negative half-line filtrations. -/
def negFiltrationHom {B' : InvCat} (Φ : B ⟶ B') :
    FiltrationHom (negFiltration B) (negFiltration B') :=
  ⟨map Φ, fun _ ⟨c, hc⟩ ↦ ⟨c, fun v hv ↦ Φ.F.map_isZero (hc v hv)⟩⟩

end CZ

namespace Lconc

variable (B : InvCat) {N : ℤ}

/-- **`L^p_N(C_{ℤ≥}(B)) = 0`** for all `N` (Eilenberg swindle). -/
theorem czPos_eq_zero (x : Lconc B.czPos N) : x = 0 := (CZ.posSwindle B).lconc_eq_zero x

/-- **`L^p_N(C_{ℤ≤}(B)) = 0`** for all `N` (Eilenberg swindle). -/
theorem czNeg_eq_zero (x : Lconc B.czNeg N) : x = 0 := (CZ.negSwindle B).lconc_eq_zero x

instance : Subsingleton (Lconc B.czPos N) :=
  ⟨fun x y ↦ by rw [czPos_eq_zero B x, czPos_eq_zero B y]⟩

instance : Subsingleton (Lconc B.czNeg N) :=
  ⟨fun x y ↦ by rw [czNeg_eq_zero B x, czNeg_eq_zero B y]⟩

/-- Every level `Lconc (C_ℤ^{∘k}(C_{ℤ≥} B)) N` of the colimit model of `C_{ℤ≥}(B)` vanishes. -/
theorem czIter_czPos_eq_zero (k : ℕ) (x : Lconc (B.czPos.czIter k) N) : x = 0 :=
  (CZ.posSwindle B).lconc_czIter_eq_zero k x

/-- Every level `Lconc (C_ℤ^{∘k}(C_{ℤ≤} B)) N` of the colimit model of `C_{ℤ≤}(B)` vanishes. -/
theorem czIter_czNeg_eq_zero (k : ℕ) (x : Lconc (B.czNeg.czIter k) N) : x = 0 :=
  (CZ.negSwindle B).lconc_czIter_eq_zero k x

variable {B}

/-- A Poincaré complex over `C_ℤ(B)` all of whose chain objects are supported in half-lines
`[c, ∞)` has class zero in `Lconc (C_ℤ B) N`: it is the image of a complex over `C_{ℤ≥}(B)`. -/
theorem cls_eq_zero_of_posHalf (P : SymPoincare B.cz.inv N) (h : ∀ r, CZ.posHalf B (P.C.X r)) :
    cls P = 0 := by
  have e : cls P = map (B.cz.subIncl (CZ.posHalf B)) (cls (P.lift h)) := by
    rw [map_cls]; rfl
  rw [e, czPos_eq_zero B (cls (P.lift h)), map_zero]

/-- A Poincaré complex over `C_ℤ(B)` all of whose chain objects are supported in half-lines
`(-∞, c]` has class zero in `Lconc (C_ℤ B) N`. -/
theorem cls_eq_zero_of_negHalf (P : SymPoincare B.cz.inv N) (h : ∀ r, CZ.negHalf B (P.C.X r)) :
    cls P = 0 := by
  have e : cls P = map (B.cz.subIncl (CZ.negHalf B)) (cls (P.lift h)) := by
    rw [map_cls]; rfl
  rw [e, czNeg_eq_zero B (cls (P.lift h)), map_zero]

end Lconc

namespace LowerLTheory

variable (𝕃 : LowerLTheory) (B : InvCat) {n : ℤ}

/-- The ultimate lower L-groups of the positive half-line category vanish. -/
theorem L_czPos_eq_zero (x : 𝕃.L B.czPos n) : x = 0 := (CZ.posSwindle B).lowerL_eq_zero 𝕃 x

/-- The ultimate lower L-groups of the negative half-line category vanish. -/
theorem L_czNeg_eq_zero (x : 𝕃.L B.czNeg n) : x = 0 := (CZ.negSwindle B).lowerL_eq_zero 𝕃 x

/-- With H1, the projection `L_n(C_ℤ B) → L_n(C_ℤ B / C_{ℤ≥} B)` to the germs at `-∞` is
bijective (exactness at `L(C_ℤ B)` and at `L(C_ℤ B / C_{ℤ≥} B)`, and `L(C_{ℤ≥} B) = 0`). -/
theorem map_proj_posFiltration_bijective (n : ℤ) :
    Function.Bijective (𝕃.map (CZ.posFiltration B).proj n) := by
  refine ⟨(injective_iff_map_eq_zero _).mpr fun x hx ↦ ?_, fun z ↦ ?_⟩
  · obtain ⟨y, rfl⟩ := (𝕃.exact_A (CZ.posFiltration B) n x).mp hx
    erw [L_czPos_eq_zero 𝕃 B y, map_zero]
  · obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by ring⟩
    exact (𝕃.exact_Q (CZ.posFiltration B) m z).mp (L_czPos_eq_zero 𝕃 B _)

/-- With H1, the projection `L_n(C_ℤ B) → L_n(C_ℤ B / C_{ℤ≤} B)` to the germs at `+∞` is
bijective. -/
theorem map_proj_negFiltration_bijective (n : ℤ) :
    Function.Bijective (𝕃.map (CZ.negFiltration B).proj n) := by
  refine ⟨(injective_iff_map_eq_zero _).mpr fun x hx ↦ ?_, fun z ↦ ?_⟩
  · obtain ⟨y, rfl⟩ := (𝕃.exact_A (CZ.negFiltration B) n x).mp hx
    erw [L_czNeg_eq_zero 𝕃 B y, map_zero]
  · obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by ring⟩
    exact (𝕃.exact_Q (CZ.negFiltration B) m z).mp (L_czNeg_eq_zero 𝕃 B _)

end LowerLTheory

end

end HSFormal.LTheory

end

end _Consolidated_006

-- Source: HSFormal.LTheory.Model.Colim
section _Consolidated_007

@[expose] public section

/-!
# The colimit model `Lmodel` (lower L-theory model, module 6)

`blueprint/lower-L-construction.md` §3.1, §3.2 "H4/H3", §4 row 6.

**Definition.**  `Lmodel A n = colim_k Lconc (C_ℤ^{∘k} A) (n + k)`, the mathlib
`AddCommGroup.DirectLimit` over `ℕ` of the levels `Lconc (A.czIter k) (deg n k)` along the
composites `SeqColim.stepLE` (via `Nat.leRecOn`) of the transitions
`step A n k = Lconc.tensorLine (A.czIter k) (deg n k)`, `[P] ↦ [P ⊗ ℝ]`.

**Degrees.**  The level degree is `Lmodel.deg n k`, defined by recursion so that
`deg n 0 = n` and `deg n (k + 1) = deg n k + 1` hold by `rfl`; with `A.czIter (k + 1) =
(A.czIter k).cz` (also `rfl`) the transition is literally `Lconc.tensorLine` and `cls` is
literally the level-`0` inclusion, with no cast.  `deg_eq : deg n k = n + k`.  For levels
written with any other degree expression `N = n + k`, `Lconc.castDeg` and `Lmodel.ofDeg` give the
same classes (`ofDeg_tensorLine`, `exists_ofDeg`, `map_ofDeg`).

**Main results.**
* The H3/H4 fields of `LowerLTheory`, in the exact form of `Interface.lean`: `Lmodel.map`,
  `map_id`, `map_comp`, `map_unitaryIso` (levelwise `Lconc.map_eq_of_unitaryIso` with
  `CZ.mapIterUnitaryIso`), `map_finSum` (levelwise `Lconc.map_finSum` with
  `CZ.mapIterIsFinSum`), `Lmodel.cls`, `cls_map`.  Levelwise maps commute with the transitions
  by `Lconc.tensorLine_map`.
* Elements: `exists_of` (every element is `of k x`), `of_tensorLine` (`[P ⊗ ℝ] = [P]`),
  `of_transit`, `of_eq_zero_iff`, `of_eq_of_iff` (equality iff agreement at a common later
  level), `hom_ext`, and the universal property `lift`/`lift_of` from families compatible with
  `tensorLine`.
* `of_injective`, `of_surjective`, `cls_bijective`: bijective transitions give bijective `cls`
  (for `dec_bij`, module 22).
* `eq_zero_of_swindle` (H4 + `InvCat.Swindle.eq_zero_of_map`), hence `Lmodel (C_{ℤ≷} B) n = 0`
  (`czPos_eq_zero`, `czNeg_eq_zero`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory

noncomputable section

/-! ### Sequential direct limits of abelian groups -/

namespace SeqColim

variable {G : ℕ → Type*} [∀ k, AddCommGroup (G k)] (s : ∀ k, G k →+ G (k + 1))

/-- The composite `G i → G j` (`i ≤ j`) of the steps `s i, …, s (j - 1)`. -/
def stepLE (i j : ℕ) (h : i ≤ j) : G i →+ G j :=
  @Nat.leRecOn (fun j ↦ G i →+ G j) i j h (fun {k} g ↦ (s k).comp g) (AddMonoidHom.id (G i))

@[simp]
lemma stepLE_self (i : ℕ) (h : i ≤ i) : stepLE s i i h = AddMonoidHom.id (G i) :=
  Nat.leRecOn_self _

lemma stepLE_succ {i j : ℕ} (h : i ≤ j) (h' : i ≤ j + 1) :
    stepLE s i (j + 1) h' = (s j).comp (stepLE s i j h) :=
  Nat.leRecOn_succ h _

@[simp]
lemma stepLE_succ_self (i : ℕ) (h : i ≤ i + 1) : stepLE s i (i + 1) h = s i := by
  rw [stepLE_succ s le_rfl, stepLE_self]; rfl

lemma stepLE_comp {i j k : ℕ} (hij : i ≤ j) (hjk : j ≤ k) :
    (stepLE s j k hjk).comp (stepLE s i j hij) = stepLE s i k (hij.trans hjk) := by
  induction k, hjk using Nat.le_induction with
  | base => rw [stepLE_self]; rfl
  | succ k hjk ih =>
    rw [stepLE_succ s hjk, AddMonoidHom.comp_assoc, ih, ← stepLE_succ]

instance directedSystem : DirectedSystem G fun i j h ↦ stepLE s i j h where
  map_self i x := by rw [stepLE_self]; rfl
  map_map _ _ _ hij hjk x := DFunLike.congr_fun (stepLE_comp s hij hjk) x

/-- Levelwise maps commuting with the steps commute with their composites. -/
lemma comp_stepLE {G' : ℕ → Type*} [∀ k, AddCommGroup (G' k)]
    {s' : ∀ k, G' k →+ G' (k + 1)} (g : ∀ k, G k →+ G' k)
    (hg : ∀ k x, g (k + 1) (s k x) = s' k (g k x)) {i j : ℕ}
    (h : i ≤ j) : (g j).comp (stepLE s i j h) = (stepLE s' i j h).comp (g i) := by
  induction j, h using Nat.le_induction with
  | base => rw [stepLE_self, stepLE_self]; rfl
  | succ j hij ih =>
    rw [stepLE_succ s hij, stepLE_succ s' hij, AddMonoidHom.comp_assoc, ← ih,
      ← AddMonoidHom.comp_assoc, ← AddMonoidHom.comp_assoc]
    congr 1
    ext x
    exact hg j x

/-- A family of maps compatible with the steps is compatible with their composites. -/
lemma apply_stepLE {P : Type*} [AddCommMonoid P] (g : ∀ k, G k →+ P)
    (hg : ∀ k x, g (k + 1) (s k x) = g k x) {i j : ℕ} (h : i ≤ j) (x : G i) :
    g j (stepLE s i j h x) = g i x := by
  induction j, h using Nat.le_induction with
  | base => rw [stepLE_self]; rfl
  | succ j hij ih => rw [stepLE_succ s hij, AddMonoidHom.comp_apply, hg, ih]

lemma stepLE_injective {i : ℕ} (hs : ∀ k, i ≤ k → Function.Injective (s k)) {j : ℕ}
    (h : i ≤ j) : Function.Injective (stepLE s i j h) := by
  induction j, h using Nat.le_induction with
  | base => rw [stepLE_self]; exact Function.injective_id
  | succ j hij ih => rw [stepLE_succ s hij, AddMonoidHom.coe_comp]; exact (hs j hij).comp ih

lemma stepLE_surjective {i : ℕ} (hs : ∀ k, i ≤ k → Function.Surjective (s k)) {j : ℕ}
    (h : i ≤ j) : Function.Surjective (stepLE s i j h) := by
  induction j, h using Nat.le_induction with
  | base => rw [stepLE_self]; exact Function.surjective_id
  | succ j hij ih => rw [stepLE_succ s hij, AddMonoidHom.coe_comp]; exact (hs j hij).comp ih

end SeqColim

/-! ### Degree casts of `Lconc` -/

namespace Lconc

variable {A B : InvCat} {N M K : ℤ}

/-- `Lconc A N ≃+ Lconc A M` along an equality of degrees `N = M`. -/
def castDeg (h : N = M) : Lconc A N ≃+ Lconc A M :=
  h ▸ AddEquiv.refl _

@[simp]
lemma castDeg_rfl : castDeg (A := A) (rfl : N = N) = AddEquiv.refl _ := rfl

/-- A cast along `N = N` (any proof) is the identity, by `rfl`. -/
lemma castDeg_self (h : N = N) (x : Lconc A N) : castDeg h x = x := rfl

@[simp]
lemma castDeg_castDeg (h : N = M) (h' : M = K) (x : Lconc A N) :
    castDeg h' (castDeg h x) = castDeg (h.trans h') x := by
  subst h h'; rfl

@[simp]
lemma castDeg_symm (h : N = M) : (castDeg h).symm = castDeg (A := A) h.symm := by
  subst h; rfl

lemma castDeg_cls (h : N = M) (P : SymPoincare A.inv N) : castDeg h (cls P) = cls (h ▸ P) := by
  subst h; rfl

lemma map_castDeg (Φ : A ⟶ B) (h : N = M) (x : Lconc A N) :
    map Φ (castDeg h x) = castDeg h (map Φ x) := by
  subst h; rfl

lemma tensorLine_castDeg (h : N = M) (x : Lconc A N) :
    tensorLine A M (castDeg h x) = castDeg (congrArg (· + 1) h) (tensorLine A N x) := by
  subst h; rfl

end Lconc

/-! ### The model -/

namespace Lmodel

/-- The degree `n + k` of the `k`-th level, by recursion on `k`, so that `deg n 0 = n` and
`deg n (k + 1) = deg n k + 1` hold by `rfl` (`deg_eq`: `deg n k = n + k`). -/
@[implicit_reducible]
def deg (n : ℤ) : ℕ → ℤ
  | 0 => n
  | k + 1 => deg n k + 1

@[simp] lemma deg_zero (n : ℤ) : deg n 0 = n := rfl

@[simp] lemma deg_succ (n : ℤ) (k : ℕ) : deg n (k + 1) = deg n k + 1 := rfl

lemma deg_eq (n : ℤ) (k : ℕ) : deg n k = n + k := by
  induction k with
  | zero => simp
  | succ k ih => rw [deg_succ, ih]; push_cast; ring

lemma deg_add (n m : ℤ) (k : ℕ) : deg (n + m) k = deg n k + m := by
  rw [deg_eq, deg_eq]; ring

lemma deg_nonneg {n : ℤ} (hn : 0 ≤ n) (k : ℕ) : 0 ≤ deg n k := by
  rw [deg_eq]; omega

variable (A : InvCat) (n : ℤ)

/-- The transition `[P] ↦ [P ⊗ ℝ]` from level `k` to level `k + 1`. -/
def step (k : ℕ) : Lconc (A.czIter k) (deg n k) →+ Lconc (A.czIter (k + 1)) (deg n (k + 1)) :=
  Lconc.tensorLine (A.czIter k) (deg n k)

end Lmodel

/-- **The colimit model** `L A n = colim_k Lconc (C_ℤ^{∘k} A) (n + k)` along `− ⊗ ℝ`
(blueprint §3.1). -/
def Lmodel (A : InvCat) (n : ℤ) : Type :=
  AddCommGroup.DirectLimit (fun k ↦ Lconc (A.czIter k) (Lmodel.deg n k))
    (SeqColim.stepLE (Lmodel.step A n))

namespace Lmodel

instance (A : InvCat) (n : ℤ) : AddCommGroup (Lmodel A n) :=
  AddCommGroup.DirectLimit.addCommGroup _ _

variable (A : InvCat) (n : ℤ)

/-- The inclusion of the `k`-th level. -/
def of (k : ℕ) : Lconc (A.czIter k) (deg n k) →+ Lmodel A n :=
  AddCommGroup.DirectLimit.of (fun k ↦ Lconc (A.czIter k) (deg n k))
    (SeqColim.stepLE (step A n)) k

/-- The composite transition from level `i` to level `j ≥ i`. -/
def transit {i j : ℕ} (h : i ≤ j) :
    Lconc (A.czIter i) (deg n i) →+ Lconc (A.czIter j) (deg n j) :=
  SeqColim.stepLE (step A n) i j h

/-- **H3** The decoration map `cls : Lconc A N → Lmodel A N`, the inclusion of level `0`. -/
def cls (N : ℤ) : Lconc A N →+ Lmodel A N := of A N 0

variable {A n}

/-! #### Transitions -/

@[simp]
lemma transit_self (k : ℕ) (h : k ≤ k) : transit A n h = AddMonoidHom.id _ :=
  SeqColim.stepLE_self (step A n) k h

@[simp]
lemma transit_succ_self (k : ℕ) (h : k ≤ k + 1) :
    transit A n h = Lconc.tensorLine (A.czIter k) (deg n k) :=
  SeqColim.stepLE_succ_self (step A n) k h

lemma transit_succ {i j : ℕ} (h : i ≤ j) (h' : i ≤ j + 1) (x : Lconc (A.czIter i) (deg n i)) :
    transit A n h' x = Lconc.tensorLine (A.czIter j) (deg n j) (transit A n h x) :=
  DFunLike.congr_fun (SeqColim.stepLE_succ (step A n) h h') x

lemma transit_transit {i j k : ℕ} (hij : i ≤ j) (hjk : j ≤ k)
    (x : Lconc (A.czIter i) (deg n i)) :
    transit A n hjk (transit A n hij x) = transit A n (hij.trans hjk) x :=
  DFunLike.congr_fun (SeqColim.stepLE_comp (step A n) hij hjk) x

/-! #### Elements -/

@[simp]
lemma of_transit {i j : ℕ} (h : i ≤ j) (x : Lconc (A.czIter i) (deg n i)) :
    of A n j (transit A n h x) = of A n i x :=
  AddCommGroup.DirectLimit.of_f (G := fun k ↦ Lconc (A.czIter k) (deg n k)) h x

/-- **Compatibility with the transitions**: `[P ⊗ ℝ] = [P]` in the colimit. -/
@[simp]
lemma of_tensorLine (k : ℕ) (x : Lconc (A.czIter k) (deg n k)) :
    of A n (k + 1) (Lconc.tensorLine (A.czIter k) (deg n k) x) = of A n k x := by
  have h := of_transit (A := A) (n := n) (Nat.le_succ k) x
  rw [transit_succ_self] at h
  exact h

/-- Every element of the colimit comes from some level. -/
theorem exists_of (z : Lmodel A n) : ∃ k x, of A n k x = z :=
  AddCommGroup.DirectLimit.induction_on (G := fun k ↦ Lconc (A.czIter k) (deg n k))
    (C := fun z ↦ ∃ k x, of A n k x = z) z fun k x ↦ ⟨k, x, rfl⟩

/-- Two elements of the colimit given at the same level `k` lie in a common level `≥ k`. -/
theorem exists_of₂ (z w : Lmodel A n) : ∃ k x y, of A n k x = z ∧ of A n k y = w := by
  obtain ⟨i, x, rfl⟩ := exists_of z
  obtain ⟨j, y, rfl⟩ := exists_of w
  exact ⟨max i j, transit A n (le_max_left i j) x, transit A n (le_max_right i j) y,
    of_transit _ _, of_transit _ _⟩

/-- An element of a level vanishes in the colimit iff it vanishes at some later level. -/
theorem of_eq_zero_iff {k : ℕ} (x : Lconc (A.czIter k) (deg n k)) :
    of A n k x = 0 ↔ ∃ l, ∃ h : k ≤ l, transit A n h x = 0 := by
  refine ⟨fun hx ↦ AddCommGroup.DirectLimit.of.zero_exact
    (G := fun k ↦ Lconc (A.czIter k) (deg n k)) (f := SeqColim.stepLE (step A n)) k x hx, ?_⟩
  rintro ⟨l, h, hx⟩
  rw [← of_transit h, hx, map_zero]

/-- Two elements of levels `i`, `j` agree in the colimit iff they agree at a common later
level. -/
theorem of_eq_of_iff {i j : ℕ} (x : Lconc (A.czIter i) (deg n i))
    (y : Lconc (A.czIter j) (deg n j)) :
    of A n i x = of A n j y ↔
      ∃ l, ∃ (hi : i ≤ l) (hj : j ≤ l), transit A n hi x = transit A n hj y := by
  constructor
  · intro hxy
    have h0 : of A n (max i j) (transit A n (le_max_left i j) x -
        transit A n (le_max_right i j) y) = 0 := by
      rw [map_sub, of_transit, of_transit, hxy, sub_self]
    obtain ⟨l, hl, h⟩ := (of_eq_zero_iff _).mp h0
    refine ⟨l, (le_max_left i j).trans hl, (le_max_right i j).trans hl, ?_⟩
    rwa [map_sub, transit_transit, transit_transit, sub_eq_zero] at h
  · rintro ⟨l, hi, hj, h⟩
    rw [← of_transit hi, h, of_transit]

/-- Equality at a common level `k`. -/
theorem of_eq_of_iff_same {k : ℕ} (x y : Lconc (A.czIter k) (deg n k)) :
    of A n k x = of A n k y ↔ ∃ l, ∃ h : k ≤ l, transit A n h x = transit A n h y := by
  rw [of_eq_of_iff]
  exact ⟨fun ⟨l, hi, _, h⟩ ↦ ⟨l, hi, h⟩, fun ⟨l, h, h'⟩ ↦ ⟨l, h, h, h'⟩⟩

/-- Homomorphisms out of the colimit agree if they agree on every level. -/
theorem hom_ext {P : Type*} [AddCommMonoid P] {g₁ g₂ : Lmodel A n →+ P}
    (h : ∀ k x, g₁ (of A n k x) = g₂ (of A n k x)) : g₁ = g₂ :=
  AddCommGroup.DirectLimit.hom_ext (G := fun k ↦ Lconc (A.czIter k) (deg n k))
    (f := SeqColim.stepLE (step A n)) P fun k ↦ AddMonoidHom.ext (h k)

/-! #### The universal property -/

variable (A n) in
/-- **Universal property**: a family of homomorphisms out of the levels which is compatible
with `− ⊗ ℝ` descends to the colimit. -/
def lift {P : Type*} [AddCommMonoid P] (g : ∀ k, Lconc (A.czIter k) (deg n k) →+ P)
    (hg : ∀ k x, g (k + 1) (Lconc.tensorLine (A.czIter k) (deg n k) x) = g k x) :
    Lmodel A n →+ P :=
  AddCommGroup.DirectLimit.lift (fun k ↦ Lconc (A.czIter k) (deg n k))
    (SeqColim.stepLE (step A n)) P g fun _ _ h x ↦ SeqColim.apply_stepLE _ g hg h x

@[simp]
lemma lift_of {P : Type*} [AddCommMonoid P] (g : ∀ k, Lconc (A.czIter k) (deg n k) →+ P)
    (hg : ∀ k x, g (k + 1) (Lconc.tensorLine (A.czIter k) (deg n k) x) = g k x) (k : ℕ)
    (x : Lconc (A.czIter k) (deg n k)) : lift A n g hg (of A n k x) = g k x :=
  AddCommGroup.DirectLimit.lift_of (G := fun k ↦ Lconc (A.czIter k) (deg n k)) P g _ k x

@[simp]
lemma lift_cls {P : Type*} [AddCommMonoid P] (g : ∀ k, Lconc (A.czIter k) (deg n k) →+ P)
    (hg : ∀ k x, g (k + 1) (Lconc.tensorLine (A.czIter k) (deg n k) x) = g k x)
    (x : Lconc A n) : lift A n g hg (cls A n x) = g 0 x :=
  lift_of g hg 0 x

/-! #### Functoriality (H4) -/

/-- `Lconc.map (mapIter k Φ)` commutes with the transitions (`Lconc.tensorLine_map`). -/
lemma map_mapIter_tensorLine {B : InvCat} (Φ : A ⟶ B) (k : ℕ)
    (x : Lconc (A.czIter k) (deg n k)) :
    Lconc.map (CZ.mapIter (k + 1) Φ) (Lconc.tensorLine (A.czIter k) (deg n k) x) =
      Lconc.tensorLine (B.czIter k) (deg n k) (Lconc.map (CZ.mapIter k Φ) x) :=
  (Lconc.tensorLine_map (CZ.mapIter k Φ) x).symm

/-- `Lconc.map (mapIter j Φ)` commutes with the composite transitions. -/
lemma map_mapIter_transit {B : InvCat} (Φ : A ⟶ B) {i j : ℕ} (h : i ≤ j)
    (x : Lconc (A.czIter i) (deg n i)) :
    Lconc.map (CZ.mapIter j Φ) (transit A n h x) =
      transit B n h (Lconc.map (CZ.mapIter i Φ) x) :=
  DFunLike.congr_fun (SeqColim.comp_stepLE (step A n) (s' := step B n)
    (fun k ↦ Lconc.map (CZ.mapIter k Φ)) (map_mapIter_tensorLine Φ) h) x

lemma map_compat {B : InvCat} (Φ : A ⟶ B) (i j : ℕ) (h : i ≤ j) :
    (Lconc.map (CZ.mapIter j Φ)).comp (SeqColim.stepLE (step A n) i j h) =
      (SeqColim.stepLE (step B n) i j h).comp (Lconc.map (CZ.mapIter i Φ)) :=
  SeqColim.comp_stepLE (step A n) (s' := step B n) (fun k ↦ Lconc.map (CZ.mapIter k Φ))
    (map_mapIter_tensorLine Φ) h

/-- **H4** Functoriality: levelwise `Lconc.map (C_ℤ^{∘k} Φ)`. -/
def map {A B : InvCat} (Φ : A ⟶ B) (n : ℤ) : Lmodel A n →+ Lmodel B n :=
  AddCommGroup.DirectLimit.map (G := fun k ↦ Lconc (A.czIter k) (deg n k))
    (G' := fun k ↦ Lconc (B.czIter k) (deg n k)) (f := SeqColim.stepLE (step A n))
    (f' := SeqColim.stepLE (step B n)) (fun k ↦ Lconc.map (CZ.mapIter k Φ)) (map_compat Φ)

@[simp]
lemma map_of {B : InvCat} (Φ : A ⟶ B) (k : ℕ) (x : Lconc (A.czIter k) (deg n k)) :
    map Φ n (of A n k x) = of B n k (Lconc.map (CZ.mapIter k Φ) x) :=
  AddCommGroup.DirectLimit.map_apply_of (G := fun k ↦ Lconc (A.czIter k) (deg n k))
    (G' := fun k ↦ Lconc (B.czIter k) (deg n k)) (fun k ↦ Lconc.map (CZ.mapIter k Φ))
    (map_compat Φ) x

variable (A n) in
/-- **H4** `map (𝟙 A) = id`. -/
theorem map_id : map (𝟙 A) n = AddMonoidHom.id (Lmodel A n) :=
  hom_ext fun k x ↦ by rw [map_of, CZ.mapIter_id, Lconc.map_id]; rfl

/-- **H4** `map (Φ ≫ Ψ) = map Ψ ∘ map Φ`. -/
theorem map_comp {B C : InvCat} (Φ : A ⟶ B) (Ψ : B ⟶ C) (n : ℤ) :
    map (Φ ≫ Ψ) n = (map Ψ n).comp (map Φ n) :=
  hom_ext fun k x ↦ by
    rw [AddMonoidHom.comp_apply, map_of, map_of, map_of, CZ.mapIter_comp, Lconc.map_comp]; rfl

/-- **H4** Unitarily isomorphic functors induce the same map (levelwise
`Lconc.map_eq_of_unitaryIso`). -/
theorem map_unitaryIso {B : InvCat} {Φ Ψ : A ⟶ B} (e : InvCat.UnitaryIso Φ Ψ) (n : ℤ) :
    map Φ n = map Ψ n :=
  hom_ext fun k x ↦ by
    rw [map_of, map_of, Lconc.map_eq_of_unitaryIso (CZ.mapIterUnitaryIso k e)]

/-- **H4** Additivity along finite unitary sums (levelwise `Lconc.map_finSum`). -/
theorem map_finSum {B : InvCat} {ι : Type*} [Fintype ι] {Φ : ι → (A ⟶ B)} {S : A ⟶ B}
    (h : InvCat.IsFinSum Φ S) (n : ℤ) : map S n = ∑ i, map (Φ i) n :=
  hom_ext fun k x ↦ by
    rw [map_of, Lconc.map_finSum (CZ.mapIterIsFinSum k h), AddMonoidHom.finsetSum_apply,
      AddMonoidHom.finsetSum_apply, map_sum]
    exact Finset.sum_congr rfl fun i _ ↦ (map_of (Φ i) k x).symm

/-- **H3** Naturality of `cls`. -/
theorem cls_map {B : InvCat} (Φ : A ⟶ B) (N : ℤ) (x : Lconc A N) :
    cls B N (Lconc.map Φ x) = map Φ N (cls A N x) :=
  (map_of Φ 0 x).symm

lemma cls_eq_of (x : Lconc A n) : cls A n x = of A n 0 x := rfl

/-! #### Levels in the form `Lconc (C_ℤ^{∘k} A) N` with `N = n + k` -/

variable (A n) in
/-- The class in `Lmodel A n` of an element of `Lconc (C_ℤ^{∘k} A) N` for any degree
`N = n + k` (a cast of `of A n k`). -/
def ofDeg (k : ℕ) {N : ℤ} (h : N = n + k) : Lconc (A.czIter k) N →+ Lmodel A n :=
  (of A n k).comp (Lconc.castDeg (h.trans (deg_eq n k).symm)).toAddMonoidHom

lemma ofDeg_apply (k : ℕ) {N : ℤ} (h : N = n + k) (x : Lconc (A.czIter k) N) :
    ofDeg A n k h x = of A n k (Lconc.castDeg (h.trans (deg_eq n k).symm) x) := rfl

lemma of_eq_ofDeg (k : ℕ) (x : Lconc (A.czIter k) (deg n k)) :
    of A n k x = ofDeg A n k (deg_eq n k) x := rfl

lemma of_eq_ofDeg_castDeg (k : ℕ) (x : Lconc (A.czIter k) (deg n k)) :
    of A n k x = ofDeg A n k rfl (Lconc.castDeg (deg_eq n k) x) := by
  rw [ofDeg_apply, Lconc.castDeg_castDeg]; rfl

lemma ofDeg_zero {N : ℤ} (h : N = n + ((0 : ℕ) : ℤ)) (x : Lconc A N) :
    ofDeg A n 0 h x = cls A n (Lconc.castDeg (by simpa using h) x) := rfl

/-- Compatibility with the transitions, in any degree form. -/
lemma ofDeg_tensorLine (k : ℕ) {N : ℤ} (h : N = n + k) (h' : N + 1 = n + ((k + 1 : ℕ) : ℤ))
    (x : Lconc (A.czIter k) N) :
    ofDeg A n (k + 1) h' (Lconc.tensorLine (A.czIter k) N x) = ofDeg A n k h x := by
  obtain rfl : N = deg n k := h.trans (deg_eq n k).symm
  exact of_tensorLine k x

/-- Every element of `Lmodel A n` is `ofDeg k x` for some `x : Lconc (C_ℤ^{∘k} A) (n + k)`. -/
theorem exists_ofDeg (z : Lmodel A n) :
    ∃ (k : ℕ) (x : Lconc (A.czIter k) (n + k)), ofDeg A n k rfl x = z := by
  obtain ⟨k, x, rfl⟩ := exists_of z
  exact ⟨k, Lconc.castDeg (deg_eq n k) x, (of_eq_ofDeg_castDeg k x).symm⟩

@[simp]
lemma ofDeg_castDeg (k : ℕ) {N M : ℤ} (h : M = n + k) (h' : N = M) (x : Lconc (A.czIter k) N) :
    ofDeg A n k h (Lconc.castDeg h' x) = ofDeg A n k (h'.trans h) x := by
  rw [ofDeg_apply, ofDeg_apply, Lconc.castDeg_castDeg]

lemma map_ofDeg {B : InvCat} (Φ : A ⟶ B) (k : ℕ) {N : ℤ} (h : N = n + k)
    (x : Lconc (A.czIter k) N) :
    map Φ n (ofDeg A n k h x) = ofDeg B n k h (Lconc.map (CZ.mapIter k Φ) x) := by
  rw [ofDeg_apply, ofDeg_apply, map_of, Lconc.map_castDeg]

/-! #### Bijectivity criteria (for `dec_bij`, module 22) -/

/-- If the transitions out of the levels `≥ i` are injective, then so is `of A n i`. -/
theorem of_injective (i : ℕ)
    (h : ∀ k, i ≤ k → Function.Injective (Lconc.tensorLine (A.czIter k) (deg n k))) :
    Function.Injective (of A n i) := by
  rw [injective_iff_map_eq_zero]
  intro x hx
  obtain ⟨l, hl, hx⟩ := (of_eq_zero_iff x).mp hx
  exact SeqColim.stepLE_injective (step A n) h hl (hx.trans (map_zero _).symm)

/-- If the transitions out of the levels `≥ i` are surjective, then so is `of A n i`. -/
theorem of_surjective (i : ℕ)
    (h : ∀ k, i ≤ k → Function.Surjective (Lconc.tensorLine (A.czIter k) (deg n k))) :
    Function.Surjective (of A n i) := by
  intro z
  obtain ⟨k, y, rfl⟩ := exists_of z
  rcases le_total k i with hki | hik
  · exact ⟨transit A n hki y, of_transit hki y⟩
  · obtain ⟨x, rfl⟩ := SeqColim.stepLE_surjective (step A n) h hik y
    exact ⟨x, (of_transit hik x).symm⟩

/-- If all transitions are bijective, then `cls : Lconc A n → Lmodel A n` is bijective. -/
theorem cls_bijective
    (h : ∀ k, Function.Bijective (Lconc.tensorLine (A.czIter k) (deg n k))) :
    Function.Bijective (cls A n) :=
  ⟨of_injective 0 fun k _ ↦ (h k).1, of_surjective 0 fun k _ ↦ (h k).2⟩

/-- `cls : Lconc A n → Lmodel A n` is bijective for `n ≥ 0` if every transition
`Lconc (C_ℤ^{∘k} A) N → Lconc (C_ℤ^{∘k+1} A) (N + 1)` with `N ≥ 0` is bijective. -/
theorem cls_bijective_of_nonneg (hn : 0 ≤ n)
    (h : ∀ (k : ℕ) (N : ℤ), 0 ≤ N → Function.Bijective (Lconc.tensorLine (A.czIter k) N)) :
    Function.Bijective (cls A n) :=
  cls_bijective fun k ↦ h k _ (deg_nonneg hn k)

/-! #### Swindles -/

/-- **`Lmodel A n = 0`** if `A` carries an Eilenberg swindle (from H4 alone, via
`InvCat.Swindle.eq_zero_of_map`). -/
theorem eq_zero_of_swindle (s : A.Swindle) (x : Lmodel A n) : x = 0 :=
  s.eq_zero_of_map (fun Φ ↦ map Φ n) (map_id A n) (fun Φ Ψ ↦ map_comp Φ Ψ n)
    (fun e ↦ map_unitaryIso e n) (fun h ↦ map_finSum h n) x

/-- `Lmodel (C_{ℤ≥} B) n = 0`. -/
theorem czPos_eq_zero (B : InvCat) (x : Lmodel B.czPos n) : x = 0 :=
  eq_zero_of_swindle (CZ.posSwindle B) x

/-- `Lmodel (C_{ℤ≤} B) n = 0`. -/
theorem czNeg_eq_zero (B : InvCat) (x : Lmodel B.czNeg n) : x = 0 :=
  eq_zero_of_swindle (CZ.negSwindle B) x

instance (B : InvCat) (n : ℤ) : Subsingleton (Lmodel B.czPos n) :=
  ⟨fun x y ↦ by rw [czPos_eq_zero B x, czPos_eq_zero B y]⟩

instance (B : InvCat) (n : ℤ) : Subsingleton (Lmodel B.czNeg n) :=
  ⟨fun x y ↦ by rw [czNeg_eq_zero B x, czNeg_eq_zero B y]⟩

end Lmodel

end

end HSFormal.LTheory

end

end _Consolidated_007

-- Source: HSFormal.LTheory.Model.CutWindow
section _Consolidated_008

@[expose] public section

/-!
# Bounded objects of `C_ℤ(B)` and the window equivalence `C_ℤ^{bdd}(B) ≃ B`

Lower L-theory model, module 22 (`DecBij`), part 1 (`blueprint/lower-L-construction.md` §3.2
"H5 from NegK").  This file is independent of `LineComplex`/`Triads`.

* `CZ.bdd B`: the objects of `C_ℤ(B)` supported in a finite window (`posHalf ∧ negHalf`).  They
  form a replete additive subcategory closed under retracts; `InvCat.czBdd B` is the full
  sub-`InvCat`.  `CZ.bddFiltration B` is the Karoubi filtration of `C_ℤ(B)` by bounded objects
  (splittings: the self-dual window cuts `X = X|_{[-c, c]} ⊕ X|_{ℤ ∖ [-c, c]}`; a map of
  propagation `b` into or out of an object supported in `[a, c]` factors through the cut at
  `[a - b, c + b]`).  Its `sub` is `czBdd` by `rfl`; its quotient is the category of germs at
  both ends.  Bounded objects lie in both half-lines (`bddToPos`, `bddToNeg`).
* **The window equivalence.**  `CZ.Window.sumF : B.czBdd ⟶ B` sums the entries of a bounded
  object over its chosen support window with the iterated unitary biproducts `CZ.Tower`:
  `(ΣX) = ⊕_{lo X ≤ u ≤ hi X} X_u`, `(Σf) = ∑_{v, w} π_v f_{w v} ι_w`.  `CZ.Window.ofBase :
  B ⟶ B.czBdd` puts an object at position `0` (the `E`-part of the cut of the constant object
  at `{0}`).  Both are strict `InvFunctor`s, and there are unitary natural isomorphisms
  `ofBase ≫ sumF ≅ 𝟙` (`ofBaseSumIso`) and `sumF ≫ ofBase ≅ 𝟙` (`sumOfBaseIso`): the
  components are `X_u → ΣX` (resp. `ΣX → X_u`) assembled into a matrix supported in row `0`.
* `Lconc.czBddEquiv : Lconc B.czBdd N ≃+ Lconc B N` (H4 for `Lconc`, via
  `Lconc.map_eq_of_unitaryIso`).  `CZ.atZero : B ⟶ B.cz` is the inclusion at position `0`.

This realizes "the bounded-window category `≃ B` by summing entries" of the blueprint; a
Kar complex over `C_ℤ(B)` all of whose chain objects are bounded is a Kar complex over `B` up
to unitary isomorphism.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HSFormal.Compression

noncomputable section

attribute [local implicit_reducible] CZ.cut CZ.diagSplitting

namespace CZ

variable {B : InvCat}

/-! ### Bounded objects -/

variable (B) in
/-- The objects of `C_ℤ(B)` supported in a finite window. -/
def bdd : ObjectProperty B.cz := fun X ↦ posHalf B X ∧ negHalf B X

lemma bdd_iff {X : B.cz} : bdd B X ↔ ∃ a c : ℤ, ∀ v, v < a ∨ c < v → IsZero (X.obj v) := by
  constructor
  · rintro ⟨⟨a, ha⟩, ⟨c, hc⟩⟩
    exact ⟨a, c, fun v hv ↦ hv.elim (ha v) (hc v)⟩
  · rintro ⟨a, c, h⟩
    exact ⟨⟨a, fun v hv ↦ h v (Or.inl hv)⟩, ⟨c, fun v hv ↦ h v (Or.inr hv)⟩⟩

open ZeroObject in
instance : IsAdditiveSub (bdd B) where
  of_iso e h := ⟨(posHalf B).prop_of_iso e h.1, (negHalf B).prop_of_iso e h.2⟩
  exists_zero := ⟨zeroObj, isZero_of_forall fun _ ↦ isZero_zero _,
    ⟨0, fun _ _ ↦ isZero_zero _⟩, ⟨0, fun _ _ ↦ isZero_zero _⟩⟩
  biprod_mem b hb hX hY :=
    ⟨IsAdditiveSub.biprod_mem b hb hX.1 hY.1, IsAdditiveSub.biprod_mem b hb hX.2 hY.2⟩

instance : (bdd B).IsStableUnderRetracts where
  of_retract r h := ⟨posHalf_of_comp_eq_id r.i r.r r.retract h.1,
    negHalf_of_comp_eq_id r.i r.r r.retract h.2⟩

/-- A morphism whose matrix vanishes outside the target rows `[lo, hi]` factors through a bounded
object (the `E`-part of the cut of its target at `[lo, hi]`). -/
lemma factorsThrough_bdd_of_rows {X Y : B.cz} (f : X ⟶ Y) (lo hi : ℤ)
    (h : ∀ w v, w < lo ∨ hi < w → f.1 w v = 0) : FactorsThrough (bdd B) f :=
  ⟨(cut Y (fun v ↦ lo ≤ v ∧ v ≤ hi)).E,
    bdd_iff.2 ⟨lo, hi, fun v hv ↦ isZero_cut_E Y _ (by omega)⟩,
    f ≫ (cut Y (fun v ↦ lo ≤ v ∧ v ≤ hi)).πE, (cut Y (fun v ↦ lo ≤ v ∧ v ≤ hi)).ιE, by
      rw [assoc, ← Splitting.idem, comp_cut_idem f _ fun w v hw ↦ h w v (by omega)]⟩

/-- A morphism whose matrix vanishes outside the source columns `[lo, hi]` factors through a
bounded object. -/
lemma factorsThrough_bdd_of_cols {X Y : B.cz} (f : X ⟶ Y) (lo hi : ℤ)
    (h : ∀ w v, v < lo ∨ hi < v → f.1 w v = 0) : FactorsThrough (bdd B) f :=
  ⟨(cut X (fun v ↦ lo ≤ v ∧ v ≤ hi)).E,
    bdd_iff.2 ⟨lo, hi, fun v hv ↦ isZero_cut_E X _ (by omega)⟩,
    (cut X (fun v ↦ lo ≤ v ∧ v ≤ hi)).πE, (cut X (fun v ↦ lo ≤ v ∧ v ≤ hi)).ιE ≫ f, by
      rw [← assoc, ← Splitting.idem, cut_idem_comp f _ fun w v hv ↦ h w v (by omega)]⟩

variable (B) in
/-- **The bounded Karoubi filtration** `C_ℤ^{bdd}(B) ⊂ C_ℤ(B)` ([CP95, 1.27]): splittings
`X = X|_{[-c, c]} ⊕ X|_{ℤ ∖ [-c, c]}`; a map of propagation `b` into or out of an object
supported in `[a, c]` factors through the window cut at `[a - b, c + b]`.  Its `sub` is
`B.czBdd`; its quotient is the category of germs at `±∞`. -/
def bddFiltration : KaroubiFiltration B.cz :=
  cutFiltration (bdd B) (fun c v ↦ -c ≤ v ∧ v ≤ c)
    (fun X c ↦ bdd_iff.2 ⟨-c, c, fun v hv ↦ isZero_cut_E X _ (by omega)⟩)
    (fun c₁ c₂ ↦ ⟨max c₁ c₂, fun v h ↦ by omega, fun v h ↦ by omega⟩)
    (fun {W X} hW f ↦ by
      obtain ⟨a, c, hc⟩ := bdd_iff.1 hW
      obtain ⟨b, hb⟩ := f.2
      refine ⟨max (b - a) (c + b), fun w v hw ↦ ?_⟩
      by_cases h : (b : ℤ) < |w - v|
      · exact hb w v h
      · exact (hc v (by rw [not_lt, abs_le] at h; omega)).eq_of_src _ _)
    (fun {X W} hW f ↦ by
      obtain ⟨a, c, hc⟩ := bdd_iff.1 hW
      obtain ⟨b, hb⟩ := f.2
      refine ⟨max (b - a) (c + b), fun w v hv ↦ ?_⟩
      by_cases h : (b : ℤ) < |w - v|
      · exact hb w v h
      · exact (hc w (by rw [not_lt, abs_le] at h; omega)).eq_of_tgt _ _)

lemma bddFiltration_U : (bddFiltration B).U = bdd B := rfl

end CZ

/-- `C_ℤ^{bdd}(B)`: the full sub-`InvCat` of bounded objects of `C_ℤ(B)`. -/
abbrev InvCat.czBdd (B : InvCat) : InvCat := B.cz.sub (CZ.bdd B)

namespace CZ

variable {B : InvCat}

lemma bddFiltration_sub : (bddFiltration B).sub = B.czBdd := rfl

variable (B) in
/-- Bounded objects are in the positive half-line category. -/
def bddToPos : B.czBdd ⟶ B.czPos :=
  InvCat.subHom (bdd B) (posHalf B) (𝟙 B.cz) fun _ h ↦ h.1

variable (B) in
/-- Bounded objects are in the negative half-line category. -/
def bddToNeg : B.czBdd ⟶ B.czNeg :=
  InvCat.subHom (bdd B) (negHalf B) (𝟙 B.cz) fun _ h ↦ h.2

/-! ### Entries of cuts -/

lemma cut_πE_eq_diag (X : B.cz) (p : ℤ → Prop) [DecidablePred p] :
    (cut X p).πE = diag fun v ↦ (if p v then splitE (X.obj v) else splitU (X.obj v)).πE := rfl

lemma cut_ιE_eq_diag (X : B.cz) (p : ℤ → Prop) [DecidablePred p] :
    (cut X p).ιE = diag fun v ↦ (if p v then splitE (X.obj v) else splitU (X.obj v)).ιE := rfl

lemma cut_πU_eq_diag (X : B.cz) (p : ℤ → Prop) [DecidablePred p] :
    (cut X p).πU = diag fun v ↦ (if p v then splitE (X.obj v) else splitU (X.obj v)).πU := rfl

lemma cut_ιU_eq_diag (X : B.cz) (p : ℤ → Prop) [DecidablePred p] :
    (cut X p).ιU = diag fun v ↦ (if p v then splitE (X.obj v) else splitU (X.obj v)).ιU := rfl

lemma star_cut_πE (X : B.cz) (p : ℤ → Prop) [DecidablePred p] :
    B.cz.inv.star (cut X p).πE = (cut X p).ιE := by
  rw [← star_cut_ιE, B.cz.inv.star_star]

lemma star_cut_idem (X : B.cz) (p : ℤ → Prop) [DecidablePred p] :
    B.cz.inv.star (cut X p).idem = (cut X p).idem := by
  rw [Splitting.idem, B.cz.inv.star_comp, star_cut_ιE, star_cut_πE]

/-! ### The window sum `C_ℤ^{bdd}(B) ⟶ B` -/

namespace Window

/-- The chosen lower end of the support of a bounded object. -/
def lo (X : B.czBdd) : ℤ := Classical.choose X.property.1

/-- The chosen upper end of the support of a bounded object. -/
def hi (X : B.czBdd) : ℤ := Classical.choose X.property.2

lemma isZero_of_lt (X : B.czBdd) {v : ℤ} (h : v < lo X) : IsZero (X.obj.obj v) :=
  Classical.choose_spec X.property.1 v h

lemma isZero_of_gt (X : B.czBdd) {v : ℤ} (h : hi X < v) : IsZero (X.obj.obj v) :=
  Classical.choose_spec X.property.2 v h

lemma isZero_of_not_mem (X : B.czBdd) {v : ℤ} (h : ¬ (lo X ≤ v ∧ v ≤ hi X)) :
    IsZero (X.obj.obj v) := by
  by_cases h' : v < lo X
  · exact isZero_of_lt X h'
  · exact isZero_of_gt X (by omega)

/-- The support window `[lo X, hi X]`. -/
def supp (X : B.czBdd) : Finset ℤ := Finset.Icc (lo X) (hi X)

lemma mem_supp {X : B.czBdd} {v : ℤ} : v ∈ supp X ↔ lo X ≤ v ∧ v ≤ hi X := Finset.mem_Icc

lemma isZero_of_not_mem_supp (X : B.czBdd) {v : ℤ} (h : v ∉ supp X) : IsZero (X.obj.obj v) :=
  isZero_of_not_mem X (mem_supp.not.mp h)

/-- The number of summands. -/
def len (X : B.czBdd) : ℕ := (hi X - lo X + 1).toNat

/-- `ΣX = ⊕_{lo X ≤ u ≤ hi X} X_u`, a chosen iterated unitary sum. -/
def pt (X : B.czBdd) : B := Tower.obj X.obj.obj (lo X) (len X)

/-- The inclusion `X_u → ΣX` (zero outside the window). -/
def ι (X : B.czBdd) (u : ℤ) : X.obj.obj u ⟶ pt X := Tower.inc X.obj.obj (lo X) (len X) u

/-- The projection `ΣX → X_u`, the dual of `ι`. -/
def π (X : B.czBdd) (u : ℤ) : pt X ⟶ X.obj.obj u := B.inv.star (ι X u)

lemma star_π (X : B.czBdd) (u : ℤ) : B.inv.star (π X u) = ι X u := B.inv.star_star _

lemma star_ι (X : B.czBdd) (u : ℤ) : B.inv.star (ι X u) = π X u := rfl

@[reassoc (attr := simp)]
lemma ι_π_self (X : B.czBdd) (u : ℤ) : ι X u ≫ π X u = 𝟙 _ := by
  by_cases h : lo X ≤ u ∧ u ≤ hi X
  · exact Tower.inc_star_self _ _ _ h.1 (by unfold len; omega)
  · exact (isZero_of_not_mem X h).eq_of_src _ _

@[reassoc]
lemma ι_π_ne (X : B.czBdd) {u u' : ℤ} (h : u ≠ u') : ι X u ≫ π X u' = 0 :=
  Tower.inc_star_ne _ _ _ h

lemma total (X : B.czBdd) (T : Finset ℤ) (hT : supp X ⊆ T) :
    ∑ u ∈ T, π X u ≫ ι X u = 𝟙 (pt X) := by
  have hsub : Finset.Ico (lo X) (lo X + len X) ⊆ T := fun u hu ↦ by
    simp only [Finset.mem_Ico] at hu
    exact hT (mem_supp.2 ⟨hu.1, by unfold len at hu; omega⟩)
  rw [← Finset.sum_subset hsub fun u _ hu ↦ ?_]
  · exact Tower.total _ _ _
  · simp only [Finset.mem_Ico, not_and_or, not_le, not_lt] at hu
    have h0 : ι X u = 0 := Tower.inc_eq_zero _ _ _ hu
    rw [h0, comp_zero]

/-- The absorption rule `ι_a ≫ ∑_u π_u ≫ G_u = G_a` (for `T ⊇ supp X`). -/
lemma ι_comp_sum (X : B.czBdd) (a : ℤ) (T : Finset ℤ) (hT : supp X ⊆ T) {Q : B}
    (G : ∀ u, X.obj.obj u ⟶ Q) : ι X a ≫ ∑ u ∈ T, π X u ≫ G u = G a := by
  by_cases ha : a ∈ T
  · rw [comp_sum, Finset.sum_eq_single a
      (fun u _ hu ↦ by rw [ι_π_ne_assoc X (Ne.symm hu), zero_comp])
      (fun h ↦ absurd ha h), ι_π_self_assoc]
  · exact (isZero_of_not_mem_supp X fun h ↦ ha (hT h)).eq_of_src _ _

/-- The dual absorption rule `(∑_u G_u ≫ ι_u) ≫ π_a = G_a` (for `T ⊇ supp X`). -/
lemma sum_comp_π (X : B.czBdd) (a : ℤ) (T : Finset ℤ) (hT : supp X ⊆ T) {Q : B}
    (G : ∀ u, Q ⟶ X.obj.obj u) : (∑ u ∈ T, G u ≫ ι X u) ≫ π X a = G a := by
  by_cases ha : a ∈ T
  · rw [sum_comp, Finset.sum_eq_single a
      (fun u _ hu ↦ by rw [assoc, ι_π_ne X hu, comp_zero])
      (fun h ↦ absurd ha h), assoc, ι_π_self, comp_id]
  · exact (isZero_of_not_mem_supp X fun h ↦ ha (hT h)).eq_of_tgt _ _

/-- `π_a ≫ ι_a = 𝟙` if all other entries vanish. -/
lemma π_ι_eq_id (X : B.czBdd) (a : ℤ) (h : ∀ v, v ≠ a → IsZero (X.obj.obj v)) :
    π X a ≫ ι X a = 𝟙 (pt X) := by
  classical
  rw [← total X (insert a (supp X)) (Finset.subset_insert _ _), Finset.sum_eq_single a
    (fun u _ hu ↦ by rw [(h u hu).eq_of_tgt (π X u) 0, zero_comp])
    (fun h' ↦ absurd (Finset.mem_insert_self a _) h')]

/-- The window sum of a morphism, `Σf = ∑_{v, w} π_v f_{w v} ι_w`. -/
def sumHom {X Y : B.czBdd} (f : X ⟶ Y) : pt X ⟶ pt Y :=
  ∑ v ∈ supp X, ∑ w ∈ supp Y, π X v ≫ f.hom.1 w v ≫ ι Y w

lemma sumHom_eq {X Y : B.czBdd} (f : X ⟶ Y) (S T : Finset ℤ) (hS : supp X ⊆ S)
    (hT : supp Y ⊆ T) : sumHom f = ∑ v ∈ S, ∑ w ∈ T, π X v ≫ f.hom.1 w v ≫ ι Y w := by
  rw [sumHom, Finset.sum_subset hS fun v _ hv ↦ Finset.sum_eq_zero fun w _ ↦ by
    rw [(isZero_of_not_mem_supp X hv).eq_of_tgt (π X v) 0, zero_comp]]
  refine Finset.sum_congr rfl fun v _ ↦ Finset.sum_subset hT fun w _ hw ↦ ?_
  rw [(isZero_of_not_mem_supp Y hw).eq_of_src (ι Y w) 0, comp_zero, comp_zero]

@[reassoc]
lemma ι_sumHom {X Y : B.czBdd} (f : X ⟶ Y) (a : ℤ) :
    ι X a ≫ sumHom f = ∑ w ∈ supp Y, f.hom.1 w a ≫ ι Y w := by
  rw [sumHom]
  simp_rw [← comp_sum]
  exact ι_comp_sum X a _ subset_rfl (fun v ↦ ∑ w ∈ supp Y, f.hom.1 w v ≫ ι Y w)

@[reassoc]
lemma sumHom_π {X Y : B.czBdd} (f : X ⟶ Y) (a : ℤ) :
    sumHom f ≫ π Y a = ∑ v ∈ supp X, π X v ≫ f.hom.1 a v := by
  rw [sumHom, sum_comp]
  refine Finset.sum_congr rfl fun v _ ↦ ?_
  rw [← sum_comp_π Y a _ subset_rfl (fun w ↦ π X v ≫ f.hom.1 w v)]
  simp only [assoc]

lemma sumHom_id (X : B.czBdd) : sumHom (𝟙 X) = 𝟙 (pt X) := by
  rw [← total X (supp X) subset_rfl, sumHom]
  refine Finset.sum_congr rfl fun v hv ↦ ?_
  rw [Finset.sum_eq_single v (fun w _ hw ↦ by
      change π X v ≫ (𝟙 X.obj : X.obj ⟶ X.obj).1 w v ≫ ι X w = 0
      rw [id_apply_ne _ (Ne.symm hw), zero_comp, comp_zero]) (fun h ↦ absurd hv h)]
  change π X v ≫ (𝟙 X.obj : X.obj ⟶ X.obj).1 v v ≫ ι X v = _
  rw [id_apply_self, id_comp]

lemma sumHom_comp {X Y Z : B.czBdd} (f : X ⟶ Y) (g : Y ⟶ Z) :
    sumHom (f ≫ g) = sumHom f ≫ sumHom g := by
  rw [sumHom, sumHom, sum_comp]
  refine Finset.sum_congr rfl fun v _ ↦ ?_
  rw [sum_comp]
  simp only [assoc, ι_sumHom, comp_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun u _ ↦ ?_
  have e : (f.hom ≫ g.hom).1 u v = ∑ w ∈ supp Y, f.hom.1 w v ≫ g.hom.1 u w :=
    matComp_eq_sum (supp Y) fun w hw ↦ by
      rw [(isZero_of_not_mem_supp Y hw).eq_of_tgt (f.hom.1 w v) 0, zero_comp]
  change π X v ≫ (f.hom ≫ g.hom).1 u v ≫ ι Z u = _
  rw [e]
  simp only [sum_comp, comp_sum, assoc]

lemma sumHom_add {X Y : B.czBdd} (f g : X ⟶ Y) : sumHom (f + g) = sumHom f + sumHom g := by
  simp only [sumHom, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun v _ ↦ Finset.sum_congr rfl fun w _ ↦ ?_
  change π X v ≫ (f.hom + g.hom).1 w v ≫ ι Y w = _
  rw [add_apply, add_comp, comp_add]

lemma sumHom_star {X Y : B.czBdd} (f : X ⟶ Y) :
    sumHom (B.czBdd.inv.star f) = B.inv.star (sumHom f) := by
  rw [sumHom, sumHom, star_finsetSum, Finset.sum_comm]
  refine Finset.sum_congr rfl fun v _ ↦ ?_
  rw [star_finsetSum]
  refine Finset.sum_congr rfl fun w _ ↦ ?_
  change π Y w ≫ B.inv.star (f.hom.1 w v) ≫ ι X v = _
  rw [B.inv.star_comp, B.inv.star_comp, star_π, star_ι, assoc]

variable (B) in
/-- **The window sum** `Σ : C_ℤ^{bdd}(B) ⟶ B`, `ΣX = ⊕_u X_u`, a strict `InvFunctor`. -/
@[implicit_reducible]
def sumF : B.czBdd ⟶ B where
  F :=
    { obj := pt
      map := sumHom
      map_id := sumHom_id
      map_comp := sumHom_comp }
  additive := ⟨fun {_ _ f g} ↦ sumHom_add f g⟩
  map_star := sumHom_star

@[simp] lemma sumF_obj (X : B.czBdd) : (sumF B).F.obj X = pt X := rfl

@[simp] lemma sumF_map {X Y : B.czBdd} (f : X ⟶ Y) : (sumF B).F.map f = sumHom f := rfl

/-! ### The inclusion at position `0` -/

/-- The constant object `(X)_{v ∈ ℤ}`. -/
@[implicit_reducible]
def constObj (X : B) : B.cz := ⟨fun _ ↦ X⟩

/-- The diagonal morphism of constant objects. -/
def constHom {X Y : B} (f : X ⟶ Y) : constObj X ⟶ constObj Y := diag fun _ ↦ f

/-- The splitting of the constant object at position `0`. -/
abbrev cut0 (X : B) : Splitting (constObj X) := cut (constObj X) (fun v ↦ v = 0)

/-- `X` placed at position `0`. -/
@[implicit_reducible]
def obj0 (X : B) : B.cz := (cut0 X).E

lemma isZero_obj0 (X : B) {v : ℤ} (h : v ≠ 0) : IsZero ((obj0 X).obj v) :=
  isZero_cut_E _ _ h

lemma bdd_obj0 (X : B) : bdd B (obj0 X) :=
  bdd_iff.2 ⟨0, 0, fun v hv ↦ isZero_obj0 X (by omega)⟩

lemma constHom_cut0_idem {X Y : B} (f : X ⟶ Y) :
    constHom f ≫ (cut0 Y).idem = (cut0 X).idem ≫ constHom f := by
  rw [cut_idem, cut_idem, constHom, diag_comp_diag, diag_comp_diag]
  exact diag_ext fun v ↦ by split_ifs <;> simp

/-- `f` placed at position `0`. -/
def hom0 {X Y : B} (f : X ⟶ Y) : obj0 X ⟶ obj0 Y := (cut0 X).ιE ≫ constHom f ≫ (cut0 Y).πE

lemma constHom_id (X : B) : constHom (𝟙 X) = 𝟙 (constObj X) := diag_id (constObj X)

lemma constHom_comp {X Y Z : B} (f : X ⟶ Y) (g : Y ⟶ Z) :
    constHom (f ≫ g) = constHom f ≫ constHom g := by
  rw [constHom, constHom, constHom, diag_comp_diag]

lemma hom0_id (X : B) : hom0 (𝟙 X) = 𝟙 (obj0 X) := by
  rw [hom0, constHom_id, id_comp]
  exact (cut0 X).ιE_πE

lemma hom0_comp {X Y Z : B} (f : X ⟶ Y) (g : Y ⟶ Z) : hom0 (f ≫ g) = hom0 f ≫ hom0 g := by
  have h2 : (cut0 X).ιE ≫ (cut0 X).idem = (cut0 X).ιE := by
    rw [Splitting.idem, ← assoc, (cut0 X).ιE_πE, id_comp]
  rw [hom0, hom0, hom0, constHom_comp]
  simp only [assoc]
  rw [← assoc (cut0 Y).πE, ← Splitting.idem, show constHom f ≫ (cut0 Y).idem ≫ constHom g ≫
    (cut0 Z).πE = (cut0 X).idem ≫ constHom f ≫ constHom g ≫ (cut0 Z).πE by
      rw [← assoc, constHom_cut0_idem, assoc], reassoc_of% h2]

lemma hom0_add {X Y : B} (f g : X ⟶ Y) : hom0 (f + g) = hom0 f + hom0 g := by
  have h : constHom (f + g) = constHom f + constHom g := by
    rw [constHom, constHom, constHom, ← diag_add]
  simp [hom0, h, add_comp, comp_add]

lemma star_constHom {X Y : B} (f : X ⟶ Y) :
    B.cz.inv.star (constHom f) = constHom (B.inv.star f) := by
  rw [constHom, constHom, star_diag]

lemma hom0_star {X Y : B} (f : X ⟶ Y) : hom0 (B.inv.star f) = B.cz.inv.star (hom0 f) := by
  rw [hom0, hom0, B.cz.inv.star_comp, B.cz.inv.star_comp, star_constHom, star_cut_ιE,
    star_cut_πE, assoc]

variable (B) in
/-- **The inclusion at position `0`**, `B ⟶ C_ℤ^{bdd}(B)`, a strict `InvFunctor`. -/
@[implicit_reducible]
def ofBase : B ⟶ B.czBdd where
  F :=
    { obj := fun X ↦ ⟨obj0 X, bdd_obj0 X⟩
      map := fun f ↦ ObjectProperty.homMk (hom0 f)
      map_id := fun X ↦ ObjectProperty.hom_ext _ (hom0_id X)
      map_comp := fun f g ↦ ObjectProperty.hom_ext _ (hom0_comp f g) }
  additive := ⟨fun {_ _ f g} ↦ ObjectProperty.hom_ext _ (hom0_add f g)⟩
  map_star f := ObjectProperty.hom_ext _ (hom0_star f)

@[simp] lemma ofBase_obj_obj (X : B) : ((ofBase B).F.obj X).obj = obj0 X := rfl

@[simp] lemma ofBase_map_hom {X Y : B} (f : X ⟶ Y) : ((ofBase B).F.map f).hom = hom0 f := rfl

/-- The component `X ⟶ (X at 0)_0`. -/
def u0 (X : B) : X ⟶ (obj0 X).obj 0 := (cut0 X).πE.1 0 0

/-- The component `(X at 0)_0 ⟶ X`. -/
def u0' (X : B) : (obj0 X).obj 0 ⟶ X := (cut0 X).ιE.1 0 0

@[reassoc (attr := simp)]
lemma u0_u0' (X : B) : u0 X ≫ u0' X = 𝟙 X := by
  have h := congrArg (fun g ↦ g.1 0 0) (cut_idem (constObj X) (fun v ↦ v = 0))
  simp only [Splitting.idem, cut_πE_eq_diag, diag_comp_apply, diag_apply_self, ite_true] at h
  rw [u0, u0', cut_πE_eq_diag, diag_apply_self]
  exact h

@[reassoc (attr := simp)]
lemma u0'_u0 (X : B) : u0' X ≫ u0 X = 𝟙 _ := by
  have h := congrArg (fun g ↦ g.1 0 0) (cut0 X).ιE_πE
  simp only [cut_ιE_eq_diag, diag_comp_apply] at h
  rw [u0, u0', cut_ιE_eq_diag, diag_apply_self]
  exact h.trans (id_apply_self _ _)

lemma star_u0' (X : B) : B.inv.star (u0' X) = u0 X := by
  have h := congrArg (fun g ↦ g.1 0 0) (star_cut_ιE (constObj X) (fun v ↦ v = 0))
  simpa [u0, u0'] using h

lemma hom0_apply_zero {X Y : B} (f : X ⟶ Y) : (hom0 f).1 0 0 = u0' X ≫ f ≫ u0 Y := by
  rw [hom0, cut_ιE_eq_diag, diag_comp_apply, constHom, diag_comp_apply, cut_πE_eq_diag,
    diag_apply_self, u0', u0, cut_ιE_eq_diag, cut_πE_eq_diag, diag_apply_self, diag_apply_self]

/-- `Σ f` computed over any windows outside of which the objects vanish. -/
lemma sumHom_eq_of_isZero {X Y : B.czBdd} (f : X ⟶ Y) (S T : Finset ℤ)
    (hS : ∀ v ∉ S, IsZero (X.obj.obj v)) (hT : ∀ w ∉ T, IsZero (Y.obj.obj w)) :
    sumHom f = ∑ v ∈ S, ∑ w ∈ T, π X v ≫ f.hom.1 w v ≫ ι Y w := by
  classical
  rw [sumHom_eq f (supp X ∪ S) (supp Y ∪ T) Finset.subset_union_left Finset.subset_union_left]
  symm
  rw [Finset.sum_subset Finset.subset_union_right fun v _ hv ↦ Finset.sum_eq_zero fun w _ ↦ by
    rw [(hS v hv).eq_of_tgt (π X v) 0, zero_comp]]
  refine Finset.sum_congr rfl fun v _ ↦ Finset.sum_subset Finset.subset_union_right
    fun w _ hw ↦ ?_
  rw [(hT w hw).eq_of_src (ι Y w) 0, comp_zero, comp_zero]

lemma isZero_ofBase_obj (X : B) {v : ℤ} (h : v ∉ ({0} : Finset ℤ)) :
    IsZero (((ofBase B).F.obj X).obj.obj v) :=
  isZero_obj0 X (by simpa using h)

lemma sumHom_ofBase {X Y : B} (f : X ⟶ Y) :
    sumHom ((ofBase B).F.map f) =
      π ((ofBase B).F.obj X) 0 ≫ (u0' X ≫ f ≫ u0 Y) ≫ ι ((ofBase B).F.obj Y) 0 := by
  rw [sumHom_eq_of_isZero _ {0} {0} (fun _ h ↦ isZero_ofBase_obj X h)
    (fun _ h ↦ isZero_ofBase_obj Y h)]
  simp only [Finset.sum_singleton, ofBase_map_hom, hom0_apply_zero]

variable (B) in
/-- **`ofBase ≫ Σ ≅ 𝟙`** (unitary): `Σ(X at 0) ≅ X` via `π_0`, `ι_0`. -/
def ofBaseSumIso : InvCat.UnitaryIso (ofBase B ≫ sumF B) (𝟙 B) where
  iso := NatIso.ofComponents
    (fun X ↦
      { hom := π ((ofBase B).F.obj X) 0 ≫ u0' X
        inv := u0 X ≫ ι ((ofBase B).F.obj X) 0
        hom_inv_id := by
          erw [assoc]
          erw [u0'_u0_assoc]
          exact π_ι_eq_id _ 0 fun v hv ↦ isZero_obj0 X hv
        inv_hom_id := by
          erw [assoc]
          erw [ι_π_self_assoc]
          exact u0_u0' X })
    (fun {X Y} f ↦ by
      change sumHom ((ofBase B).F.map f) ≫ π ((ofBase B).F.obj Y) 0 ≫ u0' Y =
        (π ((ofBase B).F.obj X) 0 ≫ u0' X) ≫ f
      rw [sumHom_ofBase]
      simp only [assoc]
      erw [ι_π_self_assoc, u0_u0', comp_id])
  star_hom X := by
    change B.inv.star (π ((ofBase B).F.obj X) 0 ≫ u0' X) = u0 X ≫ ι ((ofBase B).F.obj X) 0
    rw [B.inv.star_comp, star_u0', star_π]

/-! #### `Σ ≫ ofBase ≅ 𝟙` -/

/-- A bound for the support window. -/
def bound (X : B.czBdd) : ℕ := (hi X).toNat + (-lo X).toNat

/-- The row matrix `X ⟶ const(ΣX)`, `(w, v) ↦ [w = 0] ι_v`. -/
def rowMat (X : B.czBdd) : Mat X.obj (constObj (pt X)) := fun w v ↦ if w = 0 then ι X v else 0

/-- The column matrix `const(ΣX) ⟶ X`, `(w, v) ↦ [v = 0] π_w`. -/
def colMat (X : B.czBdd) : Mat (constObj (pt X)) X.obj := fun w v ↦ if v = 0 then π X w else 0

lemma propLE_rowMat (X : B.czBdd) : PropLE (rowMat X) (bound X) := fun w v h ↦ by
  unfold rowMat
  split_ifs with hw
  · subst hw
    by_cases hv : lo X ≤ v ∧ v ≤ hi X
    · exfalso
      rw [lt_abs] at h
      unfold bound at h
      omega
    · exact (isZero_of_not_mem X hv).eq_of_src _ _
  · rfl

lemma propLE_colMat (X : B.czBdd) : PropLE (colMat X) (bound X) := fun w v h ↦ by
  unfold colMat
  split_ifs with hv
  · subst hv
    by_cases hw : lo X ≤ w ∧ w ≤ hi X
    · exfalso
      rw [lt_abs] at h
      unfold bound at h
      omega
    · exact (isZero_of_not_mem X hw).eq_of_tgt _ _
  · rfl

/-- The row morphism `X ⟶ const(ΣX)`. -/
def rowHom (X : B.czBdd) : X.obj ⟶ constObj (pt X) := homMk (rowMat X) _ (propLE_rowMat X)

/-- The column morphism `const(ΣX) ⟶ X`. -/
def colHom (X : B.czBdd) : constObj (pt X) ⟶ X.obj := homMk (colMat X) _ (propLE_colMat X)

lemma star_rowHom (X : B.czBdd) : B.cz.inv.star (rowHom X) = colHom X := by
  ext w v
  change B.inv.star (rowMat X v w) = colMat X w v
  unfold rowMat colMat
  split_ifs <;> simp [star_ι]

lemma rowHom_colHom (X : B.czBdd) : rowHom X ≫ colHom X = 𝟙 X.obj := by
  ext w v
  rw [comp_apply, rowHom, colHom]
  change matComp (rowMat X) (colMat X) w v = _
  rw [matComp_eq_sum {0} fun u hu ↦ by
    simp only [rowMat, ite_eq_right (show u ≠ 0 by simpa using hu), zero_comp]]
  simp only [Finset.sum_singleton, rowMat, colMat, ite_true]
  by_cases h : v = w
  · subst h; rw [ι_π_self, id_apply_self]
  · rw [ι_π_ne X h, id_apply_ne _ h]

lemma colHom_rowHom (X : B.czBdd) : colHom X ≫ rowHom X = (cut0 (pt X)).idem := by
  ext w v
  rw [comp_apply, rowHom, colHom, cut_idem]
  change matComp (colMat X) (rowMat X) w v = _
  rw [matComp_eq_sum (supp X) fun u hu ↦ by
    simp only [colMat, rowMat]
    split_ifs <;> simp [(isZero_of_not_mem_supp X hu).eq_of_tgt (π X u) 0]]
  simp only [colMat, rowMat]
  by_cases h : v = w
  · subst h
    rw [diag_apply_self]
    split_ifs with h0
    · exact total X _ subset_rfl
    · simp
  · rw [diag_apply_ne _ h]
    refine Finset.sum_eq_zero fun u _ ↦ ?_
    split_ifs <;> first | (exfalso; omega) | simp

@[reassoc]
lemma rowHom_cut0_idem (X : B.czBdd) : rowHom X ≫ (cut0 (pt X)).idem = rowHom X :=
  comp_cut_idem _ _ fun w v hw ↦ by simp [rowHom, rowMat, hw]

@[reassoc]
lemma cut0_idem_colHom (X : B.czBdd) : (cut0 (pt X)).idem ≫ colHom X = colHom X :=
  cut_idem_comp _ _ fun w v hv ↦ by simp [colHom, colMat, hv]

/-- `ΣX` at position `0`, back to `X`: `(w, ·) ↦ π_w`. -/
def fromSum (X : B.czBdd) : obj0 (pt X) ⟶ X.obj := (cut0 (pt X)).ιE ≫ colHom X

/-- `X ⟶ ΣX` at position `0`: `(·, v) ↦ ι_v`. -/
def toSum (X : B.czBdd) : X.obj ⟶ obj0 (pt X) := rowHom X ≫ (cut0 (pt X)).πE

lemma toSum_fromSum (X : B.czBdd) : toSum X ≫ fromSum X = 𝟙 X.obj := by
  rw [toSum, fromSum, assoc, ← assoc (cut0 _).πE, ← Splitting.idem, rowHom_cut0_idem_assoc,
    rowHom_colHom]

lemma fromSum_toSum (X : B.czBdd) : fromSum X ≫ toSum X = 𝟙 _ := by
  rw [toSum, fromSum, assoc, reassoc_of% colHom_rowHom, Splitting.idem]
  rw [← assoc, ← assoc, Splitting.ιE_πE]
  erw [id_comp]
  exact Splitting.ιE_πE _

lemma star_fromSum (X : B.czBdd) : B.cz.inv.star (fromSum X) = toSum X := by
  rw [fromSum, B.cz.inv.star_comp, ← star_rowHom, B.cz.inv.star_star, star_cut_ιE, toSum]

lemma constHom_colHom {X Y : B.czBdd} (f : X ⟶ Y) :
    constHom (sumHom f) ≫ colHom Y = colHom X ≫ f.hom := by
  ext w v
  rw [constHom, diag_comp_apply, comp_apply, colHom, colHom]
  change sumHom f ≫ colMat Y w v = matComp (colMat X) f.hom.1 w v
  rw [matComp_eq_sum (supp X) fun u hu ↦ by
    simp only [colMat]
    split_ifs <;> simp [(isZero_of_not_mem_supp X hu).eq_of_tgt (π X u) 0]]
  simp only [colMat]
  split_ifs with h
  · rw [sumHom_π]
  · simp

variable (B) in
/-- **`Σ ≫ ofBase ≅ 𝟙`** (unitary): `X ≅ (ΣX at 0)` via the row/column matrices of the `ι_v`,
`π_w`. -/
def sumOfBaseIso : InvCat.UnitaryIso (sumF B ≫ ofBase B) (𝟙 B.czBdd) where
  iso := NatIso.ofComponents
    (fun X ↦
      { hom := ObjectProperty.homMk (fromSum X)
        inv := ObjectProperty.homMk (toSum X)
        hom_inv_id := ObjectProperty.hom_ext _ (fromSum_toSum X)
        inv_hom_id := ObjectProperty.hom_ext _ (toSum_fromSum X) })
    (fun {X Y} f ↦ ObjectProperty.hom_ext _ (by
      change hom0 (sumHom f) ≫ fromSum Y = fromSum X ≫ f.hom
      rw [hom0, fromSum, fromSum]
      simp only [assoc]
      rw [← assoc (cut0 (pt Y)).πE, ← Splitting.idem, cut0_idem_colHom, constHom_colHom]))
  star_hom X := ObjectProperty.hom_ext _ (star_fromSum X)

end Window

/-- The inclusion `B ⟶ C_ℤ(B)` at position `0`. -/
abbrev atZero (B : InvCat) : B ⟶ B.cz := Window.ofBase B ≫ B.cz.subIncl (bdd B)

end CZ

/-! ### `Lconc` of the bounded category -/

namespace Lconc

variable (B : InvCat) (N : ℤ)

/-- **`Lconc (C_ℤ^{bdd} B) N ≅ Lconc B N`** via the window sum (inverse: inclusion at `0`). -/
def czBddEquiv : Lconc B.czBdd N ≃+ Lconc B N where
  toFun := map (CZ.Window.sumF B)
  invFun := map (CZ.Window.ofBase B)
  left_inv x := by
    rw [← AddMonoidHom.comp_apply, ← map_comp, map_eq_of_unitaryIso (CZ.Window.sumOfBaseIso B),
      map_id, AddMonoidHom.id_apply]
  right_inv x := by
    rw [← AddMonoidHom.comp_apply, ← map_comp, map_eq_of_unitaryIso (CZ.Window.ofBaseSumIso B),
      map_id, AddMonoidHom.id_apply]
  map_add' := map_add _

@[simp]
lemma czBddEquiv_apply (x : Lconc B.czBdd N) : czBddEquiv B N x = map (CZ.Window.sumF B) x := rfl

@[simp]
lemma czBddEquiv_symm_apply (x : Lconc B N) :
    (czBddEquiv B N).symm x = map (CZ.Window.ofBase B) x := rfl

end Lconc

end

end HSFormal.LTheory

end

end _Consolidated_008

-- Source: HSFormal.LTheory.Model.NegK.KarDiag
section _Consolidated_009

@[expose] public section

/-!
# Theorem A: bounded idempotents of `C_ℤ(finSuppFreeQG G T)` are diagonal (NegK level 1, module 5)

`blueprint/negK-proof.md` §2.4 and §5 row 5.  Proves `karDiag : KarDiagStatement`.

**Construction.**  Fix `X ∈ C_ℤ(B)`, `B = finSuppFreeQG G T`, and an idempotent `p` of
propagation `≤ b`.
* For every fibre `i : ℕ`, the fibre matrix `pf i w' w = lin (p w' w) i` (`FreeQGMat`) is a bounded
  idempotent matrix of `ℚ[Gᵢ]`-linear maps (`isBounded_pf`, `isIdem_pf`), and `𝕍ᵢ = Π_w Fibᵢ X_w`
  is semisimple (Maschke).  `TwoFlag.exists_blocks` gives the blocks `A i v u w`, `B i w v u`;
  `exists_blocks` collects them over **all** `i` (`Blocks`), so `T` may be infinite.
* `Q_v = ⊞_{u ∈ [v - 2b, v]} X_u` is the chosen unitary partial sum `CZ.Tower.obj X.obj (v-2b)
  (2b+1)`, with inclusions `ι v u` and projections `πT v u = ι^*`.  `toT`/`ofT`/`tmap` assemble
  block families into maps into, out of, and between the `Q_v`; only the Tower relations
  `ι_u ι_u^* = 1`, `ι_u ι_{u'}^* = 0` are used.
* The block morphisms `Am v u w = ofLin (A · v u w)`, `Bm w v u = ofLin (B · w v u)` (all `i` at
  once), `α₀ = (toT v (Am v · w))_{v,w}` (propagation `b`), `β₀ = (ofT v (Bm w v ·))_{w,v}`
  (propagation `2b`), `d v = tmap v v (Bm · v ·)`.
* `α₀ ≫ β₀ = p`, `β₀ ≫ α₀ = diag d`, `d v ≫ d v = d v` are checked fibrewise through the jointly
  faithful `lin` (`lin_ext`) from the identities (I1)–(I3) of `TwoFlag`.
* Finally `α = α₀ ≫ diag d`, `β = diag d ≫ β₀` satisfy the Kar conditions as well
  (`kar_of_split`), with the same propagation bounds.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory.KarDiag

open CategoryTheory Category Limits Preadditive Finset FreeQGMat

noncomputable section

/-! ### Kar isomorphisms from a splitting -/

/-- From `α₀ β₀ = p`, `β₀ α₀ = q` (idempotents), the maps `α₀ q`, `q β₀` form a Kar isomorphism
`(X, p) ≅ (Q, q)`. -/
lemma kar_of_split {V : Type*} [Category V] {X Q : V} {p : X ⟶ X} {q : Q ⟶ Q}
    (hp : p ≫ p = p) (hq : q ≫ q = q) {α₀ : X ⟶ Q} {β₀ : Q ⟶ X} (h₁ : α₀ ≫ β₀ = p)
    (h₂ : β₀ ≫ α₀ = q) :
    (α₀ ≫ q) ≫ (q ≫ β₀) = p ∧ (q ≫ β₀) ≫ (α₀ ≫ q) = q ∧ p ≫ (α₀ ≫ q) = α₀ ≫ q ∧
      (α₀ ≫ q) ≫ q = α₀ ≫ q ∧ q ≫ (q ≫ β₀) = q ≫ β₀ ∧ (q ≫ β₀) ≫ p = q ≫ β₀ := by
  subst h₁ h₂
  have hp' : ∀ {Z : V} (h : X ⟶ Z), α₀ ≫ β₀ ≫ α₀ ≫ β₀ ≫ h = α₀ ≫ β₀ ≫ h := fun h ↦ by
    simpa only [assoc] using hp =≫ h
  have hq' : ∀ {Z : V} (h : Q ⟶ Z), β₀ ≫ α₀ ≫ β₀ ≫ α₀ ≫ h = β₀ ≫ α₀ ≫ h := fun h ↦ by
    simpa only [assoc] using hq =≫ h
  have hp'' : α₀ ≫ β₀ ≫ α₀ ≫ β₀ = α₀ ≫ β₀ := by simpa only [assoc] using hp
  have hq'' : β₀ ≫ α₀ ≫ β₀ ≫ α₀ = β₀ ≫ α₀ := by simpa only [assoc] using hq
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp only [assoc, hp'', hq'']

/-! ### The fibre data -/

variable {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)] {T : Set ℕ}

section Fibre

variable (X : (finSuppFreeQG G T).cz) (p : X ⟶ X) (b : ℕ)

/-- The fibre matrix of `p` at `i`. -/
def pf (i : ℕ) (w' w : ℤ) : Fib (X.obj w) i →ₗ[MonoidAlgebra ℚ (G i)] Fib (X.obj w') i :=
  lin (p.1 w' w) i

variable {X p b}

lemma isBounded_pf (hb : CZ.PropLE p.1 b) (i : ℕ) : LineModule.IsBounded (pf X p i) b :=
  fun w' w h ↦ by rw [pf, hb w' w h, lin_zero]

lemma isIdem_pf (hp : p ≫ p = p) (hb : CZ.PropLE p.1 b) (i : ℕ) :
    LineModule.IsIdem (pf X p i) b := fun w'' w ↦ by
  have := congrArg (fun f : X ⟶ X ↦ lin (f.1 w'' w) i) hp
  simp only [CZ.comp_apply_left p hb p, lin_sum, lin_comp] at this
  exact this

variable (X p b)

/-- The two-flag blocks of all fibres (`TwoFlag.exists_blocks`). -/
structure Blocks where
  /-- Blocks of `α`. -/
  A : ∀ i, ℤ → ∀ u w : ℤ, Fib (X.obj w) i →ₗ[MonoidAlgebra ℚ (G i)] Fib (X.obj u) i
  /-- Blocks of `β` and of the diagonal idempotent. -/
  B : ∀ i (w : ℤ), ℤ → ∀ u : ℤ, Fib (X.obj u) i →ₗ[MonoidAlgebra ℚ (G i)] Fib (X.obj w) i
  A_zero : ∀ i (v u w : ℤ), (b : ℤ) < |v - w| → A i v u w = 0
  B_zero : ∀ i (w v u : ℤ), w < v - 2 * b ∨ v < w → B i w v u = 0
  I1 : ∀ i (w' w : ℤ) (s : Finset ℤ), LineModule.win w b ⊆ s →
    ∑ v ∈ s, ∑ u ∈ Icc (v - 2 * b) v, (B i w' v u).comp (A i v u w) = pf X p i w' w
  I2 : ∀ i (v' v u' u : ℤ) (s : Finset ℤ), Icc (v - 2 * b) v ⊆ s →
    ∑ w ∈ s, (A i v' u' w).comp (B i w v u) = if v' = v then B i u' v u else 0
  I3 : ∀ i (v u'' u : ℤ), ∑ u' ∈ Icc (v - 2 * b) v, (B i u'' v u').comp (B i u' v u) = B i u'' v u

variable {X p b}

lemma exists_blocks (hp : p ≫ p = p) (hb : CZ.PropLE p.1 b) : Nonempty (Blocks X p b) := by
  choose A B hA hB h1 h2 h3 using fun i ↦
    TwoFlag.exists_blocks (V := fun w ↦ Fib (X.obj w) i) (isBounded_pf hb i) (isIdem_pf hp hb i)
  exact ⟨⟨A, B, hA, hB, h1, h2, h3⟩⟩

end Fibre

/-! ### Maps into, out of and between the window sums `Q_v` -/

section Tower

variable (X : (finSuppFreeQG G T).cz) (b : ℕ)

/-- `Q_v = ⊞_{u ∈ [v - 2b, v]} X_u` (chosen unitary partial sums). -/
def Q : (finSuppFreeQG G T).cz := ⟨fun v ↦ CZ.Tower.obj X.obj (v - 2 * b) (2 * b + 1)⟩

/-- The window `[v - 2b, v]`. -/
def I (v : ℤ) : Finset ℤ := Icc (v - 2 * b) v

/-- The inclusion `X_u → Q_v`. -/
def ι (v u : ℤ) : X.obj u ⟶ (Q X b).obj v := CZ.Tower.inc X.obj (v - 2 * b) (2 * b + 1) u

/-- The projection `Q_v → X_u`. -/
def πT (v u : ℤ) : (Q X b).obj v ⟶ X.obj u := (finSuppFreeQG G T).inv.star (ι X b v u)

variable {X b}

@[reassoc]
lemma ι_πT_self {v u : ℤ} (hu : u ∈ I b v) : ι X b v u ≫ πT X b v u = 𝟙 _ := by
  rw [I, mem_Icc] at hu
  exact CZ.Tower.inc_star_self _ _ _ hu.1 (by push_cast; omega)

@[reassoc]
lemma ι_πT_ne (v : ℤ) {u u' : ℤ} (h : u ≠ u') : ι X b v u ≫ πT X b v u' = 0 :=
  CZ.Tower.inc_star_ne _ _ _ h

/-- A map into `Q_v` from blocks `Y → X_u`. -/
def toT (v : ℤ) {Y : finSuppFreeQG G T} (F : ∀ u, Y ⟶ X.obj u) : Y ⟶ (Q X b).obj v :=
  ∑ u ∈ I b v, F u ≫ ι X b v u

/-- A map out of `Q_v` from blocks `X_u → Z`. -/
def ofT (v : ℤ) {Z : finSuppFreeQG G T} (F : ∀ u, X.obj u ⟶ Z) : (Q X b).obj v ⟶ Z :=
  ∑ u ∈ I b v, πT X b v u ≫ F u

/-- A map `Q_v → Q_{v'}` from blocks `M u' u : X_u → X_{u'}`. -/
def tmap (v v' : ℤ) (M : ∀ u' u, X.obj u ⟶ X.obj u') : (Q X b).obj v ⟶ (Q X b).obj v' :=
  ofT v fun u ↦ toT v' fun u' ↦ M u' u

lemma toT_ofT (v : ℤ) {Y Z : finSuppFreeQG G T} (F : ∀ u, Y ⟶ X.obj u) (F' : ∀ u, X.obj u ⟶ Z) :
    toT (b := b) v F ≫ ofT v F' = ∑ u ∈ I b v, F u ≫ F' u := by
  simp only [toT, ofT, Preadditive.sum_comp, Preadditive.comp_sum, assoc]
  refine sum_congr rfl fun u hu ↦ ?_
  rw [sum_eq_single u (fun u' _ h ↦ by rw [ι_πT_ne_assoc v h, zero_comp, comp_zero])
    (fun h ↦ absurd hu h), ι_πT_self_assoc hu]

lemma comp_toT (v : ℤ) {Y Y' : finSuppFreeQG G T} (h : Y' ⟶ Y) (F : ∀ u, Y ⟶ X.obj u) :
    h ≫ toT (b := b) v F = toT v fun u ↦ h ≫ F u := by
  simp only [toT, Preadditive.comp_sum, assoc]

lemma ofT_comp (v : ℤ) {Z Z' : finSuppFreeQG G T} (F : ∀ u, X.obj u ⟶ Z) (h : Z ⟶ Z') :
    ofT (b := b) v F ≫ h = ofT v fun u ↦ F u ≫ h := by
  simp only [ofT, Preadditive.sum_comp, assoc]

lemma toT_sum (v : ℤ) {ι' : Type*} (s : Finset ι') {Y : finSuppFreeQG G T}
    (F : ι' → ∀ u, Y ⟶ X.obj u) :
    ∑ j ∈ s, toT (b := b) v (F j) = toT v fun u ↦ ∑ j ∈ s, F j u := by
  simp only [toT, Preadditive.sum_comp]
  exact sum_comm

lemma ofT_sum (v : ℤ) {ι' : Type*} (s : Finset ι') {Z : finSuppFreeQG G T}
    (F : ι' → ∀ u, X.obj u ⟶ Z) :
    ∑ j ∈ s, ofT (b := b) v (F j) = ofT v fun u ↦ ∑ j ∈ s, F j u := by
  simp only [ofT, Preadditive.comp_sum]
  exact sum_comm

lemma ofT_toT (v v' : ℤ) {Y : finSuppFreeQG G T} (F : ∀ u, X.obj u ⟶ Y)
    (F' : ∀ u', Y ⟶ X.obj u') :
    ofT (b := b) v F ≫ toT v' F' = tmap v v' fun u' u ↦ F u ≫ F' u' := by
  rw [ofT_comp, tmap]
  simp only [comp_toT]

lemma tmap_comp (v v' v'' : ℤ) (M : ∀ u' u, X.obj u ⟶ X.obj u')
    (N : ∀ u'' u', X.obj u' ⟶ X.obj u'') :
    tmap (b := b) v v' M ≫ tmap v' v'' N =
      tmap v v'' fun u'' u ↦ ∑ u' ∈ I b v', M u' u ≫ N u'' u' := by
  rw [tmap, ofT_comp, tmap]
  simp only [toT_ofT, comp_toT, toT_sum]
  rfl

lemma tmap_sum (v v' : ℤ) {ι' : Type*} (s : Finset ι') (M : ι' → ∀ u' u, X.obj u ⟶ X.obj u') :
    ∑ j ∈ s, tmap (b := b) v v' (M j) = tmap v v' fun u' u ↦ ∑ j ∈ s, M j u' u := by
  simp only [tmap, ofT_sum, toT_sum]

lemma tmap_congr {v v' : ℤ} {M M' : ∀ u' u, X.obj u ⟶ X.obj u'} (h : ∀ u' u, M u' u = M' u' u) :
    tmap (b := b) v v' M = tmap v v' M' := by
  rw [show M = M' from funext fun u' ↦ funext fun u ↦ h u' u]

lemma tmap_zero (v v' : ℤ) : tmap (X := X) (b := b) v v' (fun _ _ ↦ 0) = 0 := by
  simp [tmap, toT, ofT]

end Tower

/-! ### The morphisms `α₀`, `β₀`, `d` -/

section Morphisms

variable {X : (finSuppFreeQG G T).cz} {p : X ⟶ X} {b : ℕ} (D : Blocks X p b)

/-- The block morphisms of `α`. -/
def Am (v u w : ℤ) : X.obj w ⟶ X.obj u := ofLin fun i ↦ D.A i v u w

/-- The block morphisms of `β` and `d`. -/
def Bm (w v u : ℤ) : X.obj u ⟶ X.obj w := ofLin fun i ↦ D.B i w v u

lemma Am_eq_zero {v u w : ℤ} (h : (b : ℤ) < |v - w|) : Am D v u w = 0 :=
  lin_eq_zero fun i ↦ by rw [Am, lin_ofLin, D.A_zero i v u w h]

lemma Bm_eq_zero {w v u : ℤ} (h : w < v - 2 * b ∨ v < w) : Bm D w v u = 0 :=
  lin_eq_zero fun i ↦ by rw [Bm, lin_ofLin, D.B_zero i w v u h]

lemma propLE_α : CZ.PropLE (X := X) (Y := Q X b) (fun v w ↦ toT v fun u ↦ Am D v u w) b :=
  fun v w h ↦ by simp [toT, Am_eq_zero D h]

lemma propLE_β : CZ.PropLE (X := Q X b) (Y := X) (fun w v ↦ ofT v fun u ↦ Bm D w v u) (2 * b) :=
  fun w v h ↦ by
    have : w < v - 2 * b ∨ v < w := by rw [lt_abs] at h; push_cast at h; omega
    simp [ofT, Bm_eq_zero D this]

/-- `α₀ : X ⟶ Q`, `α₀ v w = ∑_u Am v u w ≫ ι_u`. -/
def α₀ : X ⟶ Q X b := CZ.homMk _ b (propLE_α D)

/-- `β₀ : Q ⟶ X`, `β₀ w v = ∑_u πT_u ≫ Bm w v u`. -/
def β₀ : Q X b ⟶ X := CZ.homMk _ (2 * b) (propLE_β D)

/-- The diagonal idempotent `d v = ∑_{u, u'} πT_u ≫ Bm u' v u ≫ ι_{u'}`. -/
def d (v : ℤ) : (Q X b).obj v ⟶ (Q X b).obj v := tmap v v fun u' u ↦ Bm D u' v u

lemma lin_sum_comp {Y Z W : finSuppFreeQG G T} {ι' : Type*} (s : Finset ι') (f : ι' → (Y ⟶ Z))
    (g : ι' → (Z ⟶ W)) (i : ℕ) :
    lin (∑ j ∈ s, f j ≫ g j) i = ∑ j ∈ s, (lin (g j) i).comp (lin (f j) i) := by
  simp only [lin_sum, lin_comp]

/-- `α₀ ≫ β₀ = p` (identity (I1)). -/
lemma α₀_β₀ : α₀ D ≫ β₀ D = p := by
  ext w' w
  rw [CZ.comp_apply_left _ (propLE_α D)]
  simp only [α₀, β₀, CZ.homMk_apply, toT_ofT]
  refine lin_ext fun i ↦ ?_
  simp only [lin_sum, lin_comp, Am, Bm, lin_ofLin]
  exact D.I1 i w' w _ subset_rfl

/-- `d v ≫ d v = d v` (identity (I3)). -/
lemma d_idem (v : ℤ) : d D v ≫ d D v = d D v := by
  rw [d, tmap_comp]
  refine tmap_congr fun u'' u ↦ lin_ext fun i ↦ ?_
  simp only [lin_sum, lin_comp, Bm, lin_ofLin]
  exact D.I3 i v u'' u

/-- `β₀ ≫ α₀ = diag d` (identity (I2)). -/
lemma β₀_α₀ : β₀ D ≫ α₀ D = CZ.diag (d D) := by
  ext v' v
  rw [CZ.comp_apply_left _ (propLE_β D)]
  simp only [α₀, β₀, CZ.homMk_apply, ofT_toT, tmap_sum]
  have key : ∀ u' u, ∑ w ∈ CZ.window v (2 * b), Bm D w v u ≫ Am D v' u' w =
      if v' = v then Bm D u' v u else 0 := fun u' u ↦ by
    refine lin_ext fun i ↦ ?_
    simp only [lin_sum, lin_comp, Am, Bm, lin_ofLin]
    rw [D.I2 i v' v u' u _ fun x hx ↦ by
      rw [mem_Icc] at hx; rw [CZ.window, mem_Icc]; push_cast; omega]
    split_ifs
    · rw [lin_ofLin]
    · rw [lin_zero]
  rw [tmap_congr key]
  by_cases h : v' = v
  · subst h
    simp only [ite_true, CZ.diag_apply_self]
    rfl
  · simp only [h, ite_false, tmap_zero]
    exact (CZ.diag_apply_ne _ (Ne.symm h)).symm

end Morphisms

/-- **Theorem A** (`blueprint/negK-proof.md` §2.4). -/
theorem karDiag : KarDiagStatement := by
  intro G _ _ T X p hp b hb
  obtain ⟨D⟩ := exists_blocks hp hb
  have hq : CZ.diag (d D) ≫ CZ.diag (d D) = CZ.diag (d D) := by
    rw [CZ.diag_comp_diag]; exact CZ.diag_ext (d_idem D)
  obtain ⟨h₁, h₂, h₃, h₄, h₅, h₆⟩ := kar_of_split hp hq (α₀_β₀ D) (β₀_α₀ D)
  refine ⟨Q X b, d D, α₀ D ≫ CZ.diag (d D), CZ.diag (d D) ≫ β₀ D, d_idem D, h₁, h₂, h₃, h₄, h₅,
    h₆, fun v w h ↦ ?_, fun w v h ↦ ?_⟩
  · rw [CZ.comp_diag_apply]
    change (toT v fun u ↦ Am D v u w) ≫ d D v = 0
    rw [show (toT v fun u ↦ Am D v u w) = 0 from propLE_α D v w h, zero_comp]
  · rw [CZ.diag_comp_apply]
    change d D v ≫ (ofT v fun u ↦ Bm D w v u) = 0
    rw [show (ofT v fun u ↦ Bm D w v u) = 0 from propLE_β D w v h, comp_zero]

end

end HSFormal.LTheory.KarDiag

end

end _Consolidated_009
