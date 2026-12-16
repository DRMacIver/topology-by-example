/-
Copyright (c) 2026 A. Dabrowski, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import Mathlib.Algebra.Homology.HomologicalComplexBiprod
public import Mathlib.Algebra.Homology.HomotopyCategory

/-!
# `HSFormal.BalmerSchlichting.All`

Consolidated from 3 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: HSFormal.BalmerSchlichting.SplitCone
section _Consolidated_001

@[expose] public section

/-!
# A split contractible complex

For a chain complex `X` indexed by `ℤ`, `splitCone X` has `X_j ⊞ X_{j+1}` in degree `j`, with
differential the identity from the first summand in degree `j + 1` to the second summand in
degree `j`. It is the direct sum of the cones of the identities of the `X_j`, and is contractible.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.HomotopyIdempotent

open CategoryTheory Category Limits Preadditive

universe v u

variable {P : Type u} [Category.{v} P] [Preadditive P]

lemma comm_succ {K L : ChainComplex P ℤ} {f g : K ⟶ L} (h : Homotopy f g) (m : ℤ) :
    f.f (m + 1) = K.d (m + 1) m ≫ h.hom m (m + 1) +
      h.hom (m + 1) (m + 1 + 1) ≫ L.d (m + 1 + 1) (m + 1) + g.f (m + 1) := by
  rw [h.comm (m + 1), dNext_eq _ (show (ComplexShape.down ℤ).Rel (m + 1) m from rfl),
    prevD_eq _ (show (ComplexShape.down ℤ).Rel (m + 1 + 1) (m + 1) from rfl)]

lemma nullHomotopicMap_f_succ {K L : ChainComplex P ℤ} (H : ∀ i j, K.X i ⟶ L.X j) (m : ℤ) :
    (Homotopy.nullHomotopicMap H).f (m + 1) =
      K.d (m + 1) m ≫ H m (m + 1) + H (m + 1) (m + 1 + 1) ≫ L.d (m + 1 + 1) (m + 1) :=
  Homotopy.nullHomotopicMap_f (show (ComplexShape.down ℤ).Rel (m + 1 + 1) (m + 1) from rfl)
    (show (ComplexShape.down ℤ).Rel (m + 1) m from rfl) H

/-- A homotopy between `f` and `g` is one between `f'` and `g'` when `f - g = f' - g'`. -/
@[simps]
def Homotopy.congrSub {K L : ChainComplex P ℤ} {f g f' g' : K ⟶ L} (H : Homotopy f g)
    (w : f - g = f' - g') : Homotopy f' g' where
  hom := H.hom
  zero := H.zero
  comm i := by
    have h₁ := H.comm i
    have h₂ := congrArg (fun φ ↦ φ.f i) w
    simp only [HomologicalComplex.sub_f_apply] at h₂
    rw [← sub_eq_iff_eq_add] at h₁ ⊢
    rw [← h₂, h₁]

variable [HasBinaryBiproducts P]

/-- The split contractible complex with `X_j ⊞ X_{j+1}` in degree `j`. -/
@[reducible] noncomputable def splitCone (X : ChainComplex P ℤ) : ChainComplex P ℤ where
  X j := X.X j ⊞ X.X (j + 1)
  d i j := if h : i = j + 1 then biprod.fst ≫ (X.XIsoOfEq h).hom ≫ biprod.inr else 0
  shape i j hij := dite_eq_right fun h ↦ hij h.symm
  d_comp_d' i j k hij hjk := by
    rw [dite_eq_left hij.symm, dite_eq_left hjk.symm]
    simp

variable (X : ChainComplex P ℤ)

lemma splitCone_d (j : ℤ) :
    (splitCone X).d (j + 1) j = (biprod.fst ≫ biprod.inr : X.X (j + 1) ⊞ _ ⟶ X.X j ⊞ _) := by
  simp [splitCone]

