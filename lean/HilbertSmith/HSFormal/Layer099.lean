/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Layer092
public import HSFormal.Layer096

/-!
# `HSFormal.Layer099`

DAG-level consolidated bundle of 2 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HSFormal.LTheory.Model.CutHalf
section _Consolidated_001

@[expose] public section

/-!
# The two cut pairs with a common window boundary, and half-line vanishing
(lower L-theory model, module 22, part 7)

For an honest free `(N+1)`-dimensional Poincaré complex `P` over `C_ℤ(A)` (`N ≥ 0`):

* `CZ.exists_cutPairs`: there are `(N+1)`-dimensional Poincaré pairs `X⁻`, `X⁺` over `C_ℤ(A)`
  with **opposite boundaries** `∂X⁺ = -∂X⁻` (so `SymPair.union X⁻ X⁺` is defined), the interior
  of `X⁻` in the negative half-line, the interior of `X⁺` in the positive half-line, and the
  common boundary on **bounded** (window) objects, homotopy isometric to a complex over
  `C_ℤ^{bdd}(A)`.  They are the lower and upper cut pairs (`lowerPair`, `upperPair`) transported
  once more along the window equivalence of `exists_lowerPair_window` (`SymPair.transportBd`
  allows a different boundary complex): `lowerPairW`, `upperPairW`, `upperPairW_bd`.
* `CZ.cls_union_eq_zero_of_negHalf`/`_of_posHalf`: the union of two pairs all of whose chain
  objects (interiors and common boundary) lie in the negative (positive) half-line has class `0`
  in `Lconc (C_ℤ A) (N+1)`: it is the image of a complex over `C_{ℤ≤}(A)` (`SymPoincare.lift`),
  and `Lconc (C_{ℤ≤} A) = 0` by the Eilenberg swindle (`Lconc.czNeg_eq_zero`).  Window objects
  lie in both half-lines, so after the window transport the unions `X⁻ ∪ Z` with `Z` over the
  negative half-line (e.g. a reflected half of a line complex) vanish.

## Status of `DecBij` (module 22) after this file

Done (compiled): window category `≃ A` (`CutWindow`); threshold cuts, Thom complex Poincaré mod
bounded (`CutComplex`); truncation of raw boundaries (`CutTrunc`); lower pair with window
boundary (`CutBoundary`); complement chain map `j⁺` and gluing homotopy (`CutComplement`);
upper pair `X⁺` with relative structure `(-1)^N ι_U φ π_U`, Poincaré duality, boundary exactly
`-∂X⁻`, and `cutUnion = X⁻ ∪ X⁺` (`CutUpper`); window transports and half-line vanishing (this
file); outer two-out-of-three for Kar ladders (`KarTwoOutOfThree`).

Remaining, in order:
1. *`cutUnion ≃ ±P` (homotopy isometry).*  The comparison is `g = desc u α (e.g H)` on
   `Cone(u)`, `u = (j⁻, j⁺)` truncated by `c = truncIdem`, with `α = (φ q^*, -ι_S)` and `H` the
   gluing homotopy (`glueHomotopy`); it is a Kar equivalence by `isKarEquiv_middle` on the ladder
   `S ⟶ Cone(u) ⟶ Cone(j⁻)` over `S ⟶ C ⟶ T` (right map `coneπ ∘ coneMap c 1`).  For the
   structure, replace `δφZ` by `Hns` (`relTopDiffHomotopy`, as in `relDualityδφZHomotopy`) and
   push `relTop Hns = ι_W δφ⁻ ι_W^* + (K'^*(-φ_B)β' + c'^*φ_B K') + ι_Y δφ⁺ ι_Y^*` along `g`:
   `g ι_W = φ q^*`, `g ι_Y = -ι_S`, `g K' = c H`.  Before truncation the three terms give the
   `E⊗E`, mixed and `U⊗U` blocks of `φ` (the `U⊗U` block is `(-1)^N π_U ι_U φ π_U ι_U`, so the
   expected answer is `cutUnion ≃ (-1)^N P`); the truncation contributes the terms of
   `W : c^* ∂φ c ≃ ∂φ` (`RawPair.bdW`) in `δφ⁻ = j⁻ W j⁻^*`, `δφ⁺ + j⁺ W j⁺^*` and
   `φ_B = c^* ∂φ c`, which cancel up to the homotopy `W` conjugated by `H`, `j⁻`, `j⁺`.
   (Not done: the components of `W`, built from `cancelHomotopy` of the two `KarCancel` steps,
   make this a long but finite computation.)
2. *Relation (R)* `[Y ∪ Z] - [Y' ∪ Z] = [Y ∪ Y'.neg]` (needs gluing a triad along a face;
   `Triads` has `TriadOn`, faces, `cylinder`, `ofRel`, `RelCobordant`, but no gluing).
3. *Line cut* (needs `LineComplex`/`FreeLine`): cut `L.freeSym Q` at `t_r = r`; its lower
   boundary is homotopy isometric to `±(Q at 0)`; the sign is the boundary-pair sign `(-1)^N`
   (`LiftingPair.bdPair_isometric`) times the line signs (`s_N = +1` for `X ⊗ ℝ`, `t_N = -1` for
   its quotient, `LineNatural.pair_toQuot`); not computed.
4. With 1–3: surjectivity `[P] = ±[L Q]` via `[P] - [L Q] = [X⁻ ∪ L⁻.neg] + [L⁺.neg ∪ X⁺]` and
   `cls_union_eq_zero_of_negHalf/_of_posHalf`; injectivity by the relative cut of a free
   null-cobordism (`BoundaryConstructionRel` + triads); then `dec_bij`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber

noncomputable section

namespace CZ

variable {A : InvCat} {N : ℤ}

/-! ### Objects of cones, sums and unions in an additive subcategory -/

section Objects

variable (U : ObjectProperty A.cz) [IsAdditiveSub U]

lemma cone_X_mem {K L : ChainComplex A.cz ℤ} (f : K ⟶ L) (hK : ∀ r, U (K.X r))
    (hL : ∀ r, U (L.X r)) (r : ℤ) : U ((cone f).X r) :=
  U.prop_of_iso (XIsoBiprod f r (r - 1) (by simp only [ComplexShape.down_Rel, sub_add_cancel])).symm
    (IsAdditiveSub.biprod_mem _ (BinaryBiproduct.isBilimit _ _) (hK _) (hL _))

