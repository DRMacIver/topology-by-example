/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Layer056
public import HSFormal.Layer059
public import Mathlib.Tactic.Module

/-!
# `HSFormal.Layer068`

DAG-level consolidated bundle of 2 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HSFormal.LTheory.Model.GlueHomotopy
section _Consolidated_001

@[expose] public section

/-!
# Homotopy lemmas for gluing Poincaré pairs

Generic support for `Model/Glue.lean`:

* `transposeHomFamily_conjMap`, `IsSymmHomotopy.conjMap`: `T` commutes with conjugation by a
  chain map; `conjHomotopy_refl_hom`, `transposeHomotopy_conjHomotopy_hom`: the transpose of the
  conjugation homotopy `K^* ψ f + f'^* ψ K` of `K : f ≃ f'` is the other ordering, and
  `conjHomotopy_sub_transpose`: they differ by the boundary of `L = K^* ψ K` (`conjL`).
* `relTopDiff`, `relDualityHomotopy`, `relTopDiffHomotopy`: two relative boundaries differing by
  a boundary `dL - Ld` have homotopic relative duality maps (used to symmetrize the union).
* `transposeHom_relDuality_f_sndX`/`_fstX`: the components `δφ`, `-φ j^*` of `TΨ`.
* `KarSplit.compress`, `isKarEquiv_middle_of_comm`: R2 (middle) for ladders whose row maps
  commute with the Kar idempotents.
* `kar_conjMap`, `kar_conjHomotopy`: Kar compatibility of conjugated homotopies.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex homotopyCofiber
  HSFormal.Compression

noncomputable section

universe v u

variable {V : Type u} [Category.{v} V] [Preadditive V] {J : StrictInvolution V} {N : ℤ}

/-! ### Transposes of conjugated homotopies -/

section TransposeConj

variable {B D U : ChainComplex V ℤ}

