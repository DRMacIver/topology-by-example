/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Layer062
public import HSFormal.Layer081
public import HSFormal.Layer082
public import Mathlib.CategoryTheory.Idempotents.Biproducts

/-!
# `HSFormal.Layer089`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HSFormal.LTheory.Model.CutComplement
section _Consolidated_001

@[expose] public section

/-!
# The complement of the lower cut pair: chain level (lower L-theory model, module 22, part 5)

For an honest free `(N+1)`-dimensional Poincaré complex `P = (C, 1, φ)` over `C_ℤ(A)` and cut
data `D`, the lower cut pair is Ranicki's boundary pair `(j⁻ : ∂T ⟶ T^{N+1-*})` of the lower
Thom complex `T = C/S`, where `S = C|_{[t_*, ∞)}` is the upper subcomplex
(`CutData.subC`, all chain objects in the positive half-line).  This file constructs and checks
the chain-level data of the *complementary* pair over the positive half-line, with the **same**
boundary `∂T = Σ⁻¹Cone(θ)`:

* `CutData.jPlus : ∂T ⟶ S`, `(α, c) ↦ ι_E φ π_U α + ι_E d π_U c` (on
  `∂T_r = T^{N+1-r} ⊕ T_{r+1}`), **a chain map** (`jPlus`, checked against the cone conventions
  of `BoundaryConstruction`: `d(α, c) = (δα, -θα - dc)`).  The two identities behind it are
  `A d_S = δ A - θ x` (`compA_d`) and `x d_S = -d_T x` (`cross_d`) for `A = ι_E φ π_U` and the
  crossing `x = ι_E d π_U` (the extension class of `0 ⟶ S ⟶ C ⟶ T ⟶ 0`).
* `CutData.glueHomotopy`: `j⁺ ι_S ≃ j⁻ q^* φ` as chain maps `∂T ⟶ C`, by the homotopy
  `(α, c) ↦ ι_E c`.  This is the datum making `Cone((j⁺, j⁻) : ∂T ⟶ S ⊕ T^{N+1-*}) ⟶ C` a chain
  map, i.e. the comparison `X⁺ ∪_{∂T} X⁻ ⟶ P` of the union (`PairOn.union`) with `P`.

## Remaining steps for `DecBij` (module 22)

Notation: `A = C^{∘k} B`, `N = n + k ≥ 0`, `P = (C, 1, φ)` free `(N+1)`-dimensional Poincaré over
`C_ℤ(A)` (by `Wall` under `NegK`; for `N = 0` only up to class, with the hyperbolic correction),
`D = CutData` with the `Sec` data of `CZ.exists_lowerPair`, `X⁻ = lowerPair S hp hN : SymPair N`
(boundary `∂ = ` the truncation of `(∂T, 1, ∂θ)` along `e = truncEquiv S hp hN`, interior
`T^{N+1-*}`), `Q` the window model of `∂` (`exists_lowerPair_window`), `L = tensorLine`.

**(a) Without `LineComplex` / `Triads`** (only `Transport`, `GlueKar`, `Glue`, `Union`, `Swindle`):
1. *Relative structure of the complement.* `δφ⁺ : Homotopy (dualHom (j⁺) ≫ (-∂θ) ≫ j⁺) 0` with
   `relTop δφ⁺ = ± ι_U^* φ π_U` (the restriction of `φ` to `S`; `π_U^* = ι_U` by self-duality of
   the cut, cf. `star_cut_πE`), symmetric because `Tφ = φ`; the cycle identity
   `δφ_r d = δ δφ_{r-1} + j φ j^*` (`SymPair.top_comm`) is proved like `compA_d` from
   `φ d = δ φ` and `π_U ι_U = 1 - π_E ι_E` (`πU_ιU`).  The boundary structure is `-∂θ`
   because `PairOn.union X Y` takes `X : PairOn B`, `Y : PairOn B.neg`; we glue
   `X⁻.toPairOn.union X⁺` with `X⁺ : PairOn X⁻.bd.neg`.
2. *Same truncated boundary.* Package `(j⁺, δφ⁺)` as a `RawPair` on `(∂T, 1, -∂θ)` and apply
   `RawPair.transportBd` along the **same** `e`; its `bd` must be *equal* to `X⁻.bd.neg`
   (`SymPoincare` ext + `Preadditive.comp_neg`), since `PairOn` fixes the boundary on the nose.
   Support of `S` in `[0, N+1]` holds because `P.p = 1`.
3. *Comparison `X⁻ ∪ X⁺ ≃ P`.* `homotopyCofiber.desc` of `α = (q^* φ, -ι_S) : T^{N+1-*} ⊞ S ⟶ C`
   along `Glue.u = (j⁻, j⁺)`, with null-homotopy of `u ≫ α` given by `glueHomotopy` (composed
   with `e`).  It is a homotopy equivalence by `homotopyEquivMiddle`/`isKarEquiv_middle` on the
   ladder `S ⟶ X⁻ ∪ X⁺ ⟶ Cone(j⁻)` over `S ⟶ C ⟶ T` (outer maps `𝟙_S` and the equivalence
   `Cone(j⁻) ≃ T` of `BoundaryConstruction.coneπ`; the right square must be made to commute
   strictly, e.g. by adding the boundary term `-φ e` of `coneπ` to `α`), and an isometry for
   the symmetrized union structure `δφZ` of `Glue` (`relDualityδφZHomotopy`).
4. *Poincaré-ness of `X⁺`.* The relative duality `Ψ⁺ : Cone(j⁺)^{N+1-*} ⟶ S` is the **outer**
   map of a ladder whose middle (`φ`, via 3) and other outer map (`Ψ⁻ = ±(pι)^*`,
   `relDuality_bdRel`) are Kar equivalences.  The repo only has the *middle* two-out-of-three
   (`GlueKar`); the outer version needs "a degreewise split sequence with contractible middle and
   quotient has contractible kernel" (a variant of `DegreewiseSplit.contractionMiddle`).
5. *Half-line placement.* `X⁻` has all objects in `negHalf` (`lowerPair_D_negHalf`,
   `lowerPair_bd_negHalf`) and `S` in `posHalf` (`subC_posHalf`), but the boundary objects of
   both pairs are those of `∂T` (negative half-line only).  Transport both pairs once more
   along the boundary Kar equivalence `(∂, p') ≃ Q.map incl` (`HomotopyIsometry.toKarHtpyEquiv`
   of `exists_lowerPair_window`; `SymPair.transportBd` allows a different target complex).
   Then every chain object of `X⁺`, resp. `X⁻`, and of the unions in step 7 lies in `posHalf`,
   resp. `negHalf` (window objects are in both), so the unions are `SymPoincare.lift` (`Union`)
   of complexes over `A.czPos`/`A.czNeg` mapped by `subIncl`, and their classes vanish by
   `czPos_eq_zero`/`czNeg_eq_zero` (`Swindle`) and naturality of `Lconc.cls`.