/-- The contraction of `splitCone X`. -/
noncomputable def splitCone.contraction : Homotopy (𝟙 (splitCone X)) 0 where
  hom i j := if h : j = i + 1 then
    (biprod.snd ≫ (X.XIsoOfEq h.symm).hom ≫ biprod.inl : X.X i ⊞ X.X (i + 1) ⟶ X.X j ⊞ _) else 0
  zero i j hij := dite_eq_right fun h ↦ hij h.symm
  comm i := by
    obtain ⟨m, rfl⟩ : ∃ m, i = m + 1 := ⟨i - 1, by omega⟩
    rw [dNext_eq _ (show (ComplexShape.down ℤ).Rel (m + 1) m from rfl),
      prevD_eq _ (show (ComplexShape.down ℤ).Rel (m + 1 + 1) (m + 1) from rfl)]
    simp only [HomologicalComplex.XIsoOfEq_rfl, Iso.refl_hom, id_comp, dite_true,
      HomologicalComplex.id_f, HomologicalComplex.zero_f, add_zero, assoc, biprod.inr_snd_assoc,
      biprod.inl_fst_assoc]
    exact biprod.total.symm

end HSFormal.HomotopyIdempotent

end

end _Consolidated_001

-- Source: HSFormal.BalmerSchlichting.Dilation
section _Consolidated_002

@[expose] public section

/-!
# Killing one component of the homotopy of a homotopy idempotent

Let `e` be a chain map with `h : e ≫ e ≃ e` whose components `h_i` vanish for `i > l + 1`, and
assume `h_{l+1} ≫ e - e ≫ h_{l+1}` factors as `d ≫ Y`. On `X ⊞ splitCone X` the "dilation"
`ε = [[e, C], [B, D]]` (with `C = -h_{l+1}`, `B = 1`, `D = 1 - e` on the summand
`cone(1_{X_{l+2}})`) is a homotopy idempotent whose homotopy vanishes in degrees `≥ l + 1`, and
`ε` corresponds to `e` under `X ⊞ splitCone X ≃ X`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.HomotopyIdempotent

open CategoryTheory Category Limits Preadditive

universe v u

variable {P : Type u} [Category.{v} P] [Preadditive P] [HasBinaryBiproducts P]
  {X : ChainComplex P ℤ} {e : X ⟶ X} (h : Homotopy (e ≫ e) e) (l : ℤ)

/-- The component `X ⟶ splitCone X` of the dilation. -/
noncomputable def dilC : X ⟶ splitCone X where
  f j := biprod.lift (-(X.d j (l + 1) ≫ h.hom (l + 1) j))
    (if j = l + 1 then -h.hom j (j + 1) else 0)
  comm' i j hij := by
    obtain rfl : i = j + 1 := hij.symm
    rw [splitCone_d]
    apply biprod.hom_ext
    · simp
    · by_cases hj : j = l + 1
      · subst hj
        simp
      · rw [X.shape (j + 1) (l + 1) (fun h ↦ hj (by simp at h; omega))]
        simp [hj]

/-- The component `splitCone X ⟶ X` of the dilation. -/
noncomputable def dilB : splitCone X ⟶ X where
  f j := biprod.desc (if j = l + 1 + 1 then 𝟙 _ else 0) (if j = l + 1 then X.d (j + 1) j else 0)
  comm' i j hij := by
    obtain rfl : i = j + 1 := hij.symm
    rw [splitCone_d]
    apply biprod.hom_ext'
    · by_cases hj : j = l + 1
      · subst hj
        simp
      · simp [hj, show j + 1 ≠ l + 1 + 1 by omega]
    · split_ifs <;> simp

variable (e) in
/-- The component `splitCone X ⟶ splitCone X` of the dilation. -/
noncomputable def dilD : splitCone X ⟶ splitCone X where
  f j := biprod.map (if j = l + 1 + 1 then 𝟙 _ - e.f j else 0)
    (if j = l + 1 then 𝟙 _ - e.f (j + 1) else 0)
  comm' i j hij := by
    obtain rfl : i = j + 1 := hij.symm
    rw [splitCone_d]
    apply biprod.hom_ext'
    · apply biprod.hom_ext
      · simp
      · by_cases hj : j = l + 1
        · subst hj
          simp
        · simp [hj, show j + 1 ≠ l + 1 + 1 by omega]
    · simp