lemma sumComplex_X_mem {K L : ChainComplex A.cz ℤ} (b : ∀ r, BinaryBicone (K.X r) (L.X r))
    (hb : ∀ r, (b r).IsBilimit) (hK : ∀ r, U (K.X r)) (hL : ∀ r, U (L.X r)) (r : ℤ) :
    U ((sumComplex b).X r) :=
  IsAdditiveSub.biprod_mem _ (hb r) (hK r) (hL r)

lemma PairOn.cast_D {J : StrictInvolution A.cz} {P Q : SymPoincare J N} (h : P = Q)
    (T : PairOn P) : (h ▸ T).D = T.D := by
  subst h; rfl

/-- The chain objects of a union lie in `U` if those of both interiors and of the boundary do. -/
lemma union_X_mem (X Y : SymPair A.cz.inv N) (h : Y.bd = X.bd.neg)
    (hX : ∀ r, U (X.D.X r)) (hY : ∀ r, U (Y.D.X r)) (hB : ∀ r, U (X.bd.C.X r)) (r : ℤ) :
    U ((SymPair.union X Y h).C.X r) := by
  refine cone_X_mem U _ hB (fun r ↦ sumComplex_X_mem U _ (fun _ ↦ BinaryBiproduct.isBilimit _ _)
    hX (fun r ↦ ?_) r) r
  change U ((h ▸ Y.toPairOn).D.X r)
  rw [PairOn.cast_D]
  exact hY r

end Objects

/-- A closed complex over `C_ℤ(A)` with all chain objects in the negative half-line has class
`0` (Eilenberg swindle on `C_{ℤ≤}(A)`). -/
theorem cls_eq_zero_of_negHalf {M : ℤ} (P : SymPoincare A.cz.inv M)
    (h : ∀ r, negHalf A (P.C.X r)) : Lconc.cls P = 0 := by
  have e : P = (P.lift h).map (A.cz.subIncl (negHalf A)) := rfl
  have h0 : (Lconc.cls (P.lift h) : Lconc A.czNeg M) = 0 := Lconc.czNeg_eq_zero A _
  rw [e, ← Lconc.map_cls, h0, map_zero]

/-- A closed complex over `C_ℤ(A)` with all chain objects in the positive half-line has class
`0`. -/
theorem cls_eq_zero_of_posHalf {M : ℤ} (P : SymPoincare A.cz.inv M)
    (h : ∀ r, posHalf A (P.C.X r)) : Lconc.cls P = 0 := by
  have e : P = (P.lift h).map (A.cz.subIncl (posHalf A)) := rfl
  have h0 : (Lconc.cls (P.lift h) : Lconc A.czPos M) = 0 := Lconc.czPos_eq_zero A _
  rw [e, ← Lconc.map_cls, h0, map_zero]

/-- **Half-line vanishing for unions**: the union of two pairs whose interiors and common
boundary lie in the negative half-line is `0` in `Lconc (C_ℤ A) (N+1)`. -/
theorem cls_union_eq_zero_of_negHalf (X Y : SymPair A.cz.inv N) (h : Y.bd = X.bd.neg)
    (hX : ∀ r, negHalf A (X.D.X r)) (hY : ∀ r, negHalf A (Y.D.X r))
    (hB : ∀ r, negHalf A (X.bd.C.X r)) : Lconc.cls (SymPair.union X Y h) = 0 :=
  cls_eq_zero_of_negHalf _ (union_X_mem _ X Y h hX hY hB)

/-- **Half-line vanishing for unions**, positive half-line. -/
theorem cls_union_eq_zero_of_posHalf (X Y : SymPair A.cz.inv N) (h : Y.bd = X.bd.neg)
    (hX : ∀ r, posHalf A (X.D.X r)) (hY : ∀ r, posHalf A (Y.D.X r))
    (hB : ∀ r, posHalf A (X.bd.C.X r)) : Lconc.cls (SymPair.union X Y h) = 0 :=
  cls_eq_zero_of_posHalf _ (union_X_mem _ X Y h hX hY hB)

/-! ### The two cut pairs over a common window boundary -/

namespace CutData

variable {P : SymPoincare A.cz.inv (N + 1)} {D : CutData P} (S : D.Sec) (hp : P.p = 𝟙 _)
  (hN : 0 ≤ N) {Q : SymPoincare A.czBdd.inv N}
  (e : (lowerPair S hp hN).bd.HomotopyIsometry (Q.map (A.cz.subIncl (bdd A))))

/-- The lower cut pair with its boundary transported to the window complex. -/
def lowerPairW : SymPair A.cz.inv N :=
  (lowerPair S hp hN).transportBd e.toKarHtpyEquiv (Q.map (A.cz.subIncl (bdd A))).p_idem
    (Q.map (A.cz.subIncl (bdd A))).support

/-- The upper cut pair with its boundary transported to the window complex (along the same
equivalence). -/
def upperPairW : SymPair A.cz.inv N :=
  (upperPair S hp hN).transportBd e.toKarHtpyEquiv (Q.map (A.cz.subIncl (bdd A))).p_idem
    (Q.map (A.cz.subIncl (bdd A))).support

theorem upperPairW_bd : (upperPairW S hp hN e).bd = (lowerPairW S hp hN e).bd.neg :=
  SymPoincare.ext_of_φ rfl HEq.rfl (heq_of_eq (by
    simp [upperPairW, lowerPairW, SymPair.transportBd, SymPoincare.transport, upperPair,
      lowerPair, rawUpperPair, RawPair.transportBd, RawPair.bdTransport]
    rfl))

lemma lowerPairW_D_negHalf (r : ℤ) : negHalf A ((lowerPairW S hp hN e).D.X r) :=
  lowerPair_D_negHalf S hp hN r

lemma upperPairW_D_posHalf (r : ℤ) : posHalf A ((upperPairW S hp hN e).D.X r) :=
  upperPair_D_posHalf S hp hN r

lemma lowerPairW_bd_bdd (r : ℤ) : bdd A ((lowerPairW S hp hN e).bd.C.X r) :=
  (Q.C.X r).property

/-- The window boundary is homotopy isometric to `Q`. -/
def lowerPairW_bdIsometry :
    (lowerPairW S hp hN e).bd.HomotopyIsometry (Q.map (A.cz.subIncl (bdd A))) :=
  ((lowerPair S hp hN).bd.transportIsometry _ _ e.toKarHtpyEquiv).symm.trans e

end CutData