**(b) Needing `Triads` (gluing cobordisms):**
6. *Relation (R)*: for pairs `Y, Y'` on `B` and `Z, Z'` on `B.neg` (`PairOn`),
   `[Y ∪ Z] - [Y' ∪ Z] = [Y ∪ Y'.neg]` and `[Y ∪ Z] - [Y ∪ Z'] = [Z'.neg ∪ Z]` in `Lconc`
   (`(Y ∪ Z) ⊔ -(Y' ∪ Z)` and `Y ∪ Y'.neg` are cobordant through the union with the cylinder
   on `Z`; this needs gluing of triads along a face, recorded in the blueprint §6 as not
   formalized).
7. *Surjectivity of `L`*: with `L⁻, L⁺` the two cut pairs of `L Q` (step 9; boundary `∂_Q`,
   identified with `∂` through `Q` by step 5; `Q` replaced by `-Q` if step 9 gives the sign `-1`),
   `[P] - [L Q] = [X⁻ ∪ X⁺] - [L⁻ ∪ L⁺] = [X⁻ ∪ L⁻.neg] + [L⁺.neg ∪ X⁺]`; the first union lies
   over `negHalf`, the second over `posHalf` (after step 5), so both vanish by
   `czNeg_eq_zero`/`czPos_eq_zero` (`Swindle`).
8. *Injectivity of `L`*: if `L Q` bounds a free `W` over `C_ℤ(A)` (`Wall`), cut `W` relative to
   its boundary: relative Thom complex and relative boundary construction
   (`BoundaryConstructionRel`, a triad), whose window face is a null-cobordism of the cut of
   `L Q`, i.e. of `±Q`.

**(c) Needing `LineComplex`:**
9. *Cut of a line complex*: for a Kar `Q` over `A` (the window model is only Kar), `L Q` is
   Kar; replace it by its free model `L.freeSym Q` (`FreeLine`, `freeSymIsometry`; identity
   idempotent, propagation `1`), cut it at thresholds `t_r = 0`, and show that the boundary of
   its lower Thom complex is homotopy isometric to `Q` placed at `0` up to the sign
   `(-1)^N · s`: `(-1)^N` is the boundary-pair sign (as in `LiftingPair.bdPair_isometric(_neg)`)
   and `s` the sign of `φ_ℝ` (`bsign`).  This is where the projective class of `Q` reappears
   (the e-trick `Δp s - 1` of `freeCx` cut at `0` has boundary `(Q, p)`).  The two cut pairs of
   `L.freeSym Q` are the `L⁻, L⁺` of step 7 (no reflection is used, so they share `∂`).
10. *`dec_bij`*: steps 7–9 give that each transition `Lconc (C^{∘k}B) (n+k) ⟶
    Lconc (C^{∘k+1}B) (n+k+1)` is bijective for `n ≥ 0`, hence `cls` is bijective.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber

noncomputable section

namespace CZ

namespace CutData

variable {A : InvCat} {N : ℤ} {P : SymPoincare A.cz.inv (N + 1)} (D : CutData P)

/-- The upper subcomplex `S = C|_{[t_*, ∞)}`. -/
abbrev subC : ChainComplex A.cz ℤ := SplitCx.sub D.isSubU

/-- The inclusion `S ⟶ C`. -/
abbrev inclS : D.subC ⟶ P.C := SplitCx.fromSub D.isSubU

