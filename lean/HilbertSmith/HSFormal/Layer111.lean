/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Layer090
public import HSFormal.Layer107
public import HSFormal.Layer108

/-!
# `HSFormal.Layer111`

DAG-level consolidated bundle of 2 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HSFormal.LTheory.Model.CutInjQuot
section _Consolidated_001

@[expose] public section

/-!
# The germ at `-∞` modulo bounded objects (lower L-theory model, module 22, injectivity of
`tensorLine`, part 1)

**The lower germ functor.**  For `X : C_ℤ(A)` let `X⁻ = X|_{(-∞, 0)}` be the `E`-part of the cut
of `X` at `0` (`CZ.low X = cut X (· < 0)`).  In the quotient `C_ℤ(A)/C_ℤ^{bdd}(A)` by bounded
objects (`bddFiltration`), `X ↦ X⁻`, `f ↦ [ι_E f π_E]` is a strict duality-preserving additive
functor `CZ.lowGerm A : A.cz ⟶ (bddFiltration A).quot`: a map of propagation `b` from `X⁻` to
`Y|_{[0, ∞)}` is supported in the rows `[0, b]` and so factors through a bounded object
(`factorsThrough_low_cross`), which gives `map_comp`; `ι_E^* = π_E` gives `map_star`.  It kills
bounded objects and objects of the positive half-line (`isZero_lowGerm_obj_of_bdd`,
`isZero_lowGerm_obj_of_posHalf`), and on the negative half-line it is the projection up to the
natural unitary isomorphism `[ι_E] : X⁻ ≅ X` (`pr_πE_ιE`, `lowGerm_map_pr_ιE`).

**The `D_X`-block of a union** (any additive `ℚ`-linear `V`).  For pairs `X` on `B` and `Y` on
`-B`, the degreewise projection `unionπX : X ∪ Y = Cone(u) ⟶ D_X` (`sndX` followed by the first
projection) satisfies `π_X^* φ_∪ π_X = δφ_X` on the nose (`block_union_φ`): in the union
structure `½(Hns + T Hns)`, `Hns = ι_W δφ_X ι_W^* + G + ι_Y δφ_Y ι_Y^*`, the cross term `G`
contains the cone homotopy `K'` (whose components land in the `B`-summand, `K'_hom_unionπX`) on
one side, `ι_Y π_X = 0`, and `T` commutes with taking blocks (`blockFam_transpose`).

**Germs of unions.**
* `unionGermIso`: if `B` is bounded and `D_Y` lies in the positive half-line, the germ of the
  union `(X ∪ Y)⁻` is homotopy isometric (with strict identities) to the closed germ
  `X.toClosed lowGerm`; the defects of `[π_X]` factor through `B` and `D_Y`.
* `negGermIso`: if `D_X` lies in the negative half-line, `X.toClosed lowGerm` is homotopy
  isometric to `X.toQuot` (`X` modulo bounded objects), by `[ι_E]`, `[π_E]`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber

noncomputable section

attribute [local implicit_reducible] PairOn.toPair SymPair.neg SymPair.toPairOn PairOn.union PairOn.glue
  SymPair.closedOfIsZero SymPair.map CZ.cut CZ.diagSplitting

universe v u

section Block

variable {V : Type u} [Category.{v} V] [Preadditive V] [HasBinaryBiproducts V]
  [HasFiniteBiproducts V] {J : StrictInvolution V} {N : ℤ}
  {B : SymPoincare J N} (X : PairOn B) (Y : PairOn B.neg)

/-- The projection of the union onto the `D_X` summand (degreewise). -/
def unionπX (r : ℤ) : (Glue.U (σU B) X Y).X r ⟶ X.D.X r :=
  sndX (Glue.u (σU B) X Y) r ≫ (sumFst (Glue.bS X Y)).f r

@[reassoc]
lemma ιW_f_unionπX (r : ℤ) : (Glue.ιW (σU B) X Y).f r ≫ unionπX X Y r = 𝟙 _ := by
  simp only [homotopyCofiber_X, Glue.ιW, comp_f, sumComplex_X, sumInl_f,
      BinaryBiproduct.bicone_inl, inr_f, unionπX, sumFst_f, BinaryBiproduct.bicone_fst, assoc,
      inrX_sndX_assoc, BinaryBicone.inl_fst]

lemma ιY_f_unionπX (r : ℤ) : (Glue.ιY (σU B) X Y).f r ≫ unionπX X Y r = 0 := by
  simp only [homotopyCofiber_X, Glue.ιY, comp_f, sumComplex_X, sumInr_f,
      BinaryBiproduct.bicone_inr, inr_f, unionπX, sumFst_f, BinaryBiproduct.bicone_fst, assoc,
      inrX_sndX_assoc, BinaryBicone.inr_fst]