/-- **Algebraic transversality for honest free complexes over `C_ℤ(A)`** (the half of the
`DecBij` input that needs neither the line complex nor triads): every honest free
`(N+1)`-dimensional Poincaré complex `P` over `C_ℤ(A)` (`N ≥ 0`) admits `(N+1)`-dimensional
Poincaré pairs `X⁻`, `X⁺` with **opposite boundaries** `∂X⁺ = -∂X⁻`, interiors in the negative
resp. positive half-line, and common boundary on bounded objects, homotopy isometric to a
complex over `C_ℤ^{bdd}(A)` (`≃ A`, `Lconc.czBddEquiv`).  (The cut pairs; that `P` is homotopy
isometric to `X⁻ ∪ X⁺` is not proved here.) -/
theorem exists_cutPairs (hN : 0 ≤ N) (P : SymPoincare A.cz.inv (N + 1)) (hp : P.p = 𝟙 _) :
    ∃ (X Y : SymPair A.cz.inv N) (_ : Y.bd = X.bd.neg) (Q : SymPoincare A.czBdd.inv N),
      (∀ r, negHalf A (X.D.X r)) ∧ (∀ r, posHalf A (Y.D.X r)) ∧ (∀ r, bdd A (X.bd.C.X r)) ∧
      Nonempty (X.bd.HomotopyIsometry (Q.map (A.cz.subIncl (bdd A)))) := by
  obtain ⟨ψ, -, ⟨H⟩, -⟩ := P.poincare
  obtain ⟨b₁, hb₁⟩ := exists_bound_family (X := fun r ↦ P.C.X r) (Y := fun r ↦ P.C.X (r - 1))
    (fun r ↦ P.C.d r (r - 1)) (Finset.Icc 1 (N + 1)) fun r hr ↦ by
      simp only [Finset.mem_Icc, not_and_or, not_le] at hr
      rcases hr with hr | hr
      · exact (isZero_X_of_p_eq_id hp (by omega)).eq_of_tgt _ _
      · exact (isZero_X_of_p_eq_id hp (by omega)).eq_of_src _ _
  obtain ⟨b₂, hb₂⟩ := exists_bound_family
    (X := fun r ↦ (dualComplex A.cz.inv (N + 1) P.C).X r) (Y := fun r ↦ P.C.X r)
    (fun r ↦ P.φ.f r) (Finset.Icc 0 (N + 1)) fun r hr ↦ by
      simp only [Finset.mem_Icc, not_and_or, not_le] at hr
      exact (isZero_X_of_p_eq_id hp (by omega)).eq_of_tgt _ _
  obtain ⟨b₃, hb₃⟩ := exists_propLE (ψ.f 0)
  obtain ⟨b₄, hb₄⟩ := exists_propLE (H.hom 0 1)
  set b := b₁ + b₂ + b₃ + b₄ with hb
  let D : CutData P :=
    { b := b
      t := fun r ↦ r * b
      hd := fun r ↦ (hb₁ r).mono (by omega)
      hφ := fun r ↦ (hb₂ r).mono (by omega)
      ht := fun r ↦ le_of_eq (by ring)
      hp := fun r ↦ Or.inl (by rw [hp, id_f]) }
  let S : D.Sec :=
    { ψ := ψ
      H := H
      hψ := hb₃.mono (show b₃ ≤ b by omega)
      hH := hb₄.mono (show b₄ ≤ b by omega)
      ht := by
        change 0 * (b : ℤ) + b ≤ (N + 1 - 0) * b
        nlinarith [(Nat.cast_nonneg b : (0 : ℤ) ≤ b)] }
  obtain ⟨Q, ⟨e⟩⟩ := CutData.exists_lowerPair_window S hp hN
  exact ⟨_, _, CutData.upperPairW_bd S hp hN e, Q, CutData.lowerPairW_D_negHalf S hp hN e,
    CutData.upperPairW_D_posHalf S hp hN e, CutData.lowerPairW_bd_bdd S hp hN e,
    ⟨CutData.lowerPairW_bdIsometry S hp hN e⟩⟩

end CZ

end

end HSFormal.LTheory

end

end _Consolidated_001

-- Source: HSFormal.LTheory.Model.UnionRelTurn
section _Consolidated_002

@[expose] public section

/-!
# The U-turn: unions with `Z ⊕ -Z` and with the cylinder are cobordant

For a Poincaré pair `X` with boundary `Q = B ⊕ -B` and a pair `Z` with boundary `-B`, let
`W₀ = Z ⊕ -Z` (a pair on `-Q`, `UTurn.uturn`) and `Cyl = -(B × I)` (the cylinder of the identity of
`B`, also a pair on `-Q`, `UTurn.cyl`).  Then

  `X ∪ W₀ ⊔ -(X ∪ Cyl)` bounds `W' = D_X ∪_{C_Q} D_Z`  (`UTurn.nullCobordant`),

the union of `X × I` with the U-turn `Z × I` (a triad from `Z ⊕ -Z` to `Cyl`) along `Q × I`.  The
boundary map is `f_a ⊕ f_b` with `f_a = 1 ∪ (1, fold)`, `f_b = 1 ∪ (1, j_Z)`; it kills the union
structures exactly (the relative structure is `0`).  It is degreewise split surjective with kernel
`K = Cone(C_Q ⟶ D_X ⊕ D_Z ⊕ C_B)` (`UTurn.split`), so the relative duality map factors through
`λ = t^* φ j : K^{N+1-*} ⟶ W'` (P2, `KarSplit.isKarEquiv_relDuality`), after replacing the union
structures by their transposes (`Union.phiT`, `Union.unionPhiTHomotopy`).  `λ` is a Kar
equivalence by two-out-of-three on the ladder

  `0 ⟶ B'^{N+1-*} ⟶ K^{N+1-*} ⟶ D_X^{N+1-*} ⟶ 0`  over  `0 ⟶ D_Z ⟶ W' ⟶ Cone(j_X) ⟶ 0`

with outer maps `c^* Ψ_Z` (`c : Cone(j_Z) ≃ B' = Cone(C_Q ⟶ D_Z ⊕ C_B)`) and `TΨ_X`.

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

namespace UTurn

open _root_.HSFormal.LTheory.Union

variable {B : SymPoincare J N} (b : ∀ r, BinaryBicone (B.C.X r) (B.C.X r))

/-- `Q = B ⊕ -B`. -/
abbrev Q : SymPoincare J N := B.sum B.neg b

/-! ### The two pairs on `-Q` -/

variable (Z : PairOn B.neg)

/-- `-Z`, a pair on `--B`. -/
abbrev Zn : PairOn B.neg.neg := Z.toPair.neg.toPairOn

/-- `j_Z`, typed on `C_B`. -/
def kZ : B.C ⟶ Z.D := Z.j

omit [HasBinaryBiproducts V] [HasFiniteBiproducts V] in
lemma sum_neg_φ : (B.neg.sum B.neg.neg b).φ = (Q b).neg.φ := by
  simp only [SymPoincare.sum, SymPoincare.neg_C, SymPoincare.neg_p, SymPoincare.neg_φ, neg_comp,
      comp_neg, neg_neg, neg_add_rev]
  abel