variable {h l}

section

variable (hh : ∀ i j, l + 1 < i → h.hom i j = 0)
include hh

omit [HasBinaryBiproducts P] in
lemma dil_key : X.d (l + 1 + 1) (l + 1) ≫ (-h.hom (l + 1) (l + 1 + 1)) +
    (𝟙 _ - e.f (l + 1 + 1)) ≫ (𝟙 _ - e.f (l + 1 + 1)) = 𝟙 _ - e.f (l + 1 + 1) := by
  have := comm_succ h (l + 1)
  rw [hh (l + 1 + 1) _ (by omega), zero_comp, add_zero, HomologicalComplex.comp_f] at this
  simp only [comp_sub, sub_comp, id_comp, comp_id, comp_neg, this]
  abel

lemma dilB_comp_dilC_add : dilB l ≫ dilC h l + dilD e l ≫ dilD e l = dilD e l := by
  ext n : 1
  simp only [HomologicalComplex.add_f_apply, HomologicalComplex.comp_f, dilB, dilC, dilD]
  apply biprod.hom_ext' <;> apply biprod.hom_ext
  · by_cases hn : n = l + 1 + 1
    · subst hn
      simpa using dil_key hh
    · simp [hn]
  · by_cases hn : n = l + 1 + 1
    · subst hn
      simp
    · simp [hn]
  · by_cases hn : n = l + 1
    · subst hn
      simp
    · simp [hn]
  · by_cases hn : n = l + 1
    · subst hn
      simpa using dil_key hh
    · simp [hn]

end

lemma dilB_comp_add : dilB l ≫ e + dilD e l ≫ dilB l = dilB l := by
  ext n : 1
  simp only [HomologicalComplex.add_f_apply, HomologicalComplex.comp_f, dilB, dilD]
  apply biprod.hom_ext'
  · by_cases hn : n = l + 1 + 1
    · subst hn
      simp
    · simp [hn]
  · by_cases hn : n = l + 1
    · subst hn
      simp [e.comm]
    · simp [hn]

/-- The homotopy `h` with its component in degree `l + 1` removed. -/
def dilH₁ : ∀ i j, X.X i ⟶ X.X j := fun i j ↦ if i = l + 1 then 0 else h.hom i j

