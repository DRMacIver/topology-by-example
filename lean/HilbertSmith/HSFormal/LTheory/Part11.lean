/-
Copyright (c) 2026 A. Dabrowski, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Core.Part03
public import HSFormal.Core.Part04
public import HSFormal.LTheory.Part03
public import HSFormal.LTheory.Part04
public import HSFormal.LTheory.Part05
public import HSFormal.LTheory.Part06
public import HSFormal.LTheory.Part07
public import HSFormal.LTheory.Part10

/-!
# `HSFormal.LTheory.Part11`

Consolidated from 10 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: HSFormal.LTheory.Model.Bdry
section _Consolidated_001

@[expose] public section

/-!
# The boundary map `∂` of the colimit model (lower L-theory model, module 18)

`blueprint/lower-L-construction.md` §3.2 ("Lifting pairs (definition of ∂)"), §4 row 18 and §6
(signs): for a Karoubi filtration `F : U ⊂ A`, the boundary
`Lmodel.bdry F hF n : Lmodel (A/U) (n + 1) →+ Lmodel U n` and the interface fields `bdry`,
`bdry_natural`, `bsign`, `bdry_pair` of `LowerLTheory` (`Interface.lean`) for `L = Lmodel`.

## The hypothesis (L2)

Uniqueness of lifting pairs (module 17, relative lifting) is isolated as one `Prop`:

* `KaroubiFiltration.LiftingPairNull F`: for every level `k`, every closed `(N+1)`-complex `D`
  over `C_ℤ^{∘k}(A/U)` with `0 ≤ N + 1` which is **null-cobordant** (over `Kar`), and every
  lifting pair `P` at level `k + 1` of `D ⊗ ℝ`, the boundary class `[∂P]` vanishes in the colimit
  `Lmodel U n` (`N + 1 = n + (k + 1)`), i.e. after finitely many further transitions.  This is
  (L2) verbatim: "a lifting pair whose `D` bounds has null-cobordant boundary".
* It is equivalent (`liftingPairUnique_iff`) to the class form `LiftingPairUnique F`: lifting
  pairs of `D₁ ⊗ ℝ`, `D₂ ⊗ ℝ` with `[D₁] = [D₂]` have equal boundary classes in the colimit.
* `LiftingPairNullAll` is the hypothesis for all filtrations, under which `Lmodel.bdryAll`,
  `bdryAll_natural`, `bdryAll_pair` are the interface fields verbatim.

Everything else is proved here.  Well-definedness of `∂` on a single complex (any two lifting
pairs, `LiftingPairNull.of_bdClsAt_eq`) comes from (L2) for `D ⊕ -D` and the lifting pair
`P₁ ⊕ -P₂`; additivity from **sums of lifting pairs** (`LiftingPair.sum`, `sum_bdCls`:
`X₁ ⊕ X₂` with `(X₁ ⊕ X₂).toQuot ≃ X₁.toQuot ⊕ X₂.toQuot`, `SymPair.toQuotSumIsometry`, and
`(X₁ ⊕ X₂).bdLift = X₁.bdLift ⊕ X₂.bdLift`, `SymPair.bdLift_sum`); vanishing on null-cobordant
complexes is (L2) itself, so the level map `bdLevel` descends to `Lconc` by `Lconc.lift`.

## Main definitions and results

* `KaroubiFiltration.bdVal n k D = ι_{k+1}((-1)^{k+1} [∂P])` for the chosen lifting pair `P` at
  level `k + 1` of `D ⊗ ℝ` (`nonempty_liftingPairAt_succ`), `bdVal_eq` (any `P` gives the same
  value), `bdLevel` (the level homomorphism), `bdLevel_tensorLine` (**compatibility with the
  transitions**: `P.lineNeg` is a lifting pair of `D ⊗ ℝ ⊗ ℝ` with
  `σ_{k+2}[∂ P.lineNeg] = σ_{k+1}[∂P] ⊗ ℝ`, `lineNeg_sgnBdClsAt`).
* `Lmodel.bdry F hF n` via `Lmodel.lift`; `bdry_of`; the defining formula `bdry_ofDeg_cls`.
* `Lmodel.bdry_natural` (H1 naturality, `LiftingPairAt.map`, `map_sgnBdClsAt`,
  `LineData.Hom.symMapIsometry`).
* `Lmodel.bsign = fun _ ↦ 1` and `Lmodel.bdry_pair` (H2: `X.liftingPairAt`'s line `-(X ⊗ ℝ)` is
  a lifting pair at level `1` of `X.toQuot ⊗ ℝ` with `σ_1[∂] = [X.bdLift] ⊗ ℝ`,
  `liftingPairAt_lineNeg_sgnBdClsAt`, then `of_tensorLine`).
* Infrastructure: `SymPoincare.HomotopyIsometry.sum`, `SymPair.sum`, `LineData.sym_neg`,
  `LiftingPairAt.ofIsometryAt`/`negAt`/`sumAt`.

## Negative degrees

Lifting pairs of `D ⊗ ℝ` are only known to exist for `0 ≤ dim D = n + k + 1`
(`nonempty_liftingPairAt_succ`).  At levels with `n + k + 1 < 0` the group
`Lconc (C_ℤ^{∘k}(A/U)) (n + k + 1)` is `0` (`Lconc.cls_eq_zero_of_neg`), so `bdVal` is defined
as `0` there and compatibility with the transitions out of such a level is trivial (its source
is `0`); every class of `Lmodel (A/U) (n + 1)` is in any case represented at every
sufficiently large level (`of_transit`), in particular at one with `n + k + 1 ≥ 0`.  For `bdry_pair` with `N + 1 < 0` both sides vanish (`[X.bdLift] ∈ Lconc U N = 0`).
The interface demands nothing else in low degrees.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression

noncomputable section

attribute [local implicit_reducible] InvCat.czIter SymPair.map SymPair.closedOfIsZero SymPair.neg
  SymPair.toPairOn PairOn.toPair CZ.mapIter CZ.lineHom

/-! ### Sums of homotopy isometries -/

namespace SymPoincare.HomotopyIsometry

variable {V : Type*} [Category V] [Preadditive V] {J : StrictInvolution V} {N : ℤ}
  {P P' Q Q' : SymPoincare J N}

