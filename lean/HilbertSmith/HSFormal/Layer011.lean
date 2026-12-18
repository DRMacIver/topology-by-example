/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Layer003
public import HSFormal.Layer004
public import HSFormal.Layer006
public import Mathlib.Topology.OpenPartialHomeomorph.Basic

/-!
# `HSFormal.Layer011`

DAG-level consolidated bundle of 4 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HSFormal.BalmerSchlichting.Dilation
section _Consolidated_001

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
    · simp only [add_left_inj, biprod.lift_fst_assoc, neg_comp, assoc, BinaryBicone.inr_fst,
        comp_zero, neg_zero, biprod.lift_fst, comp_neg, HomologicalComplex.d_comp_d_assoc,
        zero_comp]
    · by_cases hj : j = l + 1
      · subst hj
        simp only [add_eq_left, one_ne_zero, ↓reduceIte, biprod.lift_fst_assoc, neg_comp, assoc,
            BinaryBicone.inr_snd, comp_id, ComplexShape.down_Rel, not_false_eq_true,
            HomologicalComplex.shape, zero_comp, neg_zero, biprod.lift_snd, comp_neg]
      · rw [X.shape (j + 1) (l + 1) (fun h ↦ hj (by simp at h; omega))]
        simp only [zero_comp, neg_zero, add_left_inj, biprod.lift_fst_assoc, hj, ↓reduceIte, assoc,
            biprod.lift_snd, comp_zero]

/-- The component `splitCone X ⟶ X` of the dilation. -/
noncomputable def dilB : splitCone X ⟶ X where
  f j := biprod.desc (if j = l + 1 + 1 then 𝟙 _ else 0) (if j = l + 1 then X.d (j + 1) j else 0)
  comm' i j hij := by
    obtain rfl : i = j + 1 := hij.symm
    rw [splitCone_d]
    apply biprod.hom_ext'
    · by_cases hj : j = l + 1
      · subst hj
        simp only [↓reduceIte, add_eq_left, one_ne_zero, biprod.inl_desc_assoc, id_comp,
            left_eq_add, assoc, biprod.inr_desc, BinaryBicone.inl_fst_assoc]
      · simp only [show j + 1 ≠ l + 1 + 1 by omega, ↓reduceIte, add_left_inj,
          biprod.inl_desc_assoc, zero_comp, hj, assoc, biprod.inr_desc, comp_zero]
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
      · simp only [add_left_inj, biprod.map_fst_assoc, BinaryBicone.inl_fst_assoc, assoc,
          BinaryBicone.inr_fst, comp_zero, biprod.inr_map]
      · by_cases hj : j = l + 1
        · subst hj
          simp only [↓reduceIte, add_eq_left, one_ne_zero, biprod.map_fst_assoc, sub_comp, id_comp,
              comp_sub, BinaryBicone.inl_fst_assoc, BinaryBicone.inr_snd, assoc, comp_id,
              left_eq_add, biprod.inr_map]
        · simp only [show j + 1 ≠ l + 1 + 1 by omega, ↓reduceIte, add_left_inj,
            biprod.map_fst_assoc, zero_comp, comp_zero, hj, assoc, biprod.inr_map]
    · simp only [add_left_inj, biprod.map_fst_assoc, BinaryBicone.inr_fst_assoc, zero_comp, assoc,
        biprod.inr_map]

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
      simpa only [↓reduceIte, add_eq_left, one_ne_zero, comp_add, biprod.inl_desc_assoc, id_comp,
          biprod.inl_map_assoc, biprod.inl_map, sub_comp, comp_sub, add_comp, biprod.lift_fst,
          BinaryBicone.inl_fst, assoc, comp_id, comp_neg] using dil_key hh
    · simp only [hn, ↓reduceIte, comp_add, biprod.inl_desc_assoc, zero_comp, biprod.inl_map_assoc,
        biprod.inl_map, comp_zero, add_zero]
  · by_cases hn : n = l + 1 + 1
    · subst hn
      simp only [↓reduceIte, add_eq_left, one_ne_zero, comp_add, biprod.inl_desc_assoc, id_comp,
          biprod.inl_map_assoc, biprod.inl_map, sub_comp, comp_sub, add_comp, biprod.lift_snd,
          BinaryBicone.inl_snd, assoc, comp_zero, sub_self, add_zero]
    · simp only [hn, ↓reduceIte, comp_add, biprod.inl_desc_assoc, zero_comp, biprod.inl_map_assoc,
        biprod.inl_map, comp_zero, add_zero]
  · by_cases hn : n = l + 1
    · subst hn
      simp only [left_eq_add, one_ne_zero, ↓reduceIte, ComplexShape.down_Rel, add_eq_left,
          not_false_eq_true, HomologicalComplex.shape, zero_comp, neg_zero, comp_add,
          biprod.inr_desc_assoc, biprod.inr_map_assoc, biprod.inr_map, sub_comp, id_comp, comp_sub,
          add_comp, assoc, biprod.lift_fst, comp_zero, BinaryBicone.inr_fst, sub_self, add_zero]
    · simp only [hn, ↓reduceIte, comp_add, biprod.inr_desc_assoc, zero_comp, biprod.inr_map_assoc,
        biprod.inr_map, comp_zero, add_zero]
  · by_cases hn : n = l + 1
    · subst hn
      simpa only [left_eq_add, one_ne_zero, ↓reduceIte, ComplexShape.down_Rel, add_eq_left,
          not_false_eq_true, HomologicalComplex.shape, zero_comp, neg_zero, comp_add,
          biprod.inr_desc_assoc, biprod.inr_map_assoc, biprod.inr_map, sub_comp, id_comp, comp_sub,
          add_comp, assoc, biprod.lift_snd, comp_neg, BinaryBicone.inr_snd,
          comp_id] using dil_key hh
    · simp only [hn, ↓reduceIte, comp_add, biprod.inr_desc_assoc, zero_comp, biprod.inr_map_assoc,
        biprod.inr_map, comp_zero, add_zero]

end