@[reassoc (attr := simp)]
lemma K'_hom_unionπX (i k : ℤ) : (Glue.K' (σU B) X Y).hom i k ≫ unionπX X Y k = 0 := by
  by_cases h : (ComplexShape.down ℤ).Rel k i
  · rw [Glue.K'_hom, inrCompHomotopy_hom _ _ _ _ h]
    simp only [homotopyCofiber_X, unionπX, sumComplex_X, sumFst_f, BinaryBiproduct.bicone_fst,
        inlX_sndX_assoc, zero_comp]
  · rw [Glue.K'_hom, (inrCompHomotopy _ _).zero _ _ h, zero_comp]

@[reassoc (attr := simp)]
lemma star_unionπX_star_K'_hom (i k : ℤ) :
    J.star (unionπX X Y k) ≫ J.star ((Glue.K' (σU B) X Y).hom i k) = 0 := by
  rw [← J.star_comp, K'_hom_unionπX, J.star_zero]

/-- The cross term `G` of the union structure has zero `D_X`-block. -/
lemma block_G (i k : ℤ) :
    J.star (unionπX X Y (N - i)) ≫ (Glue.G (σU B) X Y).hom i k ≫ unionπX X Y k = 0 := by
  simp only [homotopyCofiber_X, Glue.G, conjHomotopy, Homotopy.comp_hom, dualComplex_X,
      dualHomotopy_hom, neg_comp, neg_f_apply, comp_f, comp_neg, Linear.units_smul_comp,
      dualHom_neg, dualHom_f, Homotopy.refl_hom, zero_comp, zero_add, neg_neg, add_comp, assoc,
      K'_hom_unionπX, comp_zero, add_zero, Linear.comp_units_smul, star_unionπX_star_K'_hom_assoc,
      smul_zero, neg_zero]

lemma block_HW (i k : ℤ) : J.star (unionπX X Y (N - i)) ≫ (Glue.HW (σU B) X Y).hom i k ≫
    unionπX X Y k = X.δφ.hom i k := by
  simp only [Glue.HW, Homotopy.compLeft_hom, Homotopy.compRight_hom, dualHom_f, assoc,
    ιW_f_unionπX, comp_id]
  rw [← assoc, ← J.star_comp, ιW_f_unionπX]
  erw [J.star_id, id_comp]

lemma block_HY (i k : ℤ) : J.star (unionπX X Y (N - i)) ≫ (Glue.HY (σU B) X Y).hom i k ≫
    unionπX X Y k = 0 := by
  simp only [homotopyCofiber_X, SymPoincare.neg_C, SymPoincare.neg_φ, Glue.HY,
      Homotopy.compLeft_hom, dualComplex_X, dualHom_f, Homotopy.compRight_hom, assoc, ιY_f_unionπX,
      comp_zero]

/-- The `D_X`-block of the non-symmetrized union structure is `δφ_X`. -/
lemma block_Hns (i k : ℤ) : J.star (unionπX X Y (N - i)) ≫ (Glue.Hns (σU B) X Y).hom i k ≫
    unionπX X Y k = X.δφ.hom i k := by
  rw [Glue.Hns_hom]
  simp only [add_comp, comp_add, block_HW, block_HY, block_G, add_zero]

end Block

section BlockFam

variable {V : Type u} [Category.{v} V] [Preadditive V] {J : StrictInvolution V} {N : ℤ}
  {C D : ChainComplex V ℤ}

/-- The `π`-block `π h π^*` of a family `C^{N-*} ⟶ C` along degreewise maps `π : C ⟶ D`. -/
def blockFam (π : ∀ k, C.X k ⟶ D.X k) (h : ∀ i k, (dualComplex J N C).X i ⟶ C.X k) :
    ∀ i k, (dualComplex J N D).X i ⟶ D.X k :=
  fun i k ↦ J.star (π (N - i)) ≫ h i k ≫ π k

lemma fam_eqToHom (π : ∀ k, C.X k ⟶ D.X k) {a b : ℤ} (h : a = b) :
    π a ≫ eqToHom (congrArg D.X h) = eqToHom (congrArg C.X h) ≫ π b := by
  subst h; simp only [eqToHom_refl, comp_id, id_comp]

lemma blockFam_transpose (π : ∀ k, C.X k ⟶ D.X k) (h : ∀ i k, (dualComplex J N C).X i ⟶ C.X k) :
    blockFam π (transposeHomFamily J N h) = transposeHomFamily J N (blockFam π h) := by
  funext i k
  simp only [blockFam, transposeHomFamily, bidual_hom_f, Linear.comp_units_smul,
    Linear.units_smul_comp, J.star_comp, J.star_star, assoc]
  rw [fam_eqToHom π (sub_sub_cancel N k)]

lemma blockFam_smul_add [Linear ℚ V] (π : ∀ k, C.X k ⟶ D.X k) (q : ℚ)
    (h h' : ∀ i k, (dualComplex J N C).X i ⟶ C.X k) :
    blockFam π (q • (h + h')) = q • (blockFam π h + blockFam π h') := by
  funext i k
  simp only [dualComplex_X, blockFam, Pi.smul_apply, Pi.add_apply, smul_add, add_comp,
      Linear.smul_comp, comp_add, Linear.comp_smul]

lemma star_fam_XIsoOfEq (π : ∀ k, C.X k ⟶ D.X k) {a b : ℤ} (h : a = b) :
    J.star (π a) ≫ (C.XIsoOfEq h).hom = (D.XIsoOfEq h).hom ≫ J.star (π b) := by
  subst h; simp only [XIsoOfEq_rfl, Iso.refl_hom, comp_id, id_comp]

end BlockFam

section Block2

variable {V : Type u} [Category.{v} V] [Preadditive V] [HasBinaryBiproducts V]
  [HasFiniteBiproducts V] {J : StrictInvolution V} {N : ℤ}
  {B : SymPoincare J N} (X : PairOn B) (Y : PairOn B.neg)

section Linear

variable [Linear ℚ V]

lemma blockFam_δφZ : blockFam (J := J) (N := N) (C := Glue.U (σU B) X Y) (unionπX X Y)
    (Glue.δφZ (σU B) X Y).hom = X.δφ.hom := by
  have e₁ : blockFam (J := J) (N := N) (C := Glue.U (σU B) X Y) (unionπX X Y)
      (Glue.Hns (σU B) X Y).hom = X.δφ.hom := by
    funext i k; exact block_Hns X Y i k
  have e₂ : transposeHomFamily J N X.δφ.hom = X.δφ.hom := by
    have h := X.symm
    rwa [IsSymmHomotopy, transposeHomotopy_hom] at h
  rw [Glue.δφZ, symmHomotopy_hom, blockFam_smul_add, blockFam_transpose, e₁, e₂, ← two_smul ℚ,
    smul_smul]
  norm_num

lemma block_δφZ (i k : ℤ) : J.star (unionπX X Y (N - i)) ≫ (Glue.δφZ (σU B) X Y).hom i k ≫
    unionπX X Y k = X.δφ.hom i k :=
  congrFun (congrFun (blockFam_δφZ X Y) i) k

/-- **The `D_X`-block of the union structure is the top of `X`**. -/
lemma block_union_φ (r : ℤ) : J.star (unionπX X Y (N + 1 - r)) ≫ (X.union Y).φ.f r ≫
    unionπX X Y r = relTop X.δφ r := by
  rw [union_φ_f, relTop, relTop, assoc, ← assoc (J.star _),
    star_fam_XIsoOfEq (C := Glue.U (σU B) X Y) (unionπX X Y), assoc, block_δφZ]

end Linear

@[reassoc]
lemma ιW_f_pU_f (r : ℤ) : (Glue.ιW (σU B) X Y).f r ≫ (Glue.pU (σU B) X Y).f r =
    X.pD.f r ≫ (Glue.ιW (σU B) X Y).f r := by
  rw [← comp_f, Glue.ιW_pU, comp_f]

@[reassoc]
lemma pU_f_unionπX (r : ℤ) :
    (Glue.pU (σU B) X Y).f r ≫ unionπX X Y r = unionπX X Y r ≫ X.pD.f r := by
  simp only [homotopyCofiber_X, unionπX, sumComplex_X, sumFst_f, BinaryBiproduct.bicone_fst,
      coneMap_f_sndX_assoc, Glue.pS, add_f_apply, comp_f, sumInl_f, BinaryBiproduct.bicone_inl,
      sumSnd_f, BinaryBiproduct.bicone_snd, sumInr_f, BinaryBiproduct.bicone_inr, add_comp, assoc,
      BinaryBicone.inl_fst, comp_id, BinaryBicone.inr_fst, comp_zero, add_zero]

/-- The union idempotent splits into its `B`-, `D_X`- and `D_Y`-parts. -/
lemma pU_f_decomp (r : ℤ) : (Glue.pU (σU B) X Y).f r =
    (fstX (Glue.u (σU B) X Y) r (r - 1) (by simp only [ComplexShape.down_Rel, sub_add_cancel]) ≫
        (B.p.f (r - 1) ≫ inlX (Glue.u (σU B) X Y) (r - 1) r (by simp)) :
          (Glue.U (σU B) X Y).X r ⟶ (Glue.U (σU B) X Y).X r) +
      unionπX X Y r ≫ X.pD.f r ≫ (Glue.ιW (σU B) X Y).f r +
      ((sndX (Glue.u (σU B) X Y) r ≫ (sumSnd (Glue.bS X Y)).f r) ≫
        (Y.pD.f r ≫ (Glue.ιY (σU B) X Y).f r) :
          (Glue.U (σU B) X Y).X r ⟶ (Glue.U (σU B) X Y).X r) := by
  conv_lhs => rw [← id_comp ((Glue.pU (σU B) X Y).f r),
    cone.id_X (Glue.u (σU B) X Y) r (r - 1) (by simp only [ComplexShape.down_Rel, sub_add_cancel])]
  simp only [add_comp, assoc, inlX_coneMap_f, inrX_coneMap_f, unionπX, Glue.ιW, Glue.ιY,
    Glue.pS, comp_f, add_f_apply, sumFst_f, sumSnd_f, sumInl_f, sumInr_f, inr_f, comp_add]
  abel

end Block2

namespace CZ

variable {A : InvCat}

/-- The cut of `X : C_ℤ(A)` at `0`: `E = X|_{(-∞, 0)}`, `U = X|_{[0, ∞)}`. -/
abbrev low (X : A.cz) : Splitting X := cut X (fun v ↦ v < 0)

/-- The cut idempotent minus the identity, sandwiching `f`: entries vanish outside the rows
`[0, b]`. -/
lemma factorsThrough_idem_cross {X Y : A.cz} (f : X ⟶ Y) :
    FactorsThrough (bdd A) ((low X).idem ≫ f ≫ (𝟙 Y - (low Y).idem)) := by
  obtain ⟨b, hb⟩ := f.2
  refine factorsThrough_bdd_of_rows _ 0 b fun w v h ↦ ?_
  rw [cut_idem, cut_idem, comp_sub, comp_sub, comp_id, sub_apply, diag_comp_apply,
    diag_comp_apply, comp_diag_apply]
  by_cases hv : v < 0
  · by_cases hw : w < 0
    · simp only [hv, ↓reduceIte, id_comp, hw, comp_id, sub_self]
    · rw [hb w v (by rw [lt_abs]; omega)]; simp only [comp_zero, zero_comp, sub_self]
  · simp only [hv, ↓reduceIte, zero_comp, sub_self]

/-- A map from the negative part of `X` to the nonnegative part of `Y` factors through a bounded
object (its entries live in the rows `[0, b]`). -/
lemma factorsThrough_low_cross {X Y : A.cz} (f : X ⟶ Y) :
    FactorsThrough (bdd A) ((low X).ιE ≫ f ≫ (low Y).πU) := by
  have e : (low X).ιE ≫ f ≫ (low Y).πU =
      (low X).ιE ≫ ((low X).idem ≫ f ≫ (𝟙 Y - (low Y).idem)) ≫ (low Y).πU := by
    have t : 𝟙 Y - (low Y).idem = (low Y).πU ≫ (low Y).ιU := by
      rw [Splitting.idem, ← (low Y).total]; abel
    rw [t, Splitting.idem]
    simp only [assoc, Splitting.ιU_πU, comp_id]
    rw [← assoc (low X).ιE (low X).πE, (low X).ιE_πE, id_comp]
  rw [e, ← assoc]
  exact ((factorsThrough_idem_cross f).comp_left _).comp_right _

lemma low_E_bdd_of_posHalf {X : A.cz} (hX : posHalf A X) : bdd A (low X).E := by
  obtain ⟨c, hc⟩ := hX
  refine bdd_iff.2 ⟨c, -1, fun v hv ↦ ?_⟩
  rcases hv with hv | hv
  · have h0 : IsZero (X.obj v) := hc v hv
    change IsZero (if v < 0 then splitE (X.obj v) else splitU (X.obj v)).E
    split_ifs
    · exact h0
    · exact isZero_zero _
  · exact isZero_cut_E X _ (by omega)

lemma low_E_bdd_of_bdd {X : A.cz} (hX : bdd A X) : bdd A (low X).E :=
  low_E_bdd_of_posHalf hX.1

lemma low_U_bdd_of_negHalf {X : A.cz} (hX : negHalf A X) : bdd A (low X).U := by
  obtain ⟨c, hc⟩ := hX
  refine bdd_iff.2 ⟨0, c, fun v hv ↦ ?_⟩
  change IsZero (if v < 0 then splitE (X.obj v) else splitU (X.obj v)).U
  split_ifs with h
  · exact isZero_zero _
  · rcases hv with hv | hv
    · omega
    · exact hc v hv

variable (A) in
/-- The bounded filtration of `C_ℤ(A)`. -/
abbrev bddF : KaroubiFiltration A.cz := bddFiltration A

/-- The projection `C_ℤ(A) ⟶ C_ℤ(A)/C_ℤ^{bdd}(A)` on morphisms. -/
abbrev pr {X Y : A.cz} (f : X ⟶ Y) := (bddF A).proj.F.map f

@[reassoc]
lemma pr_comp {X Y Z : A.cz} (f : X ⟶ Y) (g : Y ⟶ Z) : pr (f ≫ g) = pr f ≫ pr g :=
  (bddF A).proj.F.map_comp f g

lemma pr_eq_iff {X Y : A.cz} (f g : X ⟶ Y) : pr f = pr g ↔ FactorsThrough (bdd A) (f - g) :=
  (bddF A).proj_map_eq_iff f g

lemma pr_eq_zero {X Y : A.cz} {f : X ⟶ Y} (h : FactorsThrough (bdd A) f) : pr f = 0 := by
  rw [← (bddF A).proj.F.map_zero, pr_eq_iff, sub_zero]
  exact h

/-- On an object of the negative half-line, `π_E ι_E = 1` modulo bounded objects. -/
lemma proj_πE_ιE_of_negHalf {X : A.cz} (hX : negHalf A X) :
    pr ((low X).πE ≫ (low X).ιE) = 𝟙 _ := by
  rw [← (bddF A).proj.F.map_id, pr_eq_iff]
  have e : (low X).πE ≫ (low X).ιE - 𝟙 X = -((low X).πU ≫ (low X).ιU) := by
    rw [← (low X).total]; abel
  rw [e]
  exact (FactorsThrough.of_mem (low_U_bdd_of_negHalf hX) _ _).neg

/-- **The lower germ functor** on underlying categories. -/
@[simps, implicit_reducible]
def lowGermF : A.cz ⥤ (bddF A).quot where
  obj X := (bddF A).proj.F.obj (low X).E
  map {X Y} f := pr ((low X).ιE ≫ f ≫ (low Y).πE)
  map_id X := by
    rw [id_comp, (low X).ιE_πE]
    exact (bddF A).proj.F.map_id _
  map_comp {X Y Z} f g := by
    rw [← Functor.map_comp, pr_eq_iff]
    have e : (low X).ιE ≫ (f ≫ g) ≫ (low Z).πE -
        ((low X).ιE ≫ f ≫ (low Y).πE) ≫ (low Y).ιE ≫ g ≫ (low Z).πE =
        ((low X).ιE ≫ f ≫ (low Y).πU) ≫ (low Y).ιU ≫ g ≫ (low Z).πE := by
      have t := (low Y).total
      calc _ = (low X).ιE ≫ f ≫ ((low Y).πE ≫ (low Y).ιE + (low Y).πU ≫ (low Y).ιU) ≫ g ≫
            (low Z).πE - ((low X).ιE ≫ f ≫ (low Y).πE) ≫ (low Y).ιE ≫ g ≫ (low Z).πE := by
              rw [t, id_comp, assoc]
        _ = _ := by simp only [add_comp, comp_add, assoc]; abel
    rw [e]
    exact (factorsThrough_low_cross f).comp_right _

instance : (lowGermF (A := A)).Additive where
  map_add {X Y f g} := by
    simp only [lowGermF_map, add_comp, comp_add, Functor.map_add]

variable (A) in
/-- **The lower germ functor** `C_ℤ(A) ⟶ C_ℤ(A)/C_ℤ^{bdd}(A)`, `X ↦ X|_{(-∞,0)}`. -/
@[implicit_reducible]
def lowGerm : A.cz ⟶ (bddF A).quot where
  F := lowGermF
  map_star {X Y} f := by
    change pr _ = (quotInvolution A.cz.inv (bdd A)).star (pr _)
    erw [quotInvolution_star_map]
    congr 1
    rw [A.cz.inv.star_comp, A.cz.inv.star_comp, star_cut_ιE, star_cut_πE, assoc]

lemma lowGerm_map {X Y : A.cz} (f : X ⟶ Y) :
    (lowGerm A).F.map f = pr ((low X).ιE ≫ f ≫ (low Y).πE) := rfl

lemma lowGerm_obj (X : A.cz) : (lowGerm A).F.obj X = (bddF A).proj.F.obj (low X).E := rfl

lemma isZero_lowGerm_obj_of_bdd {X : A.cz} (hX : bdd A X) : IsZero ((lowGerm A).F.obj X) :=
  (bddF A).isZero_proj_obj (low_E_bdd_of_bdd hX)

lemma isZero_lowGerm_obj_of_posHalf {X : A.cz} (hX : posHalf A X) :
    IsZero ((lowGerm A).F.obj X) :=
  (bddF A).isZero_proj_obj (low_E_bdd_of_posHalf hX)

/-- A composite through an object killed by `lowGerm` is killed. -/
lemma lowGerm_map_comp_eq_zero {X Y Z : A.cz} (f : X ⟶ Y) (g : Y ⟶ Z)
    (h : IsZero ((lowGerm A).F.obj Y)) : (lowGerm A).F.map (f ≫ g) = 0 := by
  rw [Functor.map_comp, h.eq_of_src ((lowGerm A).F.map g) 0, comp_zero]

/-! ### Naturality of `[ι_E]`, `[π_E]` on the negative half-line -/

@[reassoc]
lemma pr_ιE_πE (X : A.cz) : pr (low X).ιE ≫ pr (low X).πE = 𝟙 _ := by
  rw [← Functor.map_comp, (low X).ιE_πE]; exact (bddF A).proj.F.map_id _

@[reassoc]
lemma pr_πE_ιE {X : A.cz} (hX : negHalf A X) : pr (low X).πE ≫ pr (low X).ιE = 𝟙 _ := by
  rw [← Functor.map_comp]; exact proj_πE_ιE_of_negHalf hX

@[reassoc]
lemma lowGerm_map_pr_ιE {X Y : A.cz} (hY : negHalf A Y) (f : X ⟶ Y) :
    (lowGerm A).F.map f ≫ pr (low Y).ιE = pr (low X).ιE ≫ pr f := by
  rw [lowGerm_map, pr_comp, pr_comp, assoc, assoc, pr_πE_ιE hY, comp_id]

@[reassoc]
lemma pr_πE_lowGerm_map {X Y : A.cz} (hX : negHalf A X) (f : X ⟶ Y) :
    pr (low X).πE ≫ (lowGerm A).F.map f = pr f ≫ pr (low Y).πE := by
  rw [lowGerm_map, pr_comp, pr_comp, pr_πE_ιE_assoc hX]

lemma star_pr {X Y : A.cz} (f : X ⟶ Y) : (bddF A).quot.inv.star (pr f) = pr (A.cz.inv.star f) :=
  ((bddF A).proj.map_star f).symm

/-! ### The germ of a closed complex in the negative half-line -/

section NegGerm

variable {N : ℤ} (Z : SymPair A.cz.inv N) (hU : ∀ r, bdd A (Z.bd.C.X r))
  (hD : ∀ r, negHalf A (Z.D.X r))

/-- `[ι_E] : D⁻ ⟶ D` modulo bounded objects, for `D` in the negative half-line. -/
def negGermι : (lowGerm A).mapC Z.D ⟶ (bddF A).proj.mapC Z.D where
  f r := pr (low (Z.D.X r)).ιE
  comm' r r' _ := by
    change _ = (lowGerm A).F.map _ ≫ _
    rw [lowGerm_map_pr_ιE (hD r')]
    rfl

/-- `[π_E] : D ⟶ D⁻` modulo bounded objects, for `D` in the negative half-line. -/
def negGermπ : (bddF A).proj.mapC Z.D ⟶ (lowGerm A).mapC Z.D where
  f r := pr (low (Z.D.X r)).πE
  comm' r r' _ := by
    change _ ≫ (lowGerm A).F.map _ = _
    rw [pr_πE_lowGerm_map (hD r)]
    rfl

lemma negGermι_f (r : ℤ) : (negGermι Z hD).f r = pr (low (Z.D.X r)).ιE := rfl

lemma negGermπ_f (r : ℤ) : (negGermπ Z hD).f r = pr (low (Z.D.X r)).πE := rfl

/-- **On the negative half-line, the germ at `-∞` of a pair with bounded boundary is its image
modulo bounded objects.** -/
def negGermIso : (Z.toClosed (lowGerm A) fun r ↦ isZero_lowGerm_obj_of_bdd (hU r)).HomotopyIsometry
    (Z.toQuot (bddF A) hU) where
  f := negGermι Z hD ≫ (bddF A).proj.mapH Z.pD
  g := negGermπ Z hD ≫ (lowGerm A).mapH Z.pD
  f_kar := by
    ext r
    simp only [SymPair.closedOfIsZero_p, SymPair.map_pD, comp_f, negGermι_f, InvFunctor.mapH,
      Functor.mapHomologicalComplex_map_f, assoc]
    rw [lowGerm_map_pr_ιE_assoc (hD r), ← Functor.map_comp, ← Functor.map_comp, ← comp_f,
      ← comp_f, Z.pD_idem, Z.pD_idem]
  g_kar := by
    ext r
    simp only [SymPair.closedOfIsZero_p, SymPair.map_pD, comp_f, negGermπ_f, InvFunctor.mapH,
      Functor.mapHomologicalComplex_map_f, assoc]
    rw [← pr_πE_lowGerm_map_assoc (hD r), ← Functor.map_comp, ← Functor.map_comp, ← comp_f,
      ← comp_f, Z.pD_idem, Z.pD_idem]
  fg := Homotopy.ofEq (by
    ext r
    simp only [SymPair.closedOfIsZero_p, SymPair.map_pD, comp_f, negGermπ_f, negGermι_f,
      InvFunctor.mapH, Functor.mapHomologicalComplex_map_f, assoc]
    rw [← pr_πE_lowGerm_map_assoc (hD r), pr_ιE_πE_assoc, ← Functor.map_comp, ← comp_f,
      Z.pD_idem])
  gf := Homotopy.ofEq (by
    ext r
    simp only [SymPair.closedOfIsZero_p, SymPair.map_pD, comp_f, negGermπ_f, negGermι_f,
      InvFunctor.mapH, Functor.mapHomologicalComplex_map_f, assoc]
    rw [lowGerm_map_pr_ιE_assoc (hD r), pr_πE_ιE_assoc (hD r), ← Functor.map_comp, ← comp_f,
      Z.pD_idem])
  conj := Homotopy.ofEq (by
    ext r
    simp only [SymPair.toClosed_φ_f, comp_f, dualHom_f, negGermι_f, InvFunctor.mapH,
      Functor.mapHomologicalComplex_map_f, assoc, (bddF A).quot.inv.star_comp, star_pr]
    erw [star_cut_ιE]
    rw [lowGerm_map_pr_ιE_assoc (hD r), pr_πE_ιE_assoc (hD _), ← Functor.map_comp,
      ← Functor.map_comp]
    congr 1
    exact (PairData.ofPairOn Z.toPairOn).star_pD_comp_relTop_assoc r _ |>.trans
      ((PairData.ofPairOn Z.toPairOn).relTop_comp_pD r))

end NegGerm

/-! ### The germ of a union at `-∞` -/

section UnionGerm

variable {N : ℤ} {B : SymPoincare A.cz.inv N} (X : PairOn B) (Y : PairOn B.neg)
  (hB : ∀ r, bdd A (B.C.X r)) (hY : ∀ r, posHalf A (Y.D.X r))

include hB in
/-- The germ `[π_X] : (X ∪ Y)⁻ ⟶ D_X⁻` of the projection onto the `D_X`-summand: a chain map
modulo bounded objects (its defect factors through the bounded boundary `B`). -/
def unionGermπ : (lowGerm A).mapC (X.union Y).C ⟶ (lowGerm A).mapC X.D where
  f r := (lowGerm A).F.map (unionπX X Y r)
  comm' r r' h := by
    dsimp only [InvFunctor.mapC, Functor.mapHomologicalComplex_obj_d]
    rw [← Functor.map_comp, ← Functor.map_comp]
    have e : (Glue.U (σU B) X Y).d r r' ≫ unionπX X Y r' =
        (fstX (Glue.u (σU B) X Y) r r' h ≫ ((Glue.u (σU B) X Y).f r' ≫
          (sumFst (Glue.bS X Y)).f r') : (Glue.U (σU B) X Y).X r ⟶ X.D.X r') +
            unionπX X Y r ≫ X.D.d r r' := by
      simp only [homotopyCofiber_d, unionπX, d_sndX_assoc _ _ _ h, add_comp,
        assoc]
      rw [(sumFst (Glue.bS X Y)).comm r r']
      simp only [homotopyCofiber_X, sumFst_f, BinaryBiproduct.bicone_fst,
          BinaryBiproduct.bicone_inl, BinaryBicone.inl_fst, comp_id, BinaryBiproduct.bicone_snd,
          BinaryBiproduct.bicone_inr, BinaryBicone.inr_fst, comp_zero, add_zero, sumComplex_X,
          add_comp, assoc]
    rw [show (X.union Y).C.d r r' = (Glue.U (σU B) X Y).d r r' from rfl, e, Functor.map_add,
      lowGerm_map_comp_eq_zero _ _ (isZero_lowGerm_obj_of_bdd (hB r')),
      zero_add]

lemma unionGermπ_f (r : ℤ) : (unionGermπ X Y hB).f r = (lowGerm A).F.map (unionπX X Y r) := rfl

include hY in
/-- **The germ at `-∞` of the union `X ∪ Y` is the closed germ of `X`** (`D_X` with its top
structure), when the boundary is bounded and `Y` lies in the positive half-line. -/
def unionGermIso : ((X.union Y).map (lowGerm A)).HomotopyIsometry
    (X.toPair.toClosed (lowGerm A) fun r ↦ isZero_lowGerm_obj_of_bdd (hB r)) where
  f := unionGermπ X Y hB ≫ (lowGerm A).mapH X.pD
  g := (lowGerm A).mapH (X.pD ≫ Glue.ιW (σU B) X Y)
  f_kar := by
    ext r
    simp only [SymPair.closedOfIsZero_p, SymPair.map_pD, comp_f,
      unionGermπ_f, InvFunctor.mapH, Functor.mapHomologicalComplex_map_f, ← Functor.map_comp,
      PairOn.toPair_pD, assoc]
    congr 1
    rw [union_p, pU_f_unionπX_assoc, X.pD_idem_f_assoc, X.pD_idem_f]
  g_kar := by
    ext r
    simp only [SymPair.closedOfIsZero_p, SymPair.map_pD, comp_f,
      InvFunctor.mapH, Functor.mapHomologicalComplex_map_f, ← Functor.map_comp, PairOn.toPair_pD]
    congr 1
    rw [union_p, assoc, ιW_f_pU_f, X.pD_idem_f_assoc, X.pD_idem_f_assoc]
  fg := Homotopy.ofEq (by
    ext r
    simp only [comp_f, unionGermπ_f, InvFunctor.mapH,
      Functor.mapHomologicalComplex_map_f, ← Functor.map_comp, union_p]
    rw [pU_f_decomp, Functor.map_add, Functor.map_add,
      lowGerm_map_comp_eq_zero _ _ (isZero_lowGerm_obj_of_bdd (hB (r - 1))),
      lowGerm_map_comp_eq_zero _ _ (isZero_lowGerm_obj_of_posHalf (hY r)), zero_add, add_zero]
    congr 1
    simp only [assoc, X.pD_idem_f_assoc])
  gf := Homotopy.ofEq (by
    ext r
    simp only [SymPair.closedOfIsZero_p, SymPair.map_pD, comp_f, unionGermπ_f, InvFunctor.mapH,
      Functor.mapHomologicalComplex_map_f, ← Functor.map_comp, PairOn.toPair_pD, assoc]
    congr 1
    rw [ιW_f_unionπX_assoc, X.pD_idem_f])
  conj := Homotopy.ofEq (by
    ext r
    simp only [InvFunctor.mapDual_f, SymPair.toClosed_φ_f, comp_f,
      dualHom_f, unionGermπ_f, InvFunctor.mapH, Functor.mapHomologicalComplex_map_f,
      ← (lowGerm A).map_star, ← Functor.map_comp]
    congr 1
    rw [A.cz.inv.star_comp]
    simp only [assoc]
    rw [reassoc_of% (block_union_φ X Y r)]
    exact (PairData.ofPairOn X).star_pD_comp_relTop_assoc r _ |>.trans
      ((PairData.ofPairOn X).relTop_comp_pD r))

end UnionGerm

end CZ

end

end HSFormal.LTheory

end

end _Consolidated_001

-- Source: HSFormal.LTheory.Model.LiftingClosedSubTrace
section _Consolidated_002

@[expose] public section

/-!
# The trace cobordism of the relative boundary construction on a closed complex

For a closed `(N+1)`-dimensional Poincaré complex `Q` of an `InvCat` `A`, the face
`W = PairData.ofClosedZero Q` (a pair on the zero boundary) and any triad
`T : TriadOn W (PairData.zero zeroP)` (module 10, in **general degrees**: `p_E` supported in
`[0, N + 2]`, no connectivity), the trace `M = Σ⁻¹Cone(Φ_W)` of module 10 is the top of a raw
Poincaré pair

  `j = (i₀', i₁') : Q ⊕ -Z ⟶ M`, relative structure `0` (the triad cycle vanishes on the nose,
  `trace_cycle`),

whose boundary contains the **raw** new face `Z = (Z_D, p_Z, δφ_Z)` (`Z_D` lives in
`[-1, N + 2]`).  This is a `RawPair` (`unionRaw`).

**Poincaré duality** (`isKarEquiv_unionRaw`, Wall's two-out-of-three on a ladder): the dual of
the degreewise split sequence `Cone(i₁') ⟶ Cone(j) ⟶ Cone(Q ⟶ 0)` sits over the split sequence
`Σ⁻¹Cone(Q ⟶ 0) ⟶ M ⟶ E^{N+2-*}` of `M = Σ⁻¹Cone(Φ_W)`, with vertical maps `±φ_Q` (left),
the relative duality `Ψ` of `j` (middle) and `-i_T^*` (right; `i_T : E ≃ Cone(i₁')`,
`isKarEquiv_iT`).  The squares commute on the nose.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber

noncomputable section

namespace TriadOn

/-- The idempotent `p_Q ⊕ 0` of `Cone(Q ⟶ 0)`. -/
abbrev _root_.HSFormal.LTheory.SymPoincare.zconeIdem {A : InvCat} {N : ℤ} (Q : SymPoincare A.inv N) :
    zcone Q.C ⟶ zcone Q.C :=
  coneMap Q.p (0 : (HomologicalComplex.zero : ChainComplex A ℤ) ⟶ HomologicalComplex.zero)
    (by simp only [comp_zero])

lemma _root_.HSFormal.LTheory.SymPoincare.zconeIdem_idem {A : InvCat} {N : ℤ}
    (Q : SymPoincare A.inv N) : Q.zconeIdem ≫ Q.zconeIdem = Q.zconeIdem :=
  coneMap_idem _ Q.p_idem (by simp only [comp_zero])

/-- The left vertical map of the ladder, `-(±φ_Q) : (Cone(Q ⟶ 0))^{N+2-*} ⟶ Σ⁻¹Cone(Q ⟶ 0)`. -/
def _root_.HSFormal.LTheory.SymPoincare.zconeDual {A : InvCat} {N : ℤ} (Q : SymPoincare A.inv (N + 1)) :
    dualComplex A.inv (N + 1 + 1) (zcone Q.C) ⟶ desusp (zcone Q.C) :=
  -((zconeDualIso Q.C A.inv (N + 1)).hom ≫ Q.φ ≫ (zconeIso Q.C).hom)

lemma _root_.HSFormal.LTheory.SymPoincare.zconeDual_f {A : InvCat} {N : ℤ}
    (Q : SymPoincare A.inv (N + 1)) (r : ℤ) :
    Q.zconeDual.f r = (r + 1).negOnePow • A.inv.star (inlX (0 : Q.C ⟶ HomologicalComplex.zero) (N + 1 - r)
      (N + 1 + 1 - r) (down_rel_sub (N + 1) r)) ≫ Q.φ.f r ≫
        inlX (0 : Q.C ⟶ HomologicalComplex.zero) r (r + 1) (down_rel_succ r) := by
  simp only [dualComplex_X, homotopyCofiber_X, desusp_X, SymPoincare.zconeDual, neg_f_apply,
      comp_f, zconeDualIso_hom_f, zconeDualIsoX_hom, zconeIso_hom_f, Linear.units_smul_comp,
      Int.negOnePow_succ, Units.neg_smul]

lemma _root_.HSFormal.LTheory.SymPoincare.zconeDualIso_conj {A : InvCat} {N : ℤ}
    (Q : SymPoincare A.inv (N + 1)) :
    (zconeDualIso Q.C A.inv (N + 1)).hom ≫ dualHom A.inv (N + 1) Q.p ≫
      (zconeDualIso Q.C A.inv (N + 1)).inv = dualHom A.inv (N + 1 + 1) Q.zconeIdem := by
  ext r
  simp only [comp_f, zconeDualIso_hom_f, zconeDualIso_inv_f, zconeDualIsoX_hom, zconeDualIsoX_inv,
    dualHom_f, Linear.units_smul_comp, Linear.comp_units_smul, smul_smul, Int.units_mul_self,
    one_smul, star_coneMap_f _ (N + 1 + 1 - r) (N + 1 - r) (down_rel_sub (N + 1) r), zero_f,
    A.inv.star_zero, zero_comp, comp_zero, add_zero]

lemma _root_.HSFormal.LTheory.SymPoincare.zconeIso_conj {A : InvCat} {N : ℤ}
    (Q : SymPoincare A.inv N) :
    (zconeIso Q.C).inv ≫ Q.p ≫ (zconeIso Q.C).hom = desuspMap Q.zconeIdem := by
  ext r
  simp only [desusp_X, homotopyCofiber_X, zconeIso_inv, coneFst, comp_f, zconeIso_hom_f,
      desuspMap_f, coneMap_f _ (r + 1) r (down_rel_succ r), zero_f, zero_comp, comp_zero, add_zero]

lemma _root_.HSFormal.LTheory.SymPoincare.isKarEquiv_zconeDual {A : InvCat} {N : ℤ}
    (Q : SymPoincare A.inv (N + 1)) :
    IsKarEquiv (dualHom A.inv (N + 1 + 1) Q.zconeIdem) (desuspMap Q.zconeIdem) Q.zconeDual := by
  have h := ((isPoincare_iff.mp Q.poincare).conjIso
    (zconeDualIso Q.C A.inv (N + 1)).symm).conjIsoRight (zconeIso Q.C)
  simp only [Iso.symm_inv, Iso.symm_hom, Q.zconeDualIso_conj, Q.zconeIso_conj] at h
  exact h.neg.of_eq (by simp only [assoc, SymPoincare.zconeDual])

lemma _root_.HSFormal.LTheory.SymPoincare.zconeDual_kar {A : InvCat} {N : ℤ}
    (Q : SymPoincare A.inv (N + 1)) :
    dualHom A.inv (N + 1 + 1) Q.zconeIdem ≫ Q.zconeDual ≫ desuspMap Q.zconeIdem = Q.zconeDual := by
  rw [← Q.zconeDualIso_conj, ← Q.zconeIso_conj]
  simp only [SymPoincare.zconeDual, neg_comp, comp_neg, assoc, Iso.inv_hom_id_assoc,
    Iso.hom_inv_id_assoc, SymPoincare.dualHom_p_comp_φ_assoc, SymPoincare.φ_comp_p_assoc]

variable {A : InvCat} {N : ℤ} {Q : SymPoincare A.inv (N + 1)}
  (T : TriadOn (PairData.ofClosedZero Q) (PairData.zero (zeroP (J := A.inv) (N := N))))
  (hW : (PairData.ofClosedZero Q).IsPoincare)

lemma isZero_zeroP_C (r : ℤ) : IsZero ((zeroP (J := A.inv) (N := N)).C.X r) :=
  isZero_zeroP_X r

/-- The raw closed new face `(Z_D, p_Z, δφ_Z)` (supported in `[-1, N + 2]`). -/
abbrev Zr : RawSym A.inv (N + 1) := (T.relBdRaw hW).rawClosed isZero_zeroP_C

/-- The bicones of `Q ⊕ Z`. -/
abbrev bT (r : ℤ) : BinaryBicone (Q.C.X r) (T.ZD.X r) := BinaryBiproduct.bicone _ _

/-- The raw boundary `Q ⊕ -Z` of the trace. -/
abbrev Bu : RawSym A.inv (N + 1) := (RawSym.ofSymPoincare Q).sum (T.Zr hW).neg T.bT

/-- The boundary map `j = (i₀', i₁') : Q ⊕ Z ⟶ M`. -/
@[implicit_reducible]
def jU : sumComplex T.bT ⟶ T.MD := sumFst T.bT ≫ T.i₀' + sumSnd T.bT ≫ T.i₁'

@[reassoc (attr := simp)]
lemma sumInl_jU : sumInl T.bT ≫ T.jU = T.i₀' := by simp only [jU, comp_add, sumInl_sumFst_assoc,
    sumInl_sumSnd_assoc, zero_comp, add_zero]

@[reassoc (attr := simp)]
lemma sumInr_jU : sumInr T.bT ≫ T.jU = T.i₁' := by simp only [jU, comp_add, sumInr_sumFst_assoc,
    zero_comp, sumInr_sumSnd_assoc, zero_add]

lemma Zr_φ_f (r : ℤ) : (T.Zr hW).φ.f r = T.R (N + 1 - r) r (by omega) ≫ T.pZ.f r := by
  simp only [RelRawPair.rawClosed, relBdRaw_pD, dualComplex_X, relBdRaw_D_X,
      PairData.ofClosedZero_D, homotopyCofiber_X, RelRawPair.topHom_f, relBdRaw_j, relBdRaw_δφ,
      relTop_δφZ, desusp_X, desuspMap_f]

/-- **The triad cycle of the trace vanishes**: `j (φ_Q ⊕ -φ_Z) j^* = 0`. -/
lemma jU_cycle : dualHom A.inv (N + 1) T.jU ≫ (T.Bu hW).φ ≫ T.jU = 0 := by
  have e₁ : dualHom A.inv (N + 1) T.jU ≫ dualHom A.inv (N + 1) (sumInl T.bT) =
      dualHom A.inv (N + 1) T.i₀' := by rw [← dualHom_comp, sumInl_jU]
  have e₂ : dualHom A.inv (N + 1) T.jU ≫ dualHom A.inv (N + 1) (sumInr T.bT) =
      dualHom A.inv (N + 1) T.i₁' := by rw [← dualHom_comp, sumInr_jU]
  simp only [Bu, RawSym.sum_φ, RawSym.ofSymPoincare_φ, RawSym.neg_φ, comp_add, add_comp, assoc,
    sumInl_jU, sumInr_jU, reassoc_of% e₁, reassoc_of% e₂]
  ext r
  have h := T.trace_cycle (N + 1 - r) r (by omega)
  simp only [XIsoOfEq_rfl, Iso.refl_hom, id_comp, PairData.relTop_ofClosedZero] at h
  simp only [add_f_apply, comp_f, dualHom_f, neg_f_apply, Zr_φ_f, zero_f, neg_comp, comp_neg,
    assoc, h]
  abel

@[reassoc (attr := simp)]
lemma p_i₀' : Q.p ≫ T.i₀' = T.i₀' := T.pD_i₀'

lemma jU_kar : (T.Bu hW).p ≫ T.jU ≫ T.pM = T.jU := by
  simp only [Bu, RawSym.sum_p, RawSym.ofSymPoincare_C, RawSym.neg_C, RelRawPair.rawClosed_C,
      RawSym.ofSymPoincare_p, RawSym.neg_p, RelRawPair.rawClosed_p, relBdRaw_pD, jU, add_comp,
      assoc, i₀'_pM, i₁'_pM, comp_add, sumInl_sumFst_assoc, p_i₀', sumInr_sumFst_assoc, zero_comp,
      comp_zero, add_zero, sumInl_sumSnd_assoc, sumInr_sumSnd_assoc, pZ_i₁', zero_add]

/-- The relative structure `0` of the trace. -/
@[implicit_reducible]
def δφU : Homotopy (dualHom A.inv (N + 1) T.jU ≫ (T.Bu hW).φ ≫ T.jU) 0 :=
  Homotopy.ofEq (T.jU_cycle hW)

/-! #### The ladder -/

/-- `Cone(i₁') ⟶ Cone(j)`, induced by `Z ⊂ Q ⊕ Z`. -/
@[implicit_reducible]
def ιU : cone T.i₁' ⟶ cone T.jU := coneMap (sumInr T.bT) (𝟙 T.MD) (by simp)

/-- `Cone(j) ⟶ Cone(Q ⟶ 0)`, induced by `Q ⊕ Z ⟶ Q`. -/
@[implicit_reducible]
def πU : cone T.jU ⟶ zcone Q.C := coneMap (sumFst T.bT) 0 (by simp only [comp_zero])

/-- The idempotent `(p_Q ⊕ p_Z) ⊕ p_M` of `Cone(j)`. -/
abbrev eU : cone T.jU ⟶ cone T.jU :=
  coneMap (T.Bu hW).p T.pM (comm_of_kar (T.Bu hW).p_idem T.pM_idem (T.jU_kar hW))

lemma eU_idem : T.eU hW ≫ T.eU hW = T.eU hW := coneMap_idem _ (T.Bu hW).p_idem T.pM_idem

/-- The degreewise split sequence `0 ⟶ Cone(i₁') ⟶ Cone(j) ⟶ Cone(Q ⟶ 0) ⟶ 0`. -/
def splitU : DegreewiseSplit T.ιU T.πU where
  t n := fstX T.jU n (n - 1) (down_rel_pred n) ≫ (T.bT (n - 1)).snd ≫
      inlX T.i₁' (n - 1) n (down_rel_pred n) + sndX T.jU n ≫ inrX T.i₁' n
  s n := fstX (0 : Q.C ⟶ HomologicalComplex.zero) n (n - 1) (down_rel_pred n) ≫
    (T.bT (n - 1)).inl ≫ inlX T.jU (n - 1) n (down_rel_pred n)
  it n := by
    apply ext_from_X T.i₁' (n - 1) n (down_rel_pred n) <;> simp [ιU]
  sq n := by
    apply ext_from_X (0 : Q.C ⟶ HomologicalComplex.zero) (n - 1) n (down_rel_pred n)
    · simp only [homotopyCofiber_X, desusp_X, PairData.ofClosedZero_D, BinaryBiproduct.bicone_inl,
        πU, assoc, inlX_coneMap_f, sumComplex_X, sumFst_f, BinaryBiproduct.bicone_fst,
        BinaryBicone.inl_fst_assoc, zcone_fstX_inlX, comp_id]
    · exact (isZero_zero A).eq_of_src _ _
  total n := by
    apply ext_from_X T.jU (n - 1) n (down_rel_pred n)
    · simp only [ιU, πU, comp_add, add_comp, inlX_fstX_assoc, inlX_sndX_assoc, zero_comp,
        add_zero, assoc, inlX_coneMap_f, sumInr_f, inlX_coneMap_f_assoc, sumFst_f,
        BinaryBiproduct.bicone_fst, BinaryBiproduct.bicone_snd,
        BinaryBiproduct.bicone_inl, BinaryBiproduct.bicone_inr]
      rw [← assoc, ← assoc, ← add_comp, add_comm (biprod.snd ≫ biprod.inr), biprod.total]
      exact (id_comp _).trans (comp_id _).symm
    · simp only [desusp_X, PairData.ofClosedZero_D, homotopyCofiber_X, sumComplex_X,
        BinaryBiproduct.bicone_snd, ιU, add_comp, assoc, inlX_coneMap_f, sumInr_f,
        BinaryBiproduct.bicone_inr, inrX_coneMap_f, id_f, id_comp, πU, BinaryBiproduct.bicone_inl,
        coneMap_f_fstX_assoc, sumFst_f, BinaryBiproduct.bicone_fst, comp_add, inrX_fstX_assoc,
        zero_comp, inrX_sndX_assoc, zero_add, add_zero, comp_id]

lemma eMT_ιU : T.eMT ≫ T.ιU = T.ιU ≫ T.eU hW := by
  rw [ιU, coneMap_comp, coneMap_comp]
  exact coneMap_eq_of_eq _ _ (by simp [Bu]) (by simp)

lemma eU_πU : T.eU hW ≫ T.πU = T.πU ≫ Q.zconeIdem := by
  rw [πU, coneMap_comp, coneMap_comp]
  exact coneMap_eq_of_eq _ _ (by simp [Bu]) (by simp)

/-- The top row (before dualizing) as a Kar split sequence. -/
def karSplitU : KarSplit T.eMT (T.eU hW) Q.zconeIdem T.ιU T.πU :=
  KarSplit.ofDegreewise T.splitU T.eMT_idem (T.eU_idem hW) Q.zconeIdem_idem (T.eMT_ιU hW) (T.eU_πU hW)

/-! #### The squares -/

@[reassoc (attr := simp)]
lemma star_biprod_fst_inl (X Y : A) :
    A.inv.star (biprod.fst : X ⊞ Y ⟶ X) ≫ A.inv.star (biprod.inl : X ⟶ X ⊞ Y) = 𝟙 X := by
  rw [← A.inv.star_comp, biprod.inl_fst, A.inv.star_id]

@[reassoc (attr := simp)]
lemma star_biprod_fst_inr (X Y : A) :
    A.inv.star (biprod.fst : X ⊞ Y ⟶ X) ≫ A.inv.star (biprod.inr : Y ⟶ X ⊞ Y) = 0 := by
  rw [← A.inv.star_comp, biprod.inr_fst, A.inv.star_zero]

@[reassoc (attr := simp)]
lemma inl_jU_f (r : ℤ) : (biprod.inl : Q.C.X r ⟶ Q.C.X r ⊞ T.ZD.X r) ≫ T.jU.f r = T.i₀'.f r := by
  simp only [desusp_X, PairData.ofClosedZero_D, homotopyCofiber_X, jU, add_f_apply, sumComplex_X,
      comp_f, sumFst_f, BinaryBiproduct.bicone_fst, i₀'_f, PairData.ofClosedZero_pD, sumSnd_f,
      BinaryBiproduct.bicone_snd, desuspMap_f, comp_add, BinaryBicone.inl_fst_assoc,
      BinaryBicone.inl_snd_assoc, zero_comp, add_zero]

@[reassoc (attr := simp)]
lemma inr_jU_f (r : ℤ) : (biprod.inr : T.ZD.X r ⟶ Q.C.X r ⊞ T.ZD.X r) ≫ T.jU.f r = T.i₁'.f r := by
  simp only [desusp_X, PairData.ofClosedZero_D, homotopyCofiber_X, jU, add_f_apply, sumComplex_X,
      comp_f, sumFst_f, BinaryBiproduct.bicone_fst, i₀'_f, PairData.ofClosedZero_pD, sumSnd_f,
      BinaryBiproduct.bicone_snd, desuspMap_f, comp_add, BinaryBicone.inr_fst_assoc, zero_comp,
      BinaryBicone.inr_snd_assoc, zero_add]

@[reassoc (attr := simp)]
lemma i₀'_f_fstX (r : ℤ) : T.i₀'.f r ≫ fstX T.ΦW (r + 1) r (down_rel_succ r) = 0 := by
  simp only [PairData.ofClosedZero_D, dualComplex_X, desusp_X, homotopyCofiber_X, i₀'_f,
      PairData.ofClosedZero_pD, assoc, inrX_fstX, comp_zero]

@[reassoc (attr := simp)]
lemma i₁'_f_fstX (r : ℤ) : T.i₁'.f r ≫ fstX T.ΦW (r + 1) r (down_rel_succ r) =
    fstX T.Φ (r + 1) r (down_rel_succ r) ≫ (dualHom A.inv (N + 1 + 1) T.pE).f r := by
  simp only [desusp_X, PairData.ofClosedZero_D, homotopyCofiber_X, dualComplex_X, desuspMap_f,
      coneMap_f_fstX, dualHom_f]

@[reassoc (attr := simp)]
lemma φ_f_p_f (r : ℤ) : Q.φ.f r ≫ Q.p.f r = Q.φ.f r := by
  rw [← comp_f, Q.φ_comp_p]

@[simp]
lemma relTop_δφU (r : ℤ) : relTop (T.δφU hW) r = 0 := by
  simp only [desusp_X, PairData.ofClosedZero_D, homotopyCofiber_X, relTop, RawSym.sum_φ,
      RawSym.ofSymPoincare_C, RawSym.neg_C, RelRawPair.rawClosed_C, RawSym.ofSymPoincare_φ,
      RawSym.neg_φ, RelRawPair.rawClosed_φ, δφU, Homotopy.ofEq, Pi.zero_apply, comp_zero]

@[reassoc]
lemma R_fstX (s k : ℤ) (h : s + k = N + 1) :
    T.R s k h ≫ fstX T.Φ (k + 1) k (down_rel_succ k) =
      (k + 1).negOnePow • (A.inv.star (inrX T.Φ (s + 1)) ≫ A.inv.star (inrX T.i₀ (s + 1)) ≫
        (T.E.XIsoOfEq (by omega : s + 1 = N + 1 + 1 - k)).hom) := by
  simp only [desusp_X, PairData.ofClosedZero_D, homotopyCofiber_X, dualComplex_X, R,
      PairData.ofClosedZero_j, PairData.relTop_ofClosedZero, add_comp, Linear.units_smul_comp,
      assoc, inlX_fstX, comp_id, inrX_fstX, comp_zero, add_zero, smul_zero]

@[reassoc]
lemma relTop_δφZ_fstX (r : ℤ) : relTop T.δφZ r ≫ fstX T.Φ (r + 1) r (down_rel_succ r) =
    (r + 1).negOnePow • (A.inv.star (inrX T.Φ (N + 1 - r + 1)) ≫
      A.inv.star (inrX T.i₀ (N + 1 - r + 1)) ≫ (T.E.XIsoOfEq (by omega)).hom ≫
        (dualHom A.inv (N + 1 + 1) T.pE).f r) := by
  rw [relTop_δφZ, assoc, desuspMap_f, coneMap_f_fstX, R_fstX_assoc]
  simp only [Linear.units_smul_comp, assoc]

lemma square_leftU : dualHom A.inv (N + 1 + 1) T.πU ≫ relDuality (T.δφU hW) =
    Q.zconeDual ≫ desuspMap (inr T.ΦW) := by
  ext r
  simp only [dualComplex_X, homotopyCofiber_X, desusp_X, PairData.ofClosedZero_D, jU, πU,
      RawSym.sum_φ, RawSym.ofSymPoincare_C, RawSym.neg_C, RelRawPair.rawClosed_C,
      RawSym.ofSymPoincare_φ, RawSym.neg_φ, RelRawPair.rawClosed_φ, comp_f, dualHom_f,
      relDuality_f, relTop_δφU, comp_zero, sumComplex_X, neg_comp, comp_neg, add_f_apply,
      relBdRaw_D_X, sumInl_f, BinaryBiproduct.bicone_inl, neg_f_apply, sumInr_f,
      BinaryBiproduct.bicone_inr, RelRawPair.topHom_f, relBdRaw_j, relBdRaw_δφ, sumFst_f,
      BinaryBiproduct.bicone_fst, i₀'_f, PairData.ofClosedZero_pD, sumSnd_f,
      BinaryBiproduct.bicone_snd, desuspMap_f, comp_add, add_comp, assoc,
      BinaryBicone.inl_fst_assoc, φ_f_p_f_assoc, BinaryBicone.inr_fst_assoc, zero_comp, neg_zero,
      add_zero, BinaryBicone.inl_snd_assoc, BinaryBicone.inr_snd_assoc, zero_add, smul_add,
      smul_neg, Linear.comp_units_smul, star_coneMap_f_star_inlX_assoc, star_biprod_fst_inl_assoc,
      star_biprod_fst_inr_assoc, smul_zero, SymPoincare.zconeDual_f, inr_f, Linear.units_smul_comp]

lemma iT_ιU_f (r : ℤ) : T.iT.f (N + 1 + 1 - r) ≫ T.ιU.f (N + 1 + 1 - r) =
    T.pE.f _ ≫ (T.E.XIsoOfEq (by omega : N + 1 + 1 - r = N + 1 - r + 1)).hom ≫
      inrX T.i₀ (N + 1 - r + 1) ≫ inrX T.Φ (N + 1 - r + 1) ≫ biprod.inr ≫
        inlX T.jU (N + 1 - r) (N + 1 + 1 - r) (down_rel_sub (N + 1) r) := by
  rw [iT_f, T.ιT_eq _ _ (N + 1 - r) _ (by omega)]
  simp only [homotopyCofiber_X, ιT, PairData.ofClosedZero_D, ιU, assoc, inlX_coneMap_f, desusp_X,
      sumComplex_X, sumInr_f, BinaryBiproduct.bicone_inr]

lemma square_rightU : dualHom A.inv (N + 1 + 1) T.ιU ≫ (-dualHom A.inv (N + 1 + 1) T.iT) =
    relDuality (T.δφU hW) ≫ coneFst T.ΦW := by
  ext r
  have e : (dualHom A.inv (N + 1 + 1) T.ιU ≫ (-dualHom A.inv (N + 1 + 1) T.iT)).f r =
      -A.inv.star (T.iT.f (N + 1 + 1 - r) ≫ T.ιU.f (N + 1 + 1 - r)) := by
    simp only [dualComplex_X, homotopyCofiber_X, comp_neg, neg_f_apply, comp_f, dualHom_f,
        A.inv.star_comp]
  rw [e, T.iT_ιU_f]
  simp only [jU, dualComplex_X, homotopyCofiber_X, PairData.ofClosedZero_D, A.inv.star_comp, assoc,
      BoundaryConstruction.star_XIsoOfEq_hom, RawSym.sum_φ, RawSym.ofSymPoincare_C, RawSym.neg_C,
      RelRawPair.rawClosed_C, RawSym.ofSymPoincare_φ, RawSym.neg_φ, RelRawPair.rawClosed_φ,
      coneFst, comp_f, desusp_X, relDuality_f, relTop_δφU, comp_zero, sumComplex_X, neg_comp,
      comp_neg, add_f_apply, dualHom_f, relBdRaw_D_X, sumInl_f, BinaryBiproduct.bicone_inl,
      neg_f_apply, sumInr_f, BinaryBiproduct.bicone_inr, RelRawPair.topHom_f, relBdRaw_j,
      relBdRaw_δφ, sumFst_f, BinaryBiproduct.bicone_fst, i₀'_f, PairData.ofClosedZero_pD, sumSnd_f,
      BinaryBiproduct.bicone_snd, desuspMap_f, comp_add, add_comp, BinaryBicone.inl_fst_assoc,
      φ_f_p_f_assoc, BinaryBicone.inr_fst_assoc, zero_comp, neg_zero, add_zero,
      BinaryBicone.inl_snd_assoc, BinaryBicone.inr_snd_assoc, zero_add, smul_add, smul_neg,
      Linear.units_smul_comp, inrX_fstX, smul_zero, coneMap_f_fstX, relTop_δφZ_fstX_assoc,
      star_pE_f_idem, Linear.comp_units_smul, units_smul_units_smul_self]

/-! #### Poincaré duality of the trace pair -/

lemma Bu_p_jU : (T.Bu hW).p ≫ T.jU = T.jU ≫ T.pM :=
  comm_of_kar (T.Bu hW).p_idem T.pM_idem (T.jU_kar hW)

lemma jU_pM : T.jU ≫ T.pM = T.jU := by simp only [jU, add_comp, assoc, i₀'_pM, i₁'_pM]

/-- **Wall's two-out-of-three for the trace**: the relative duality `Ψ : Cone(j)^{N+2-*} ⟶ M` of
the trace pair `j : Q ⊕ -Z ⟶ M` is a Kar equivalence. -/
theorem isKarEquiv_unionRaw :
    IsKarEquiv (dualHom A.inv (N + 1 + 1) (T.eU hW)) T.pM (relDuality (T.δφU hW)) := by
  have hpE := dualHom_idem (J := A.inv) (N := N + 1 + 1) T.pE_idem
  refine isKarEquiv_middle_of_comm (dualHom_idem Q.zconeIdem_idem) (dualHom_idem (T.eU_idem hW))
    (dualHom_idem T.eMT_idem) (by rw [← desuspMap_comp]; exact congrArg desuspMap Q.zconeIdem_idem)
    T.pM_idem hpE ?_ ?_
    (desuspMap_inr_comm T.ΦW T.ΦW_comm) (coneFst_comm T.ΦW T.ΦW_comm)
    ((T.karSplitU hW).dual A.inv (N + 1 + 1))
    (desuspConeKarSplit T.ΦW (dualHom_idem T.pE_idem) Q.zconeIdem_idem T.ΦW_comm) Q.zconeDual_kar ?_ ?_
    (T.square_leftU hW) (T.square_rightU hW) Q.isKarEquiv_zconeDual T.isKarEquiv_iT.dualHom.neg
  · rw [← dualHom_comp, ← dualHom_comp, T.eU_πU hW]
  · rw [← dualHom_comp, ← dualHom_comp, T.eMT_ιU hW]
  · exact relDuality_kar (T.δφU hW) T.pM_idem (T.Bu_p_jU hW) T.jU_pM
      (T.Bu hW).dualHom_p_comp_φ (fun r r' ↦ by simp [δφU, Homotopy.ofEq])
  · simp only [neg_comp, comp_neg]
    rw [← dualHom_comp, ← dualHom_comp, T.pE_iT, T.iT_eMT]

/-- **The trace pair** `j = (i₀', i₁') : Q ⊕ -Z ⟶ M` with relative structure `0`, a raw Poincaré
pair (its boundary contains the raw new face `Z`). -/
@[implicit_reducible]
def unionRaw : RawPair A.inv (N + 1) where
  C := sumComplex T.bT
  p := (T.Bu hW).p
  p_idem := (T.Bu hW).p_idem
  φ := (T.Bu hW).φ
  φ_kar := (T.Bu hW).φ_kar
  φ_symm := (T.Bu hW).symm
  φ_poincare := (T.Bu hW).poincare
  D := T.MD
  pD := T.pM
  pD_idem := T.pM_idem
  support := T.pM_support
  j := T.jU
  j_kar := T.jU_kar hW
  δφ := T.δφU hW
  δφ_kar r r' := by simp only [dualComplex_X, desusp_X, PairData.ofClosedZero_D, homotopyCofiber_X,
      dualHom_f, desuspMap_f, PairData.ofClosedZero_pD, RawSym.sum_φ, RawSym.ofSymPoincare_C,
      RawSym.neg_C, RelRawPair.rawClosed_C, RawSym.ofSymPoincare_φ, RawSym.neg_φ,
      RelRawPair.rawClosed_φ, δφU, Homotopy.ofEq, Pi.zero_apply, zero_comp, comp_zero]
  symm := by
    rw [IsSymmHomotopy, transposeHomotopy_hom]
    funext r r'
    simp only [dualComplex_X, desusp_X, PairData.ofClosedZero_D, homotopyCofiber_X,
        transposeHomFamily, RawSym.sum_φ, RawSym.ofSymPoincare_C, RawSym.neg_C,
        RelRawPair.rawClosed_C, RawSym.ofSymPoincare_φ, RawSym.neg_φ, RelRawPair.rawClosed_φ, δφU,
        Homotopy.ofEq, Pi.zero_apply, StrictInvolution.star_zero, bidual_hom_f,
        Linear.comp_units_smul, zero_comp, smul_zero]
  poincare := T.isKarEquiv_unionRaw hW

@[simp] lemma unionRaw_p : (T.unionRaw hW).p = (T.Bu hW).p := rfl
@[simp] lemma unionRaw_φ : (T.unionRaw hW).φ = (T.Bu hW).φ := rfl

end TriadOn

end

end HSFormal.LTheory

end

end _Consolidated_002