/-- The crossing `x = ι_E d π_U : T_r ⟶ S_{r'}`. -/
abbrev cross (r r' : ℤ) : D.thomC.X r ⟶ D.subC.X r' := SplitCx.cross (C := P.C) (σ := D.σ) r r'

/-- All chain objects of the upper subcomplex lie in the positive half-line. -/
lemma subC_posHalf (r : ℤ) : posHalf A (D.subC.X r) :=
  ⟨D.t r, fun _ hv ↦ isZero_cut_U (P.C.X r) (fun x ↦ x < D.t r) hv⟩

/-- The `α`-component `A_r = ι_E φ_r π_U : T^{N+1-r} ⟶ S_r` of `j⁺`. -/
def compA (r : ℤ) : (dualComplex A.cz.inv (N + 1) D.thomC).X r ⟶ D.subC.X r :=
  (D.σ (N + 1 - r)).ιE ≫ P.φ.f r ≫ (D.σ r).πU

lemma πU_ιU (r : ℤ) : (D.σ r).πU ≫ (D.σ r).ιU = 𝟙 _ - (D.σ r).πE ≫ (D.σ r).ιE := by
  rw [← (D.σ r).total]; abel

/-- `x d_S = -d_T x`. -/
lemma cross_d (r r' r'' : ℤ) :
    D.cross r r' ≫ D.subC.d r' r'' = -(D.thomC.d r r' ≫ D.cross r' r'') := by
  simp only [cross, SplitCx.cross, SplitCx.sub_d, SplitCx.quot_d, assoc]
  rw [← assoc (D.σ r').πU, πU_ιU, sub_comp, id_comp, comp_sub, comp_sub, P.C.d_comp_d_assoc,
    zero_comp, comp_zero, zero_sub]
  simp only [assoc]

/-- `A d_S = δ A - θ x`. -/
lemma compA_d (r : ℤ) :
    D.compA (r + 1) ≫ D.subC.d (r + 1) r =
      (dualComplex A.cz.inv (N + 1) D.thomC).d (r + 1) r ≫ D.compA r -
        D.θ.f (r + 1) ≫ D.cross (r + 1) r := by
  have hq : (dualComplex A.cz.inv (N + 1) D.thomC).d (r + 1) r ≫ (D.σ (N + 1 - r)).ιE =
      (D.σ (N + 1 - (r + 1))).ιE ≫ (dualComplex A.cz.inv (N + 1) P.C).d (r + 1) r := by
    have := (dualHom A.cz.inv (N + 1) D.q).comm (r + 1) r
    simp only [dualHom_f, SplitCx.toQuot_f] at this
    erw [star_cut_πE, star_cut_πE] at this
    exact this.symm
  have hφ := P.φ.comm (r + 1) r
  simp only [compA, cross, SplitCx.cross, SplitCx.sub_d, θ, comp_f, dualHom_f,
    SplitCx.toQuot_f, assoc]
  erw [star_cut_πE]
  rw [← assoc (D.σ (r + 1)).πU, πU_ιU, sub_comp, id_comp, comp_sub, comp_sub,
    reassoc_of% hq, ← reassoc_of% hφ]
  simp only [assoc]

/-- The components of `j⁺` on `∂T_r = T^{N+1-r} ⊕ T_{r+1}`. -/
def jPlusF (r : ℤ) : D.thom.bdC.X r ⟶ D.subC.X r :=
  fstX D.thom.φ (r + 1) r (by simp) ≫ D.compA r + sndX D.thom.φ (r + 1) ≫ D.cross (r + 1) r

/-- **The complement boundary map** `j⁺ : ∂T ⟶ S`, `(α, c) ↦ ι_E φ π_U α + ι_E d π_U c`, a chain
map. -/
def jPlus : D.thom.bdC ⟶ D.subC where
  f := D.jPlusF
  comm' r r' h := by
    obtain rfl : r = r' + 1 := by simp only [ComplexShape.down_Rel] at h; omega
    apply ext_from_X D.thom.φ (r' + 1) (r' + 1 + 1) (by simp)
    · change inlX D.thom.φ (r' + 1) (r' + 1 + 1) _ ≫ D.jPlusF (r' + 1) ≫ D.subC.d (r' + 1) r' =
        inlX D.thom.φ (r' + 1) (r' + 1 + 1) _ ≫ (-(cone D.thom.φ).d (r' + 1 + 1) (r' + 1)) ≫
          D.jPlusF r'
      rw [Preadditive.neg_comp, Preadditive.comp_neg, homotopyCofiber_d,
        inlX_d_assoc D.thom.φ (r' + 1 + 1) (r' + 1) r' (by simp) (by simp)]
      simp only [jPlusF, comp_add, add_comp, assoc, inlX_fstX_assoc, inlX_sndX_assoc,
        inrX_fstX_assoc, inrX_sndX_assoc, zero_comp, add_zero, comp_zero,
        Preadditive.neg_comp, neg_add_rev, neg_neg]
      rw [D.compA_d]
      change _ = -(D.θ.f (r' + 1) ≫ D.cross (r' + 1) r') +
        (dualComplex A.cz.inv (N + 1) D.thomC).d (r' + 1) r' ≫ D.compA r'
      abel
    · change inrX D.thom.φ (r' + 1 + 1) ≫ D.jPlusF (r' + 1) ≫ D.subC.d (r' + 1) r' =
        inrX D.thom.φ (r' + 1 + 1) ≫ (-(cone D.thom.φ).d (r' + 1 + 1) (r' + 1)) ≫ D.jPlusF r'
      rw [Preadditive.neg_comp, Preadditive.comp_neg, homotopyCofiber_d, inrX_d_assoc]
      simp only [jPlusF, comp_add, add_comp, assoc, inrX_fstX_assoc, inrX_sndX_assoc,
        zero_comp, zero_add]
      rw [D.cross_d]
      rfl

@[simp] lemma jPlus_f (r : ℤ) : D.jPlus.f r = D.jPlusF r := rfl

/-- The degree `+1` homotopy data `(α, c) ↦ ι_E c : ∂T_a ⟶ C_{a+1}`. -/
def glueHom (a b : ℤ) (hab : (ComplexShape.down ℤ).Rel b a) : D.thom.bdC.X a ⟶ P.C.X b :=
  sndX D.thom.φ (a + 1) ≫ (D.σ (a + 1)).ιE ≫
    (P.C.XIsoOfEq (by simp only [ComplexShape.down_Rel] at hab; omega : a + 1 = b)).hom

lemma glueHom_succ (a : ℤ) (h : (ComplexShape.down ℤ).Rel (a + 1) a) :
    D.glueHom a (a + 1) h = sndX D.thom.φ (a + 1) ≫ (D.σ (a + 1)).ιE := by
  simp only [desusp_X, thom_C, thom_φ, homotopyCofiber_X, glueHom, SplitCx.quot_X, XIsoOfEq_rfl,
      Iso.refl_hom, comp_id]

lemma d_glueHom_aux (i m : ℤ) (hm : m = i) :
    homotopyCofiber.d D.thom.φ (i + 1) m ≫ sndX D.thom.φ m ≫ (D.σ m).ιE ≫
      (P.C.XIsoOfEq hm).hom =
    homotopyCofiber.d D.thom.φ (i + 1) i ≫ sndX D.thom.φ i ≫ (D.σ i).ιE := by
  subst hm; simp only [thom_C, thom_φ, SplitCx.quot_X, XIsoOfEq_rfl, Iso.refl_hom, comp_id]

/-- **The gluing homotopy** `j⁺ ι_S ≃ j₀ q^* φ : ∂T ⟶ C` (`j₀ = coneFst`, the projection to
`T^{N+1-*}`), by `(α, c) ↦ ι_E c`.  It makes `Cone((j⁺, j₀))` map to `C`, the comparison of the
union `X⁺ ∪_{∂T} X⁻` with `P`. -/
def glueHomotopy :
    Homotopy (D.jPlus ≫ D.inclS) (coneFst D.thom.φ ≫ dualHom A.cz.inv (N + 1) D.q ≫ P.φ) :=
  homotopyCongr ((Homotopy.nullHomotopy' D.glueHom).add
    (Homotopy.refl (coneFst D.thom.φ ≫ dualHom A.cz.inv (N + 1) D.q ≫ P.φ))) (by
      ext i : 1
      rw [add_f_apply, Homotopy.nullHomotopicMap'_f (k₂ := i + 1) (k₁ := i) (k₀ := i - 1)
        (by simp) (by simp), glueHom_succ]
      have e₁ : D.thom.bdC.d i (i - 1) ≫ D.glueHom (i - 1) i (by simp) =
          -(homotopyCofiber.d D.thom.φ (i + 1) i ≫ sndX D.thom.φ i ≫ (D.σ i).ιE) := by
        rw [← D.d_glueHom_aux i (i - 1 + 1) (by omega)]
        simp only [desusp_X, thom_C, thom_φ, homotopyCofiber_X, homotopyCofiber_d, glueHom,
            SplitCx.quot_X, neg_comp]
      rw [e₁]
      apply ext_from_X D.thom.φ i (i + 1) (by simp)
      · simp only [comp_f, jPlus_f, jPlusF, SplitCx.fromSub_f, comp_add, add_comp, assoc,
          inlX_fstX_assoc, inlX_sndX_assoc, zero_comp, add_zero, Preadditive.comp_neg]
        rw [inlX_d_assoc D.thom.φ (i + 1) i (i - 1) (by simp) (by simp)]
        simp only [Preadditive.neg_comp, add_comp, assoc, inlX_sndX_assoc, inrX_sndX_assoc,
          zero_comp, comp_zero, neg_zero, zero_add, coneFst_f, dualHom_f, SplitCx.toQuot_f,
          inlX_fstX_assoc]
        change -(D.θ.f i ≫ (D.σ i).ιE) + _ = _
        simp only [compA, θ, comp_f, dualHom_f, SplitCx.toQuot_f, assoc]
        erw [star_cut_πE]
        rw [D.πU_ιU, comp_sub, comp_sub, comp_id, neg_add_eq_sub]
      · simp only [comp_f, jPlus_f, jPlusF, SplitCx.fromSub_f, coneFst_f, comp_add, add_comp,
          assoc, Preadditive.comp_neg, inrX_fstX_assoc, inrX_sndX_assoc, zero_comp, add_zero,
          zero_add]
        rw [inrX_d_assoc]
        simp only [inrX_sndX_assoc, cross, SplitCx.cross, assoc]
        rw [D.πU_ιU, comp_sub, comp_sub, comp_id, neg_add_eq_sub]
        congr 1
        change ((D.σ (i + 1)).ιE ≫ P.C.d (i + 1) i ≫ (D.σ i).πE) ≫ (D.σ i).ιE = _
        simp only [assoc]) (zero_add _)

end CutData

end CZ

end

end HSFormal.LTheory

end

end _Consolidated_001

-- Source: HSFormal.LTheory.Model.NegK.High.StablyIso
section _Consolidated_002

@[expose] public section

/-!
# Stable isomorphism of Kar objects (NegKHigh, module N2)

`blueprint/negK-high.md` §2 "Stable isomorphism", §7 row N2.

For an additive category `V` (preadditive with finite biproducts) and `P Q : Karoubi V`,
`StablyIso P Q` means `P ⊞ F ≅ Q ⊞ F'` for objects `F, F'` of `V` ("free" Kar objects
`toKaroubi V`).  This is equality of classes in `K₀(Kar V) / im K₀(V)`.

* `StablyIso` is an equivalence relation (`refl`, `symm`, `trans`), compatible with `⊞`
  (`StablyIso.biprod`), implied by isomorphisms (`of_iso`) and by Kar isomorphisms of raw
  idempotents (`of_karIso`, `Wall.KarIso`), and preserved by additive functors
  (`StablyIso.map`, along `karoubiMap Φ : Karoubi V ⥤ Karoubi W`).
* Free objects are stably zero (`toKaroubi_stablyIso_zero`) and may be added or cancelled
  (`biprod_free`, `stablyIso_biprod_free_iff`).
* `stablyIso_zero_iff`: `P ∼ 0` iff `KarStablyFree P.p F F'` for some `F, F'` (`NegK.lean`);
  absorbed objects (`KarAbsorbs`) are `∼ 0` (`of_karAbsorbs`).
* `karoubiBiconeIso`: for any bicone `b` on `X, Y`, the Kar object
  `(b.pt, b.fst p b.inl + b.snd q b.inr)` (`biconeKar`) is the Karoubi biproduct of `(X, p)` and
  `(Y, q)`; in particular a splitting decomposes Kar objects commuting with it
  (`Splitting.bicone`).
* `StablyIso.of_biprod_complement`: `P ⊞ (Q.X, 1 - Q.p) ∼ 0` implies `P ∼ Q`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive Idempotents

noncomputable section

universe v u v' u'

section

variable {V : Type u} [Category.{v} V] [Preadditive V] [HasFiniteBiproducts V]

/-- Binary biproducts in `Karoubi V`. -/
instance karoubi_hasBinaryBiproducts : HasBinaryBiproducts (Karoubi V) :=
  hasBinaryBiproducts_of_finite_biproducts _

attribute [local instance] hasBinaryBiproducts_of_finite_biproducts

open ZeroObject

/-- **Stable isomorphism** of Kar objects: `P ⊞ F ≅ Q ⊞ F'` in `Karoubi V` for objects `F, F'` of
`V`. -/
def StablyIso (P Q : Karoubi V) : Prop :=
  ∃ F F' : V, Nonempty (P ⊞ (toKaroubi V).obj F ≅ Q ⊞ (toKaroubi V).obj F')

/-- `toKaroubi` preserves binary biproducts. -/
def toKaroubiBiprodIso (F G : V) :
    (toKaroubi V).obj (F ⊞ G) ≅ (toKaroubi V).obj F ⊞ (toKaroubi V).obj G :=
  have := preservesBinaryBiproducts_of_preservesBiproducts (toKaroubi V)
  (toKaroubi V).mapBiprod F G

lemma isZero_toKaroubi_zero : IsZero ((toKaroubi V).obj 0) :=
  (toKaroubi V).map_isZero (isZero_zero V)

/-- `(A ⊞ B) ⊞ C ≅ (A ⊞ C) ⊞ B`. -/
def biprodSwap {C : Type*} [Category C] [Preadditive C] [HasBinaryBiproducts C] (A B E : C) :
    (A ⊞ B) ⊞ E ≅ (A ⊞ E) ⊞ B :=
  biprod.associator A B E ≪≫ biprod.mapIso (Iso.refl A) (biprod.braiding B E) ≪≫
    (biprod.associator A E B).symm

namespace StablyIso

variable {P Q R P' Q' : Karoubi V}

lemma of_iso (e : P ≅ Q) : StablyIso P Q :=
  ⟨0, 0, ⟨biprod.mapIso e (Iso.refl _)⟩⟩

@[refl]
lemma refl (P : Karoubi V) : StablyIso P P := of_iso (Iso.refl P)

@[symm]
lemma symm (h : StablyIso P Q) : StablyIso Q P :=
  let ⟨F, F', ⟨e⟩⟩ := h
  ⟨F', F, ⟨e.symm⟩⟩

@[trans]
lemma trans (h₁ : StablyIso P Q) (h₂ : StablyIso Q R) : StablyIso P R := by
  obtain ⟨F, F', ⟨e₁⟩⟩ := h₁
  obtain ⟨G, G', ⟨e₂⟩⟩ := h₂
  refine ⟨F ⊞ G, G' ⊞ F', ⟨?_⟩⟩
  exact biprod.mapIso (Iso.refl P) (toKaroubiBiprodIso F G) ≪≫
    (biprod.associator _ _ _).symm ≪≫ biprod.mapIso e₁ (Iso.refl _) ≪≫
    biprodSwap _ _ _ ≪≫ biprod.mapIso e₂ (Iso.refl _) ≪≫ biprod.associator _ _ _ ≪≫
    biprod.mapIso (Iso.refl R) (toKaroubiBiprodIso G' F').symm

lemma biprod_right (h : StablyIso P Q) (R : Karoubi V) : StablyIso (P ⊞ R) (Q ⊞ R) := by
  obtain ⟨F, F', ⟨e⟩⟩ := h
  exact ⟨F, F', ⟨biprodSwap _ _ _ ≪≫ biprod.mapIso e (Iso.refl R) ≪≫ biprodSwap _ _ _⟩⟩

lemma biprod_left (R : Karoubi V) (h : StablyIso P Q) : StablyIso (R ⊞ P) (R ⊞ Q) :=
  ((of_iso (biprod.braiding R P)).trans (h.biprod_right R)).trans
    (of_iso (biprod.braiding Q R))

/-- `∼` is compatible with `⊞`. -/
lemma biprod (h₁ : StablyIso P Q) (h₂ : StablyIso P' Q') : StablyIso (P ⊞ P') (Q ⊞ Q') :=
  (h₁.biprod_right P').trans (biprod_left Q h₂)

lemma biprod_comm (P Q : Karoubi V) : StablyIso (P ⊞ Q) (Q ⊞ P) :=
  of_iso (biprod.braiding P Q)

lemma biprod_assoc (P Q R : Karoubi V) : StablyIso ((P ⊞ Q) ⊞ R) (P ⊞ (Q ⊞ R)) :=
  of_iso (biprod.associator P Q R)

/-- Adding a free summand does not change the stable class. -/
lemma biprod_free (P : Karoubi V) (F : V) : StablyIso (P ⊞ (toKaroubi V).obj F) P :=
  ⟨0, F, ⟨(isoBiprodZero isZero_toKaroubi_zero).symm⟩⟩

lemma zero_biprod (P : Karoubi V) : StablyIso (0 ⊞ P) P :=
  of_iso (isoZeroBiprod (isZero_zero _)).symm

lemma biprod_zero (P : Karoubi V) : StablyIso (P ⊞ 0) P :=
  of_iso (isoBiprodZero (isZero_zero _)).symm

lemma stablyIso_biprod_free_iff (F : V) :
    StablyIso (P ⊞ (toKaroubi V).obj F) Q ↔ StablyIso P Q :=
  ⟨fun h ↦ (biprod_free P F).symm.trans h, fun h ↦ (biprod_free P F).trans h⟩

lemma of_isZero {P Q : Karoubi V} (hP : IsZero P) (hQ : IsZero Q) : StablyIso P Q :=
  of_iso (hP.iso hQ)

end StablyIso

/-- Free objects are stably zero. -/
lemma toKaroubi_stablyIso_zero (F : V) : StablyIso ((toKaroubi V).obj F) 0 :=
  (StablyIso.zero_biprod _).symm.trans (StablyIso.biprod_free 0 F)

/-- **Stably zero = stably free** (`KarStablyFree`, `NegK.lean`). -/
theorem stablyIso_zero_iff (P : Karoubi V) :
    StablyIso P 0 ↔ ∃ F F' : V, KarStablyFree P.p F F' := by
  constructor
  · rintro ⟨F, F', ⟨e⟩⟩
    exact ⟨F, F', (karStablyFree_iff P F F').mpr ⟨e ≪≫ (isoZeroBiprod (isZero_zero _)).symm⟩⟩
  · rintro ⟨F, F', h⟩
    obtain ⟨e⟩ := (karStablyFree_iff P F F').mp h
    exact ⟨F, F', ⟨e ≪≫ isoZeroBiprod (isZero_zero _)⟩⟩

/-- Absorbed Kar objects are stably zero. -/
lemma StablyIso.of_karAbsorbs {P : Karoubi V} {F : V} (h : KarAbsorbs P.p F) : StablyIso P 0 :=
  (stablyIso_zero_iff P).mpr ⟨F, F, h⟩

/-- Stably zero objects are stably isomorphic to every free object. -/
lemma stablyIso_zero_iff_free (P : Karoubi V) (F : V) :
    StablyIso P 0 ↔ StablyIso P ((toKaroubi V).obj F) :=
  ⟨fun h ↦ h.trans (toKaroubi_stablyIso_zero F).symm,
    fun h ↦ h.trans (toKaroubi_stablyIso_zero F)⟩

/-! ### Kar isomorphisms and bicones -/

/-- A Kar isomorphism of raw idempotents is an isomorphism in `Karoubi V`. -/
@[simps]
def karoubiIsoOfKarIso {X Y : V} {p : X ⟶ X} {q : Y ⟶ Y} (hp : p ≫ p = p) (hq : q ≫ q = q)
    (α : Wall.KarIso p q) : (⟨X, p, hp⟩ : Karoubi V) ≅ ⟨Y, q, hq⟩ where
  hom := ⟨α.hom, by simp⟩
  inv := ⟨α.inv, by simp⟩
  hom_inv_id := by ext; exact α.hom_inv
  inv_hom_id := by ext; exact α.inv_hom

lemma StablyIso.of_karIso {X Y : V} {p : X ⟶ X} {q : Y ⟶ Y} (hp : p ≫ p = p) (hq : q ≫ q = q)
    (α : Wall.KarIso p q) : StablyIso ⟨X, p, hp⟩ ⟨Y, q, hq⟩ :=
  of_iso (karoubiIsoOfKarIso hp hq α)

section Bicone

variable {X Y : V} (b : BinaryBicone X Y) {p : X ⟶ X} {q : Y ⟶ Y} (hp : p ≫ p = p)
  (hq : q ≫ q = q)

omit [HasFiniteBiproducts V] in
include hp hq in
lemma bicone_idem : (b.fst ≫ p ≫ b.inl + b.snd ≫ q ≫ b.inr) ≫
    (b.fst ≫ p ≫ b.inl + b.snd ≫ q ≫ b.inr) = b.fst ≫ p ≫ b.inl + b.snd ≫ q ≫ b.inr := by
  simp only [comp_add, add_comp, assoc, BinaryBicone.inl_fst_assoc, reassoc_of% hp,
      BinaryBicone.inr_fst_assoc, zero_comp, comp_zero, add_zero, BinaryBicone.inl_snd_assoc,
      BinaryBicone.inr_snd_assoc, reassoc_of% hq, zero_add]

/-- The Kar object `(b.pt, b.fst ≫ p ≫ b.inl + b.snd ≫ q ≫ b.inr)` of a bicone. -/
@[simps, implicit_reducible]
def biconeKar : Karoubi V := ⟨b.pt, _, bicone_idem b hp hq⟩

/-- The bicone in `Karoubi V` exhibiting `biconeKar` as a sum of `(X, p)` and `(Y, q)`. -/
@[simps]
def biconeKarBicone : BinaryBicone (⟨X, p, hp⟩ : Karoubi V) ⟨Y, q, hq⟩ where
  pt := biconeKar b hp hq
  fst := ⟨b.fst ≫ p, by rw [biconeKar_p]; simp [add_comp, hp]⟩
  snd := ⟨b.snd ≫ q, by rw [biconeKar_p]; simp [add_comp, hq]⟩
  inl := ⟨p ≫ b.inl, by rw [biconeKar_p]; simp [comp_add, reassoc_of% hp]⟩
  inr := ⟨q ≫ b.inr, by rw [biconeKar_p]; simp [comp_add, reassoc_of% hq]⟩
  inl_fst := by ext; simp only [biconeKar_X, Karoubi.comp_f, assoc, BinaryBicone.inl_fst_assoc, hp,
      Karoubi.id_f]
  inl_snd := by ext; simp only [biconeKar_X, Karoubi.comp_f, assoc, BinaryBicone.inl_snd_assoc,
      zero_comp, comp_zero, zero_def]
  inr_fst := by ext; simp only [biconeKar_X, Karoubi.comp_f, assoc, BinaryBicone.inr_fst_assoc,
      zero_comp, comp_zero, zero_def]
  inr_snd := by ext; simp only [biconeKar_X, Karoubi.comp_f, assoc, BinaryBicone.inr_snd_assoc, hq,
      Karoubi.id_f]

omit [HasFiniteBiproducts V] in
lemma biconeKarBicone_total :
    (biconeKarBicone b hp hq).fst ≫ (biconeKarBicone b hp hq).inl +
      (biconeKarBicone b hp hq).snd ≫ (biconeKarBicone b hp hq).inr = 𝟙 _ := by
  ext
  change (b.fst ≫ p) ≫ (p ≫ b.inl) + (b.snd ≫ q) ≫ (q ≫ b.inr) = b.fst ≫ p ≫ b.inl + b.snd ≫ q ≫ b.inr
  simp only [assoc, reassoc_of% hp, reassoc_of% hq]

/-- **Sums along bicones**: `(b.pt, b.fst p b.inl + b.snd q b.inr) ≅ (X, p) ⊞ (Y, q)` in
`Karoubi V`, for any bicone `b` (no totality is needed: the idempotent cuts out the sum). -/
def karoubiBiconeIso : biconeKar b hp hq ≅ (⟨X, p, hp⟩ : Karoubi V) ⊞ ⟨Y, q, hq⟩ :=
  biprod.uniqueUpToIso _ _ (isBinaryBilimitOfTotal _ (biconeKarBicone_total b hp hq))

lemma StablyIso.biconeKar_iff {P : Karoubi V} :
    StablyIso (biconeKar b hp hq) P ↔ StablyIso ((⟨X, p, hp⟩ : Karoubi V) ⊞ ⟨Y, q, hq⟩) P :=
  ⟨(of_iso (karoubiBiconeIso b hp hq)).symm.trans, (of_iso (karoubiBiconeIso b hp hq)).trans⟩

end Bicone

/-- The bicone of a splitting `Q = E ⊕ U` (`pt = Q`). -/
@[simps]
def _root_.HSFormal.Splitting.bicone {Q : V} (σ : Splitting Q) : BinaryBicone σ.E σ.U where
  pt := Q
  fst := σ.πE
  snd := σ.πU
  inl := σ.ιE
  inr := σ.ιU
  inl_fst := σ.ιE_πE
  inl_snd := σ.ιE_πU
  inr_fst := σ.ιU_πE
  inr_snd := σ.ιU_πU

/-- `(X, p) ⊞ (X, 1 - p) ≅ X`, so `P ⊞ P.complement` is free. -/
lemma StablyIso.biprod_complement (P : Karoubi V) :
    StablyIso (P ⊞ P.complement) ((toKaroubi V).obj P.X) :=
  of_iso P.decomposition

/-- **Cancellation**: if `P ⊞ (Q.X, 1 - Q.p)` is stably zero, then `P ∼ Q`. -/
lemma StablyIso.of_biprod_complement {P Q : Karoubi V} (h : StablyIso (P ⊞ Q.complement) 0) :
    StablyIso P Q :=
  ((((((biprod_free P Q.X).symm.trans (biprod_left P (biprod_complement Q).symm)).trans
    (biprod_left P (biprod_comm Q Q.complement))).trans
      (biprod_assoc P Q.complement Q).symm).trans (h.biprod_right Q)).trans (zero_biprod Q))

/-! ### Additive functors -/

section Map

variable {W : Type u'} [Category.{v'} W] [Preadditive W] [HasFiniteBiproducts W]

/-- The extension `Kar Φ : Karoubi V ⥤ Karoubi W` of a functor `Φ : V ⥤ W`. -/
@[simps, implicit_reducible]
def karoubiMap (Φ : V ⥤ W) : Karoubi V ⥤ Karoubi W where
  obj P := ⟨Φ.obj P.X, Φ.map P.p, by rw [← Φ.map_comp, P.idem]⟩
  map {P Q} f := ⟨Φ.map f.f, by
    change Φ.map P.p ≫ Φ.map f.f ≫ Φ.map Q.p = _
    rw [← Φ.map_comp, ← Φ.map_comp, f.comm]⟩
  map_id P := by ext; simp only [Karoubi.id_f]
  map_comp f g := by ext; simp only [Karoubi.comp_f, Functor.map_comp]

instance (Φ : V ⥤ W) [Φ.Additive] : (karoubiMap Φ).Additive where
  map_add {_ _ f g} := by ext; exact Φ.map_add

/-- `Kar Φ` maps free objects to free objects. -/
def karoubiMapToKaroubiIso (Φ : V ⥤ W) (F : V) :
    (karoubiMap Φ).obj ((toKaroubi V).obj F) ≅ (toKaroubi W).obj (Φ.obj F) where
  hom := ⟨𝟙 _, by change Φ.map (𝟙 F) ≫ 𝟙 _ ≫ 𝟙 _ = _; simp⟩
  inv := ⟨𝟙 _, by change 𝟙 _ ≫ 𝟙 _ ≫ Φ.map (𝟙 F) = _; simp⟩
  hom_inv_id := by ext; change 𝟙 _ ≫ 𝟙 _ = Φ.map (𝟙 F); simp only [comp_id,
      CategoryTheory.Functor.map_id]
  inv_hom_id := by ext; simp only [toKaroubi_obj_X, karoubiMap_obj_X, Karoubi.comp_f, comp_id,
      Karoubi.id_f, toKaroubi_obj_p]

/-- **Additive functors preserve stable isomorphism.** -/
lemma StablyIso.map (Φ : V ⥤ W) [Φ.Additive] {P Q : Karoubi V} (h : StablyIso P Q) :
    StablyIso ((karoubiMap Φ).obj P) ((karoubiMap Φ).obj Q) := by
  have := preservesBinaryBiproducts_of_preservesBiproducts (karoubiMap Φ)
  obtain ⟨F, F', ⟨e⟩⟩ := h
  exact ⟨Φ.obj F, Φ.obj F', ⟨biprod.mapIso (Iso.refl _) (karoubiMapToKaroubiIso Φ F).symm ≪≫
    ((karoubiMap Φ).mapBiprod _ _).symm ≪≫ (karoubiMap Φ).mapIso e ≪≫ (karoubiMap Φ).mapBiprod _ _ ≪≫
    biprod.mapIso (Iso.refl _) (karoubiMapToKaroubiIso Φ F')⟩⟩

/-- A functor isomorphic to the identity preserves stable classes (e.g. reindexings of `C_ℤ`
at bounded distance, lifted by `Lpow.mapNatIso`). -/
lemma StablyIso.karoubiMap_of_iso {Φ : V ⥤ V} (η : Φ ≅ 𝟭 V) (P : Karoubi V) :
    StablyIso ((karoubiMap Φ).obj P) P := by
  have hΦ : Φ.map P.p ≫ Φ.map P.p = Φ.map P.p := by rw [← Φ.map_comp, P.idem]
  have nat : Φ.map P.p ≫ η.hom.app P.X = η.hom.app P.X ≫ P.p := η.hom.naturality P.p
  refine StablyIso.of_karIso (X := Φ.obj P.X) hΦ P.idem (CZ.karIsoOfFactor hΦ P.idem
    (η.hom.app P.X ≫ P.p) (P.p ≫ η.inv.app P.X) ?_ ?_)
  · rw [assoc, P.idem_assoc, ← reassoc_of% nat, Iso.hom_inv_id_app, comp_id]
  · rw [assoc, Iso.inv_hom_id_app_assoc, P.idem]

/-- `StablyIso.map` for raw idempotents. -/
lemma StablyIso.map' (Φ : V ⥤ W) [Φ.Additive] {X Y : V} {p : X ⟶ X} {q : Y ⟶ Y}
    (hp : p ≫ p = p) (hq : q ≫ q = q) (h : StablyIso ⟨X, p, hp⟩ ⟨Y, q, hq⟩) :
    StablyIso (⟨Φ.obj X, Φ.map p, by rw [← Φ.map_comp, hp]⟩ : Karoubi W)
      ⟨Φ.obj Y, Φ.map q, by rw [← Φ.map_comp, hq]⟩ :=
  h.map Φ

end Map

end

end

end HSFormal.LTheory

end

end _Consolidated_002

-- Source: HSFormal.LTheory.Model.NegK.LevelOne
section _Consolidated_003

@[expose] public section

/-!
# `NegK` at level `1`, and the split `NegK = NegKHigh + level 1` (NegK, module 7)

`blueprint/negK-proof.md` §2.4 "Corollary (k = 1)", §5 row 7 and §8 "Decision".

* `NegKOne B`: level `k = 1` of `NegK B` (every object of `Kar C_ℤ(B)` is absorbed by a free
  object).  `NegKHigh B`: the same statement as `NegK B` restricted to `k ≥ 2`.
* `NegK.of_high : NegKHigh B → NegKOne B → NegK B` (and `NegK.iff_high`); `NegKStablyFree.of_high`
  is the form consumed by the Wall trick (`Model/Wall.lean`).
* `NegK.iff_stablyFree`, `negKHigh_iff_stablyFree`: for every `InvCat` `B`, the absorbing and
  the stably-free forms are equivalent at every level `k ≥ 1`.
* `negKOne_of_karDiagonalizable`: level `1` holds for every `InvCat` `B` whose idempotents on
  `C_ℤ(B)` are Kar-isomorphic to diagonal ones (`CZ.KarDiagonalizable`, Lemma D of
  `KarSwindle.lean`).
* **`negK_levelOne`**: under Theorem A (`KarDiagStatement`, `Model/NegK/KarDiagStatement.lean`),
  `NegKOne (finSuppFreeQG G T)` for all `G`, `T` (including infinite `T`).
* `negK_of_high`, `negKAll_of_high`: `NegK (finSuppFreeQG G T)` from Theorem A and `NegKHigh`.

**Stably free vs. absorbing.**  `NegKHighStablyFree B` (`(M, e) ⊕ F ≅ F'`, `k ≥ 2`) is equivalent
to `NegKHigh B` (`negKHigh_iff_stablyFree`, from `karAbsorbs_of_karStablyFree`: free objects of
`C_ℤ(A)` are absorbed by Lemma D, so `P ⊕ F ≅ F'` gives `P ⊕ (G ⊞ G') ≅ G ⊞ G'` for
`F ⊕ G ≅ G`, `F' ⊕ G' ≅ G'`).  So the remaining trusted input may be taken in the weaker
stably-free form, which is `K₋ₖ(B) = 0` for `k ≥ 2` literally (`[P] = [F'] - [F]` with
`[F] = [F'] = 0` by the swindle).

**Downstream wiring (module 22, `DecBij`).**  `lowerLModel` (`Model/Instance.lean`) takes
`hD : DecBijModel`; module 22 is to prove `DecBijModel` from `NegKAll`, i.e.
`∀ G T, NegK (finSuppFreeQG G T)`, through the Wall trick (`NegK.stablyFree`,
`NegKStablyFree.stablyFreeObjects`).  With this file it suffices to assume
`NegKHighAll := ∀ G T, NegKHigh (finSuppFreeQG G T)` (or the equivalent
`NegKHighStablyFreeAll`, `negKHighAll_iff_stablyFree`) together with Theorem A
(`KarDiagStatement`, being proved in `Model/NegK/KarDiag.lean`):
`negKAll_of_high : KarDiagStatement → NegKHighAll → NegKAll`.  Once
`KarDiagStatement` is proved, the hypothesis of `lowerLModel` becomes
`hK : NegKHighAll` (`blueprint/negK-proof.md` §8, step 2), i.e. "`K₋ₖ(ℚGᵢ) = 0` for `k ≥ 2` in
iterated bounded form".

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive

noncomputable section

/-! ### Splitting `NegK` by level -/

/-- Level `k = 1` of `NegK B`: every object `(M, e)` of `Kar C_ℤ(B)` is absorbed by a free
object, `(M, e) ⊕ F ≅ F`. -/
def NegKOne (B : InvCat) : Prop :=
  ∀ (M : B.czIter 1) (e : M ⟶ M), e ≫ e = e → ∃ F : B.czIter 1, KarAbsorbs e F

/-- **`NegKHigh`**: the statement of `NegK B` restricted to the levels `k ≥ 2`,
`K₋ₖ(B) = K₀(Kar C_ℤ^{∘k} B) = 0` for `k ≥ 2`. -/
def NegKHigh (B : InvCat) : Prop :=
  ∀ k : ℕ, 2 ≤ k → ∀ (M : B.czIter k) (e : M ⟶ M), e ≫ e = e →
    ∃ F : B.czIter k, KarAbsorbs e F

/-- The stably-free form of `NegKHigh` (`(M, e) ⊕ F ≅ F'`), equivalent to it
(`negKHigh_iff_stablyFree`). -/
def NegKHighStablyFree (B : InvCat) : Prop :=
  ∀ k : ℕ, 2 ≤ k → ∀ (M : B.czIter k) (e : M ⟶ M), e ≫ e = e →
    ∃ F F' : B.czIter k, KarStablyFree e F F'

/-- `NegK` from its levels `k ≥ 2` and its level `1`. -/
theorem NegK.of_high {B : InvCat} (hH : NegKHigh B) (h₁ : NegKOne B) : NegK B := fun k hk ↦ by
  rcases Nat.lt_or_ge k 2 with h | h
  · obtain rfl : k = 1 := by omega
    exact h₁
  · exact hH k h

/-- `NegK B` is exactly `NegKHigh B` together with level `1`. -/
theorem NegK.iff_high {B : InvCat} : NegK B ↔ NegKHigh B ∧ NegKOne B :=
  ⟨fun h ↦ ⟨fun k hk ↦ h k (by omega), h 1 le_rfl⟩, fun h ↦ NegK.of_high h.1 h.2⟩

/-- The form consumed by the Wall trick (`NegKStablyFree.stablyFreeObjects`). -/
theorem NegKStablyFree.of_high {B : InvCat} (hH : NegKHigh B) (h₁ : NegKOne B) :
    NegKStablyFree B :=
  (NegK.of_high hH h₁).stablyFree

/-! ### Stably free vs. absorbing -/

/-- At every level `k ≥ 1`, stably free Kar objects are absorbed: `(M, e) ⊕ F ≅ F'` gives
`(M, e) ⊕ H ≅ H` for a free `H` (Lemma D for free objects, `KarSwindle.lean`). -/
theorem exists_karAbsorbs_of_karStablyFree_czIter {B : InvCat} {k : ℕ} (hk : 1 ≤ k)
    {M F F' : B.czIter k} {e : M ⟶ M} (he : e ≫ e = e) (h : KarStablyFree e F F') :
    ∃ H : B.czIter k, KarAbsorbs e H := by
  obtain ⟨k, rfl⟩ : ∃ k', k = k' + 1 := ⟨k - 1, by omega⟩
  exact CZ.exists_karAbsorbs_of_karStablyFree (B := B.czIter k) he h

/-- **`NegK` is equivalent to its stably-free form** (the equivalence stated in `NegK.lean`). -/
theorem NegK.iff_stablyFree {B : InvCat} : NegK B ↔ NegKStablyFree B :=
  ⟨NegK.stablyFree, fun h k hk M e he ↦
    let ⟨_, _, hF⟩ := h k hk M e he
    exists_karAbsorbs_of_karStablyFree_czIter hk he hF⟩

/-- `NegKHigh` is equivalent to its stably-free form. -/
theorem negKHigh_iff_stablyFree {B : InvCat} : NegKHigh B ↔ NegKHighStablyFree B :=
  ⟨fun h k hk M e he ↦ let ⟨F, hF⟩ := h k hk M e he; ⟨F, F, hF⟩, fun h k hk M e he ↦
    let ⟨_, _, hF⟩ := h k hk M e he
    exists_karAbsorbs_of_karStablyFree_czIter (by omega) he hF⟩

/-! ### Level `1` from Theorem A -/

/-- Level `1` for every Kar-diagonalizable `B` (Lemma D, `KarSwindle.lean`). -/
theorem negKOne_of_karDiagonalizable {B : InvCat} (hB : CZ.KarDiagonalizable B) : NegKOne B :=
  fun M e he ↦ CZ.karAbsorbs_of_karDiagonalizable hB M e he

variable {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]

/-- Theorem A makes `finSuppFreeQG G T` Kar-diagonalizable: `(α, β)` is the Kar isomorphism. -/
theorem CZ.karDiagonalizable_of_karDiagStatement (hA : KarDiagStatement) (T : Set ℕ) :
    CZ.KarDiagonalizable (finSuppFreeQG G T) := fun X p hp ↦ by
  obtain ⟨b, hb⟩ := CZ.exists_propLE p
  obtain ⟨Q, d, α, β, hd, hαβ, hβα, hpα, hαd, hdβ, hβp, -, -⟩ := hA G T X p hp b hb
  exact ⟨Q, d, hd, ⟨⟨α, β, hpα, hαd, hdβ, hβp, hαβ, hβα⟩⟩⟩

/-- **`NegK` at level `1`** (`blueprint/negK-proof.md` §2.4, Corollary): under Theorem A, every
object of `Kar C_ℤ(finSuppFreeQG G T)` is absorbed by a free object, for all `G` and all
`T ⊆ ℕ`. -/
theorem negK_levelOne (hA : KarDiagStatement) (T : Set ℕ) : NegKOne (finSuppFreeQG G T) :=
  negKOne_of_karDiagonalizable (CZ.karDiagonalizable_of_karDiagStatement hA T)

/-- `NegK (finSuppFreeQG G T)` from Theorem A and the levels `k ≥ 2`. -/
theorem negK_of_high (hA : KarDiagStatement) {T : Set ℕ} (hH : NegKHigh (finSuppFreeQG G T)) :
    NegK (finSuppFreeQG G T) :=
  NegK.of_high hH (negK_levelOne hA T)

/-! ### Downstream wiring (module 22) -/

/-- The `NegK` input of module 22 (`DecBij`): `NegK (finSuppFreeQG G T)` for all `G`, `T`. -/
def NegKAll : Prop :=
  ∀ (G : ℕ → Type) [∀ i, Group (G i)] [∀ i, Fintype (G i)] (T : Set ℕ),
    NegK (finSuppFreeQG G T)

/-- **What module 22 needs** once Theorem A is proved: `NegKHigh (finSuppFreeQG G T)` for all
`G`, `T` (`blueprint/negK-proof.md` §8, step 2: `lowerLModel` takes
`hK : ∀ G T, NegKHigh (finSuppFreeQG G T)`). -/
def NegKHighAll : Prop :=
  ∀ (G : ℕ → Type) [∀ i, Group (G i)] [∀ i, Fintype (G i)] (T : Set ℕ),
    NegKHigh (finSuppFreeQG G T)

/-- **The reduction of the `NegK` input to `k ≥ 2`**: Theorem A and `NegKHighAll` give the
full `NegKAll` consumed by module 22. -/
theorem negKAll_of_high (hA : KarDiagStatement) (hH : NegKHighAll) : NegKAll :=
  fun G _ _ T ↦ negK_of_high hA (hH G T)

/-- `NegKHighAll` in the (equivalent, a priori weaker) stably-free form. -/
def NegKHighStablyFreeAll : Prop :=
  ∀ (G : ℕ → Type) [∀ i, Group (G i)] [∀ i, Fintype (G i)] (T : Set ℕ),
    NegKHighStablyFree (finSuppFreeQG G T)

lemma negKHighAll_iff_stablyFree : NegKHighAll ↔ NegKHighStablyFreeAll :=
  ⟨fun h G _ _ T ↦ negKHigh_iff_stablyFree.mp (h G T),
    fun h G _ _ T ↦ negKHigh_iff_stablyFree.mpr (h G T)⟩

/-- The reduction with the stably-free form of the input. -/
theorem negKAll_of_highStablyFree (hA : KarDiagStatement) (hH : NegKHighStablyFreeAll) :
    NegKAll :=
  negKAll_of_high hA (negKHighAll_iff_stablyFree.mpr hH)

/-- The stably-free form consumed by the Wall trick, for all `G`, `T`. -/
theorem negKStablyFreeAll_of_high (hA : KarDiagStatement) (hH : NegKHighAll)
    (G : ℕ → Type) [∀ i, Group (G i)] [∀ i, Fintype (G i)] (T : Set ℕ) :
    NegKStablyFree (finSuppFreeQG G T) :=
  (negKAll_of_high hA hH G T).stablyFree

end

end HSFormal.LTheory

end

end _Consolidated_003