lemma dilB_comp_add : dilB l ≫ e + dilD e l ≫ dilB l = dilB l := by
  ext n : 1
  simp only [HomologicalComplex.add_f_apply, HomologicalComplex.comp_f, dilB, dilD]
  apply biprod.hom_ext'
  · by_cases hn : n = l + 1 + 1
    · subst hn
      simp only [↓reduceIte, add_eq_left, one_ne_zero, comp_add, biprod.inl_desc_assoc, id_comp,
          biprod.inl_map_assoc, biprod.inl_desc, comp_id, add_sub_cancel]
    · simp only [hn, ↓reduceIte, comp_add, biprod.inl_desc_assoc, zero_comp, biprod.inl_map_assoc,
        biprod.inl_desc, comp_zero, add_zero]
  · by_cases hn : n = l + 1
    · subst hn
      simp only [left_eq_add, one_ne_zero, ↓reduceIte, comp_add, biprod.inr_desc_assoc,
          biprod.inr_map_assoc, biprod.inr_desc, sub_comp, id_comp, e.comm, add_sub_cancel]
    · simp only [hn, ↓reduceIte, comp_add, biprod.inr_desc_assoc, zero_comp, biprod.inr_map_assoc,
        biprod.inr_desc, comp_zero, add_zero]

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
    simp only [ComplexShape.down_Rel, add_eq_left, one_ne_zero, not_false_eq_true,
        HomologicalComplex.shape, zero_comp, neg_zero, left_eq_add, ↓reduceIte, comp_zero,
        neg_comp, zero_add, add_zero]
    abel
  · by_cases hm' : m = l + 1
    · subst hm'
      simp only [↓reduceIte, comp_id, add_eq_left, one_ne_zero, comp_zero, add_zero, zero_add]
      abel
    · rw [X.shape (m + 1) (l + 1) (by simp; omega)]
      simp only [zero_comp, neg_zero, add_left_inj, hm', ↓reduceIte, comp_zero, hm, add_zero]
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
      simp only [add_eq_left, one_ne_zero, ↓reduceIte, add_comp, assoc, biprod.lift_fst, comp_neg,
          HomologicalComplex.Hom.comm_assoc, biprod.map_fst, comp_sub, comp_id,
          biprod.lift_fst_assoc, neg_comp, key, sub_neg_eq_add, neg_add_cancel_comm_assoc,
          ↓reduceDIte, HomologicalComplex.XIsoOfEq_rfl, Iso.refl_hom, id_comp,
          BinaryBicone.inr_fst_assoc, zero_comp, comp_zero, add_zero, BinaryBicone.inr_fst]
    · rw [X.shape (m + 1) (l + 1) (by simp; omega)]
      simp only [zero_comp, neg_zero, add_left_inj, add_comp, assoc, biprod.lift_fst, comp_zero,
          biprod.map_fst, biprod.lift_fst_assoc, add_zero, ↓reduceDIte,
          HomologicalComplex.XIsoOfEq_rfl, Iso.refl_hom, id_comp, BinaryBicone.inr_fst_assoc,
          BinaryBicone.inr_fst]
  · by_cases hm : m = l
    · subst hm
      simp only [ComplexShape.down_Rel, add_eq_left, one_ne_zero, not_false_eq_true,
          HomologicalComplex.shape, zero_comp, neg_zero, ↓reduceIte, left_eq_add, add_comp, assoc,
          biprod.lift_snd, comp_neg, biprod.map_snd, comp_sub, comp_id, biprod.lift_snd_assoc,
          neg_comp, sub_neg_eq_add, ↓reduceDIte, HomologicalComplex.XIsoOfEq_rfl, Iso.refl_hom,
          id_comp, BinaryBicone.inr_fst_assoc, comp_zero, add_zero, BinaryBicone.inr_snd]
      rw [← hKI]
      abel
    · rw [hY m (m + 1) (Or.inl hm)]
      simp only [add_left_inj, hm, ↓reduceIte, add_comp, assoc, biprod.lift_snd, comp_zero,
          biprod.map_snd, add_zero, zero_comp, ↓reduceDIte, HomologicalComplex.XIsoOfEq_rfl,
          Iso.refl_hom, id_comp, BinaryBicone.inr_fst_assoc]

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
  · simpa only [dilε, biprod.inl_desc_assoc, biprod.lift_desc, add_comp, assoc, biprod.lift_fst,
      comp_add, biprod.inl_desc, BinaryBicone.inl_fst_assoc, BinaryBicone.inl_fst, comp_id,
      BinaryBicone.inr_fst, comp_zero, add_zero] using comp_add_dilC_comp
  · simpa only [dilε, biprod.inl_desc_assoc, biprod.lift_desc, add_comp, assoc, biprod.lift_snd,
      comp_add, biprod.inl_desc, BinaryBicone.inl_fst_assoc, BinaryBicone.inl_snd, comp_zero,
      BinaryBicone.inr_snd, comp_id, zero_add] using comp_dilC_add Y hY hKI
  · simpa only [dilε, biprod.inr_desc_assoc, biprod.lift_desc, add_comp, assoc, biprod.lift_fst,
      comp_add, biprod.inr_desc, BinaryBicone.inr_fst_assoc, zero_comp,
      add_zero] using dilB_comp_add
  · simpa only [dilε, biprod.inr_desc_assoc, biprod.lift_desc, add_comp, assoc, biprod.lift_snd,
      comp_add, biprod.inr_desc, BinaryBicone.inr_fst_assoc, zero_comp,
      add_zero] using dilB_comp_dilC_add hh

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
  simp only [dilHomotopy, Homotopy.trans_hom, Homotopy.ofEq_hom, Pi.zero_apply, Homotopy.add_hom,
      Homotopy.refl_hom, Homotopy.compLeft_hom, Homotopy.compRight_hom, Homotopy.nullHomotopy_hom,
      h₁, zero_comp, dilH₂, h₂, add_zero, comp_zero]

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

end _Consolidated_001

-- Source: HSFormal.BalmerSchlichting.Improve
section _Consolidated_002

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
  simp only [qsum, comp_zero, add_zero, zero_comp, sub_self]

variable {X : ChainComplex P ℤ} (e : X ⟶ X)

/-- The chain map `2e² - e`. -/
def improve : X ⟶ X := e ≫ e + e ≫ e - e

lemma improve_f (n : ℤ) : (improve e).f n = e.f n ≫ e.f n + e.f n ≫ e.f n - e.f n := by
  simp only [improve, HomologicalComplex.sub_f_apply, HomologicalComplex.add_f_apply,
      HomologicalComplex.comp_f]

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
  simp only [improveHomotopy_hom, h0, comp_zero, zero_comp, add_zero, sub_self]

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
    simp only [zero_comp, qsum_zero, neg_zero]
  · rw [improveY, h.zero (l + 1) (j + 1) (by simp; omega)]
    simp only [comp_zero, qsum_zero, neg_zero]

lemma improveY_eq_zero_of_hom (l i j : ℤ) (h0 : h.hom i (l + 1) = 0) : improveY h l i j = 0 := by
  simp only [improveY, h0, zero_comp, qsum_zero, neg_zero]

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

end _Consolidated_002

-- Source: HSFormal.LTheory.Model.NegK.TwoFlag
section _Consolidated_003

@[expose] public section

/-!
# The two-flag splitting of a bounded idempotent (NegK level 1, module 4)

`blueprint/negK-proof.md` §2.1–2.4 and §6, for one fibre, in the abstract setting of
`LineModule`: a ring `R`, modules `V w` (`w : ℤ`) with `𝕍 = Π_w V w` semisimple, and a bounded
(`IsBounded p b`) idempotent (`IsIdem p b`) matrix `p w' w : V w →ₗ V w'` with action
`p̂ = act p b` on `𝕍`.

* `P u v = 𝕍_{[u,v]} ∩ ker (p̂ - 1)` is an interval family (`P_empty`, `P_inf`, rule (H)).
* **Lemma 1** (`P_local`): `P u v ≤ P u (v-1) ⊔ P (u+1) v` when `v - u > 2b`.
* `C` (two-flag complements, `IntervalDecomp.exists_compl`), `Dw v = ⨆_{u ∈ [v-2b, v]} C u v`
  (independent: `iSupIndep_D`; `P c a ≤ ⨆_{v ∈ [c,a]} Dw v`: `P_le_iSup_D`), the projections
  `π v` onto `Dw v` (`IntervalDecomp.proj`) and an idempotent `eproj v` of `𝕍` with image `Dw v`
  (a projection along a complement; semisimplicity).
* The blocks `A v u w x = (π_v (p̂ δ_w x))_u` (`α`) and `Bm w v u y = (e_v δ_u y)_w` (`β`, and
  also the diagonal idempotent `d_v`).
* `exists_blocks`: the bounds (`A v u w = 0` for `|v - w| > b`, `Bm w v u = 0` for
  `w ∉ [v - 2b, v]`) and the three identities `∑ β α = p` (I1), `∑ α β = δ_{v v'} d_v` (I2),
  `d_v² = d_v` (I3), stated blockwise.

**Deviation from blueprint §6.**  `e v` is a projection of all of `𝕍` onto `Dw v` (not of the
finite product `𝕎 v`); only `e v|_{Dw v} = id` and `range (e v) ⊆ Dw v` are used, so no
restriction to `𝕎 v` is needed.  `π v` is a projection of all of `𝕍` (along the other `Dw v'`
and a complement of `⨆ Dw`), so `P_fin` never appears.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory.TwoFlag

open Finset LineModule

variable {R : Type*} [Ring R] {V : ℤ → Type*} [∀ w, AddCommGroup (V w)] [∀ w, Module R (V w)]
  {p : ∀ w' w, V w →ₗ[R] V w'} {b : ℕ}

variable (p b) in
/-- The `p̂`-fixed vectors. -/
def fixed : Submodule R (∀ w, V w) := LinearMap.ker (act p b - LinearMap.id)

lemma mem_fixed {x : ∀ w, V w} : x ∈ fixed p b ↔ act p b x = x := by
  simp only [fixed, LinearMap.mem_ker, LinearMap.sub_apply, LinearMap.id_coe, id_eq, sub_eq_zero]

variable (p b) in
/-- The interval family `P[u, v] = 𝕍_{[u,v]} ∩ ker (p̂ - 1)`. -/
def P (u v : ℤ) : Submodule R (∀ w, V w) := suppIcc R V u v ⊓ fixed p b

lemma P_empty (u v : ℤ) (h : v < u) : P p b u v = ⊥ := by
  rw [P, suppIcc_eq_bot h, bot_inf_eq]

lemma P_inf (u v u' v' : ℤ) : P p b u v ⊓ P p b u' v' = P p b (max u u') (min v v') := by
  rw [P, P, P, ← suppIcc_inf, inf_inf_inf_comm, inf_idem]

lemma act_mem_P (hb : IsBounded p b) (hp : IsIdem p b) {u v : ℤ} {x : ∀ w, V w}
    (hx : x ∈ suppIcc R V u v) : act p b x ∈ P p b (u - b) (v + b) :=
  ⟨act_mem_suppIcc hx, mem_fixed.2 (act_act hb hp x)⟩

/-- **Lemma 1 (locality).** -/
lemma P_local (hb : IsBounded p b) (hp : IsIdem p b) (u v : ℤ) (h : ((2 * b : ℕ) : ℤ) < v - u) :
    P p b u v ≤ IntervalDecomp.S (P p b) u v := by
  intro y ⟨hys, hyf⟩
  rw [SetLike.mem_coe, mem_fixed] at hyf
  push_cast at h
  set m : ℤ := u + b
  set y' : ∀ w, V w := fun w ↦ if w ≤ m then y w else 0
  have hy's : y' ∈ suppIcc R V u m := fun w hw ↦ by
    simp only [y']
    split_ifs with h'
    · exact hys w (by omega)
    · rfl
  have hy''s : y - y' ∈ suppIcc R V (m + 1) v := fun w hw ↦ by
    simp only [y', Pi.sub_apply]
    split_ifs with h'
    · exact sub_self _
    · rw [hys w (by omega), sub_zero]
  have hsum : act p b y' + act p b (y - y') = y := by
    rw [← map_add, add_sub_cancel, hyf]
  have h₁s := act_mem_suppIcc (p := p) (b := b) hy's
  have h₂s := act_mem_suppIcc (p := p) (b := b) hy''s
  have h₁ : act p b y' ∈ P p b u (v - 1) := by
    refine ⟨fun w hw ↦ ?_, mem_fixed.2 (act_act hb hp _)⟩
    rcases hw with hw | hw
    · rw [eq_sub_of_add_eq hsum, Pi.sub_apply, hys w (Or.inl hw), h₂s w (Or.inl (by omega)),
        sub_zero]
    · exact h₁s w (Or.inr (by omega))
  have h₂ : act p b (y - y') ∈ P p b (u + 1) v := by
    refine ⟨fun w hw ↦ ?_, mem_fixed.2 (act_act hb hp _)⟩
    rcases hw with hw | hw
    · exact h₂s w (Or.inl (by omega))
    · rw [eq_sub_of_add_eq' hsum, Pi.sub_apply, hys w (Or.inr hw), h₁s w (Or.inr (by omega)),
        sub_zero]
  rw [← hsum]
  exact Submodule.add_mem_sup h₁ h₂

/-! ### The two-flag decomposition (semisimple case) -/

section Semisimple

variable [IsSemisimpleModule R (∀ w, V w)]

variable (p b) in
/-- Chosen two-flag complements: `C u v ⊕ (P[u, v-1] + P[u+1, v]) = P[u, v]`. -/
noncomputable def C : ℤ → ℤ → Submodule R (∀ w, V w) :=
  (IntervalDecomp.exists_compl (P_inf (p := p) (b := b))).choose

lemma C_spec₁ (u v : ℤ) : Disjoint (C p b u v) (IntervalDecomp.S (P p b) u v) :=
  ((IntervalDecomp.exists_compl (P_inf (p := p) (b := b))).choose_spec u v).1

lemma C_spec₂ (u v : ℤ) : C p b u v ⊔ IntervalDecomp.S (P p b) u v = P p b u v :=
  ((IntervalDecomp.exists_compl (P_inf (p := p) (b := b))).choose_spec u v).2

variable (p b) in
/-- `Dw v = ⨆_{u ∈ [v - 2b, v]} C u v`. -/
noncomputable def Dw (v : ℤ) : Submodule R (∀ w, V w) := IntervalDecomp.D (C p b) (2 * b) v

lemma Dw_le_P (v : ℤ) : Dw p b v ≤ P p b (v - ((2 * b : ℕ) : ℤ)) v :=
  IntervalDecomp.D_le P_inf C_spec₂ (2 * b) v

lemma Dw_le_supp (v : ℤ) : Dw p b v ≤ suppIcc R V (v - 2 * b) v := by
  have := (Dw_le_P (p := p) (b := b) v).trans inf_le_left
  push_cast at this
  exact this

lemma Dw_le_fixed (v : ℤ) : Dw p b v ≤ fixed p b :=
  (Dw_le_P v).trans inf_le_right

lemma iSupIndep_D : iSupIndep (Dw p b) :=
  IntervalDecomp.iSupIndep_of_supIndep_Icc fun m M ↦
    IntervalDecomp.supIndep_D P_empty P_inf C_spec₁ C_spec₂ m M

lemma P_le_iSup_D (hb : IsBounded p b) (hp : IsIdem p b) (c a : ℤ) :
    P p b c a ≤ ⨆ v ∈ Icc c a, Dw p b v := by
  rw [← Finset.sup_eq_iSup]
  exact IntervalDecomp.P_le_sup_D P_empty P_inf C_spec₁ C_spec₂ (P_local hb hp) c a

variable (p b) in
/-- The projection `π v` onto `Dw v` (along the other `Dw v'`). -/
noncomputable def π (v : ℤ) : (∀ w, V w) →ₗ[R] (∀ w, V w) :=
  IntervalDecomp.proj (iSupIndep_D (p := p) (b := b)) v

lemma π_mem (v : ℤ) (x : ∀ w, V w) : π p b v x ∈ Dw p b v := IntervalDecomp.proj_mem _ v x

variable (p b) in
/-- An idempotent of `𝕍` with image `Dw v`. -/
noncomputable def eproj (v : ℤ) : (∀ w, V w) →ₗ[R] (∀ w, V w) :=
  (Dw p b v).subtype ∘ₗ
    Submodule.projectionOnto _ _ (exists_isCompl (Dw p b v)).choose_spec

lemma eproj_mem (v : ℤ) (x : ∀ w, V w) : eproj p b v x ∈ Dw p b v := by
  simp only [eproj, LinearMap.coe_comp, Submodule.coe_subtype, Function.comp_apply,
      Submodule.coe_projectionOnto_apply, Submodule.projection_apply_mem]

lemma eproj_of_mem {v : ℤ} {y : ∀ w, V w} (hy : y ∈ Dw p b v) : eproj p b v y = y := by
  exact congrArg Subtype.val
    (Submodule.projectionOnto_apply_left (exists_isCompl (Dw p b v)).choose_spec ⟨y, hy⟩)

variable (p b) in
/-- The blocks of `α`: `A v u w x = (π_v (p̂ δ_w x))_u`. -/
noncomputable def A (v u w : ℤ) : V w →ₗ[R] V u :=
  LinearMap.proj u ∘ₗ π p b v ∘ₗ act p b ∘ₗ LinearMap.single R V w

variable (p b) in
/-- The blocks of `β` (and of the diagonal idempotent): `Bm w v u y = (e_v δ_u y)_w`. -/
noncomputable def Bm (w v u : ℤ) : V u →ₗ[R] V w :=
  LinearMap.proj w ∘ₗ eproj p b v ∘ₗ LinearMap.single R V u

lemma A_apply (v u w : ℤ) (x : V w) : A p b v u w x = π p b v (act p b (Pi.single w x)) u := rfl

lemma Bm_apply (w v u : ℤ) (y : V u) : Bm p b w v u y = eproj p b v (Pi.single u y) w := rfl

/-- (F5): `α` has propagation `≤ b`. -/
lemma A_eq_zero (hb : IsBounded p b) (hp : IsIdem p b) {v u w : ℤ} (h : (b : ℤ) < |v - w|) :
    A p b v u w = 0 := by
  ext x
  rw [A_apply, LinearMap.zero_apply]
  have hmem := P_le_iSup_D hb hp (w - b) (w + b) (act_mem_P hb hp (single_mem_suppIcc w x))
  rw [π, IntervalDecomp.proj_eq_zero_of_mem_iSup _ hmem (by rw [mem_Icc]; rw [lt_abs] at h; omega)]
  rfl

/-- (F4): `β` has propagation `≤ 2b`. -/
lemma Bm_eq_zero {w v u : ℤ} (h : w < v - 2 * b ∨ v < w) : Bm p b w v u = 0 := by
  ext y
  rw [Bm_apply, LinearMap.zero_apply]
  exact Dw_le_supp v (eproj_mem v _) w h

/-- (I1): `∑_v β_{w', v} α_{v, w} = p_{w', w}`. -/
lemma sum_Bm_A (hb : IsBounded p b) (hp : IsIdem p b) (w' w : ℤ) {s : Finset ℤ}
    (hs : win w b ⊆ s) :
    ∑ v ∈ s, ∑ u ∈ Icc (v - 2 * b) v, (Bm p b w' v u).comp (A p b v u w) = p w' w := by
  ext x
  set y := act p b (Pi.single w x) with hy_def
  have hy : y ∈ ⨆ v ∈ Icc (w - b) (w + b), Dw p b v :=
    P_le_iSup_D hb hp (w - b) (w + b) (act_mem_P hb hp (single_mem_suppIcc w x))
  have key : ∀ v : ℤ,
      ∑ u ∈ Icc (v - 2 * b) v, Bm p b w' v u (A p b v u w x) = π p b v y w' := by
    intro v
    simp only [Bm_apply, A_apply, ← hy_def]
    rw [← Finset.sum_apply, ← map_sum,
      sum_single_of_mem (Dw_le_supp v (π_mem v y)) subset_rfl, eproj_of_mem (π_mem v y)]
  have hsum : ∑ v ∈ s, π p b v y = y := by
    rw [sum_congr_of_zero (t := Icc (w - b) (w + b)) fun v hv ↦ ?_]
    · exact IntervalDecomp.sum_proj_of_mem_iSup _ hy
    · refine IntervalDecomp.proj_eq_zero_of_mem_iSup _ hy ?_
      rcases hv with hv | hv
      · exact fun h ↦ hv (hs h)
      · exact hv
  simp only [LinearMap.coe_sum, Finset.sum_apply, LinearMap.comp_apply, key]
  rw [← Finset.sum_apply, hsum, hy_def, act_single hb w x w']

/-- (I2): `∑_w α_{v', w} β_{w, v} = δ_{v v'} d_v`. -/
lemma sum_A_Bm (v' v u' u : ℤ) {s : Finset ℤ} (hs : Icc (v - 2 * b) v ⊆ s) :
    ∑ w ∈ s, (A p b v' u' w).comp (Bm p b w v u) = if v' = v then Bm p b u' v u else 0 := by
  ext x
  have hzD : eproj p b v (Pi.single u x) ∈ Dw p b v := eproj_mem v _
  have key : ∑ w ∈ s, A p b v' u' w (Bm p b w v u x) = π p b v' (eproj p b v (Pi.single u x)) u' := by
    simp only [A_apply, Bm_apply]
    rw [← Finset.sum_apply, ← map_sum, ← map_sum, sum_single_of_mem (Dw_le_supp v hzD) hs,
      mem_fixed.1 (Dw_le_fixed v hzD)]
  simp only [LinearMap.coe_sum, Finset.sum_apply, LinearMap.comp_apply]
  rw [key, π, IntervalDecomp.proj_of_mem _ hzD v']
  split_ifs <;> rfl

/-- (I3): `d_v² = d_v`. -/
lemma sum_Bm_Bm (v u'' u : ℤ) :
    ∑ u' ∈ Icc (v - 2 * b) v, (Bm p b u'' v u').comp (Bm p b u' v u) = Bm p b u'' v u := by
  ext x
  have hzD : eproj p b v (Pi.single u x) ∈ Dw p b v := eproj_mem v _
  simp only [LinearMap.coe_sum, Finset.sum_apply, LinearMap.comp_apply, Bm_apply]
  rw [← Finset.sum_apply, ← map_sum, sum_single_of_mem (Dw_le_supp v hzD) subset_rfl,
    eproj_of_mem hzD]

/-- **The two-flag blocks** (one fibre of Theorem A): blocks `A` of `α` (propagation `≤ b`) and
`B` of `β` / of the diagonal idempotent (supported in `w ∈ [v - 2b, v]`) with
(I1) `∑_v ∑_u B w' v u ∘ A v u w = p w' w`, (I2) `∑_w A v' u' w ∘ B w v u = δ_{v' v} B u' v u`,
(I3) `∑_{u'} B u'' v u' ∘ B u' v u = B u'' v u`. -/
theorem exists_blocks (hb : IsBounded p b) (hp : IsIdem p b) :
    ∃ (A : ℤ → ∀ u w : ℤ, V w →ₗ[R] V u) (B : ∀ w : ℤ, ℤ → ∀ u : ℤ, V u →ₗ[R] V w),
      (∀ v u w : ℤ, (b : ℤ) < |v - w| → A v u w = 0) ∧
      (∀ w v u : ℤ, w < v - 2 * b ∨ v < w → B w v u = 0) ∧
      (∀ (w' w : ℤ) (s : Finset ℤ), win w b ⊆ s →
        ∑ v ∈ s, ∑ u ∈ Icc (v - 2 * b) v, (B w' v u).comp (A v u w) = p w' w) ∧
      (∀ (v' v u' u : ℤ) (s : Finset ℤ), Icc (v - 2 * b) v ⊆ s →
        ∑ w ∈ s, (A v' u' w).comp (B w v u) = if v' = v then B u' v u else 0) ∧
      (∀ v u'' u : ℤ, ∑ u' ∈ Icc (v - 2 * b) v, (B u'' v u').comp (B u' v u) = B u'' v u) :=
  ⟨A p b, Bm p b, fun _ _ _ h ↦ A_eq_zero hb hp h, fun _ _ _ h ↦ Bm_eq_zero h,
    fun w' w _ hs ↦ sum_Bm_A hb hp w' w hs, fun v' v u' u _ hs ↦ sum_A_Bm v' v u' u hs,
    fun v u'' u ↦ sum_Bm_Bm v u'' u⟩

end Semisimple

end HSFormal.LTheory.TwoFlag

end

end _Consolidated_003

-- Source: HSFormal.Newman.Glue
section _Consolidated_004

@[expose] public section

/-!
# N2. The gluing lemma (GL) and chart transport (CT) (Newman blueprint, module N2)

* `VanishAbove R X L d`: `H_i(X | L) = 0` for all `i > d`.
* `PointInj R X L d`: a class of `H_d(X | L)` whose restrictions to all points of `L` vanish is
  zero.
* **GL** `eq_zero_of_res_eq_zero`: for closed `L₁, L₂` and `α ∈ H_i(X | L₁ ∪ L₂)` restricting to
  `0` on `L₁` and on `L₂`, `H_{i+1}(X | L₁ ∩ L₂) = 0` forces `α = 0`. Proof: triple
  `(X, X∖L₁, X∖(L₁∪L₂))`, excision `H_i(X∖L₁ | L₁∪L₂) ≅ H_i(X∖(L₁∩L₂) | L₂)`, and the triple
  `(X, X∖(L₁∩L₂), X∖L₂)`. No Hausdorff hypothesis is needed (only closedness of `L₁, L₂`).
* Corollaries `VanishAbove.union`, `PointInj.union`, and the trivial cases `vanishAbove_empty`,
  `pointInj_empty`, `PointInj.of_isZero`.
* **CT** `vanishAbove_iff_of_isOpenEmbedding`, `pointInj_iff_of_isOpenEmbedding` (transport along
  an open embedding `f` with `L = f⁻¹ L'`, `L'` closed in `range f`; for `PointInj` the target is
  `T1`), and the chart forms `vanishAbove_chart_iff`, `pointInj_chart_iff`: for a chart
  `e : OpenPartialHomeomorph X F` and compact `C ⊆ e.target`,
  `V/P(F, C) ↔ V/P(X, e.symm '' C)`.

## Deviations from the blueprint

The blueprint's explicit isomorphism `relHChartIso` and its naturality lemma are replaced by the
transport statements above, which is all that the downstream uses (`V ∧ P` for chart-convex
pieces); an explicit chart isomorphism is the composite of `pushIncl` (excision) isomorphisms and
`relHIsoOfHomeomorph`, should a later module need it.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open CategoryTheory Limits Topology

namespace HSFormal.Newman

variable (R : Type) [CommRing R]

/-- `H_i(X | L) = 0` for all `i > d`. -/
def VanishAbove (X : TopCat.{0}) (L : Set X) (d : ℕ) : Prop :=
  ∀ i, d < i → IsZero (relH R X L i)

/-- A class in `H_d(X | L)` whose restrictions to all points of `L` vanish is `0`. -/
def PointInj (X : TopCat.{0}) (L : Set X) (d : ℕ) : Prop :=
  ∀ α : relH R X L d, (∀ x (hx : x ∈ L), res R (Set.singleton_subset_iff.2 hx) d α = 0) → α = 0

variable {R}

section Glue

variable {X : TopCat.{0}}

/-- The inclusion `X ∖ L₁ ⟶ X ∖ (L₁ ∩ L₂)`. -/
abbrev glueIncl (L₁ L₂ : Set X) : TopCat.of ↥L₁ᶜ ⟶ TopCat.of ↥(L₁ ∩ L₂)ᶜ :=
  TopCat.ofHom (ContinuousMap.inclusion (Set.compl_subset_compl.2 Set.inter_subset_left))

/-- **Gluing lemma (GL).** Let `L₁, L₂` be closed and `α ∈ H_i(X | L₁ ∪ L₂)` with vanishing
restrictions to `L₁` and to `L₂`. If `H_{i+1}(X | L₁ ∩ L₂) = 0`, then `α = 0`. -/
theorem eq_zero_of_res_eq_zero {L₁ L₂ : Set X} (h₁ : IsClosed L₁) (h₂ : IsClosed L₂) {i : ℕ}
    (hint : IsZero (relH R X (L₁ ∩ L₂) (i + 1))) (α : relH R X (L₁ ∪ L₂) i)
    (hα₁ : res R Set.subset_union_left i α = 0) (hα₂ : res R Set.subset_union_right i α = 0) :
    α = 0 := by
  -- Step 1: `α` comes from `H_i(X ∖ L₁ | L₁ ∪ L₂)` (triple `(X, X ∖ L₁, X ∖ (L₁ ∪ L₂))`).
  obtain ⟨β, rfl⟩ := exists_push_incl_eq_of_res_eq_zero Set.subset_union_left α hα₁
  -- Step 2: excision `H_i(X ∖ L₁ | L₁ ∪ L₂) ≅ H_i(X ∖ (L₁ ∩ L₂) | L₂)`.
  have hexc : IsIso (push R (glueIncl L₁ L₂) (L := Subtype.val ⁻¹' (L₁ ∪ L₂))
      (L' := Subtype.val ⁻¹' L₂) (fun x hx => Or.inr hx) i) := by
    refine isIso_push_of_isEmbedding (f := glueIncl L₁ L₂)
      (IsEmbedding.inclusion (Set.compl_subset_compl.2 Set.inter_subset_left)) _
      (fun (x : ↥L₁ᶜ) (hx : x.1 ∈ L₁ ∪ L₂) => hx.resolve_left x.2) ?_ i
    have hcl : IsClosed (Subtype.val ⁻¹' L₂ : Set ↥(L₁ ∩ L₂)ᶜ) :=
      h₂.preimage continuous_subtypeVal
    have hop : IsOpen (Set.range (glueIncl L₁ L₂)) := by
      have : Set.range (glueIncl L₁ L₂) = Subtype.val ⁻¹' L₁ᶜ := by
        ext y
        exact ⟨fun ⟨x, hx⟩ => hx ▸ x.2, fun hy => ⟨⟨y.1, hy⟩, rfl⟩⟩
      rw [this]
      exact h₁.isOpen_compl.preimage continuous_subtypeVal
    rw [hcl.closure_eq, hop.interior_eq]
    intro y hy
    exact ⟨⟨y.1, fun hy₁ => y.2 ⟨hy₁, hy⟩⟩, rfl⟩
  -- Step 3: `H_i(X ∖ (L₁ ∩ L₂) | L₂) ⟶ H_i(X | L₂)` is injective (triple
  -- `(X, X ∖ (L₁ ∩ L₂), X ∖ L₂)`, using `H_{i+1}(X | L₁ ∩ L₂) = 0`).
  have hc := push_incl_injective (R := R) (L := L₂) Set.inter_subset_right hint
  -- Step 4: both composites are induced by the inclusion `X ∖ L₁ ⟶ X`.
  have key : pushIncl R (L₁ ∩ L₂)ᶜ L₂ i (push R (glueIncl L₁ L₂) (L := Subtype.val ⁻¹' (L₁ ∪ L₂))
      (L' := Subtype.val ⁻¹' L₂) (fun x hx => Or.inr hx) i β) = 0 := by
    have hp : ∀ x : TopCat.of ↥L₁ᶜ, incl L₁ᶜ x ∈ L₂ → x ∈ Subtype.val ⁻¹' (L₁ ∪ L₂) :=
      fun x hx => Or.inr hx
    exact (push_push_apply (glueIncl L₁ L₂) (incl (L₁ ∩ L₂)ᶜ) (incl L₁ᶜ) rfl _ _ hp i β).trans
      ((push_push_apply (incl L₁ᶜ) (𝟙 X) (incl L₁ᶜ) (Category.comp_id _) _ _ hp i β).symm.trans
        hα₂)
  -- Step 5: conclude.
  have he : push R (glueIncl L₁ L₂) (L := Subtype.val ⁻¹' (L₁ ∪ L₂))
      (L' := Subtype.val ⁻¹' L₂) (fun x hx => Or.inr hx) i β = 0 :=
    hc (key.trans (map_zero _).symm)
  have hβ : β = 0 := (ModuleCat.mono_iff_injective _).1 inferInstance (he.trans (map_zero _).symm)
  rw [hβ, map_zero]

lemma isZero_of_forall_eq_zero {M : ModuleCat.{0} R} (h : ∀ x : M, x = 0) : IsZero M :=
  @ModuleCat.isZero_of_subsingleton R _ M ⟨fun a b => (h a).trans (h b).symm⟩

lemma eq_zero_of_isZero {M : ModuleCat.{0} R} (hM : IsZero M) (x : M) : x = 0 :=
  @Subsingleton.elim _ (ModuleCat.isZero_iff_subsingleton.1 hM) x 0

/-- **Mayer–Vietoris for vanishing** (consequence of GL): `V(L₁), V(L₂), V(L₁ ∩ L₂) ⟹ V(L₁ ∪ L₂)`. -/
theorem VanishAbove.union {L₁ L₂ : Set X} (h₁ : IsClosed L₁) (h₂ : IsClosed L₂) {d : ℕ}
    (hv₁ : VanishAbove R X L₁ d) (hv₂ : VanishAbove R X L₂ d)
    (hv : VanishAbove R X (L₁ ∩ L₂) d) : VanishAbove R X (L₁ ∪ L₂) d := fun i hi =>
  isZero_of_forall_eq_zero fun α => eq_zero_of_res_eq_zero h₁ h₂ (hv (i + 1) (by omega)) α
    (eq_zero_of_isZero (hv₁ i hi) _) (eq_zero_of_isZero (hv₂ i hi) _)

/-- **Mayer–Vietoris for pointwise injectivity** (consequence of GL). -/
theorem PointInj.union {L₁ L₂ : Set X} (h₁ : IsClosed L₁) (h₂ : IsClosed L₂) {d : ℕ}
    (hp₁ : PointInj R X L₁ d) (hp₂ : PointInj R X L₂ d)
    (hint : IsZero (relH R X (L₁ ∩ L₂) (d + 1))) : PointInj R X (L₁ ∪ L₂) d := by
  intro α hα
  refine eq_zero_of_res_eq_zero h₁ h₂ hint α (hp₁ _ fun x hx => ?_) (hp₂ _ fun x hx => ?_)
  · exact (res_res_apply _ _ d α).trans (hα x (Or.inl hx))
  · exact (res_res_apply _ _ d α).trans (hα x (Or.inr hx))

lemma vanishAbove_empty (d : ℕ) : VanishAbove R X ∅ d := fun i _ => isZero_relH_empty X i

lemma pointInj_empty (d : ℕ) : PointInj R X ∅ d := fun α _ =>
  eq_zero_of_isZero (isZero_relH_empty X d) α

lemma PointInj.of_isZero {L : Set X} {d : ℕ} (h : IsZero (relH R X L d)) : PointInj R X L d :=
  fun α _ => eq_zero_of_isZero h α

end Glue

section Transport

variable {X Y : TopCat.{0}}

lemma injective_of_isIso {M N : ModuleCat.{0} R} (f : M ⟶ N) [IsIso f] : Function.Injective f :=
  (ModuleCat.mono_iff_injective f).1 inferInstance

lemma surjective_of_isIso {M N : ModuleCat.{0} R} (f : M ⟶ N) [IsIso f] :
    Function.Surjective f :=
  (ModuleCat.epi_iff_surjective f).1 inferInstance

/-- **Transport of `VanishAbove`** along an open embedding `f` with `L = f⁻¹ L'`, `L'` closed
in the range of `f` (excision). -/
theorem vanishAbove_iff_of_isOpenEmbedding {f : X ⟶ Y} (hf : IsOpenEmbedding f) {L : Set X}
    {L' : Set Y} (hL : ∀ x, f x ∈ L' ↔ x ∈ L) (hL' : IsClosed L') (hsub : L' ⊆ Set.range f)
    {d : ℕ} : VanishAbove R X L d ↔ VanishAbove R Y L' d := by
  have hi : ∀ i, IsIso (push R f (fun x => (hL x).1) i) := fun i =>
    isIso_push_of_isOpenEmbedding hf _ (fun x => (hL x).2) hL' hsub i
  exact ⟨fun h i hi' => (h i hi').of_iso (asIso (push R f (fun x => (hL x).1) i)).symm,
    fun h i hi' => (h i hi').of_iso (asIso (push R f (fun x => (hL x).1) i))⟩

/-- **Transport of `PointInj`** along an open embedding `f` with `L = f⁻¹ L'`, `L'` closed in the
range of `f` (excision, also at single points). -/
theorem pointInj_iff_of_isOpenEmbedding [T1Space Y] {f : X ⟶ Y} (hf : IsOpenEmbedding f)
    {L : Set X} {L' : Set Y} (hL : ∀ x, f x ∈ L' ↔ x ∈ L) (hL' : IsClosed L')
    (hsub : L' ⊆ Set.range f) {d : ℕ} : PointInj R X L d ↔ PointInj R Y L' d := by
  have hi : IsIso (push R f (fun x => (hL x).1) d) :=
    isIso_push_of_isOpenEmbedding hf _ (fun x => (hL x).2) hL' hsub d
  -- pushes at single points
  have hpt : ∀ x : X, ∀ z, f z ∈ ({f x} : Set Y) → z ∈ ({x} : Set X) := fun x z hz =>
    hf.injective hz
  have hres : ∀ x (hx : x ∈ L) (α : relH R X L d),
      res R (Set.singleton_subset_iff.2 ((hL x).2 hx)) d (push R f (fun x => (hL x).1) d α) =
        push R f (hpt x) d (res R (Set.singleton_subset_iff.2 hx) d α) := fun x hx α =>
    push_res_apply f _ _ _ _ d α
  constructor
  · intro hP β hβ
    obtain ⟨α, rfl⟩ := surjective_of_isIso (push R f (fun x => (hL x).1) d) β
    have hα : α = 0 := by
      refine hP α fun x hx => ?_
      have h' : ∀ z ∈ ({x} : Set X), f z ∈ ({f x} : Set Y) := by
        intro z hz
        rw [Set.mem_singleton_iff.1 hz]
        exact Set.mem_singleton _
      have hsub' : ({f x} : Set Y) ⊆ Set.range f := by
        intro y hy
        exact ⟨x, (Set.mem_singleton_iff.1 hy).symm⟩
      have hiso : IsIso (push R f (hpt x) d) :=
        isIso_push_of_isOpenEmbedding hf (hpt x) h' isClosed_singleton hsub' d
      refine injective_of_isIso (push R f (hpt x) d) ?_
      rw [map_zero, ← hres x hx α]
      exact hβ (f x) ((hL x).2 hx)
    rw [hα, map_zero]
  · intro hP α hα
    refine injective_of_isIso (push R f (fun x => (hL x).1) d) ?_
    rw [map_zero]
    refine hP _ fun y hy => ?_
    obtain ⟨x, rfl⟩ := hsub hy
    have hx : x ∈ L := (hL x).1 hy
    rw [hres x hx α, hα x hx, map_zero]

/-- The inverse of a chart, as a morphism `e.target ⟶ X`. -/
noncomputable def chartInv {F : Type} [TopologicalSpace F] (e : OpenPartialHomeomorph X F) :
    TopCat.of e.target ⟶ X :=
  TopCat.ofHom ⟨e.target.domRestrict e.symm, e.continuousOn_symm.domRestrict⟩

lemma isOpenEmbedding_chartInv {F : Type} [TopologicalSpace F] (e : OpenPartialHomeomorph X F) :
    IsOpenEmbedding (chartInv e) :=
  e.symm.isOpenEmbedding_restrict

lemma chartInv_mem_image_iff {F : Type} [TopologicalSpace F] (e : OpenPartialHomeomorph X F)
    {C : Set F} (hCt : C ⊆ e.target) (y : TopCat.of e.target) :
    chartInv e y ∈ e.symm '' C ↔ y ∈ Subtype.val ⁻¹' C := by
  constructor
  · rintro ⟨c, hc, hcy⟩
    have : c = y.1 := e.symm.injOn (hCt hc) y.2 hcy
    show y.1 ∈ C
    exact this ▸ hc
  · intro hy
    exact ⟨y.1, hy, rfl⟩

lemma isClosed_chart_image [T2Space X] {F : Type} [TopologicalSpace F] (e : OpenPartialHomeomorph X F) {C : Set F} (hC : IsCompact C)
    (hCt : C ⊆ e.target) : IsClosed (e.symm '' C) :=
  (hC.image_of_continuousOn (e.continuousOn_symm.mono hCt)).isClosed

lemma chart_image_subset_range {F : Type} [TopologicalSpace F] (e : OpenPartialHomeomorph X F) {C : Set F}
    (hCt : C ⊆ e.target) : e.symm '' C ⊆ Set.range (chartInv e) := by
  rintro _ ⟨c, hc, rfl⟩; exact ⟨⟨c, hCt hc⟩, rfl⟩

lemma subset_range_incl {F : Type} [TopologicalSpace F] {O C : Set (TopCat.of F)} (hCt : C ⊆ O) :
    C ⊆ Set.range (incl (X := TopCat.of F) O) :=
  fun c hc => ⟨⟨c, hCt hc⟩, rfl⟩

variable [T2Space X] {F : Type} [TopologicalSpace F] [T2Space F]

/-- **Chart transport (CT) of `VanishAbove`.** For a chart `e` of `X` and a compact
`C ⊆ e.target`, `V(C)` in `F` is equivalent to `V(e.symm '' C)` in `X`. -/
theorem vanishAbove_chart_iff (e : OpenPartialHomeomorph X F) {C : Set F} (hC : IsCompact C)
    (hCt : C ⊆ e.target) {d : ℕ} :
    VanishAbove R (TopCat.of F) C d ↔ VanishAbove R X (e.symm '' C) d := by
  have h1 := vanishAbove_iff_of_isOpenEmbedding (R := R) (d := d) (f := incl e.target)
    (L := Subtype.val ⁻¹' C) (L' := C) (isOpenEmbedding_incl e.open_target)
    (fun _ => Iff.rfl) hC.isClosed (subset_range_incl (F := F) hCt)
  have h2 := vanishAbove_iff_of_isOpenEmbedding (R := R) (d := d) (f := chartInv e)
    (L := Subtype.val ⁻¹' C) (L' := e.symm '' C) (isOpenEmbedding_chartInv e)
    (chartInv_mem_image_iff e hCt) (isClosed_chart_image e hC hCt)
    (chart_image_subset_range e hCt)
  exact h1.symm.trans h2

/-- **Chart transport (CT) of `PointInj`.** -/
theorem pointInj_chart_iff (e : OpenPartialHomeomorph X F) {C : Set F} (hC : IsCompact C)
    (hCt : C ⊆ e.target) {d : ℕ} :
    PointInj R (TopCat.of F) C d ↔ PointInj R X (e.symm '' C) d := by
  have h1 := pointInj_iff_of_isOpenEmbedding (R := R) (d := d) (f := incl e.target)
    (L := Subtype.val ⁻¹' C) (L' := C) (isOpenEmbedding_incl e.open_target)
    (fun _ => Iff.rfl) hC.isClosed (subset_range_incl (F := F) hCt)
  have h2 := pointInj_iff_of_isOpenEmbedding (R := R) (d := d) (f := chartInv e)
    (L := Subtype.val ⁻¹' C) (L' := e.symm '' C) (isOpenEmbedding_chartInv e)
    (chartInv_mem_image_iff e hCt) (isClosed_chart_image e hC hCt)
    (chart_image_subset_range e hCt)
  exact h1.symm.trans h2

end Transport

end HSFormal.Newman

end

end _Consolidated_004