lemma comp_add_dilC_comp : e ≫ e + dilC h l ≫ dilB l =
    e + Homotopy.nullHomotopicMap (dilH₁ (h := h) (l := l)) := by
  ext n : 1
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  simp only [HomologicalComplex.add_f_apply, HomologicalComplex.comp_f, dilB, dilC,
    nullHomotopicMap_f_succ, dilH₁, biprod.lift_desc]
  rw [← HomologicalComplex.comp_f, comm_succ h m]
  by_cases hm : m = l
  · subst hm
    simp
    abel
  · by_cases hm' : m = l + 1
    · subst hm'
      simp
      abel
    · rw [X.shape (m + 1) (l + 1) (by simp; omega)]
      simp [hm, hm']
      abel

section

variable (Y : ∀ i j, X.X i ⟶ X.X (j + 1)) (hY : ∀ i j, (i ≠ l ∨ j ≠ l + 1) → Y i j = 0)
  (hKI : h.hom (l + 1) (l + 1 + 1) ≫ e.f (l + 1 + 1) - e.f (l + 1) ≫ h.hom (l + 1) (l + 1 + 1) =
    X.d (l + 1) l ≫ Y l (l + 1))

/-- The null homotopy correcting the off-diagonal block `X ⟶ splitCone X` of `ε ≫ ε - ε`. -/
noncomputable def dilH₂ : ∀ i j, X.X i ⟶ (splitCone X).X j := fun i j ↦ Y i j ≫ biprod.inr

include hY hKI in
lemma comp_dilC_add : e ≫ dilC h l + dilC h l ≫ dilD e l =
    dilC h l + Homotopy.nullHomotopicMap (dilH₂ Y) := by
  ext n : 1
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  simp only [HomologicalComplex.add_f_apply, HomologicalComplex.comp_f, dilC, dilD,
    nullHomotopicMap_f_succ, dilH₂]
  apply biprod.hom_ext
  · by_cases hm : m = l + 1
    · subst hm
      have key := congrArg (X.d (l + 1 + 1) (l + 1) ≫ ·) hKI
      simp only [comp_sub, HomologicalComplex.d_comp_d_assoc, zero_comp, sub_eq_zero] at key
      simp [key]
    · rw [X.shape (m + 1) (l + 1) (by simp; omega)]
      simp
  · by_cases hm : m = l
    · subst hm
      simp
      rw [← hKI]
      abel
    · rw [hY m (m + 1) (Or.inl hm)]
      simp [hm]

variable (h l) in
/-- The dilation of `e`, an endomorphism of `X ⊞ splitCone X`. -/
noncomputable def dilε : X ⊞ splitCone X ⟶ X ⊞ splitCone X :=
  biprod.desc (biprod.lift e (dilC h l)) (biprod.lift (dilB l) (dilD e l))

variable (hh : ∀ i j, l + 1 < i → h.hom i j = 0)

include hh hY hKI in
lemma dilε_comp_dilε : dilε h l ≫ dilε h l = dilε h l + biprod.fst ≫
    (Homotopy.nullHomotopicMap (dilH₁ (h := h) (l := l)) ≫ biprod.inl +
      Homotopy.nullHomotopicMap (dilH₂ Y) ≫ biprod.inr) := by
  apply biprod.hom_ext' <;> apply biprod.hom_ext
  · simpa [dilε] using comp_add_dilC_comp
  · simpa [dilε] using comp_dilC_add Y hY hKI
  · simpa [dilε] using dilB_comp_add
  · simpa [dilε] using dilB_comp_dilC_add hh

/-- The homotopy `ε ≫ ε ≃ ε` of the dilation. -/
noncomputable def dilHomotopy : Homotopy (dilε h l ≫ dilε h l) (dilε h l) :=
  (Homotopy.ofEq (dilε_comp_dilε Y hY hKI hh)).trans
    (((Homotopy.refl _).add
      ((((Homotopy.nullHomotopy (dilH₁ (h := h) (l := l)) (fun i j hij ↦ by
          simp [dilH₁, h.zero i j hij])).compRight biprod.inl).add
        ((Homotopy.nullHomotopy (dilH₂ Y) (fun i j hij ↦ by
          rw [dilH₂, hY i j (by simp at hij; omega), zero_comp])).compRight
            biprod.inr)).compLeft biprod.fst)).trans (Homotopy.ofEq (by simp)))

lemma dilHomotopy_hom_eq_zero (i j : ℤ) (h₁ : dilH₁ (h := h) (l := l) i j = 0) (h₂ : Y i j = 0) :
    (dilHomotopy Y hY hKI hh).hom i j = 0 := by
  simp [dilHomotopy, h₁, dilH₂, h₂]

end

variable (X) in
/-- `X ⊞ splitCone X` is homotopy equivalent to `X`. -/
noncomputable def splitConeEquiv : HomotopyEquiv (X ⊞ splitCone X) X where
  hom := biprod.fst
  inv := biprod.inl
  homotopyHomInvId := (Homotopy.ofEq (by simp)).trans
    (((Homotopy.refl (biprod.fst ≫ biprod.inl)).add
      (((splitCone.contraction X).compRight biprod.inr).compLeft biprod.snd).symm).trans
        (Homotopy.ofEq (by simp [biprod.total])))
  homotopyInvHomId := Homotopy.ofEq (by simp)

variable (h l) in
/-- The dilation corresponds to `e` under `X ⊞ splitCone X ≃ X`. -/
noncomputable def dilεFstHomotopy : Homotopy (dilε h l ≫ biprod.fst) (biprod.fst ≫ e) :=
  (Homotopy.ofEq (by simp [dilε, biprod.desc_eq])).trans
    (((Homotopy.refl (biprod.fst ≫ e)).add
      (((splitCone.contraction X).compRight (dilB l)).compLeft biprod.snd)).trans
        (Homotopy.ofEq (by simp)))

end HSFormal.HomotopyIdempotent

end

end _Consolidated_002

-- Source: HSFormal.BalmerSchlichting.Improve
section _Consolidated_003

@[expose] public section

/-!
# Improving a homotopy idempotent

For `h : e ≫ e ≃ e`, the chain map `e' = 2e² - e` is homotopic to `e`, and
`h' = e²h + 2ehe + he² - h` is a homotopy `e' ≫ e' ≃ e'`. If `h_{l+2} = 0`, then
`h'_{l+1} ≫ e' - e' ≫ h'_{l+1}` factors through the differential `X_{l+1} ⟶ X_l`. This is the polynomial identity
`(p(y) - p(x)) ((x + y)² - 1) = ((y² - y) - (x² - x)) Q(x, y)` with `p(t) = 2t² - t` and
`Q = 2x² + 4xy + 2y² + x + y - 1`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.HomotopyIdempotent

open CategoryTheory Category Limits Preadditive

universe v u

variable {P : Type u} [Category.{v} P] [Preadditive P]

/-- `Σ Q_{ab} a^a ≫ φ ≫ b^b` for `Q = 2x² + 4xy + 2y² + x + y - 1`. -/
def qsum {A B : P} (a : A ⟶ A) (b : B ⟶ B) (φ : A ⟶ B) : A ⟶ B :=
  a ≫ a ≫ φ + a ≫ a ≫ φ + a ≫ φ ≫ b + a ≫ φ ≫ b + a ≫ φ ≫ b + a ≫ φ ≫ b + φ ≫ b ≫ b +
    φ ≫ b ≫ b + a ≫ φ + φ ≫ b - φ

lemma qsum_comp_left {A A' B : P} (a : A ⟶ A) (a' : A' ⟶ A') (b : B ⟶ B) (d : A ⟶ A')
    (ψ : A' ⟶ B) (hd : a ≫ d = d ≫ a') : qsum a b (d ≫ ψ) = d ≫ qsum a' b ψ := by
  simp only [qsum, comp_add, comp_sub, reassoc_of% hd, assoc]

lemma qsum_neg {A B : P} (a : A ⟶ A) (b : B ⟶ B) (φ : A ⟶ B) :
    qsum a b (-φ) = -qsum a b φ := by
  simp only [qsum, comp_neg, neg_comp]
  abel

@[simp]
lemma qsum_zero {A B : P} (a : A ⟶ A) (b : B ⟶ B) : qsum a b 0 = 0 := by
  simp [qsum]

variable {X : ChainComplex P ℤ} (e : X ⟶ X)

/-- The chain map `2e² - e`. -/
def improve : X ⟶ X := e ≫ e + e ≫ e - e

lemma improve_f (n : ℤ) : (improve e).f n = e.f n ≫ e.f n + e.f n ≫ e.f n - e.f n := by
  simp [improve]

variable {e} (h : Homotopy (e ≫ e) e)

/-- The homotopy `e²h + 2ehe + he² - h : improve e ≫ improve e ≃ improve e`. -/
def improveHomotopy : Homotopy (improve e ≫ improve e) (improve e) :=
  Homotopy.congrSub ((h.compLeft (e ≫ e)).add (((h.compLeft e).compRight e).add
    (((h.compLeft e).compRight e).add ((h.compRight (e ≫ e)).add h.symm)))) (by
      simp only [improve, add_comp, comp_add, sub_comp, comp_sub, assoc]
      abel)

lemma improveHomotopy_hom (i j : ℤ) : (improveHomotopy h).hom i j =
    e.f i ≫ e.f i ≫ h.hom i j + e.f i ≫ h.hom i j ≫ e.f j + e.f i ≫ h.hom i j ≫ e.f j +
      h.hom i j ≫ e.f j ≫ e.f j - h.hom i j := by
  simp only [improveHomotopy, Homotopy.congrSub_hom, Homotopy.add_hom, Homotopy.compLeft_hom,
    Homotopy.compRight_hom, Homotopy.symm_hom, HomologicalComplex.comp_f, assoc]
  abel

lemma improveHomotopy_hom_eq_zero (i j : ℤ) (h0 : h.hom i j = 0) :
    (improveHomotopy h).hom i j = 0 := by
  simp [improveHomotopy_hom, h0]

include h in
lemma quotient_map_improve : (HomotopyCategory.quotient P _).map (improve e) =
    (HomotopyCategory.quotient P _).map e := by
  have := HomotopyCategory.eq_of_homotopy _ _ h
  simp only [improve, Functor.map_add, Functor.map_sub, this]
  abel

/-- The factor `Y` with `h'_{l+1} ≫ e' - e' ≫ h'_{l+1} = d ≫ Y`. -/
def improveY (l : ℤ) : ∀ i j, X.X i ⟶ X.X (j + 1) := fun i j ↦
  -qsum (e.f i) (e.f (j + 1)) (h.hom i (l + 1) ≫ h.hom (l + 1) (j + 1))

lemma improveY_eq_zero (l i j : ℤ) (hij : i ≠ l ∨ j ≠ l + 1) : improveY h l i j = 0 := by
  rcases hij with hi | hj
  · rw [improveY, h.zero i (l + 1) (by simp; omega)]
    simp
  · rw [improveY, h.zero (l + 1) (j + 1) (by simp; omega)]
    simp

lemma improveY_eq_zero_of_hom (l i j : ℤ) (h0 : h.hom i (l + 1) = 0) : improveY h l i j = 0 := by
  simp [improveY, h0]

lemma improve_comm (l : ℤ) (hh : h.hom (l + 1 + 1) (l + 1 + 1 + 1) = 0) :
    (improveHomotopy h).hom (l + 1) (l + 1 + 1) ≫ (improve e).f (l + 1 + 1) -
      (improve e).f (l + 1) ≫ (improveHomotopy h).hom (l + 1) (l + 1 + 1) =
        X.d (l + 1) l ≫ improveY h l l (l + 1) := by
  have r₁ := comm_succ h l
  have r₂ := comm_succ h (l + 1)
  rw [hh, zero_comp, add_zero] at r₂
  simp only [HomologicalComplex.comp_f] at r₁ r₂
  have step₁ : (improveHomotopy h).hom (l + 1) (l + 1 + 1) ≫ (improve e).f (l + 1 + 1) -
      (improve e).f (l + 1) ≫ (improveHomotopy h).hom (l + 1) (l + 1 + 1) =
        qsum (e.f (l + 1)) (e.f (l + 1 + 1))
          (h.hom (l + 1) (l + 1 + 1) ≫ (e.f (l + 1 + 1) ≫ e.f (l + 1 + 1) - e.f (l + 1 + 1)) -
            (e.f (l + 1) ≫ e.f (l + 1) - e.f (l + 1)) ≫ h.hom (l + 1) (l + 1 + 1)) := by
    simp only [improveHomotopy_hom, improve_f, qsum, add_comp, comp_add, sub_comp, comp_sub, assoc]
    abel
  have step₂ : h.hom (l + 1) (l + 1 + 1) ≫ (e.f (l + 1 + 1) ≫ e.f (l + 1 + 1) - e.f (l + 1 + 1)) -
      (e.f (l + 1) ≫ e.f (l + 1) - e.f (l + 1)) ≫ h.hom (l + 1) (l + 1 + 1) =
        X.d (l + 1) l ≫ (-(h.hom l (l + 1) ≫ h.hom (l + 1) (l + 1 + 1))) := by
    rw [r₁, r₂]
    simp only [add_sub_cancel_right, add_comp, assoc, comp_neg]
    abel
  rw [step₁, step₂, qsum_comp_left _ (e.f l) _ _ _ (e.comm (l + 1) l), qsum_neg, improveY]

end HSFormal.HomotopyIdempotent

end

end _Consolidated_003