omit [HasFiniteBiproducts V] in
lemma relDuality_congr {C D : ChainComplex V ℤ} {j : C ⟶ D} {φ₁ φ₂ : dualComplex J N C ⟶ C}
    (h : φ₁ = φ₂) (H : Homotopy (dualHom J N j ≫ φ₁ ≫ j) 0)
    (e : dualHom J N j ≫ φ₁ ≫ j = dualHom J N j ≫ φ₂ ≫ j) :
    relDuality (homotopyCongr H e rfl) = relDuality H := by
  subst h; rfl

/-- `W₀ = Z ⊕ -Z` as a pair on `-Q = -(B ⊕ -B)`. -/
@[implicit_reducible]
def uturn : PairOn (Q b).neg where
  D := PairSum.D Z (Zn Z)
  pD := PairSum.pD Z (Zn Z)
  pD_idem := PairSum.pD_idem Z (Zn Z)
  support := PairSum.pD_support Z (Zn Z)
  j := PairSum.j Z (Zn Z) b
  j_kar := PairSum.j_kar Z (Zn Z) b
  δφ := homotopyCongr (PairSum.δφ Z (Zn Z) b) (by rw [sum_neg_φ]) rfl
  δφ_kar := PairSum.δφ_kar Z (Zn Z) b
  symm := PairSum.δφ_symm Z (Zn Z) b
  poincare := (PairSum.poincare Z (Zn Z) b).of_eq (relDuality_congr (sum_neg_φ b) _ _).symm

variable [Linear ℚ V]

/-- The cylinder `-(B × I)` as a pair on `-Q`. -/
abbrev cyl : PairOn (Q b).neg :=
  ((SymPoincare.HomotopyIsometry.refl B).cylinder b).neg.toPairOn

/-- The boundary map `(x, y) ↦ p x + p y` of the cylinder, typed on `C_Q`. -/
def cJ : (Q b).C ⟶ B.C := sumFst b ≫ B.p + sumSnd b ≫ B.p

omit [HasFiniteBiproducts V] in
lemma cyl_j : (cyl b).j = cJ b := rfl

omit [HasFiniteBiproducts V] in
lemma cyl_pD : (cyl b).pD = B.p := rfl

omit [HasFiniteBiproducts V] in
lemma cyl_δφ_hom (a c : ℤ) : (cyl b).δφ.hom a c = 0 := by
  change (-1 : ℤ) • ((SymPoincare.HomotopyIsometry.refl B).cylδφ b).hom a c = 0
  rw [SymPoincare.HomotopyIsometry.cylδφ_hom]
  simp [SymPoincare.HomotopyIsometry.cylHomotopy, symmHomotopy_hom, karHomotopy,
    transposeHomFamily, Homotopy.ofEq, Homotopy.compRight]

/-! ### The unions and the null-cobordism `W' = D_X ∪_{C_Q} D_Z` -/

variable {b} (X : PairOn (Q b))

/-- `U_a = X ∪ (Z ⊕ -Z)`. -/
abbrev Ua : SymPoincare J (N + 1) := X.union (uturn b Z)

/-- `U_b = X ∪ Cyl`. -/
abbrev Ub : SymPoincare J (N + 1) := X.union (cyl b)

/-- The bicones of `D_X ⊕ D_Z`. -/
abbrev bW (r : ℤ) : BinaryBicone (X.D.X r) (Z.D.X r) := BinaryBiproduct.bicone _ _

/-- `D_X ⊕ D_Z`. -/
abbrev SW : ChainComplex V ℤ := sumComplex (bW Z X)

/-- `w = (β, c j_Z) : C_Q ⟶ D_X ⊕ D_Z`. -/
def w : (Q b).C ⟶ SW Z X :=
  Glue.β (σ (Q b)) X ≫ sumInl (bW Z X) + (cJ b ≫ kZ Z) ≫ sumInr (bW Z X)

/-- **The null-cobordism** `W' = Cone(w) = D_X ∪_{C_Q} D_Z`. -/
abbrev W' : ChainComplex V ℤ := cone (w Z X)

/-- The idempotent `p_X ⊕ p_Z` of `D_X ⊕ D_Z`. -/
def pSW : SW Z X ⟶ SW Z X :=
  sumFst (bW Z X) ≫ X.pD ≫ sumInl (bW Z X) + sumSnd (bW Z X) ≫ Z.pD ≫ sumInr (bW Z X)