/-- **Sums of homotopy isometries**: `P ≃ P'` and `Q ≃ Q'` give `P ⊕ Q ≃ P' ⊕ Q'` (along any
bicones). -/
def sum (e : P.HomotopyIsometry P') (e' : Q.HomotopyIsometry Q')
    (b : ∀ r, BinaryBicone (P.C.X r) (Q.C.X r)) (b' : ∀ r, BinaryBicone (P'.C.X r) (Q'.C.X r)) :
    (P.sum Q b).HomotopyIsometry (P'.sum Q' b') where
  f := sumFst b ≫ e.f ≫ sumInl b' + sumSnd b ≫ e'.f ≫ sumInr b'
  g := sumFst b' ≫ e.g ≫ sumInl b + sumSnd b' ≫ e'.g ≫ sumInr b
  f_kar := by simp [add_comp, comp_add]
  g_kar := by simp [add_comp, comp_add]
  fg := homotopyCongr (((e.fg.compLeft (sumFst b)).compRight (sumInl b)).add
      ((e'.fg.compLeft (sumSnd b)).compRight (sumInr b))) (by simp [add_comp, comp_add])
    (by simp)
  gf := homotopyCongr (((e.gf.compLeft (sumFst b')).compRight (sumInl b')).add
      ((e'.gf.compLeft (sumSnd b')).compRight (sumInr b'))) (by simp [add_comp, comp_add])
    (by simp)
  conj := homotopyCongr (((e.conj.compLeft (dualHom J N (sumInl b'))).compRight (sumInl b')).add
      ((e'.conj.compLeft (dualHom J N (sumInr b'))).compRight (sumInr b')))
    (by simp [add_comp, comp_add, dualHom_comp])
    (by simp)

end SymPoincare.HomotopyIsometry

/-! ### Sums of Poincaré pairs and their images modulo `U` -/

namespace PairSum

variable {V : Type*} [Category V] [Preadditive V] [HasBinaryBiproducts V]
  {J : StrictInvolution V} {N : ℤ} {P Q : SymPoincare J N} (X : PairOn P) (Z : PairOn Q)
  (b : ∀ r, BinaryBicone (P.C.X r) (Q.C.X r))

/-- The relative top structure of a sum of pairs is the sum of the relative top structures. -/
lemma relTop_δφ (r : ℤ) :
    relTop (δφ X Z b) r =
      J.star ((sumInl (bD X Z)).f (N + 1 - r)) ≫ relTop X.δφ r ≫ (sumInl (bD X Z)).f r +
        J.star ((sumInr (bD X Z)).f (N + 1 - r)) ≫ relTop Z.δφ r ≫ (sumInr (bD X Z)).f r := by
  simp only [relTop, δφ_hom, Homotopy.compLeft_hom, Homotopy.compRight_hom, dualHom_f, comp_add,
    star_f_XIsoOfEq_assoc, assoc]

end PairSum

namespace SymPair

variable {A : InvCat} {N : ℤ}

/-- **The direct sum of Poincaré pairs** `X ⊕ Z` (`PairOn.sum`), with boundary
`X.bd ⊕ Z.bd` along the given bicones. -/
@[implicit_reducible]
def sum (X Z : SymPair A.inv N) (b : ∀ r, BinaryBicone (X.bd.C.X r) (Z.bd.C.X r)) :
    SymPair A.inv N :=
  (X.toPairOn.sum Z.toPairOn b).toPair

@[simp]
lemma sum_bd (X Z : SymPair A.inv N) (b : ∀ r, BinaryBicone (X.bd.C.X r) (Z.bd.C.X r)) :
    (X.sum Z b).bd = X.bd.sum Z.bd b := rfl

variable (F : KaroubiFiltration A)

/-- The bicones of the images modulo `U` of the tops of two pairs. -/
abbrev quotSumBicone (X Z : SymPair A.inv N) (r : ℤ) :
    BinaryBicone (F.proj.F.obj (X.D.X r)) (F.proj.F.obj (Z.D.X r)) :=
  F.proj.F.mapBinaryBicone (PairSum.bD X.toPairOn Z.toPairOn r)

/-- **`toQuot` of a sum of pairs is the sum of the `toQuot`s** (a strict isometry with identity
components). -/
def toQuotSumIsometry (X Z : SymPair A.inv N) (b : ∀ r, BinaryBicone (X.bd.C.X r) (Z.bd.C.X r))
    (hX : ∀ r, F.U (X.bd.C.X r)) (hZ : ∀ r, F.U (Z.bd.C.X r))
    (hS : ∀ r, F.U ((X.sum Z b).bd.C.X r)) :
    ((X.sum Z b).toQuot F hS).HomotopyIsometry
      ((X.toQuot F hX).sum (Z.toQuot F hZ) (quotSumBicone F X Z)) :=
  .ofIso (Hom.isoOfComponents (fun _ ↦ Iso.refl _) (fun r r' _ ↦ by
      simp only [Iso.refl_hom, SymPoincare.sum_C, quotSumBicone, Functor.mapBinaryBicone_fst,
        Functor.mapBinaryBicone_inl, Functor.mapBinaryBicone_snd, Functor.mapBinaryBicone_inr]
      exact (id_comp _).trans (comp_id _).symm))
    (by
      ext r
      simp only [comp_f, closedOfIsZero_p, map_pD, add_f_apply, sumFst_f, sumInl_f, sumSnd_f,
        sumInr_f, quotSumBicone, Functor.mapBinaryBicone_fst, Functor.mapBinaryBicone_inl,
        Functor.mapBinaryBicone_snd, Functor.mapBinaryBicone_inr, InvFunctor.mapH,
        Functor.mapHomologicalComplex_map_f, ← Functor.map_comp]
      exact (id_comp _).trans (comp_id _).symm)
    (by
      ext r
      simp only [comp_f, dualHom_f, closedOfIsZero_φ, topHom_f, map_top]
      rw [show (X.sum Z b).top r = relTop (PairSum.δφ X.toPairOn Z.toPairOn b) r from rfl,
        PairSum.relTop_δφ]
      simp only [add_f_apply, comp_f, dualHom_f, topHom_f, map_top, sumInl_f, sumInr_f,
        quotSumBicone, Functor.mapBinaryBicone_inl, Functor.mapBinaryBicone_inr,
        ← F.proj.map_star]
      erw [F.quot.inv.star_id, id_comp]
      exact comp_id _)

/-- The bicones in `U` of the boundary of a sum of pairs. -/
abbrev subSumBicone (X Z : SymPair A.inv N) (b : ∀ r, BinaryBicone (X.bd.C.X r) (Z.bd.C.X r))
    (hX : ∀ r, F.U (X.bd.C.X r)) (hZ : ∀ r, F.U (Z.bd.C.X r))
    (hS : ∀ r, F.U ((X.sum Z b).bd.C.X r)) (r : ℤ) :
    BinaryBicone ((X.bdLift F hX).C.X r) ((Z.bdLift F hZ).C.X r) :=
  subBicone F.U (b r) (hS r)

/-- **`bdLift` of a sum of pairs is the sum of the `bdLift`s** (on the nose). -/
lemma bdLift_sum (X Z : SymPair A.inv N) (b : ∀ r, BinaryBicone (X.bd.C.X r) (Z.bd.C.X r))
    (hX : ∀ r, F.U (X.bd.C.X r)) (hZ : ∀ r, F.U (Z.bd.C.X r))
    (hS : ∀ r, F.U ((X.sum Z b).bd.C.X r)) :
    (X.sum Z b).bdLift F hS =
      (X.bdLift F hX).sum (Z.bdLift F hZ) (subSumBicone F X Z b hX hZ hS) := rfl

end SymPair

/-! ### Sums, negatives and transport of lifting pairs -/

namespace LineData

variable {A B : InvCat} (L : LineData A B) {N : ℤ}

/-- `(-P) ⊗ ℝ = -(P ⊗ ℝ)`. -/
lemma sym_neg (P : SymPoincare A.inv N) : L.sym P.neg = (L.sym P).neg :=
  SymPoincare.ext_of_φ rfl HEq.rfl (heq_of_eq (by
    rw [sym_φ, SymPoincare.neg_φ, SymPoincare.neg_φ, sym_φ, map_neg, comp_neg]))

end LineData

namespace KaroubiFiltration.LiftingPair

variable {A : InvCat} {F : KaroubiFiltration A} {N : ℤ} {D₁ D₂ : SymPoincare F.quot.inv (N + 1)}
  (P₁ : F.LiftingPair D₁) (P₂ : F.LiftingPair D₂)

/-- Unitary bicones of the boundaries of two lifting pairs. -/
abbrev bdBicone (r : ℤ) : BinaryBicone (P₁.X.bd.C.X r) (P₂.X.bd.C.X r) :=
  (Lconc.ub P₁.X.bd P₂.X.bd r).toBinaryBicone

lemma sum_mem (r : ℤ) : F.U ((P₁.X.sum P₂.X (bdBicone P₁ P₂)).bd.C.X r) :=
  haveI := F.additive
  IsAdditiveSub.biprod_mem _ (Lconc.ub P₁.X.bd P₂.X.bd r).isBilimit (P₁.mem r) (P₂.mem r)

/-- **The sum of lifting pairs is a lifting pair of the sum**: `X₁ ⊕ X₂` (boundary
`Y₁ ⊕ Y₂ ⊂ U`) with `(X₁ ⊕ X₂).toQuot = X₁.toQuot ⊕ X₂.toQuot ≃ D₁ ⊕ D₂`. -/
def sum (c : ∀ r, BinaryBicone (D₁.C.X r) (D₂.C.X r)) : F.LiftingPair (D₁.sum D₂ c) where
  X := P₁.X.sum P₂.X (bdBicone P₁ P₂)
  mem := sum_mem P₁ P₂
  iso := (SymPair.toQuotSumIsometry F P₁.X P₂.X _ P₁.mem P₂.mem (sum_mem P₁ P₂)).trans
    (SymPoincare.HomotopyIsometry.sum P₁.iso P₂.iso _ c)

/-- The boundary class of a sum of lifting pairs is the sum of the boundary classes. -/
lemma sum_bdCls (c : ∀ r, BinaryBicone (D₁.C.X r) (D₂.C.X r)) :
    (P₁.sum P₂ c).bdCls = P₁.bdCls + P₂.bdCls := by
  change Lconc.cls ((P₁.X.sum P₂.X (bdBicone P₁ P₂)).bdLift F (sum_mem P₁ P₂)) = _
  rw [SymPair.bdLift_sum F _ _ _ P₁.mem P₂.mem, Lconc.cls_sum]

end KaroubiFiltration.LiftingPair

namespace KaroubiFiltration.LiftingPairAt

variable {A : InvCat} {F : KaroubiFiltration A} {N : ℤ} {j : ℕ}

/-- Change of target along an isometry, at level `j`. -/
def ofIsometryAt {D D' : SymPoincare (F.quot.czIter j).inv (N + 1)} (P : F.LiftingPairAt j D)
    (e : D.HomotopyIsometry D') : F.LiftingPairAt j D' :=
  LiftingPair.ofIsometry P (e.map (F.czIterQuotIso j).inv)

@[simp]
lemma ofIsometryAt_bdClsAt {D D' : SymPoincare (F.quot.czIter j).inv (N + 1)}
    (P : F.LiftingPairAt j D) (e : D.HomotopyIsometry D') :
    (P.ofIsometryAt e).bdClsAt = P.bdClsAt := rfl

@[simp]
lemma ofIsometryAt_sgnBdClsAt {D D' : SymPoincare (F.quot.czIter j).inv (N + 1)}
    (P : F.LiftingPairAt j D) (e : D.HomotopyIsometry D') :
    (P.ofIsometryAt e).sgnBdClsAt = P.sgnBdClsAt := rfl

/-- A lifting pair at level `j` of `-D`: the negated pair. -/
def negAt {D : SymPoincare (F.quot.czIter j).inv (N + 1)} (P : F.LiftingPairAt j D) :
    F.LiftingPairAt j D.neg :=
  (LiftingPair.neg P).ofIsometry (.ofEq' (SymPoincare.map_neg _ _).symm)

@[simp]
lemma negAt_bdClsAt {D : SymPoincare (F.quot.czIter j).inv (N + 1)} (P : F.LiftingPairAt j D) :
    P.negAt.bdClsAt = -P.bdClsAt := by
  change Lconc.map (F.czIterSubIso j).hom (LiftingPair.neg P).bdCls = _
  rw [LiftingPair.neg_bdCls, map_neg]

/-- **Sums at level `j`**: lifting pairs of `D₁`, `D₂` give a lifting pair of `D₁ ⊕ D₂`. -/
def sumAt {D₁ D₂ : SymPoincare (F.quot.czIter j).inv (N + 1)} (P₁ : F.LiftingPairAt j D₁)
    (P₂ : F.LiftingPairAt j D₂) (c : ∀ r, BinaryBicone (D₁.C.X r) (D₂.C.X r)) :
    F.LiftingPairAt j (D₁.sum D₂ c) :=
  (LiftingPair.sum P₁ P₂ fun r ↦ (F.czIterQuotIso j).inv.F.mapBinaryBicone (c r)).ofIsometry
    (SymPoincare.mapSum (F.czIterQuotIso j).inv D₁ D₂ c).symm

@[simp]
lemma sumAt_bdClsAt {D₁ D₂ : SymPoincare (F.quot.czIter j).inv (N + 1)}
    (P₁ : F.LiftingPairAt j D₁) (P₂ : F.LiftingPairAt j D₂)
    (c : ∀ r, BinaryBicone (D₁.C.X r) (D₂.C.X r)) :
    (P₁.sumAt P₂ c).bdClsAt = P₁.bdClsAt + P₂.bdClsAt := by
  change Lconc.map (F.czIterSubIso j).hom
    (LiftingPair.sum P₁ P₂ fun r ↦ (F.czIterQuotIso j).inv.F.mapBinaryBicone (c r)).bdCls = _
  rw [LiftingPair.sum_bdCls, map_add]

end KaroubiFiltration.LiftingPairAt

/-! ### The hypothesis (L2) -/

namespace KaroubiFiltration

variable {A : InvCat} (F : KaroubiFiltration A)

/-- **(L2), isolated for module 17** (`blueprint/lower-L-construction.md` §3.2 "(L2) Relative
lifting"): if a closed `(N+1)`-complex `D` over `C_ℤ^{∘k}(A/U)` (any Kar complex, `N + 1 ≥ 0`)
bounds over `Kar(C_ℤ^{∘k}(A/U))`, then the boundary `Y` of **every** lifting pair at level
`k + 1` of its transition image `D ⊗ ℝ` vanishes in the colimit `Lmodel U n`
(`n + k + 1 = N + 1`), i.e. after finitely many further transitions `⊗ ℝ`.  (The relative
lifting of the null-cobordism of `D ⊗ ℝ` rel the given lifting pair produces a null-cobordism of
`Y` over `Kar(C_ℤ^{∘(k+1)} U)`, possibly after one more transition for the free-ification.) -/
def LiftingPairNull : Prop :=
  ∀ (k : ℕ) {N : ℤ} (D : SymPoincare (F.quot.czIter k).inv (N + 1)), 0 ≤ N + 1 →
    NullCobordant D →
    ∀ (P : F.LiftingPairAt (k + 1) ((CZ.lineData (F.quot.czIter k)).sym D)) (n : ℤ)
      (h : N + 1 = n + ((k + 1 : ℕ) : ℤ)), Lmodel.ofDeg F.sub n (k + 1) h P.bdClsAt = 0

variable {F}

namespace LiftingPairNull

variable (hF : F.LiftingPairNull) {n : ℤ} {k : ℕ}
include hF

/-- (L2) in the level degrees of the colimit. -/
lemma of_bdClsAt {D : SymPoincare (F.quot.czIter k).inv (Lmodel.deg n k + 1)}
    (hN : 0 ≤ Lmodel.deg n k + 1) (hD : NullCobordant D)
    (P : F.LiftingPairAt (k + 1) ((CZ.lineData (F.quot.czIter k)).sym D)) :
    Lmodel.of F.sub n (k + 1) P.bdClsAt = 0 :=
  hF k D hN hD P n (by rw [Lmodel.deg_eq]; push_cast; ring)

/-- **Uniqueness of lifting pairs** (from (L2) applied to `D ⊕ -D` and the lifting pair
`P₁ ⊕ -P₂`): two lifting pairs at level `k + 1` of `D ⊗ ℝ` have the same boundary class in the
colimit. -/
lemma of_bdClsAt_eq {D : SymPoincare (F.quot.czIter k).inv (Lmodel.deg n k + 1)}
    (hN : 0 ≤ Lmodel.deg n k + 1)
    (P₁ P₂ : F.LiftingPairAt (k + 1) ((CZ.lineData (F.quot.czIter k)).sym D)) :
    Lmodel.of F.sub n (k + 1) P₁.bdClsAt = Lmodel.of F.sub n (k + 1) P₂.bdClsAt := by
  let L := CZ.lineData (F.quot.czIter k)
  let b : ∀ r, BinaryBicone (D.C.X r) (D.neg.C.X r) :=
    fun r ↦ (Lconc.ub D D.neg r).toBinaryBicone
  let c : ∀ r, BinaryBicone ((L.sym D).C.X r) ((L.sym D.neg).C.X r) :=
    fun r ↦ (Lconc.ub (L.sym D) (L.sym D.neg) r).toBinaryBicone
  let P₂' : F.LiftingPairAt (k + 1) (L.sym D.neg) :=
    P₂.negAt.ofIsometryAt (.ofEq' (L.sym_neg D).symm)
  let Q : F.LiftingPairAt (k + 1) (L.sym (D.sum D.neg b)) :=
    (P₁.sumAt P₂' c).ofIsometryAt (L.symSumIsometry D D.neg b c).symm
  have h := hF.of_bdClsAt hN (D.nullCobordant_sum_neg_self b) Q
  simp only [Q, P₂', LiftingPairAt.ofIsometryAt_bdClsAt, LiftingPairAt.sumAt_bdClsAt,
    LiftingPairAt.negAt_bdClsAt, map_add, map_neg] at h
  exact add_neg_eq_zero.mp h

/-- Uniqueness for the sign-normalized boundary classes. -/
lemma of_sgnBdClsAt_eq {D : SymPoincare (F.quot.czIter k).inv (Lmodel.deg n k + 1)}
    (hN : 0 ≤ Lmodel.deg n k + 1)
    (P₁ P₂ : F.LiftingPairAt (k + 1) ((CZ.lineData (F.quot.czIter k)).sym D)) :
    Lmodel.of F.sub n (k + 1) P₁.sgnBdClsAt = Lmodel.of F.sub n (k + 1) P₂.sgnBdClsAt := by
  rw [LiftingPairAt.sgnBdClsAt, LiftingPairAt.sgnBdClsAt, Units.smul_def, Units.smul_def,
    map_zsmul, map_zsmul, hF.of_bdClsAt_eq hN P₁ P₂]

end LiftingPairNull

/-! ### The boundary on a level -/

variable (F) in
/-- **The value of `∂` on a closed complex `D` at level `k`** (`dim D = n + k + 1`):
`ι_{k+1}(σ_{k+1} [Y])` for the chosen lifting pair `(Y ⟶ W)` at level `k + 1` of `D ⊗ ℝ`
(blueprint §6, `sgnBdClsAt`), and `0` in negative degree `n + k + 1 < 0` (where
`Lconc = 0` and lifting pairs need not exist). -/
def bdVal (n : ℤ) (k : ℕ) (D : SymPoincare (F.quot.czIter k).inv (Lmodel.deg n k + 1)) :
    Lmodel F.sub n :=
  if hN : 0 ≤ Lmodel.deg n k + 1 then
    Lmodel.of F.sub n (k + 1) (F.nonempty_liftingPairAt_succ k D hN).some.sgnBdClsAt
  else 0

variable {n : ℤ} {k : ℕ}

/-- **`∂` may be computed with any lifting pair** (given (L2)). -/
lemma bdVal_eq (hF : F.LiftingPairNull)
    {D : SymPoincare (F.quot.czIter k).inv (Lmodel.deg n k + 1)} (hN : 0 ≤ Lmodel.deg n k + 1)
    (P : F.LiftingPairAt (k + 1) ((CZ.lineData (F.quot.czIter k)).sym D)) :
    F.bdVal n k D = Lmodel.of F.sub n (k + 1) P.sgnBdClsAt := by
  rw [bdVal, dite_eq_left hN]
  exact hF.of_sgnBdClsAt_eq hN _ P

lemma bdVal_of_neg {D : SymPoincare (F.quot.czIter k).inv (Lmodel.deg n k + 1)}
    (hN : Lmodel.deg n k + 1 < 0) : F.bdVal n k D = 0 := by
  rw [bdVal, dite_eq_right (not_le.mpr hN)]

/-- **Additivity**: the sum of lifting pairs is a lifting pair of the sum. -/
lemma bdVal_sum (hF : F.LiftingPairNull) (D₁ D₂ : SymPoincare (F.quot.czIter k).inv
    (Lmodel.deg n k + 1)) (c : ∀ r, BinaryBicone (D₁.C.X r) (D₂.C.X r)) :
    F.bdVal n k (D₁.sum D₂ c) = F.bdVal n k D₁ + F.bdVal n k D₂ := by
  by_cases hN : 0 ≤ Lmodel.deg n k + 1
  · obtain ⟨P₁⟩ := F.nonempty_liftingPairAt_succ k D₁ hN
    obtain ⟨P₂⟩ := F.nonempty_liftingPairAt_succ k D₂ hN
    let L := CZ.lineData (F.quot.czIter k)
    let c' : ∀ r, BinaryBicone ((L.sym D₁).C.X r) ((L.sym D₂).C.X r) :=
      fun r ↦ (Lconc.ub (L.sym D₁) (L.sym D₂) r).toBinaryBicone
    let Q : F.LiftingPairAt (k + 1) (L.sym (D₁.sum D₂ c)) :=
      (P₁.sumAt P₂ c').ofIsometryAt (L.symSumIsometry D₁ D₂ c c').symm
    rw [bdVal_eq hF hN Q, bdVal_eq hF hN P₁, bdVal_eq hF hN P₂, ← map_add]
    congr 1
    simp only [Q, LiftingPairAt.sgnBdClsAt, LiftingPairAt.ofIsometryAt_bdClsAt,
      LiftingPairAt.sumAt_bdClsAt, smul_add]
  · rw [bdVal_of_neg (not_le.mp hN), bdVal_of_neg (not_le.mp hN), bdVal_of_neg (not_le.mp hN),
      add_zero]

/-- **(L2)**: null-cobordant complexes have boundary `0`. -/
lemma bdVal_eq_zero (hF : F.LiftingPairNull)
    {D : SymPoincare (F.quot.czIter k).inv (Lmodel.deg n k + 1)} (hD : NullCobordant D) :
    F.bdVal n k D = 0 := by
  by_cases hN : 0 ≤ Lmodel.deg n k + 1
  · obtain ⟨P⟩ := F.nonempty_liftingPairAt_succ k D hN
    rw [bdVal_eq hF hN P, LiftingPairAt.sgnBdClsAt, Units.smul_def, map_zsmul,
      hF.of_bdClsAt hN hD P, smul_zero]
  · exact bdVal_of_neg (not_le.mp hN)

variable (F) in
/-- **The boundary on the level `k`**, `Lconc (C_ℤ^{∘k}(A/U)) (n + k + 1) → Lmodel U n`. -/
def bdLevel (hF : F.LiftingPairNull) (n : ℤ) (k : ℕ) :
    Lconc (F.quot.czIter k) (Lmodel.deg n k + 1) →+ Lmodel F.sub n :=
  Lconc.lift (F.bdVal n k) (fun P Q _ ↦ bdVal_sum hF P Q _) (fun _ hP ↦ bdVal_eq_zero hF hP)

@[simp]
lemma bdLevel_cls (hF : F.LiftingPairNull)
    (D : SymPoincare (F.quot.czIter k).inv (Lmodel.deg n k + 1)) :
    F.bdLevel hF n k (Lconc.cls D) = F.bdVal n k D :=
  Lconc.lift_cls _ _ _ D

/-- **Compatibility with the transitions** (`lineNeg_sgnBdClsAt` and uniqueness):
`∂ [D ⊗ ℝ] = ∂ [D]`. -/
lemma bdLevel_tensorLine (hF : F.LiftingPairNull)
    (x : Lconc (F.quot.czIter k) (Lmodel.deg n k + 1)) :
    F.bdLevel hF n (k + 1) (Lconc.tensorLine (F.quot.czIter k) (Lmodel.deg n k + 1) x) =
      F.bdLevel hF n k x := by
  by_cases hN : 0 ≤ Lmodel.deg n k + 1
  · obtain ⟨D, rfl⟩ := Lconc.cls_surjective x
    obtain ⟨P⟩ := F.nonempty_liftingPairAt_succ k D hN
    have hN' : 0 ≤ Lmodel.deg n (k + 1) + 1 := by rw [Lmodel.deg_succ]; omega
    rw [Lconc.tensorLine_cls, bdLevel_cls, bdLevel_cls, bdVal_eq hF hN P,
      bdVal_eq hF hN' P.lineNeg, LiftingPairAt.lineNeg_sgnBdClsAt]
    exact Lmodel.of_tensorLine (k + 1) P.sgnBdClsAt
  · obtain ⟨D, rfl⟩ := Lconc.cls_surjective x
    rw [Lconc.cls_eq_zero_of_neg (not_le.mp hN) D, map_zero, map_zero, map_zero]

variable (F) in
/-- The level maps in the degrees `deg (n + 1) k` of `Lmodel (A/U) (n + 1)`. -/
def bdLevelDeg (hF : F.LiftingPairNull) (n : ℤ) (k : ℕ) :
    Lconc (F.quot.czIter k) (Lmodel.deg (n + 1) k) →+ Lmodel F.sub n :=
  (F.bdLevel hF n k).comp (Lconc.castDeg (Lmodel.deg_add n 1 k)).toAddMonoidHom

lemma bdLevelDeg_apply (hF : F.LiftingPairNull) (x : Lconc (F.quot.czIter k)
    (Lmodel.deg (n + 1) k)) :
    F.bdLevelDeg hF n k x = F.bdLevel hF n k (Lconc.castDeg (Lmodel.deg_add n 1 k) x) := rfl

lemma bdLevelDeg_tensorLine (hF : F.LiftingPairNull)
    (x : Lconc (F.quot.czIter k) (Lmodel.deg (n + 1) k)) :
    F.bdLevelDeg hF n (k + 1) (Lconc.tensorLine (F.quot.czIter k) (Lmodel.deg (n + 1) k) x) =
      F.bdLevelDeg hF n k x :=
  (congrArg (F.bdLevel hF n (k + 1))
    (Lconc.tensorLine_castDeg (Lmodel.deg_add n 1 k) x).symm).trans (bdLevel_tensorLine hF _)

end KaroubiFiltration

/-! ### The boundary map `∂` on the colimit model -/

namespace Lmodel

variable {A B : InvCat}

/-- **The boundary map** `∂ : Lmodel (A/U) (n + 1) → Lmodel U n` of the colimit model, given
(L2): on the level `k`, `∂ ι_k [D] = ι_{k+1} ((-1)^{k+1} [Y])` for any lifting pair `(Y ⟶ W)` at
level `k + 1` of `D ⊗ ℝ` (`bdry_ofDeg_cls`), and `0` in negative level degree. -/
def bdry (F : KaroubiFiltration A) (hF : F.LiftingPairNull) (n : ℤ) :
    Lmodel F.quot (n + 1) →+ Lmodel F.sub n :=
  lift F.quot (n + 1) (F.bdLevelDeg hF n) fun _ x ↦ F.bdLevelDeg_tensorLine hF x

variable {F : KaroubiFiltration A} (hF : F.LiftingPairNull)

@[simp]
lemma bdry_of (n : ℤ) (k : ℕ) (x : Lconc (F.quot.czIter k) (deg (n + 1) k)) :
    bdry F hF n (of F.quot (n + 1) k x) =
      F.bdLevel hF n k (Lconc.castDeg (deg_add n 1 k) x) :=
  lift_of _ _ k x

/-- **The defining formula of `∂`** (blueprint §3.2, §6): for a closed `(N+1)`-complex `D` over
`C_ℤ^{∘k}(A/U)` with `N = n + k ≥ -1` and any lifting pair `P` at level `k + 1` of `D ⊗ ℝ`,
`∂ [D] = (-1)^{k+1} [∂P]` in the colimit. -/
theorem bdry_ofDeg_cls {n : ℤ} {k : ℕ} {N : ℤ} (hNk : N = n + k)
    (D : SymPoincare (F.quot.czIter k).inv (N + 1)) (hN : 0 ≤ N + 1)
    (P : F.LiftingPairAt (k + 1) ((CZ.lineData (F.quot.czIter k)).sym D)) :
    bdry F hF n (ofDeg F.quot (n + 1) k (by rw [hNk]; ring) (Lconc.cls D)) =
      ofDeg F.sub n (k + 1) (by rw [hNk]; push_cast; ring) P.sgnBdClsAt := by
  obtain rfl : N = deg n k := hNk.trans (deg_eq n k).symm
  rw [ofDeg_apply, bdry_of, Lconc.castDeg_castDeg]
  exact (F.bdLevel_cls hF D).trans (F.bdVal_eq hF hN P)

/-! #### Naturality -/

variable {F' : KaroubiFiltration B} (hF' : F'.LiftingPairNull) (Φ : FiltrationHom F F')

include hF hF' in
/-- Naturality on a level: lifting pairs map to lifting pairs (`LiftingPairAt.map`), and
`(Φ X) ⊗ ℝ ≃ Φ (X ⊗ ℝ)` (`symMapIsometry`). -/
lemma bdLevel_map (n : ℤ) (k : ℕ) (y : Lconc (F.quot.czIter k) (deg n k + 1)) :
    F'.bdLevel hF' n k (Lconc.map (CZ.mapIter k Φ.quot) y) =
      map Φ.sub n (F.bdLevel hF n k y) := by
  obtain ⟨D, rfl⟩ := Lconc.cls_surjective y
  by_cases hN : 0 ≤ deg n k + 1
  · obtain ⟨P⟩ := F.nonempty_liftingPairAt_succ k D hN
    rw [Lconc.map_cls, KaroubiFiltration.bdLevel_cls, KaroubiFiltration.bdLevel_cls,
      F'.bdVal_eq (D := D.map (CZ.mapIter k Φ.quot)) hF' hN ((P.map Φ).ofIsometryAt
        ((CZ.lineHom (CZ.mapIter k Φ.quot)).symMapIsometry D).symm),
      F.bdVal_eq hF hN P, map_of, KaroubiFiltration.LiftingPairAt.ofIsometryAt_sgnBdClsAt,
      KaroubiFiltration.LiftingPairAt.map_sgnBdClsAt]
  · rw [Lconc.cls_eq_zero_of_neg (not_le.mp hN) D, map_zero, map_zero, map_zero, map_zero]

include hF hF' in
/-- **`bdry_natural`** (H1 naturality of `∂` under maps of filtrations). -/
theorem bdry_natural (n : ℤ) :
    (bdry F' hF' n).comp (map Φ.quot (n + 1)) = (map Φ.sub n).comp (bdry F hF n) :=
  hom_ext fun k x ↦ by
    rw [AddMonoidHom.comp_apply, AddMonoidHom.comp_apply, map_of, bdry_of, bdry_of,
      ← Lconc.map_castDeg]
    exact bdLevel_map hF hF' Φ n k _

/-! #### The pair formula (H2) with `bsign = 1` -/

/-- **`bsign`**: the universal sign of H2 is `+1` in every degree (blueprint §6, signs). -/
def bsign : ℤ → ℤˣ := fun _ ↦ 1

include hF in
/-- **`bdry_pair`** (H2): a pair `X` over `A` with boundary in `U` is a level-`0` lifting pair
of `X.toQuot`, so `∂ [X.toQuot] = [X.bdLift]` (via its line `-(X ⊗ ℝ)` at level `1`,
`liftingPairAt_lineNeg_sgnBdClsAt`). -/
theorem bdry_pair {N : ℤ} (X : SymPair A.inv N) (hU : ∀ r, F.U (X.bd.C.X r)) :
    bdry F hF N (cls F.quot (N + 1) (Lconc.cls (X.toQuot F hU))) =
      bsign N • cls F.sub N (Lconc.cls (X.bdLift F hU)) := by
  rw [bsign, one_smul, cls_eq_of, bdry_of]
  change F.bdLevel hF N 0 (Lconc.cls (X.toQuot F hU)) = _
  rw [KaroubiFiltration.bdLevel_cls]
  by_cases hN : 0 ≤ N + 1
  · rw [F.bdVal_eq (n := N) (k := 0) hF hN (X.liftingPairAt F hU).lineNeg,
      SymPair.liftingPairAt_lineNeg_sgnBdClsAt, cls_eq_of]
    exact of_tensorLine (A := F.sub) (n := N) 0 (Lconc.cls (X.bdLift F hU))
  · rw [F.bdVal_of_neg (n := N) (k := 0) (not_le.mp hN), Lconc.cls_eq_zero_of_neg (by omega),
      map_zero]

end Lmodel

/-! ### Equivalent form of (L2): well-definedness on classes -/

namespace KaroubiFiltration

variable {A : InvCat} (F : KaroubiFiltration A)

/-- **Uniqueness of lifting pairs (L2), class form**: lifting pairs at level `k + 1` of the
transition images `D₁ ⊗ ℝ`, `D₂ ⊗ ℝ` of closed complexes with `[D₁] = [D₂]` have the same
boundary class in the colimit.  Equivalent to `LiftingPairNull` (`liftingPairUnique_iff`). -/
def LiftingPairUnique : Prop :=
  ∀ (k : ℕ) {N : ℤ} (D₁ D₂ : SymPoincare (F.quot.czIter k).inv (N + 1)), 0 ≤ N + 1 →
    Lconc.cls D₁ = Lconc.cls D₂ →
    ∀ (P₁ : F.LiftingPairAt (k + 1) ((CZ.lineData (F.quot.czIter k)).sym D₁))
      (P₂ : F.LiftingPairAt (k + 1) ((CZ.lineData (F.quot.czIter k)).sym D₂)) (n : ℤ)
      (h : N + 1 = n + ((k + 1 : ℕ) : ℤ)),
      Lmodel.ofDeg F.sub n (k + 1) h P₁.bdClsAt = Lmodel.ofDeg F.sub n (k + 1) h P₂.bdClsAt

variable {F}

/-- (L2) in null-cobordism form gives the class form. -/
theorem LiftingPairNull.unique (hF : F.LiftingPairNull) : F.LiftingPairUnique := by
  intro k N D₁ D₂ hN h₁₂ P₁ P₂ n h
  obtain rfl : N = Lmodel.deg n k := by rw [Lmodel.deg_eq]; push_cast at h; omega
  have e : Lmodel.of F.sub n (k + 1) P₁.sgnBdClsAt = Lmodel.of F.sub n (k + 1) P₂.sgnBdClsAt := by
    rw [← F.bdVal_eq hF hN P₁, ← F.bdVal_eq hF hN P₂, ← F.bdLevel_cls hF, ← F.bdLevel_cls hF, h₁₂]
  rw [LiftingPairAt.sgnBdClsAt, LiftingPairAt.sgnBdClsAt, Units.smul_def, Units.smul_def,
    map_zsmul, map_zsmul, ← Units.smul_def, ← Units.smul_def, smul_left_cancel_iff] at e
  exact e

/-- The class form of (L2) gives the null-cobordism form (apply it to `D` and `D ⊕ D`). -/
theorem LiftingPairUnique.null (hF : F.LiftingPairUnique) : F.LiftingPairNull := by
  intro k N D hN hD P n h
  let L := CZ.lineData (F.quot.czIter k)
  let c : ∀ r, BinaryBicone (D.C.X r) (D.C.X r) := fun r ↦ (Lconc.ub D D r).toBinaryBicone
  let c' : ∀ r, BinaryBicone ((L.sym D).C.X r) ((L.sym D).C.X r) :=
    fun r ↦ (Lconc.ub (L.sym D) (L.sym D) r).toBinaryBicone
  let Q : F.LiftingPairAt (k + 1) (L.sym (D.sum D c)) :=
    (P.sumAt P c').ofIsometryAt (L.symSumIsometry D D c c').symm
  have hD0 : Lconc.cls D = 0 := Lconc.cls_eq_zero hD
  have e := hF k D (D.sum D c) hN (by rw [Lconc.cls_sum, hD0, add_zero]) P Q n h
  simp only [Q, LiftingPairAt.ofIsometryAt_bdClsAt, LiftingPairAt.sumAt_bdClsAt,
    map_add] at e
  exact left_eq_add.mp e

/-- **The two forms of (L2) are equivalent.** -/
theorem liftingPairUnique_iff : F.LiftingPairUnique ↔ F.LiftingPairNull :=
  ⟨LiftingPairUnique.null, LiftingPairNull.unique⟩

end KaroubiFiltration

/-! ### The interface fields for the model -/

/-- (L2) for every Karoubi filtration: the hypothesis under which the model has `bdry`. -/
def LiftingPairNullAll : Prop :=
  ∀ (A : InvCat) (F : KaroubiFiltration A), F.LiftingPairNull

namespace Lmodel

variable (hL : LiftingPairNullAll)

/-- The interface field `bdry` of the model (`Interface.lean`, H1). -/
def bdryAll {A : InvCat} (F : KaroubiFiltration A) (n : ℤ) :
    Lmodel F.quot (n + 1) →+ Lmodel F.sub n :=
  bdry F (hL A F) n

/-- The interface field `bdry_natural` of the model (H1). -/
theorem bdryAll_natural {A B : InvCat} {F : KaroubiFiltration A} {F' : KaroubiFiltration B}
    (Φ : FiltrationHom F F') (n : ℤ) :
    (bdryAll hL F' n).comp (map Φ.quot (n + 1)) = (map Φ.sub n).comp (bdryAll hL F n) :=
  bdry_natural (hL A F) (hL B F') Φ n

/-- The interface field `bdry_pair` of the model (H2), with `bsign = 1`. -/
theorem bdryAll_pair {A : InvCat} (F : KaroubiFiltration A) {N : ℤ} (X : SymPair A.inv N)
    (hU : ∀ r, F.U (X.bd.C.X r)) :
    bdryAll hL F N (cls F.quot (N + 1) (Lconc.cls (X.toQuot F hU))) =
      bsign N • cls F.sub N (Lconc.cls (X.bdLift F hU)) :=
  bdry_pair (hL A F) X hU

end Lmodel

end

end HSFormal.LTheory

end

end _Consolidated_001

-- Source: HSFormal.LTheory.Model.Exact
section _Consolidated_002

@[expose] public section

/-!
# Exactness of the localization sequence of the colimit model (lower L-theory model, module 19)

`blueprint/lower-L-construction.md` §3.2 ("H1 exactness"), §4 row 19, §6: for a Karoubi
filtration `F : U ⊂ A` and the boundary `∂ = Lmodel.bdry F hF n` of `Bdry.lean` (defined given
(L2), `hF : F.LiftingPairNull`), the three exactness fields of `LowerLTheory` (`Interface.lean`)
for `L = Lmodel`:

  `L_n(U) ⟶ L_n(A) ⟶ L_n(A/U) ⟶∂ L_{n-1}(U)`, i.e.
  `exact_A : Function.Exact (map F.incl n) (map F.proj n)`,
  `exact_Q : Function.Exact (map F.proj (n + 1)) (bdry F hF n)`,
  `exact_U : Function.Exact (bdry F hF n) (map F.incl n)`.

## Main results

* `Lmodel.exact_U hF n` and `Lmodel.exact_Q hF n`: **proved from `hF : F.LiftingPairNull`
  alone** (no further hypothesis).
* `Lmodel.exact_A hA n`: proved from the separate hypothesis
  `hA : F.LiftingClosedSub`, **(L2) for lifting pairs with empty boundary** (`Y = 0`): a closed
  complex `W` over `C_ℤ^{∘(k+1)}(A)` with `W/U ≃ D ⊗ ℝ`, `D` null-cobordant over
  `C_ℤ^{∘k}(A/U)`, comes from `U` in the colimit.  This is the part of (L2) that `LiftingPairNull`
  does not record (it only records that the boundary `Y` of a lifting pair dies, which for
  `Y = 0` is empty).  `liftingClosedSub_iff`: it is equivalent to the plain form
  `LiftingClosedSub'` (a closed complex over `A` whose image over `A/U` bounds comes from `U`).
* Interface form: `Lmodel.exactAll_A hA F n`, `exactAll_Q hL F n`, `exactAll_U hL F n` (with
  `bdryAll hL`, `hL : LiftingPairNullAll`, `hA : LiftingClosedSubAll`).
* The composites: `map_proj_map_incl` (no hypothesis), `bdry_map_proj`, `map_incl_bdry`.

## Proofs (blueprint §3.2)

* *Composites vanish*: complexes of `U` vanish in `A/U` (`isZero_proj_obj`, via the strict isos
  `czIterSubIso`, `czIterQuotIso`); a closed complex `Q` over `A` is its own lifting pair with
  zero boundary (`PairData.ofClosedZero`, `SymPoincare.closedPair`,
  `KaroubiFiltration.closedLiftingPairAt`); `W` null-bounds `incl(Y)`
  (`LiftingPairAt.map_incl_bdClsAt`).
* `bdry_ofDeg_liftingPairAt` (H2 at level `j`): `∂[D] = σ_j[∂P]` for any lifting pair `P` at the
  level of `D` itself (via `P.lineNeg` and `bdry_ofDeg_cls`).
* *exact_U*: if `incl(Q) = ∂W` over `A` (after transitions), then `W` is a lifting pair of
  `W.toQuot` with boundary `Q`, so `[Q] = ±∂[W.toQuot]`.
* *exact_Q*: if `∂[D] = 0`, iterate `lineNeg` (`exists_liftingPairAt_transit`) to a level where
  the boundary `Y` of a lifting pair `(Y ⟶ W)` of (a representative of) `[D]` is null-cobordant,
  `Y = ∂Z` over `U`; the closed union `W ∪_Y -Z` (`PairOn.union`) maps to `[D]`
  (`exists_cls_eq_map_proj`).  The key input is **excision for unions**
  (`SymPair.isometric_toQuot_union`, R3): `(W ∪_Y Z)/U ≃ W.toQuot` when `Y` and `Z` lie in `U`.
  The inclusion `D_W ⟶ D_W ∪_Y D_Z` is a Kar equivalence modulo `U` because its cokernel
  `Cone(j_Z)` lies in `U` (`KarSplit.isKarEquiv_proj` on `Glue.splitBot`), and the symmetrized
  union structure `δφZ = ι_W δφ_W ι_W^* + ½(G + TG) + H_Z` differs from `ι_W δφ_W ι_W^*` by
  terms through `C_Y` and `D_Z` (`factorsThrough_conjHomotopy_hom`,
  `factorsThrough_transposeHomFamily`).
* *exact_A*: if `proj[P] = 0`, then `proj(P)` bounds at some level and `P ⊗ ℝ` is a closed
  lifting pair of `proj(P) ⊗ ℝ` (`symMapIsometry`); `hA` concludes.

## Negative degrees

As in `Bdry.lean`, levels with negative level degree have `Lconc = 0`
(`Lconc.eq_zero_of_neg`); every case split on the sign of the level degree is trivial on the
negative side, and `LiftingClosedSub` only quantifies over `N ≥ 0`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber

noncomputable section

attribute [local implicit_reducible] InvCat.czIter SymPair.map SymPair.closedOfIsZero SymPair.neg
  CZ.mapIter CZ.lineHom SymPoincare.zero PairOn.union PairOn.glue PairOn.toPair

/-! ### Kar split sequences whose third term lies in `U` -/

section KarSplitQuot

variable {A : InvCat} (F : KaroubiFiltration A) {K M Q : ChainComplex A ℤ} {eK : K ⟶ K}
  {eM : M ⟶ M} {eQ : Q ⟶ Q} {i : K ⟶ M} {q : M ⟶ Q}

/-- In a Kar split sequence `0 ⟶ K ⟶ M ⟶ Q ⟶ 0` whose third term has all chain objects in `U`,
the retraction `t` is a chain map modulo `U`. -/
lemma KarSplit.factorsThrough_comm (S : KarSplit eK eM eQ i q) (heK : eK ≫ eK = eK)
    (heM : eM ≫ eM = eM) (hQ : ∀ n, F.U (Q.X n)) (a b : ℤ) :
    FactorsThrough F.U (S.t a ≫ K.d a b - M.d a b ≫ S.t b) := by
  have htK (n : ℤ) : S.t n ≫ eK.f n = S.t n := by
    conv_lhs => rw [← S.t_kar n]
    rw [assoc, assoc, ← comp_f, heK, S.t_kar]
  have htM (n : ℤ) : eM.f n ≫ S.t n = S.t n := by
    conv_lhs => rw [← S.t_kar n]
    rw [← assoc, ← comp_f, heM, S.t_kar]
  have e : S.t a ≫ K.d a b - M.d a b ≫ S.t b =
      -(q.f a ≫ S.s a ≫ M.d a b ≫ S.t b) := by
    have h1 : S.t a ≫ K.d a b = S.t a ≫ i.f a ≫ M.d a b ≫ S.t b := by
      rw [i.comm_assoc, S.it, ← eK.comm, ← assoc, htK]
    have h2 : S.t a ≫ i.f a = eM.f a - q.f a ≫ S.s a := by
      rw [← S.total a]; abel
    rw [h1, ← assoc (S.t a), h2, sub_comp, eM.comm_assoc, htM]
    simp
  rw [e]
  exact (FactorsThrough.of_mem (hQ a) (q.f a) (S.s a ≫ M.d a b ≫ S.t b)).neg

/-- The retraction of a Kar split sequence with third term in `U`, as a chain map modulo `U`. -/
@[simps]
def KarSplit.quotInv (S : KarSplit eK eM eQ i q) (heK : eK ≫ eK = eK) (heM : eM ≫ eM = eM)
    (hQ : ∀ n, F.U (Q.X n)) : F.proj.mapC M ⟶ F.proj.mapC K where
  f n := F.proj.F.map (S.t n)
  comm' a b _ := by
    simp only [InvFunctor.mapC, Functor.mapHomologicalComplex_obj_d, ← Functor.map_comp]
    exact (F.proj_map_eq_iff _ _).mpr (S.factorsThrough_comm F heK heM hQ a b)

/-- **A Kar split sequence `0 ⟶ K ⟶ M ⟶ Q ⟶ 0` with `Q` in `U` gives a Kar equivalence
`K ≃ M` modulo `U`.** -/
theorem KarSplit.isKarEquiv_proj (S : KarSplit eK eM eQ i q) (heK : eK ≫ eK = eK)
    (heM : eM ≫ eM = eM) (hQ : ∀ n, F.U (Q.X n)) :
    IsKarEquiv (F.proj.mapH eK) (F.proj.mapH eM) (F.proj.mapH i) := by
  refine ⟨S.quotInv F heK heM hQ, ?_, ⟨Homotopy.ofEq ?_⟩, ⟨Homotopy.ofEq ?_⟩⟩
  · ext n
    simp only [InvFunctor.mapH, comp_f, Functor.mapHomologicalComplex_map_f, quotInv_f,
      ← Functor.map_comp, S.t_kar]
  · ext n
    simp only [InvFunctor.mapH, comp_f, Functor.mapHomologicalComplex_map_f, quotInv_f,
      ← Functor.map_comp]
    refine (F.proj_map_eq_iff _ _).mpr ?_
    have e : S.t n ≫ i.f n - eM.f n = -(q.f n ≫ S.s n) := by rw [← S.total n]; abel
    rw [e]
    exact (FactorsThrough.of_mem (hQ n) (q.f n) (S.s n)).neg
  · ext n
    simp only [InvFunctor.mapH, comp_f, Functor.mapHomologicalComplex_map_f, quotInv_f,
      ← Functor.map_comp, S.it]

end KarSplitQuot

/-! ### A closed complex as a pair on the zero boundary -/

namespace PairData

variable {A : InvCat} {N : ℤ}

/-- **A closed `(N+1)`-dimensional complex `Q` as a pair on the zero complex** `zeroP`: the pair
`(0 : 0 ⟶ (C, p), (φ, 0))`, with relative structure `φ` (as `PairData.ofClosed`, whose boundary
is `(C, 0)`; here the boundary has zero chain objects, so it lies in every `U`). -/
@[implicit_reducible]
def ofClosedZero (Q : SymPoincare A.inv (N + 1)) : PairData (zeroP (J := A.inv) (N := N)) where
  D := Q.C
  pD := Q.p
  pD_idem := Q.p_idem
  support := Q.support
  j := 0
  j_kar := by simp
  δφ := homotopyCongr (ofClosed Q).δφ (by simp) rfl
  δφ_kar := (ofClosed Q).δφ_kar
  symm := (ofClosed Q).symm

@[simp] lemma ofClosedZero_D (Q : SymPoincare A.inv (N + 1)) : (ofClosedZero Q).D = Q.C := rfl

@[simp] lemma ofClosedZero_pD (Q : SymPoincare A.inv (N + 1)) : (ofClosedZero Q).pD = Q.p := rfl

@[simp] lemma ofClosedZero_j (Q : SymPoincare A.inv (N + 1)) : (ofClosedZero Q).j = 0 := rfl

@[simp]
lemma relTop_ofClosedZero (Q : SymPoincare A.inv (N + 1)) (r : ℤ) :
    relTop (ofClosedZero Q).δφ r = Q.φ.f r :=
  relTop_ofClosed Q r

lemma relDuality_ofClosedZero (Q : SymPoincare A.inv (N + 1)) :
    relDuality (ofClosedZero Q).δφ =
      dualHom A.inv (N + 1) (inr (0 : (zeroP (J := A.inv) (N := N)).C ⟶ Q.C)) ≫ Q.φ := by
  ext r
  simp [relDuality_f]

/-- The closed complex on the zero boundary is a Poincaré pair. -/
theorem isPoincare_ofClosedZero (Q : SymPoincare A.inv (N + 1)) : (ofClosedZero Q).IsPoincare := by
  rw [IsPoincare, relDuality_ofClosedZero]
  have hc : (ofClosedZero Q).coneIdem =
      coneMap (j := (0 : (zeroP (J := A.inv) (N := N)).C ⟶ Q.C))
        (j' := (0 : (zeroP (J := A.inv) (N := N)).C ⟶ Q.C)) 0 Q.p (by simp) := rfl
  rw [hc]
  have h₁ := (isKarEquiv_inr_zero (B := (zeroP (J := A.inv) (N := N)).C) Q.p_idem).dualHom
    (J := A.inv) (N := N + 1)
  refine (h₁.comp Q.poincare (dualHom_idem (coneMap_idem _ (by simp) Q.p_idem))
    (dualHom_idem Q.p_idem) Q.p_idem).of_eq ?_
  rw [dualHom_comp, assoc, Q.dualHom_p_comp_φ]

end PairData

namespace SymPoincare

variable {A : InvCat} {N : ℤ}

/-- A closed `(N+1)`-complex as a Poincaré pair with zero boundary. -/
abbrev closedPair (Q : SymPoincare A.inv (N + 1)) : SymPair A.inv N :=
  ((PairData.ofClosedZero Q).toPairOn (PairData.isPoincare_ofClosedZero Q)).toPair

lemma closedPair_bd (Q : SymPoincare A.inv (N + 1)) :
    Q.closedPair.bd = zeroP (J := A.inv) (N := N) := rfl

lemma closedPair_mem {A : InvCat} (F : KaroubiFiltration A) (Q : SymPoincare A.inv (N + 1))
    (r : ℤ) : F.U (Q.closedPair.bd.C.X r) :=
  F.U.prop_of_isZero (isZero_zeroP_X r)

/-- The image modulo `U` of the closed pair of `Q` is the image of `Q`. -/
lemma closedPair_toQuot (F : KaroubiFiltration A) (Q : SymPoincare A.inv (N + 1)) :
    Q.closedPair.toQuot F (closedPair_mem F Q) = Q.map F.proj := by
  refine SymPoincare.ext_of_φ rfl HEq.rfl (heq_of_eq ?_)
  ext r
  rw [SymPair.toClosed_φ_f]
  simp only [InvFunctor.mapDual_f]
  exact congrArg _ (PairData.relTop_ofClosed Q r)

/-- The boundary of the closed pair has class `0`. -/
lemma cls_closedPair_bdLift (F : KaroubiFiltration A) (Q : SymPoincare A.inv (N + 1)) :
    Lconc.cls (Q.closedPair.bdLift F (closedPair_mem F Q)) = 0 :=
  Lconc.cls_eq_zero_of_p_eq_zero (by ext r; rfl)

end SymPoincare

/-! ### Excision for unions along a boundary in `U` -/

section UnionQuot

variable {A : InvCat} (F : KaroubiFiltration A) {N : ℤ}

/-- Components of a homotopy into a complex with chain objects in `U` lie in `I_U`. -/
lemma factorsThrough_hom_of_target {X Y : ChainComplex A ℤ} {a b : X ⟶ Y} (H : Homotopy a b)
    (hY : ∀ k, F.U (Y.X k)) (i k : ℤ) : FactorsThrough F.U (H.hom i k) := by
  simpa using FactorsThrough.of_mem (hY k) (H.hom i k) (𝟙 _)

/-- The conjugation homotopy `f ψ f^* ≃ f' ψ f'^*` of a homotopy `f ≃ f'` out of a complex with
chain objects in `U` has components in `I_U`. -/
lemma factorsThrough_conjHomotopy_hom {C C' : ChainComplex A ℤ} {f f' : C ⟶ C'}
    (Hf : Homotopy f f') (ψ : dualComplex A.inv N C ⟶ C) (hC : ∀ r, F.U (C.X r)) (i k : ℤ) :
    FactorsThrough F.U ((conjHomotopy Hf (Homotopy.refl ψ)).hom i k) := by
  simp only [conjHomotopy, Homotopy.comp, Homotopy.trans_hom, Homotopy.compRight_hom,
    Homotopy.compLeft_hom, Homotopy.refl]
  refine ((factorsThrough_hom_of_target F _ (fun k ↦ hC (N - k)) i k).comp_right _).add
    (FactorsThrough.comp_left _ (((factorsThrough_hom_of_target F _ hC i k).comp_right _).add ?_))
  simpa using FactorsThrough.of_mem (hC i) (ψ.f i) (Hf.hom i k)

/-- Transposes of families in `I_U` lie in `I_U`. -/
lemma factorsThrough_transposeHomFamily {C D : ChainComplex A ℤ}
    {h : ∀ i j, (dualComplex A.inv N C).X i ⟶ D.X j} (hh : ∀ i j, FactorsThrough F.U (h i j))
    (i k : ℤ) : FactorsThrough F.U (transposeHomFamily A.inv N h i k) := by
  rw [transposeHomFamily, Units.smul_def]
  exact (((hh _ _).star A.inv).comp_right _).smul (R := ℤ) _

lemma isKarEquiv_idem_comp {X Y : ChainComplex A ℤ} {e : X ⟶ X} {e' : Y ⟶ Y} {f : X ⟶ Y}
    (h : IsKarEquiv e e' f) (he : e ≫ e = e) : IsKarEquiv e e' (e ≫ f) := by
  obtain ⟨g, hg, ⟨H₁⟩, ⟨H₂⟩⟩ := h
  have hge : g ≫ e = g := by rw [← hg]; simp [he]
  exact ⟨g, hg, ⟨homotopyCongr H₁ (by rw [← assoc, hge]) rfl⟩,
    ⟨homotopyCongr (H₂.compLeft e) (by simp) (by simp [he])⟩⟩

/-- **Excision for the union along a boundary in `U`** (R3 for `W ∪_Y Z`): if the boundary `Y`
of a pair `W` lies in `U` and `Z` is a pair on `-Y` with all chain objects in `U`, then the closed
union `W ∪_Y Z` represents `W.toQuot` modulo `U`.  The inclusion `D_W ⟶ D_W ∪_Y D_Z` is a Kar
equivalence modulo `U` (its cokernel `Cone(j_Z)` lies in `U`, `Glue.splitBot`), and the union
structure differs from `ι_W δφ_W ι_W^*` by the cross terms through `C_Y` and the terms through
`D_Z`. -/
theorem SymPair.isometric_toQuot_union (W : SymPair A.inv N) (hU : ∀ r, F.U (W.bd.C.X r))
    (Z : PairOn W.bd.neg) (hZ : ∀ r, F.U (Z.D.X r)) :
    SymPoincare.Isometric (W.toQuot F hU) ((W.toPairOn.union Z).map F.proj) := by
  set σ := BdSplit.ofRight W.bd (zeroP (J := A.inv) (N := N)) rfl
  set W' := W.toPairOn
  set ι : W.D ⟶ (W'.union Z).C := Glue.ιW σ W' Z
  have hι : ι ≫ (W'.union Z).p = W.pD ≫ ι := Glue.ιW_pU σ W' Z
  refine W.isometric_toQuot F hU _ (W.pD ≫ ι) ?_ ?_ ?_
  · rw [assoc, hι, W.pD_idem_assoc, W.pD_idem_assoc]
  · have h := (Glue.splitBot σ W' Z).isKarEquiv_proj F W.pD_idem (Glue.pU_idem σ W' Z)
      fun n ↦ cone_X_mem F.U Z.j (hU (n - 1)) (hZ n)
    refine (isKarEquiv_idem_comp h ?_).of_eq ?_
    · rw [← Functor.map_comp]; exact congrArg _ W.pD_idem
    · rw [← Functor.map_comp]; rfl
  · intro r
    have key1 : (Glue.δφZ σ W' Z).hom (r - 1) r = (Glue.HW σ W' Z).hom (r - 1) r +
        ((1 / 2 : ℚ) • ((Glue.G σ W' Z).hom (r - 1) r +
          (transposeHomotopy A.inv N (Glue.G σ W' Z)).hom (r - 1) r) +
          (Glue.HY σ W' Z).hom (r - 1) r) := by
      rw [Glue.δφZ, symmHomotopy_hom, ← transposeHomotopy_hom]
      simp only [Pi.smul_apply, Pi.add_apply, Glue.transposeHomotopy_Hns_hom, Glue.Hns_hom]
      module
    have key2 : (dualHom A.inv (N + 1) (W.pD ≫ ι)).f r ≫ W.top r ≫ (W.pD ≫ ι).f r =
        ((Glue.U σ W' Z).XIsoOfEq (by omega : N + 1 - r = N - (r - 1))).hom ≫
          (Glue.HW σ W' Z).hom (r - 1) r := by
      have h1 : A.inv.star (W.pD.f (N + 1 - r)) ≫ W.top r = W.top r :=
        star_comp_relTop W.δφ W.dualHom_pD_comp_δφ_hom r
      have h2 : W.top r ≫ W.pD.f r = W.top r := by
        simp only [SymPair.top, relTop, assoc, W.δφ_hom_comp_pD]
      simp only [Glue.HW, Homotopy.compRight_hom, Homotopy.compLeft_hom, dualHom_f, comp_f,
        A.inv.star_comp, assoc]
      rw [← star_f_XIsoOfEq_assoc, reassoc_of% h1, reassoc_of% h2]
      simp only [SymPair.top, relTop, assoc]
      rfl
    have hR : FactorsThrough F.U ((1 / 2 : ℚ) • ((Glue.G σ W' Z).hom (r - 1) r +
          (transposeHomotopy A.inv N (Glue.G σ W' Z)).hom (r - 1) r) +
          (Glue.HY σ W' Z).hom (r - 1) r) := by
      have hG (i k : ℤ) : FactorsThrough F.U ((Glue.G σ W' Z).hom i k) :=
        factorsThrough_conjHomotopy_hom F _ _ hU i k
      refine (((hG _ _).add ?_).smul _).add ?_
      · rw [transposeHomotopy_hom]
        exact factorsThrough_transposeHomFamily F hG _ _
      · simp only [Glue.HY, Homotopy.compRight_hom, Homotopy.compLeft_hom]
        rw [← assoc]
        exact FactorsThrough.of_mem (hZ r) _ _
    have hφ : (W'.union Z).φ.f r = relTop (Glue.δφZ σ W' Z) r := rfl
    rw [hφ, key2, relTop, key1, comp_add, sub_add_cancel_left]
    exact (hR.comp_left _).neg

end UnionQuot

/-! ### Lifting pairs at a level: closed complexes, and the image of the boundary in `A` -/

lemma Lconc.eq_zero_of_neg {A : InvCat} {N : ℤ} (hN : N < 0) (x : Lconc A N) : x = 0 := by
  obtain ⟨P, rfl⟩ := Lconc.cls_surjective x
  exact Lconc.cls_eq_zero_of_neg hN P

namespace KaroubiFiltration

variable {A : InvCat} {F : KaroubiFiltration A} {N : ℤ} {j : ℕ}

lemma mapIter_incl_eq (j : ℕ) :
    CZ.mapIter j F.incl = (F.czIterSubIso j).inv ≫ (F.czIter j).incl := by
  rw [← F.czIterSubIso_hom_comp_mapIter_incl, Iso.inv_hom_id_assoc]

lemma mapIter_proj_eq (j : ℕ) :
    CZ.mapIter j F.proj ≫ (F.czIterQuotIso j).inv = (F.czIter j).proj := by
  rw [← F.proj_comp_czIterQuotIso_hom, assoc, Iso.hom_inv_id, comp_id]

/-- **The boundary of a lifting pair vanishes in `A`**: `incl_*[Y] = [∂W] = 0`. -/
lemma LiftingPairAt.map_incl_bdClsAt {D : SymPoincare (F.quot.czIter j).inv (N + 1)}
    (P : F.LiftingPairAt j D) : Lconc.map (CZ.mapIter j F.incl) P.bdClsAt = 0 := by
  rw [LiftingPairAt.bdClsAt, ← AddMonoidHom.comp_apply, ← Lconc.map_comp,
    F.czIterSubIso_hom_comp_mapIter_incl, Lconc.map_cls]
  exact Lconc.cls_eq_zero ⟨P.X, rfl⟩

lemma LiftingPairAt.map_incl_sgnBdClsAt {D : SymPoincare (F.quot.czIter j).inv (N + 1)}
    (P : F.LiftingPairAt j D) : Lconc.map (CZ.mapIter j F.incl) P.sgnBdClsAt = 0 := by
  rw [LiftingPairAt.sgnBdClsAt, Units.smul_def, map_zsmul, P.map_incl_bdClsAt, smul_zero]

variable (F) in
/-- **A closed complex `Q` over `C_ℤ^{∘j}(A)` is a lifting pair at level `j` of its image**
`Q.map (C_ℤ^{∘j} proj)`, with zero boundary (`closedPair`). -/
def closedLiftingPairAt (j : ℕ) (Q : SymPoincare (A.czIter j).inv (N + 1)) :
    F.LiftingPairAt j (Q.map (CZ.mapIter j F.proj)) where
  X := Q.closedPair
  mem := SymPoincare.closedPair_mem (F.czIter j) Q
  iso := .ofEq' (by
    rw [SymPoincare.closedPair_toQuot]
    change _ = Q.map (CZ.mapIter j F.proj ≫ (F.czIterQuotIso j).inv)
    rw [mapIter_proj_eq])

@[simp]
lemma closedLiftingPairAt_bdClsAt (j : ℕ) (Q : SymPoincare (A.czIter j).inv (N + 1)) :
    (F.closedLiftingPairAt j Q).bdClsAt = 0 := by
  rw [LiftingPairAt.bdClsAt]
  change Lconc.map _ (Lconc.cls (Q.closedPair.bdLift (F.czIter j) _)) = 0
  rw [SymPoincare.cls_closedPair_bdLift, map_zero]

@[simp]
lemma closedLiftingPairAt_sgnBdClsAt (j : ℕ) (Q : SymPoincare (A.czIter j).inv (N + 1)) :
    (F.closedLiftingPairAt j Q).sgnBdClsAt = 0 := by
  rw [LiftingPairAt.sgnBdClsAt, closedLiftingPairAt_bdClsAt, smul_zero]

end KaroubiFiltration

/-! ### The hypothesis for exactness at `L_n(A)`: (L2) for closed lifting pairs -/

namespace KaroubiFiltration

variable {A : InvCat} (F : KaroubiFiltration A)

/-- **(L2) for lifting pairs with empty boundary (`Y = 0`)**, isolated for module 17: if a closed
`N`-complex `D` over `C_ℤ^{∘k}(A/U)` (`N ≥ 0`) bounds over `Kar(C_ℤ^{∘k}(A/U))`, then every
closed complex `W` over `C_ℤ^{∘(k+1)}(A)` whose image in `C_ℤ^{∘(k+1)}(A/U)` is homotopy
isometric to the transition image `D ⊗ ℝ` (i.e. `W`, as the pair `W.closedPair` with zero
boundary, is a lifting pair at level `k + 1` of `D ⊗ ℝ`) is, in the colimit `Lmodel A n`
(`N + 1 = n + (k + 1)`, i.e. after finitely many further transitions), the image of a class over
`U`.  (The relative lifting of the null-cobordism of `D ⊗ ℝ` rel `W` is a triad over `A` whose
third face is a closed complex `Z` over `U` and whose top is a cobordism `W ∼ incl Z`.) -/
def LiftingClosedSub : Prop :=
  ∀ (k : ℕ) {N : ℤ} (D : SymPoincare (F.quot.czIter k).inv N), 0 ≤ N → NullCobordant D →
    ∀ W : SymPoincare (A.czIter (k + 1)).inv (N + 1),
      SymPoincare.Isometric (W.map (CZ.mapIter (k + 1) F.proj))
        ((CZ.lineData (F.quot.czIter k)).sym D) →
      ∀ (n : ℤ) (h : N + 1 = n + ((k + 1 : ℕ) : ℤ)),
        Lmodel.ofDeg A n (k + 1) h (Lconc.cls W) ∈ Set.range (Lmodel.map F.incl n)

end KaroubiFiltration

/-- (L2) with `Y = 0` for every Karoubi filtration. -/
def LiftingClosedSubAll : Prop :=
  ∀ (A : InvCat) (F : KaroubiFiltration A), F.LiftingClosedSub

namespace Lmodel

variable {A : InvCat} {F : KaroubiFiltration A} (hF : F.LiftingPairNull)
include hF

/-- **`∂` via a lifting pair at the same level** (H2 at level `j`): for a closed `(N+1)`-complex
`D` over `C_ℤ^{∘j}(A/U)` and any lifting pair `P` at level `j` of `D` itself,
`∂ [D] = σ_j [∂P]` (via `P.lineNeg` at level `j + 1`, `lineNeg_sgnBdClsAt`). -/
theorem bdry_ofDeg_liftingPairAt {n : ℤ} {j : ℕ} {N : ℤ} (hNj : N = n + j)
    (D : SymPoincare (F.quot.czIter j).inv (N + 1)) (P : F.LiftingPairAt j D) :
    bdry F hF n (ofDeg F.quot (n + 1) j (by rw [hNj]; ring) (Lconc.cls D)) =
      ofDeg F.sub n j hNj P.sgnBdClsAt := by
  by_cases hN : 0 ≤ N + 1
  · rw [bdry_ofDeg_cls hF hNj D hN P.lineNeg, KaroubiFiltration.LiftingPairAt.lineNeg_sgnBdClsAt,
      ofDeg_tensorLine]
  · rw [Lconc.cls_eq_zero_of_neg (by omega) D, map_zero, map_zero,
      Lconc.eq_zero_of_neg (by omega) P.sgnBdClsAt, map_zero]

omit hF

/-! #### The composites vanish -/

variable (F) in
/-- `proj ∘ incl = 0`: complexes of `U` vanish in `A/U` (levelwise, via the strict isos
`C_ℤ^{∘k}(U) ≅ (C_ℤ^{∘k} F).sub` and `(C_ℤ^{∘k} F).quot ≅ C_ℤ^{∘k}(A/U)`). -/
theorem map_proj_map_incl (n : ℤ) (y : Lmodel F.sub n) : map F.proj n (map F.incl n y) = 0 := by
  obtain ⟨k, x, rfl⟩ := exists_of y
  have h0 : (Lconc.map ((F.czIter k).incl ≫ (F.czIter k).proj) :
      Lconc (F.czIter k).sub (deg n k) →+ _) = 0 :=
    Lconc.map_eq_zero_of_isZero fun X ↦ (F.czIter k).isZero_proj_obj X.2
  have key : Lconc.map (CZ.mapIter k F.proj) (Lconc.map (CZ.mapIter k F.incl) x) = 0 := by
    rw [← AddMonoidHom.comp_apply, ← Lconc.map_comp, F.mapIter_incl_eq,
      ← F.proj_comp_czIterQuotIso_hom,
      show ((F.czIterSubIso k).inv ≫ (F.czIter k).incl) ≫ (F.czIter k).proj ≫
        (F.czIterQuotIso k).hom = (F.czIterSubIso k).inv ≫
          ((F.czIter k).incl ≫ (F.czIter k).proj) ≫ (F.czIterQuotIso k).hom by simp only [assoc],
      Lconc.map_comp, Lconc.map_comp, AddMonoidHom.comp_apply, AddMonoidHom.comp_apply, h0,
      AddMonoidHom.zero_apply, map_zero]
  rw [map_of, map_of, key, map_zero]

include hF in
/-- `∂ ∘ proj = 0`: a closed complex over `A` is a lifting pair of its image with zero
boundary (`closedLiftingPairAt`). -/
theorem bdry_map_proj (n : ℤ) (y : Lmodel A (n + 1)) : bdry F hF n (map F.proj (n + 1) y) = 0 := by
  obtain ⟨k, x, rfl⟩ := exists_ofDeg y
  have e : n + 1 + (k : ℤ) = n + k + 1 := by ring
  obtain ⟨Q, hQ⟩ := Lconc.cls_surjective (Lconc.castDeg e x)
  have hx : ofDeg A (n + 1) k rfl x = ofDeg A (n + 1) k (by ring) (Lconc.cls Q) := by
    rw [hQ, ofDeg_castDeg]
  rw [hx, map_ofDeg, Lconc.map_cls,
    bdry_ofDeg_liftingPairAt hF rfl _ (F.closedLiftingPairAt k Q),
    KaroubiFiltration.closedLiftingPairAt_sgnBdClsAt, map_zero]

include hF in
/-- `incl ∘ ∂ = 0`: the boundary `Y` of a lifting pair `(Y ⟶ W)` bounds `W` over `A`. -/
theorem map_incl_bdry (n : ℤ) (y : Lmodel F.quot (n + 1)) :
    map F.incl n (bdry F hF n y) = 0 := by
  obtain ⟨k, x, rfl⟩ := exists_ofDeg y
  have e : n + 1 + (k : ℤ) = n + k + 1 := by ring
  obtain ⟨D, hD⟩ := Lconc.cls_surjective (Lconc.castDeg e x)
  have hx : ofDeg F.quot (n + 1) k rfl x = ofDeg F.quot (n + 1) k (by ring) (Lconc.cls D) := by
    rw [hD, ofDeg_castDeg]
  rw [hx]
  by_cases hN : 0 ≤ n + k + 1
  · obtain ⟨P⟩ := F.nonempty_liftingPairAt_succ k D hN
    rw [bdry_ofDeg_cls hF rfl D hN P, map_ofDeg, P.map_incl_sgnBdClsAt, map_zero]
  · rw [Lconc.cls_eq_zero_of_neg (by omega) D, map_zero, map_zero, map_zero]

/-! #### Exactness at `L_n(U)` -/

include hF in
/-- **H1 exactness at `L_n(U)`** (`exact_U`): if `incl_*[Q] = 0`, then after transitions
`incl(Q)` bounds a pair `W` over `A`, which is a lifting pair of `W.toQuot` with boundary `Q`,
so `[Q] = ±∂[W.toQuot]` (`bdry_ofDeg_liftingPairAt`). -/
theorem exact_U (n : ℤ) : Function.Exact (bdry F hF n) (map F.incl n) := by
  intro y
  refine ⟨fun hy ↦ ?_, ?_⟩
  · obtain ⟨k, x, rfl⟩ := exists_of y
    rw [map_of, of_eq_zero_iff] at hy
    obtain ⟨l, hkl, hl⟩ := hy
    rw [← map_mapIter_transit] at hl
    rw [← of_transit hkl x]
    obtain ⟨Q, hQ⟩ := Lconc.cls_surjective (transit F.sub n hkl x)
    rw [← hQ] at hl ⊢
    rw [Lconc.map_cls, Lconc.cls_eq_zero_iff] at hl
    let Q' : SymPoincare (F.czIter l).sub.inv (deg n l) := Q.map (F.czIterSubIso l).inv
    have hQ' : Q'.map (F.czIter l).incl = Q.map (CZ.mapIter l F.incl) := by
      change Q.map ((F.czIterSubIso l).inv ≫ (F.czIter l).incl) = _
      rw [F.mapIter_incl_eq]
    rw [← hQ'] at hl
    obtain ⟨T⟩ := nullCobordant_iff_nonempty_pairOn.1 hl
    let X : SymPair (A.czIter l).inv (deg n l) := T.toPair
    have mem : ∀ r, (F.czIter l).U (X.bd.C.X r) := fun r ↦ (Q'.C.X r).2
    let D := (X.toQuot (F.czIter l) mem).map (F.czIterQuotIso l).hom
    let P : F.LiftingPairAt l D :=
      (X.liftingPair (F.czIter l) mem).ofIsometry (.ofEq' (SymPoincare.map_hom_inv _ _).symm)
    have hP : P.bdClsAt = Lconc.cls Q := by
      change Lconc.map (F.czIterSubIso l).hom (Lconc.cls Q') = _
      rw [Lconc.map_cls, SymPoincare.map_inv_hom]
    have hb := bdry_ofDeg_liftingPairAt hF (deg_eq n l) D P
    rw [KaroubiFiltration.LiftingPairAt.sgnBdClsAt, hP, Units.smul_def, map_zsmul,
      ← Units.smul_def] at hb
    refine ⟨((l : ℤ).negOnePow) • ofDeg F.quot (n + 1) l (by rw [deg_eq]; ring) (Lconc.cls D),
      ?_⟩
    rw [Units.smul_def, map_zsmul, ← Units.smul_def, hb, smul_smul, Int.units_mul_self, one_smul,
      of_eq_ofDeg]
  · rintro ⟨z, rfl⟩
    exact map_incl_bdry hF n z

/-! #### Exactness at `L_{n+1}(A/U)` -/

variable (F) in
/-- The class in `Lmodel (A/U) (n + 1)` of a closed complex `D` over `C_ℤ^{∘j}(A/U)` written in
the boundary degree `deg n j + 1`. -/
abbrev repQ (n : ℤ) (j : ℕ) (D : SymPoincare (F.quot.czIter j).inv (deg n j + 1)) :
    Lmodel F.quot (n + 1) :=
  of F.quot (n + 1) j (Lconc.castDeg (deg_add n 1 j).symm (Lconc.cls D))

lemma repQ_sym (n : ℤ) (j : ℕ) (D : SymPoincare (F.quot.czIter j).inv (deg n j + 1)) :
    repQ F n (j + 1) ((CZ.lineData (F.quot.czIter j)).sym D) = repQ F n j D := by
  rw [repQ, repQ, ← Lconc.tensorLine_cls, ← of_tensorLine j, Lconc.tensorLine_castDeg]
  rfl

/-- **Iterating `lineNeg`**: a lifting pair `P₀` at level `k` of `D` gives, at every level
`j ≥ k`, a lifting pair of a representative of `[D]` whose boundary class is `±` the transition
image of that of `P₀`. -/
lemma exists_liftingPairAt_transit {n : ℤ} {k : ℕ}
    (D : SymPoincare (F.quot.czIter k).inv (deg n k + 1)) (P₀ : F.LiftingPairAt k D) :
    ∀ j (hj : k ≤ j), ∃ (D' : SymPoincare (F.quot.czIter j).inv (deg n j + 1))
      (P' : F.LiftingPairAt j D') (u : ℤˣ),
      repQ F n j D' = repQ F n k D ∧ P'.bdClsAt = u • transit F.sub n hj P₀.bdClsAt := by
  intro j hj
  induction j, hj using Nat.le_induction with
  | base => exact ⟨D, P₀, 1, rfl, by rw [transit_self, one_smul]; rfl⟩
  | succ j hkj ih =>
    obtain ⟨D', P', u, hrep, hP'⟩ := ih
    refine ⟨(CZ.lineData (F.quot.czIter j)).sym D', P'.lineNeg, -u, ?_, ?_⟩
    · rw [repQ_sym, hrep]
    · rw [KaroubiFiltration.LiftingPairAt.lineNeg_bdClsAt, hP', transit_succ hkj, Units.smul_def,
        Units.smul_def, map_zsmul, Units.val_neg, neg_smul]

/-- **Gluing a null-cobordism of the boundary** (the core of `exact_Q`): if the boundary class
of a lifting pair `(Y ⟶ W)` at level `j` of `D` vanishes, then `Y` bounds a pair `Z` over `U`,
and `D` is isometric to the image of the closed union `W ∪_Y -Z` over `A`
(`SymPair.isometric_toQuot_union`). -/
lemma exists_cls_eq_map_proj {j : ℕ} {N : ℤ} {D : SymPoincare (F.quot.czIter j).inv (N + 1)}
    (P : F.LiftingPairAt j D) (h : P.bdClsAt = 0) :
    ∃ E : SymPoincare (A.czIter j).inv (N + 1),
      Lconc.cls D = Lconc.cls (E.map (CZ.mapIter j F.proj)) := by
  have h1 : Lconc.cls (P.bd.map (F.czIterSubIso j).hom) = 0 := by
    rw [← Lconc.map_cls]; exact h
  have h2 : NullCobordant P.bd := by
    have := (Lconc.cls_eq_zero_iff.1 h1).map (F.czIterSubIso j).inv
    rwa [SymPoincare.map_hom_inv] at this
  obtain ⟨T₀⟩ := nullCobordant_iff_nonempty_pairOn.1 h2
  let Z : PairOn P.X.bd.neg := ((PairData.ofPairOn T₀).map (F.czIter j).incl).neg.toPairOn
    (PairData.neg_isPoincare (PairData.map_isPoincare _ (PairData.isPoincare_ofPairOn T₀)))
  have hZ : ∀ r, (F.czIter j).U (Z.D.X r) := fun r ↦ (T₀.D.X r).2
  refine ⟨P.X.toPairOn.union Z, ?_⟩
  obtain ⟨e⟩ := SymPair.isometric_toQuot_union (F.czIter j) P.X P.mem Z hZ
  have h3 := Lconc.cls_eq_of_isometry ((e.symm.trans P.iso).map (F.czIterQuotIso j).hom)
  rw [SymPoincare.map_inv_hom] at h3
  rw [← h3]
  congr 1
  change (P.X.toPairOn.union Z).map ((F.czIter j).proj ≫ (F.czIterQuotIso j).hom) = _
  rw [F.proj_comp_czIterQuotIso_hom]

include hF in
/-- **H1 exactness at `L_{n+1}(A/U)`** (`exact_Q`): if `∂[D] = 0`, the boundary `Y` of a lifting
pair `(Y ⟶ W)` of a representative of `[D]` bounds `Z` over `U` at some level, and the closed union
`W ∪_Y -Z` over `A` maps to `[D]`. -/
theorem exact_Q (n : ℤ) : Function.Exact (map F.proj (n + 1)) (bdry F hF n) := by
  intro y
  refine ⟨fun hy ↦ ?_, ?_⟩
  · obtain ⟨k, x, rfl⟩ := exists_of y
    obtain ⟨D, hD⟩ := Lconc.cls_surjective (Lconc.castDeg (deg_add n 1 k) x)
    have hx : of F.quot (n + 1) k x = repQ F n k D := by
      rw [repQ, hD, Lconc.castDeg_castDeg]; rfl
    rw [hx] at hy ⊢
    by_cases hN : 0 ≤ deg n k + 1
    · obtain ⟨P₀⟩ := F.nonempty_liftingPairAt_succ k D hN
      have hy' : of F.sub n (k + 1) P₀.bdClsAt = 0 := by
        rw [repQ, bdry_of, Lconc.castDeg_castDeg, Lconc.castDeg_self,
          KaroubiFiltration.bdLevel_cls, F.bdVal_eq hF hN P₀,
          KaroubiFiltration.LiftingPairAt.sgnBdClsAt, Units.smul_def, map_zsmul] at hy
        rcases Int.units_eq_one_or ((k + 1 : ℕ) : ℤ).negOnePow with h | h <;>
          rw [h] at hy <;> simpa using hy
      obtain ⟨l, hl, hl0⟩ := (of_eq_zero_iff _).1 hy'
      obtain ⟨D', P', u, hrep, hP'⟩ := exists_liftingPairAt_transit (F := F) (n := n) (k := k + 1)
        ((CZ.lineData (F.quot.czIter k)).sym D) P₀ l hl
      have hP0 : P'.bdClsAt = 0 :=
        hP'.trans ((congrArg (fun z ↦ u • z) hl0).trans (smul_zero u))
      obtain ⟨E, hE⟩ := exists_cls_eq_map_proj P' hP0
      refine ⟨of A (n + 1) l (Lconc.castDeg (deg_add n 1 l).symm (Lconc.cls E)), ?_⟩
      rw [← repQ_sym, ← hrep, repQ, map_of, Lconc.map_castDeg, Lconc.map_cls, hE]
    · refine ⟨0, ?_⟩
      rw [map_zero, repQ, Lconc.cls_eq_zero_of_neg (by omega) D, map_zero, map_zero]
  · rintro ⟨z, rfl⟩
    exact bdry_map_proj hF n z

/-! #### Exactness at `L_n(A)` -/

/-- **H1 exactness at `L_n(A)`** (`exact_A`), given (L2) for closed lifting pairs
(`LiftingClosedSub`): if `proj_*[P] = 0`, then after transitions `proj(P)` bounds, and `P ⊗ ℝ` is
a closed lifting pair of `proj(P) ⊗ ℝ`. -/
theorem exact_A (hA : F.LiftingClosedSub) (n : ℤ) :
    Function.Exact (map F.incl n) (map F.proj n) := by
  intro y
  refine ⟨fun hy ↦ ?_, ?_⟩
  · obtain ⟨k, x, rfl⟩ := exists_of y
    rw [map_of, of_eq_zero_iff] at hy
    obtain ⟨l, hkl, hl⟩ := hy
    rw [← map_mapIter_transit] at hl
    rw [← of_transit hkl x]
    obtain ⟨P, hP⟩ := Lconc.cls_surjective (transit A n hkl x)
    rw [← hP] at hl ⊢
    rw [Lconc.map_cls, Lconc.cls_eq_zero_iff] at hl
    by_cases hN : 0 ≤ deg n l
    · have hW := (CZ.lineHom (CZ.mapIter l F.proj)).symMapIsometry P
      have h := hA l (P.map (CZ.mapIter l F.proj)) hN hl ((CZ.lineData (A.czIter l)).sym P)
        ⟨hW.symm⟩ n (by rw [deg_eq]; push_cast; ring)
      rwa [← Lconc.tensorLine_cls, ofDeg_tensorLine l (deg_eq n l), ← of_eq_ofDeg] at h
    · rw [Lconc.cls_eq_zero_of_neg (by omega) P, map_zero]
      exact ⟨0, map_zero _⟩
  · rintro ⟨z, rfl⟩
    exact map_proj_map_incl F n z

end Lmodel

/-! ### An equivalent form of the hypothesis -/

namespace KaroubiFiltration

variable {A : InvCat} (F : KaroubiFiltration A)

/-- `LiftingClosedSub` in its plain form: a closed complex over `C_ℤ^{∘k}(A)` (dimension `≥ 0`)
whose image over `C_ℤ^{∘k}(A/U)` is null-cobordant comes from `U` in the colimit. -/
def LiftingClosedSub' : Prop :=
  ∀ (k : ℕ) {N : ℤ} (P : SymPoincare (A.czIter k).inv N), 0 ≤ N →
    NullCobordant (P.map (CZ.mapIter k F.proj)) →
    ∀ (n : ℤ) (h : N = n + (k : ℤ)),
      Lmodel.ofDeg A n k h (Lconc.cls P) ∈ Set.range (Lmodel.map F.incl n)

/-- **The two forms of the hypothesis for `exact_A` are equivalent** (`(P ⊗ ℝ)/U ≃ (P/U) ⊗ ℝ`,
`symMapIsometry`, and null-cobordisms survive `⊗ ℝ` and isometries). -/
theorem liftingClosedSub_iff : F.LiftingClosedSub ↔ F.LiftingClosedSub' := by
  constructor
  · intro hA k N P hN hP n h
    have hW := (CZ.lineHom (CZ.mapIter k F.proj)).symMapIsometry P
    have h' := hA k (P.map (CZ.mapIter k F.proj)) hN hP ((CZ.lineData (A.czIter k)).sym P)
      ⟨hW.symm⟩ n (by rw [h]; push_cast; ring)
    rwa [← Lconc.tensorLine_cls, Lmodel.ofDeg_tensorLine k h] at h'
  · intro hA k N D hN hD W ⟨e⟩ n h
    exact hA (k + 1) W (by omega)
      ((LineData.NullCobordant.sym (CZ.lineData (F.quot.czIter k)) hD).of_isometry e.symm) n h

end KaroubiFiltration

/-! ### The interface fields for the model -/

namespace Lmodel

variable {A : InvCat}

/-- The interface field `exact_A` of the model (H1), given (L2) for closed lifting pairs. -/
theorem exactAll_A (hA : LiftingClosedSubAll) (F : KaroubiFiltration A) (n : ℤ) :
    Function.Exact (map F.incl n) (map F.proj n) :=
  exact_A (hA A F) n

/-- The interface field `exact_Q` of the model (H1), given (L2). -/
theorem exactAll_Q (hL : LiftingPairNullAll) (F : KaroubiFiltration A) (n : ℤ) :
    Function.Exact (map F.proj (n + 1)) (bdryAll hL F n) :=
  exact_Q (hL A F) n

/-- The interface field `exact_U` of the model (H1), given (L2). -/
theorem exactAll_U (hL : LiftingPairNullAll) (F : KaroubiFiltration A) (n : ℤ) :
    Function.Exact (bdryAll hL F n) (map F.incl n) :=
  exact_U (hL A F) n

end Lmodel

end

end HSFormal.LTheory

end

end _Consolidated_002

-- Source: HSFormal.LTheory.Model.Instance
section _Consolidated_003

@[expose] public section

/-!
# The colimit model as a `LowerLTheory` (lower L-theory model, module 23)

`blueprint/lower-L-construction.md` §4 row 23.

`lowerLModel hL hA hD : LowerLTheory` has `L := Lmodel`, the colimit
`Lmodel A n = colim_k Lconc (C_ℤ^{∘k} A) (n + k)` along `− ⊗ ℝ` (`Model/Colim.lean`), and fills
every field of the interface (`Interface.lean`) from a committed lemma of the model:

| field | lemma |
|---|---|
| `map`, `map_id`, `map_comp`, `map_unitaryIso`, `map_finSum` (H4) | `Lmodel.map`, `Lmodel.map_id`, `Lmodel.map_comp`, `Lmodel.map_unitaryIso`, `Lmodel.map_finSum` |
| `cls`, `cls_map` (H3) | `Lmodel.cls`, `Lmodel.cls_map` |
| `bdry`, `bdry_natural` (H1) | `Lmodel.bdryAll`, `Lmodel.bdryAll_natural` (from `hL`) |
| `exact_A` (H1) | `Lmodel.exactAll_A` (from `hA`) |
| `exact_Q`, `exact_U` (H1) | `Lmodel.exactAll_Q`, `Lmodel.exactAll_U` (from `hL`) |
| `bsign`, `bdry_pair` (H2) | `Lmodel.bsign` (`≡ 1`), `Lmodel.bdryAll_pair` (from `hL`) |
| `dec_bij` (H5) | `hD : DecBijModel` |

**Remaining hypotheses** (each a precisely stated `Prop` about the model, being proved elsewhere):
* `LiftingPairNullAll` (`Model/Bdry.lean`): (L2), uniqueness of lifting pairs in null-cobordism
  form, for every Karoubi filtration — module 17 (`LiftingPairUnique`).
* `LiftingClosedSubAll` (`Model/Exact.lean`): (L2) for closed lifting pairs (`Y = 0`), for every
  Karoubi filtration — module 17.
* `DecBijModel` (below): the field `dec_bij` verbatim for `L := Lmodel` — module 22 (`DecBij`),
  from `NegK` (`Model/NegK.lean`), the Wall trick (`Model/Wall.lean`) and
  `Lmodel.cls_bijective_of_nonneg`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory

noncomputable section

/-- **H5 for the model**: the interface field `dec_bij` verbatim with `cls := Lmodel.cls`.
For `⊕_{i ∈ T} Free(ℚ[Gᵢ])` with `Gᵢ` finite and `n ≥ 0`, the decoration map
`Lconc → Lmodel` is bijective.  To be proved in module 22 (`DecBij`) from `NegK` via
`Lmodel.cls_bijective_of_nonneg`. -/
def DecBijModel : Prop :=
  ∀ (G : ℕ → Type) [∀ i, Group (G i)] [∀ i, Fintype (G i)] (T : Set ℕ) (n : ℤ),
    0 ≤ n → Function.Bijective (Lmodel.cls (finSuppFreeQG G T) n)

/-- **The colimit model of lower L-theory** as a `LowerLTheory`, given (L2) for all Karoubi
filtrations (`hL`, `hA`; module 17) and the decoration isomorphism (`hD`; module 22). -/
def lowerLModel (hL : LiftingPairNullAll) (hA : LiftingClosedSubAll) (hD : DecBijModel) :
    LowerLTheory where
  L := Lmodel
  grp := fun A n ↦ inferInstanceAs (AddCommGroup (Lmodel A n))
  map Φ n := Lmodel.map Φ n
  map_id A n := Lmodel.map_id A n
  map_comp Φ Ψ n := Lmodel.map_comp Φ Ψ n
  map_unitaryIso e n := Lmodel.map_unitaryIso e n
  map_finSum h n := Lmodel.map_finSum h n
  cls A N := Lmodel.cls A N
  cls_map Φ N x := Lmodel.cls_map Φ N x
  bdry F n := Lmodel.bdryAll hL F n
  exact_A F n := Lmodel.exactAll_A hA F n
  exact_Q F n := Lmodel.exactAll_Q hL F n
  exact_U F n := Lmodel.exactAll_U hL F n
  bdry_natural Φ n := Lmodel.bdryAll_natural hL Φ n
  bsign := Lmodel.bsign
  bdry_pair F := Lmodel.bdryAll_pair hL F
  dec_bij G _ _ T n hn := hD G T n hn

section Sanity

variable (hL : LiftingPairNullAll) (hA : LiftingClosedSubAll) (hD : DecBijModel)

/-- The groups of `lowerLModel` are the colimit groups `Lmodel`. -/
@[simp]
lemma lowerLModel_L : (lowerLModel hL hA hD).L = Lmodel := rfl

@[simp]
lemma lowerLModel_map {A B : InvCat} (Φ : A ⟶ B) (n : ℤ) :
    (lowerLModel hL hA hD).map Φ n = Lmodel.map Φ n := rfl

@[simp]
lemma lowerLModel_cls (A : InvCat) (N : ℤ) :
    (lowerLModel hL hA hD).cls A N = Lmodel.cls A N := rfl

@[simp]
lemma lowerLModel_bdry {A : InvCat} (F : KaroubiFiltration A) (n : ℤ) :
    (lowerLModel hL hA hD).bdry F n = Lmodel.bdry F (hL A F) n := rfl

/-- The universal sign of the model is `+1`. -/
@[simp]
lemma lowerLModel_bsign (N : ℤ) : (lowerLModel hL hA hD).bsign N = 1 := rfl

end Sanity

end

end HSFormal.LTheory

end

end _Consolidated_003

-- Source: HSFormal.LTheory.Model.CutInjDecBij
section _Consolidated_004

@[expose] public section

/-!
# `DecBijModel` from relation (R) and the half-line splitting (lower L-theory model, module 22)

Assembly: under `NegK`, every transition `tensorLine` in degrees `N ≥ 0` is injective
(`NegK.tensorLine_injective_kar`, from `HalfLineSplitKar` alone) and surjective
(`NegK.tensorLine_surjective_kar`, from `UnionRel` and `HalfLineSplitKar`), so
`Lmodel.cls_bijective_of_nonneg` gives the decoration bijection; for the point categories
`finSuppFreeQG G T` this is `DecBijModel`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

noncomputable section

/-- **The decoration map is bijective** (`Lconc → Lmodel`, `n ≥ 0`) for an `InvCat` with `NegK`,
given relation (R) and the half-line splitting at every level `k` and degree `N ≥ 0`. -/
theorem Lmodel.cls_bijective_of_negK {A : InvCat} (hK : NegK A) {n : ℤ} (hn : 0 ≤ n)
    (hR : ∀ (k : ℕ) (N : ℤ), 0 ≤ N → UnionRel (A.czIter k).cz N)
    (hL : ∀ (k : ℕ) (N : ℤ), 0 ≤ N → HalfLineSplitKar (A.czIter k) N) :
    Function.Bijective (Lmodel.cls A n) :=
  Lmodel.cls_bijective_of_nonneg hn fun k N hN ↦
    hK.tensorLine_bijective_kar k hN (hR k N hN) (hL k N hN)

/-- **`DecBijModel`** from `NegKAll`, relation (R) and the half-line splitting for the point
categories `finSuppFreeQG G T` at every level and degree `N ≥ 0`. -/
theorem decBijModel_of_unionRel_halfLine (hK : NegKAll)
    (hR : ∀ (G : ℕ → Type) [∀ i, Group (G i)] [∀ i, Fintype (G i)] (T : Set ℕ) (k : ℕ) (N : ℤ),
      0 ≤ N → UnionRel ((finSuppFreeQG G T).czIter k).cz N)
    (hL : ∀ (G : ℕ → Type) [∀ i, Group (G i)] [∀ i, Fintype (G i)] (T : Set ℕ) (k : ℕ) (N : ℤ),
      0 ≤ N → HalfLineSplitKar ((finSuppFreeQG G T).czIter k) N) :
    DecBijModel := fun G _ _ T _ hn ↦
  Lmodel.cls_bijective_of_negK (hK G T) hn (hR G T) (hL G T)

end

end HSFormal.LTheory

end

end _Consolidated_004

-- Source: HSFormal.LTheory.Model.LiftingClosedSubAux
section _Consolidated_005

@[expose] public section

/-!
# Raw closed complexes and the trace cobordism in general degrees (for `LiftingClosedSub`)

Infrastructure for `Model/LiftingClosedSub.lean`.

* `RawSym`: a strictly symmetric Poincaré complex **without** the support condition (the new face
  `Z_D` of the relative boundary construction lives in `[-1, N + 2]`); `ofSymPoincare`, `neg`,
  `sum` (copies of the `SymPoincare` constructions, which never use the support), and
  `RawSym.transport`, the honest `SymPoincare` obtained by transporting along a Kar equivalence
  with an idempotent supported in `[0, N]`.
* `RelRawPair.rawClosed`: a raw pair on a boundary with zero chain objects is a raw closed
  complex (as `SymPair.closedOfIsZero`).
* `KarHtpyEquiv.sum`: direct sums of Kar homotopy equivalences.
* `zcone K = Cone(K ⟶ 0)`, `zconeIso : K ≅ Σ⁻¹ zcone K` and
  `zconeDualIso : (zcone K)^{M+1-*} ≅ K^{M-*}` (with the signs `(-1)^r`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber

noncomputable section

variable {V : Type*} [Category V] [Preadditive V] {J : StrictInvolution V} {N : ℤ}

/-! ### Raw strictly symmetric Poincaré complexes -/

variable (J N) in
/-- An `N`-dimensional strictly symmetric Poincaré complex in `Kar V` **without** the support
condition. -/
structure RawSym where
  C : ChainComplex V ℤ
  p : C ⟶ C
  p_idem : p ≫ p = p
  φ : dualComplex J N C ⟶ C
  φ_kar : dualHom J N p ≫ φ ≫ p = φ
  symm : IsStrictSymm J N φ
  poincare : IsPoincare J N p φ

namespace RawSym

attribute [reassoc (attr := simp)] p_idem

variable (P Q : RawSym J N)

/-- A Poincaré complex as a raw one. -/
@[simps, implicit_reducible]
def ofSymPoincare (P : SymPoincare J N) : RawSym J N :=
  ⟨P.C, P.p, P.p_idem, P.φ, P.φ_kar, P.symm, P.poincare⟩

/-- `-(C, φ) = (C, -φ)`. -/
@[simps, implicit_reducible]
def neg : RawSym J N where
  C := P.C
  p := P.p
  p_idem := P.p_idem
  φ := -P.φ
  φ_kar := by simp [P.φ_kar]
  symm := P.symm.neg
  poincare := P.poincare.neg

@[reassoc (attr := simp)]
lemma φ_comp_p : P.φ ≫ P.p = P.φ := by
  rw [← P.φ_kar]; simp

@[reassoc (attr := simp)]
lemma dualHom_p_comp_φ : dualHom J N P.p ≫ P.φ = P.φ := by
  conv_lhs => rw [← P.φ_kar]
  rw [← assoc, ← dualHom_comp, P.p_idem, P.φ_kar]

/-- The direct sum along degreewise bicones (as `SymPoincare.sum`). -/
@[simps, implicit_reducible]
def sum (b : ∀ r, BinaryBicone (P.C.X r) (Q.C.X r)) : RawSym J N where
  C := sumComplex b
  p := sumFst b ≫ P.p ≫ sumInl b + sumSnd b ≫ Q.p ≫ sumInr b
  p_idem := by simp
  φ := dualHom J N (sumInl b) ≫ P.φ ≫ sumInl b + dualHom J N (sumInr b) ≫ Q.φ ≫ sumInr b
  φ_kar := by simp
  symm := (P.symm.conj _).add (Q.symm.conj _)
  poincare := by
    obtain ⟨ψ, hψ, ⟨H₁⟩, ⟨H₂⟩⟩ := P.poincare
    obtain ⟨ψ', hψ', ⟨H₁'⟩, ⟨H₂'⟩⟩ := Q.poincare
    refine ⟨sumFst b ≫ ψ ≫ dualHom J N (sumFst b) + sumSnd b ≫ ψ' ≫ dualHom J N (sumSnd b),
      by simp [reassoc_of% hψ, reassoc_of% hψ'], ⟨homotopyCongr
        (((H₁.compLeft (sumFst b)).compRight (sumInl b)).add
          ((H₁'.compLeft (sumSnd b)).compRight (sumInr b))) (by simp) (by simp)⟩,
      ⟨homotopyCongr
        (((H₂.compLeft (dualHom J N (sumInl b))).compRight (dualHom J N (sumFst b))).add
          ((H₂'.compLeft (dualHom J N (sumInr b))).compRight (dualHom J N (sumSnd b))))
        (by simp) (by simp)⟩⟩

/-- **Transport to an honest Poincaré complex** along `e : (C, p) ≃ (C', p')`, `p'` in `[0, N]`:
`(C', p', f φ f^*)` (as `RawPair.bdTransport`). -/
@[simps, implicit_reducible]
def transport {C' : ChainComplex V ℤ} {p' : C' ⟶ C'} (e : KarHtpyEquiv P.p p')
    (hp' : p' ≫ p' = p') (hs : SupportedIn p' 0 N) : SymPoincare J N where
  C := C'
  p := p'
  p_idem := hp'
  support := hs
  φ := dualHom J N e.f ≫ P.φ ≫ e.f
  φ_kar := by simp only [assoc, e.fp]; rw [← assoc, ← dualHom_comp, e.fp]
  symm := P.symm.conj e.f
  poincare := (e.dual J N).isKarEquiv.comp (IsKarEquiv.comp P.poincare e.isKarEquiv
    (dualHom_idem P.p_idem) P.p_idem hp') (dualHom_idem hp') (dualHom_idem P.p_idem) hp'

end RawSym

/-! ### Sums of Kar homotopy equivalences -/

namespace KarHtpyEquiv

variable {C C' D D' : ChainComplex V ℤ} {p : C ⟶ C} {p' : C' ⟶ C'} {q : D ⟶ D}
  {q' : D' ⟶ D'} (e : KarHtpyEquiv p p') (e' : KarHtpyEquiv q q')
  (b : ∀ r, BinaryBicone (C.X r) (D.X r)) (b' : ∀ r, BinaryBicone (C'.X r) (D'.X r))

/-- The direct sum `e ⊕ e'` of Kar homotopy equivalences. -/
@[simps]
def sum : KarHtpyEquiv (sumFst b ≫ p ≫ sumInl b + sumSnd b ≫ q ≫ sumInr b)
    (sumFst b' ≫ p' ≫ sumInl b' + sumSnd b' ≫ q' ≫ sumInr b') where
  f := sumFst b ≫ e.f ≫ sumInl b' + sumSnd b ≫ e'.f ≫ sumInr b'
  g := sumFst b' ≫ e.g ≫ sumInl b + sumSnd b' ≫ e'.g ≫ sumInr b
  pf := by simp [add_comp, comp_add]
  fp := by simp [add_comp, comp_add]
  pg := by simp [add_comp, comp_add]
  gp := by simp [add_comp, comp_add]
  fg := homotopyCongr (((e.fg.compLeft (sumFst b)).compRight (sumInl b)).add
      ((e'.fg.compLeft (sumSnd b)).compRight (sumInr b))) (by simp [add_comp, comp_add])
      (by simp)
  gf := homotopyCongr (((e.gf.compLeft (sumFst b')).compRight (sumInl b')).add
      ((e'.gf.compLeft (sumSnd b')).compRight (sumInr b'))) (by simp [add_comp, comp_add])
      (by simp)

end KarHtpyEquiv

/-! ### A raw pair on a vanishing boundary is a raw closed complex -/

namespace RelRawPair

variable [HasBinaryBiproducts V] {P : SymPoincare J N} (X : RelRawPair P)
  (hZ : ∀ r, IsZero (P.C.X r))
include hZ

lemma j_f_eq_zero (r : ℤ) : X.j.f r = 0 := (hZ r).eq_of_src _ _

/-- With vanishing boundary, the relative top `δφ` is a chain map `D^{N+1-*} ⟶ D`. -/
@[simps, implicit_reducible]
def topHom : dualComplex J (N + 1) X.D ⟶ X.D where
  f r := relTop X.δφ r
  comm' r r' h := by simp [relTop_comm X.δφ r r' h, X.j_f_eq_zero hZ]

/-- With vanishing boundary, the projection `Cone(j) ⟶ D` is a chain map. -/
@[simps]
def coneSnd : cone X.j ⟶ X.D where
  f i := sndX X.j i
  comm' i i' h := by simp [d_sndX X.j i i' h, X.j_f_eq_zero hZ]

/-- With vanishing boundary, `inr : D ⟶ Cone(j)` is an isomorphism. -/
@[simps]
def coneIso : cone X.j ≅ X.D where
  hom := X.coneSnd hZ
  inv := inr X.j
  hom_inv_id := by
    ext i
    have h : fstX X.j i (i - 1) (by simp) = 0 := (hZ _).eq_of_tgt _ _
    rw [comp_f, id_f, cone.id_X X.j i (i - 1) (by simp), h]
    simp
  inv_hom_id := by ext; simp

lemma relDuality_eq_of_isZero : relDuality X.δφ = dualHom J (N + 1) (inr X.j) ≫ X.topHom hZ := by
  ext r
  simp [X.j_f_eq_zero hZ]

lemma inr_comp_coneIdem_comp_coneSnd :
    inr X.j ≫ coneMap P.p X.pD (comm_of_kar P.p_idem X.pD_idem X.j_kar) ≫ X.coneSnd hZ =
      X.pD := by
  ext; simp

omit hZ in
lemma dualHom_pD_comp_δφ_hom (r r' : ℤ) :
    (dualHom J N X.pD).f r ≫ X.δφ.hom r r' = X.δφ.hom r r' := by
  conv_lhs => rw [← X.δφ_kar]
  rw [← assoc, ← comp_f, ← dualHom_comp, X.pD_idem, X.δφ_kar]

omit hZ in
lemma δφ_hom_comp_pD (r r' : ℤ) : X.δφ.hom r r' ≫ X.pD.f r' = X.δφ.hom r r' := by
  conv_lhs => rw [← X.δφ_kar]
  rw [assoc, assoc, ← comp_f, X.pD_idem, X.δφ_kar]

/-- **A raw pair on a vanishing boundary is a raw closed complex** `(D, p_D, δφ)` of dimension
`N + 1` (as `SymPair.closedOfIsZero`). -/
@[simps, implicit_reducible]
def rawClosed : RawSym J (N + 1) where
  C := X.D
  p := X.pD
  p_idem := X.pD_idem
  φ := X.topHom hZ
  φ_kar := by
    ext r
    simp only [comp_f, dualHom_f, topHom_f]
    rw [← assoc, star_comp_relTop X.δφ X.dualHom_pD_comp_δφ_hom, relTop, assoc,
      X.δφ_hom_comp_pD]
  symm := by
    ext r
    rw [transposeHom_f]
    exact relTop_transpose X.δφ X.symm r
  poincare := by
    have h := X.poincare.conjIso (dualIso J (N + 1) (X.coneIso hZ)).symm
    simp only [Iso.symm_inv, Iso.symm_hom, dualIso_hom, dualIso_inv, coneIso_hom, coneIso_inv,
      ← dualHom_comp, assoc, X.inr_comp_coneIdem_comp_coneSnd hZ] at h
    rw [isPoincare_iff]
    convert h using 1
    rw [relDuality_eq_of_isZero X hZ, ← assoc, ← dualHom_comp, ← X.coneIso_inv hZ,
      ← X.coneIso_hom hZ, Iso.inv_hom_id, dualHom_id, id_comp]

end RelRawPair

/-! ### The cone of a map to zero -/

section ZeroCone

variable [HasBinaryBiproducts V] [HasFiniteBiproducts V] (K : ChainComplex V ℤ)

/-- `ΣK = Cone(K ⟶ 0)`. -/
abbrev zcone : ChainComplex V ℤ := cone (0 : K ⟶ (HomologicalComplex.zero : ChainComplex V ℤ))

@[reassoc (attr := simp)]
lemma zcone_fstX_inlX (n k : ℤ) (h : (ComplexShape.down ℤ).Rel n k) :
    fstX (0 : K ⟶ HomologicalComplex.zero) n k h ≫ inlX (0 : K ⟶ HomologicalComplex.zero) k n h =
      𝟙 _ := by
  have h0 : sndX (0 : K ⟶ HomologicalComplex.zero) n = 0 := (isZero_zero V).eq_of_tgt _ _
  apply ext_to_X _ n k h
  · simp
  · simp [h0]

/-- `K ≅ Σ⁻¹ Cone(K ⟶ 0)`, `x ↦ (x, 0)`. -/
@[simps]
def zconeIso : K ≅ desusp (zcone K) where
  hom :=
    { f := fun r ↦ inlX (0 : K ⟶ HomologicalComplex.zero) r (r + 1) (down_rel_succ r)
      comm' := fun r r' h ↦ by
        obtain rfl : r = r' + 1 := by simp at h; omega
        simp [inlX_d _ (r' + 1 + 1) (r' + 1) r' (down_rel_succ _) (down_rel_succ _)] }
  inv := coneFst (0 : K ⟶ HomologicalComplex.zero)
  hom_inv_id := by ext; simp [coneFst]
  inv_hom_id := by ext n; simp [coneFst]

variable (J : StrictInvolution V) (M : ℤ)

/-- The components of `(Cone(K ⟶ 0))^{M+1-*} ≅ K^{M-*}`. -/
@[simps]
def zconeDualIsoX (r : ℤ) : (dualComplex J (M + 1) (zcone K)).X r ≅ (dualComplex J M K).X r where
  hom := r.negOnePow • J.star (inlX (0 : K ⟶ HomologicalComplex.zero) (M - r) (M + 1 - r)
    (down_rel_sub M r))
  inv := r.negOnePow • J.star (fstX (0 : K ⟶ HomologicalComplex.zero) (M + 1 - r) (M - r)
    (down_rel_sub M r))
  hom_inv_id := by
    simp only [dualComplex_X, Linear.units_smul_comp, Linear.comp_units_smul, smul_smul,
      Int.units_mul_self, one_smul, ← J.star_comp, zcone_fstX_inlX]
    exact J.star_id _
  inv_hom_id := by
    simp only [dualComplex_X, Linear.units_smul_comp, Linear.comp_units_smul, smul_smul,
      Int.units_mul_self, one_smul, cone.star_fstX_inlX]

/-- `(Cone(K ⟶ 0))^{M+1-*} ≅ K^{M-*}` (with the signs `(-1)^r`). -/
def zconeDualIso : dualComplex J (M + 1) (zcone K) ≅ dualComplex J M K :=
  Hom.isoOfComponents (zconeDualIsoX K J M) fun r r' h ↦ by
    obtain rfl : r = r' + 1 := by simp at h; omega
    apply cone.ext_star (J := J) (0 : K ⟶ HomologicalComplex.zero) (M + 1 - (r' + 1))
      (M - (r' + 1)) (down_rel_sub M (r' + 1))
    · simp only [zconeDualIsoX_hom, Linear.units_smul_comp, Linear.comp_units_smul,
        cone.star_fstX_inlX_assoc, smul_smul, cone.star_fstX_d_assoc _ (M + 1 - r')
          (M + 1 - (r' + 1)) (M - (r' + 1)) (by simp; omega) (down_rel_sub M (r' + 1)), neg_comp,
        assoc, cone.star_fstX_inlX' _ (by simp; omega : (ComplexShape.down ℤ).Rel
          (M + 1 - r') (M + 1 - (r' + 1))) (down_rel_sub M r'), smul_neg, star_d_XIsoOfEq]
      rw [Int.negOnePow_succ]
      simp
    · exact (isZero_zero V).eq_of_src _ _

@[simp]
lemma zconeDualIso_hom_f (r : ℤ) : (zconeDualIso K J M).hom.f r = (zconeDualIsoX K J M r).hom :=
  rfl

@[simp]
lemma zconeDualIso_inv_f (r : ℤ) : (zconeDualIso K J M).inv.f r = (zconeDualIsoX K J M r).inv :=
  rfl

end ZeroCone

end

end HSFormal.LTheory

end

end _Consolidated_005

-- Source: HSFormal.LTheory.Model.LiftingClosedSubTrace
section _Consolidated_006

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
    (by simp)

lemma _root_.HSFormal.LTheory.SymPoincare.zconeIdem_idem {A : InvCat} {N : ℤ}
    (Q : SymPoincare A.inv N) : Q.zconeIdem ≫ Q.zconeIdem = Q.zconeIdem :=
  coneMap_idem _ Q.p_idem (by simp)

/-- The left vertical map of the ladder, `-(±φ_Q) : (Cone(Q ⟶ 0))^{N+2-*} ⟶ Σ⁻¹Cone(Q ⟶ 0)`. -/
def _root_.HSFormal.LTheory.SymPoincare.zconeDual {A : InvCat} {N : ℤ} (Q : SymPoincare A.inv (N + 1)) :
    dualComplex A.inv (N + 1 + 1) (zcone Q.C) ⟶ desusp (zcone Q.C) :=
  -((zconeDualIso Q.C A.inv (N + 1)).hom ≫ Q.φ ≫ (zconeIso Q.C).hom)

lemma _root_.HSFormal.LTheory.SymPoincare.zconeDual_f {A : InvCat} {N : ℤ}
    (Q : SymPoincare A.inv (N + 1)) (r : ℤ) :
    Q.zconeDual.f r = (r + 1).negOnePow • A.inv.star (inlX (0 : Q.C ⟶ HomologicalComplex.zero) (N + 1 - r)
      (N + 1 + 1 - r) (down_rel_sub (N + 1) r)) ≫ Q.φ.f r ≫
        inlX (0 : Q.C ⟶ HomologicalComplex.zero) r (r + 1) (down_rel_succ r) := by
  simp [SymPoincare.zconeDual, Int.negOnePow_succ]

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
  simp [coneFst, coneMap_f _ (r + 1) r (down_rel_succ r)]

lemma _root_.HSFormal.LTheory.SymPoincare.isKarEquiv_zconeDual {A : InvCat} {N : ℤ}
    (Q : SymPoincare A.inv (N + 1)) :
    IsKarEquiv (dualHom A.inv (N + 1 + 1) Q.zconeIdem) (desuspMap Q.zconeIdem) Q.zconeDual := by
  have h := ((isPoincare_iff.mp Q.poincare).conjIso
    (zconeDualIso Q.C A.inv (N + 1)).symm).conjIsoRight (zconeIso Q.C)
  simp only [Iso.symm_inv, Iso.symm_hom, Q.zconeDualIso_conj, Q.zconeIso_conj] at h
  exact h.neg.of_eq (by simp [SymPoincare.zconeDual])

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
lemma sumInl_jU : sumInl T.bT ≫ T.jU = T.i₀' := by simp [jU]

@[reassoc (attr := simp)]
lemma sumInr_jU : sumInr T.bT ≫ T.jU = T.i₁' := by simp [jU]

lemma Zr_φ_f (r : ℤ) : (T.Zr hW).φ.f r = T.R (N + 1 - r) r (by omega) ≫ T.pZ.f r := by
  simp [RelRawPair.rawClosed, relTop_δφZ]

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
  simp [Bu, jU, add_comp, comp_add]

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
def πU : cone T.jU ⟶ zcone Q.C := coneMap (sumFst T.bT) 0 (by simp)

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
    · simp [πU]
    · exact (isZero_zero A).eq_of_src _ _
  total n := by
    apply ext_from_X T.jU (n - 1) n (down_rel_pred n)
    · simp only [ιU, πU, comp_add, add_comp, inlX_fstX_assoc, inlX_sndX_assoc, zero_comp,
        add_zero, assoc, inlX_coneMap_f, sumInr_f, inlX_coneMap_f_assoc, sumFst_f,
        BinaryBiproduct.bicone_fst, BinaryBiproduct.bicone_snd,
        BinaryBiproduct.bicone_inl, BinaryBiproduct.bicone_inr]
      rw [← assoc, ← assoc, ← add_comp, add_comm (biprod.snd ≫ biprod.inr), biprod.total]
      exact (id_comp _).trans (comp_id _).symm
    · simp [ιU, πU]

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
  simp [jU]

@[reassoc (attr := simp)]
lemma inr_jU_f (r : ℤ) : (biprod.inr : T.ZD.X r ⟶ Q.C.X r ⊞ T.ZD.X r) ≫ T.jU.f r = T.i₁'.f r := by
  simp [jU]

@[reassoc (attr := simp)]
lemma i₀'_f_fstX (r : ℤ) : T.i₀'.f r ≫ fstX T.ΦW (r + 1) r (down_rel_succ r) = 0 := by
  simp

@[reassoc (attr := simp)]
lemma i₁'_f_fstX (r : ℤ) : T.i₁'.f r ≫ fstX T.ΦW (r + 1) r (down_rel_succ r) =
    fstX T.Φ (r + 1) r (down_rel_succ r) ≫ (dualHom A.inv (N + 1 + 1) T.pE).f r := by
  simp [desuspMap_f]

@[reassoc (attr := simp)]
lemma φ_f_p_f (r : ℤ) : Q.φ.f r ≫ Q.p.f r = Q.φ.f r := by
  rw [← comp_f, Q.φ_comp_p]

@[simp]
lemma relTop_δφU (r : ℤ) : relTop (T.δφU hW) r = 0 := by
  simp [relTop, δφU, Homotopy.ofEq]

@[reassoc]
lemma R_fstX (s k : ℤ) (h : s + k = N + 1) :
    T.R s k h ≫ fstX T.Φ (k + 1) k (down_rel_succ k) =
      (k + 1).negOnePow • (A.inv.star (inrX T.Φ (s + 1)) ≫ A.inv.star (inrX T.i₀ (s + 1)) ≫
        (T.E.XIsoOfEq (by omega : s + 1 = N + 1 + 1 - k)).hom) := by
  simp [R]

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
  simp [relDuality_f, πU, SymPoincare.zconeDual_f, jU]

lemma iT_ιU_f (r : ℤ) : T.iT.f (N + 1 + 1 - r) ≫ T.ιU.f (N + 1 + 1 - r) =
    T.pE.f _ ≫ (T.E.XIsoOfEq (by omega : N + 1 + 1 - r = N + 1 - r + 1)).hom ≫
      inrX T.i₀ (N + 1 - r + 1) ≫ inrX T.Φ (N + 1 - r + 1) ≫ biprod.inr ≫
        inlX T.jU (N + 1 - r) (N + 1 + 1 - r) (down_rel_sub (N + 1) r) := by
  rw [iT_f, T.ιT_eq _ _ (N + 1 - r) _ (by omega)]
  simp [ιT, ιU]

lemma square_rightU : dualHom A.inv (N + 1 + 1) T.ιU ≫ (-dualHom A.inv (N + 1 + 1) T.iT) =
    relDuality (T.δφU hW) ≫ coneFst T.ΦW := by
  ext r
  have e : (dualHom A.inv (N + 1 + 1) T.ιU ≫ (-dualHom A.inv (N + 1 + 1) T.iT)).f r =
      -A.inv.star (T.iT.f (N + 1 + 1 - r) ≫ T.ιU.f (N + 1 + 1 - r)) := by
    simp [A.inv.star_comp]
  rw [e, T.iT_ιU_f]
  simp [relDuality_f, coneFst, relTop_δφZ_fstX_assoc, A.inv.star_comp, jU]

/-! #### Poincaré duality of the trace pair -/

lemma Bu_p_jU : (T.Bu hW).p ≫ T.jU = T.jU ≫ T.pM :=
  comm_of_kar (T.Bu hW).p_idem T.pM_idem (T.jU_kar hW)

lemma jU_pM : T.jU ≫ T.pM = T.jU := by simp [jU]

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
  δφ_kar r r' := by simp [δφU, Homotopy.ofEq]
  symm := by
    rw [IsSymmHomotopy, transposeHomotopy_hom]
    funext r r'
    simp [δφU, Homotopy.ofEq, transposeHomFamily]
  poincare := T.isKarEquiv_unionRaw hW

@[simp] lemma unionRaw_p : (T.unionRaw hW).p = (T.Bu hW).p := rfl
@[simp] lemma unionRaw_φ : (T.unionRaw hW).φ = (T.Bu hW).φ := rfl

end TriadOn

end

end HSFormal.LTheory

end

end _Consolidated_006

-- Source: HSFormal.LTheory.Model.LiftingPairNull
section _Consolidated_007

@[expose] public section

/-!
# (L2): lifting pairs of null-cobordant complexes have null-cobordant boundaries

`blueprint/lower-L-construction.md` §3.2 "(L2) Relative lifting": proof of the hypothesis
`LiftingPairNullAll` of `Model/Bdry.lean` (`liftingPairNullAll`).

## Proof

Let `D` be a closed `(N+1)`-complex over `C_ℤ^{∘k}(A/U)` with `0 ≤ N + 1`, null-cobordant, and
`P` a lifting pair at level `k + 1` of `D ⊗ ℝ`, i.e. a Poincaré pair `X = P.X` over
`F_{k+1} = C_ℤ^{∘(k+1)} F` with boundary in `U_{k+1}` and an isometry
`P.iso : X.toQuot ≃ (D ⊗ ℝ)` (transported along `czIterQuotIso`).

1. A null-cobordism `Y : PairOn D` (`nullCobordant_iff_nonempty_pairOn`) gives the line pair
   `Y ⊗ ℝ` (`LineData.pair`) with boundary `D ⊗ ℝ` **on the nose** and interior the line complex
   `(Y_D, p) ⊗ ℝ`; the relative e-trick `SymPair.freeLineD` replaces the interior by its free
   model (identity idempotent, supported in `[0, N + 3]`), keeping the boundary
   (`LineData.freePairOn`).  So the free-ification happens already at level `k + 1`: no extra
   transition is needed, because the null-cobordism being made free is that of `D` (over
   `C_ℤ^{∘k}`), not one of `X.toQuot`.
2. Transport along the strict isomorphism `(czIterQuotIso (k+1)).inv` (`SymPair.map`; the
   idempotent stays `1`), then retarget along `P.iso.symm` (`PairOn.retargetIso`, CutIsoGen; the
   interior is unchanged): a null-cobordism of `X.toQuot`, free on `[0, N + 3]`.
3. With the face `W = PairData.ofPairOn X.toPairOn` (so `quotBd W = X.toQuot` definitionally),
   module 10's `TriadOn.nullCobordant_lift_of_quotPair` gives `NullCobordant (X.bd.lift)`, i.e.
   `NullCobordant P.bd` (`LiftingPair.nullCobordant_bd`), hence `P.bdCls = 0`
   (`Lconc.cls_eq_zero`) and `ofDeg (bdClsAt P) = 0`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex

noncomputable section

attribute [local implicit_reducible] KaroubiFiltration.czIter InvCat.czIter SymPair.map

namespace LineData

variable {A B : InvCat} (L : LineData A B) {N : ℤ} {D : SymPoincare A.inv N}

/-- **A free null-cobordism of `D ⊗ ℝ`**: for a null-cobordism `Y` of `D`, the line pair
`Y ⊗ ℝ` with its interior made free (`SymPair.freeLineD`); its boundary is `D ⊗ ℝ` on the
nose and its interior idempotent is the identity. -/
def freePairOn (Y : PairOn D) : PairOn (L.sym D) :=
  ((L.pair Y.toPair).freeLineD L Y.pD_idem Y.support
    (KarHtpyEquiv.refl (L.pair Y.toPair).pD_idem)).toPairOn

@[simp]
lemma freePairOn_pD (Y : PairOn D) : (L.freePairOn Y).pD = 𝟙 _ := rfl

end LineData

namespace KaroubiFiltration

variable {A : InvCat} {F : KaroubiFiltration A}

/-- **(L2) for a single lifting pair**: if the target `D'` of a lifting pair `P` bounds a
Poincaré pair `Y` over `Kar(A/U)` whose interior is free on `[0, N + 2]`, then the boundary of
`P` is null-cobordant over `Kar(U)`.  The face is `W = P.X` itself (so `W/U = P.X.toQuot`), `Y`
is retargeted along `P.iso` to a null-cobordism of `W/U`, and module 10
(`TriadOn.nullCobordant_lift_of_quotPair`) does the rest. -/
theorem LiftingPair.nullCobordant_bd {N : ℤ} {D' : SymPoincare F.quot.inv (N + 1)}
    (P : F.LiftingPair D') (Y : PairOn D')
    (hpY : ∀ r, 0 ≤ r → r ≤ N + 1 + 1 → Y.pD.f r = 𝟙 _) (hN : 0 ≤ N + 1) :
    NullCobordant P.bd :=
  TriadOn.nullCobordant_lift_of_quotPair (F := F) (W := PairData.ofPairOn P.X.toPairOn) P.mem
    (PairData.isPoincare_ofPairOn _) (Y.retargetIso P.iso.symm) hpY hN

/-- **(L2)** (`LiftingPairNull`) for every Karoubi filtration. -/
theorem liftingPairNull (F : KaroubiFiltration A) : F.LiftingPairNull := by
  intro k N D hN hD P n h
  obtain ⟨Y⟩ := nullCobordant_iff_nonempty_pairOn.1 hD
  let L := CZ.lineData (F.quot.czIter k)
  let Φ := (F.czIterQuotIso (k + 1)).inv
  let Z : PairOn ((L.sym D).map Φ) := ((L.freePairOn Y).toPair.map Φ).toPairOn
  have hbd : NullCobordant (LiftingPair.bd P) :=
    LiftingPair.nullCobordant_bd P Z (fun r _ _ ↦ by
      dsimp [Z, SymPair.toPairOn]; simp
      exact congrArg (fun f ↦ HomologicalComplex.Hom.f f r)
        ((Φ.F.mapHomologicalComplex (ComplexShape.down ℤ)).map_id _)) (by omega)
  have h0 : LiftingPair.bdCls P = 0 := Lconc.cls_eq_zero hbd
  simp [LiftingPairAt.bdClsAt, h0]

end KaroubiFiltration

/-- **(L2) for all Karoubi filtrations**: the hypothesis `LiftingPairNullAll` of the model's
boundary map holds. -/
theorem liftingPairNullAll : LiftingPairNullAll := fun _ F ↦ F.liftingPairNull

end

end HSFormal.LTheory

end

end _Consolidated_007

-- Source: HSFormal.LTheory.Model.LiftingClosedSub
section _Consolidated_008

@[expose] public section

/-!
# (L2) for closed lifting pairs: `LiftingClosedSubAll`

Proof of the hypothesis `LiftingClosedSubAll` of `Model/Exact.lean` (exactness of the colimit
model at `L_n(A)`): a closed complex `W` over `C_ℤ^{∘(k+1)}(A)` whose image over
`C_ℤ^{∘(k+1)}(A/U)` is isometric to `D ⊗ ℝ` with `D` null-cobordant comes from `U`.

## Proof

1. **Free null-cobordism.**  A null-cobordism `Y` of `D` gives the free line pair
   `LineData.freePairOn Y` (module 17a) with boundary `D ⊗ ℝ` and identity interior idempotent;
   transported along `czIterQuotIso` and retargeted along the given isometry
   (`PairOn.retargetIso`) it is a null-cobordism of `W/U = quotBd` (`closedPair_toQuot`), free on
   `[0, N + 2]`.
2. **Relative lift and compression** (module 10): with the face `ofClosedZero W` (a pair on the
   zero boundary), `exists_of_quotPair` (with `lo = 0`) gives a triad `T` whose top is Poincaré
   modulo `U`; `exists_flat` compresses `E_0` so that the bottom of the new face splits.
3. **Truncation of the new face** (`exists_faceTrunc`, the proof of `exists_relBd`): a Kar
   equivalence `e : (Z_D, p_Z) ≃ (Z_D, q)` with `q` supported in `[0, N + 1]`; the honest face
   `Z' = Z.transport e` is contractible modulo `U` (`contractibleMod_pZ`).
4. **The trace cobordism in general degrees** (`LiftingClosedSubTrace.lean`): the raw pair
   `(i₀', i₁') : W ⊕ -Z ⟶ M` is Poincaré (Wall's two-out-of-three on a ladder); its boundary
   transported along `1 ⊕ e` (`RawPair.transportBd`) is exactly `W ⊕ -Z'`, so
   `[W] = [Z']` in `Lconc`.
5. **Domination** (`SymPoincare.exists_sub`): `Z' ≃ incl(R)` for a Poincaré complex `R` of `U`;
   then `map_ofDeg` and `czIterSubIso` place `[W]` in the image of `Lmodel.map F.incl`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber

noncomputable section

attribute [local implicit_reducible] KaroubiFiltration.czIter InvCat.czIter SymPair.map

namespace TriadOn

variable {A : InvCat} {N : ℤ} {Q : SymPoincare A.inv (N + 1)}
  (T : TriadOn (PairData.ofClosedZero Q) (PairData.zero (zeroP (J := A.inv) (N := N))))

/-- **Truncation of the new face in general degrees** (the proof of `exists_relBd`, keeping the
equivalence): if the bottom differential of `Z_D` is Kar-split, `(Z_D, p_Z)` is Kar equivalent
to `(Z_D, q)` with `q` supported in `[0, N + 1]`. -/
theorem exists_faceTrunc (hW : (PairData.ofClosedZero Q).IsPoincare)
    (a : T.E.X 0 ⟶ T.E.X (N + 1 + 1 - 0)) (b : T.E.X 0 ⟶ Q.C.X 0) (c : T.E.X 0 ⟶ T.E.X 1)
    (hab : T.pE.f 0 ≫ (a ≫ T.top 0 + b ≫ T.i₀.f 0 + c ≫ T.E.d 1 0) ≫ T.pE.f 0 = T.pE.f 0) :
    ∃ q : T.ZD ⟶ T.ZD, q ≫ q = q ∧ SupportedIn q 0 (N + 1) ∧ Nonempty (KarHtpyEquiv T.pZ q) := by
  obtain ⟨q₁, hq₁, hneg, hle, ⟨e₁⟩⟩ := exists_truncBot T.pZc (T.botS a b c) T.pZc_idem
    (fun k hk ↦ T.pZc_f_neg hk) (T.botS_kar a b c) (T.botS_d a b c hab)
  have hs₁ : SupportedIn q₁ 0 (N + 1 + 1) := by
    intro r hr
    rcases hr with hr | hr
    · exact hneg r hr
    · rw [← hle, comp_f, T.pZ_support T.support le_rfl (by omega) r (Or.inr (by omega)),
        comp_zero]
  let X₁ := (T.relBdRaw hW).transportD e₁ hq₁
  exact ⟨X₁.truncTopIdem hs₁, X₁.truncTopIdem_idem hs₁, X₁.supportedIn_truncTopIdem hs₁,
    ⟨e₁.trans (X₁.truncTopEquiv hs₁)⟩⟩

variable (hW : (PairData.ofClosedZero Q).IsPoincare) {q : T.ZD ⟶ T.ZD} (hq : q ≫ q = q)
  (hs : SupportedIn q 0 (N + 1)) (e : KarHtpyEquiv T.pZ q)

/-- The honest new face `Z' = (Z_D, q, f φ_Z f^*)`. -/
abbrev faceZ : SymPoincare A.inv (N + 1) := (T.Zr hW).transport e hq hs

/-- The boundary equivalence `1 ⊕ e : (Q ⊕ Z, p_Q ⊕ p_Z) ≃ (Q ⊕ Z, p_Q ⊕ q)`. -/
abbrev eB : KarHtpyEquiv (T.unionRaw hW).p
    (sumFst T.bT ≫ Q.p ≫ sumInl T.bT + sumSnd T.bT ≫ q ≫ sumInr T.bT) :=
  KarHtpyEquiv.sum (KarHtpyEquiv.refl Q.p_idem) e T.bT T.bT

include hq in
lemma pB'_idem : (sumFst T.bT ≫ Q.p ≫ sumInl T.bT + sumSnd T.bT ≫ q ≫ sumInr T.bT) ≫
    (sumFst T.bT ≫ Q.p ≫ sumInl T.bT + sumSnd T.bT ≫ q ≫ sumInr T.bT) =
      sumFst T.bT ≫ Q.p ≫ sumInl T.bT + sumSnd T.bT ≫ q ≫ sumInr T.bT := by
  simp [add_comp, comp_add, reassoc_of% hq]

include hs in
lemma pB'_support : SupportedIn
    (sumFst T.bT ≫ Q.p ≫ sumInl T.bT + sumSnd T.bT ≫ q ≫ sumInr T.bT) 0 (N + 1) := by
  intro r hr
  simp [Q.support r hr, hs r hr]

/-- **The trace cobordism, transported**: its boundary is exactly `Q ⊕ -Z'`. -/
lemma transportBd_bd : ((T.unionRaw hW).transportBd (T.eB hW e) (T.pB'_idem hq)
    (T.pB'_support hs)).bd = Q.sum (T.faceZ hW hq hs e).neg T.bT := by
  refine SymPoincare.ext_of_φ rfl HEq.rfl (heq_of_eq ?_)
  simp only [RawPair.transportBd_bd, RawPair.bdTransport_φ, unionRaw_φ, Bu, RawSym.sum_φ,
    RawSym.ofSymPoincare_φ, RawSym.neg_φ, KarHtpyEquiv.sum_f, KarHtpyEquiv.refl_f,
    faceZ, RawSym.transport_φ]
  simp [add_comp, comp_add]

end TriadOn

/-! ### The level-wise statement -/

namespace KaroubiFiltration

variable {A : InvCat} (F : KaroubiFiltration A)

/-- **(L2) for closed complexes, level-wise**: a closed `(N+1)`-dimensional complex `Q` over `A`
whose image `Q/U` (as `quotBd` of the closed pair) bounds a Poincaré pair over `A/U` free on
`[0, N + 2]` is, in `Lconc`, the image of a Poincaré complex of `U`. -/
theorem exists_cls_eq_map_incl {N : ℤ} (hN : 0 ≤ N + 1) (Q : SymPoincare A.inv (N + 1))
    (Y : PairOn (TriadOn.quotBd F (PairData.isPoincare_ofClosedZero Q)
      (SymPoincare.closedPair_mem F Q)))
    (hpY : ∀ r, 0 ≤ r → r ≤ N + 1 + 1 → Y.pD.f r = 𝟙 _) :
    ∃ R : SymPoincare F.sub.inv (N + 1), Lconc.cls Q = Lconc.cls (R.map F.inclI) := by
  have hW := PairData.isPoincare_ofClosedZero Q
  have hP := SymPoincare.closedPair_mem F Q
  obtain ⟨T, hT, -, hp⟩ := TriadOn.exists_of_quotPair hW hP Y 0 le_rfl Y.support hpY
  have hp0 : T.pE.f 0 = 𝟙 _ := hp 0 le_rfl (by omega)
  obtain ⟨ε, hε, hU, a, b, c, hab⟩ := T.exists_flat hT hp0 hN
  have hT' := T.isPoincareTopMod_flat ε hp0 hε hW hP hU hN hT
  obtain ⟨q, hq, hs, ⟨e⟩⟩ := (T.flat ε hp0 hε hN).exists_faceTrunc hW a b c hab
  let T' := T.flat ε hp0 hε hN
  have hnull : NullCobordant (Q.sum (T'.faceZ hW hq hs e).neg T'.bT) :=
    ⟨_, T'.transportBd_bd hW hq hs e⟩
  have hcls : Lconc.cls Q = Lconc.cls (T'.faceZ hW hq hs e) := by
    have h0 := Lconc.cls_eq_zero hnull
    rw [Lconc.cls_sum, Lconc.cls_neg] at h0
    exact add_neg_eq_zero.mp h0
  have hc : F.ContractibleMod (T'.faceZ hW hq hs e).p :=
    (T'.contractibleMod_pZ hT').of_karHtpyEquiv e
  obtain ⟨R, ⟨iso⟩⟩ := (T'.faceZ hW hq hs e).exists_sub hc
  exact ⟨R, hcls.trans (Lconc.cls_eq_of_isometry iso)⟩

/-- **(L2) for lifting pairs with empty boundary** (`LiftingClosedSub`) for every Karoubi
filtration. -/
theorem liftingClosedSub : F.LiftingClosedSub := by
  intro k N D hN hD W ⟨e₀⟩ n h
  obtain ⟨Y₀⟩ := nullCobordant_iff_nonempty_pairOn.1 hD
  let L := CZ.lineData (F.quot.czIter k)
  let Φ := (F.czIterQuotIso (k + 1)).inv
  let F' := F.czIter (k + 1)
  let Z : PairOn ((L.sym D).map Φ) := ((L.freePairOn Y₀).toPair.map Φ).toPairOn
  have hq : TriadOn.quotBd F' (PairData.isPoincare_ofClosedZero W)
      (SymPoincare.closedPair_mem F' W) = (W.map (CZ.mapIter (k + 1) F.proj)).map Φ := by
    rw [TriadOn.quotBd, SymPoincare.closedPair_toQuot]
    · change _ = W.map (CZ.mapIter (k + 1) F.proj ≫ (F.czIterQuotIso (k + 1)).inv)
      rw [mapIter_proj_eq]
    · exact SymPoincare.closedPair_mem F' W
  let iso : SymPoincare.HomotopyIsometry (TriadOn.quotBd F' (PairData.isPoincare_ofClosedZero W)
      (SymPoincare.closedPair_mem F' W)) ((L.sym D).map Φ) :=
    (SymPoincare.HomotopyIsometry.ofEq' hq).trans (e₀.map Φ)
  have hZ : ∀ r, 0 ≤ r → r ≤ N + 1 + 1 → Z.pD.f r = 𝟙 _ := fun r _ _ ↦ by
    dsimp [Z, SymPair.toPairOn]; simp
    exact congrArg (fun f ↦ HomologicalComplex.Hom.f f r)
      ((Φ.F.mapHomologicalComplex (ComplexShape.down ℤ)).map_id _)
  obtain ⟨R, hR⟩ := F'.exists_cls_eq_map_incl (by omega) W (Z.retargetIso iso.symm) hZ
  refine ⟨Lmodel.ofDeg F.sub n (k + 1) h (Lconc.cls (R.map (F.czIterSubIso (k + 1)).hom)), ?_⟩
  rw [Lmodel.map_ofDeg, Lconc.map_cls, hR]
  congr 2
  change R.map ((F.czIterSubIso (k + 1)).hom ≫ CZ.mapIter (k + 1) F.incl) = _
  rw [mapIter_incl_eq, Iso.hom_inv_id_assoc]

end KaroubiFiltration

/-- **`LiftingClosedSubAll`**: (L2) for lifting pairs with empty boundary holds for every Karoubi
filtration, so the colimit model is exact at `L_n(A)` (`Lmodel.exactAll_A`). -/
theorem liftingClosedSubAll : LiftingClosedSubAll := fun _ F ↦ F.liftingClosedSub

/-- The interface field `exact_A` of the colimit model, without hypothesis. -/
theorem Lmodel.exactAll_A_of_liftingClosedSub {A : InvCat} (F : KaroubiFiltration A) (n : ℤ) :
    Function.Exact (Lmodel.map F.incl n) (Lmodel.map F.proj n) :=
  Lmodel.exactAll_A liftingClosedSubAll F n

end

end HSFormal.LTheory

end

end _Consolidated_008

-- Source: HSFormal.LTheory.PointCategory
section _Consolidated_009

@[expose] public section

/-!
# The point category `V_G = ∏ᵢ Free(ℚ[Gᵢ]) / ⊕ᵢ Free(ℚ[Gᵢ])` (manuscript (3.3)–(3.5))

* `finSuppFiltration G`: the finite-support subcategory `⊕ᵢ Free(ℚ[Gᵢ]) ⊂ ∏ᵢ Free(ℚ[Gᵢ])` is a
  Karoubi filtration (manuscript l. 156), split at the initial index segments; its `sub` is
  `finSuppFreeQG G univ`.
* `pointIso G π`: its quotient is isomorphic (strictly, as `InvCat`s) to `𝒜_G(pt) =
  asymptoticInvCat π PUnit` for every `π : Gᵢ →* H` (H-change included), since a map factors
  through a finite-support object iff it is eventually zero; `LowerLTheory.pointEquiv` is the
  induced isomorphism of L-groups and `toPoint G π : ∏ → V_G` the projection.
* `LowerLTheory.finSupp_incl_injective`: `L_n(⊕) → L_n(∏)` is injective for `n ≥ 0`, through the
  coordinate projections `evalQG i` and `dec_bij` (blueprint s04-06, E8; design I3).  Hence every
  class of `L_{n+1}(V_G)` lifts to `L_{n+1}(∏)` (`toPoint_surjective`), uniquely modulo the image
  of `L_{n+1}(⊕)` (`toPoint_eq_toPoint_iff`).
* `LowerLTheory.tail`: the resulting homomorphism `L_{n+1}(V_G) → ∏ᵢ L^p_{n+1}(ℚ[Gᵢ]) / ⊕`
  (Prop. 3.2 in the form used by Theorem 6.3 and §12), computed by the coordinates
  `LowerLTheory.coord` of any lift (`tail_toPoint`, `tail_cls`), natural for index-wise functors
  (`tail_natural`), in particular for forgetting the group (`tail_forget`) and H-change
  (`tail_pointChange`).

The full isomorphism (3.4) needs the product theorem for `L(∏ᵢ Free(ℚ[Gᵢ]))`, which is not used.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

/-! ### Index-wise restriction in the prequotient -/

namespace HSFormal.AsymptoticObject

open CategoryTheory Category Limits

noncomputable section

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* H} {X : Type} [MulAction H X] [PseudoEMetricSpace X]
  {M N : AsymptoticObject π X} {s t : Set ℕ}

open scoped Classical

/-- The central idempotent keeping the indices in `s`. -/
abbrev idxProj (M : AsymptoticObject π X) (s : Set ℕ) : M ⟶ M := M.diagProj fun j _ ↦ j ∈ s

lemma idxProj_val (M : AsymptoticObject π X) (s : Set ℕ) (j : ℕ) :
    (M.idxProj s).1 j = if j ∈ s then 1 else 0 := by
  by_cases h : j ∈ s <;> simp [h]

lemma idxProj_comm (f : M ⟶ N) (s : Set ℕ) : M.idxProj s ≫ f = f ≫ N.idxProj s :=
  hom_ext fun j ↦ by by_cases h : j ∈ s <;> simp [h]

lemma idxProj_idemLE (M : AsymptoticObject π X) (h : s ⊆ t) :
    IdemLE (M.idxProj s) (M.idxProj t) :=
  M.diagProj_comp_diagProj _ _ fun _ _ hj ↦ h hj

lemma idxProj_add_compl (M : AsymptoticObject π X) (s : Set ℕ) :
    M.idxProj s + M.idxProj sᶜ = 𝟙 M :=
  hom_ext fun j ↦ by by_cases h : j ∈ s <;> simp [h]

lemma sum_idxProj (M : AsymptoticObject π X) (S : Finset ℕ) :
    ∑ i ∈ S, M.idxProj {i} = M.idxProj ↑S := by
  induction S using Finset.induction_on with
  | empty => exact hom_ext fun j ↦ by simp
  | insert a S ha ih =>
    rw [Finset.sum_insert ha, ih]
    refine hom_ext fun j ↦ ?_
    rcases eq_or_ne j a with rfl | h
    · simp [ha]
    · simp [h]

/-- The based summand on the indices in `s`. -/
abbrev idxRestrict (M : AsymptoticObject π X) (s : Set ℕ) : AsymptoticObject π X :=
  M.restrict fun j _ ↦ j ∈ s

/-- Its orbit embedding. -/
abbrev idxEmb (M : AsymptoticObject π X) (s : Set ℕ) : OrbitEmbedding (M.idxRestrict s) M :=
  M.restrictEmb _

lemma idxEmb_proj_incl (M : AsymptoticObject π X) (s : Set ℕ) :
    (M.idxEmb s).proj ≫ (M.idxEmb s).incl = M.idxProj s :=
  M.restrict_proj_incl _

omit [MulAction H X] [PseudoEMetricSpace X] [∀ i, Fintype (G i)] in
lemma idxRestrict_rank_le (M : AsymptoticObject π X) (s : Set ℕ) (j : ℕ) :
    (M.idxRestrict s).rank j ≤ M.rank j := by
  change Fintype.card {k : Fin (M.rank j) // j ∈ s} ≤ _
  exact (Fintype.card_subtype_le _).trans (Fintype.card_fin _).le

omit [MulAction H X] [PseudoEMetricSpace X] [∀ i, Fintype (G i)] in
lemma idxRestrict_rank_eq_zero (M : AsymptoticObject π X) {j : ℕ} (h : j ∉ s) :
    (M.idxRestrict s).rank j = 0 := by
  change Fintype.card {k : Fin (M.rank j) // j ∈ s} = 0
  exact Fintype.card_eq_zero_iff.mpr ⟨fun k ↦ h k.2⟩

lemma rank_eq_zero_of_idxProj (h : M.idxProj s = 𝟙 M) {j : ℕ} (hj : j ∉ s) : M.rank j = 0 := by
  by_contra hM
  have : Nonempty (Fin (M.rank j)) := ⟨⟨0, by omega⟩⟩
  have := congrArg (fun f : M ⟶ M ↦ f.1 j) h
  simp only [idxProj_val, hj, ite_false, id_val] at this
  exact one_ne_zero this.symm

lemma idxProj_eq_id (h : ∀ j ∉ s, M.rank j = 0) : M.idxProj s = 𝟙 M :=
  hom_ext fun j ↦ by
    by_cases hj : j ∈ s
    · simp [hj]
    · ext a; have := a.1.2; have := h j hj; omega

lemma idxEmb_incl_proj_eq_zero (M : AsymptoticObject π X) (h : Disjoint s t) :
    (M.idxEmb s).incl ≫ (M.idxEmb t).proj = 0 :=
  OrbitEmbedding.incl_proj_eq_zero _ _ fun j k k' hk ↦ by
    have h₁ := (M.mem_range_restrictEmb (fun j _ ↦ j ∈ s) j _).mp ⟨k, rfl⟩
    have h₂ := (M.mem_range_restrictEmb (fun j _ ↦ j ∈ t) j _).mp ⟨k', hk.symm⟩
    exact h.ne_of_mem h₁ h₂ rfl

end

end HSFormal.AsymptoticObject

namespace HSFormal.LTheory

open CategoryTheory Category Limits HSFormal.Compression Filter

noncomputable section

/-! ### Consequences of the localization sequence -/

namespace LowerLTheory

variable (𝕃 : LowerLTheory) {A : InvCat} (F : KaroubiFiltration A) {n : ℤ}

lemma map_map {B C : InvCat} (Φ : A ⟶ B) (Ψ : B ⟶ C) (x : 𝕃.L A n) :
    𝕃.map Ψ n (𝕃.map Φ n x) = 𝕃.map (Φ ≫ Ψ) n x := by
  rw [𝕃.map_comp]
  rfl

lemma bdry_eq_zero_of_injective (h : Function.Injective (𝕃.map F.incl n))
    (x : 𝕃.L F.quot (n + 1)) : 𝕃.bdry F n x = 0 :=
  h (by rw [incl_bdry, map_zero])

lemma proj_surjective_of_injective (h : Function.Injective (𝕃.map F.incl n)) :
    Function.Surjective (𝕃.map F.proj (n + 1)) :=
  fun x ↦ (𝕃.exact_Q F n x).mp (𝕃.bdry_eq_zero_of_injective F h x)

lemma proj_eq_proj_iff {y y' : 𝕃.L A n} :
    𝕃.map F.proj n y = 𝕃.map F.proj n y' ↔ y - y' ∈ (𝕃.map F.incl n).range := by
  rw [← sub_eq_zero, ← map_sub, 𝕃.exact_A F n]
  rfl

/-- A homomorphism on `L_{n+1}(A)` killing `L_{n+1}(U)` descends to `L_{n+1}(A/U)` when
`L_n(U) → L_n(A)` is injective. -/
def quotLift (h : Function.Injective (𝕃.map F.incl n)) {Q : Type*} [AddCommGroup Q]
    (c : 𝕃.L A (n + 1) →+ Q) (hc : ∀ x, c (𝕃.map F.incl (n + 1) x) = 0) :
    𝕃.L F.quot (n + 1) →+ Q :=
  (QuotientAddGroup.lift _ c fun y hy ↦ by
      obtain ⟨x, rfl⟩ := (𝕃.exact_A F (n + 1) y).mp hy
      exact hc x).comp
    (QuotientAddGroup.quotientKerEquivOfSurjective _
      (𝕃.proj_surjective_of_injective F h)).symm.toAddMonoidHom

@[simp]
lemma quotLift_proj (h : Function.Injective (𝕃.map F.incl n)) {Q : Type*} [AddCommGroup Q]
    (c : 𝕃.L A (n + 1) →+ Q) (hc : ∀ x, c (𝕃.map F.incl (n + 1) x) = 0) (y : 𝕃.L A (n + 1)) :
    𝕃.quotLift F h c hc (𝕃.map F.proj (n + 1) y) = c y := by
  have : (QuotientAddGroup.quotientKerEquivOfSurjective _
      (𝕃.proj_surjective_of_injective F h)).symm (𝕃.map F.proj (n + 1) y) = (y : _ ⧸ _) :=
    (AddEquiv.symm_apply_eq _).mpr rfl
  simp [quotLift, this]

end LowerLTheory

/-! ### Index-wise summands in `∏ᵢ Free(ℚ[Gᵢ])` -/

namespace FreeQG

open AsymptoticObject

variable {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)] {M N : prodFreeQG G}
  {s t : Set ℕ}

/-- The based summand of `M` on the indices in `s`. -/
abbrev res (M : prodFreeQG G) (s : Set ℕ) : prodFreeQG G := M.idxRestrict s

/-- The inclusion of `res M s`. -/
def inc (M : prodFreeQG G) (s : Set ℕ) : res M s ⟶ M := (M.idxEmb s).incl

/-- The projection onto `res M s`. -/
def prj (M : prodFreeQG G) (s : Set ℕ) : M ⟶ res M s := (M.idxEmb s).proj

/-- The central idempotent `prj ≫ inc`. -/
def idem (M : prodFreeQG G) (s : Set ℕ) : M ⟶ M := M.idxProj s

open scoped Classical in
lemma idem_val (M : prodFreeQG G) (s : Set ℕ) (j : ℕ) :
    (idem M s).1 j = if j ∈ s then 1 else 0 :=
  idxProj_val M s j

@[reassoc (attr := simp)]
lemma inc_prj : inc M s ≫ prj M s = 𝟙 _ := OrbitEmbedding.incl_proj _

@[reassoc (attr := simp)]
lemma prj_inc : prj M s ≫ inc M s = idem M s := idxEmb_proj_incl M s

@[reassoc]
lemma idem_comm (f : M ⟶ N) (s : Set ℕ) : idem M s ≫ f = f ≫ idem N s := idxProj_comm f s

@[simp] lemma star_inc : (prodFreeQG G).inv.star (inc M s) = prj M s := rfl

@[simp] lemma star_prj : (prodFreeQG G).inv.star (prj M s) = inc M s :=
  OrbitEmbedding.transpose_proj _

@[reassoc (attr := simp)]
lemma inc_idem : inc M s ≫ idem M s = inc M s := by rw [← prj_inc, inc_prj_assoc]

@[reassoc (attr := simp)]
lemma idem_prj : idem M s ≫ prj M s = prj M s := by rw [← prj_inc, assoc, inc_prj, comp_id]

lemma idem_idemLE (h : s ⊆ t) : IdemLE (idem M s) (idem M t) := idxProj_idemLE M h

lemma idem_add_compl : idem M s + idem M sᶜ = 𝟙 M := idxProj_add_compl M s

lemma idem_eq_id (h : ∀ j ∉ s, M.rank j = 0) : idem M s = 𝟙 M := idxProj_eq_id h

lemma rank_eq_zero_of_idem (h : idem M s = 𝟙 M) {j : ℕ} (hj : j ∉ s) : M.rank j = 0 :=
  rank_eq_zero_of_idxProj h hj

lemma inc_prj_eq_zero (h : Disjoint s t) : inc M s ≫ prj M t = 0 :=
  idxEmb_incl_proj_eq_zero M h

lemma sum_idem (S : Finset ℕ) : ∑ i ∈ S, idem M {i} = idem M ↑S := sum_idxProj M S

/-- The splitting `M = M|_s ⊕ M|_{sᶜ}`. -/
def splitting (M : prodFreeQG G) (s : Set ℕ) : Splitting M where
  E := res M s
  U := res M sᶜ
  ιE := inc M s
  πE := prj M s
  ιU := inc M sᶜ
  πU := prj M sᶜ
  ιE_πE := inc_prj
  ιU_πU := inc_prj
  ιE_πU := inc_prj_eq_zero disjoint_compl_right
  ιU_πE := inc_prj_eq_zero disjoint_compl_left
  total := by rw [prj_inc, prj_inc, idem_add_compl]

@[simp] lemma splitting_idem : (splitting M s).idem = idem M s := prj_inc

end FreeQG

/-! ### `⊕ᵢ Free(ℚ[Gᵢ]) ⊂ ∏ᵢ Free(ℚ[Gᵢ])` is a Karoubi filtration -/

section FinSupp

open AsymptoticObject FreeQG

variable {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]

lemma finSuppIn_iff_eventually {M : prodFreeQG G} :
    finSuppIn G Set.univ M ↔ ∃ m, ∀ j, m ≤ j → M.rank j = 0 := by
  refine ⟨fun h ↦ ?_, fun ⟨m, hm⟩ ↦ ⟨(Set.finite_Iio m).subset fun j hj ↦ ?_, fun _ h ↦
    absurd (Set.mem_univ _) h⟩⟩
  · obtain ⟨m, hm⟩ := h.1.bddAbove
    exact ⟨m + 1, fun j hj ↦ by_contra fun h' ↦ by have := hm h'; omega⟩
  · by_contra h'
    exact hj (hm j (not_lt.mp h'))

lemma finSuppIn_res (M : prodFreeQG G) (m : ℕ) : finSuppIn G Set.univ (res M (Set.Iio m)) :=
  finSuppIn_iff_eventually.mpr ⟨m, fun _ hj ↦ idxRestrict_rank_eq_zero M (by simpa using hj)⟩

variable (G) in
/-- **Manuscript l. 156**: the finite-support subcategory is a Karoubi filtration, split at the
initial index segments `[0, m)`; the splittings are fixed by transpose. -/
def finSuppFiltration : KaroubiFiltration (prodFreeQG G) where
  U := finSuppIn G Set.univ
  filt :=
    { splittings M := Set.range fun m : ℕ ↦ splitting M (Set.Iio m)
      mem := by
        rintro M _ ⟨m, rfl⟩
        exact finSuppIn_res M m
      nonempty M := ⟨_, 0, rfl⟩
      directed := by
        rintro M _ ⟨m, rfl⟩ _ ⟨m', rfl⟩
        refine ⟨_, ⟨max m m', rfl⟩, ?_, ?_⟩ <;> rw [splitting_idem, splitting_idem]
        · exact idem_idemLE (Set.Iio_subset_Iio (le_max_left _ _))
        · exact idem_idemLE (Set.Iio_subset_Iio (le_max_right _ _))
      factor_to := by
        intro V M hV f
        obtain ⟨m, hm⟩ := finSuppIn_iff_eventually.mp hV
        refine ⟨_, ⟨m, rfl⟩, f ≫ prj M (Set.Iio m), ?_⟩
        change f = (f ≫ prj M _) ≫ inc M _
        rw [assoc, prj_inc, ← idem_comm, idem_eq_id fun j hj ↦ hm j (by simpa using hj), id_comp]
      factor_from := by
        intro M V hV f
        obtain ⟨m, hm⟩ := finSuppIn_iff_eventually.mp hV
        refine ⟨_, ⟨m, rfl⟩, inc M (Set.Iio m) ≫ f, ?_⟩
        change f = prj M _ ≫ inc M _ ≫ f
        rw [prj_inc_assoc, idem_comm, idem_eq_id fun j hj ↦ hm j (by simpa using hj), comp_id]
      sum := by
        intro M M' b hb
        have key (s t : Set ℕ) : b.fst ≫ (splitting M s).idem ≫ b.inl +
            b.snd ≫ (splitting M' t).idem ≫ b.inr =
              idem b.pt s ≫ b.fst ≫ b.inl + idem b.pt t ≫ b.snd ≫ b.inr := by
          rw [splitting_idem, splitting_idem, ← idem_comm_assoc b.fst, ← idem_comm_assoc b.snd]
        have htot := IsBilimit.binary_total hb
        constructor
        · rintro _ ⟨m, rfl⟩
          refine ⟨_, ⟨m, rfl⟩, _, ⟨m, rfl⟩, ?_⟩
          rw [key, ← Preadditive.comp_add, htot, comp_id, splitting_idem]
          exact idem_idemLE le_rfl
        · rintro _ ⟨m, rfl⟩ _ ⟨m', rfl⟩
          refine ⟨_, ⟨max m m', rfl⟩, ?_⟩
          rw [key, splitting_idem]
          have h₁ := idem_idemLE (M := b.pt) (Set.Iio_subset_Iio (le_max_left m m'))
          have h₂ := idem_idemLE (M := b.pt) (Set.Iio_subset_Iio (le_max_right m m'))
          constructor
          · rw [Preadditive.add_comp, assoc, assoc, assoc, assoc, ← idem_comm b.inl,
              ← idem_comm b.inr, ← idem_comm_assoc b.fst, ← idem_comm_assoc b.snd,
              reassoc_of% h₁.1, reassoc_of% h₂.1]
          · rw [Preadditive.comp_add, reassoc_of% h₁.2, reassoc_of% h₂.2] }
  star_ιE := by rintro M _ ⟨m, rfl⟩; exact star_inc
  star_ιU := by rintro M _ ⟨m, rfl⟩; exact star_inc

lemma finSuppFiltration_sub : (finSuppFiltration G).sub = finSuppFreeQG G Set.univ := rfl

end FinSupp

/-! ### `∏/⊕` is the asymptotic category over a point -/

section Point

open AsymptoticObject AsymptoticCategory FreeQG

variable {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {H : Type*} [Group H] {H' : Type*} [Group H']

lemma prop_punit {A B : Type*} (u : Matrix B A ℚ) (s : A → PUnit) (t : B → PUnit) :
    prop u s t = 0 :=
  le_antisymm (prop_le_iff.mpr fun _ _ _ ↦ by simp) bot_le

variable (π : ∀ i, G i →* H) (π' : ∀ i, G i →* H')

/-- Over a point the control condition is vacuous, so `π` can be changed (H-change). -/
@[simps]
def pointChangeFunctor : AsymptoticObject π PUnit.{1} ⥤ AsymptoticObject π' PUnit.{1} where
  obj M := ⟨M.rank, M.label⟩
  map f := ⟨f.1, ⟨AsymptoticObject.equivariant f,
    tendsto_zero_of_forall_eq_zero fun _ ↦ prop_punit _ _ _⟩⟩

lemma factorsThrough_finSupp_iff {M N : prodFreeQG G} (f : M ⟶ N) :
    FactorsThrough (finSuppIn G Set.univ) f ↔ ∀ᶠ j in atTop, f.1 j = 0 := by
  constructor
  · rintro ⟨W, hW, u, v, rfl⟩
    obtain ⟨m, hm⟩ := finSuppIn_iff_eventually.mp hW
    exact eventually_atTop.mpr ⟨m, fun j hj ↦ by
      erw [AsymptoticObject.comp_val]; exact mul_eq_zero_of_rank (hm j hj) _ _⟩
  · intro h
    obtain ⟨m, hm⟩ := eventually_atTop.mp h
    have : f = (f ≫ prj N (Set.Iio m)) ≫ inc N (Set.Iio m) := by
      rw [assoc, prj_inc]
      refine AsymptoticObject.hom_ext fun j ↦ ?_
      erw [AsymptoticObject.comp_val, idem_val]
      by_cases hj : j < m
      · simp [hj]
      · simp [hj, hm j (not_lt.mp hj)]
    rw [this]
    exact FactorsThrough.of_mem (finSuppIn_res N m) _ _

lemma factorRel_finSupp_iff {M N : prodFreeQG G} (f g : M ⟶ N) :
    factorRel (finSuppIn G Set.univ) f g ↔ ∀ᶠ j in atTop, f.1 j = g.1 j := by
  refine (factorsThrough_finSupp_iff _).trans (eventually_congr (.of_forall fun j ↦ ?_))
  erw [AsymptoticObject.sub_val, sub_eq_zero]

variable (G) in
/-- **(3.3)**: `(∏ᵢ Free(ℚ[Gᵢ]))/(⊕ᵢ Free(ℚ[Gᵢ])) ≅ V_G = 𝒜_G(pt)`, for every `π : Gᵢ →* H`
(H-change included); both are the same matrix sequences modulo eventual equality. -/
def pointIso : (finSuppFiltration G).quot ≅ asymptoticInvCat π PUnit where
  hom :=
    { F := CategoryTheory.Quotient.lift _ (pointChangeFunctor _ π ⋙ functor) fun _ _ f g h ↦
        (functor_map_eq_iff _ _).mpr ((factorRel_finSupp_iff f g).mp h)
      additive := ⟨by rintro _ _ ⟨f⟩ ⟨g⟩; rfl⟩
      map_star := by rintro _ _ ⟨f⟩; rfl }
  inv :=
    { F := CategoryTheory.Quotient.lift _ (pointChangeFunctor π (fun i ↦ (1 : G i →* Unit)) ⋙
          Quotient.functor (factorRel (finSuppIn G Set.univ))) fun _ _ f g h ↦
        (quot_map_eq_iff _ _).mpr ((factorRel_finSupp_iff _ _).mpr h)
      additive := ⟨by rintro _ _ ⟨f⟩ ⟨g⟩; rfl⟩
      map_star := by rintro _ _ ⟨f⟩; rfl }
  hom_inv_id := InvCat.hom_ext (Quotient.lift_unique' _ _ _ rfl)
  inv_hom_id := InvCat.hom_ext (Quotient.lift_unique' _ _ _ rfl)

variable (G) in
/-- `∏ᵢ Free(ℚ[Gᵢ]) → V_G`: a sequence of matrices modulo eventual equality. -/
def toPoint : prodFreeQG G ⟶ asymptoticInvCat π PUnit :=
  (finSuppFiltration G).proj ≫ (pointIso G π).hom

lemma toPoint_map {M N : prodFreeQG G} (f : M ⟶ N) :
    (toPoint G π).F.map f = functor.map ((pointChangeFunctor _ π).map f) := rfl

/-- H-change `𝒜_G(pt) → 𝒜_G(pt)` from `π` to `π'`: the identity on matrices. -/
def pointChange : asymptoticInvCat π PUnit ⟶ asymptoticInvCat π' PUnit :=
  (pointIso G π).inv ≫ (pointIso G π').hom

lemma toPoint_pointChange : toPoint G π ≫ pointChange π π' = toPoint G π' := by
  simp [toPoint, pointChange]

end Point

/-! ### Sums of orthogonal retracts in `Lconc` -/

namespace Lconc

variable {A : InvCat} {N : ℤ}

/-- If the isometric embeddings `incᵢ : Φᵢ ⟶ 𝟙` (`i ∈ s`) are mutually orthogonal and exhaust
`P`, then `[P] = ∑ᵢ Φᵢ [P]`. -/
lemma cls_eq_sum_map {ι : Type*} (s : Finset ι) {Φ : ι → (A ⟶ A)}
    (inc : ∀ i, (Φ i).F ⟶ (𝟙 A : A ⟶ A).F)
    (hself : ∀ i X, (inc i).app X ≫ A.inv.star ((inc i).app X) = 𝟙 _)
    (hne : ∀ i j, i ≠ j → ∀ X, (inc i).app X ≫ A.inv.star ((inc j).app X) = 0)
    (P : SymPoincare A.inv N)
    (htot : ∀ r, P.p.f r ≫ ∑ i ∈ s, A.inv.star ((inc i).app (P.C.X r)) ≫ (inc i).app (P.C.X r) =
      P.p.f r) :
    cls P = ∑ i ∈ s, map (Φ i) (cls P) := by
  classical
  have he i := isReducing_retractIdem P (hself i)
  have horth : ∀ i j, i ≠ j → retractIdem (inc i) P ≫ retractIdem (inc j) P = 0 :=
    fun i j hij ↦ by
      ext
      simp
      erw [NatTrans.comp_app, NatTrans.comp_app]
      simp only [Category.assoc]
      erw [reassoc_of% (hne i j hij), zero_comp, comp_zero]
      rfl
  have hsum : (P.map (𝟙 A : A ⟶ A)).p ≫ ∑ i ∈ s, retractIdem (inc i) P =
      (P.map (𝟙 A : A ⟶ A)).p := by
    ext r : 1
    rw [HomologicalComplex.comp_f, hom_sum_f]
    exact htot r
  change cls (P.map (𝟙 A : A ⟶ A)) = _
  rw [← cls_cut_of_eq _ (SymPoincare.IsReducing.sum s he horth) hsum, cls_cut_sum _ _ _ he horth]
  exact Finset.sum_congr rfl fun i _ ↦ by rw [map_cls, map_retract _ (hself i) P]

end Lconc

/-! ### Coordinate projections and `L_n(⊕) → L_n(∏)` -/

section Coord

open AsymptoticObject FreeQG

variable {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)] {n : ℤ}

lemma finSuppIn_res_singleton (M : prodFreeQG G) (i : ℕ) : finSuppIn G {i} (res M {i}) :=
  ⟨(Set.finite_singleton i).subset fun _ hj ↦ by_contra fun h ↦ hj (idxRestrict_rank_eq_zero M h),
    fun _ hj ↦ idxRestrict_rank_eq_zero M hj⟩

variable (G) in
/-- The coordinate projection `∏ⱼ Free(ℚ[Gⱼ]) → Free(ℚ[Gᵢ])`. -/
@[implicit_reducible] def evalQG (i : ℕ) : prodFreeQG G ⟶ finSuppFreeQG G {i} where
  F :=
    { obj M := ⟨res M {i}, finSuppIn_res_singleton M i⟩
      map {M N} f := ObjectProperty.homMk (inc M {i} ≫ f ≫ prj N {i})
      map_id M := ObjectProperty.hom_ext _ <| by
        change inc M {i} ≫ 𝟙 M ≫ prj M {i} = 𝟙 _
        simp
      map_comp {M N P} f g := ObjectProperty.hom_ext _ <| by
        change inc M {i} ≫ (f ≫ g) ≫ prj P {i} =
          (inc M {i} ≫ f ≫ prj N {i}) ≫ inc N {i} ≫ g ≫ prj P {i}
        rw [assoc, assoc, assoc, prj_inc_assoc, idem_comm_assoc, idem_prj] }
  additive := ⟨fun {M N f g} ↦ ObjectProperty.hom_ext _ <| by
    change inc M {i} ≫ (f + g) ≫ prj N {i} = inc M {i} ≫ f ≫ prj N {i} + inc M {i} ≫ g ≫ prj N {i}
    simp⟩
  map_star f := ObjectProperty.hom_ext _ (by
    change inc _ _ ≫ (prodFreeQG G).inv.star f ≫ prj _ _ =
      (prodFreeQG G).inv.star (inc _ _ ≫ f ≫ prj _ _)
    simp [(prodFreeQG G).inv.star_comp])

@[simp] lemma evalQG_obj (i : ℕ) (M : prodFreeQG G) : ((evalQG G i).F.obj M).obj = res M {i} := rfl

@[simp] lemma evalQG_map_hom (i : ℕ) {M N : prodFreeQG G} (f : M ⟶ N) :
    ((evalQG G i).F.map f).hom = inc M {i} ≫ f ≫ prj N {i} := rfl

variable (G) in
/-- `⊕_{i ∈ T} Free(ℚ[Gᵢ]) ⊂ ⊕_{i ∈ T'} Free(ℚ[Gᵢ])` for `T ⊆ T'`. -/
def finSuppIncl {T T' : Set ℕ} (h : T ⊆ T') : finSuppFreeQG G T ⟶ finSuppFreeQG G T' where
  F := (finSuppIn G T').lift (finSuppIn G T).ι fun X ↦ ⟨X.2.1, fun j hj ↦ X.2.2 j fun h' ↦ hj (h h')⟩
  additive := ⟨ObjectProperty.hom_ext _ rfl⟩
  map_star _ := ObjectProperty.hom_ext _ rfl

/-- The coordinate endofunctor `⊕ → Free(ℚ[Gᵢ]) → ⊕`. -/
abbrev coordEndo (i : ℕ) : finSuppFreeQG G Set.univ ⟶ finSuppFreeQG G Set.univ :=
  ((finSuppFiltration G).incl ≫ evalQG G i) ≫ finSuppIncl G (Set.subset_univ _)

/-- Its isometric inclusion into the identity. -/
def coordInc (i : ℕ) :
    (coordEndo (G := G) i).F ⟶ (𝟙 (finSuppFreeQG G Set.univ) : _ ⟶ _).F where
  app M := ObjectProperty.homMk (inc M.obj {i})
  naturality M N f := ObjectProperty.hom_ext _ <| by
    change (inc M.obj {i} ≫ f.hom ≫ prj N.obj {i}) ≫ inc N.obj {i} = inc M.obj {i} ≫ f.hom
    rw [assoc, assoc, prj_inc, ← idem_comm, inc_idem_assoc]

lemma exists_finset_support (P : SymPoincare (finSuppFreeQG G Set.univ).inv n) :
    ∃ s : Finset ℕ, ∀ r, P.p.f r = 0 ∨ ∀ j ∉ s, (P.C.X r).obj.rank j = 0 := by
  classical
  refine ⟨(Finset.Icc 0 n).biUnion fun r ↦ (P.C.X r).property.1.toFinset, fun r ↦ ?_⟩
  by_cases hr : r ∈ Finset.Icc 0 n
  · exact Or.inr fun j hj ↦ by_contra fun h ↦ hj (Finset.mem_biUnion.mpr ⟨r, hr, by simpa using h⟩)
  · exact Or.inl (P.support r (by simp at hr; omega))

lemma Lconc.cls_eq_sum_coordEndo (P : SymPoincare (finSuppFreeQG G Set.univ).inv n)
    (s : Finset ℕ) (hs : ∀ r, P.p.f r = 0 ∨ ∀ j ∉ s, (P.C.X r).obj.rank j = 0) :
    Lconc.cls P = ∑ i ∈ s, Lconc.map (coordEndo i) (Lconc.cls P) := by
  refine Lconc.cls_eq_sum_map s coordInc (fun i X ↦ ObjectProperty.hom_ext _ inc_prj)
    (fun i j hij X ↦ ObjectProperty.hom_ext _ (inc_prj_eq_zero (by simpa using hij))) P
    fun r ↦ ?_
  rcases hs r with h | h
  · rw [h, zero_comp]; rfl
  · have : ∑ i ∈ s, (finSuppFreeQG G Set.univ).inv.star ((coordInc i).app (P.C.X r)) ≫
        (coordInc i).app (P.C.X r) = 𝟙 _ := ObjectProperty.hom_ext _ <| by
      erw [← ObjectProperty.ι_map, Functor.map_sum]
      change ∑ i ∈ s, prj _ {i} ≫ inc _ {i} = 𝟙 _
      simp only [prj_inc]
      rw [sum_idem]
      exact idem_eq_id fun j hj ↦ h j (by simpa using hj)
    erw [this]
    exact comp_id _

theorem Lconc.eq_zero_of_map_evalQG {y : Lconc (finSuppFreeQG G Set.univ) n}
    (h : ∀ i, Lconc.map ((finSuppFiltration G).incl ≫ evalQG G i) y = 0) : y = 0 := by
  obtain ⟨P, rfl⟩ := Lconc.cls_surjective y
  obtain ⟨s, hs⟩ := exists_finset_support P
  rw [Lconc.cls_eq_sum_coordEndo P s hs]
  refine Finset.sum_eq_zero fun i _ ↦ ?_
  rw [Lconc.map_comp, AddMonoidHom.comp_apply]
  exact (congrArg _ (h i)).trans (map_zero _)

theorem Lconc.eventually_map_evalQG (y : Lconc (finSuppFreeQG G Set.univ) n) :
    ∀ᶠ i in atTop, Lconc.map ((finSuppFiltration G).incl ≫ evalQG G i) y = 0 := by
  obtain ⟨P, rfl⟩ := Lconc.cls_surjective y
  obtain ⟨s, hs⟩ := exists_finset_support P
  refine eventually_atTop.mpr ⟨s.sup id + 1, fun i hi ↦ ?_⟩
  have hi' : i ∉ s := fun h ↦ by have := Finset.le_sup (f := id) h; simp at this; omega
  erw [Lconc.map_cls]
  refine Lconc.cls_eq_zero_of_p_eq_zero (HomologicalComplex.hom_ext _ _ fun r ↦ ?_)
  rcases hs r with h | h
  · change ((finSuppFiltration G).incl ≫ evalQG G i).F.map (P.p.f r) = 0
    erw [h, Functor.map_zero]
  · refine ObjectProperty.hom_ext _ (AsymptoticObject.hom_ext fun j ↦ ?_)
    ext a b
    have h₁ : (a.1 : ℕ) < (res (P.C.X r).obj {i}).rank j := a.1.2
    have h₂ : (res (P.C.X r).obj {i}).rank j = 0 := by
      by_cases hj : j = i
      · subst hj; exact Nat.le_zero.mp ((idxRestrict_rank_le _ _ _).trans (h j hi').le)
      · exact idxRestrict_rank_eq_zero _ hj
    omega

end Coord

/-! ### Index-wise functors -/

section Indexwise

open AsymptoticObject FreeQG

variable {G G' : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)] [∀ i, Group (G' i)]
  [∀ i, Fintype (G' i)]

/-- `Φ : ∏ᵢ Free(ℚ[Gᵢ]) → ∏ᵢ Free(ℚ[G'ᵢ])` acts index by index: it commutes with the central
idempotents `idem M s`. -/
def IsIndexwise (Φ : prodFreeQG G ⟶ prodFreeQG G') : Prop :=
  ∀ (M : prodFreeQG G) (s : Set ℕ), Φ.F.map (idem M s) = idem (Φ.F.obj M) s

namespace IsIndexwise

variable {Φ : prodFreeQG G ⟶ prodFreeQG G'} (hΦ : IsIndexwise Φ)
include hΦ

lemma map_finSuppIn {T : Set ℕ} {M : prodFreeQG G} (hM : finSuppIn G T M) :
    finSuppIn G' T (Φ.F.obj M) := by
  have h : idem (Φ.F.obj M) {j | M.rank j ≠ 0} = 𝟙 _ := by
    rw [← hΦ, idem_eq_id fun j hj ↦ by simpa using hj, Φ.F.map_id]
  exact ⟨hM.1.subset fun j hj ↦ by_contra fun h' ↦ hj (rank_eq_zero_of_idem h h'),
    fun j hj ↦ rank_eq_zero_of_idem h fun h' ↦ h' (hM.2 j hj)⟩

/-- The restriction `⊕_{i ∈ T} Free(ℚ[Gᵢ]) → ⊕_{i ∈ T} Free(ℚ[G'ᵢ])`. -/
def restrict (T : Set ℕ) : finSuppFreeQG G T ⟶ finSuppFreeQG G' T where
  F := (finSuppIn G' T).lift ((finSuppIn G T).ι ⋙ Φ.F) fun X ↦ hΦ.map_finSuppIn X.2
  additive := { map_add := ObjectProperty.hom_ext _ Φ.F.map_add }
  map_star f := ObjectProperty.hom_ext _ (Φ.map_star f.hom)

/-- An index-wise functor commutes with the coordinate projections. -/
def evalIso (i : ℕ) : InvCat.UnitaryIso (Φ ≫ evalQG G' i) (evalQG G i ≫ hΦ.restrict {i}) where
  iso := NatIso.ofComponents (fun M ↦
    { hom := ObjectProperty.homMk (inc (Φ.F.obj M) {i} ≫ Φ.F.map (prj M {i}))
      inv := ObjectProperty.homMk (Φ.F.map (inc M {i}) ≫ prj (Φ.F.obj M) {i})
      hom_inv_id := ObjectProperty.hom_ext _ <| by
        change (inc _ _ ≫ Φ.F.map (prj M {i})) ≫ Φ.F.map (inc M {i}) ≫ prj _ _ = 𝟙 _
        rw [assoc, ← Φ.F.map_comp_assoc, prj_inc, hΦ, idem_prj, inc_prj]
      inv_hom_id := ObjectProperty.hom_ext _ <| by
        change (Φ.F.map (inc M {i}) ≫ prj _ _) ≫ inc _ _ ≫ Φ.F.map (prj M {i}) = 𝟙 _
        rw [assoc, prj_inc_assoc, ← hΦ, ← Φ.F.map_comp, ← Φ.F.map_comp, idem_prj, inc_prj,
          Φ.F.map_id] }) fun {M N} f ↦ ObjectProperty.hom_ext _ <| by
    change (inc _ _ ≫ Φ.F.map f ≫ prj _ _) ≫ inc _ _ ≫ Φ.F.map (prj N {i}) =
      (inc _ _ ≫ Φ.F.map (prj M {i})) ≫ Φ.F.map (inc M {i} ≫ f ≫ prj N {i})
    simp only [Functor.map_comp, assoc, prj_inc_assoc]
    rw [← Φ.F.map_comp_assoc (prj M {i}), prj_inc, hΦ, idem_comm_assoc]
  star_hom M := ObjectProperty.hom_ext _ <| by
    change (prodFreeQG G').inv.star (inc _ _ ≫ Φ.F.map (prj M {i})) =
      Φ.F.map (inc M {i}) ≫ prj _ _
    rw [(prodFreeQG G').inv.star_comp, ← Φ.map_star, star_prj, star_inc]

end IsIndexwise

variable (G) in
/-- Forgetting the group, `∏ᵢ Free(ℚ[Gᵢ]) → ∏ᵢ Free(ℚ)`, with no factor `1/|Gᵢ|` (l. 129). -/
def forgetQG : prodFreeQG G ⟶ prodFreeQG fun _ : ℕ ↦ Unit where
  F := AsymptoticObject.forgetFunctor _ PUnit
  additive := forgetFunctor_additive
  map_star := forgetHom_transpose

lemma isIndexwise_forgetQG : IsIndexwise (forgetQG G) := fun M s ↦
  AsymptoticObject.hom_ext fun j ↦ by
    change (forgetHom (idem M s)).1 j = (idem (forgetObj M) s).1 j
    erw [forgetHom_val, idem_val, idem_val]
    split_ifs
    · convert Matrix.submatrix_one_equiv _
    · simp

lemma toPoint_forget {H : Type*} [Group H] (π : ∀ i, G i →* H) :
    toPoint G π ≫ (AsymptoticCategory.forgetInv : asymptoticInvCat π PUnit ⟶ _) =
      forgetQG G ≫ toPoint _ (scalarHom H) :=
  rfl

end Indexwise

/-! ### Prop. 3.2: lifts to `L(∏)` and the tail homomorphism -/

/-- Eventually zero families, `⊕ᵢ Mᵢ ⊂ ∏ᵢ Mᵢ`. -/
def tailSubgroup (M : ℕ → Type*) [∀ i, AddCommGroup (M i)] : AddSubgroup (∀ i, M i) where
  carrier := {x | ∀ᶠ i in atTop, x i = 0}
  add_mem' hx hy := (hx.and hy).mono fun i h ↦ by simp [h.1, h.2]
  zero_mem' := .of_forall fun _ ↦ rfl
  neg_mem' hx := hx.mono fun i h ↦ by simp [h]

/-- `∏ᵢ Mᵢ / ⊕ᵢ Mᵢ`. -/
abbrev Tail (M : ℕ → Type*) [∀ i, AddCommGroup (M i)] : Type _ := (∀ i, M i) ⧸ tailSubgroup M

namespace Tail

variable {M M' : ℕ → Type*} [∀ i, AddCommGroup (M i)] [∀ i, AddCommGroup (M' i)]

/-- The map of tails induced by maps of the factors. -/
def map (f : ∀ i, M i →+ M' i) : Tail M →+ Tail M' :=
  QuotientAddGroup.map _ _ (AddMonoidHom.pi fun i ↦ (f i).comp (Pi.evalAddMonoidHom M i))
    fun x (hx : ∀ᶠ i in atTop, x i = 0) ↦ show ∀ᶠ i in atTop, f i (x i) = 0 from
      hx.mono fun i h ↦ by simp [h]

@[simp]
lemma map_mk (f : ∀ i, M i →+ M' i) (x : ∀ i, M i) :
    map f (QuotientAddGroup.mk x) = QuotientAddGroup.mk fun i ↦ f i (x i) :=
  rfl

end Tail

namespace LowerLTheory

open AsymptoticObject FreeQG

variable (𝕃 : LowerLTheory) {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)] {n : ℤ}
  {H : Type*} [Group H] (π : ∀ i, G i →* H)

variable (G) in
/-- **H5** as an isomorphism `L^p_n(⊕_{i ∈ T} Free(ℚ[Gᵢ])) ≅ L_n(⊕_{i ∈ T} Free(ℚ[Gᵢ]))`,
`n ≥ 0`. -/
def decEquiv (T : Set ℕ) (hn : 0 ≤ n) :
    Lconc (finSuppFreeQG G T) n ≃+ 𝕃.L (finSuppFreeQG G T) n :=
  AddEquiv.ofBijective (𝕃.cls _ n) (𝕃.dec_bij G T n hn)

@[simp]
lemma decEquiv_apply (T : Set ℕ) (hn : 0 ≤ n) (x : Lconc (finSuppFreeQG G T) n) :
    𝕃.decEquiv G T hn x = 𝕃.cls _ n x :=
  rfl

/-- `L_n(⊕ᵢ Free(ℚ[Gᵢ])) → L_n(∏ᵢ Free(ℚ[Gᵢ]))` is injective for `n ≥ 0`: by `dec_bij`, an element
is a projective class, which is detected by the coordinate projections (blueprint s04-06, E8). -/
theorem finSupp_incl_injective (hn : 0 ≤ n) :
    Function.Injective (𝕃.map (finSuppFiltration G).incl n) := by
  refine (injective_iff_map_eq_zero _).mpr fun x hx ↦ ?_
  obtain ⟨y, rfl⟩ := (𝕃.dec_bij G Set.univ n hn).2 x
  have : y = 0 := Lconc.eq_zero_of_map_evalQG fun i ↦ (𝕃.dec_bij G {i} n hn).1 <| by
    have := congrArg (𝕃.map (evalQG G i) n) hx
    erw [map_zero, map_map] at this
    exact ((𝕃.cls_map _ _ y).trans this).trans (map_zero _).symm
  rw [this, map_zero]; rfl

/-- The boundary `L_{n+1}(V_G) → L_n(⊕ᵢ Free(ℚ[Gᵢ]))` of the localization sequence of
`⊕ ⊂ ∏`. -/
def pointBdry (n : ℤ) :
    𝕃.L (asymptoticInvCat π PUnit) (n + 1) →+ 𝕃.L (finSuppFreeQG G Set.univ) n :=
  (𝕃.bdry (finSuppFiltration G) n).comp (𝕃.map (pointIso G π).inv (n + 1))

/-- `L(∏/⊕) ≅ L(V_G)`. -/
def pointEquiv (n : ℤ) : 𝕃.L (finSuppFiltration G).quot n ≃+ 𝕃.L (asymptoticInvCat π PUnit) n :=
  𝕃.mapAddEquiv (pointIso G π).hom (pointIso G π).inv
    (by rw [Iso.hom_inv_id]; exact .refl _) (by rw [Iso.inv_hom_id]; exact .refl _) n

lemma map_pointIso_hom_inv (x : 𝕃.L (asymptoticInvCat π PUnit) n) :
    𝕃.map (pointIso G π).hom n (𝕃.map (pointIso G π).inv n x) = x := by
  rw [map_map, Iso.inv_hom_id, 𝕃.map_id, AddMonoidHom.id_apply]

lemma map_pointIso_inv_hom (x : 𝕃.L (finSuppFiltration G).quot n) :
    𝕃.map (pointIso G π).inv n (𝕃.map (pointIso G π).hom n x) = x := by
  rw [map_map, Iso.hom_inv_id, 𝕃.map_id, AddMonoidHom.id_apply]

lemma map_toPoint (y : 𝕃.L (prodFreeQG G) n) :
    𝕃.map (toPoint G π) n y = 𝕃.map (pointIso G π).hom n (𝕃.map (finSuppFiltration G).proj n y) :=
  by rw [toPoint, 𝕃.map_comp, AddMonoidHom.comp_apply]

theorem exact_incl_toPoint :
    Function.Exact (𝕃.map (finSuppFiltration G).incl n) (𝕃.map (toPoint G π) n) := fun y ↦ by
  rw [← 𝕃.exact_A (finSuppFiltration G) n y, map_toPoint]
  refine ⟨fun h ↦ ?_, fun h ↦ by rw [h, map_zero]⟩
  rw [← 𝕃.map_pointIso_inv_hom π (𝕃.map _ n y), h, map_zero]

theorem exact_toPoint_pointBdry :
    Function.Exact (𝕃.map (toPoint G π) (n + 1)) (𝕃.pointBdry π n) := fun x ↦ by
  change 𝕃.bdry _ n (𝕃.map (pointIso G π).inv (n + 1) x) = 0 ↔ _
  rw [𝕃.exact_Q (finSuppFiltration G) n]
  constructor
  · rintro ⟨y, hy⟩
    exact ⟨y, by rw [map_toPoint, hy, map_pointIso_hom_inv]⟩
  · rintro ⟨y, rfl⟩
    exact ⟨y, by rw [map_toPoint, map_pointIso_inv_hom]⟩

theorem exact_pointBdry_incl :
    Function.Exact (𝕃.pointBdry π n) (𝕃.map (finSuppFiltration G).incl n) := fun x ↦ by
  erw [𝕃.exact_U (finSuppFiltration G) n]
  constructor
  · rintro ⟨y, rfl⟩
    exact ⟨𝕃.map (pointIso G π).hom (n + 1) y, by
      change 𝕃.bdry _ n (𝕃.map (pointIso G π).inv (n + 1) _) = _
      rw [map_pointIso_inv_hom]⟩
  · rintro ⟨y, rfl⟩
    exact ⟨_, rfl⟩

/-- For `n ≥ 0` the boundary `L_{n+1}(V_G) → L_n(⊕)` vanishes. -/
theorem pointBdry_eq_zero (hn : 0 ≤ n) (x : 𝕃.L (asymptoticInvCat π PUnit) (n + 1)) :
    𝕃.pointBdry π n x = 0 :=
  𝕃.bdry_eq_zero_of_injective _ (𝕃.finSupp_incl_injective hn) _

/-- **Lifting** (Prop. 3.2, form used): for `n ≥ 0` every class of `L_{n+1}(V_G)` comes from
`L_{n+1}(∏ᵢ Free(ℚ[Gᵢ]))`. -/
theorem toPoint_surjective (hn : 0 ≤ n) :
    Function.Surjective (𝕃.map (toPoint G π) (n + 1)) := fun x ↦
  (𝕃.exact_toPoint_pointBdry π x).mp (𝕃.pointBdry_eq_zero π hn x)

/-- Lifts are unique modulo the image of `L(⊕ᵢ Free(ℚ[Gᵢ]))`. -/
theorem toPoint_eq_toPoint_iff {y y' : 𝕃.L (prodFreeQG G) n} :
    𝕃.map (toPoint G π) n y = 𝕃.map (toPoint G π) n y' ↔
      y - y' ∈ (𝕃.map (finSuppFiltration G).incl n).range := by
  rw [← sub_eq_zero, ← map_sub, 𝕃.exact_incl_toPoint π]
  rfl

/-- The coordinates `L_n(∏ⱼ Free(ℚ[Gⱼ])) → ∏ᵢ L^p_n(ℚ[Gᵢ])` (`n ≥ 0`): the coordinate
projections followed by `dec_bij⁻¹`. -/
def coord (hn : 0 ≤ n) : 𝕃.L (prodFreeQG G) n →+ ∀ i, Lconc (finSuppFreeQG G {i}) n :=
  AddMonoidHom.pi fun i ↦ (𝕃.decEquiv G {i} hn).symm.toAddMonoidHom.comp (𝕃.map (evalQG G i) n)

lemma cls_coord (hn : 0 ≤ n) (y : 𝕃.L (prodFreeQG G) n) (i : ℕ) :
    𝕃.cls _ n (𝕃.coord hn y i) = 𝕃.map (evalQG G i) n y :=
  (𝕃.decEquiv G {i} hn).apply_symm_apply _

lemma coord_cls (hn : 0 ≤ n) (y : Lconc (prodFreeQG G) n) (i : ℕ) :
    𝕃.coord hn (𝕃.cls _ n y) i = Lconc.map (evalQG G i) y :=
  (𝕃.decEquiv G {i} hn).symm_apply_eq.mpr (𝕃.cls_map _ _ _).symm

lemma coord_incl_mem (hn : 0 ≤ n) (x : 𝕃.L (finSuppFreeQG G Set.univ) n) :
    𝕃.coord hn (𝕃.map (finSuppFiltration G).incl n x) ∈ tailSubgroup _ := by
  obtain ⟨y, rfl⟩ := (𝕃.dec_bij G Set.univ n hn).2 x
  refine (Lconc.eventually_map_evalQG y).mono fun i hi ↦ ?_
  erw [show 𝕃.map (finSuppFiltration G).incl n (𝕃.cls (finSuppFreeQG G Set.univ) n y) =
    𝕃.cls _ n (Lconc.map (finSuppFiltration G).incl y) from (𝕃.cls_map _ _ _).symm, coord_cls,
    ← AddMonoidHom.comp_apply, ← Lconc.map_comp]
  exact hi

/-- The coordinates are natural for index-wise functors. -/
lemma coord_map {G' : ℕ → Type} [∀ i, Group (G' i)] [∀ i, Fintype (G' i)]
    {Φ : prodFreeQG G ⟶ prodFreeQG G'} (hΦ : IsIndexwise Φ) (hn : 0 ≤ n)
    (y : 𝕃.L (prodFreeQG G) n) (i : ℕ) :
    𝕃.coord hn (𝕃.map Φ n y) i = Lconc.map (hΦ.restrict {i}) (𝕃.coord hn y i) := by
  apply (𝕃.decEquiv G' {i} hn).injective
  rw [decEquiv_apply, decEquiv_apply, 𝕃.cls_map, cls_coord, cls_coord, map_map, map_map,
    𝕃.map_unitaryIso (hΦ.evalIso i)]

/-- **Prop. 3.2, (3.4)–(3.5) in the form used** (design I3): for `n ≥ 0`, the homomorphism
`L_{n+1}(V_G) → ∏ᵢ L^p_{n+1}(ℚ[Gᵢ]) / ⊕ᵢ L^p_{n+1}(ℚ[Gᵢ])`, lift to `L_{n+1}(∏ᵢ Free(ℚ[Gᵢ]))` and
take coordinates; well defined since the image of `L_{n+1}(⊕)` has finitely supported
coordinates. -/
def tail (hn : 0 ≤ n) :
    𝕃.L (asymptoticInvCat π PUnit) (n + 1) →+ Tail fun i ↦ Lconc (finSuppFreeQG G {i}) (n + 1) :=
  (𝕃.quotLift (finSuppFiltration G) (𝕃.finSupp_incl_injective hn)
    ((QuotientAddGroup.mk' _).comp (𝕃.coord (Int.le_add_one hn)))
    fun x ↦ (QuotientAddGroup.eq_zero_iff _).mpr (𝕃.coord_incl_mem _ x)).comp
    (𝕃.map (pointIso G π).inv (n + 1))

theorem tail_toPoint (hn : 0 ≤ n) (y : 𝕃.L (prodFreeQG G) (n + 1)) :
    𝕃.tail π hn (𝕃.map (toPoint G π) (n + 1) y) =
      QuotientAddGroup.mk (𝕃.coord (Int.le_add_one hn) y) := by
  erw [tail, AddMonoidHom.comp_apply, map_toPoint, map_pointIso_inv_hom, quotLift_proj]
  rfl

/-- The tail of the class of a sequence of complexes is the sequence of its coordinate classes. -/
theorem tail_cls (hn : 0 ≤ n) (P : SymPoincare (prodFreeQG G).inv (n + 1)) :
    𝕃.tail π hn (𝕃.cls _ (n + 1) (Lconc.cls (P.map (toPoint G π)))) =
      QuotientAddGroup.mk fun i ↦ Lconc.cls (P.map (evalQG G i)) := by
  rw [← Lconc.map_cls, 𝕃.cls_map, tail_toPoint]
  congr 1
  funext i
  rw [coord_cls, Lconc.map_cls]

/-- **Naturality** of the tail for index-wise functors (e.g. forgetting the group, tensoring
index-wise with forms), compatible with a functor `Ψ` on `V_G`. -/
theorem tail_natural {G' : ℕ → Type} [∀ i, Group (G' i)] [∀ i, Fintype (G' i)]
    {H' : Type*} [Group H'] {π' : ∀ i, G' i →* H'} {Φ : prodFreeQG G ⟶ prodFreeQG G'}
    (hΦ : IsIndexwise Φ) (Ψ : asymptoticInvCat π PUnit ⟶ asymptoticInvCat π' PUnit)
    (hΨ : toPoint G π ≫ Ψ = Φ ≫ toPoint G' π') (hn : 0 ≤ n)
    (x : 𝕃.L (asymptoticInvCat π PUnit) (n + 1)) :
    𝕃.tail π' hn (𝕃.map Ψ (n + 1) x) =
      Tail.map (fun i ↦ Lconc.map (hΦ.restrict {i})) (𝕃.tail π hn x) := by
  obtain ⟨y, rfl⟩ := 𝕃.toPoint_surjective π hn x
  rw [map_map, hΨ, ← map_map, tail_toPoint, tail_toPoint, Tail.map_mk]
  exact congrArg _ (funext (𝕃.coord_map hΦ _ y))

/-- **Forgetting the group** commutes with the tail (Prop. 3.2; S12b). -/
theorem tail_forget (hn : 0 ≤ n) (x : 𝕃.L (asymptoticInvCat π PUnit) (n + 1)) :
    𝕃.tail (scalarHom H) hn
        (𝕃.map (AsymptoticCategory.forgetInv : asymptoticInvCat π PUnit ⟶ _) (n + 1) x) =
      Tail.map (fun i ↦ Lconc.map (isIndexwise_forgetQG.restrict {i})) (𝕃.tail π hn x) :=
  𝕃.tail_natural π isIndexwise_forgetQG _ (toPoint_forget π) hn x

/-- **H-change**: the tail does not depend on `π`. -/
theorem tail_pointChange {H' : Type*} [Group H'] (π' : ∀ i, G i →* H') (hn : 0 ≤ n)
    (x : 𝕃.L (asymptoticInvCat π PUnit) (n + 1)) :
    𝕃.tail π' hn (𝕃.map (pointChange π π') (n + 1) x) = 𝕃.tail π hn x := by
  obtain ⟨y, rfl⟩ := 𝕃.toPoint_surjective π hn x
  rw [map_map, toPoint_pointChange, tail_toPoint, tail_toPoint]

end LowerLTheory

end

end HSFormal.LTheory

end

end _Consolidated_009

-- Source: HSFormal.LTheory.TailSignature
section _Consolidated_010

@[expose] public section

/-!
# The tail signature (L-theory module M10)

Manuscript §3, (3.3)–(3.5), and the signature step of Theorem 6.3.

* `PermRep.TensorData`: `ℚ[Q] ⊗ −` from `PermRep G S` to `PermRep G S'` along equivariant bases
  `Fin (r n) × S' ≃ Q × (Fin n × S)` (diagonal action); `TensorData.sign_map`:
  `Sign_G(ℚ[Q] ⊗ P) = Sign_G(P) · χ_Q`, from `H^m(ℚ[Q] ⊗ C) ≅ H^m(C) ⊗ ℚ[Q]` (`toTensor`), an
  equivariant isometry onto `b ⊗ (orthonormal form)`, and `ratEquivariantSignature_tprod`.
  `TensorData.free` is the tensor basis of `AsymptoticObject.tensorCoord`, `TensorData.flatten`
  the reindexing `ℚ^{n × S} = ℚ^{n |S|}` of `forgetCoord`.
* `PermRep.sigHom`: the integer signature on `Lconc`, the value of `signHom` at `1`
  (`signHom_apply_one`); `prime_dvd_sigHom` (Lemma 3.1) and
  `prime_dvd_sigHom_of_nu_pow_eq_zero` (Theorem 6.3 at one index).
* `FreeQG.factor`, `FreeQG.factorFS`: the `i`-th factor of `∏ⱼ Free(ℚ[Gⱼ])`, and
  `finSuppFreeQG G {i}`, as `PermRep.invCat (G i) (G i)` (strict functors).  `FreeQG.tensorQG`:
  `τ ⊗ −` index by index, `IsIndexwise`, lifting `AsymptoticCategory.tensorInv`
  (`toPoint_tensorInv`, a strict square).  Forgetting the group is `PermRep.forget` and
  `flatten` at each index (`restrict_forgetQG_factorFS`).
* `LowerLTheory.SignTail : L_4(V_G) →+ Tail (fun i ↦ G i → ℂ)` and
  `LowerLTheory.σtail : L_4(V_G) →+ Filter.Germ atTop ℤ` through `LowerLTheory.tail`;
  `SignTail_tensor`, `σtail_forget` (no factor `1 / |Gᵢ|`), `SignTail_one`, the relation (6.3)
  `eventually_nu_pow_coord_eq_zero`, and Theorem 6.3 at this level, `σtail_liftPred_dvd`
  (`σtail_liftPred_dvd_of_fixedData` for the groups of §7).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression Filter
open LinearMap (BilinForm)
open scoped Matrix Kronecker TensorProduct

noncomputable section

namespace InvFunctor

variable {V W : Type*} [Category V] [Preadditive V] [Category W] [Preadditive W]
  {J : StrictInvolution V} {J' : StrictInvolution W} (Φ : InvFunctor J J') {N : ℤ}

lemma dualComplex_mapC_d (C : ChainComplex V ℤ) (r r' : ℤ) :
    (dualComplex J' N (Φ.mapC C)).d r r' = Φ.F.map ((dualComplex J N C).d r r') := by
  simp [Φ.map_star]

lemma dualHom_mapH_f {C D : ChainComplex V ℤ} (f : C ⟶ D) (r : ℤ) :
    (dualHom J' N (Φ.mapH f)).f r = Φ.F.map ((dualHom J N f).f r) := by
  simp [Φ.map_star]

end InvFunctor

namespace PermRep

/-- `ℚ[Q] ⊗ −` from `PermRep G S` to `PermRep G S'`: ranks `r n` and `G`-equivariant
identifications `Fin (r n) × S' ≃ Q × (Fin n × S)` of the bases (diagonal action on the right). -/
structure TensorData (G S S' Q : Type) [Group G] [MulAction G S] [MulAction G S']
    [MulAction G Q] where
  r : ℕ → ℕ
  e : ∀ n, Fin (r n) × S' ≃ Q × (Fin n × S)
  e_smul : ∀ n (g : G) (k : Fin (r n)) (s : S'),
    e n (k, g • s) = (g • (e n (k, s)).1, (e n (k, s)).2.1, g • (e n (k, s)).2.2)

section PermChar

variable (G Q : Type) [Group G] [MulAction G Q] [Fintype Q]

/-- The permutation character `g ↦ tr(g | ℚ[Q])`. -/
def permChar (g : G) : ℂ :=
  (LinearMap.trace ℚ (MonoidAlgebra ℚ Q) (Representation.ofMulAction ℚ G Q g) : ℂ)

variable {G Q}

lemma permChar_eq_zero {g : G} (h : ∀ q : Q, g • q ≠ q) : permChar G Q g = 0 := by
  classical
  simp [permChar, trace_ofMulAction, h]

end PermChar

lemma permChar_unit : permChar Unit Unit = 1 := by
  funext g
  simp [permChar, trace_ofMulAction]

namespace TensorData

variable {G S S' Q : Type} [Group G] [MulAction G S] [MulAction G S'] [MulAction G Q]
  (D : TensorData G S S' Q)

lemma e_symm_smul (n : ℕ) (g : G) (a : Q × (Fin n × S)) :
    (D.e n).symm (g • a.1, a.2.1, g • a.2.2) =
      (((D.e n).symm a).1, g • ((D.e n).symm a).2) := by
  rw [Equiv.symm_apply_eq, D.e_smul, Prod.mk.eta, Equiv.apply_symm_apply]

variable [DecidableEq Q]

/-- The matrix `1_{ℚ[Q]} ⊗ f` in the bases `e`. -/
def mat {m n : ℕ} (f : Matrix (Fin n × S) (Fin m × S) ℚ) :
    Matrix (Fin (D.r n) × S') (Fin (D.r m) × S') ℚ :=
  ((1 : Matrix Q Q ℚ) ⊗ₖ f).submatrix (D.e n) (D.e m)

lemma mat_apply {m n : ℕ} (f : Matrix (Fin n × S) (Fin m × S) ℚ) (b' : Fin (D.r n) × S')
    (b : Fin (D.r m) × S') :
    D.mat f b' b = if (D.e n b').1 = (D.e m b).1 then f (D.e n b').2 (D.e m b).2 else 0 := by
  simp [mat, Matrix.one_apply]

lemma mat_transpose {m n : ℕ} (f : Matrix (Fin n × S) (Fin m × S) ℚ) :
    D.mat fᵀ = (D.mat f)ᵀ := by
  simp only [mat, Matrix.transpose_submatrix, ← Matrix.kroneckerMap_transpose,
    Matrix.transpose_one]

lemma mat_add {m n : ℕ} (f g : Matrix (Fin n × S) (Fin m × S) ℚ) :
    D.mat (f + g) = D.mat f + D.mat g := by
  ext
  simp only [Matrix.add_apply, mat_apply]
  split_ifs <;> simp

lemma mat_zero {m n : ℕ} : D.mat (0 : Matrix (Fin n × S) (Fin m × S) ℚ) = 0 := by
  ext
  simp [mat_apply]

variable [Fintype S] [Fintype S'] [Fintype Q]

lemma mat_mul {l m n : ℕ} (f : Matrix (Fin m × S) (Fin l × S) ℚ)
    (g : Matrix (Fin n × S) (Fin m × S) ℚ) : D.mat (g * f) = D.mat g * D.mat f := by
  simp only [mat, Matrix.submatrix_mul_equiv, ← Matrix.mul_kronecker_mul, one_mul]

variable [DecidableEq S] [DecidableEq S']

omit [Fintype S] [Fintype S'] [Fintype Q] in
lemma mat_one (n : ℕ) : D.mat (1 : Matrix (Fin n × S) (Fin n × S) ℚ) = 1 := by
  simp only [mat, Matrix.one_kronecker_one, Matrix.submatrix_one_equiv]

omit [Fintype S'] [Fintype Q] [DecidableEq S'] in
lemma mat_mem {X Y : PermRep G S} (f : X ⟶ Y) :
    D.mat f.1 ∈ homSubmodule (⟨D.r X.rank⟩ : PermRep G S') ⟨D.r Y.rank⟩ := by
  intro g i s j t
  rw [mat_apply, mat_apply, D.e_smul, D.e_smul]
  simp only [smul_left_cancel_iff]
  split_ifs
  exacts [f.2 g _ _ _ _, rfl]

/-- `ℚ[Q] ⊗ −`, a strictly duality-preserving functor. -/
@[reducible] def functor : invCat G S ⟶ invCat G S' where
  F :=
    { obj X := ⟨D.r X.rank⟩
      map f := ⟨D.mat f.1, D.mat_mem f⟩
      map_id X := hom_ext (D.mat_one X.rank)
      map_comp f g := hom_ext (D.mat_mul f.1 g.1) }
  additive := ⟨fun {_ _ f g} ↦ hom_ext (D.mat_add f.1 g.1)⟩
  map_star f := hom_ext (D.mat_transpose f.1)

@[simp] lemma functor_obj (X : PermRep G S) : (D.functor.F.obj X).rank = D.r X.rank := rfl

@[simp] lemma functor_map_val {X Y : PermRep G S} (f : X ⟶ Y) :
    (D.functor.F.map f).1 = D.mat f.1 := rfl

/-! ### The summands `e_q ⊗ X` -/

/-- `v ↦ e_q ⊗ v`. -/
def inj (X : PermRep G S) (q : Q) : X.Sp →ₗ[ℚ] (D.functor.F.obj X).Sp where
  toFun v b := if (D.e X.rank b).1 = q then v (D.e X.rank b).2 else 0
  map_add' v w := funext fun b ↦ by by_cases h : (D.e X.rank b).1 = q <;> simp [h]
  map_smul' c v := funext fun b ↦ by by_cases h : (D.e X.rank b).1 = q <;> simp [h]

/-- The component of `e_q`. -/
def proj (X : PermRep G S) (q : Q) : (D.functor.F.obj X).Sp →ₗ[ℚ] X.Sp :=
  LinearMap.funLeft ℚ ℚ fun a ↦ (D.e X.rank).symm (q, a)

lemma inj_apply (X : PermRep G S) (q : Q) (v : X.Sp) (b) :
    D.inj X q v b = if (D.e X.rank b).1 = q then v (D.e X.rank b).2 else 0 := rfl

lemma proj_apply (X : PermRep G S) (q : Q) (w : (D.functor.F.obj X).Sp) (a) :
    D.proj X q w a = w ((D.e X.rank).symm (q, a)) := rfl

lemma inj_symm_apply (X : PermRep G S) (q q' : Q) (v : X.Sp) (a) :
    D.inj X q v ((D.e X.rank).symm (q', a)) = if q' = q then v a else 0 := by
  rw [inj_apply, Equiv.apply_symm_apply]

lemma sum_e (X : PermRep G S) (φ : (D.functor.F.obj X).Idx → ℚ) :
    ∑ b, φ b = ∑ q, ∑ a, φ ((D.e X.rank).symm (q, a)) := by
  rw [← Fintype.sum_prod_type']
  exact Fintype.sum_equiv (D.e X.rank) _ _ fun b ↦ by simp

lemma toLin_map_inj {X Y : PermRep G S} (f : X ⟶ Y) (q : Q) (v : X.Sp) :
    toLin (D.functor.F.map f) (D.inj X q v) = D.inj Y q (toLin f v) := by
  funext b'
  simp only [toLin_apply, Matrix.mulVec, dotProduct]
  erw [sum_e]
  simp only [Equiv.apply_symm_apply, mat_apply]
  rw [Finset.sum_eq_single (D.e Y.rank b').1 (fun q' _ h ↦ Finset.sum_eq_zero fun a _ ↦ by
    rw [ite_eq_right (Ne.symm h), zero_mul]) (by simp)]
  rw [inj_apply]
  split_ifs with h₁ h₂
  · show _ = ∑ a, (f.1 : Matrix _ _ ℚ) (D.e Y.rank b').2 a * v a
    exact Finset.sum_congr rfl fun a _ ↦ by rw [inj_symm_apply, ite_eq_left h₂]
  · exact Finset.sum_eq_zero fun a _ ↦ by rw [inj_symm_apply, ite_eq_right h₂, mul_zero]
  · exact absurd rfl h₁
  · exact absurd rfl h₁

lemma proj_toLin_map {X Y : PermRep G S} (f : X ⟶ Y) (q : Q) (w : (D.functor.F.obj X).Sp) :
    D.proj Y q (toLin (D.functor.F.map f) w) = toLin f (D.proj X q w) := by
  funext a'
  rw [proj_apply]
  simp only [toLin_apply, Matrix.mulVec, dotProduct]
  erw [sum_e]
  simp only [Equiv.apply_symm_apply, mat_apply]
  rw [Finset.sum_eq_single q (fun q' _ h ↦ Finset.sum_eq_zero fun a _ ↦ by
    rw [ite_eq_right (Ne.symm h), zero_mul]) (by simp)]
  simp
  rfl

lemma proj_inj (X : PermRep G S) (q q' : Q) (v : X.Sp) :
    D.proj X q (D.inj X q' v) = if q = q' then v else 0 := by
  funext a
  rw [proj_apply, inj_symm_apply]
  split_ifs <;> rfl

lemma dotProduct_eq_sum (X : PermRep G S) (w w' : (D.functor.F.obj X).Sp) :
    w ⬝ᵥ w' = ∑ q, D.proj X q w ⬝ᵥ D.proj X q w' := by
  simp only [dotProduct]
  exact sum_e D X _

lemma proj_act (X : PermRep G S) (g : G) (q : Q) (w : (D.functor.F.obj X).Sp) :
    D.proj X (g • q) ((D.functor.F.obj X).act g w) = X.act g (D.proj X q w) := by
  funext ⟨j, s⟩
  rw [proj_apply, act_apply, act_apply, proj_apply]
  congr 1
  have := D.e_symm_smul X.rank g⁻¹ (g • q, j, s)
  simp only [inv_smul_smul] at this
  rw [this]

/-! ### `H^m(ℚ[Q] ⊗ C) = ℚ[Q] ⊗ H^m(C)` -/

variable {N : ℤ} (m : ℤ)

lemma toLin_dual_d_inj (C : ChainComplex (PermRep G S) ℤ) (r r' : ℤ) (q : Q)
    (v : ((dualComplex (inv G S) N C).X r).Sp) :
    toLin ((dualComplex (inv G S') N (D.functor.mapC C)).d r r')
      (D.inj ((dualComplex (inv G S) N C).X r) q v) =
      D.inj ((dualComplex (inv G S) N C).X r') q
        (toLin ((dualComplex (inv G S) N C).d r r') v) := by
  erw [InvFunctor.dualComplex_mapC_d]
  exact D.toLin_map_inj _ q v

lemma proj_toLin_dual_d (C : ChainComplex (PermRep G S) ℤ) (r r' : ℤ) (q : Q)
    (w : ((dualComplex (inv G S') N (D.functor.mapC C)).X r).Sp) :
    D.proj ((dualComplex (inv G S) N C).X r') q
      (toLin ((dualComplex (inv G S') N (D.functor.mapC C)).d r r') w) =
      toLin ((dualComplex (inv G S) N C).d r r')
        (D.proj ((dualComplex (inv G S) N C).X r) q w) := by
  erw [InvFunctor.dualComplex_mapC_d]
  exact D.proj_toLin_map _ q w

lemma toLin_dualHom_inj {C : ChainComplex (PermRep G S) ℤ} (p : C ⟶ C) (r : ℤ) (q : Q)
    (v : ((dualComplex (inv G S) N C).X r).Sp) :
    toLin ((dualHom (inv G S') N (D.functor.mapH p)).f r)
      (D.inj ((dualComplex (inv G S) N C).X r) q v) =
      D.inj ((dualComplex (inv G S) N C).X r) q (toLin ((dualHom (inv G S) N p).f r) v) := by
  erw [InvFunctor.dualHom_mapH_f]
  exact D.toLin_map_inj _ q v

lemma proj_toLin_dualHom {C : ChainComplex (PermRep G S) ℤ} (p : C ⟶ C) (r : ℤ) (q : Q)
    (w : ((dualComplex (inv G S') N (D.functor.mapC C)).X r).Sp) :
    D.proj ((dualComplex (inv G S) N C).X r) q
      (toLin ((dualHom (inv G S') N (D.functor.mapH p)).f r) w) =
      toLin ((dualHom (inv G S) N p).f r) (D.proj ((dualComplex (inv G S) N C).X r) q w) := by
  erw [InvFunctor.dualHom_mapH_f]
  exact D.proj_toLin_map _ q w

variable {C : ChainComplex (PermRep G S) ℤ} (p : C ⟶ C)

lemma inj_mem_cycles (q : Q) {v : ((dualComplex (inv G S) N C).X m).Sp}
    (hv : v ∈ cycles (dualComplex (inv G S) N C) m) :
    D.inj ((dualComplex (inv G S) N C).X m) q v ∈
      cycles (dualComplex (inv G S') N (D.functor.mapC C)) m := by
  rw [cycles, LinearMap.mem_ker] at hv ⊢
  exact (D.toLin_dual_d_inj _ m (m - 1) q v).trans (by rw [hv, map_zero])

lemma proj_mem_cycles (q : Q) {w : ((dualComplex (inv G S') N (D.functor.mapC C)).X m).Sp}
    (hw : w ∈ cycles (dualComplex (inv G S') N (D.functor.mapC C)) m) :
    D.proj ((dualComplex (inv G S) N C).X m) q w ∈ cycles (dualComplex (inv G S) N C) m := by
  rw [cycles, LinearMap.mem_ker] at hw ⊢
  exact (D.proj_toLin_dual_d _ m (m - 1) q w).symm.trans (by rw [hw, map_zero])

lemma inj_mem_karBoundaries (q : Q) {v : ((dualComplex (inv G S) N C).X m).Sp}
    (hv : v ∈ karBoundaries (dualComplex (inv G S) N C) (dualHom (inv G S) N p) m) :
    D.inj ((dualComplex (inv G S) N C).X m) q v ∈
      karBoundaries (dualComplex (inv G S') N (D.functor.mapC C))
        (dualHom (inv G S') N (D.functor.mapH p)) m := by
  obtain ⟨_, ⟨w, rfl⟩, z, hz, rfl⟩ := Submodule.mem_sup.mp hv
  rw [map_add]
  refine Submodule.add_mem_sup ⟨_, D.toLin_dual_d_inj _ (m + 1) m q w⟩ ?_
  rw [LinearMap.mem_ker] at hz ⊢
  exact (D.toLin_dualHom_inj p m q z).trans (by rw [hz, map_zero])

lemma proj_mem_karBoundaries (q : Q)
    {w : ((dualComplex (inv G S') N (D.functor.mapC C)).X m).Sp}
    (hw : w ∈ karBoundaries (dualComplex (inv G S') N (D.functor.mapC C))
      (dualHom (inv G S') N (D.functor.mapH p)) m) :
    D.proj ((dualComplex (inv G S) N C).X m) q w ∈
      karBoundaries (dualComplex (inv G S) N C) (dualHom (inv G S) N p) m := by
  obtain ⟨_, ⟨x, rfl⟩, z, hz, rfl⟩ := Submodule.mem_sup.mp hw
  rw [map_add]
  refine Submodule.add_mem_sup ⟨_, (D.proj_toLin_dual_d _ (m + 1) m q x).symm⟩ ?_
  rw [LinearMap.mem_ker] at hz ⊢
  exact (D.proj_toLin_dualHom p m q z).symm.trans (by rw [hz, map_zero])

variable (P : SymPoincare (inv G S) N)

/-- `x ↦ e_q ⊗ x` on `H^m(C, p)`. -/
def middleInj (q : Q) : P.middle m →ₗ[ℚ] (P.map D.functor).middle m :=
  Submodule.mapQ _ _ ((D.inj _ q).restrict fun _ ↦ D.inj_mem_cycles m q)
    fun _ hv ↦ D.inj_mem_karBoundaries m P.p q hv

/-- The component of `e_q` on `H^m(ℚ[Q] ⊗ C, p)`. -/
def middleProj (q : Q) : (P.map D.functor).middle m →ₗ[ℚ] P.middle m :=
  Submodule.mapQ _ _ ((D.proj _ q).restrict fun _ ↦ D.proj_mem_cycles m q)
    fun _ hw ↦ D.proj_mem_karBoundaries m P.p q hw

lemma toLin_eqToHom_mapC (C : ChainComplex (PermRep G S) ℤ) {a b : ℤ} (h : a = b)
    (w : ((dualComplex (inv G S') N (D.functor.mapC C)).X a).Sp) :
    toLin (eqToHom (congrArg (dualComplex (inv G S') N (D.functor.mapC C)).X h)) w =
      toLin (D.functor.F.map (eqToHom (congrArg (dualComplex (inv G S) N C).X h))) w := by
  subst h
  simp only [eqToHom_refl]
  exact congrArg (fun f ↦ toLin f w) (D.functor.F.map_id _).symm

lemma pairing_map (hm : m = N - m) (x y : ((P.map D.functor).C.X (N - m)).Sp) :
    pairing m hm (P.map D.functor).φ x y =
      ∑ q, pairing m hm P.φ (D.proj (P.C.X (N - m)) q x) (D.proj (P.C.X (N - m)) q y) := by
  erw [pairing_apply, D.dotProduct_eq_sum]
  refine Finset.sum_congr rfl fun q _ ↦ ?_
  rw [pairing_apply]
  congr 1
  exact (congrArg (fun z ↦ D.proj _ q (toLin (D.functor.F.map (P.φ.f (N - m))) z))
    (D.toLin_eqToHom_mapC P.C hm y)).trans
      ((D.proj_toLin_map _ q _).trans (congrArg _ (D.proj_toLin_map _ q y)))

lemma middleForm_map (hm : m = N - m) (u v : (P.map D.functor).middle m) :
    (P.map D.functor).middleForm m hm u v =
      ∑ q, P.middleForm m hm (D.middleProj m P q u) (D.middleProj m P q v) := by
  obtain ⟨x, rfl⟩ := Submodule.Quotient.mk_surjective _ u
  obtain ⟨y, rfl⟩ := Submodule.Quotient.mk_surjective _ v
  exact D.pairing_map m P hm x.1 y.1

lemma middleProj_middleInj (q q' : Q) (u : P.middle m) :
    D.middleProj m P q (D.middleInj m P q' u) = if q = q' then u else 0 := by
  obtain ⟨x, rfl⟩ := Submodule.Quotient.mk_surjective _ u
  split_ifs with h
  · subst h
    exact congrArg Submodule.Quotient.mk (Subtype.ext ((D.proj_inj _ q q x.1).trans (ite_eq_left rfl)))
  · exact (congrArg Submodule.Quotient.mk (Subtype.ext ((D.proj_inj _ q q' x.1).trans
      (ite_eq_right h)))).trans (Submodule.Quotient.mk_zero _)

lemma middleProj_middleRep (g : G) (q : Q) (u : (P.map D.functor).middle m) :
    D.middleProj m P (g • q) ((P.map D.functor).middleRep m g u) =
      P.middleRep m g (D.middleProj m P q u) := by
  obtain ⟨x, rfl⟩ := Submodule.Quotient.mk_surjective _ u
  exact congrArg Submodule.Quotient.mk (Subtype.ext (D.proj_act _ g q x.1))

/-- `H^m(ℚ[Q] ⊗ C, p) → H^m(C, p) ⊗ ℚ[Q]`, `x ↦ ∑_q x_q ⊗ e_q`. -/
def toTensor : (P.map D.functor).middle m →ₗ[ℚ] P.middle m ⊗[ℚ] MonoidAlgebra ℚ Q :=
  ∑ q, (TensorProduct.mk ℚ _ _).flip (MonoidAlgebra.single q 1) ∘ₗ D.middleProj m P q

lemma toTensor_apply (u : (P.map D.functor).middle m) :
    D.toTensor m P u = ∑ q, D.middleProj m P q u ⊗ₜ MonoidAlgebra.single q 1 := by
  simp [toTensor]

lemma toTensor_middleInj (q : Q) (u : P.middle m) :
    D.toTensor m P (D.middleInj m P q u) = u ⊗ₜ MonoidAlgebra.single q 1 := by
  rw [toTensor_apply, Finset.sum_eq_single q (fun q' _ h ↦ by
    rw [middleProj_middleInj, ite_eq_right h, TensorProduct.zero_tmul]) (by simp),
    middleProj_middleInj, ite_eq_left rfl]

lemma toTensor_isometry (hm : m = N - m) (u v : (P.map D.functor).middle m) :
    (P.middleForm m hm).tmul (permForm ℚ Q) (D.toTensor m P u) (D.toTensor m P v) =
      (P.map D.functor).middleForm m hm u v := by
  rw [middleForm_map, toTensor_apply, toTensor_apply]
  simp only [map_sum, LinearMap.sum_apply]
  refine Finset.sum_congr rfl fun q _ ↦ ?_
  rw [Finset.sum_eq_single q (fun q' _ h ↦ by
    simp [MonoidAlgebra.coeff_single, Finsupp.single_apply, h]) (by simp)]
  simp [MonoidAlgebra.coeff_single, Finsupp.single_apply]

lemma toTensor_middleRep (g : G) (u : (P.map D.functor).middle m) :
    D.toTensor m P ((P.map D.functor).middleRep m g u) =
      ((P.middleRep m).tprod (Representation.ofMulAction ℚ G Q)) g (D.toTensor m P u) := by
  rw [toTensor_apply, toTensor_apply, map_sum, ← Equiv.sum_comp (MulAction.toPerm g)]
  refine Finset.sum_congr rfl fun q _ ↦ ?_
  rw [MulAction.toPerm_apply, middleProj_middleRep, Representation.tprod_apply,
    TensorProduct.map_tmul, Representation.ofMulAction_single]

lemma toTensor_bijective (hm : m = N - m) : Function.Bijective (D.toTensor m P) := by
  refine ⟨injective_of_isometry ((P.map D.functor).middleForm_nondegenerate m hm).1
    (D.toTensor_isometry m P hm), LinearMap.range_eq_top.mp (eq_top_iff.mpr
      ((TensorProduct.span_tmul_eq_top ℚ _ _).symm.le.trans (Submodule.span_le.mpr ?_)))⟩
  rintro _ ⟨u, w, rfl⟩
  induction w using MonoidAlgebra.induction_linear with
  | zero => simp
  | add w w' hw hw' => rw [TensorProduct.tmul_add]; exact add_mem hw hw'
  | single q a =>
    refine ⟨a • D.middleInj m P q u, ?_⟩
    rw [map_smul, toTensor_middleInj, ← TensorProduct.tmul_smul, MonoidAlgebra.smul_single',
      mul_one]

/-- **Tensoring with a permutation module multiplies `Sign_G` by its character**
(manuscript (6.3), "taking equivariant signatures"). -/
theorem sign_map [Finite G] (hm : m = N - m) (he : Even m) (g : G) :
    (P.map D.functor).sign m hm g =
      P.sign m hm g * (LinearMap.trace ℚ (MonoidAlgebra ℚ Q) (Representation.ofMulAction ℚ G Q g) :
        ℂ) := by
  have hb := P.isInvariantForm_middleForm m hm he
  rw [SymPoincare.sign, SymPoincare.sign, ← ratEquivariantSignature_tprod hb permForm_isSymm
    permForm_pos g, ← ratEquivariantSignature_congr
      ((P.map D.functor).isInvariantForm_middleForm m hm he)
      (LinearEquiv.ofBijective _ (D.toTensor_bijective m P hm)) (D.toTensor_middleRep m P)
      (D.toTensor_isometry m P hm)]

variable [Finite G]

/-- `Sign_G(ℚ[Q] ⊗ x) = χ_Q · Sign_G(x)` on `L_N`. -/
theorem signHom_map (hm : m = N - m) (he : Even m) (x : Lconc (invCat G S) N) :
    signHom m hm he (Lconc.map D.functor x) = permChar G Q * signHom m hm he x := by
  obtain ⟨P, rfl⟩ := Lconc.cls_surjective x
  rw [Lconc.map_cls, signHom_cls, signHom_cls]
  funext g
  rw [Pi.mul_apply, mul_comm]
  exact D.sign_map m P hm he g

end TensorData

/-- The data of `ℚ[Q] ⊗ −` on `Free(ℚ[G])`, `G` acting diagonally: the orbit `(k, q)` of
`ℚ[Q] ⊗ ℚ[G]^n` is `Fin (n |Q|)` (`tensorIdx`) and `g • (e_q ⊗ m_k) = e_{g q} ⊗ m_{(k, g)}`, as for
`AsymptoticObject.tensorCoord`. -/
def TensorData.free (G Q : Type) [Group G] [MulAction G Q] [Fintype Q] :
    TensorData G G G Q where
  r n := n * Fintype.card Q
  e n :=
    { toFun b := (b.2 • ((tensorIdx Q n).symm b.1).2, ((tensorIdx Q n).symm b.1).1, b.2)
      invFun a := (tensorIdx Q n (a.2.1, a.2.2⁻¹ • a.1), a.2.2)
      left_inv b := by simp
      right_inv a := by simp }
  e_smul n g k s := by simp [mul_smul]

/-- The reindexing `ℚ^{n} ⊗ ℚ^S = ℚ^{n |S|}` behind forgetting the group (`forgetCoord`). -/
def TensorData.flatten (S : Type) [Fintype S] : TensorData Unit S Unit Unit where
  r n := n * Fintype.card S
  e n := (Equiv.prodPUnit _).trans ((tensorIdx S n).symm.trans (Equiv.punitProd _).symm)
  e_smul _ _ _ _ := rfl

variable {G S : Type} [Group G] [MulAction G S] [Fintype S] [DecidableEq S] {N : ℤ}

/-- `ℚ^S` with trivial action, reindexed as `ℚ^{|S|}`, has the same `Sign`. -/
theorem signHom_map_flatten (m : ℤ) (hm : m = N - m) (he : Even m)
    (x : Lconc (invCat Unit S) N) :
    signHom m hm he (Lconc.map (TensorData.flatten S).functor x) = signHom m hm he x := by
  rw [TensorData.signHom_map _ m hm he, permChar_unit, one_mul]

variable [Finite G]

/-- The ordinary signature `σ(H^m(C, p))` on `L_N`, `N = 2m`, `m` even. -/
def sigHom (m : ℤ) (hm : m = N - m) (he : Even m) : Lconc (invCat G S) N →+ ℤ :=
  Lconc.lift (fun P ↦ ratSignature (P.middleForm m hm))
    (fun P Q b ↦ Int.cast_injective (α := ℂ) <| by
      push_cast
      erw [← P.sign_one m hm he, ← Q.sign_one m hm he, ← SymPoincare.sign_one _ m hm he,
        P.sign_sum Q m hm _ he]
      rfl)
    fun P hP ↦ Int.cast_injective (α := ℂ) <| by
      rw [Int.cast_zero, ← P.sign_one m hm he, SymPoincare.sign_eq_zero_of_nullCobordant m hm hP he]
      rfl

@[simp]
lemma sigHom_cls (m : ℤ) (hm : m = N - m) (he : Even m) (P : SymPoincare (invCat G S).inv N) :
    sigHom m hm he (Lconc.cls P) = ratSignature (P.middleForm m hm) :=
  Lconc.lift_cls _ _ _ P

lemma signHom_apply_one (m : ℤ) (hm : m = N - m) (he : Even m) (x : Lconc (invCat G S) N) :
    signHom m hm he x 1 = sigHom m hm he x := by
  obtain ⟨P, rfl⟩ := Lconc.cls_surjective x
  rw [signHom_cls_one, sigHom_cls]

lemma sigHom_map_forget (m : ℤ) (hm : m = N - m) (he : Even m) (x : Lconc (invCat G S) N) :
    sigHom m hm he (Lconc.map (forget G S) x) = sigHom m hm he x := by
  apply Int.cast_injective (α := ℂ)
  rw [← signHom_apply_one, ← signHom_apply_one, signHom_map_forget_one]

/-- **Lemma 3.1 on `L_N`**: for `|G| = p ^ (k + 1)`, `Sign_G(x)(g) = 0` implies `p ∣ σ(x)`. -/
theorem prime_dvd_sigHom [Fintype G] {m : ℤ} {hm : m = N - m} {he : Even m} {p k : ℕ}
    (hp : p.Prime) (hG : Fintype.card G = p ^ (k + 1)) {g : G} {x : Lconc (invCat G S) N}
    (hx : signHom m hm he x g = 0) : (p : ℤ) ∣ sigHom m hm he x := by
  obtain ⟨P, rfl⟩ := Lconc.cls_surjective x
  rw [signHom_cls] at hx
  rw [sigHom_cls]
  have hb := P.isInvariantForm_middleForm m hm he
  exact prime_dvd_ratSignature hb.isSymm hb.nondegenerate hb.map_map hp hG hx

/-- **Theorem 6.3 at one index**: if `(p - T) ^ s` kills `x` and `T` multiplies `Sign_G` by a
character vanishing at `g`, then `p ∣ σ(x)`. -/
theorem prime_dvd_sigHom_of_nu_pow_eq_zero [Fintype G] {m : ℤ} {hm : m = N - m} {he : Even m}
    {p k s : ℕ} (hp : p.Prime) (hG : Fintype.card G = p ^ (k + 1)) {g : G} {A : Type*}
    [AddCommGroup A] (f : A →+ Lconc (invCat G S) N) (T : AddMonoid.End A) (χ : G → ℂ)
    (hχ : χ g = 0) (hT : ∀ y, signHom m hm he (f (T y)) = χ * signHom m hm he (f y)) {x : A}
    (hx : (((p : AddMonoid.End A) - T) ^ s) x = 0) : (p : ℤ) ∣ sigHom m hm he (f x) := by
  have h := map_nu_pow ((signHom m hm he).comp f) T χ hT p s x
  rw [hx, map_zero] at h
  refine prime_dvd_sigHom hp hG (g := g)
    (character_vanishes_of_prime_power_annihilation p s hp (signHom m hm he (f x) g) ?_)
  simpa [hχ] using (congrFun h g).symm

end PermRep

/-! ### `∏ᵢ Free(ℚ[Gᵢ])`: factors, `τ ⊗ −` and forgetting the group -/

/-- `f ((p - T_A)^s a) = (p - T_B)^s (f a)` for `f T_A = T_B f`. -/
lemma map_nu_pow_comm {A B : Type*} [AddCommGroup A] [AddCommGroup B] (f : A →+ B)
    (TA : AddMonoid.End A) (TB : AddMonoid.End B) (h : ∀ a, f (TA a) = TB (f a)) (p s : ℕ)
    (a : A) :
    f ((((p : AddMonoid.End A) - TA) ^ s) a) = (((p : AddMonoid.End B) - TB) ^ s) (f a) := by
  induction s with
  | zero => rfl
  | succ s ih =>
    rw [pow_succ', pow_succ']
    change f (((p : AddMonoid.End A) - TA) ((((p : AddMonoid.End A) - TA) ^ s) a)) =
      ((p : AddMonoid.End B) - TB) ((((p : AddMonoid.End B) - TB) ^ s) (f a))
    erw [AddMonoidHom.sub_apply, AddMonoidHom.sub_apply, AddMonoid.End.natCast_apply,
      AddMonoid.End.natCast_apply, map_sub, map_nsmul, h, ih]
    rfl

lemma one_eq_one {n : Type*} [Fintype n] {d₁ d₂ : DecidableEq n} :
    @OfNat.ofNat (Matrix n n ℚ) 1 (@One.toOfNat1 _ (@Matrix.one n ℚ d₁ _ _)) =
      @OfNat.ofNat (Matrix n n ℚ) 1 (@One.toOfNat1 _ (@Matrix.one n ℚ d₂ _ _)) := by
  cases Subsingleton.elim d₁ d₂
  rfl

namespace FreeQG

open AsymptoticObject PermRep
open scoped Classical

variable {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)] [∀ i, DecidableEq (G i)]

variable (G) in
/-- **The `i`-th factor** of `∏ⱼ Free(ℚ[Gⱼ])` is `Free(ℚ[Gᵢ]) = PermRep (G i) (G i)` (the
control condition is vacuous over a point). -/
@[implicit_reducible] def factor (i : ℕ) : prodFreeQG G ⟶ PermRep.invCat (G i) (G i) where
  F :=
    { obj M := ⟨M.rank i⟩
      map f := ⟨f.1 i, fun g a s b t ↦ AsymptoticObject.equivariant f i g (a, s) (b, t)⟩
      map_id _ := PermRep.hom_ext one_eq_one
      map_comp _ _ := PermRep.hom_ext rfl }
  additive := ⟨PermRep.hom_ext rfl⟩
  map_star _ := PermRep.hom_ext rfl

variable (G) in
/-- `L^p_*(ℚ[Gᵢ])`: `finSuppFreeQG G {i}` as `Free(ℚ[Gᵢ])`, so that `sign₄Hom` applies. -/
abbrev factorFS (i : ℕ) : finSuppFreeQG G {i} ⟶ PermRep.invCat (G i) (G i) :=
  (prodFreeQG G).subIncl _ ≫ factor G i

variable (G) (Q : Type) [Fintype Q] [∀ i, MulAction (G i) Q]

/-- `τ ⊗ −` on `∏ᵢ Free(ℚ[Gᵢ])` for `τᵢ = ℚ[Q]` (manuscript (6.1)): index-wise
`TensorData.free`, on objects `AsymptoticObject.tensorObj`. -/
def tensorQG : prodFreeQG G ⟶ prodFreeQG G where
  F :=
    { obj M := M.tensorObj Q
      map {M N} f := ⟨fun i ↦ (TensorData.free (G i) Q).mat (f.1 i),
        (⟨fun i g b' b ↦ (TensorData.free (G i) Q).mat_mem ((factor G i).F.map f) g b'.1 b'.2
            b.1 b.2, tendsto_zero_of_forall_eq_zero fun _ ↦ prop_punit _ _ _⟩ :
          IsControlled (M.tensorObj Q) (N.tensorObj Q) _)⟩
      map_id _ := AsymptoticObject.hom_ext fun i ↦ (congrArg (TensorData.free (G i) Q).mat
        one_eq_one).trans (((TensorData.free (G i) Q).mat_one _).trans one_eq_one)
      map_comp _ _ := AsymptoticObject.hom_ext fun i ↦ (TensorData.free (G i) Q).mat_mul _ _ }
  additive := ⟨fun {_ _ f g} ↦ AsymptoticObject.hom_ext fun i ↦
    (TensorData.free (G i) Q).mat_add (f.1 i) (g.1 i)⟩
  map_star f := AsymptoticObject.hom_ext fun i ↦ (TensorData.free (G i) Q).mat_transpose (f.1 i)

lemma isIndexwise_tensorQG : IsIndexwise (tensorQG G Q) := fun M s ↦
  AsymptoticObject.hom_ext fun j ↦ by
    change (TensorData.free (G j) Q).mat ((idem M s).1 j) = (idem (M.tensorObj Q) s).1 j
    erw [idem_val, idem_val]
    split_ifs
    exacts [(congrArg (TensorData.free (G j) Q).mat one_eq_one).trans
      (((TensorData.free (G j) Q).mat_one _).trans one_eq_one), (TensorData.free (G j) Q).mat_zero]

lemma restrict_tensorQG_factorFS (i : ℕ) :
    (isIndexwise_tensorQG G Q).restrict {i} ≫ factorFS G i =
      factorFS G i ≫ (TensorData.free (G i) Q).functor :=
  rfl

/-- The functor `τ ⊗ −` of `TensorTriviality` on `V_G = 𝒜_G(pt)` lifts to `tensorQG`, `Gᵢ`
acting on `Q` through `ρ ∘ πᵢ` (strict square). -/
theorem toPoint_tensorInv {H : Type*} [Group H] (π : ∀ i, G i →* H) {Q : Type} [Fintype Q]
    (ρ : H →* Equiv.Perm Q) :
    letI : ∀ i, MulAction (G i) Q := fun i ↦ MulAction.compHom Q (ρ.comp (π i))
    toPoint G π ≫ (AsymptoticCategory.tensorInv ρ : asymptoticInvCat π PUnit ⟶ _) =
      tensorQG G Q ≫ toPoint G π :=
  rfl

variable {G}

/-- Forgetting the group at index `i` is `PermRep.forget` followed by `ℚ^{n × Gᵢ} = ℚ^{n |Gᵢ|}`. -/
lemma restrict_forgetQG_factorFS (i : ℕ) :
    isIndexwise_forgetQG.restrict {i} ≫ factorFS (fun _ ↦ Unit) i =
      factorFS G i ≫ PermRep.forget (G i) (G i) ≫ (TensorData.flatten (G i)).functor := by
  refine InvCat.hom_ext (CategoryTheory.Functor.ext (fun _ ↦ rfl) fun M N f ↦ ?_)
  erw [eqToHom_refl, eqToHom_refl, Category.id_comp, Category.comp_id]
  refine PermRep.hom_ext (Matrix.ext fun b' b ↦ ?_)
  change ((f.hom.1 i).submatrix (forgetCoord N.obj i) (forgetCoord M.obj i)) b' b =
    (TensorData.flatten (G i)).mat (f.hom.1 i) b' b
  simp [TensorData.mat, TensorData.flatten, forgetCoord]
  erw [Matrix.submatrix_apply, Matrix.submatrix_apply]
  simp [Matrix.kroneckerMap_apply]
  rfl

/-! ### Signatures of the factors -/

variable (G) in
/-- `Sign_{Gᵢ}` on `L^p_4(ℚ[Gᵢ]) = Lconc (finSuppFreeQG G {i}) 4`. -/
def signAt (i : ℕ) : Lconc (finSuppFreeQG G {i}) 4 →+ (G i → ℂ) :=
  sign₄Hom.comp (Lconc.map (factorFS G i))

variable (G) in
/-- The ordinary signature on `L^p_4(ℚ[Gᵢ])`. -/
def sigAt (i : ℕ) : Lconc (finSuppFreeQG G {i}) 4 →+ ℤ :=
  (sigHom 2 (by norm_num) even_two).comp (Lconc.map (factorFS G i))

lemma signAt_apply_one (i : ℕ) (w : Lconc (finSuppFreeQG G {i}) 4) :
    signAt G i w 1 = sigAt G i w :=
  signHom_apply_one _ _ even_two _

variable (G) in
/-- **`SignTail` on `∏ᵢ L^p_4(ℚ[Gᵢ])`**, index by index; it descends to the tails as
`Tail.map (signAt G)`. -/
def signSeq : (∀ i, Lconc (finSuppFreeQG G {i}) 4) →+ ∀ i, G i → ℂ :=
  AddMonoidHom.pi fun i ↦ (signAt G i).comp (Pi.evalAddMonoidHom _ i)

lemma map_signAt_mk (w : ∀ i, Lconc (finSuppFreeQG G {i}) 4) :
    Tail.map (signAt G) (QuotientAddGroup.mk w) = QuotientAddGroup.mk (signSeq G w) :=
  rfl

/-- `Sign(τ ⊗ x) = χ_τ · Sign(x)` at each index. -/
lemma signAt_restrict_tensorQG (i : ℕ) (w : Lconc (finSuppFreeQG G {i}) 4) :
    signAt G i (Lconc.map ((isIndexwise_tensorQG G Q).restrict {i}) w) =
      permChar (G i) Q * signAt G i w := by
  rw [signAt, AddMonoidHom.comp_apply, AddMonoidHom.comp_apply, ← AddMonoidHom.comp_apply
    (Lconc.map _), ← Lconc.map_comp, restrict_tensorQG_factorFS, Lconc.map_comp,
    AddMonoidHom.comp_apply]
  exact TensorData.signHom_map _ 2 _ even_two _

variable (G) in
/-- `τᵢ ⊗ −` on `L^p_4(ℚ[Gᵢ])`. -/
def tensorAt (i : ℕ) : AddMonoid.End (Lconc (finSuppFreeQG G {i}) 4) :=
  Lconc.map ((isIndexwise_tensorQG G Q).restrict {i})

/-- `σ` does not see forgetting the group (no factor `1 / |Gᵢ|`). -/
lemma sigAt_restrict_forgetQG (i : ℕ) (w : Lconc (finSuppFreeQG G {i}) 4) :
    sigAt (fun _ ↦ Unit) i (Lconc.map (isIndexwise_forgetQG.restrict {i}) w) = sigAt G i w := by
  rw [sigAt, sigAt, AddMonoidHom.comp_apply, AddMonoidHom.comp_apply, ← AddMonoidHom.comp_apply
    (Lconc.map _), ← Lconc.map_comp, restrict_forgetQG_factorFS, Lconc.map_comp,
    Lconc.map_comp, AddMonoidHom.comp_apply, AddMonoidHom.comp_apply,
    ← sigHom_map_forget 2 _ even_two (Lconc.map (factorFS G i) w)]
  apply Int.cast_injective (α := ℂ)
  rw [← signHom_apply_one, ← signHom_apply_one, signHom_map_flatten]

end FreeQG

namespace Tail

/-- `∏ ℤ / ⊕ ℤ = Filter.Germ atTop ℤ`, the tail group of (3.5). -/
def germEquiv : Tail (fun _ : ℕ ↦ ℤ) ≃+ Germ (atTop : Filter ℕ) ℤ :=
  (QuotientAddGroup.quotientAddEquivOfEq (AddSubgroup.ext fun _ ↦ Germ.coe_eq.symm)).trans
    (QuotientAddGroup.quotientKerEquivOfSurjective (Germ.coeAddHom atTop)
      fun g ↦ Germ.inductionOn g fun f ↦ ⟨f, rfl⟩)

@[simp]
lemma germEquiv_mk (x : ℕ → ℤ) : germEquiv (QuotientAddGroup.mk x) = (x : Germ atTop ℤ) :=
  rfl

end Tail

namespace LowerLTheory

open FreeQG PermRep

variable (𝕃 : LowerLTheory) {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  [∀ i, DecidableEq (G i)] {H : Type*} [Group H] (π : ∀ i, G i →* H)

omit [∀ i, DecidableEq (G i)] in
/-- Every class of `L_4(V_G)` lifts to `L_4(∏ᵢ Free(ℚ[Gᵢ]))`. -/
lemma toPoint_surjective₄ : Function.Surjective (𝕃.map (toPoint G π) 4) :=
  𝕃.toPoint_surjective π (n := 3) (by norm_num)

/-- **`SignTail`** (Prop. 3.2, (3.5)): `L_4(V_G) → ∏ᵢ ℂ^{Gᵢ} / ⊕ᵢ ℂ^{Gᵢ}`, the equivariant
signatures of the forms extracted at the indices. -/
def SignTail : 𝕃.L (asymptoticInvCat π PUnit) 4 →+ Tail fun i ↦ G i → ℂ :=
  (Tail.map (signAt G)).comp (𝕃.tail π (n := 3) (by norm_num))

/-- **`σ_tail`** (3.5): `L_4(V_G) → ℤ^ℕ / ℤ^(ℕ) = Filter.Germ atTop ℤ`. -/
def σtail : 𝕃.L (asymptoticInvCat π PUnit) 4 →+ Germ (atTop : Filter ℕ) ℤ :=
  Tail.germEquiv.toAddMonoidHom.comp
    ((Tail.map (sigAt G)).comp (𝕃.tail π (n := 3) (by norm_num)))

lemma SignTail_toPoint (y : 𝕃.L (prodFreeQG G) 4) :
    𝕃.SignTail π (𝕃.map (toPoint G π) 4 y) =
      QuotientAddGroup.mk fun i ↦ signAt G i (𝕃.coord (by norm_num) y i) :=
  congrArg (Tail.map (signAt G)) (𝕃.tail_toPoint π (n := 3) (by norm_num) y)

lemma σtail_toPoint (y : 𝕃.L (prodFreeQG G) 4) :
    𝕃.σtail π (𝕃.map (toPoint G π) 4 y) =
      ((fun i ↦ sigAt G i (𝕃.coord (by norm_num) y i) : ℕ → ℤ) : Germ atTop ℤ) :=
  congrArg (Tail.germEquiv.toAddMonoidHom.comp (Tail.map (sigAt G)))
    (𝕃.tail_toPoint π (n := 3) (by norm_num) y)

/-- `σ_tail` is the value of `SignTail` at `1`. -/
theorem SignTail_one (x : 𝕃.L (asymptoticInvCat π PUnit) 4) :
    Tail.map (fun i ↦ Pi.evalAddMonoidHom (fun _ : G i ↦ ℂ) 1) (𝕃.SignTail π x) =
      Tail.map (fun _ ↦ Int.castAddHom ℂ) (Tail.germEquiv.symm (𝕃.σtail π x)) := by
  obtain ⟨y, rfl⟩ := 𝕃.toPoint_surjective₄ π x
  rw [SignTail_toPoint, σtail_toPoint, ← Tail.germEquiv_mk, AddEquiv.symm_apply_apply,
    Tail.map_mk, Tail.map_mk]
  simp [signAt_apply_one]

/-- **`SignTail_tensor`**: for a functor `Ψ` on `V_G` lifting to `τ ⊗ −` on `∏ᵢ Free(ℚ[Gᵢ])`
(e.g. `AsymptoticCategory.tensorInv`, `toPoint_tensorInv`), `Sign(τ ⊗ x) = χ_τ · Sign(x)`. -/
theorem SignTail_tensor (Q : Type) [Fintype Q] [∀ i, MulAction (G i) Q]
    (Ψ : asymptoticInvCat π PUnit ⟶ asymptoticInvCat π PUnit)
    (hΨ : toPoint G π ≫ Ψ = tensorQG G Q ≫ toPoint G π)
    (x : 𝕃.L (asymptoticInvCat π PUnit) 4) :
    𝕃.SignTail π (𝕃.map Ψ 4 x) =
      Tail.map (fun i ↦ AddMonoidHom.mulLeft (permChar (G i) Q)) (𝕃.SignTail π x) := by
  obtain ⟨y, rfl⟩ := 𝕃.toPoint_surjective₄ π x
  rw [map_map, hΨ, ← map_map, SignTail_toPoint, SignTail_toPoint, Tail.map_mk]
  congr 1
  funext i
  rw [𝕃.coord_map (isIndexwise_tensorQG G Q), signAt_restrict_tensorQG]
  rfl

/-- **`σtail_forget`**: `σ_tail(U_* x) = σ_tail(x)`, with no factor `1 / |Gᵢ|` (S12b). -/
theorem σtail_forget (x : 𝕃.L (asymptoticInvCat π PUnit) 4) :
    𝕃.σtail (scalarHom H)
        (𝕃.map (AsymptoticCategory.forgetInv : asymptoticInvCat π PUnit ⟶ _) 4 x) =
      𝕃.σtail π x := by
  obtain ⟨y, rfl⟩ := 𝕃.toPoint_surjective₄ π x
  erw [map_map, toPoint_forget, ← map_map, σtail_toPoint, σtail_toPoint]
  congr 1
  funext i
  rw [𝕃.coord_map isIndexwise_forgetQG, sigAt_restrict_forgetQG]

/-- **(6.3)**: if `(p - τ ⊗)^s` kills the class of `y` in `L_4(V_G)`, then `(p - τᵢ)^s` kills the
`i`-th coordinate of `y` in `L^p_4(ℚ[Gᵢ])` for all large `i`. -/
theorem eventually_nu_pow_coord_eq_zero (Q : Type) [Fintype Q] [∀ i, MulAction (G i) Q]
    (Ψ : asymptoticInvCat π PUnit ⟶ asymptoticInvCat π PUnit)
    (hΨ : toPoint G π ≫ Ψ = tensorQG G Q ≫ toPoint G π)
    (T : AddMonoid.End (𝕃.L (asymptoticInvCat π PUnit) 4)) (hT : ∀ z, T z = 𝕃.map Ψ 4 z)
    {p s : ℕ} (y : 𝕃.L (prodFreeQG G) 4)
    (hy : (((p : AddMonoid.End (𝕃.L (asymptoticInvCat π PUnit) 4)) - T) ^ s)
      (𝕃.map (toPoint G π) 4 y) = 0) :
    ∀ᶠ i in atTop, (((p : AddMonoid.End (Lconc (finSuppFreeQG G {i}) 4)) - tensorAt G Q i) ^ s)
      (𝕃.coord (by norm_num) y i) = 0 := by
  let TP : AddMonoid.End (𝕃.L (prodFreeQG G) 4) := 𝕃.map (tensorQG G Q) 4
  set z := (((p : AddMonoid.End (𝕃.L (prodFreeQG G) 4)) - TP) ^ s) y
  have h₁ : 𝕃.map (toPoint G π) 4 z = 0 :=
    (map_nu_pow_comm _ TP T (fun a ↦ by erw [hT, map_map, map_map, hΨ]) p s y).trans hy
  have h₂ : (QuotientAddGroup.mk (𝕃.coord (by norm_num) z) : Tail _) = 0 :=
    (𝕃.tail_toPoint π (n := 3) (by norm_num) _).symm.trans
      ((congrArg (𝕃.tail π (n := 3) (by norm_num)) h₁).trans (map_zero _))
  have h₃ : ∀ᶠ i in atTop, 𝕃.coord (by norm_num) z i = 0 := (QuotientAddGroup.eq_zero_iff _).mp h₂
  refine h₃.mono fun i hi ↦ ?_
  exact (map_nu_pow_comm ((Pi.evalAddMonoidHom _ i).comp (𝕃.coord (by norm_num))) TP
    (tensorAt G Q i) (fun a ↦ 𝕃.coord_map (isIndexwise_tensorQG G Q) (by norm_num) a i) p s
    y).symm.trans hi

/-- **Theorem 6.3** (proper-family signature divisibility): if `(p - τ ⊗)^s x = 0` in `L_4(V_G)`,
`|Gᵢ| = p ^ (kᵢ + 1)` and `gᵢ` acts on `Q` without fixed points (so `χ_τ(gᵢ) = 0`), then `σ_tail(x)`
is divisible by `p` at every large index, i.e. lies in `∏ pℤ / ⊕ pℤ`. -/
theorem σtail_liftPred_dvd (Q : Type) [Fintype Q] [∀ i, MulAction (G i) Q]
    (Ψ : asymptoticInvCat π PUnit ⟶ asymptoticInvCat π PUnit)
    (hΨ : toPoint G π ≫ Ψ = tensorQG G Q ≫ toPoint G π)
    (T : AddMonoid.End (𝕃.L (asymptoticInvCat π PUnit) 4)) (hT : ∀ z, T z = 𝕃.map Ψ 4 z)
    {p s : ℕ} (hp : p.Prime) (k : ℕ → ℕ) (hG : ∀ i, Fintype.card (G i) = p ^ (k i + 1))
    (g : ∀ i, G i) (hg : ∀ i (q : Q), g i • q ≠ q) (x : 𝕃.L (asymptoticInvCat π PUnit) 4)
    (hx : (((p : AddMonoid.End (𝕃.L (asymptoticInvCat π PUnit) 4)) - T) ^ s) x = 0) :
    (𝕃.σtail π x).LiftPred fun z ↦ (p : ℤ) ∣ z := by
  obtain ⟨y, rfl⟩ := 𝕃.toPoint_surjective₄ π x
  rw [σtail_toPoint, Germ.liftPred_coe]
  filter_upwards [𝕃.eventually_nu_pow_coord_eq_zero π Q Ψ hΨ T hT y hx] with i hi
  exact prime_dvd_sigHom_of_nu_pow_eq_zero (he := even_two) hp (hG i) (Lconc.map (factorFS G i))
    _ _ (permChar_eq_zero (hg i)) (signAt_restrict_tensorQG Q i) hi

/-- **Theorem 6.3 for the tail groups of §7**: `Gᵢ = H/Kᵢ`, `τᵢ = ℚ[C_p]` through `πᵢ` (the functor
`AsymptoticCategory.tensorInv (tauAction C_p)` of Lemma 6.1) and the generator `gen i ∉ Pᵢ`. -/
theorem σtail_liftPred_dvd_of_fixedData {p n : ℕ} [Fact p.Prime] {M : Type*} [TopologicalSpace M]
    [AddAction ℤ_[p] M] (d : FixedData p n M) [Fintype d.Cp]
    (T : AddMonoid.End (𝕃.L (asymptoticInvCat d.π PUnit) 4))
    (hT : ∀ z, T z = 𝕃.map (AsymptoticCategory.tensorInv (tauAction d.Cp) :
      asymptoticInvCat d.π PUnit ⟶ asymptoticInvCat d.π PUnit) 4 z)
    {s : ℕ} (x : 𝕃.L (asymptoticInvCat d.π PUnit) 4)
    (hx : (((p : AddMonoid.End (𝕃.L (asymptoticInvCat d.π PUnit) 4)) - T) ^ s) x = 0) :
    (𝕃.σtail d.π x).LiftPred fun z ↦ (p : ℤ) ∣ z :=
  letI : ∀ i, MulAction (d.G i) d.Cp := fun i ↦ MulAction.compHom _ ((tauAction d.Cp).comp (d.π i))
  𝕃.σtail_liftPred_dvd d.π d.Cp _ (toPoint_tensorInv _ d.π (tauAction d.Cp)) T hT Fact.out
    (fun i ↦ i) d.card_G d.gen (fun i q h ↦ d.π_gen_ne_one i (mul_eq_right.mp
      (show d.π i (d.gen i) * q = q from h))) x hx

end LowerLTheory

end

end HSFormal.LTheory

end

end _Consolidated_010
