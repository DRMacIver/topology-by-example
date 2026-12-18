/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Layer106

/-!
# `HSFormal.Layer109`

DAG-level consolidated bundle of 2 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HSFormal.LTheory.Model.UnionRelNull
section _Consolidated_001

@[expose] public section

/-!
# The U-turn null-cobordism

For pairs `X` on `Q = B ⊕ -B` and `Z` on `-B`, the U-turn `W' = D_X ∪_{C_Q} D_Z` is a
null-cobordism of `(X ∪ (Z ⊕ -Z)) ⊕ -(X ∪ Cyl)` (`UTurn.nullPair`), so that
`[X ∪ (Z ⊕ -Z)] = [X ∪ Cyl]` in `Lconc` (`UTurn.cls_union_uturn`): the class of
`X ∪ (Z ⊕ -Z)` does not depend on `Z`.

The relative duality map is a Kar equivalence:
* with the transposed boundary structure `φᵀ_∂`, by **P2** (`KarSplit.isKarEquiv_relDuality`)
  and the `λ`-ladder (`Model/UnionRelLadder.lean`);
* with the symmetrized structure `φ_∂`, by transport along `φ_∂ ≃ φᵀ_∂` (`UTurn.Wd`), whose
  pushforward `j^* W j` vanishes (`UTurn.jj_Wd_jj`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex homotopyCofiber
  HSFormal.Compression

noncomputable section

attribute [local implicit_reducible] PairOn.toPair SymPair.neg SymPair.toPairOn PairOn.union PairOn.glue
  SymPair.closedOfIsZero IsStrictSymm PairOn.sum SymPoincare.HomotopyIsometry.cylinder

universe v u

variable {V : Type u} [Category.{v} V] [Preadditive V] {J : StrictInvolution V} {N : ℤ}

variable [HasBinaryBiproducts V] [HasFiniteBiproducts V] [Linear ℚ V]

namespace UTurn

open _root_.HSFormal.LTheory.Union

variable {B : SymPoincare J N} {b : ∀ r, BinaryBicone (B.C.X r) (B.C.X r)} (Z : PairOn B.neg)
  (X : PairOn (Q b))

/-! ### Idempotents and Kar conditions -/

omit [HasFiniteBiproducts V] [Linear ℚ V] in
lemma pSW_idem : pSW Z X ≫ pSW Z X = pSW Z X := by
  ext n : 1
  apply biprod.hom_ext' <;> simp [pSW]

omit [Linear ℚ V] in
lemma pW_idem : pW Z X ≫ pW Z X = pW Z X := coneMap_idem _ (Q b).p_idem (pSW_idem Z X)

omit [HasFiniteBiproducts V] [Linear ℚ V] in
lemma pBc_idem : pBc b Z ≫ pBc b Z = pBc b Z := by
  refine coneMap_idem _ (Q b).p_idem ?_
  ext n : 1
  apply biprod.hom_ext' <;> simp [pSB]

omit [HasFiniteBiproducts V] [Linear ℚ V] in
lemma pcX_idem : pcX X ≫ pcX X = pcX X := coneMap_idem _ (Q b).p_idem X.pD_idem

omit [HasFiniteBiproducts V] [Linear ℚ V] in
lemma pcZ_idem : pcZ Z ≫ pcZ Z = pcZ Z := coneMap_idem _ B.neg.p_idem Z.pD_idem

omit [Linear ℚ V] in
lemma iK_kar : X.pD ≫ iK Z X ≫ pK Z X = iK Z X := by
  ext n
  simp only [homotopyCofiber_X, SymPoincare.neg_C, iK, assoc, PairOn.pD_idem'_assoc, comp_f,
      sumComplex_X, sumInl_f, BinaryBiproduct.bicone_inl, inr_f, inrX_coneMap_f, pSK, add_f_apply,
      sumFst_f, BinaryBiproduct.bicone_fst, sumSnd_f, BinaryBiproduct.bicone_snd, sumInr_f,
      BinaryBiproduct.bicone_inr, add_comp, comp_add, BinaryBicone.inl_fst_assoc,
      BinaryBicone.inl_snd_assoc, zero_comp, add_zero, PairOn.pD_idem', idem_f_assoc]

omit [Linear ℚ V] in
lemma qK_kar : pK Z X ≫ qK Z X ≫ pBc b Z = qK Z X := by
  rw [qK, coneMap_comp, coneMap_comp]
  apply coneMap_ext'
  · simp only [SymPoincare.neg_C, comp_add, add_comp, assoc, sumInl_sumFst_assoc,
      SymPoincare.p_idem_assoc, sumInr_sumFst_assoc, zero_comp, comp_zero, add_zero,
      sumInl_sumSnd_assoc, sumInr_sumSnd_assoc, zero_add]
  · ext n : 1
    apply biprod.hom_ext'
    · simp only [sumComplex_X, pSK, assoc, add_comp, sumInl_sumSnd_assoc, zero_comp, comp_zero,
        sumInr_sumSnd_assoc, zero_add, comp_f, sumSnd_f, BinaryBiproduct.bicone_snd, pSB_idem_f,
        BinaryBicone.inl_snd_assoc]
    · apply biprod.hom_ext' <;> simp [pSK, pSB]

omit [Linear ℚ V] in
lemma ιZk_kar : Z.pD ≫ ιZk Z X ≫ pW Z X = ιZk Z X := by
  ext n
  simp only [homotopyCofiber_X, SymPoincare.neg_C, ιZk, assoc, PairOn.pD_idem'_assoc, comp_f,
      sumComplex_X, sumInr_f, BinaryBiproduct.bicone_inr, inr_f, inrX_coneMap_f, pSW, add_f_apply,
      sumFst_f, BinaryBiproduct.bicone_fst, sumInl_f, BinaryBiproduct.bicone_inl, sumSnd_f,
      BinaryBiproduct.bicone_snd, add_comp, comp_add, BinaryBicone.inr_fst_assoc, zero_comp,
      BinaryBicone.inr_snd_assoc, zero_add, PairOn.pD_idem', idem_f_assoc]

omit [Linear ℚ V] in
lemma πW_kar : pW Z X ≫ πW Z X ≫ pcX X = πW Z X := by
  rw [πW, coneMap_comp, coneMap_comp]
  apply coneMap_ext'
  · simp only [SymPoincare.neg_C, comp_add, add_comp, assoc, sumInl_sumFst_assoc,
      SymPoincare.p_idem_assoc, sumInr_sumFst_assoc, zero_comp, comp_zero, add_zero,
      sumInl_sumSnd_assoc, sumInr_sumSnd_assoc, zero_add]
  · ext n : 1
    apply biprod.hom_ext' <;> simp [pSW]

omit [HasFiniteBiproducts V] [Linear ℚ V] in
lemma c_kar : pcZ Z ≫ c Z ≫ pBc b Z = c Z := by
  rw [c, coneMap_comp, coneMap_comp]
  apply coneMap_ext'
  · simp only [SymPoincare.neg, SymPoincare.neg_C, c₀, comp_add, sub_comp, sumInl_sumFst_assoc,
      sumInr_sumFst_assoc, zero_comp, sub_zero, sumInl_sumSnd_assoc, sumInr_sumSnd_assoc, zero_sub,
      add_comp, assoc, SymPoincare.p_idem_assoc, neg_comp, comp_zero, neg_zero, add_zero, zero_add,
      comp_neg]
  · ext n : 1
    simp only [sumComplex_X, c₁, pSB, comp_add, assoc, sumInl_sumFst_assoc, PairOn.pD_idem'_assoc,
        sumInl_sumSnd_assoc, zero_comp, comp_zero, add_zero, comp_f, sumInl_f,
        BinaryBiproduct.bicone_inl]

omit [HasFiniteBiproducts V] [Linear ℚ V] in
lemma relDuality_Z_kar :
    dualHom J (N + 1) (pcZ Z) ≫ relDuality Z.δφ ≫ Z.pD = relDuality Z.δφ :=
  relDuality_kar Z.δφ Z.pD_idem _ Z.j_comp_pD B.neg.dualHom_p_comp_φ Z.δφ_kar

omit [HasFiniteBiproducts V] [Linear ℚ V] in
lemma relDuality_X_kar :
    dualHom J (N + 1) (pcX X) ≫ relDuality X.δφ ≫ X.pD = relDuality X.δφ :=
  relDuality_kar X.δφ X.pD_idem _ X.j_comp_pD (Q b).dualHom_p_comp_φ X.δφ_kar

omit [HasFiniteBiproducts V] [Linear ℚ V] in
lemma lL_kar : dualHom J (N + 1) (pBc b Z) ≫ lL Z ≫ Z.pD = lL Z := by
  have h1 : c Z ≫ pBc b Z = c Z := kar_right (pBc_idem Z) (c_kar Z)
  have h2 : relDuality Z.δφ ≫ Z.pD = relDuality Z.δφ := kar_right Z.pD_idem (relDuality_Z_kar Z)
  simp only [lL, assoc]
  rw [← assoc (dualHom J (N + 1) (pBc b Z)), ← dualHom_comp, h1, h2]

omit [HasFiniteBiproducts V] [Linear ℚ V] in
lemma TΨ_kar : dualHom J (N + 1) X.pD ≫ TΨ X ≫ pcX X = TΨ X :=
  transposeHom_kar (relDuality_X_kar X)

omit [HasFiniteBiproducts V] [Linear ℚ V] in
/-- `l = c^* Ψ_Z` is a Kar equivalence. -/
lemma isKarEquiv_lL : IsKarEquiv (dualHom J (N + 1) (pBc b Z)) Z.pD (lL Z) :=
  (isKarEquiv_c Z).dualHom.comp Z.poincare (dualHom_idem (pBc_idem Z)) (dualHom_idem (pcZ_idem Z))
    Z.pD_idem

omit [HasFiniteBiproducts V] [Linear ℚ V] in
/-- `TΨ_X` is a Kar equivalence. -/
lemma isKarEquiv_TΨ : IsKarEquiv (dualHom J (N + 1) X.pD) (pcX X) (TΨ X) :=
  X.poincare.transposeHom (pcX_idem X) X.pD_idem

/-- **The middle map `λ` is a Kar equivalence** (the `λ`-ladder). -/
theorem isKarEquiv_lamT : IsKarEquiv (dualHom J (N + 1) (pK Z X)) (pW Z X) (lamT Z X) :=
  isKarEquiv_middle (dualHom_idem (pBc_idem Z)) (dualHom_idem (pK_idem Z X))
    (dualHom_idem X.pD_idem) Z.pD_idem (pW_idem Z X) (pcX_idem X) (dualHom_kar (qK_kar Z X))
    (dualHom_kar (iK_kar Z X)) (ιZk_kar Z X) (πW_kar Z X) ((splitK Z X).dual J (N + 1))
    (splitW Z X) (lL_kar Z) (KarSplit.lam_kar _ _ _ (pW_idem Z X) (jj_kar Z X) _ _) (TΨ_kar X)
    (left_square Z X) (right_square Z X) (isKarEquiv_lL Z) (isKarEquiv_TΨ X)

/-! ### P2: Poincaré duality with the transposed structure -/

omit [Linear ℚ V] in
lemma pK_kK_kar_a : pK Z X ≫ ka Z X ≫ Glue.pU (σ (Q b)) X (uturn b Z) = ka Z X := by
  rw [ka, coneMap_comp, coneMap_comp]
  apply coneMap_ext'
  · simp only [SymPoincare.neg_C, comp_add, add_comp, assoc, sumInl_sumFst_assoc,
      SymPoincare.p_idem_assoc, sumInr_sumFst_assoc, zero_comp, comp_zero, add_zero,
      sumInl_sumSnd_assoc, sumInr_sumSnd_assoc, zero_add]
  · ext n : 1
    apply biprod.hom_ext'
    · simp only [sumComplex_X, pSK, nka, Glue.pS, comp_add, add_comp, assoc, sumInl_sumFst_assoc,
        PairOn.pD_idem'_assoc, sumInr_sumFst_assoc, zero_comp, comp_zero, add_zero,
        sumInl_sumSnd_assoc, sumInr_sumSnd_assoc, zero_add, add_f_apply, comp_f, sumFst_f,
        BinaryBiproduct.bicone_fst, sumInl_f, BinaryBiproduct.bicone_inl, sumSnd_f,
        BinaryBiproduct.bicone_snd, sumInr_f, BinaryBiproduct.bicone_inr,
        BinaryBicone.inl_fst_assoc, BinaryBicone.inl_snd_assoc]
    · apply biprod.hom_ext' <;> simp [pSK, pSB, nka, Glue.pS, mB, inrD, comp_sub, sub_comp]
      all_goals rfl

lemma pK_kK_kar_b : pK Z X ≫ kb Z X ≫ Glue.pU (σ (Q b)) X (cyl b) = kb Z X := by
  rw [kb, coneMap_comp, coneMap_comp]
  apply coneMap_ext'
  · simp only [SymPoincare.neg_C, neg_add_rev, comp_add, add_comp, neg_comp, assoc,
      sumInr_sumFst_assoc, zero_comp, comp_zero, neg_zero, sumInl_sumFst_assoc,
      SymPoincare.p_idem_assoc, zero_add, sumInr_sumSnd_assoc, sumInl_sumSnd_assoc, add_zero,
      comp_neg]
    abel
  · ext n : 1
    apply biprod.hom_ext'
    · simp only [sumComplex_X, pSK, nkb, neg_add_rev, Glue.pS, comp_add, add_comp, neg_comp, assoc,
        sumInr_sumFst_assoc, zero_comp, comp_zero, neg_zero, sumInl_sumFst_assoc,
        PairOn.pD_idem'_assoc, zero_add, sumInr_sumSnd_assoc, sumInl_sumSnd_assoc, add_zero,
        comp_neg, add_f_apply, neg_f_apply, comp_f, sumFst_f, BinaryBiproduct.bicone_fst, sumInl_f,
        BinaryBiproduct.bicone_inl, sumSnd_f, BinaryBiproduct.bicone_snd, sumInr_f,
        BinaryBiproduct.bicone_inr, BinaryBicone.inl_fst_assoc, BinaryBicone.inl_snd_assoc]
    · apply biprod.hom_ext' <;> simp [pSK, pSB, nkb, Glue.pS, cyl_pD]

lemma inl_bd_p : sumInl (bb Z X) ≫ (bd Z X).p =
    Glue.pU (σ (Q b)) X (uturn b Z) ≫ sumInl (bb Z X) := by
  ext n : 1; exact inl_bd_p_f Z X n

lemma inr_bd_p : sumInr (bb Z X) ≫ (bd Z X).p = Glue.pU (σ (Q b)) X (cyl b) ≫ sumInr (bb Z X) := by
  ext n : 1; exact inr_bd_p_f Z X n

lemma kK_kar : pK Z X ≫ kK Z X ≫ (bd Z X).p = kK Z X := by
  simp (config := {proj := false}) only [kK, add_comp, comp_add, assoc, inl_bd_p, inr_bd_p]
  rw [reassoc_of% (pK_kK_kar_a Z X), reassoc_of% (pK_kK_kar_b Z X)]

lemma dualHom_bd_p_phiD : dualHom J (N + 1) (bd Z X).p ≫ phiD Z X = phiD Z X := by
  have ha : dualHom J (N + 1) (bd Z X).p ≫ dualHom J (N + 1) (sumInl (bb Z X)) =
      dualHom J (N + 1) (sumInl (bb Z X)) ≫
        dualHom J (N + 1) (Glue.pU (σ (Q b)) X (uturn b Z)) := by
    rw [← dualHom_comp, inl_bd_p, dualHom_comp]
  have hb : dualHom J (N + 1) (bd Z X).p ≫ dualHom J (N + 1) (sumInr (bb Z X)) =
      dualHom J (N + 1) (sumInr (bb Z X)) ≫ dualHom J (N + 1) (Glue.pU (σ (Q b)) X (cyl b)) := by
    rw [← dualHom_comp, inr_bd_p, dualHom_comp]
  rw [phiD, comp_sub, reassoc_of% ha, reassoc_of% hb, reassoc_of% (phiT_kar X (uturn b Z)),
    reassoc_of% (phiT_kar X (cyl b))]

/-- **P2 + the `λ`-ladder**: the U-turn is Poincaré for the transposed boundary structure. -/
theorem poincareT : IsKarEquiv (dualHom J (N + 1 + 1) (coneMap (bd Z X).p (pW Z X)
    (comm_of_kar (bd Z X).p_idem (pW_idem Z X) (jj_kar Z X)))) (pW Z X)
    (relDuality (Homotopy.ofEq (jj_phiD_jj Z X))) :=
  (split Z X).isKarEquiv_relDuality (pK_idem Z X) (bd Z X).p_idem (pW_idem Z X) (kK_kar Z X)
    (jj_kar Z X) (phiD Z X) (jj_phiD_jj Z X) _ (dualHom_bd_p_phiD Z X) _ (fun _ _ ↦ rfl)
    (isKarEquiv_lamT Z X)

/-! ### Transport to the symmetrized structure -/

lemma sandL_eq (x y : ℤ) :
    (dualHom J N (fa Z X)).f x ≫ L X (uturn b Z) x y ≫ (fa Z X).f y =
      (dualHom J N (fb Z X)).f x ≫ L X (cyl b) x y ≫ (fb Z X).f y := by
  simp only [L, conjL, Linear.smul_comp, Linear.comp_smul, dualHomotopy_hom, dualHom_f, assoc,
    Linear.comp_units_smul, Linear.units_smul_comp, star_fa_star_K'_assoc, star_fb_star_K'_assoc,
    K'_fa_f, K'_fb_f]

lemma sandUnion (r r' : ℤ) :
    (dualHom J (N + 1) (fa Z X)).f r ≫ (unionPhiTHomotopy X (uturn b Z)).hom r r' ≫
        (fa Z X).f r' =
      (dualHom J (N + 1) (fb Z X)).f r ≫ (unionPhiTHomotopy X (cyl b)).hom r r' ≫
        (fb Z X).f r' := by
  by_cases h : (ComplexShape.down ℤ).Rel r' r
  · rw [unionPhiTHomotopy_hom _ _ _ _ h, unionPhiTHomotopy_hom _ _ _ _ h]
    simp only [dualHom_f, assoc]
    rw [star_f_XIsoOfEq_assoc, star_f_XIsoOfEq_assoc, ← dualHom_f, ← dualHom_f, sandL_eq]
  · rw [Homotopy.zero _ r r' h, Homotopy.zero _ r r' h, zero_comp, comp_zero, zero_comp,
      comp_zero]

/-- `φ_∂ ≃ φᵀ_∂`, blockwise. -/
def Wd : Homotopy (bd Z X).φ (phiD Z X) :=
  homotopyCongr
    ((((unionPhiTHomotopy X (uturn b Z)).compRight (sumInl (bb Z X))).compLeft
        (dualHom J (N + 1) (sumInl (bb Z X)))).add
      ((((unionPhiTHomotopy X (cyl b)).compRight (sumInr (bb Z X))).compLeft
        (dualHom J (N + 1) (sumInr (bb Z X)))).smul (-1 : ℤ)))
    (by simp [SymPoincare.neg])
    (by simp only [SymPoincare.neg_C, Int.reduceNeg, neg_smul, one_smul, phiD, sub_eq_add_neg])

lemma jj_Wd_jj (r r' : ℤ) :
    (dualHom J (N + 1) (jj Z X)).f r ≫ (Wd Z X).hom r r' ≫ (jj Z X).f r' = 0 := by
  have ea : (dualHom J (N + 1) (jj Z X)).f r ≫ (dualHom J (N + 1) (sumInl (bb Z X))).f r =
      (dualHom J (N + 1) (fa Z X)).f r := by rw [← comp_f, ← dualHom_comp, inl_jj]
  have eb : (dualHom J (N + 1) (jj Z X)).f r ≫ (dualHom J (N + 1) (sumInr (bb Z X))).f r =
      (dualHom J (N + 1) (fb Z X)).f r := by rw [← comp_f, ← dualHom_comp, inr_jj]
  simp only [Wd, homotopyCongr_hom, Homotopy.add_hom, Homotopy.compLeft_hom,
    Homotopy.compRight_hom, Homotopy.smul, comp_add, add_comp, assoc,
    neg_comp, comp_neg, reassoc_of% ea, reassoc_of% eb,
    inl_jj_f, inr_jj_f, sandUnion, neg_one_smul, add_neg_cancel]

/-- **The U-turn is Poincaré.** -/
theorem poincare : IsKarEquiv (dualHom J (N + 1 + 1) (coneMap (bd Z X).p (pW Z X)
    (comm_of_kar (bd Z X).p_idem (pW_idem Z X) (jj_kar Z X)))) (pW Z X)
    (relDuality (Homotopy.ofEq (jj_bd_jj Z X))) :=
  (poincareT Z X).of_homotopy (transportRelDualityHomotopy (Wd Z X)
    (Homotopy.ofEq (jj_bd_jj Z X)) (Homotopy.ofEq (jj_phiD_jj Z X))
    (fun r r' ↦ by rw [jj_Wd_jj]; simp [Homotopy.ofEq])).symm

omit [Linear ℚ V] in
lemma pW_support : SupportedIn (pW Z X) 0 (N + 1 + 1) := by
  intro r hr
  rw [coneMap_f _ r (r - 1) (down_rel_pred r), (Q b).support (r - 1) (by omega)]
  simp only [homotopyCofiber_X, SymPoincare.neg_C, sumComplex_X, zero_comp, comp_zero, pSW,
      add_f_apply, comp_f, sumFst_f, BinaryBiproduct.bicone_fst, X.support r (by omega), sumInl_f,
      BinaryBiproduct.bicone_inl, sumSnd_f, BinaryBiproduct.bicone_snd, Z.support r (by omega),
      sumInr_f, BinaryBiproduct.bicone_inr, add_zero]

/-- **The U-turn null-cobordism** of `(X ∪ (Z ⊕ -Z)) ⊕ -(X ∪ Cyl)`. -/
def nullPair : SymPair J (N + 1) where
  bd := bd Z X
  D := W' Z X
  pD := pW Z X
  pD_idem := pW_idem Z X
  support := pW_support Z X
  j := jj Z X
  j_kar := jj_kar Z X
  δφ := Homotopy.ofEq (jj_bd_jj Z X)
  δφ_kar r r' := by simp only [dualComplex_X, homotopyCofiber_X, SymPoincare.neg_C, dualHom_f,
      SymPoincare.sum_φ, SymPoincare.neg_φ, Homotopy.ofEq, Pi.zero_apply, zero_comp, comp_zero]
  symm := by
    rw [IsSymmHomotopy, transposeHomotopy_hom]
    funext a b
    simp only [dualComplex_X, homotopyCofiber_X, SymPoincare.neg_C, transposeHomFamily,
        SymPoincare.sum_φ, SymPoincare.neg_φ, Homotopy.ofEq, Pi.zero_apply,
        StrictInvolution.star_zero, bidual_hom_f, Linear.comp_units_smul, zero_comp, smul_zero]
  poincare := poincare Z X

theorem nullCobordant_bd : NullCobordant (bd Z X) := ⟨nullPair Z X, rfl⟩

end UTurn

/-- **The U-turn relation**: `[X ∪ (Z ⊕ -Z)] = [X ∪ Cyl]`; in particular the class of
`X ∪ (Z ⊕ -Z)` does not depend on `Z`. -/
theorem UTurn.cls_union_uturn {A : InvCat} {N : ℤ} {B : SymPoincare A.inv N}
    {b : ∀ r, BinaryBicone (B.C.X r) (B.C.X r)} (Z : PairOn B.neg) (X : PairOn (UTurn.Q b)) :
    Lconc.cls (X.union (UTurn.uturn b Z)) = Lconc.cls (X.union (UTurn.cyl b)) := by
  have h := Lconc.cls_eq_zero (UTurn.nullCobordant_bd Z X)
  rw [UTurn.bd, Lconc.cls_sum, Lconc.cls_neg, ← sub_eq_add_neg, sub_eq_zero] at h
  exact h

/-- The class of `X ∪ (Z ⊕ -Z)` does not depend on `Z`. -/
theorem UTurn.cls_union_uturn_eq {A : InvCat} {N : ℤ} {B : SymPoincare A.inv N}
    {b : ∀ r, BinaryBicone (B.C.X r) (B.C.X r)} (Z Z' : PairOn B.neg) (X : PairOn (UTurn.Q b)) :
    Lconc.cls (X.union (UTurn.uturn b Z)) = Lconc.cls (X.union (UTurn.uturn b Z')) := by
  rw [UTurn.cls_union_uturn, UTurn.cls_union_uturn]

end

end HSFormal.LTheory

end

end _Consolidated_001

-- Source: HSFormal.LTheory.Model.UnionRelSum
section _Consolidated_002

@[expose] public section

/-!
# Unions of direct sums

For pairs `Y` on `B`, `Y₂` on `-B` and `Z` on `-B`, the union of `Y ⊕ Y₂` (a pair on
`Q = B ⊕ -B`) with the U-turn pair `Z ⊕ -Z` (a pair on `-Q`) is strictly isometric to the direct
sum of unions `(Y ∪ Z) ⊕ (Y₂ ∪ -Z)` (`UnionSum.isometry`), by the shuffle
`Cone(C_B ⊕ C_B ⟶ (D_Y ⊕ D_{Y₂}) ⊕ (D_Z ⊕ D_Z)) ≅ Cone(C_B ⟶ D_Y ⊕ D_Z) ⊕ Cone(C_B ⟶ D_{Y₂} ⊕ D_Z)`.
Hence `[(Y ⊕ Y₂) ∪ (Z ⊕ -Z)] = [Y ∪ Z] + [Y₂ ∪ -Z]` (`UnionSum.cls_union_sum`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex homotopyCofiber
  HSFormal.Compression

noncomputable section

attribute [local implicit_reducible] PairOn.toPair SymPair.neg SymPair.toPairOn PairOn.union PairOn.glue
  SymPair.closedOfIsZero IsStrictSymm PairOn.sum SymPoincare.HomotopyIsometry.cylinder

universe v u

variable {V : Type u} [Category.{v} V] [Preadditive V] {J : StrictInvolution V} {N : ℤ}

variable [HasBinaryBiproducts V] [HasFiniteBiproducts V]

omit [HasBinaryBiproducts V] [HasFiniteBiproducts V] in
/-- `T(a^* h c) = c^* (T h) a`. -/
lemma transposeHomFamily_conj₂ {C D : ChainComplex V ℤ} (a c : C ⟶ D)
    (h : ∀ i k, (dualComplex J N C).X i ⟶ C.X k) :
    transposeHomFamily J N (C := D) (D := D) (fun i k ↦ (dualHom J N a).f i ≫ h i k ≫ c.f k) =
      fun i k ↦ (dualHom J N c).f i ≫ transposeHomFamily J N h i k ≫ a.f k := by
  funext r r'
  simp only [transposeHomFamily, dualHom_f, J.star_comp, J.star_star, bidual_hom_f,
    Linear.units_smul_comp, Linear.comp_units_smul, assoc, f_comp_eqToHom a (sub_sub_cancel N r')]

namespace UnionSum

open _root_.HSFormal.LTheory.Union UTurn

variable (B : SymPoincare J N) in
/-- The biproduct bicones of `B ⊕ B`. -/
abbrev bQ (r : ℤ) : BinaryBicone (B.C.X r) (B.C.X r) := BinaryBiproduct.bicone _ _

variable {B : SymPoincare J N} (Y : PairOn B) (Y₂ : PairOn B.neg) (Z : PairOn B.neg)

/-- `Y ⊕ Y₂`, a pair on `Q = B ⊕ -B`. -/
abbrev XS : PairOn (Q (bQ B)) := Y.sum Y₂ (bQ B)

/-- The bicones of `D_Y ⊕ D_{Y₂}`. -/
abbrev bY := PairSum.bD Y Y₂

/-- The bicones of `D_Z ⊕ D_Z`. -/
abbrev bZ := PairSum.bD Z (Zn Z)

/-- The gluing map of the union of sums. -/
abbrev uL := Glue.u (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)

/-- The gluing map of `Y ∪ Z`. -/
abbrev u₁ := Glue.u (σ B) Y Z

/-- The gluing map of `Y₂ ∪ -Z`. -/
abbrev u₂ := Glue.u (σ B.neg) Y₂ (Zn Z)

/-- `π₁ : (D_Y ⊕ D_{Y₂}) ⊕ (D_Z ⊕ D_Z) ⟶ D_Y ⊕ D_Z`. -/
def π₁ : Glue.S (XS Y Y₂) (uturn (bQ B) Z) ⟶ Glue.S Y Z :=
  sumFst (Glue.bS (XS Y Y₂) (uturn (bQ B) Z)) ≫ sumFst (bY Y Y₂) ≫ sumInl (Glue.bS Y Z) +
    sumSnd (Glue.bS (XS Y Y₂) (uturn (bQ B) Z)) ≫ sumFst (bZ Z) ≫ sumInr (Glue.bS Y Z)

/-- `π₂ : (D_Y ⊕ D_{Y₂}) ⊕ (D_Z ⊕ D_Z) ⟶ D_{Y₂} ⊕ D_Z`. -/
def π₂ : Glue.S (XS Y Y₂) (uturn (bQ B) Z) ⟶ Glue.S Y₂ (Zn Z) :=
  sumFst (Glue.bS (XS Y Y₂) (uturn (bQ B) Z)) ≫ sumSnd (bY Y Y₂) ≫ sumInl (Glue.bS Y₂ (Zn Z)) +
    sumSnd (Glue.bS (XS Y Y₂) (uturn (bQ B) Z)) ≫ sumSnd (bZ Z) ≫ sumInr (Glue.bS Y₂ (Zn Z))

/-- `ι₁ : D_Y ⊕ D_Z ⟶ (D_Y ⊕ D_{Y₂}) ⊕ (D_Z ⊕ D_Z)`. -/
def ι₁ : Glue.S Y Z ⟶ Glue.S (XS Y Y₂) (uturn (bQ B) Z) :=
  sumFst (Glue.bS Y Z) ≫ sumInl (bY Y Y₂) ≫ sumInl (Glue.bS (XS Y Y₂) (uturn (bQ B) Z)) +
    sumSnd (Glue.bS Y Z) ≫ sumInl (bZ Z) ≫ sumInr (Glue.bS (XS Y Y₂) (uturn (bQ B) Z))

/-- `ι₂ : D_{Y₂} ⊕ D_Z ⟶ (D_Y ⊕ D_{Y₂}) ⊕ (D_Z ⊕ D_Z)`. -/
def ι₂ : Glue.S Y₂ (Zn Z) ⟶ Glue.S (XS Y Y₂) (uturn (bQ B) Z) :=
  sumFst (Glue.bS Y₂ (Zn Z)) ≫ sumInr (bY Y Y₂) ≫ sumInl (Glue.bS (XS Y Y₂) (uturn (bQ B) Z)) +
    sumSnd (Glue.bS Y₂ (Zn Z)) ≫ sumInr (bZ Z) ≫ sumInr (Glue.bS (XS Y Y₂) (uturn (bQ B) Z))

omit [HasFiniteBiproducts V] in
lemma Qp_fst : (Q (bQ B)).p ≫ sumFst (bQ B) = sumFst (bQ B) ≫ B.p := by simp only [
    SymPoincare.neg_C, add_comp, assoc, sumInl_sumFst, comp_id, sumInr_sumFst, comp_zero, add_zero]

omit [HasFiniteBiproducts V] in
lemma Qp_snd : (Q (bQ B)).p ≫ sumSnd (bQ B) = sumSnd (bQ B) ≫ B.p := by simp only [SymPoincare.neg,
    SymPoincare.neg_C, add_comp, assoc, sumInl_sumSnd, comp_zero, sumInr_sumSnd, comp_id, zero_add]

omit [HasFiniteBiproducts V] in
lemma inl_Qp : sumInl (bQ B) ≫ (Q (bQ B)).p = B.p ≫ sumInl (bQ B) := by simp only [
    SymPoincare.neg_C, comp_add, sumInl_sumFst_assoc, sumInl_sumSnd_assoc, zero_comp, add_zero]

omit [HasFiniteBiproducts V] in
lemma inr_Qp : sumInr (bQ B) ≫ (Q (bQ B)).p = B.p ≫ sumInr (bQ B) := by simp only [SymPoincare.neg,
    SymPoincare.neg_C, comp_add, sumInr_sumFst_assoc, zero_comp, sumInr_sumSnd_assoc, zero_add]

lemma comm₁ : sumFst (bQ B) ≫ u₁ Y Z = uL Y Y₂ Z ≫ π₁ Y Y₂ Z := by
  simp only [Glue.u, π₁, Glue.β, comp_add, add_comp, assoc, sumInl_sumFst_assoc,
    sumInl_sumSnd_assoc, sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero,
    add_zero, zero_add, Glue.jY]
  rw [← assoc (σ B).ιB, ← assoc (σ (Q (bQ B))).ιB]
  simp only [σ, BdSplit.ofRight, PairOn.p_comp_j, SymPoincare.neg_C, XS, PairOn.sum, PairSum.j,
      comp_add, reassoc_of% (Qp_fst (B := B)), PairOn.p_comp_j_assoc, add_comp, assoc,
      sumInl_sumSnd_assoc, zero_comp, comp_zero, sumInr_sumSnd_assoc, zero_add,
      sumInl_sumFst_assoc, sumInr_sumFst_assoc, add_zero, uturn, Double.Xn_j, SymPoincare.sum_φ,
      SymPoincare.neg_φ]

lemma comm₂ : sumSnd (bQ B) ≫ u₂ Y₂ Z = uL Y Y₂ Z ≫ π₂ Y Y₂ Z := by
  simp only [Glue.u, π₂, Glue.β, comp_add, add_comp, assoc, sumInl_sumFst_assoc,
    sumInl_sumSnd_assoc, sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero,
    add_zero, zero_add, Glue.jY]
  rw [← assoc (σ B.neg).ιB, ← assoc (σ (Q (bQ B))).ιB]
  simp only [SymPoincare.neg_C, σ, BdSplit.ofRight, assoc, Double.Xn_j, XS, PairOn.sum, PairSum.j,
      comp_add, add_comp, sumInl_sumFst_assoc, PairOn.p_comp_j_assoc, sumInr_sumFst_assoc,
      zero_comp, comp_zero, add_zero, reassoc_of% (Qp_snd (B := B)), sumInl_sumSnd_assoc,
      sumInr_sumSnd_assoc, zero_add, uturn, SymPoincare.sum_φ, SymPoincare.neg_φ]

lemma comm₁' : sumInl (bQ B) ≫ uL Y Y₂ Z = u₁ Y Z ≫ ι₁ Y Y₂ Z := by
  simp only [Glue.u, ι₁, Glue.β, comp_add, add_comp, assoc, sumInl_sumFst_assoc,
    sumInl_sumSnd_assoc, sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero,
    add_zero, zero_add, Glue.jY]
  simp only [XS, PairOn.sum, PairSum.j, SymPoincare.neg_C, uturn, Double.Xn_j, SymPoincare.sum_φ,
      SymPoincare.neg_φ, σ, BdSplit.ofRight, add_comp, assoc, comp_add, sumInl_sumFst_assoc,
      PairOn.p_comp_j_assoc, sumInr_sumFst_assoc, zero_comp, comp_zero, add_zero,
      sumInl_sumSnd_assoc, sumInr_sumSnd_assoc, zero_add]

lemma comm₂' : sumInr (bQ B) ≫ uL Y Y₂ Z = u₂ Y₂ Z ≫ ι₂ Y Y₂ Z := by
  simp only [Glue.u, ι₂, Glue.β, comp_add, add_comp, assoc, sumInl_sumFst_assoc,
    sumInl_sumSnd_assoc, sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero,
    add_zero, zero_add, Glue.jY]
  simp only [XS, PairOn.sum, PairSum.j, SymPoincare.neg_C, uturn, Double.Xn_j, SymPoincare.sum_φ,
      SymPoincare.neg_φ, σ, BdSplit.ofRight, add_comp, assoc, comp_add, sumInl_sumFst_assoc,
      PairOn.p_comp_j_assoc, sumInr_sumFst_assoc, zero_comp, comp_zero, add_zero,
      sumInl_sumSnd_assoc, sumInr_sumSnd_assoc, zero_add]

variable [Linear ℚ V]

/-- `e₁ : (Y ⊕ Y₂) ∪ (Z ⊕ -Z) ⟶ Y ∪ Z`. -/
def e₁ : cone (uL Y Y₂ Z) ⟶ cone (u₁ Y Z) := coneMap (sumFst (bQ B)) (π₁ Y Y₂ Z) (comm₁ Y Y₂ Z)

/-- `e₂ : (Y ⊕ Y₂) ∪ (Z ⊕ -Z) ⟶ Y₂ ∪ -Z`. -/
def e₂ : cone (uL Y Y₂ Z) ⟶ cone (u₂ Y₂ Z) := coneMap (sumSnd (bQ B)) (π₂ Y Y₂ Z) (comm₂ Y Y₂ Z)

/-- `f₁ : Y ∪ Z ⟶ (Y ⊕ Y₂) ∪ (Z ⊕ -Z)`. -/
def f₁ : cone (u₁ Y Z) ⟶ cone (uL Y Y₂ Z) := coneMap (sumInl (bQ B)) (ι₁ Y Y₂ Z) (comm₁' Y Y₂ Z)

/-- `f₂ : Y₂ ∪ -Z ⟶ (Y ⊕ Y₂) ∪ (Z ⊕ -Z)`. -/
def f₂ : cone (u₂ Y₂ Z) ⟶ cone (uL Y Y₂ Z) := coneMap (sumInr (bQ B)) (ι₂ Y Y₂ Z) (comm₂' Y Y₂ Z)

/-- The bicones of `(Y ∪ Z) ⊕ (Y₂ ∪ -Z)`. -/
abbrev c (r : ℤ) : BinaryBicone ((Y.union Z).C.X r) ((Y₂.union (Zn Z)).C.X r) :=
  BinaryBiproduct.bicone _ _

/-- The target `(Y ∪ Z) ⊕ (Y₂ ∪ -Z)`. -/
abbrev Tgt : SymPoincare J (N + 1) := (Y.union Z).sum (Y₂.union (Zn Z)) (c Y Y₂ Z)

/-- **The shuffle** `E = (e₁, e₂)`. -/
def E : ((XS Y Y₂).union (uturn (bQ B) Z)).C ⟶ (Tgt Y Y₂ Z).C :=
  e₁ Y Y₂ Z ≫ sumInl (c Y Y₂ Z) + e₂ Y Y₂ Z ≫ sumInr (c Y Y₂ Z)

/-- The inverse shuffle. -/
def Einv : (Tgt Y Y₂ Z).C ⟶ ((XS Y Y₂).union (uturn (bQ B) Z)).C :=
  sumFst (c Y Y₂ Z) ≫ f₁ Y Y₂ Z + sumSnd (c Y Y₂ Z) ≫ f₂ Y Y₂ Z

omit [Linear ℚ V] in
lemma πι_total (n : ℤ) :
    (π₁ Y Y₂ Z).f n ≫ (ι₁ Y Y₂ Z).f n + (π₂ Y Y₂ Z).f n ≫ (ι₂ Y Y₂ Z).f n = 𝟙 _ := by
  apply biprod.hom_ext' <;> apply biprod.hom_ext' <;> simp [π₁, π₂, ι₁, ι₂]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma ι₁_π₁_f (n : ℤ) : (ι₁ Y Y₂ Z).f n ≫ (π₁ Y Y₂ Z).f n = 𝟙 _ := by
  apply biprod.hom_ext' <;> simp [π₁, ι₁]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma ι₁_π₂_f (n : ℤ) : (ι₁ Y Y₂ Z).f n ≫ (π₂ Y Y₂ Z).f n = 0 := by
  apply biprod.hom_ext' <;> simp [π₂, ι₁]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma ι₂_π₁_f (n : ℤ) : (ι₂ Y Y₂ Z).f n ≫ (π₁ Y Y₂ Z).f n = 0 := by
  apply biprod.hom_ext' <;> simp [π₁, ι₂]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma ι₂_π₂_f (n : ℤ) : (ι₂ Y Y₂ Z).f n ≫ (π₂ Y Y₂ Z).f n = 𝟙 _ := by
  apply biprod.hom_ext' <;> simp [π₂, ι₂]

lemma E_Einv : E Y Y₂ Z ≫ Einv Y Y₂ Z = 𝟙 _ := by
  ext n
  apply ext_from_X (uL Y Y₂ Z) (n - 1) n (down_rel_pred n)
  · simp only [SymPoincare.neg_C, sumComplex_X, E, e₁, e₂, Einv, f₁, f₂, comp_add, add_comp, assoc,
      sumInl_sumFst_assoc, sumInr_sumFst_assoc, zero_comp, comp_zero, add_zero,
      sumInl_sumSnd_assoc, sumInr_sumSnd_assoc, zero_add, add_f_apply, comp_f, homotopyCofiber_X,
      inlX_coneMap_f_assoc, sumFst_f, BinaryBiproduct.bicone_fst, inlX_coneMap_f, sumInl_f,
      BinaryBiproduct.bicone_inl, sumSnd_f, BinaryBiproduct.bicone_snd, sumInr_f,
      BinaryBiproduct.bicone_inr, id_f]
    rw [← assoc, ← assoc, ← add_comp, biprod.total, id_comp]
    erw [comp_id]
  · simp only [sumComplex_X, SymPoincare.neg_C, E, e₁, e₂, Einv, f₁, f₂, comp_add, add_comp, assoc,
      sumInl_sumFst_assoc, sumInr_sumFst_assoc, zero_comp, comp_zero, add_zero,
      sumInl_sumSnd_assoc, sumInr_sumSnd_assoc, zero_add, add_f_apply, comp_f, homotopyCofiber_X,
      inrX_coneMap_f_assoc, inrX_coneMap_f, id_f]
    rw [← assoc, ← assoc, ← add_comp, πι_total]
    erw [id_comp, comp_id]

lemma Einv_E : Einv Y Y₂ Z ≫ E Y Y₂ Z = 𝟙 _ := by
  ext n : 1
  apply biprod.hom_ext'
  · apply ext_from_X (u₁ Y Z) (n - 1) n (down_rel_pred n)
    · simp only [sumComplex_X, Einv, SymPoincare.neg_C, f₁, f₂, E, e₁, e₂, comp_add, add_comp,
        assoc, add_f_apply, comp_f, sumFst_f, BinaryBiproduct.bicone_fst, homotopyCofiber_X,
        sumInl_f, BinaryBiproduct.bicone_inl, sumSnd_f, BinaryBiproduct.bicone_snd, sumInr_f,
        BinaryBiproduct.bicone_inr, BinaryBicone.inl_fst_assoc, BinaryBicone.inl_snd_assoc,
        zero_comp, add_zero, inlX_coneMap_f_assoc, id_f, comp_id]
    · simp only [sumComplex_X, Einv, SymPoincare.neg_C, f₁, f₂, E, e₁, e₂, comp_add, add_comp,
        assoc, add_f_apply, comp_f, sumFst_f, BinaryBiproduct.bicone_fst, homotopyCofiber_X,
        sumInl_f, BinaryBiproduct.bicone_inl, sumSnd_f, BinaryBiproduct.bicone_snd, sumInr_f,
        BinaryBiproduct.bicone_inr, BinaryBicone.inl_fst_assoc, BinaryBicone.inl_snd_assoc,
        zero_comp, add_zero, inrX_coneMap_f_assoc, ι₁_π₁_f_assoc, ι₁_π₂_f_assoc, id_f, comp_id]
  · apply ext_from_X (u₂ Y₂ Z) (n - 1) n (down_rel_pred n)
    · simp only [SymPoincare.neg_C, sumComplex_X, Einv, f₁, f₂, E, e₁, e₂, comp_add, add_comp,
        assoc, add_f_apply, comp_f, sumFst_f, BinaryBiproduct.bicone_fst, homotopyCofiber_X,
        sumInl_f, BinaryBiproduct.bicone_inl, sumSnd_f, BinaryBiproduct.bicone_snd, sumInr_f,
        BinaryBiproduct.bicone_inr, BinaryBicone.inr_fst_assoc, zero_comp,
        BinaryBicone.inr_snd_assoc, zero_add, inlX_coneMap_f_assoc, id_f, comp_id]
    · simp only [sumComplex_X, SymPoincare.neg_C, Einv, f₁, f₂, E, e₁, e₂, comp_add, add_comp,
        assoc, add_f_apply, comp_f, sumFst_f, BinaryBiproduct.bicone_fst, homotopyCofiber_X,
        sumInl_f, BinaryBiproduct.bicone_inl, sumSnd_f, BinaryBiproduct.bicone_snd, sumInr_f,
        BinaryBiproduct.bicone_inr, BinaryBicone.inr_fst_assoc, zero_comp,
        BinaryBicone.inr_snd_assoc, zero_add, inrX_coneMap_f_assoc, ι₂_π₁_f_assoc, ι₂_π₂_f_assoc,
        id_f, comp_id]

/-! ### Idempotents -/

omit [Linear ℚ V] in
lemma π₁_pS : π₁ Y Y₂ Z ≫ Glue.pS Y Z = Glue.pS (XS Y Y₂) (uturn (bQ B) Z) ≫ π₁ Y Y₂ Z := by
  ext n : 1
  apply biprod.hom_ext' <;> apply biprod.hom_ext' <;>
    simp [π₁, Glue.pS, XS, PairOn.sum, PairSum.pD, uturn]

omit [Linear ℚ V] in
lemma π₂_pS : π₂ Y Y₂ Z ≫ Glue.pS Y₂ (Zn Z) = Glue.pS (XS Y Y₂) (uturn (bQ B) Z) ≫ π₂ Y Y₂ Z := by
  ext n : 1
  apply biprod.hom_ext' <;> apply biprod.hom_ext' <;>
    simp [π₂, Glue.pS, XS, PairOn.sum, PairSum.pD, uturn]

omit [Linear ℚ V] in
lemma e₁_pU : e₁ Y Y₂ Z ≫ Glue.pU (σ B) Y Z =
    Glue.pU (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z) ≫ e₁ Y Y₂ Z := by
  rw [e₁, coneMap_comp, coneMap_comp]
  exact coneMap_ext' _ _ (Qp_fst (B := B)).symm (π₁_pS Y Y₂ Z)

omit [Linear ℚ V] in
lemma e₂_pU : e₂ Y Y₂ Z ≫ Glue.pU (σ B.neg) Y₂ (Zn Z) =
    Glue.pU (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z) ≫ e₂ Y Y₂ Z := by
  rw [e₂, coneMap_comp, coneMap_comp]
  exact coneMap_ext' _ _ (Qp_snd (B := B)).symm (π₂_pS Y Y₂ Z)

lemma E_p : E Y Y₂ Z ≫ (Tgt Y Y₂ Z).p = ((XS Y Y₂).union (uturn (bQ B) Z)).p ≫ E Y Y₂ Z := by
  simp only [E, union_p, add_comp, comp_add, assoc, sumInl_sumFst_assoc,
    sumInl_sumSnd_assoc, sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero,
    add_zero, zero_add]
  rw [reassoc_of% (e₁_pU Y Y₂ Z), reassoc_of% (e₂_pU Y Y₂ Z)]

/-! ### Pushforwards along `e₁`, `e₂` -/

omit [Linear ℚ V] in
lemma ιW_e₁ : Glue.ιW (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z) ≫ e₁ Y Y₂ Z =
    sumFst (bY Y Y₂) ≫ Glue.ιW (σ B) Y Z := by
  rw [Glue.ιW, assoc, e₁, Glue.inr_coneMap, ← assoc, Glue.ιW]
  simp only [π₁, comp_add, sumInl_sumFst_assoc, sumInl_sumSnd_assoc, zero_comp, add_zero, assoc]

omit [Linear ℚ V] in
lemma ιW_e₂ : Glue.ιW (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z) ≫ e₂ Y Y₂ Z =
    sumSnd (bY Y Y₂) ≫ Glue.ιW (σ B.neg) Y₂ (Zn Z) := by
  rw [Glue.ιW, assoc, e₂, Glue.inr_coneMap, ← assoc, Glue.ιW]
  simp only [SymPoincare.neg_C, π₂, comp_add, sumInl_sumFst_assoc, sumInl_sumSnd_assoc, zero_comp,
      add_zero, assoc]

omit [Linear ℚ V] in
lemma ιY_e₁ : Glue.ιY (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z) ≫ e₁ Y Y₂ Z =
    sumFst (bZ Z) ≫ Glue.ιY (σ B) Y Z := by
  rw [Glue.ιY, assoc, e₁, Glue.inr_coneMap, ← assoc, Glue.ιY]
  simp only [π₁, comp_add, sumInr_sumFst_assoc, zero_comp, sumInr_sumSnd_assoc, zero_add, assoc]

omit [Linear ℚ V] in
lemma ιY_e₂ : Glue.ιY (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z) ≫ e₂ Y Y₂ Z =
    sumSnd (bZ Z) ≫ Glue.ιY (σ B.neg) Y₂ (Zn Z) := by
  rw [Glue.ιY, assoc, e₂, Glue.inr_coneMap, ← assoc, Glue.ιY]
  simp only [SymPoincare.neg_C, π₂, comp_add, sumInr_sumFst_assoc, zero_comp, sumInr_sumSnd_assoc,
      zero_add, assoc]

omit [Linear ℚ V] in
lemma K'_e₁ (x y : ℤ) : (Glue.K' (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).hom x y ≫
    (e₁ Y Y₂ Z).f y = (sumFst (bQ B)).f x ≫ (Glue.K' (σ B) Y Z).hom x y := by
  by_cases h : (ComplexShape.down ℤ).Rel y x
  · rw [K'_hom_eq _ _ _ _ h, K'_hom_eq _ _ _ _ h, e₁, inlX_coneMap_f]
  · rw [K'_hom_eq_zero _ _ _ _ h, K'_hom_eq_zero _ _ _ _ h, zero_comp, comp_zero]

omit [Linear ℚ V] in
lemma K'_e₂ (x y : ℤ) : (Glue.K' (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).hom x y ≫
    (e₂ Y Y₂ Z).f y = (sumSnd (bQ B)).f x ≫ (Glue.K' (σ B.neg) Y₂ (Zn Z)).hom x y := by
  by_cases h : (ComplexShape.down ℤ).Rel y x
  · rw [K'_hom_eq _ _ _ _ h, K'_hom_eq _ _ _ _ h, e₂, inlX_coneMap_f]
  · rw [K'_hom_eq_zero _ _ _ _ h, K'_hom_eq_zero _ _ _ _ h, zero_comp, comp_zero]

omit [Linear ℚ V] in
lemma β'_e₁ : Glue.β' (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z) ≫ e₁ Y Y₂ Z =
    sumFst (bQ B) ≫ Glue.β' (σ B) Y Z := by
  rw [Glue.β', assoc, ιW_e₁, Glue.β', β_eq, β_eq, assoc, assoc]
  have hj : (XS Y Y₂).j = PairSum.j Y Y₂ (bQ B) := rfl
  simp (config := {proj := false}) only [hj, ← assoc, PairSum.j_fst, Qp_fst]

omit [Linear ℚ V] in
lemma β'_e₂ : Glue.β' (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z) ≫ e₂ Y Y₂ Z =
    sumSnd (bQ B) ≫ Glue.β' (σ B.neg) Y₂ (Zn Z) := by
  rw [Glue.β', assoc, ιW_e₂, Glue.β', β_eq, β_eq, assoc, assoc]
  have hj : (XS Y Y₂).j = PairSum.j Y Y₂ (bQ B) := rfl
  simp (config := {proj := false}) only [hj, ← assoc, PairSum.j_snd, Qp_snd]

omit [Linear ℚ V] in
lemma c'_e₁ : Glue.c' (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z) ≫ e₁ Y Y₂ Z =
    sumFst (bQ B) ≫ Glue.c' (σ B) Y Z := by
  rw [Glue.c', assoc, ιY_e₁, Glue.c', Glue.jY, Glue.jY]
  simp only [uturn, ← assoc, PairSum.j_fst]

omit [Linear ℚ V] in
lemma c'_e₂ : Glue.c' (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z) ≫ e₂ Y Y₂ Z =
    sumSnd (bQ B) ≫ Glue.c' (σ B.neg) Y₂ (Zn Z) := by
  rw [Glue.c', assoc, ιY_e₂, Glue.c', Glue.jY, Glue.jY]
  simp only [uturn, ← assoc, PairSum.j_snd]

/-! #### Degreewise and dual forms -/

section Forms

variable (m x y : ℤ)

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma ιW_f_e₁_f : (Glue.ιW (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).f m ≫ (e₁ Y Y₂ Z).f m =
    (sumFst (bY Y Y₂)).f m ≫ (Glue.ιW (σ B) Y Z).f m := by rw [← comp_f, ιW_e₁, comp_f]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma ιW_f_e₂_f : (Glue.ιW (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).f m ≫ (e₂ Y Y₂ Z).f m =
    (sumSnd (bY Y Y₂)).f m ≫ (Glue.ιW (σ B.neg) Y₂ (Zn Z)).f m := by rw [← comp_f, ιW_e₂, comp_f]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma ιY_f_e₁_f : (Glue.ιY (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).f m ≫ (e₁ Y Y₂ Z).f m =
    (sumFst (bZ Z)).f m ≫ (Glue.ιY (σ B) Y Z).f m := by rw [← comp_f, ιY_e₁, comp_f]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma ιY_f_e₂_f : (Glue.ιY (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).f m ≫ (e₂ Y Y₂ Z).f m =
    (sumSnd (bZ Z)).f m ≫ (Glue.ιY (σ B.neg) Y₂ (Zn Z)).f m := by rw [← comp_f, ιY_e₂, comp_f]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma β'_f_e₁_f : (Glue.β' (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).f m ≫ (e₁ Y Y₂ Z).f m =
    (sumFst (bQ B)).f m ≫ (Glue.β' (σ B) Y Z).f m := by rw [← comp_f, β'_e₁, comp_f]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma β'_f_e₂_f : (Glue.β' (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).f m ≫ (e₂ Y Y₂ Z).f m =
    (sumSnd (bQ B)).f m ≫ (Glue.β' (σ B.neg) Y₂ (Zn Z)).f m := by rw [← comp_f, β'_e₂, comp_f]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma c'_f_e₁_f : (Glue.c' (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).f m ≫ (e₁ Y Y₂ Z).f m =
    (sumFst (bQ B)).f m ≫ (Glue.c' (σ B) Y Z).f m := by rw [← comp_f, c'_e₁, comp_f]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma c'_f_e₂_f : (Glue.c' (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).f m ≫ (e₂ Y Y₂ Z).f m =
    (sumSnd (bQ B)).f m ≫ (Glue.c' (σ B.neg) Y₂ (Zn Z)).f m := by rw [← comp_f, c'_e₂, comp_f]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma K'_e₁_f : (Glue.K' (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).hom x y ≫
    (e₁ Y Y₂ Z).f y = (sumFst (bQ B)).f x ≫ (Glue.K' (σ B) Y Z).hom x y := K'_e₁ Y Y₂ Z x y

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma K'_e₂_f : (Glue.K' (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).hom x y ≫
    (e₂ Y Y₂ Z).f y = (sumSnd (bQ B)).f x ≫ (Glue.K' (σ B.neg) Y₂ (Zn Z)).hom x y :=
  K'_e₂ Y Y₂ Z x y

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma star_e₁_star_ιW : J.star ((e₁ Y Y₂ Z).f m) ≫
    J.star ((Glue.ιW (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).f m) =
      J.star ((Glue.ιW (σ B) Y Z).f m) ≫ J.star ((sumFst (bY Y Y₂)).f m) := by
  rw [← J.star_comp, ← J.star_comp, ιW_f_e₁_f]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma star_e₂_star_ιW : J.star ((e₂ Y Y₂ Z).f m) ≫
    J.star ((Glue.ιW (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).f m) =
      J.star ((Glue.ιW (σ B.neg) Y₂ (Zn Z)).f m) ≫ J.star ((sumSnd (bY Y Y₂)).f m) := by
  rw [← J.star_comp, ← J.star_comp, ιW_f_e₂_f]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma star_e₁_star_ιY : J.star ((e₁ Y Y₂ Z).f m) ≫
    J.star ((Glue.ιY (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).f m) =
      J.star ((Glue.ιY (σ B) Y Z).f m) ≫ J.star ((sumFst (bZ Z)).f m) := by
  rw [← J.star_comp, ← J.star_comp, ιY_f_e₁_f]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma star_e₂_star_ιY : J.star ((e₂ Y Y₂ Z).f m) ≫
    J.star ((Glue.ιY (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).f m) =
      J.star ((Glue.ιY (σ B.neg) Y₂ (Zn Z)).f m) ≫ J.star ((sumSnd (bZ Z)).f m) := by
  rw [← J.star_comp, ← J.star_comp, ιY_f_e₂_f]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma star_e₁_star_β' : J.star ((e₁ Y Y₂ Z).f m) ≫
    J.star ((Glue.β' (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).f m) =
      J.star ((Glue.β' (σ B) Y Z).f m) ≫ J.star ((sumFst (bQ B)).f m) := by
  rw [← J.star_comp, ← J.star_comp, β'_f_e₁_f]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma star_e₂_star_β' : J.star ((e₂ Y Y₂ Z).f m) ≫
    J.star ((Glue.β' (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).f m) =
      J.star ((Glue.β' (σ B.neg) Y₂ (Zn Z)).f m) ≫ J.star ((sumSnd (bQ B)).f m) := by
  rw [← J.star_comp, ← J.star_comp, β'_f_e₂_f]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma star_e₁_star_c' : J.star ((e₁ Y Y₂ Z).f m) ≫
    J.star ((Glue.c' (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).f m) =
      J.star ((Glue.c' (σ B) Y Z).f m) ≫ J.star ((sumFst (bQ B)).f m) := by
  rw [← J.star_comp, ← J.star_comp, c'_f_e₁_f]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma star_e₂_star_c' : J.star ((e₂ Y Y₂ Z).f m) ≫
    J.star ((Glue.c' (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).f m) =
      J.star ((Glue.c' (σ B.neg) Y₂ (Zn Z)).f m) ≫ J.star ((sumSnd (bQ B)).f m) := by
  rw [← J.star_comp, ← J.star_comp, c'_f_e₂_f]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma star_e₁_star_K' : J.star ((e₁ Y Y₂ Z).f y) ≫
    J.star ((Glue.K' (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).hom x y) =
      J.star ((Glue.K' (σ B) Y Z).hom x y) ≫ J.star ((sumFst (bQ B)).f x) := by
  rw [← J.star_comp, ← J.star_comp, K'_e₁_f]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma star_e₂_star_K' : J.star ((e₂ Y Y₂ Z).f y) ≫
    J.star ((Glue.K' (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).hom x y) =
      J.star ((Glue.K' (σ B.neg) Y₂ (Zn Z)).hom x y) ≫ J.star ((sumSnd (bQ B)).f x) := by
  rw [← J.star_comp, ← J.star_comp, K'_e₂_f]

end Forms

/-! ### The blocks of the pushforward of `Hns` -/

omit [Linear ℚ V] in
lemma Hns₁₁ (a b : ℤ) : (dualHom J N (e₁ Y Y₂ Z)).f a ≫
    (Glue.Hns (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).hom a b ≫ (e₁ Y Y₂ Z).f b =
      (Glue.Hns (σ B) Y Z).hom a b := by
  rw [Glue.Hns_hom, Glue.Hns_hom]
  simp only [HW_hom, HY_hom, G_hom, dualHom_f, comp_add, add_comp, assoc, dualHomotopy_hom,
    Linear.comp_units_smul, Linear.units_smul_comp, neg_f_apply, J.star_neg, neg_comp, comp_neg,
    star_e₁_star_ιW_assoc, star_e₁_star_ιY_assoc, star_e₁_star_K'_assoc, star_e₁_star_c'_assoc,
    ιW_f_e₁_f, ιY_f_e₁_f, β'_f_e₁_f, K'_e₁_f]
  simp only [homotopyCofiber_X, XS, PairOn.sum, SymPoincare.sum, SymPoincare.neg_C,
      SymPoincare.neg_p, SymPoincare.neg_φ, sumComplex_X, sumFst_f, BinaryBiproduct.bicone_fst,
      PairSum.δφ_hom, dualComplex_X, Homotopy.compLeft_hom, dualHom_f, sumInl_f,
      BinaryBiproduct.bicone_inl, Homotopy.compRight_hom, sumInr_f, BinaryBiproduct.bicone_inr,
      add_comp, assoc, BinaryBicone.inl_fst_assoc, BinaryBicone.inr_fst_assoc, zero_comp,
      comp_zero, add_zero, star_biprod_fst_inl_assoc, add_f_apply, comp_f, neg_f_apply, neg_comp,
      neg_zero, neg_neg, uturn, SymPoincare.sum_φ, homotopyCongr_hom, Double.Xn_j]

omit [Linear ℚ V] in
lemma Hns₁₂ (a b : ℤ) : (dualHom J N (e₁ Y Y₂ Z)).f a ≫
    (Glue.Hns (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).hom a b ≫ (e₂ Y Y₂ Z).f b = 0 := by
  rw [Glue.Hns_hom]
  simp only [HW_hom, HY_hom, G_hom, dualHom_f, comp_add, add_comp, assoc, dualHomotopy_hom,
    Linear.comp_units_smul, Linear.units_smul_comp, neg_f_apply, J.star_neg, neg_comp, comp_neg,
    star_e₁_star_ιW_assoc, star_e₁_star_ιY_assoc, star_e₁_star_K'_assoc, star_e₁_star_c'_assoc,
    ιW_f_e₂_f, ιY_f_e₂_f, β'_f_e₂_f, K'_e₂_f]
  simp only [homotopyCofiber_X, XS, PairOn.sum, SymPoincare.sum, SymPoincare.neg_C,
      SymPoincare.neg_p, SymPoincare.neg_φ, sumComplex_X, sumFst_f, BinaryBiproduct.bicone_fst,
      PairSum.δφ_hom, dualComplex_X, Homotopy.compLeft_hom, dualHom_f, sumInl_f,
      BinaryBiproduct.bicone_inl, Homotopy.compRight_hom, sumInr_f, BinaryBiproduct.bicone_inr,
      sumSnd_f, BinaryBiproduct.bicone_snd, add_comp, assoc, BinaryBicone.inl_snd_assoc, zero_comp,
      comp_zero, BinaryBicone.inr_snd_assoc, zero_add, star_biprod_fst_inr_assoc, add_f_apply,
      comp_f, neg_f_apply, neg_comp, comp_neg, neg_zero, smul_zero, add_zero, uturn,
      SymPoincare.sum_φ, homotopyCongr_hom, Double.Xn_j]

omit [Linear ℚ V] in
lemma Hns₂₁ (a b : ℤ) : (dualHom J N (e₂ Y Y₂ Z)).f a ≫
    (Glue.Hns (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).hom a b ≫ (e₁ Y Y₂ Z).f b = 0 := by
  rw [Glue.Hns_hom]
  simp only [HW_hom, HY_hom, G_hom, dualHom_f, comp_add, add_comp, assoc, dualHomotopy_hom,
    Linear.comp_units_smul, Linear.units_smul_comp, neg_f_apply, J.star_neg, neg_comp, comp_neg,
    star_e₂_star_ιW_assoc, star_e₂_star_ιY_assoc, star_e₂_star_K'_assoc, star_e₂_star_c'_assoc,
    ιW_f_e₁_f, ιY_f_e₁_f, β'_f_e₁_f, K'_e₁_f]
  simp only [homotopyCofiber_X, SymPoincare.neg_C, XS, PairOn.sum, SymPoincare.sum,
      SymPoincare.neg_p, SymPoincare.neg_φ, sumComplex_X, sumSnd_f, BinaryBiproduct.bicone_snd,
      PairSum.δφ_hom, dualComplex_X, Homotopy.compLeft_hom, dualHom_f, sumInl_f,
      BinaryBiproduct.bicone_inl, Homotopy.compRight_hom, sumInr_f, BinaryBiproduct.bicone_inr,
      sumFst_f, BinaryBiproduct.bicone_fst, add_comp, assoc, BinaryBicone.inl_fst_assoc,
      BinaryBicone.inr_fst_assoc, zero_comp, comp_zero, add_zero, star_biprod_snd_inl_assoc,
      add_f_apply, comp_f, neg_f_apply, neg_comp, neg_zero, smul_zero, uturn, SymPoincare.sum_φ,
      homotopyCongr_hom, Double.Xn_j]

omit [Linear ℚ V] in
lemma Hns₂₂ (a b : ℤ) : (dualHom J N (e₂ Y Y₂ Z)).f a ≫
    (Glue.Hns (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).hom a b ≫ (e₂ Y Y₂ Z).f b =
      (Glue.Hns (σ B.neg) Y₂ (Zn Z)).hom a b := by
  rw [Glue.Hns_hom, Glue.Hns_hom]
  simp only [HW_hom, HY_hom, G_hom, dualHom_f, comp_add, add_comp, assoc, dualHomotopy_hom,
    Linear.comp_units_smul, Linear.units_smul_comp, neg_f_apply, J.star_neg, neg_comp, comp_neg,
    star_e₂_star_ιW_assoc, star_e₂_star_ιY_assoc, star_e₂_star_K'_assoc, star_e₂_star_c'_assoc,
    ιW_f_e₂_f, ιY_f_e₂_f, β'_f_e₂_f, K'_e₂_f]
  simp only [homotopyCofiber_X, SymPoincare.neg_C, XS, PairOn.sum, SymPoincare.sum,
      SymPoincare.neg_p, SymPoincare.neg_φ, sumComplex_X, sumSnd_f, BinaryBiproduct.bicone_snd,
      PairSum.δφ_hom, dualComplex_X, Homotopy.compLeft_hom, dualHom_f, sumInl_f,
      BinaryBiproduct.bicone_inl, Homotopy.compRight_hom, sumInr_f, BinaryBiproduct.bicone_inr,
      add_comp, assoc, BinaryBicone.inl_snd_assoc, zero_comp, comp_zero,
      BinaryBicone.inr_snd_assoc, zero_add, star_biprod_snd_inr_assoc, add_f_apply, comp_f,
      neg_f_apply, neg_comp, comp_neg, smul_neg, neg_neg, uturn, SymPoincare.sum_φ,
      homotopyCongr_hom, Double.Xn_j]

/-! ### The blocks of the pushforward of the union structure -/

omit [Linear ℚ V] in
lemma THns_block {U₁ U₂ : ChainComplex V ℤ} (x : cone (uL Y Y₂ Z) ⟶ U₁)
    (y : cone (uL Y Y₂ Z) ⟶ U₂) (a b : ℤ) :
    (dualHom J N x).f a ≫ (transposeHomotopy J N
      (Glue.Hns (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z))).hom a b ≫ y.f b =
    transposeHomFamily J N (C := U₂) (D := U₁) (fun i k ↦ (dualHom J N y).f i ≫
      (Glue.Hns (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).hom i k ≫ x.f k) a b := by
  simp only [transposeHomotopy_hom, transposeHomFamily, dualHom_f, J.star_comp, J.star_star,
    bidual_hom_f, Linear.units_smul_comp, Linear.comp_units_smul, assoc,
    f_comp_eqToHom y (sub_sub_cancel N b)]

omit [HasBinaryBiproducts V] [HasFiniteBiproducts V] [Linear ℚ V] in
lemma transposeHomFamily_zero' {C D : ChainComplex V ℤ} :
    transposeHomFamily J N (C := C) (D := D) (fun _ _ ↦ 0) = fun _ _ ↦ 0 := by
  funext r r'
  simp only [dualComplex_X, transposeHomFamily, StrictInvolution.star_zero, bidual_hom_f,
      Linear.comp_units_smul, zero_comp, smul_zero]

lemma δφZ₁₁ (a b : ℤ) : (dualHom J N (e₁ Y Y₂ Z)).f a ≫
    (Glue.δφZ (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).hom a b ≫ (e₁ Y Y₂ Z).f b =
      (Glue.δφZ (σ B) Y Z).hom a b := by
  have e : (fun i k ↦ (dualHom J N (e₁ Y Y₂ Z)).f i ≫
      (Glue.Hns (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).hom i k ≫ (e₁ Y Y₂ Z).f k) =
        (Glue.Hns (σ B) Y Z).hom := funext₂ (Hns₁₁ Y Y₂ Z)
  rw [δφZ_hom, δφZ_hom, Linear.smul_comp, Linear.comp_smul, add_comp, comp_add, Hns₁₁,
    THns_block, e, transposeHomotopy_hom]

lemma δφZ₂₂ (a b : ℤ) : (dualHom J N (e₂ Y Y₂ Z)).f a ≫
    (Glue.δφZ (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).hom a b ≫ (e₂ Y Y₂ Z).f b =
      (Glue.δφZ (σ B.neg) Y₂ (Zn Z)).hom a b := by
  have e : (fun i k ↦ (dualHom J N (e₂ Y Y₂ Z)).f i ≫
      (Glue.Hns (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).hom i k ≫ (e₂ Y Y₂ Z).f k) =
        (Glue.Hns (σ B.neg) Y₂ (Zn Z)).hom := funext₂ (Hns₂₂ Y Y₂ Z)
  rw [δφZ_hom, δφZ_hom, Linear.smul_comp, Linear.comp_smul, add_comp, comp_add, Hns₂₂,
    THns_block, e, transposeHomotopy_hom]

lemma δφZ₁₂ (a b : ℤ) : (dualHom J N (e₁ Y Y₂ Z)).f a ≫
    (Glue.δφZ (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).hom a b ≫ (e₂ Y Y₂ Z).f b = 0 := by
  have e : (fun i k ↦ (dualHom J N (e₂ Y Y₂ Z)).f i ≫
      (Glue.Hns (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).hom i k ≫ (e₁ Y Y₂ Z).f k) =
        fun _ _ ↦ 0 := funext₂ (Hns₂₁ Y Y₂ Z)
  rw [δφZ_hom, Linear.smul_comp, Linear.comp_smul, add_comp, comp_add, Hns₁₂,
    THns_block, e, transposeHomFamily_zero', zero_add, smul_zero]

lemma δφZ₂₁ (a b : ℤ) : (dualHom J N (e₂ Y Y₂ Z)).f a ≫
    (Glue.δφZ (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).hom a b ≫ (e₁ Y Y₂ Z).f b = 0 := by
  have e : (fun i k ↦ (dualHom J N (e₁ Y Y₂ Z)).f i ≫
      (Glue.Hns (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).hom i k ≫ (e₂ Y Y₂ Z).f k) =
        fun _ _ ↦ 0 := funext₂ (Hns₁₂ Y Y₂ Z)
  rw [δφZ_hom, Linear.smul_comp, Linear.comp_smul, add_comp, comp_add, Hns₂₁,
    THns_block, e, transposeHomFamily_zero', zero_add, smul_zero]

/-! ### The union structures -/

@[reassoc]
lemma φ₁₁ : dualHom J (N + 1) (e₁ Y Y₂ Z) ≫ ((XS Y Y₂).union (uturn (bQ B) Z)).φ ≫
    e₁ Y Y₂ Z = (Y.union Z).φ := by
  ext r
  simp only [comp_f, dualHom_f, union_φ_f, relTop, assoc]
  rw [star_f_XIsoOfEq_assoc, ← dualHom_f, δφZ₁₁]

@[reassoc]
lemma φ₂₂ : dualHom J (N + 1) (e₂ Y Y₂ Z) ≫ ((XS Y Y₂).union (uturn (bQ B) Z)).φ ≫
    e₂ Y Y₂ Z = (Y₂.union (Zn Z)).φ := by
  ext r
  simp only [comp_f, dualHom_f, union_φ_f, relTop, assoc]
  rw [star_f_XIsoOfEq_assoc, ← dualHom_f, δφZ₂₂]

@[reassoc]
lemma φ₁₂ : dualHom J (N + 1) (e₁ Y Y₂ Z) ≫ ((XS Y Y₂).union (uturn (bQ B) Z)).φ ≫
    e₂ Y Y₂ Z = 0 := by
  ext r
  simp only [comp_f, dualHom_f, union_φ_f, relTop, assoc, zero_f]
  rw [star_f_XIsoOfEq_assoc, ← dualHom_f, δφZ₁₂, comp_zero]

@[reassoc]
lemma φ₂₁ : dualHom J (N + 1) (e₂ Y Y₂ Z) ≫ ((XS Y Y₂).union (uturn (bQ B) Z)).φ ≫
    e₁ Y Y₂ Z = 0 := by
  ext r
  simp only [comp_f, dualHom_f, union_φ_f, relTop, assoc, zero_f]
  rw [star_f_XIsoOfEq_assoc, ← dualHom_f, δφZ₂₁, comp_zero]

lemma E_φ : dualHom J (N + 1) (E Y Y₂ Z) ≫ ((XS Y Y₂).union (uturn (bQ B) Z)).φ ≫ E Y Y₂ Z =
    (Tgt Y Y₂ Z).φ := by
  simp only [E, dualHom_add, dualHom_comp, add_comp, comp_add, assoc, φ₁₁_assoc, φ₁₂_assoc,
    φ₂₁_assoc, φ₂₂_assoc, zero_comp, comp_zero, add_zero, zero_add]

/-- **The union of sums is the sum of unions**: `(Y ⊕ Y₂) ∪ (Z ⊕ -Z) ≅ (Y ∪ Z) ⊕ (Y₂ ∪ -Z)`. -/
def isometry : ((XS Y Y₂).union (uturn (bQ B) Z)).HomotopyIsometry (Tgt Y Y₂ Z) :=
  SymPoincare.HomotopyIsometry.ofIso ⟨E Y Y₂ Z, Einv Y Y₂ Z, E_Einv Y Y₂ Z, Einv_E Y Y₂ Z⟩
    (E_p Y Y₂ Z) (E_φ Y Y₂ Z)

end UnionSum

/-- `[(Y ⊕ Y₂) ∪ (Z ⊕ -Z)] = [Y ∪ Z] + [Y₂ ∪ -Z]`. -/
theorem UnionSum.cls_union_sum {A : InvCat} {N : ℤ} {B : SymPoincare A.inv N} (Y : PairOn B)
    (Y₂ Z : PairOn B.neg) :
    Lconc.cls ((UnionSum.XS Y Y₂).union (UTurn.uturn (UnionSum.bQ B) Z)) =
      Lconc.cls (Y.union Z) + Lconc.cls (Y₂.union (UTurn.Zn Z)) := by
  rw [Lconc.cls_eq_of_isometry (UnionSum.isometry Y Y₂ Z), Lconc.cls_sum]

end

end HSFormal.LTheory

end

end _Consolidated_002