omit [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma B_p_kZ : B.p ≫ kZ Z = kZ Z := Z.p_comp_j

omit [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma kZ_pD : kZ Z ≫ Z.pD = kZ Z := Z.j_comp_pD

omit [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma B_p_kZ_f (r : ℤ) : B.p.f r ≫ (kZ Z).f r = (kZ Z).f r := by rw [← comp_f, B_p_kZ]

omit [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma kZ_pD_f (r : ℤ) : (kZ Z).f r ≫ Z.pD.f r = (kZ Z).f r := by rw [← comp_f, kZ_pD]

omit [HasBinaryBiproducts V] [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc]
lemma Qp_cJ : (Q b).p ≫ cJ b = cJ b := by
  simp only [SymPoincare.neg_C, cJ, comp_add, add_comp, assoc, sumInl_sumFst_assoc,
      SymPoincare.p_idem, sumInr_sumFst_assoc, zero_comp, comp_zero, add_zero, sumInl_sumSnd_assoc,
      sumInr_sumSnd_assoc, zero_add]

omit [Linear ℚ V] in
lemma w_comm : (Q b).p ≫ w Z X = w Z X ≫ pSW Z X := by
  have h₁ : (Q b).p ≫ Glue.β (σ (Q b)) X = Glue.β (σ (Q b)) X := by
    rw [β_eq, ← assoc, (Q b).p_idem]
  have h₂ : Glue.β (σ (Q b)) X ≫ X.pD = Glue.β (σ (Q b)) X := by rw [β_eq, assoc, X.j_comp_pD]
  rw [w, comp_add, reassoc_of% h₁, assoc (cJ b), Qp_cJ_assoc]
  simp only [comp_add, add_comp, assoc, pSW, sumInl_sumFst_assoc, sumInl_sumSnd_assoc,
    sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero, add_zero, zero_add,
    reassoc_of% h₂, kZ_pD_assoc]

/-- The idempotent of `W'`. -/
abbrev pW : W' Z X ⟶ W' Z X := coneMap (Q b).p (pSW Z X) (w_comm Z X)

/-! ### The boundary map `f_a ⊕ f_b : U_a ⊕ U_b ⟶ W'` -/

/-- The second projection `D_Z ⊕ D_Z ⟶ D_Z`, typed on `D_Z`. -/
def sndD : PairSum.D Z (Zn Z) ⟶ Z.D := sumSnd (PairSum.bD Z (Zn Z))

/-- The fold `(e₁, e₂) ↦ p e₁ + p e₂ : D_Z ⊕ D_Z ⟶ D_Z`. -/
def fold : PairSum.D Z (Zn Z) ⟶ Z.D := (sumFst (PairSum.bD Z (Zn Z)) + sndD Z) ≫ Z.pD

omit [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma inl_fold : sumInl (PairSum.bD Z (Zn Z)) ≫ fold Z = Z.pD := by
  simp only [fold, sndD, add_comp, comp_add, sumInl_sumFst_assoc, sumInl_sumSnd_assoc, zero_comp,
      add_zero]

omit [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma inr_fold : sumInr (PairSum.bD Z (Zn Z)) ≫ fold Z = Z.pD := by
  simp only [fold, sndD, add_comp, comp_add, sumInr_sumFst_assoc, zero_comp, sumInr_sumSnd_assoc,
      zero_add]

omit [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma inl_fold_f (r : ℤ) : (sumInl (PairSum.bD Z (Zn Z))).f r ≫ (fold Z).f r = Z.pD.f r := by
  rw [← comp_f, inl_fold]

omit [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma inr_fold_f (r : ℤ) : (sumInr (PairSum.bD Z (Zn Z))).f r ≫ (fold Z).f r = Z.pD.f r := by
  rw [← comp_f, inr_fold]

omit [Linear ℚ V] in
lemma j_fold : (uturn b Z).j ≫ fold Z = cJ b ≫ kZ Z := by
  have h : B.p ≫ Z.j = Z.j := Z.p_comp_j
  simp only [SymPoincare.neg_C, uturn, PairSum.j, Double.Xn_j, SymPoincare.sum_φ,
      SymPoincare.neg_φ, add_comp, assoc, inl_fold, PairOn.j_comp_pD, inr_fold, cJ, kZ, h]

/-- `(y, e₁, e₂) ↦ (p y, fold(e₁, e₂))`. -/
def na : Glue.S X (uturn b Z) ⟶ SW Z X :=
  sumFst (Glue.bS X (uturn b Z)) ≫ X.pD ≫ sumInl (bW Z X) +
    sumSnd (Glue.bS X (uturn b Z)) ≫ fold Z ≫ sumInr (bW Z X)

/-- `(y, c) ↦ (p y, j_Z c)`. -/
def nb : Glue.S X (cyl b) ⟶ SW Z X :=
  sumFst (Glue.bS X (cyl b)) ≫ X.pD ≫ sumInl (bW Z X) +
    sumSnd (Glue.bS X (cyl b)) ≫ kZ Z ≫ sumInr (bW Z X)

omit [Linear ℚ V] in
lemma β_pD : Glue.β (σ (Q b)) X ≫ X.pD = Glue.β (σ (Q b)) X := by rw [β_eq, assoc, X.j_comp_pD]

omit [Linear ℚ V] in
lemma Qp_β : (Q b).p ≫ Glue.β (σ (Q b)) X = Glue.β (σ (Q b)) X := by
  rw [β_eq, ← assoc, (Q b).p_idem]

omit [Linear ℚ V] in
lemma Qp_w : (Q b).p ≫ w Z X =
    Glue.β (σ (Q b)) X ≫ sumInl (bW Z X) + cJ b ≫ kZ Z ≫ sumInr (bW Z X) := by
  rw [w, comp_add, reassoc_of% (Qp_β X), assoc (cJ b), Qp_cJ_assoc]

omit [Linear ℚ V] in
lemma na_comm : (Q b).p ≫ w Z X = Glue.u (σ (Q b)) X (uturn b Z) ≫ na Z X := by
  rw [Qp_w]
  simp only [Glue.u, na, comp_add, add_comp, assoc, sumInl_sumFst_assoc, sumInl_sumSnd_assoc,
    sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero, add_zero, zero_add,
    reassoc_of% (β_pD X), Glue.jY]
  rw [← assoc (uturn b Z).j, j_fold, assoc]

lemma nb_comm : (Q b).p ≫ w Z X = Glue.u (σ (Q b)) X (cyl b) ≫ nb Z X := by
  rw [Qp_w]
  simp only [Glue.u, nb, comp_add, add_comp, assoc, sumInl_sumFst_assoc, sumInl_sumSnd_assoc,
    sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero, add_zero, zero_add,
    reassoc_of% (β_pD X), Glue.jY, cyl_j]

/-- `f_a : X ∪ (Z ⊕ -Z) ⟶ W'`, the identity on `ΣC_Q ⊕ D_X` and the fold on `D_Z ⊕ D_Z`. -/
def fa : Glue.U (σ (Q b)) X (uturn b Z) ⟶ W' Z X := coneMap (Q b).p (na Z X) (na_comm Z X)

/-- `f_b : X ∪ Cyl ⟶ W'`, the identity on `ΣC_Q ⊕ D_X` and `j_Z` on `C_B`. -/
def fb : Glue.U (σ (Q b)) X (cyl b) ⟶ W' Z X := coneMap (Q b).p (nb Z X) (nb_comm Z X)

omit [Linear ℚ V] in
lemma pS_na : Glue.pS X (uturn b Z) ≫ na Z X ≫ pSW Z X = na Z X := by
  ext r : 1
  apply biprod.hom_ext'
  · simp only [sumComplex_X, Glue.pS, na, pSW, comp_add, add_comp, assoc, sumInl_sumFst_assoc,
      PairOn.pD_idem'_assoc, sumInr_sumFst_assoc, zero_comp, comp_zero, add_zero,
      sumInl_sumSnd_assoc, sumInr_sumSnd_assoc, zero_add, add_f_apply, comp_f, sumFst_f,
      BinaryBiproduct.bicone_fst, sumInl_f, BinaryBiproduct.bicone_inl, sumSnd_f,
      BinaryBiproduct.bicone_snd, sumInr_f, BinaryBiproduct.bicone_inr, BinaryBicone.inl_fst_assoc,
      BinaryBicone.inl_snd_assoc]
  · simp only [Glue.pS, na, pSW, comp_f, add_f_apply, comp_add, add_comp, assoc]
    apply biprod.hom_ext' <;>
      simp [uturn, fold, sndD, PairSum.pD, comp_add, add_comp]

omit [HasFiniteBiproducts V] in
lemma pS_nb : Glue.pS X (cyl b) ≫ nb Z X ≫ pSW Z X = nb Z X := by
  ext r : 1
  apply biprod.hom_ext' <;> simp [Glue.pS, nb, pSW, cyl_pD]

omit [Linear ℚ V] in
lemma fa_kar : Glue.pU (σ (Q b)) X (uturn b Z) ≫ fa Z X ≫ pW Z X = fa Z X := by
  simp only [fa, coneMap_comp]
  exact coneMap_ext' _ _ (by simp) (pS_na Z X)

lemma fb_kar : Glue.pU (σ (Q b)) X (cyl b) ≫ fb Z X ≫ pW Z X = fb Z X := by
  simp only [fb, coneMap_comp]
  exact coneMap_ext' _ _ (by simp) (pS_nb Z X)

/-! #### Pushforwards along `f_a`, `f_b` -/

/-- The common pushforward `p_Q ≫ inlX` of the cone homotopies. -/
def Kw (x y : ℤ) : (Q b).C.X x ⟶ (W' Z X).X y :=
  if h : (ComplexShape.down ℤ).Rel y x then (Q b).p.f x ≫ inlX (w Z X) x y h else 0

omit [Linear ℚ V] in
lemma K'_fa (x y : ℤ) :
    (Glue.K' (σ (Q b)) X (uturn b Z)).hom x y ≫ (fa Z X).f y = Kw Z X x y := by
  by_cases h : (ComplexShape.down ℤ).Rel y x
  · rw [K'_hom_eq _ _ _ _ h, Kw, dite_eq_left h, fa, inlX_coneMap_f]
  · rw [K'_hom_eq_zero _ _ _ _ h, Kw, dite_eq_right h, zero_comp]

lemma K'_fb (x y : ℤ) :
    (Glue.K' (σ (Q b)) X (cyl b)).hom x y ≫ (fb Z X).f y = Kw Z X x y := by
  by_cases h : (ComplexShape.down ℤ).Rel y x
  · rw [K'_hom_eq _ _ _ _ h, Kw, dite_eq_left h, fb, inlX_coneMap_f]
  · rw [K'_hom_eq_zero _ _ _ _ h, Kw, dite_eq_right h, zero_comp]

/-- `ι_X : D_X ⟶ W'`. -/
abbrev ιX : X.D ⟶ W' Z X := sumInl (bW Z X) ≫ inr (w Z X)

/-- `ι_Z : D_Z ⟶ W'`. -/
abbrev ιZ : Z.D ⟶ W' Z X := sumInr (bW Z X) ≫ inr (w Z X)

omit [Linear ℚ V] in
lemma ιW_fa : Glue.ιW (σ (Q b)) X (uturn b Z) ≫ fa Z X = X.pD ≫ ιX Z X := by
  rw [Glue.ιW, assoc, fa, Glue.inr_coneMap, ← assoc, na]
  simp only [comp_add, sumInl_sumFst_assoc, sumInl_sumSnd_assoc, zero_comp, add_zero,
      SymPoincare.neg_C, assoc]

lemma ιW_fb : Glue.ιW (σ (Q b)) X (cyl b) ≫ fb Z X = X.pD ≫ ιX Z X := by
  rw [Glue.ιW, assoc, fb, Glue.inr_coneMap, ← assoc, nb]
  simp only [comp_add, sumInl_sumFst_assoc, sumInl_sumSnd_assoc, zero_comp, add_zero,
      SymPoincare.neg_C, assoc]

omit [Linear ℚ V] in
lemma ιY_fa : Glue.ιY (σ (Q b)) X (uturn b Z) ≫ fa Z X = fold Z ≫ ιZ Z X := by
  rw [Glue.ιY, assoc, fa, Glue.inr_coneMap, ← assoc, na]
  simp only [comp_add, sumInr_sumFst_assoc, zero_comp, sumInr_sumSnd_assoc, zero_add,
      SymPoincare.neg_C, assoc]

lemma ιY_fb : Glue.ιY (σ (Q b)) X (cyl b) ≫ fb Z X = kZ Z ≫ ιZ Z X := by
  rw [Glue.ιY, assoc, fb, Glue.inr_coneMap, ← assoc, nb]
  simp only [comp_add, sumInr_sumFst_assoc, zero_comp, sumInr_sumSnd_assoc, zero_add,
      SymPoincare.neg_C, assoc]

omit [Linear ℚ V] in
lemma β'_fa : Glue.β' (σ (Q b)) X (uturn b Z) ≫ fa Z X = Glue.β (σ (Q b)) X ≫ ιX Z X := by
  rw [Glue.β', assoc, ιW_fa, ← assoc, β_pD]

lemma β'_fb : Glue.β' (σ (Q b)) X (cyl b) ≫ fb Z X = Glue.β (σ (Q b)) X ≫ ιX Z X := by
  rw [Glue.β', assoc, ιW_fb, ← assoc, β_pD]

omit [Linear ℚ V] in
lemma c'_fa : Glue.c' (σ (Q b)) X (uturn b Z) ≫ fa Z X = cJ b ≫ kZ Z ≫ ιZ Z X := by
  rw [Glue.c', assoc, ιY_fa, Glue.jY, ← assoc, j_fold, assoc]

lemma c'_fb : Glue.c' (σ (Q b)) X (cyl b) ≫ fb Z X = cJ b ≫ kZ Z ≫ ιZ Z X := by
  rw [Glue.c', assoc, ιY_fb, Glue.jY, cyl_j]

omit [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma star_fold_star_inl (m : ℤ) : J.star ((fold Z).f m) ≫
    J.star ((sumInl (PairSum.bD Z (Zn Z))).f m) = J.star (Z.pD.f m) := by
  rw [← J.star_comp, inl_fold_f]

omit [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma star_fold_star_inr (m : ℤ) : J.star ((fold Z).f m) ≫
    J.star ((sumInr (PairSum.bD Z (Zn Z))).f m) = J.star (Z.pD.f m) := by
  rw [← J.star_comp, inr_fold_f]

omit [Linear ℚ V] in
lemma fold_δφ_fold (x y : ℤ) :
    J.star ((fold Z).f (N - x)) ≫ (uturn b Z).δφ.hom x y ≫ (fold Z).f y = 0 := by
  simp only [uturn, homotopyCongr_hom, PairSum.δφ_hom, Homotopy.compLeft_hom,
    Homotopy.compRight_hom, dualHom_f, comp_add, add_comp, assoc, inl_fold_f, inr_fold_f,
    star_fold_star_inl_assoc, star_fold_star_inr_assoc, Double.Xn_δφ_hom, neg_comp, comp_neg,
    Double.star_pD_δφ_pD]
  exact add_neg_cancel _

section Push

variable {U : ChainComplex V ℤ} (f : U ⟶ W' Z X)

end Push

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma ιW_f_fa_f (m : ℤ) : (Glue.ιW (σ (Q b)) X (uturn b Z)).f m ≫ (fa Z X).f m =
    (X.pD ≫ ιX Z X).f m := by rw [← comp_f, ιW_fa]

@[reassoc (attr := simp)]
lemma ιW_f_fb_f (m : ℤ) : (Glue.ιW (σ (Q b)) X (cyl b)).f m ≫ (fb Z X).f m =
    (X.pD ≫ ιX Z X).f m := by rw [← comp_f, ιW_fb]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma star_fa_star_ιW (m : ℤ) : J.star ((fa Z X).f m) ≫ J.star ((Glue.ιW (σ (Q b)) X (uturn b Z)).f m) =
    J.star ((X.pD ≫ ιX Z X).f m) := by rw [← J.star_comp, ιW_f_fa_f]

@[reassoc (attr := simp)]
lemma star_fb_star_ιW (m : ℤ) : J.star ((fb Z X).f m) ≫ J.star ((Glue.ιW (σ (Q b)) X (cyl b)).f m) =
    J.star ((X.pD ≫ ιX Z X).f m) := by rw [← J.star_comp, ιW_f_fb_f]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma ιY_f_fa_f (m : ℤ) : (Glue.ιY (σ (Q b)) X (uturn b Z)).f m ≫ (fa Z X).f m =
    (fold Z).f m ≫ (ιZ Z X).f m := by rw [← comp_f, ιY_fa, comp_f]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma star_fa_star_ιY (m : ℤ) : J.star ((fa Z X).f m) ≫ J.star ((Glue.ιY (σ (Q b)) X (uturn b Z)).f m) =
    J.star ((ιZ Z X).f m) ≫ J.star ((fold Z).f m) := by rw [← J.star_comp, ιY_f_fa_f, J.star_comp]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma K'_fa_f (x y : ℤ) :
    (Glue.K' (σ (Q b)) X (uturn b Z)).hom x y ≫ (fa Z X).f y = Kw Z X x y := K'_fa Z X x y

@[reassoc (attr := simp)]
lemma K'_fb_f (x y : ℤ) :
    (Glue.K' (σ (Q b)) X (cyl b)).hom x y ≫ (fb Z X).f y = Kw Z X x y := K'_fb Z X x y

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma star_fa_star_K' (x y : ℤ) : J.star ((fa Z X).f y) ≫
    J.star ((Glue.K' (σ (Q b)) X (uturn b Z)).hom x y) = J.star (Kw Z X x y) := by
  rw [← J.star_comp, K'_fa]

@[reassoc (attr := simp)]
lemma star_fb_star_K' (x y : ℤ) : J.star ((fb Z X).f y) ≫
    J.star ((Glue.K' (σ (Q b)) X (cyl b)).hom x y) = J.star (Kw Z X x y) := by
  rw [← J.star_comp, K'_fb]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma β'_f_fa_f (m : ℤ) : (Glue.β' (σ (Q b)) X (uturn b Z)).f m ≫ (fa Z X).f m =
    (Glue.β (σ (Q b)) X ≫ ιX Z X).f m := by rw [← comp_f, β'_fa]

@[reassoc (attr := simp)]
lemma β'_f_fb_f (m : ℤ) : (Glue.β' (σ (Q b)) X (cyl b)).f m ≫ (fb Z X).f m =
    (Glue.β (σ (Q b)) X ≫ ιX Z X).f m := by rw [← comp_f, β'_fb]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma star_fa_star_c' (m : ℤ) : J.star ((fa Z X).f m) ≫ J.star ((Glue.c' (σ (Q b)) X (uturn b Z)).f m) =
    J.star ((cJ b ≫ kZ Z ≫ ιZ Z X).f m) := by rw [← J.star_comp, ← comp_f, c'_fa]

@[reassoc (attr := simp)]
lemma star_fb_star_c' (m : ℤ) : J.star ((fb Z X).f m) ≫ J.star ((Glue.c' (σ (Q b)) X (cyl b)).f m) =
    J.star ((cJ b ≫ kZ Z ≫ ιZ Z X).f m) := by rw [← J.star_comp, ← comp_f, c'_fb]

/-- The pushforwards of `Hns` along `f_a` and `f_b` agree. -/
lemma sandHns_eq (x y : ℤ) :
    (dualHom J N (fa Z X)).f x ≫ (Glue.Hns (σ (Q b)) X (uturn b Z)).hom x y ≫ (fa Z X).f y =
      (dualHom J N (fb Z X)).f x ≫ (Glue.Hns (σ (Q b)) X (cyl b)).hom x y ≫ (fb Z X).f y := by
  have hY : J.star ((fold Z).f (N - x)) ≫ (uturn b Z).δφ.hom x y ≫ (fold Z).f y ≫
      (ιZ Z X).f y = 0 := by rw [← assoc, ← assoc, assoc _ _ ((fold Z).f y), fold_δφ_fold,
        zero_comp]
  rw [Glue.Hns_hom, Glue.Hns_hom]
  simp only [HW_hom, HY_hom, G_hom, dualHom_f, comp_add, add_comp, assoc, dualHomotopy_hom,
    Linear.comp_units_smul, Linear.units_smul_comp, neg_f_apply, J.star_neg, neg_comp, comp_neg,
    star_fa_star_ιW_assoc, star_fb_star_ιW_assoc, ιW_f_fa_f, ιW_f_fb_f, star_fa_star_ιY_assoc,
    ιY_f_fa_f, hY, cyl_δφ_hom, zero_comp, comp_zero, star_fa_star_K'_assoc,
    star_fb_star_K'_assoc, β'_f_fa_f, β'_f_fb_f, K'_fa_f, K'_fb_f, star_fa_star_c'_assoc,
    star_fb_star_c'_assoc]

lemma sandTHns_eq (x y : ℤ) :
    (dualHom J N (fa Z X)).f x ≫
        (transposeHomotopy J N (Glue.Hns (σ (Q b)) X (uturn b Z))).hom x y ≫ (fa Z X).f y =
      (dualHom J N (fb Z X)).f x ≫
        (transposeHomotopy J N (Glue.Hns (σ (Q b)) X (cyl b))).hom x y ≫ (fb Z X).f y := by
  have ha := congrFun (congrFun (transposeHomFamily_conjMap (J := J) (N := N) (fa Z X)
    (Glue.Hns (σ (Q b)) X (uturn b Z)).hom) x) y
  have hb := congrFun (congrFun (transposeHomFamily_conjMap (J := J) (N := N) (fb Z X)
    (Glue.Hns (σ (Q b)) X (cyl b)).hom) x) y
  have e : (fun i k ↦ (dualHom J N (fa Z X)).f i ≫ (Glue.Hns (σ (Q b)) X (uturn b Z)).hom i k ≫
      (fa Z X).f k) = fun i k ↦ (dualHom J N (fb Z X)).f i ≫
        (Glue.Hns (σ (Q b)) X (cyl b)).hom i k ≫ (fb Z X).f k := funext₂ (sandHns_eq Z X)
  rw [transposeHomotopy_hom, transposeHomotopy_hom, ← ha, ← hb, e]


lemma sandδφZ_eq (x y : ℤ) :
    (dualHom J N (fa Z X)).f x ≫ (Glue.δφZ (σ (Q b)) X (uturn b Z)).hom x y ≫ (fa Z X).f y =
      (dualHom J N (fb Z X)).f x ≫ (Glue.δφZ (σ (Q b)) X (cyl b)).hom x y ≫ (fb Z X).f y := by
  rw [δφZ_hom, δφZ_hom, Linear.smul_comp, Linear.comp_smul, Linear.smul_comp, Linear.comp_smul,
    add_comp, comp_add, add_comp, comp_add, sandHns_eq, sandTHns_eq]

lemma sandTH_eq (x y : ℤ) :
    (dualHom J N (fa Z X)).f x ≫ (THns X (uturn b Z)).hom x y ≫ (fa Z X).f y =
      (dualHom J N (fb Z X)).f x ≫ (THns X (cyl b)).hom x y ≫ (fb Z X).f y := by
  simp only [THns, homotopyCongr_hom]
  exact sandTHns_eq Z X x y

lemma fa_union_fa : dualHom J (N + 1) (fa Z X) ≫ (Ua Z X).φ ≫ fa Z X =
    dualHom J (N + 1) (fb Z X) ≫ (Ub X).φ ≫ fb Z X := by
  ext r
  simp only [comp_f, dualHom_f, union_φ_f, relTop, assoc]
  rw [star_f_XIsoOfEq_assoc, star_f_XIsoOfEq_assoc, ← dualHom_f, ← dualHom_f, sandδφZ_eq]

lemma fa_phiT_fa : dualHom J (N + 1) (fa Z X) ≫ phiT X (uturn b Z) ≫ fa Z X =
    dualHom J (N + 1) (fb Z X) ≫ phiT X (cyl b) ≫ fb Z X := by
  ext r
  simp only [comp_f, dualHom_f, phiT_f, relTop, assoc]
  rw [star_f_XIsoOfEq_assoc, star_f_XIsoOfEq_assoc, ← dualHom_f, ← dualHom_f, sandTH_eq]

/-- The bicones of `U_a ⊕ U_b`. -/
abbrev bb (r : ℤ) : BinaryBicone ((Ua Z X).C.X r) ((Ub X).neg.C.X r) := BinaryBiproduct.bicone _ _

/-- **The boundary** `∂W' = U_a ⊕ -U_b`. -/
abbrev bd : SymPoincare J (N + 1) := (Ua Z X).sum (Ub X).neg (bb Z X)

/-- **The boundary map** `j = f_a ⊕ f_b : U_a ⊕ U_b ⟶ W'`. -/
def jj : (bd Z X).C ⟶ W' Z X := sumFst (bb Z X) ≫ fa Z X + sumSnd (bb Z X) ≫ fb Z X

@[reassoc (attr := simp)]
lemma inl_jj : sumInl (bb Z X) ≫ jj Z X = fa Z X := by simp only [SymPoincare.neg_C, jj, comp_add,
    sumInl_sumFst_assoc, sumInl_sumSnd_assoc, zero_comp, add_zero]

@[reassoc (attr := simp)]
lemma inr_jj : sumInr (bb Z X) ≫ jj Z X = fb Z X := by simp only [SymPoincare.neg_C, jj, comp_add,
    sumInr_sumFst_assoc, zero_comp, sumInr_sumSnd_assoc, zero_add]

lemma jj_kar : (bd Z X).p ≫ jj Z X ≫ pW Z X = jj Z X := by
  have ha := fa_kar Z X
  have hb := fb_kar Z X
  simp only [jj, comp_add, add_comp, assoc, sumInl_sumFst_assoc,
    sumInl_sumSnd_assoc, sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero,
    add_zero, zero_add]
  rw [show (Ua Z X).p ≫ fa Z X ≫ pW Z X = fa Z X from ha,
    show (Ub X).neg.p ≫ fb Z X ≫ pW Z X = fb Z X from hb]

/-- **The union structures cancel**: `j φ_∂ j^* = 0`. -/
lemma jj_bd_jj : dualHom J (N + 1) (jj Z X) ≫ (bd Z X).φ ≫ jj Z X = 0 := by
  have h := fa_union_fa Z X
  simp only [SymPoincare.neg, comp_add, add_comp, assoc, inl_jj, inr_jj,
    neg_comp, comp_neg]
  rw [← assoc (dualHom J (N + 1) (jj Z X)), ← dualHom_comp, inl_jj,
    ← assoc (dualHom J (N + 1) (jj Z X)), ← dualHom_comp, inr_jj, ← sub_eq_add_neg]
  exact sub_eq_zero.mpr h

/-- The transposed boundary structure `φᵀ_a ⊕ -φᵀ_b`. -/
def phiD : dualComplex J (N + 1) (bd Z X).C ⟶ (bd Z X).C :=
  dualHom J (N + 1) (sumInl (bb Z X)) ≫ phiT X (uturn b Z) ≫ sumInl (bb Z X) -
    dualHom J (N + 1) (sumInr (bb Z X)) ≫ phiT X (cyl b) ≫ sumInr (bb Z X)

lemma jj_phiD_jj : dualHom J (N + 1) (jj Z X) ≫ phiD Z X ≫ jj Z X = 0 := by
  have h := fa_phiT_fa Z X
  simp only [phiD, sub_comp, comp_sub, assoc, inl_jj, inr_jj]
  rw [← assoc (dualHom J (N + 1) (jj Z X)), ← dualHom_comp, inl_jj,
    ← assoc (dualHom J (N + 1) (jj Z X)), ← dualHom_comp, inr_jj]
  exact sub_eq_zero.mpr h

end UTurn

end

end HSFormal.LTheory

end

end _Consolidated_002