/-- `T` commutes with conjugation by a chain map `ι`: `T(ι h ι^*) = ι (T h) ι^*`. -/
lemma transposeHomFamily_conjMap (ι : D ⟶ U) (h : ∀ i k, (dualComplex J N D).X i ⟶ D.X k) :
    transposeHomFamily J N (C := U) (D := U)
        (fun i k ↦ (dualHom J N ι).f i ≫ h i k ≫ ι.f k) =
      fun i k ↦ (dualHom J N ι).f i ≫ transposeHomFamily J N h i k ≫ ι.f k := by
  funext r r'
  simp only [transposeHomFamily, dualHom_f, J.star_comp, J.star_star, bidual_hom_f,
    Linear.units_smul_comp, Linear.comp_units_smul, assoc, f_comp_eqToHom ι (sub_sub_cancel N r')]

/-- Conjugating a symmetric homotopy by a chain map gives a symmetric homotopy. -/
lemma IsSymmHomotopy.conjMap {φ φ' : dualComplex J N D ⟶ D} {H : Homotopy φ φ'}
    (hH : IsSymmHomotopy J N H) (ι : D ⟶ U) :
    IsSymmHomotopy J N ((H.compRight ι).compLeft (dualHom J N ι)) := by
  rw [IsSymmHomotopy, transposeHomotopy_hom] at hH ⊢
  have e : ((H.compRight ι).compLeft (dualHom J N ι)).hom =
      fun i k ↦ (dualHom J N ι).f i ≫ H.hom i k ≫ ι.f k := by
    funext i k; simp
  rw [e, transposeHomFamily_conjMap, hH]

lemma dualHomotopy_compLeft_hom {C : ChainComplex V ℤ} {f g : D ⟶ U} (H : Homotopy f g)
    (e : C ⟶ D) (r r' : ℤ) :
    (dualHomotopy J N (H.compLeft e)).hom r r' =
      (dualHomotopy J N H).hom r r' ≫ (dualHom J N e).f r' := by
  simp [J.star_comp]

lemma dualHomotopy_trans_hom {f g h : D ⟶ U} (H₁ : Homotopy f g) (H₂ : Homotopy g h) (r r' : ℤ) :
    (dualHomotopy J N (H₁.trans H₂)).hom r r' =
      (dualHomotopy J N H₁).hom r r' + (dualHomotopy J N H₂).hom r r' := by
  simp [J.star_add]

variable (ψ : dualComplex J N B ⟶ B) {f f' : B ⟶ U} (K : Homotopy f f')

/-- The conjugation homotopy `f ψ f^* ≃ f' ψ f'^*` of `K : f ≃ f'` (with `ψ` fixed) is
`K^* ψ f + f'^* ψ K` (one of the two orderings). -/
lemma conjHomotopy_refl_hom (i k : ℤ) :
    (conjHomotopy K (Homotopy.refl ψ)).hom i k =
      (dualHomotopy J N K).hom i k ≫ ψ.f k ≫ f.f k + (dualHom J N f').f i ≫ ψ.f i ≫ K.hom i k := by
  simp [conjHomotopy, Homotopy.comp]

/-- The transpose of the conjugation homotopy is the other ordering `f^* ψ K + K^* ψ f'`. -/
lemma transposeHomotopy_conjHomotopy_hom (hψ : IsStrictSymm J N ψ) (i k : ℤ) :
    (transposeHomotopy J N (conjHomotopy K (Homotopy.refl ψ))).hom i k =
      (dualHom J N f).f i ≫ ψ.f i ≫ K.hom i k + (dualHomotopy J N K).hom i k ≫ ψ.f k ≫ f'.f k := by
  have hψ' (r : ℤ) : (dualHom J N ψ).f r ≫ (bidual J N B).hom.f r = ψ.f r := by
    rw [← comp_f]; exact congrArg (fun φ ↦ φ.f r) hψ
  have hf' : (dualHom J N (dualHom J N f')).f k ≫ (bidual J N U).hom.f k =
      (bidual J N B).hom.f k ≫ f'.f k := by
    rw [← comp_f, dualHom_dualHom_comp_bidual_hom, comp_f]
  simp only [transposeHomotopy, Homotopy.compRight_hom, conjHomotopy, Homotopy.comp,
    dualHomotopy_trans_hom, dualHomotopy_compRight_hom, dualHomotopy_compLeft_hom, add_comp,
    assoc, dualHomotopy_dualHomotopy_hom_comp, comp_f, dualHom_comp, hf']
  simp only [Homotopy.refl, Homotopy.ofEq, dualHomotopy_hom, Pi.zero_apply, J.star_zero,
    smul_zero, zero_comp, comp_zero, zero_add, ← assoc, hψ']

/-- The second-order homotopy `L = K^* ψ K` between the two orderings of the conjugation
homotopy. -/
def conjL (i k : ℤ) : (dualComplex J N U).X i ⟶ U.X k :=
  (dualHomotopy J N K).hom i (i + 1) ≫ ψ.f (i + 1) ≫ K.hom (i + 1) k

/-- The two orderings of the conjugation homotopy differ by the boundary `dL - Ld` of
`L = K^* ψ K`. -/
lemma conjHomotopy_sub_transpose (hψ : IsStrictSymm J N ψ) (i i₀ i₁ i₂ : ℤ) (h₀ : i₀ + 1 = i)
    (h₁ : i + 1 = i₁) (h₂ : i₁ + 1 = i₂) :
    (conjHomotopy K (Homotopy.refl ψ)).hom i i₁ -
        (transposeHomotopy J N (conjHomotopy K (Homotopy.refl ψ))).hom i i₁ =
      conjL ψ K i i₂ ≫ U.d i₂ i₁ - (dualComplex J N U).d i i₀ ≫ conjL ψ K i₀ i₁ := by
  subst h₀ h₁ h₂
  rw [conjHomotopy_refl_hom, transposeHomotopy_conjHomotopy_hom ψ K hψ]
  have cK := homotopy_comm K (i₀ + 1 + 1) (i₀ + 1) (i₀ + 1 + 1 + 1) (by simp) (by simp)
  have cD := homotopy_comm (dualHomotopy J N K) (i₀ + 1) i₀ (i₀ + 1 + 1) (by simp) (by simp)
  have cψ : (dualComplex J N B).d (i₀ + 1 + 1) (i₀ + 1) ≫ ψ.f (i₀ + 1) =
      ψ.f (i₀ + 1 + 1) ≫ B.d (i₀ + 1 + 1) (i₀ + 1) := (ψ.comm _ _).symm
  rw [cK, cD]
  simp only [conjL, add_comp, comp_add, assoc, reassoc_of% cψ]
  abel

end TransposeConj

/-! ### Changing the relative boundary by a second-order homotopy -/

section RelTopDiff

variable {C D : ChainComplex V ℤ} {j : C ⟶ D} {φ : dualComplex J N C ⟶ C}
  (H₁ H₂ : Homotopy (dualHom J N j ≫ φ ≫ j) 0)

/-- The difference `δφ₁ - δφ₂` of two relative boundaries is a chain map
`D^{N+1-*} ⟶ D`. -/
def relTopDiff : dualComplex J (N + 1) D ⟶ D where
  f r := relTop H₁ r - relTop H₂ r
  comm' r r' h := by
    rw [sub_comp, relTop_comm H₁ r r' h, relTop_comm H₂ r r' h, comp_sub]
    abel

@[simp]
lemma relTopDiff_f (r : ℤ) : (relTopDiff H₁ H₂).f r = relTop H₁ r - relTop H₂ r := rfl

variable [HasBinaryBiproducts V]

lemma relDuality_eq_add :
    relDuality H₁ = relDuality H₂ + dualHom J (N + 1) (inr j) ≫ relTopDiff H₁ H₂ := by
  ext r
  simp only [relDuality_f, add_f_apply, comp_f, dualHom_f, inr_f, relTopDiff_f, comp_sub]
  abel

/-- Relative boundaries whose difference is null-homotopic have homotopic relative duality
maps. -/
def relDualityHomotopy (hΔ : Homotopy (relTopDiff H₁ H₂) 0) :
    Homotopy (relDuality H₁) (relDuality H₂) :=
  homotopyCongr ((Homotopy.refl (relDuality H₂)).add (hΔ.compLeft (dualHom J (N + 1) (inr j))))
    (relDuality_eq_add H₁ H₂).symm (by simp)

omit [HasBinaryBiproducts V] in
/-- If `δφ₁ - δφ₂ = dL - Ld` for a degree-two family `L`, then `δφ₁ - δφ₂ ≃ 0` as chain maps
`D^{N+1-*} ⟶ D`. -/
def relTopDiffHomotopy (L : ∀ i k, (dualComplex J N D).X i ⟶ D.X k)
    (hL : ∀ i i₀ i₁ i₂, i₀ + 1 = i → i + 1 = i₁ → i₁ + 1 = i₂ →
      H₁.hom i i₁ - H₂.hom i i₁ = L i i₂ ≫ D.d i₂ i₁ - (dualComplex J N D).d i i₀ ≫ L i₀ i₁) :
    Homotopy (relTopDiff H₁ H₂) 0 :=
  homotopyCongr (Homotopy.nullHomotopy' fun r r' _ ↦
    (D.XIsoOfEq (by omega : N + 1 - r = N - (r - 1))).hom ≫ L (r - 1) r') (by
      ext r
      rw [Homotopy.nullHomotopicMap'_f (down_rel_succ r) (down_rel_pred r)]
      have h := hL (r - 1) (r - 1 - 1) r (r + 1) (by omega) (by omega) (by omega)
      have e := XIsoOfEq_star_d (J := J) D (by omega : N + 1 - (r - 1) = N - (r - 1 - 1))
        (by omega : N + 1 - r = N - (r - 1))
      simp only [relTopDiff_f, relTop]
      rw [← comp_sub, h]
      simp only [comp_sub, Linear.units_smul_comp, Linear.comp_units_smul,
        reassoc_of% e]
      rw [show (r - 1).negOnePow = -r.negOnePow by rw [Int.negOnePow_sub, Int.negOnePow_one]; simp]
      simp only [Units.neg_smul, sub_neg_eq_add, assoc]
      abel) rfl

end RelTopDiff

variable [HasBinaryBiproducts V]

/-! ### The transpose of a relative duality map -/

section TransposeRelDuality

variable {C D : ChainComplex V ℤ} {j : C ⟶ D} {φ : dualComplex J N C ⟶ C}
  (H : Homotopy (dualHom J N j ≫ φ ≫ j) 0)

@[reassoc]
lemma eqToHom_sndX {a b : ℤ} (h : a = b) (h' : (cone j).X a = (cone j).X b) :
    eqToHom h' ≫ sndX j b = sndX j a ≫ eqToHom (congrArg D.X h) := by
  subst h; simp

@[reassoc]
lemma eqToHom_fstX {a b a' b' : ℤ} (h : a = b) (h' : (cone j).X a = (cone j).X b)
    (ha : (ComplexShape.down ℤ).Rel a a') (hb : (ComplexShape.down ℤ).Rel b b') :
    eqToHom h' ≫ fstX j b b' hb =
      fstX j a a' ha ≫ eqToHom (congrArg C.X (by simp at ha hb; omega : a' = b')) := by
  subst h
  obtain rfl : a' = b' := by simp at ha hb; omega
  simp

lemma star_relDuality_f (r : ℤ) :
    J.star ((relDuality H).f r) = J.star (relTop H r) ≫ inrX j (N + 1 - r) +
      (r + 1).negOnePow • J.star (j.f r) ≫ J.star (φ.f r) ≫ inlX j (N - r) (N + 1 - r)
        (down_rel_sub N r) := by
  simp [J.star_add, J.star_comp]

/-- The `D`-component of the transposed relative duality map is `δφ` (by `T δφ = δφ`). -/
lemma transposeHom_relDuality_f_sndX (hH : IsSymmHomotopy J N H) (r : ℤ) :
    (transposeHom J (N + 1) (relDuality H)).f r ≫ sndX j r = relTop H r := by
  rw [transposeHom_f, Linear.units_smul_comp, assoc, eqToHom_sndX (sub_sub_cancel (N + 1) r),
    star_relDuality_f]
  simp only [add_comp, assoc, inrX_sndX_assoc, Linear.units_smul_comp, inlX_sndX_assoc, zero_comp,
    comp_zero, smul_zero, add_zero]
  exact relTop_transpose H hH r

omit [HasBinaryBiproducts V] in
lemma XIsoOfEq_star_j_star_φ {a b m : ℤ} (h : a = b) (e₁ : C.X (N - b) = C.X m)
    (e₂ : C.X (N - a) = C.X m) :
    (D.XIsoOfEq h).hom ≫ J.star (j.f b) ≫ J.star (φ.f b) ≫ eqToHom e₁ =
      J.star (j.f a) ≫ J.star (φ.f a) ≫ eqToHom e₂ := by
  subst h; simp

/-- The `ΣC`-component of the transposed relative duality map is `-φ j^*`. -/
lemma transposeHom_relDuality_f_fstX (hφ : IsStrictSymm J N φ) (r : ℤ) :
    (transposeHom J (N + 1) (relDuality H)).f r ≫ fstX j r (r - 1) (down_rel_pred r) =
      -((D.XIsoOfEq (by omega : N + 1 - r = N - (r - 1))).hom ≫ J.star (j.f (N - (r - 1))) ≫
        φ.f (r - 1)) := by
  rw [transposeHom_f, Linear.units_smul_comp, assoc,
    eqToHom_fstX (sub_sub_cancel (N + 1) r) _ (down_rel_sub N (N + 1 - r)), star_relDuality_f]
  simp only [add_comp, assoc, inrX_fstX_assoc, zero_comp, comp_zero, zero_add,
    Linear.units_smul_comp, inlX_fstX_assoc]
  have hφ' := congrArg (fun ψ ↦ ψ.f (r - 1)) hφ
  simp only [transposeHom_f] at hφ'
  rw [← hφ', Linear.comp_units_smul, Linear.comp_units_smul,
    XIsoOfEq_star_j_star_φ (e₂ := congrArg C.X (by omega)),
    smul_smul, ← Int.negOnePow_add, ← Units.neg_smul, ← Int.negOnePow_succ]
  congr 1
  exact negOnePow_eq_of_eq (N + 1 - r) (by ring)

/-- The relative duality map of a Kar relative boundary is a Kar morphism. -/
lemma relDuality_kar {pB : C ⟶ C} {pD : D ⟶ D} (hpD : pD ≫ pD = pD) (h : pB ≫ j = j ≫ pD)
    (hj : j ≫ pD = j) (hφ : dualHom J N pB ≫ φ = φ)
    (hH : ∀ r r', (dualHom J N pD).f r ≫ H.hom r r' ≫ pD.f r' = H.hom r r') :
    dualHom J (N + 1) (coneMap pB pD h) ≫ relDuality H ≫ pD = relDuality H := by
  have hL (r r' : ℤ) : (dualHom J N pD).f r ≫ H.hom r r' = H.hom r r' := by
    conv_lhs => rw [← hH]
    rw [← assoc, ← comp_f, ← dualHom_comp, hpD, hH]
  have hR (r r' : ℤ) : H.hom r r' ≫ pD.f r' = H.hom r r' := by
    conv_lhs => rw [← hH]
    rw [assoc, assoc, ← comp_f, hpD, hH]
  have hj' (r : ℤ) : j.f r ≫ pD.f r = j.f r := by rw [← comp_f, hj]
  rw [← assoc, dualHom_coneMap_comp_relDuality h H hφ hL]
  ext r
  simp [relTop, hR, hj']

omit [HasBinaryBiproducts V] in
/-- The transpose of a Kar morphism `(C^{N-*}, e^*) ⟶ (D, e')` is a Kar morphism. -/
lemma transposeHom_kar {X Y : ChainComplex V ℤ} {e : X ⟶ X} {e' : Y ⟶ Y}
    {f : dualComplex J N X ⟶ Y} (hf : dualHom J N e ≫ f ≫ e' = f) :
    dualHom J N e' ≫ transposeHom J N f ≫ e = transposeHom J N f := by
  rw [← transposeHom_comp, hf]

end TransposeRelDuality

/-! ### R2 (middle) for maps commuting with the idempotents -/

section CompressSplit

variable {K M Q K' M' Q' : ChainComplex V ℤ} {eK : K ⟶ K} {eM : M ⟶ M} {eQ : Q ⟶ Q}
  {eK' : K' ⟶ K'} {eM' : M' ⟶ M'} {eQ' : Q' ⟶ Q'} {i : K ⟶ M} {q : M ⟶ Q} {i' : K' ⟶ M'}
  {q' : M' ⟶ Q'}

omit [HasBinaryBiproducts V] in
/-- Compressing the maps of a Kar split sequence whose maps commute with the idempotents. -/
def KarSplit.compress (S : KarSplit eK eM eQ i q) (heK : eK ≫ eK = eK) (heM : eM ≫ eM = eM)
    (heQ : eQ ≫ eQ = eQ) (hq : eM ≫ q = q ≫ eQ) : KarSplit eK eM eQ (eK ≫ i) (eM ≫ q) where
  t := S.t
  s := S.s
  t_kar := S.t_kar
  s_kar := S.s_kar
  it n := by rw [comp_f, assoc, S.it, idem_f heK]
  sq n := by
    have : S.s n ≫ eM.f n = S.s n := by rw [← S.s_kar n]; simp [idem_f heM]
    rw [comp_f, reassoc_of% this, S.sq]
  total n := by
    have h₁ : S.t n ≫ eK.f n = S.t n := by rw [← S.t_kar n]; simp [idem_f heK]
    have h₂ : eQ.f n ≫ S.s n = S.s n := by rw [← S.s_kar n]; simp [idem_f_assoc heQ]
    have h₃ : eM.f n ≫ q.f n = q.f n ≫ eQ.f n := by rw [← comp_f, hq, comp_f]
    simp only [comp_f, assoc, reassoc_of% h₁, reassoc_of% h₃, h₂, S.total]

variable [HasFiniteBiproducts V]

omit [HasBinaryBiproducts V] in
/-- **R2, middle, in `Kar V`**, for maps of the rows commuting with the idempotents. -/
theorem isKarEquiv_middle_of_comm (heK : eK ≫ eK = eK) (heM : eM ≫ eM = eM)
    (heQ : eQ ≫ eQ = eQ) (heK' : eK' ≫ eK' = eK') (heM' : eM' ≫ eM' = eM')
    (heQ' : eQ' ≫ eQ' = eQ') (hi : eK ≫ i = i ≫ eM) (hq : eM ≫ q = q ≫ eQ)
    (hi' : eK' ≫ i' = i' ≫ eM') (hq' : eM' ≫ q' = q' ≫ eQ') (S : KarSplit eK eM eQ i q)
    (S' : KarSplit eK' eM' eQ' i' q') {l : K ⟶ K'} {m : M ⟶ M'} {r : Q ⟶ Q'}
    (hl : eK ≫ l ≫ eK' = l) (hm : eM ≫ m ≫ eM' = m) (hr : eQ ≫ r ≫ eQ' = r)
    (h₁ : i ≫ m = l ≫ i') (h₂ : q ≫ r = m ≫ q') (el : IsKarEquiv eK eK' l)
    (er : IsKarEquiv eQ eQ' r) : IsKarEquiv eM eM' m := by
  have kar_of_comm {X Y : ChainComplex V ℤ} {e : X ⟶ X} {e' : Y ⟶ Y} {f : X ⟶ Y}
      (he : e ≫ e = e) (he' : e' ≫ e' = e') (h : e ≫ f = f ≫ e') : e ≫ (e ≫ f) ≫ e' = e ≫ f := by
    rw [assoc, ← h, reassoc_of% he, reassoc_of% he]
  refine isKarEquiv_middle heK heM heQ heK' heM' heQ' (kar_of_comm heK heM hi)
    (kar_of_comm heM heQ hq) (kar_of_comm heK' heM' hi') (kar_of_comm heM' heQ' hq')
    (S.compress heK heM heQ hq) (S'.compress heK' heM' heQ' hq') hl hm hr ?_ ?_ el er
  · rw [assoc, h₁]
    simp only [← assoc, kar_left heK hl, kar_right heK' hl]
  · rw [assoc, h₂]
    simp only [← assoc, kar_left heM hm, kar_right heM' hm]

end CompressSplit

/-! ### Kar compatibility of conjugated homotopies -/

section KarConj

variable {B D U : ChainComplex V ℤ}

omit [HasBinaryBiproducts V] in
lemma kar_conjMap {pD : D ⟶ D} {pU : U ⟶ U} (ι : D ⟶ U) (hι : ι ≫ pU = pD ≫ ι)
    {φ φ' : dualComplex J N D ⟶ D} (H : Homotopy φ φ')
    (hH : ∀ r r', (dualHom J N pD).f r ≫ H.hom r r' ≫ pD.f r' = H.hom r r') (r r' : ℤ) :
    (dualHom J N pU).f r ≫ ((H.compRight ι).compLeft (dualHom J N ι)).hom r r' ≫ pU.f r' =
      ((H.compRight ι).compLeft (dualHom J N ι)).hom r r' := by
  have h₁ : (dualHom J N pU).f r ≫ (dualHom J N ι).f r =
      (dualHom J N ι).f r ≫ (dualHom J N pD).f r := by
    rw [← comp_f, ← dualHom_comp, hι, dualHom_comp, comp_f]
  have h₂ : ι.f r' ≫ pU.f r' = pD.f r' ≫ ι.f r' := by rw [← comp_f, hι, comp_f]
  simp only [Homotopy.compLeft_hom, Homotopy.compRight_hom, assoc, h₂, reassoc_of% h₁]
  rw [← assoc (H.hom r r'), ← assoc ((dualHom J N pD).f r), hH]

omit [HasBinaryBiproducts V] in
lemma kar_conjHomotopy {pB : B ⟶ B} {pU : U ⟶ U} {f f' : B ⟶ U} (K : Homotopy f f')
    (hK : ∀ i k, K.hom i k ≫ pU.f k = pB.f i ≫ K.hom i k) (hf : f ≫ pU = f) (hf' : f' ≫ pU = f')
    (ψ : dualComplex J N B ⟶ B) (hψ : dualHom J N pB ≫ ψ = ψ) (hψ' : ψ ≫ pB = ψ) (r r' : ℤ) :
    (dualHom J N pU).f r ≫ (conjHomotopy K (Homotopy.refl ψ)).hom r r' ≫ pU.f r' =
      (conjHomotopy K (Homotopy.refl ψ)).hom r r' := by
  have h₁ : (dualHom J N pU).f r ≫ (dualHomotopy J N K).hom r r' =
      (dualHomotopy J N K).hom r r' ≫ (dualHom J N pB).f r' := by
    simp only [dualHom_f, dualHomotopy_hom, Linear.comp_units_smul, Linear.units_smul_comp,
      ← J.star_comp, hK]
  have h₂ : (dualHom J N pU).f r ≫ (dualHom J N f').f r = (dualHom J N f').f r := by
    rw [← comp_f, ← dualHom_comp, hf']
  have h₃ (k : ℤ) : (dualHom J N pB).f k ≫ ψ.f k = ψ.f k := by rw [← comp_f, hψ]
  have h₄ (k : ℤ) : ψ.f k ≫ pB.f k = ψ.f k := by rw [← comp_f, hψ']
  have h₅ (k : ℤ) : f.f k ≫ pU.f k = f.f k := by rw [← comp_f, hf]
  have h₃' (k : ℤ) {Z : V} (x : B.X k ⟶ Z) : (dualHom J N pB).f k ≫ ψ.f k ≫ x = ψ.f k ≫ x := by
    rw [← assoc, h₃]
  simp only [conjHomotopy_refl_hom, add_comp, comp_add, assoc, h₅, hK, reassoc_of% h₄,
    reassoc_of% h₁, reassoc_of% h₂, h₃']

end KarConj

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
