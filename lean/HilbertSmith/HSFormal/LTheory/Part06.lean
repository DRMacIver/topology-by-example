/-
Copyright (c) 2026 A. Dabrowski, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.LTheory.Part03
public import HSFormal.LTheory.Part05

/-!
# `HSFormal.LTheory.Part06`

Consolidated from 11 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: HSFormal.LTheory.Model.Triads
section _Consolidated_001

@[expose] public section

/-!
# Symmetric triads (L-model module 8)

`blueprint/lower-L-construction.md` §4, row 8 (consumed by rows 10 `BoundaryConstructionRel` and
17 `LiftingPairUnique`, plan (L2)).  Strictly symmetric `(N+2)`-dimensional triads in the Karoubi
model of `Pairs.lean` (Ran80I §1–3, Ran81 §1.3, Ran92 §1 as adapted there: `δφ : Homotopy _ 0`,
`IsSymmHomotopy` for `T δφ = δφ`, Kar idempotents, faces of dimension `N + 1`, top of dimension
`N + 1 + 1`):

```
  P = ∂₀₁C ──j₀──▶ ∂₀C          X₀ = (j₀, (δφ₀, φ)), X₁ = (j₁, (δφ₁, φ)) : PairData P
     │j₁           │i₀          j₀ i₀ = j₁ i₁ (strictly)
     ▼             ▼            δφ : θ ≃ 0,  θ = i₀ δφ₀ i₀^* - i₁ δφ₁ i₁^*  (`triadCycle`)
    ∂₁C ──i₁──▶    E
```

* `PairData P`: a symmetric pair on the fixed boundary `P` **without** the Poincaré condition
  (`PairOn P` minus `poincare`); `PairData.IsPoincare`, `toPairOn`, `ofPairOn`.
* `TriadOn X₀ X₁`: a symmetric triad with prescribed faces (prescribed faces avoid dependent
  equalities, as `PairOn` does for pairs).  Orientation: `∂E = ∂₀C ∪_{∂₀₁C} -∂₁C`, so a Poincaré
  triad is a cobordism rel `P` from `X₀` to `X₁`.
* `TriadOn.Ψ : Cone(i₀)^{N+2-*} ⟶ Cone(i₁)`: the relative duality map of the map of pairs
  `(P ⟶ ∂₀C) ⟶ (∂₁C ⟶ E)` (`H^{N+2-*}(E, ∂₀) ≅ H_*(E, ∂₁)`), a chain map (`ΨF_comm`) and Kar
  (`Ψ_kar`).  **Poincaré** (`TriadOn.IsPoincare`): both faces are Poincaré pairs and `Ψ` is a Kar
  equivalence (`IsPoincareTop`).
* **Faces** (`R1 for triads`): `TriadOn.pair₀ h`, `TriadOn.pair₁ h : PairOn P` for
  `h : T.IsPoincare`, with boundary `P` *definitionally*; `TriadOn.nullCobordant_bd`.
* Constructions: `cylinder X` (`X × I` rel `∂X`, top always Poincaré), `PairData.zero P` (empty
  face), `PairData.ofClosed Q` (closed complex as a pair with empty boundary, Poincaré),
  `ofPair Y` (an `(N+2)`-dimensional pair as the triad `(D; ∂D, ∅; ∅)`, `Ψ = inr ∘ Ψ_Y`),
  `ofRel` (a pair whose boundary is the pair `W`, from the relative lift), `neg`, `swap`
  (`Ψ(T.swap) = -TΨ(T)`), `map Φ` (naturality of `Ψ` under cone comparisons), all preserving
  `IsPoincare`.
* `PairOn.RelCobordant`: cobordism rel boundary of Poincaré pairs (`refl`, `symm`,
  `TriadOn.relCobordant`).
* Supports: `SymPair.lift` (a Poincaré pair with all objects in a full additive subcategory `U`
  is a Poincaré pair in `U`), `SymPair.nullCobordant_lift`, `SymPair.nullCobordant_bdLift`,
  `TriadOn.nullCobordant_lift`.

**Conventions and the Poincaré condition.**  Ranicki calls a triad Poincaré if `∂₀₁C` is
Poincaré, the faces are Poincaré pairs and the `(N+2)`-pair `(∂₀C ∪_{∂₀₁C} ∂₁C ⟶ E)` is Poincaré.
With Poincaré faces, the last condition is equivalent to `IsPoincareTop`: the triples
`(E, ∂E, ∂₀C)` and `(E, ∂E, ∂₁C)` give ladders relating the union duality, `Ψ` (resp. `TΨ`) and
the duality of `∂₁C` (resp. `∂₀C`), and two-out-of-three applies.  This equivalence and Wall's
lemma (union pair Poincaré and one face Poincaré ⇒ the other face Poincaré) are **not**
formalized: they need two-out-of-three for non-split ladders in `Kar V` (even R1 for pairs is
only formalized in the degreewise split, based case, `BoundaryPoincare.lean`).  Exactly as
`SymPair` records its boundary as a `SymPoincare`, `IsPoincare` records the faces as Poincaré.
Ranicki's squares commute up to a homotopy `g`; here `j₀ i₀ = j₁ i₁` strictly (the relative lift
and the boundary constructions produce strict squares; `g = 0` keeps `θ` strictly symmetric).

**Consumer statements.**
* Module 10 (`BoundaryConstructionRel`): input a triad `T₀ : TriadOn W (PairData.zero Y)` (an
  `(N+2)`-pair `(W ⟶ E)` rel `∂W = Y`, Poincaré modulo `U`; built by `TriadOn.ofRel` from
  `LiftComplex.RelLift.Cascade`, whose `relH_comm` is `ofRel`'s `H_comm` for
  `ψ = relTop W.δφ`); output a Poincaré triad `T : TriadOn W' Z` (`T.IsPoincare`) on a boundary
  `Y' ≃ Y`, with `W' ≃ W` and `Z` contractible modulo `U`.
* Module 17 (`LiftingPairUnique`, (L2)): from `h : T.IsPoincare`, `TriadOn.pair₁ h : PairOn Y'`
  is a null-cobordism of `Y'`; after domination and `SymPair.transportD`/`transportBd` (module
  11) it has all objects in `F.U`, and `SymPair.nullCobordant_bdLift F` gives
  `NullCobordant (X.bdLift F hU)`, i.e. `Lconc.cls (Y.bdLift F hU) = 0`
  (`Lconc.cls_eq_zero_iff`).  Applied to `W₁ ⊕ -W₂` (`PairOn.sum`, `SymPair.neg`) this gives
  `[Y₁] = [Y₂]` in `L(U)`.

Not provided: direct sums of triads (sums of pairs are `PairOn.sum`), gluing triads along a
common face (transitivity of `RelCobordant`; with strictly commuting squares the glued square
only commutes up to the cone homotopy, so this needs Ranicki's homotopy-commutative triads or a
relative union; it is not a consequence of `PairOn.glue`, which glues along a direct summand of a
*closed* boundary).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex homotopyCofiber
  HSFormal.Compression

noncomputable section

universe v v' u u'

attribute [local implicit_reducible] SymPoincare.zero SymPoincare.lift

variable {V : Type u} [Category.{v} V] [Preadditive V] {J : StrictInvolution V} {N : ℤ}

/-- Closes `u = v` for products and negations of `Int.negOnePow`s by parity (as `bd_sign_tac` in
`BoundaryConstruction`). -/
macro "triad_sign_tac" : tactic =>
  `(tactic| (simp only [← Int.negOnePow_add, ← Int.negOnePow_succ, neg_neg, ← Int.negOnePow_one]
             try rw [← Int.negOnePow_zero]
             rw [Int.negOnePow_eq_iff]
             simp [parity_simps, ← Int.not_even_iff_odd]
             try tauto))

/-! ### Top components of homotopies -/

section HTop

variable {D : ChainComplex V ℤ} {f : dualComplex J N D ⟶ D}

/-- The top component `H_r : D^{N+1-r} ⟶ D_r` of a null-homotopy `H : f ≃ 0` of a map
`f : D^{N-*} ⟶ D` (for `f = j φ j^*` this is `relTop`). -/
def hTop (H : Homotopy f 0) (r : ℤ) : D.X (N + 1 - r) ⟶ D.X r :=
  (D.XIsoOfEq (by omega : N + 1 - r = N - (r - 1))).hom ≫ H.hom (r - 1) r

lemma hTop_eq (H : Homotopy f 0) (s r : ℤ) (h : s + 1 = r) :
    hTop H r = (D.XIsoOfEq (by omega : N + 1 - r = N - s)).hom ≫ H.hom s r := by
  obtain rfl : s = r - 1 := by omega
  rfl

/-- The cycle condition `H_r d = δ H_{r-1} + f_{r-1}` in the `(N+1)`-dual indexing. -/
lemma hTop_comm (H : Homotopy f 0) (r r' : ℤ) (h : (ComplexShape.down ℤ).Rel r r') :
    hTop H r ≫ D.d r r' = ((dualComplex J (N + 1) D).d r r' ≫ hTop H r' :
      D.X (N + 1 - r) ⟶ D.X r') +
      (D.XIsoOfEq (by simp only [ComplexShape.down_Rel] at h; omega : N + 1 - r = N - r')).hom ≫
        f.f r' := by
  obtain rfl : r = r' + 1 := by simp only [ComplexShape.down_Rel] at h; omega
  have hc : H.hom r' (r' + 1) ≫ D.d (r' + 1) r' = f.f r' -
      (dualComplex J N D).d r' (r' - 1) ≫ H.hom (r' - 1) r' := by
    rw [H.comm r', dNext_eq _ (show (ComplexShape.down ℤ).Rel r' (r' - 1) by simp),
      prevD_eq _ h, zero_f, add_zero]
    abel
  rw [hTop_eq H r' _ rfl, hTop_eq H (r' - 1) r' (by omega), assoc, hc]
  simp only [comp_sub, Linear.units_smul_comp, Linear.comp_units_smul,
    XIsoOfEq_star_d_assoc D (show N + 1 - r' = N - (r' - 1) by omega)
      (show N + 1 - (r' + 1) = N - r' by omega)]
  rw [Int.negOnePow_succ, Units.neg_smul]
  abel

/-- A symmetric null-homotopy gives a strictly symmetric top structure in dimension `N + 1`
(`relTop_transpose` for arbitrary `f`). -/
lemma hTop_transpose (H : Homotopy f 0) (hH : IsSymmHomotopy J N H) (r : ℤ) :
    (r * (N + 1 - r)).negOnePow •
      (J.star (hTop H (N + 1 - r)) ≫ eqToHom (congrArg D.X (sub_sub_cancel (N + 1) r))) =
      hTop H r := by
  rw [IsSymmHomotopy, transposeHomotopy_hom] at hH
  have h := congrFun (congrFun hH (r - 1)) r
  rw [hTop_eq H (N - r) (N + 1 - r) (by omega), hTop, ← h]
  simp only [transposeHomFamily, bidual_hom_f, J.star_comp, XIsoOfEq, eqToIso.hom, star_eqToHom,
    Linear.comp_units_smul, smul_smul, assoc, eqToHom_trans]
  rw [eqToHom_comp_star_homotopy_hom_assoc H _ _ _ (by omega : N + 1 - r = N - (r - 1)),
    ← Int.negOnePow_add]
  congr 1
  exact negOnePow_eq_of_eq 0 (by ring)

/-- `hTop` symmetry with general indices: `(δφ_a)^* = ± δφ_s` for `a + s = N + 1`. -/
lemma star_hTop (H : Homotopy f 0) (hH : IsSymmHomotopy J N H) (a s : ℤ) (h : a + s = N + 1) :
    J.star (hTop H a) = (s * (N + 1 - s)).negOnePow •
      ((D.XIsoOfEq (by omega : a = N + 1 - s)).hom ≫ hTop H s ≫
        (D.XIsoOfEq (by omega : s = N + 1 - a)).hom) := by
  obtain rfl : a = N + 1 - s := by omega
  rw [← hTop_transpose H hH s]
  simp only [Linear.units_smul_comp, Linear.comp_units_smul, smul_smul, Int.units_mul_self,
    one_smul, XIsoOfEq, eqToIso.hom, eqToHom_trans, eqToHom_refl, id_comp, assoc, comp_id]

lemma relTop_eq_hTop {B : ChainComplex V ℤ} {j : B ⟶ D} {φ : dualComplex J N B ⟶ B}
    (H : Homotopy (dualHom J N j ≫ φ ≫ j) 0) : relTop H = hTop H := rfl

end HTop

section CastLemmas

variable {K L : ChainComplex V ℤ}

/-- A cast on the source side is absorbed by a dual differential. -/
@[reassoc (attr := simp)]
lemma XIsoOfEq_hom_comp_star_d (K : ChainComplex V ℤ) {b b' : ℤ} (h : b = b') (a : ℤ) :
    (K.XIsoOfEq h).hom ≫ J.star (K.d a b') = J.star (K.d a b) := by
  subst h; simp

lemma negOnePow_sub_one (r : ℤ) : (r - 1).negOnePow = -r.negOnePow := by
  rw [Int.negOnePow_sub, Int.negOnePow_one]; simp

/-- `f^* d^* = d^* f^*` for a chain map `f`. -/
@[reassoc]
lemma star_f_star_d (f : K ⟶ L) (a b : ℤ) :
    J.star (f.f b) ≫ J.star (K.d a b) = J.star (L.d a b) ≫ J.star (f.f a) := by
  rw [← J.star_comp, ← J.star_comp, f.comm]

@[simp]
lemma star_XIsoOfEq_hom' (K : ChainComplex V ℤ) {a b : ℤ} (h : a = b) :
    J.star (K.XIsoOfEq h).hom = (K.XIsoOfEq h.symm).hom := by
  subst h; simp

/-- Strict symmetry with general indices: `φ_a^* = ± φ_s` for `a + s = N`. -/
lemma star_φ_f_eq {C : ChainComplex V ℤ} {φ : dualComplex J N C ⟶ C} (hφ : IsStrictSymm J N φ)
    (a s : ℤ) (h : a + s = N) :
    J.star (φ.f a) = (s * (N - s)).negOnePow •
      ((C.XIsoOfEq (by omega : a = N - s)).hom ≫ φ.f s ≫
        (C.XIsoOfEq (by omega : s = N - a)).hom) := by
  obtain rfl : a = N - s := by omega
  have hs := congrArg (fun g ↦ g.f s) hφ
  simp only [transposeHom_f] at hs
  rw [← hs]
  simp only [Linear.units_smul_comp, Linear.comp_units_smul, smul_smul, Int.units_mul_self,
    one_smul, XIsoOfEq, eqToIso.hom, eqToHom_trans, eqToHom_refl, id_comp, assoc, comp_id]

@[reassoc]
lemma XIsoOfEq_comp_f_comp_eqToHom (f : K ⟶ L) {n n' : ℤ} (h : n = n') (h' : L.X n' = L.X n) :
    (K.XIsoOfEq h).hom ≫ f.f n' ≫ eqToHom h' = f.f n := by
  subst h; simp

end CastLemmas

section ConeHelpers

variable [HasBinaryBiproducts V] {B D B' D' : ChainComplex V ℤ} {j : B ⟶ D} {j' : B' ⟶ D'}
  {m : B ⟶ B'} {n : D ⟶ D'} (hmn : m ≫ j' = j ≫ n)

@[reassoc (attr := simp)]
lemma star_fstX_comp_star_coneMap_f (i k : ℤ) (hk : (ComplexShape.down ℤ).Rel i k) :
    J.star (fstX j' i k hk) ≫ J.star ((coneMap m n hmn).f i) =
      J.star (m.f k) ≫ J.star (fstX j i k hk) := by
  rw [← J.star_comp, ← J.star_comp, coneMap_f_fstX]

@[reassoc (attr := simp)]
lemma star_sndX_comp_star_coneMap_f (i : ℤ) :
    J.star (sndX j' i) ≫ J.star ((coneMap m n hmn).f i) = J.star (n.f i) ≫ J.star (sndX j i) := by
  rw [← J.star_comp, ← J.star_comp, coneMap_f_sndX]

lemma coneMap_eq_of_eq {m' : B ⟶ B'} {n' : D ⟶ D'} (h' : m' ≫ j' = j ≫ n') (hm : m = m')
    (hn : n = n') : coneMap m n hmn = coneMap m' n' h' := by
  subst hm hn; rfl

end ConeHelpers

/-- A map between Kar-contractible complexes (both idempotents null-homotopic) is a Kar
equivalence. -/
lemma isKarEquiv_of_contractible {X Y : ChainComplex V ℤ} {e : X ⟶ X} {e' : Y ⟶ Y} (f : X ⟶ Y)
    (he : Homotopy e 0) (he' : Homotopy e' 0) : IsKarEquiv e e' f :=
  ⟨0, by simp, ⟨homotopyCongr he'.symm (by simp) rfl⟩, ⟨homotopyCongr he.symm (by simp) rfl⟩⟩

/-! ### Symmetric pairs on a fixed boundary, not necessarily Poincaré -/

/-- A strictly symmetric `(N+1)`-dimensional pair structure `(j : C ⟶ D, (δφ, φ))` on a fixed
`N`-dimensional Poincaré boundary `P = (C, φ)`, **not** necessarily Poincaré: the fields of
`PairOn P` without `poincare`.  These are the faces of a symmetric triad. -/
structure PairData (P : SymPoincare J N) where
  D : ChainComplex V ℤ
  pD : D ⟶ D
  pD_idem : pD ≫ pD = pD
  support : SupportedIn pD 0 (N + 1)
  j : P.C ⟶ D
  j_kar : P.p ≫ j ≫ pD = j
  δφ : Homotopy (dualHom J N j ≫ P.φ ≫ j) 0
  δφ_kar : ∀ r r', (dualHom J N pD).f r ≫ δφ.hom r r' ≫ pD.f r' = δφ.hom r r'
  symm : IsSymmHomotopy J N δφ

namespace PairData

variable {P : SymPoincare J N} (X : PairData P)

attribute [reassoc (attr := simp)] pD_idem

@[reassoc (attr := simp)]
lemma p_comp_j : P.p ≫ X.j = X.j := kar_left P.p_idem X.j_kar

@[reassoc (attr := simp)]
lemma j_comp_pD : X.j ≫ X.pD = X.j := kar_right X.pD_idem X.j_kar

@[reassoc (attr := simp)]
lemma p_f_comp_j_f (r : ℤ) : P.p.f r ≫ X.j.f r = X.j.f r := by rw [← comp_f, X.p_comp_j]

@[reassoc (attr := simp)]
lemma j_f_comp_pD_f (r : ℤ) : X.j.f r ≫ X.pD.f r = X.j.f r := by rw [← comp_f, X.j_comp_pD]

@[reassoc (attr := simp)]
lemma star_pD_f_comp_star_j_f (r : ℤ) :
    J.star (X.pD.f r) ≫ J.star (X.j.f r) = J.star (X.j.f r) := by
  rw [← J.star_comp, X.j_f_comp_pD_f]

lemma dualHom_pD_comp_δφ_hom (r r' : ℤ) :
    (dualHom J N X.pD).f r ≫ X.δφ.hom r r' = X.δφ.hom r r' := by
  conv_lhs => rw [← X.δφ_kar]
  rw [← assoc, ← comp_f, ← dualHom_comp, X.pD_idem, X.δφ_kar]

lemma δφ_hom_comp_pD (r r' : ℤ) : X.δφ.hom r r' ≫ X.pD.f r' = X.δφ.hom r r' := by
  conv_lhs => rw [← X.δφ_kar]
  rw [assoc, assoc, ← comp_f, X.pD_idem, X.δφ_kar]

@[reassoc (attr := simp)]
lemma star_pD_comp_relTop (r : ℤ) :
    J.star (X.pD.f (N + 1 - r)) ≫ relTop X.δφ r = relTop X.δφ r :=
  star_comp_relTop X.δφ X.dualHom_pD_comp_δφ_hom r

@[reassoc (attr := simp)]
lemma relTop_comp_pD (r : ℤ) : relTop X.δφ r ≫ X.pD.f r = relTop X.δφ r := by
  simp [relTop, X.δφ_hom_comp_pD]

variable [HasBinaryBiproducts V]

/-- A Poincaré pair on `P`, as pair data. -/
@[simps]
def ofPairOn (Y : PairOn P) : PairData P :=
  ⟨Y.D, Y.pD, Y.pD_idem, Y.support, Y.j, Y.j_kar, Y.δφ, Y.δφ_kar, Y.symm⟩

/-- The Kar idempotent `p_C ⊕ p_D` of `Cone(j)`. -/
abbrev coneIdem : cone X.j ⟶ cone X.j :=
  coneMap P.p X.pD (comm_of_kar P.p_idem X.pD_idem X.j_kar)

lemma coneIdem_idem : X.coneIdem ≫ X.coneIdem = X.coneIdem :=
  coneMap_idem _ P.p_idem X.pD_idem

/-- The pair is **Poincaré**: its relative duality map `Ψ : Cone(j)^{N+1-*} ⟶ D` is a Kar
homotopy equivalence (the `poincare` field of `SymPair`). -/
def IsPoincare : Prop :=
  IsKarEquiv (dualHom J (N + 1) X.coneIdem) X.pD (relDuality X.δφ)

/-- A Poincaré pair datum is a Poincaré pair on `P`. -/
@[simps]
def toPairOn (h : X.IsPoincare) : PairOn P :=
  ⟨X.D, X.pD, X.pD_idem, X.support, X.j, X.j_kar, X.δφ, X.δφ_kar, X.symm, h⟩

lemma isPoincare_ofPairOn (Y : PairOn P) : (ofPairOn Y).IsPoincare := Y.poincare

@[simp]
lemma toPairOn_ofPairOn (Y : PairOn P) : (ofPairOn Y).toPairOn (isPoincare_ofPairOn Y) = Y := rfl

@[simp]
lemma ofPairOn_toPairOn (h : X.IsPoincare) : ofPairOn (X.toPairOn h) = X := rfl

end PairData

namespace PairData

variable {P : SymPoincare J N} (X : PairData P)

/-- The relative structure pushed along `i : D ⟶ E`: `i δφ i^*` on `j ≫ i`. -/
def push {E : ChainComplex V ℤ} (i : X.D ⟶ E) :
    Homotopy (dualHom J N (X.j ≫ i) ≫ P.φ ≫ X.j ≫ i) 0 :=
  homotopyCongr ((X.δφ.compRight i).compLeft (dualHom J N i)) (by simp) (by simp)

@[simp]
lemma push_hom {E : ChainComplex V ℤ} (i : X.D ⟶ E) (r r' : ℤ) :
    (X.push i).hom r r' = (dualHom J N i).f r ≫ X.δφ.hom r r' ≫ i.f r' := rfl

lemma relTop_push {E : ChainComplex V ℤ} (i : X.D ⟶ E) (r : ℤ) :
    relTop (X.push i) r = J.star (i.f (N + 1 - r)) ≫ relTop X.δφ r ≫ i.f r := by
  simp only [relTop, push_hom, dualHom_f, assoc, star_f_XIsoOfEq_assoc]

end PairData

/-- The closed `(N+1)`-dimensional structure `θ = i₀ δφ₀ i₀^* - i₁ δφ₁ i₁^* : E^{N+1-*} ⟶ E`
(the union structure `δφ₀ ∪_φ -δφ₁` of `∂₀C ∪_{∂₀₁C} ∂₁C`, pushed into the top `E`; a chain map
since `j₀ i₀ = j₁ i₁`). -/
def triadCycle {P : SymPoincare J N} (X₀ X₁ : PairData P) {E : ChainComplex V ℤ}
    (i₀ : X₀.D ⟶ E) (i₁ : X₁.D ⟶ E) (h : X₀.j ≫ i₀ = X₁.j ≫ i₁) :
    dualComplex J (N + 1) E ⟶ E :=
  relTopDiff (X₀.push i₀) (homotopyCongr (X₁.push i₁) (by rw [h]) rfl)

lemma triadCycle_f {P : SymPoincare J N} (X₀ X₁ : PairData P) {E : ChainComplex V ℤ}
    (i₀ : X₀.D ⟶ E) (i₁ : X₁.D ⟶ E) (h : X₀.j ≫ i₀ = X₁.j ≫ i₁) (r : ℤ) :
    (triadCycle X₀ X₁ i₀ i₁ h).f r =
      J.star (i₀.f (N + 1 - r)) ≫ relTop X₀.δφ r ≫ i₀.f r -
        J.star (i₁.f (N + 1 - r)) ≫ relTop X₁.δφ r ≫ i₁.f r := by
  rw [triadCycle, relTopDiff_f, ← X₀.relTop_push, ← X₁.relTop_push]
  rfl

/-- An `(N+2)`-dimensional **strictly symmetric triad** in `Kar V` with prescribed faces
(Ranicki's triad with a strictly commuting square, cf. [Ran81, §1.3], [Ran92, §1]):

```
  ∂₀₁C ──j₀──▶ ∂₀C
   │j₁          │i₀
   ▼            ▼
  ∂₁C ──i₁──▶   E
```

`P = ∂₀₁C` is an `N`-dimensional Poincaré complex, `X₀ = (j₀ : C ⟶ ∂₀C, (δφ₀, φ))` and
`X₁ = (j₁ : C ⟶ ∂₁C, (δφ₁, φ))` are `(N+1)`-dimensional symmetric pairs on `P` (not necessarily
Poincaré), `(E, p_E)` is concentrated in `[0, N+2]`, `j₀ i₀ = j₁ i₁`, and `δφ` is the top
structure: `δφ : θ ≃ 0` for `θ = i₀ δφ₀ i₀^* - i₁ δφ₁ i₁^*` (`triadCycle`), strictly symmetric
(`T δφ = δφ` in dimension `N+2`) and Kar.  Orientation: `∂E = ∂₀C ∪_{∂₀₁C} -∂₁C`, so a Poincaré
triad is a cobordism rel `∂₀₁C` from `X₀` to `X₁`. -/
structure TriadOn {P : SymPoincare J N} (X₀ X₁ : PairData P) where
  E : ChainComplex V ℤ
  pE : E ⟶ E
  pE_idem : pE ≫ pE = pE
  support : SupportedIn pE 0 (N + 1 + 1)
  i₀ : X₀.D ⟶ E
  i₀_kar : X₀.pD ≫ i₀ ≫ pE = i₀
  i₁ : X₁.D ⟶ E
  i₁_kar : X₁.pD ≫ i₁ ≫ pE = i₁
  comm : X₀.j ≫ i₀ = X₁.j ≫ i₁
  δφ : Homotopy (triadCycle X₀ X₁ i₀ i₁ comm) 0
  δφ_kar : ∀ r r', (dualHom J (N + 1) pE).f r ≫ δφ.hom r r' ≫ pE.f r' = δφ.hom r r'
  symm : IsSymmHomotopy J (N + 1) δφ

namespace TriadOn

variable {P : SymPoincare J N} {X₀ X₁ : PairData P} (T : TriadOn X₀ X₁)

attribute [reassoc (attr := simp)] pE_idem

@[reassoc (attr := simp)]
lemma pD_comp_i₀ : X₀.pD ≫ T.i₀ = T.i₀ := kar_left X₀.pD_idem T.i₀_kar

@[reassoc (attr := simp)]
lemma i₀_comp_pE : T.i₀ ≫ T.pE = T.i₀ := kar_right T.pE_idem T.i₀_kar

@[reassoc (attr := simp)]
lemma pD_comp_i₁ : X₁.pD ≫ T.i₁ = T.i₁ := kar_left X₁.pD_idem T.i₁_kar

@[reassoc (attr := simp)]
lemma i₁_comp_pE : T.i₁ ≫ T.pE = T.i₁ := kar_right T.pE_idem T.i₁_kar

@[reassoc]
lemma comm_f (r : ℤ) : X₀.j.f r ≫ T.i₀.f r = X₁.j.f r ≫ T.i₁.f r := by
  rw [← comp_f, T.comm, comp_f]

/-- The top component `δφ_r : E^{N+2-r} ⟶ E_r` of the top structure. -/
abbrev top (r : ℤ) : T.E.X (N + 1 + 1 - r) ⟶ T.E.X r := hTop T.δφ r

/-- The relative cycle condition of the top: `δφ_r d = δ δφ_{r-1} + θ_{r-1}`. -/
lemma top_comm (r r' : ℤ) (h : (ComplexShape.down ℤ).Rel r r') :
    T.top r ≫ T.E.d r r' = ((dualComplex J (N + 1 + 1) T.E).d r r' ≫ T.top r' :
      T.E.X (N + 1 + 1 - r) ⟶ T.E.X r') +
      (T.E.XIsoOfEq (by simp only [ComplexShape.down_Rel] at h; omega :
        N + 1 + 1 - r = N + 1 - r')).hom ≫
        (triadCycle X₀ X₁ T.i₀ T.i₁ T.comm).f r' :=
  hTop_comm T.δφ r r' h

variable [HasBinaryBiproducts V]

/-- The Kar idempotent `p₀ ⊕ p_E` of `Cone(i₀)`. -/
abbrev coneIdem₀ : cone T.i₀ ⟶ cone T.i₀ :=
  coneMap X₀.pD T.pE (comm_of_kar X₀.pD_idem T.pE_idem T.i₀_kar)

/-- The Kar idempotent `p₁ ⊕ p_E` of `Cone(i₁)`. -/
abbrev coneIdem₁ : cone T.i₁ ⟶ cone T.i₁ :=
  coneMap X₁.pD T.pE (comm_of_kar X₁.pD_idem T.pE_idem T.i₁_kar)

/-- The components of the relative duality map `Ψ`. -/
def ΨF (r : ℤ) : (dualComplex J (N + 1 + 1) (cone T.i₀)).X r ⟶ (cone T.i₁).X r :=
  J.star (inrX T.i₀ (N + 1 + 1 - r)) ≫ (T.top r ≫ inrX T.i₁ r +
      J.star (T.i₁.f (N + 1 + 1 - r)) ≫
        (X₁.D.XIsoOfEq (by omega : N + 1 + 1 - r = N + 1 - (r - 1))).hom ≫
          relTop X₁.δφ (r - 1) ≫ inlX T.i₁ (r - 1) r (down_rel_pred r)) +
    J.star (inlX T.i₀ (N + 1 - r) (N + 1 + 1 - r) (down_rel_sub (N + 1) r)) ≫
      ((r + 1).negOnePow • (relTop X₀.δφ r ≫ T.i₀.f r ≫ inrX T.i₁ r) +
        r.negOnePow • (J.star (X₀.j.f (N + 1 - r)) ≫
          (P.C.XIsoOfEq (by omega : N + 1 - r = N - (r - 1))).hom ≫ P.φ.f (r - 1) ≫
            X₁.j.f (r - 1) ≫ inlX T.i₁ (r - 1) r (down_rel_pred r)))

@[reassoc (attr := simp)]
lemma star_sndX_ΨF (r : ℤ) :
    J.star (sndX T.i₀ (N + 1 + 1 - r)) ≫ T.ΨF r = T.top r ≫ inrX T.i₁ r +
      J.star (T.i₁.f (N + 1 + 1 - r)) ≫
        (X₁.D.XIsoOfEq (by omega : N + 1 + 1 - r = N + 1 - (r - 1))).hom ≫
          relTop X₁.δφ (r - 1) ≫ inlX T.i₁ (r - 1) r (down_rel_pred r) := by
  simp [ΨF]

@[reassoc (attr := simp)]
lemma star_fstX_ΨF (r k : ℤ) (hk : (ComplexShape.down ℤ).Rel (N + 1 + 1 - r) k) :
    J.star (fstX T.i₀ (N + 1 + 1 - r) k hk) ≫ T.ΨF r =
      (X₀.D.XIsoOfEq (by simp at hk; omega : k = N + 1 - r)).hom ≫
      ((r + 1).negOnePow • (relTop X₀.δφ r ≫ T.i₀.f r ≫ inrX T.i₁ r) +
        r.negOnePow • (J.star (X₀.j.f (N + 1 - r)) ≫
          (P.C.XIsoOfEq (by omega : N + 1 - r = N - (r - 1))).hom ≫ P.φ.f (r - 1) ≫
            X₁.j.f (r - 1) ≫ inlX T.i₁ (r - 1) r (down_rel_pred r))) := by
  obtain rfl : k = N + 1 - r := by simp at hk; omega
  simp [ΨF]

omit [HasBinaryBiproducts V] in
@[reassoc (attr := simp)]
lemma pD_f_comp_i₀_f (r : ℤ) : X₀.pD.f r ≫ T.i₀.f r = T.i₀.f r := by rw [← comp_f, T.pD_comp_i₀]

omit [HasBinaryBiproducts V] in
@[reassoc (attr := simp)]
lemma i₀_f_comp_pE_f (r : ℤ) : T.i₀.f r ≫ T.pE.f r = T.i₀.f r := by rw [← comp_f, T.i₀_comp_pE]

omit [HasBinaryBiproducts V] in
@[reassoc (attr := simp)]
lemma pD_f_comp_i₁_f (r : ℤ) : X₁.pD.f r ≫ T.i₁.f r = T.i₁.f r := by rw [← comp_f, T.pD_comp_i₁]

omit [HasBinaryBiproducts V] in
@[reassoc (attr := simp)]
lemma i₁_f_comp_pE_f (r : ℤ) : T.i₁.f r ≫ T.pE.f r = T.i₁.f r := by rw [← comp_f, T.i₁_comp_pE]

omit [HasBinaryBiproducts V] in
@[reassoc (attr := simp)]
lemma star_pE_f_comp_star_i₀_f (r : ℤ) :
    J.star (T.pE.f r) ≫ J.star (T.i₀.f r) = J.star (T.i₀.f r) := by
  rw [← J.star_comp, T.i₀_f_comp_pE_f]

omit [HasBinaryBiproducts V] in
@[reassoc (attr := simp)]
lemma star_pE_f_comp_star_i₁_f (r : ℤ) :
    J.star (T.pE.f r) ≫ J.star (T.i₁.f r) = J.star (T.i₁.f r) := by
  rw [← J.star_comp, T.i₁_f_comp_pE_f]

omit [HasBinaryBiproducts V] in
lemma dualHom_pE_comp_δφ_hom (r r' : ℤ) :
    (dualHom J (N + 1) T.pE).f r ≫ T.δφ.hom r r' = T.δφ.hom r r' := by
  conv_lhs => rw [← T.δφ_kar]
  rw [← assoc, ← comp_f, ← dualHom_comp, T.pE_idem, T.δφ_kar]

omit [HasBinaryBiproducts V] in
lemma δφ_hom_comp_pE (r r' : ℤ) : T.δφ.hom r r' ≫ T.pE.f r' = T.δφ.hom r r' := by
  conv_lhs => rw [← T.δφ_kar]
  rw [assoc, assoc, ← comp_f, T.pE_idem, T.δφ_kar]

omit [HasBinaryBiproducts V] in
@[reassoc (attr := simp)]
lemma star_pE_comp_top (r : ℤ) : J.star (T.pE.f (N + 1 + 1 - r)) ≫ T.top r = T.top r := by
  rw [top, hTop, star_f_XIsoOfEq_assoc, ← dualHom_f, T.dualHom_pE_comp_δφ_hom]

omit [HasBinaryBiproducts V] in
@[reassoc (attr := simp)]
lemma top_comp_pE (r : ℤ) : T.top r ≫ T.pE.f r = T.top r := by
  rw [top, hTop, assoc, T.δφ_hom_comp_pE]

omit [HasBinaryBiproducts V] in
@[reassoc]
lemma star_i₁_star_j₁ (x : ℤ) : J.star (T.i₁.f x) ≫ J.star (X₁.j.f x) =
    J.star (T.i₀.f x) ≫ J.star (X₀.j.f x) := by
  rw [← J.star_comp, ← J.star_comp, T.comm_f]

lemma ΨF_comm (r r' : ℤ) (h : (ComplexShape.down ℤ).Rel r r') :
    T.ΨF r ≫ (cone T.i₁).d r r' = (dualComplex J (N + 1 + 1) (cone T.i₀)).d r r' ≫ T.ΨF r' := by
  obtain rfl : r' = r - 1 := by simp only [ComplexShape.down_Rel] at h; omega
  have hi : (ComplexShape.down ℤ).Rel (N + 1 + 1 - (r - 1)) (N + 1 + 1 - r) := by
    simp only [ComplexShape.down_Rel]; omega
  have hφ := P.φ.comm (r - 1) (r - 1 - 1)
  have h₀ := relTop_comm X₀.δφ r (r - 1) h
  have h₁ := relTop_comm X₁.δφ (r - 1) (r - 1 - 1) (down_rel_pred (r - 1))
  have hT := T.top_comm r (r - 1) h
  simp only [triadCycle_f, comp_f, dualHom_f] at hφ h₀ h₁ hT
  apply cone.ext_star (J := J) T.i₀ (N + 1 + 1 - r) (N + 1 - r) (down_rel_sub (N + 1) r)
  · apply ext_to_X T.i₁ (r - 1) (r - 1 - 1) (down_rel_pred (r - 1))
    · simp only [assoc, Linear.units_smul_comp, Linear.comp_units_smul,
        cone.star_fstX_d_assoc T.i₀ _ _ _ hi, star_fstX_ΨF_assoc]
      simp only [homotopyCofiber_d, d_fstX T.i₁ r (r - 1) (r - 1 - 1) h (down_rel_pred (r - 1)),
        neg_comp, comp_neg, assoc, star_fstX_ΨF_assoc, add_comp, Linear.units_smul_comp,
        Linear.comp_units_smul, inrX_fstX_assoc, inlX_fstX_assoc, inrX_fstX, inlX_fstX, zero_comp,
        comp_zero, smul_zero, zero_add, smul_neg, comp_id, Hom.comm, reassoc_of% hφ, XIsoOfEq_rfl,
        Iso.refl_hom, id_comp]
      simp only [XIsoOfEq_hom_comp_star_d_assoc, star_f_star_d_assoc, star_f_XIsoOfEq_assoc,
        XIsoOfEq_hom_comp_XIsoOfEq_hom_assoc, star_d_XIsoOfEq_assoc]
    · simp only [assoc, Linear.units_smul_comp, Linear.comp_units_smul,
        cone.star_fstX_d_assoc T.i₀ _ _ _ hi, star_fstX_ΨF_assoc]
      simp only [homotopyCofiber_d, d_sndX T.i₁ r (r - 1) h, neg_comp, assoc, star_fstX_ΨF_assoc,
        add_comp, comp_add, Linear.units_smul_comp, Linear.comp_units_smul, inrX_fstX_assoc,
        inlX_fstX_assoc, inrX_sndX, inlX_sndX, inrX_sndX_assoc, inlX_sndX_assoc, zero_comp,
        comp_zero, smul_zero, zero_add, add_zero, smul_neg, comp_id, Hom.comm, reassoc_of% h₀,
        XIsoOfEq_rfl, Iso.refl_hom, id_comp, ← T.comm_f]
      simp only [star_f_XIsoOfEq_assoc, star_d_XIsoOfEq_assoc, Int.negOnePow_succ, sub_add_cancel,
        smul_smul, neg_mul, Int.units_mul_self, one_smul, Units.neg_smul, smul_add]
      abel
  · apply ext_to_X T.i₁ (r - 1) (r - 1 - 1) (down_rel_pred (r - 1))
    · simp only [assoc, Linear.units_smul_comp, Linear.comp_units_smul,
        cone.star_sndX_d_assoc T.i₀ _ _ hi, star_sndX_ΨF_assoc]
      simp only [homotopyCofiber_d, d_fstX T.i₁ r (r - 1) (r - 1 - 1) h (down_rel_pred (r - 1)),
        comp_neg, assoc, star_fstX_ΨF_assoc, star_sndX_ΨF_assoc, add_comp, comp_add,
        Linear.units_smul_comp, Linear.comp_units_smul, inrX_fstX_assoc, inlX_fstX_assoc, inrX_fstX,
        inlX_fstX, zero_comp, comp_zero, smul_zero, zero_add, comp_id, h₁]
      simp only [XIsoOfEq_hom_comp_star_d_assoc, star_f_star_d_assoc, star_f_XIsoOfEq_assoc,
        XIsoOfEq_hom_comp_XIsoOfEq_hom_assoc, star_d_XIsoOfEq_assoc, star_i₁_star_j₁_assoc,
        negOnePow_sub_one, smul_smul, Int.units_mul_self, one_smul, Units.neg_smul, smul_neg,
        smul_add]
      abel
    · simp only [assoc, Linear.units_smul_comp, Linear.comp_units_smul,
        cone.star_sndX_d_assoc T.i₀ _ _ hi, star_sndX_ΨF_assoc]
      simp only [homotopyCofiber_d, d_sndX T.i₁ r (r - 1) h, assoc, star_fstX_ΨF_assoc,
        star_sndX_ΨF_assoc, add_comp, comp_add, Linear.units_smul_comp, Linear.comp_units_smul,
        inrX_fstX_assoc, inlX_fstX_assoc, inrX_sndX, inlX_sndX, inrX_sndX_assoc, inlX_sndX_assoc,
        zero_comp, comp_zero, smul_zero, zero_add, add_zero, comp_id, hT]
      simp only [star_f_XIsoOfEq_assoc, sub_add_cancel, smul_smul, Int.units_mul_self, one_smul,
        smul_add, comp_sub]
      abel

/-- **The relative duality map of the triad** `Ψ : Cone(i₀)^{N+2-*} ⟶ Cone(i₁)`, the chain-level
cap product `H^{N+2-*}(E, ∂₀) ⟶ H_*(E, ∂₁)` with the fundamental class (the duality of the map of
pairs `(∂₀₁C ⟶ ∂₀C) ⟶ (∂₁C ⟶ E)`).  In the coordinates `(α, β) ∈ ∂₀C^{N+1-r} ⊕ E^{N+2-r}` of
`Cone(i₀)^{N+2-r}` and `(x, y) ∈ ∂₁C_{r-1} ⊕ E_r` of `Cone(i₁)_r`:
`Ψ(α, β) = (i₁^* δφ₁ β + (-1)^r j₁ φ j₀^* α, δφ β + (-1)^{r+1} i₀ δφ₀ α)`. -/
def Ψ : dualComplex J (N + 1 + 1) (cone T.i₀) ⟶ cone T.i₁ where
  f := T.ΨF
  comm' r r' h := T.ΨF_comm r r' h

@[simp]
lemma Ψ_f (r : ℤ) : T.Ψ.f r = T.ΨF r := rfl

/-- `Ψ` is a Kar morphism `(Cone(i₀)^{N+2-*}, (p₀ ⊕ p_E)^*) ⟶ (Cone(i₁), p₁ ⊕ p_E)`. -/
lemma Ψ_kar : dualHom J (N + 1 + 1) T.coneIdem₀ ≫ T.Ψ ≫ T.coneIdem₁ = T.Ψ := by
  have hφ (k : ℤ) {Z : V} (g : P.C.X k ⟶ Z) : P.φ.f k ≫ P.p.f k ≫ g = P.φ.f k ≫ g := by
    rw [← assoc, ← comp_f, P.φ_comp_p]
  ext r
  apply cone.ext_star (J := J) T.i₀ (N + 1 + 1 - r) (N + 1 - r) (down_rel_sub (N + 1) r)
  · apply ext_to_X T.i₁ r (r - 1) (down_rel_pred r) <;> simp
  · apply ext_to_X T.i₁ r (r - 1) (down_rel_pred r) <;> simp

/-- The top of the triad is **Poincaré**: `Ψ` is a Kar homotopy equivalence (with Poincaré
faces, this is equivalent to Ranicki's condition that the `(N+2)`-dimensional pair
`(∂₀C ∪_{∂₀₁C} ∂₁C ⟶ E)` is Poincaré, by two-out-of-three on the ladder of the triple
`(E, ∂E, ∂₀C)`; see the module docstring). -/
def IsPoincareTop : Prop :=
  IsKarEquiv (dualHom J (N + 1 + 1) T.coneIdem₀) T.coneIdem₁ T.Ψ

/-- A **Poincaré triad**: both faces are Poincaré pairs and the top is Poincaré. -/
structure IsPoincare : Prop where
  face₀ : X₀.IsPoincare
  face₁ : X₁.IsPoincare
  top : T.IsPoincareTop

variable {T}

/-- **The faces of a Poincaré triad are Poincaré pairs**: face `0`. -/
@[simps!]
def pair₀ (h : T.IsPoincare) : PairOn P := X₀.toPairOn h.face₀

/-- **The faces of a Poincaré triad are Poincaré pairs**: face `1`. -/
@[simps!]
def pair₁ (h : T.IsPoincare) : PairOn P := X₁.toPairOn h.face₁

/-- The common boundary `∂₀₁C` of a Poincaré triad is null-cobordant (by either face). -/
lemma nullCobordant_bd (h : T.IsPoincare) : NullCobordant P :=
  nullCobordant_iff_nonempty_pairOn.2 ⟨pair₁ h⟩

end TriadOn

/-! ### Degenerate triads -/

section Degenerate

variable [HasBinaryBiproducts V]

/-- The chain map `Cone(0 : B ⟶ D) ⟶ D`, `(x, y) ↦ y`. -/
@[simps]
def coneZeroSnd (B D : ChainComplex V ℤ) : cone (0 : B ⟶ D) ⟶ D where
  f n := sndX (0 : B ⟶ D) n
  comm' n n' h := by simp [d_sndX (0 : B ⟶ D) n n' h]

@[reassoc (attr := simp)]
lemma inr_comp_coneZeroSnd (B D : ChainComplex V ℤ) : inr (0 : B ⟶ D) ≫ coneZeroSnd B D = 𝟙 D := by
  ext n; simp

/-- For the cone of a zero map, the Kar idempotent `0 ⊕ p` factors through `D`. -/
lemma coneMap_zero_eq {B D : ChainComplex V ℤ} (p : D ⟶ D) :
    coneMap (j := (0 : B ⟶ D)) (j' := (0 : B ⟶ D)) 0 p (by simp) =
      coneZeroSnd B D ≫ p ≫ inr (0 : B ⟶ D) := by
  ext n
  rw [coneMap_f _ n (n - 1) (down_rel_pred n)]
  simp

/-- `inr : (D, p) ⟶ (Cone(0 : B ⟶ D), 0 ⊕ p)` is a Kar isomorphism. -/
lemma isKarEquiv_inr_zero {B D : ChainComplex V ℤ} {p : D ⟶ D} (hp : p ≫ p = p) :
    IsKarEquiv p (coneMap (j := (0 : B ⟶ D)) (j' := (0 : B ⟶ D)) 0 p (by simp))
      (p ≫ inr (0 : B ⟶ D)) := by
  rw [coneMap_zero_eq]
  have hp' : p ≫ p ≫ inr (0 : B ⟶ D) = p ≫ inr (0 : B ⟶ D) := by rw [reassoc_of% hp]
  refine ⟨coneZeroSnd B D ≫ p, by simp [hp], ⟨Homotopy.ofEq ?_⟩, ⟨Homotopy.ofEq ?_⟩⟩
  · simp [hp']
  · simp [hp]

variable {P : SymPoincare J N}

namespace TriadOn

/-- **The cylinder** `X × I` rel `∂X` on a pair `X`: the triad `(D; X, X; C)` with
`i₀ = i₁ = p_D` and top structure `0` (`θ = δφ - δφ = 0`).  Its top is Poincaré for every `X`
(both cones are Kar-contractible), so it is a Poincaré triad iff `X` is a Poincaré pair. -/
@[simps]
def cylinder (X : PairData P) : TriadOn X X where
  E := X.D
  pE := X.pD
  pE_idem := X.pD_idem
  support := X.support.mono le_rfl (by omega)
  i₀ := X.pD
  i₀_kar := by simp
  i₁ := X.pD
  i₁_kar := by simp
  comm := rfl
  δφ := Homotopy.ofEq (by ext r; simp [triadCycle_f])
  δφ_kar r r' := by simp [Homotopy.ofEq]
  symm := by
    rw [IsSymmHomotopy, transposeHomotopy_hom]
    funext r r'
    simp [Homotopy.ofEq, transposeHomFamily]

/-- The Kar idempotent of `Cone(p_D)` is null-homotopic. -/
def coneIdemContraction (X : PairData P) :
    Homotopy (coneMap (j := X.pD) (j' := X.pD) X.pD X.pD (by simp)) 0 :=
  homotopyCongr (coneNullHomotopy X.pD X.pD X.pD)
    (coneMap_eq_of_eq _ _ (by simp) (by simp)) rfl

lemma cylinder_isPoincareTop (X : PairData P) : (cylinder X).IsPoincareTop :=
  isKarEquiv_of_contractible _
    (homotopyCongr (dualHomotopy J (N + 1 + 1) (coneIdemContraction X)) rfl (dualHom_zero _ _))
    (coneIdemContraction X)

lemma cylinder_isPoincare {X : PairData P} (h : X.IsPoincare) : (cylinder X).IsPoincare :=
  ⟨h, h, cylinder_isPoincareTop X⟩

end TriadOn

namespace PairData

/-- **The empty face** `(C ⟶ 0)`: the Kar complex `(C, 0)` (which is zero) with `j = 0` and
`δφ = 0`.  A triad with face `zero P` and top `E` is an `(N+2)`-dimensional pair `(∂₀C ⟶ E)` whose
boundary is the pair `(∂₀₁C ⟶ ∂₀C)` (the input shape of the relative boundary construction). -/
@[simps, implicit_reducible]
def zero (P : SymPoincare J N) : PairData P where
  D := P.C
  pD := 0
  pD_idem := by simp
  support _ _ := rfl
  j := 0
  j_kar := by simp
  δφ := Homotopy.ofEq (by simp)
  δφ_kar r r' := by simp [Homotopy.ofEq]
  symm := by
    rw [IsSymmHomotopy, transposeHomotopy_hom]
    funext r r'
    simp [Homotopy.ofEq, transposeHomFamily]

omit [HasBinaryBiproducts V] in
@[simp]
lemma relTop_zero_δφ (r : ℤ) : relTop (zero P).δφ r = 0 := by
  simp [relTop, Homotopy.ofEq]

/-- The empty face on a boundary with `p = 0` is a Poincaré pair. -/
lemma zero_isPoincare (hP : P.p = 0) : (zero P).IsPoincare := by
  have h0 : (zero P).coneIdem = 0 := by
    rw [coneIdem, ← coneMap_zero]
    exact coneMap_eq_of_eq _ _ hP rfl
  rw [IsPoincare, h0, dualHom_zero]
  exact ⟨0, by simp, ⟨Homotopy.ofEq (by simp)⟩, ⟨Homotopy.ofEq (by simp)⟩⟩

end PairData

namespace TriadOn

variable {X₀ : PairData P} {E : ChainComplex V ℤ} (i : X₀.D ⟶ E)

omit [HasBinaryBiproducts V] in
/-- The top cycle of a triad with empty second face is `i δφ₀ i^*`. -/
lemma triadCycle_zero_f (h : X₀.j ≫ i = (PairData.zero P).j ≫ 0) (r : ℤ) :
    (triadCycle X₀ (PairData.zero P) i 0 h).f r =
      J.star (i.f (N + 1 - r)) ≫ relTop X₀.δφ r ≫ i.f r := by
  simp [triadCycle_f]

omit [HasBinaryBiproducts V] in
/-- **An `(N+2)`-dimensional pair whose boundary is the pair `W`** ("relative pair", the input
shape of the relative boundary construction): the triad `(E; W, ∅; P)` with `i : ∂W ⟶ E`,
`j_W i = 0`, and top structure a family `H` with `i^* δφ_W i = δH + Hd` **on the nose** — the
output shape of the relative lift `LiftComplex.RelLift.Cascade` (`relH_comm`, `relH_symm`) for
`ψ = relTop δφ_W`. -/
def ofRel (pE : E ⟶ E) (hpE : pE ≫ pE = pE) (hs : SupportedIn pE 0 (N + 1 + 1))
    (hi_kar : X₀.pD ≫ i ≫ pE = i) (hi : X₀.j ≫ i = 0)
    (H : ∀ r r', (dualComplex J (N + 1) E).X r ⟶ E.X r')
    (H_shape : ∀ r r', ¬ (ComplexShape.down ℤ).Rel r' r → H r r' = 0)
    (H_comm : ∀ r, J.star (i.f (N + 1 - r)) ≫ relTop X₀.δφ r ≫ i.f r =
      (dualComplex J (N + 1) E).d r (r - 1) ≫ H (r - 1) r + H r (r + 1) ≫ E.d (r + 1) r)
    (H_kar : ∀ r r', (dualHom J (N + 1) pE).f r ≫ H r r' ≫ pE.f r' = H r r')
    (H_symm : transposeHomFamily J (N + 1) (C := E) (D := E) H = H) :
    TriadOn X₀ (PairData.zero P) where
  E := E
  pE := pE
  pE_idem := hpE
  support := hs
  i₀ := i
  i₀_kar := hi_kar
  i₁ := 0
  i₁_kar := by simp
  comm := by simp [hi]
  δφ :=
    { hom := H
      zero := H_shape
      comm r := by
        rw [dNext_eq _ (show (ComplexShape.down ℤ).Rel r (r - 1) by simp),
          prevD_eq _ (show (ComplexShape.down ℤ).Rel (r + 1) r by simp), triadCycle_zero_f,
          H_comm r, zero_f, add_zero] }
  δφ_kar := H_kar
  symm := by rw [IsSymmHomotopy, transposeHomotopy_hom]; exact H_symm

omit [HasBinaryBiproducts V] in
@[simp]
lemma ofRel_i₀ (pE : E ⟶ E) (hpE hs hi_kar hi H H_shape H_comm H_kar H_symm) :
    (ofRel (X₀ := X₀) i pE hpE hs hi_kar hi H H_shape H_comm H_kar H_symm).i₀ = i := rfl

omit [HasBinaryBiproducts V] in
lemma ofRel_δφ_hom (pE : E ⟶ E) (hpE hs hi_kar hi H H_shape H_comm H_kar H_symm) :
    (ofRel (X₀ := X₀) i pE hpE hs hi_kar hi H H_shape H_comm H_kar H_symm).δφ.hom = H := rfl

end TriadOn

namespace PairData

omit [HasBinaryBiproducts V] in
/-- The relative structure of a closed complex `Q` viewed as a pair with empty boundary:
`δφ_{r-1, r} = φ_r` (cast). -/
def closedHom (Q : SymPoincare J (N + 1)) (i k : ℤ) : (dualComplex J N Q.C).X i ⟶ Q.C.X k :=
  if h : i + 1 = k then (Q.C.XIsoOfEq (by omega : N - i = N + 1 - k)).hom ≫ Q.φ.f k else 0

omit [HasBinaryBiproducts V] in
lemma closedHom_eq (Q : SymPoincare J (N + 1)) (i k : ℤ) (h : i + 1 = k) :
    closedHom Q i k = (Q.C.XIsoOfEq (by omega : N - i = N + 1 - k)).hom ≫ Q.φ.f k := dite_eq_left h

omit [HasBinaryBiproducts V] in
lemma closedHom_eq_zero (Q : SymPoincare J (N + 1)) (i k : ℤ) (h : ¬ i + 1 = k) :
    closedHom Q i k = 0 := dite_eq_right h

omit [HasBinaryBiproducts V] in
/-- `φ_a^*` commutes with casts of the index. -/
@[reassoc]
lemma star_φ_f_XIsoOfEq {M : ℤ} {C : ChainComplex V ℤ} (φ : dualComplex J M C ⟶ C) {a a' : ℤ}
    (h : a = a') (h' : M - a = M - a') :
    J.star (φ.f a) ≫ (C.XIsoOfEq h').hom = (C.XIsoOfEq h).hom ≫ J.star (φ.f a') := by
  subst h; simp

omit [HasBinaryBiproducts V] in
lemma closedHom_symm (Q : SymPoincare J (N + 1)) :
    transposeHomFamily J N (C := Q.C) (D := Q.C) (closedHom Q) = closedHom Q := by
  funext r k
  by_cases h : r + 1 = k
  · subst h
    have hs := congrArg (fun f ↦ f.f (r + 1)) Q.symm
    simp only [transposeHom_f] at hs
    conv_rhs => rw [closedHom_eq Q r (r + 1) rfl, ← hs]
    simp only [transposeHomFamily, closedHom_eq Q (N - (r + 1)) (N - r) (by omega), bidual_hom_f,
      J.star_comp, star_XIsoOfEq_hom', Linear.comp_units_smul, smul_smul, assoc]
    rw [← star_φ_f_XIsoOfEq_assoc Q.φ (by omega : N - r = N + 1 - (r + 1)) (by omega),
      ← Int.negOnePow_add]
    simp only [XIsoOfEq, eqToIso.hom, eqToHom_trans]
    congr 2
    ring
  · simp [transposeHomFamily, closedHom_eq_zero Q _ _ (by omega : ¬ N - k + 1 = N - r),
      closedHom_eq_zero Q r k h]

/-- **A closed `(N+1)`-dimensional complex `Q` as a pair with empty boundary**: the pair
`(0 : (C, 0) ⟶ (C, p), (φ, 0))` on the zero boundary `(C, 0, 0)`, whose relative structure is
`φ`.  It is a Poincaré pair (`isPoincare_ofClosed`). -/
@[simps, implicit_reducible]
def ofClosed (Q : SymPoincare J (N + 1)) : PairData (SymPoincare.zero (J := J) (N := N) Q.C) where
  D := Q.C
  pD := Q.p
  pD_idem := Q.p_idem
  support := Q.support
  j := 0
  j_kar := by simp
  δφ :=
    { hom := closedHom Q
      zero i k h := closedHom_eq_zero Q i k (by simp only [ComplexShape.down_Rel] at h; omega)
      comm i := by
        rw [dNext_eq _ (show (ComplexShape.down ℤ).Rel i (i - 1) by simp),
          prevD_eq _ (show (ComplexShape.down ℤ).Rel (i + 1) i by simp),
          closedHom_eq Q (i - 1) i (by omega), closedHom_eq Q i (i + 1) rfl]
        have hφ := Q.φ.comm (i + 1) i
        simp only [SymPoincare.zero_φ, comp_zero, zero_f, add_zero, assoc,
          Linear.units_smul_comp, hφ, star_d_XIsoOfEq_assoc, Int.negOnePow_succ, Units.neg_smul,
          neg_comp, comp_neg, Linear.comp_units_smul, XIsoOfEq_hom_comp_star_d_assoc]
        abel }
  δφ_kar r k := by
    by_cases h : r + 1 = k
    · simp only [closedHom_eq Q r k h, dualHom_f, assoc, star_f_XIsoOfEq_assoc]
      rw [← assoc (J.star _), ← dualHom_f, ← comp_f, Q.dualHom_p_comp_φ, ← comp_f, Q.φ_comp_p]
    · simp [closedHom_eq_zero Q r k h]
  symm := by
    rw [IsSymmHomotopy, transposeHomotopy_hom]
    exact closedHom_symm Q

omit [HasBinaryBiproducts V] in
@[simp]
lemma relTop_ofClosed (Q : SymPoincare J (N + 1)) (r : ℤ) :
    relTop (ofClosed Q).δφ r = Q.φ.f r := by
  change (Q.C.XIsoOfEq (by omega : N + 1 - r = N - (r - 1))).hom ≫ closedHom Q (r - 1) r = _
  rw [closedHom_eq Q (r - 1) r (by omega)]
  simp

lemma relDuality_ofClosed (Q : SymPoincare J (N + 1)) :
    relDuality (ofClosed Q).δφ = dualHom J (N + 1) (inr (0 : Q.C ⟶ Q.C)) ≫ Q.φ := by
  ext r
  simp [relDuality_f]

/-- A closed Poincaré complex is a Poincaré pair with empty boundary. -/
theorem isPoincare_ofClosed (Q : SymPoincare J (N + 1)) : (ofClosed Q).IsPoincare := by
  rw [IsPoincare, relDuality_ofClosed]
  have hc : (ofClosed Q).coneIdem =
      coneMap (j := (0 : Q.C ⟶ Q.C)) (j' := (0 : Q.C ⟶ Q.C)) 0 Q.p (by simp) := rfl
  rw [hc]
  have h₁ := (isKarEquiv_inr_zero (B := Q.C) Q.p_idem).dualHom (J := J) (N := N + 1)
  refine (h₁.comp Q.poincare (dualHom_idem (coneMap_idem _ (by simp) Q.p_idem))
    (dualHom_idem Q.p_idem) Q.p_idem).of_eq ?_
  rw [dualHom_comp, assoc, Q.dualHom_p_comp_φ]

end PairData

namespace TriadOn

/-- **An `(N+2)`-dimensional pair as a triad** `(D; ∂D, ∅; ∅)` ("degenerate faces"): the
boundary `Y.bd` becomes the closed face `PairData.ofClosed Y.bd` on the zero `N`-dimensional
boundary, the second face is empty, `i₀ = j`, `i₁ = 0`, and the top structure is `δφ` itself
(`θ = j φ j^*`).  `Ψ = inr ∘ Ψ_Y` (`Ψ_ofPair`), so it is a Poincaré triad (`isPoincare_ofPair`). -/
@[implicit_reducible]
def ofPair (Y : SymPair J (N + 1)) :
    TriadOn (PairData.ofClosed Y.bd)
      (PairData.zero (SymPoincare.zero (J := J) (N := N) Y.bd.C)) where
  E := Y.D
  pE := Y.pD
  pE_idem := Y.pD_idem
  support := Y.support
  i₀ := Y.j
  i₀_kar := Y.j_kar
  i₁ := 0
  i₁_kar := by simp
  comm := by simp
  δφ := homotopyCongr Y.δφ (by ext r; simp [triadCycle_f]) rfl
  δφ_kar := Y.δφ_kar
  symm := Y.symm

@[simp]
lemma ofPair_E (Y : SymPair J (N + 1)) : (ofPair Y).E = Y.D := rfl

@[simp]
lemma ofPair_i₀ (Y : SymPair J (N + 1)) : (ofPair Y).i₀ = Y.j := rfl

@[simp]
lemma ofPair_i₁ (Y : SymPair J (N + 1)) : (ofPair Y).i₁ = 0 := rfl

@[simp]
lemma ofPair_pE (Y : SymPair J (N + 1)) : (ofPair Y).pE = Y.pD := rfl

@[simp]
lemma ofPair_top (Y : SymPair J (N + 1)) (r : ℤ) : (ofPair Y).top r = relTop Y.δφ r := rfl

lemma Ψ_ofPair (Y : SymPair J (N + 1)) :
    (ofPair Y).Ψ = relDuality Y.δφ ≫ inr (0 : Y.bd.C ⟶ Y.D) := by
  ext r
  simp [ΨF]

lemma ofPair_isPoincareTop (Y : SymPair J (N + 1)) : (ofPair Y).IsPoincareTop := by
  rw [IsPoincareTop, Ψ_ofPair]
  refine (Y.poincare.comp (isKarEquiv_inr_zero Y.pD_idem) Y.dualHom_coneIdem_idem Y.pD_idem
    (coneMap_idem _ (by simp) Y.pD_idem)).of_eq ?_
  rw [← assoc, Y.Ψ_comp_pD]

/-- **A Poincaré pair is a Poincaré triad** with degenerate faces. -/
theorem isPoincare_ofPair (Y : SymPair J (N + 1)) : (ofPair Y).IsPoincare :=
  ⟨PairData.isPoincare_ofClosed _, PairData.zero_isPoincare rfl, ofPair_isPoincareTop Y⟩

end TriadOn

end Degenerate

/-! ### Supports: pairs with objects in a full subcategory -/

section Lift

variable [HasBinaryBiproducts V] {U : ObjectProperty V} [IsAdditiveSub U]

/-- The inclusion of the full subcategory `U`, as a duality-preserving functor. -/
abbrev subInvIncl (J : StrictInvolution V) (U : ObjectProperty V) : InvFunctor (subInv J U) J :=
  ⟨U.ι, fun _ ↦ rfl⟩

omit [HasBinaryBiproducts V] [IsAdditiveSub U] in
/-- Kar equivalences are reflected by the inclusion of a full subcategory. -/
lemma isKarEquiv_of_map_ι {K L : ChainComplex U.FullSubcategory ℤ} {e : K ⟶ K} {e' : L ⟶ L}
    {f : K ⟶ L}
    (h : IsKarEquiv ((U.ι.mapHomologicalComplex _).map e) ((U.ι.mapHomologicalComplex _).map e')
      ((U.ι.mapHomologicalComplex _).map f)) : IsKarEquiv e e' f := by
  obtain ⟨g, hg, ⟨H₁⟩, ⟨H₂⟩⟩ := h
  refine ⟨liftHom g, ?_, ⟨liftHomotopy (homotopyCongr H₁ ?_ rfl)⟩,
    ⟨liftHomotopy (homotopyCongr H₂ ?_ rfl)⟩⟩
  · ext r; exact congrArg (fun φ ↦ φ.f r) hg
  · ext r; rfl
  · ext r; rfl

namespace SymPair

variable (X : SymPair J N) (hC : ∀ r, U (X.bd.C.X r)) (hD : ∀ r, U (X.D.X r))

/-- The lifted boundary map. -/
abbrev liftJ : liftComplex U X.bd.C hC ⟶ liftComplex U X.D hD := liftHom X.j

/-- The lifted relative structure. -/
def liftδφ :
    Homotopy (dualHom (subInv J U) N (X.liftJ hC hD) ≫ (X.bd.lift hC).φ ≫ X.liftJ hC hD) 0 :=
  liftHomotopy (homotopyCongr X.δφ (by ext r; rfl) (by ext r; rfl))

omit [IsAdditiveSub U] in
lemma liftδφ_hom (r r' : ℤ) : ((X.liftδφ hC hD).hom r r').hom = X.δφ.hom r r' := rfl

omit [IsAdditiveSub U] in
lemma relDuality_mapRel_liftδφ :
    relDuality ((subInvIncl J U).mapRel (X.liftδφ hC hD)) = relDuality X.δφ := by
  ext r
  simp [relDuality_f, relTop, liftδφ_hom]
  rfl

/-- The lifted idempotent of the top. -/
abbrev liftPD : liftComplex U X.D hD ⟶ liftComplex U X.D hD := liftHom X.pD

omit [IsAdditiveSub U] in
lemma liftPD_idem : X.liftPD hD ≫ X.liftPD hD = X.liftPD hD := by
  ext r; exact congrArg (fun f ↦ f.f r) X.pD_idem

omit [IsAdditiveSub U] in
lemma liftJ_kar : (X.bd.lift hC).p ≫ X.liftJ hC hD ≫ X.liftPD hD = X.liftJ hC hD := by
  ext r; exact congrArg (fun f ↦ f.f r) X.j_kar

lemma lift_poincare : IsKarEquiv (dualHom (subInv J U) (N + 1)
      (coneMap (X.bd.lift hC).p (X.liftPD hD)
        (comm_of_kar (X.bd.lift hC).p_idem (X.liftPD_idem hD) (X.liftJ_kar hC hD))))
      (X.liftPD hD) (relDuality (X.liftδφ hC hD)) := by
  apply isKarEquiv_of_map_ι
  let α := ((subInvIncl J U).mapDualIso (N + 1) (cone (X.liftJ hC hD))) ≪≫
    dualIso J (N + 1) (asIso ((subInvIncl J U).coneComparison (X.liftJ hC hD)))
  have h := X.poincare.conjIso α.symm
  convert h using 2
  · rfl
  · have e := (subInvIncl J U).coneComparison_comp_map_coneMap (X.liftJ hC hD)
      (comm_of_kar (X.bd.lift hC).p_idem (X.liftPD_idem hD) (X.liftJ_kar hC hD))
    have e' : (subInvIncl J U).mapH (coneMap (X.bd.lift hC).p (X.liftPD hD)
        (comm_of_kar (X.bd.lift hC).p_idem (X.liftPD_idem hD) (X.liftJ_kar hC hD))) =
        inv ((subInvIncl J U).coneComparison (X.liftJ hC hD)) ≫ coneMap X.bd.p X.pD
          (comm_of_kar X.bd.p_idem X.pD_idem X.j_kar) ≫
            (subInvIncl J U).coneComparison (X.liftJ hC hD) := by
      rw [← cancel_epi ((subInvIncl J U).coneComparison (X.liftJ hC hD)), e,
        IsIso.hom_inv_id_assoc]
      rfl
    have e'' := (subInvIncl J U).dualHom_mapH (N := N + 1) (coneMap (X.bd.lift hC).p (X.liftPD hD)
      (comm_of_kar (X.bd.lift hC).p_idem (X.liftPD_idem hD) (X.liftJ_kar hC hD)))
    rw [← cancel_epi ((subInvIncl J U).mapDualIso (N + 1) _).inv,
      ← cancel_mono ((subInvIncl J U).mapDualIso (N + 1) _).hom]
    rw [assoc, ← e'', e']
    erw [dualHom_comp, dualHom_comp]
    simp only [α, Iso.symm_inv, Iso.symm_hom, Iso.trans_hom, Iso.trans_inv, dualIso_hom,
      dualIso_inv, asIso_hom, asIso_inv, assoc]
    have key {P Q R R' : ChainComplex V ℤ} (m : P ≅ Q) (f : Q ⟶ R) (g₁ : R ⟶ R') (g₂ : R' ⟶ Q) :
        f ≫ g₁ ≫ g₂ = m.inv ≫ ((m.hom ≫ f) ≫ g₁ ≫ g₂ ≫ m.inv) ≫ m.hom := by simp
    exact key _ _ _ _
  · rfl
  · apply heq_of_eq
    have h1 := (subInvIncl J U).dualHom_coneComparison_comp_relDuality (N := N) (X.liftδφ hC hD)
    rw [InvFunctor.mapDual_eq (Φ := subInvIncl J U) (relDuality (X.liftδφ hC hD))] at h1
    have h2 : (subInvIncl J U).mapH (relDuality (X.liftδφ hC hD)) =
        α.hom ≫ relDuality ((subInvIncl J U).mapRel (X.liftδφ hC hD)) := by
      simp only [α, Iso.trans_hom, dualIso_hom, asIso_hom, assoc]
      rw [h1, Iso.hom_inv_id_assoc]
    exact h2.trans (congrArg (α.hom ≫ ·) (X.relDuality_mapRel_liftδφ hC hD))

/-- **A Poincaré pair with all objects in `U` lifts to the full subcategory `U`** (the supports
needed by `LiftingPairUnique`: a face of a triad which is a null-cobordism over `Kar U`). -/
def lift : SymPair (subInv J U) N where
  bd := X.bd.lift hC
  D := liftComplex U X.D hD
  pD := X.liftPD hD
  pD_idem := X.liftPD_idem hD
  support r hr := ObjectProperty.hom_ext _ (X.support r hr)
  j := X.liftJ hC hD
  j_kar := X.liftJ_kar hC hD
  δφ := X.liftδφ hC hD
  δφ_kar r r' := ObjectProperty.hom_ext _ (X.δφ_kar r r')
  symm := by
    have h := X.symm
    rw [IsSymmHomotopy, transposeHomotopy_hom] at h ⊢
    funext r r'
    apply ObjectProperty.hom_ext
    have h' := congrFun (congrFun h r) r'
    simp [transposeHomFamily, liftδφ_hom] at h' ⊢
    exact h'
  poincare := X.lift_poincare hC hD

@[simp]
lemma lift_bd : (X.lift hC hD).bd = X.bd.lift hC := rfl

/-- Including the lifted pair recovers the pair (on the underlying data). -/
lemma map_lift_bd : ((X.lift hC hD).map (subInvIncl J U)).bd = X.bd := rfl

include hD in
/-- The boundary of a Poincaré pair with all objects in `U` is null-cobordant in `U`. -/
theorem nullCobordant_lift : NullCobordant (X.bd.lift hC) := ⟨X.lift hC hD, rfl⟩

end SymPair

/-- **The consumer form for `LiftingPairUnique`**: if the second face of a Poincaré triad and its
boundary lie in `U`, the boundary is null-cobordant in `U`. -/
theorem TriadOn.nullCobordant_lift {P : SymPoincare J N} {X₀ X₁ : PairData P}
    {T : TriadOn X₀ X₁} (h : T.IsPoincare) (hC : ∀ r, U (P.C.X r)) (hD : ∀ r, U (X₁.D.X r)) :
    NullCobordant (P.lift hC) :=
  (TriadOn.pair₁ h).toPair.nullCobordant_lift hC hD

/-- The same for a Karoubi filtration `F`: a Poincaré pair over `A` with all objects in `F.U`
gives a null-cobordism of `X.bdLift F hU` over `F.sub`. -/
theorem SymPair.nullCobordant_bdLift {A : InvCat} (F : KaroubiFiltration A) (X : SymPair A.inv N)
    (hU : ∀ r, F.U (X.bd.C.X r)) (hD : ∀ r, F.U (X.D.X r)) : NullCobordant (X.bdLift F hU) :=
  X.nullCobordant_lift hU hD

end Lift

/-! ### Orientation reversal -/

namespace PairData

variable {P : SymPoincare J N}

/-- `-(C ⊂ D, (δφ, φ)) = (C ⊂ D, (-δφ, -φ))`, a pair datum on `-P`. -/
@[implicit_reducible]
def neg (X : PairData P) : PairData P.neg where
  D := X.D
  pD := X.pD
  pD_idem := X.pD_idem
  support := X.support
  j := X.j
  j_kar := X.j_kar
  δφ := homotopyCongr (X.δφ.smul (-1 : ℤ)) (by simp) (by simp)
  δφ_kar r r' := by
    change _ ≫ ((-1 : ℤ) • X.δφ.hom r r') ≫ _ = (-1 : ℤ) • X.δφ.hom r r'
    rw [Preadditive.zsmul_comp, Preadditive.comp_zsmul, X.δφ_kar]
  symm := by
    have := X.symm
    rw [IsSymmHomotopy, transposeHomotopy_hom] at this ⊢
    funext r r'
    simpa [transposeHomFamily] using congrFun (congrFun this r) r'

@[simp] lemma neg_D (X : PairData P) : X.neg.D = X.D := rfl
@[simp] lemma neg_pD (X : PairData P) : X.neg.pD = X.pD := rfl
@[simp] lemma neg_j (X : PairData P) : X.neg.j = X.j := rfl

@[simp]
lemma relTop_neg (X : PairData P) (r : ℤ) : relTop X.neg.δφ r = -relTop X.δφ r := by
  simp [relTop, neg]

variable [HasBinaryBiproducts V]

lemma neg_isPoincare {X : PairData P} (h : X.IsPoincare) : X.neg.IsPoincare :=
  (X.toPairOn h).toPair.neg.poincare

end PairData

namespace TriadOn

variable {P : SymPoincare J N} {X₀ X₁ : PairData P} (T : TriadOn X₀ X₁)

/-- The orientation reversal `-T`: all structures negated, a triad with faces `-X₀`, `-X₁` on
`-P`. -/
@[implicit_reducible]
def neg : TriadOn X₀.neg X₁.neg where
  E := T.E
  pE := T.pE
  pE_idem := T.pE_idem
  support := T.support
  i₀ := T.i₀
  i₀_kar := T.i₀_kar
  i₁ := T.i₁
  i₁_kar := T.i₁_kar
  comm := T.comm
  δφ := homotopyCongr (T.δφ.smul (-1 : ℤ))
    (by ext r; simp only [triadCycle_f, PairData.relTop_neg, neg_comp, comp_neg, zsmul_f_apply,
      PairData.neg_D]; simp; abel) (by simp)
  δφ_kar r r' := by
    change _ ≫ ((-1 : ℤ) • T.δφ.hom r r') ≫ _ = (-1 : ℤ) • T.δφ.hom r r'
    rw [Preadditive.zsmul_comp, Preadditive.comp_zsmul, T.δφ_kar]
  symm := by
    have := T.symm
    rw [IsSymmHomotopy, transposeHomotopy_hom] at this ⊢
    funext r r'
    simpa [transposeHomFamily] using congrFun (congrFun this r) r'

@[simp] lemma neg_E : T.neg.E = T.E := rfl
@[simp] lemma neg_pE : T.neg.pE = T.pE := rfl
@[simp] lemma neg_i₀ : T.neg.i₀ = T.i₀ := rfl
@[simp] lemma neg_i₁ : T.neg.i₁ = T.i₁ := rfl

@[simp]
lemma neg_top (r : ℤ) : T.neg.top r = -T.top r := by
  simp [top, hTop, neg]

variable [HasBinaryBiproducts V]

lemma Ψ_neg : T.neg.Ψ = -T.Ψ := by
  ext r
  simp [ΨF]
  abel

lemma neg_isPoincare {T : TriadOn X₀ X₁} (h : T.IsPoincare) : T.neg.IsPoincare :=
  ⟨PairData.neg_isPoincare h.face₀, PairData.neg_isPoincare h.face₁, by
    rw [IsPoincareTop, Ψ_neg]; exact h.top.neg⟩

end TriadOn

/-! ### Exchanging the faces -/

namespace TriadOn

variable {P : SymPoincare J N} {X₀ X₁ : PairData P} (T : TriadOn X₀ X₁)

/-- **The swapped triad** `(E; X₁, X₀; P)`: the faces are exchanged and the top structure is
negated (the union `X₁ ∪ -X₀` is `-(X₀ ∪ -X₁)`); `Ψ(T.swap) = -TΨ(T)` (`Ψ_swap`). -/
@[implicit_reducible]
def swap : TriadOn X₁ X₀ where
  E := T.E
  pE := T.pE
  pE_idem := T.pE_idem
  support := T.support
  i₀ := T.i₁
  i₀_kar := T.i₁_kar
  i₁ := T.i₀
  i₁_kar := T.i₀_kar
  comm := T.comm.symm
  δφ := homotopyCongr (T.δφ.smul (-1 : ℤ)) (by ext r; simp [triadCycle_f]) (by simp)
  δφ_kar r r' := by
    change _ ≫ ((-1 : ℤ) • T.δφ.hom r r') ≫ _ = (-1 : ℤ) • T.δφ.hom r r'
    rw [Preadditive.zsmul_comp, Preadditive.comp_zsmul, T.δφ_kar]
  symm := by
    have := T.symm
    rw [IsSymmHomotopy, transposeHomotopy_hom] at this ⊢
    funext r r'
    simpa [transposeHomFamily] using congrFun (congrFun this r) r'

@[simp] lemma swap_E : T.swap.E = T.E := rfl
@[simp] lemma swap_pE : T.swap.pE = T.pE := rfl
@[simp] lemma swap_i₀ : T.swap.i₀ = T.i₁ := rfl
@[simp] lemma swap_i₁ : T.swap.i₁ = T.i₀ := rfl

@[simp]
lemma swap_top (r : ℤ) : T.swap.top r = -T.top r := by
  simp [top, hTop, swap]

/-- The top structure is strictly symmetric in dimension `N + 2`. -/
lemma top_transpose (r : ℤ) : (r * (N + 1 + 1 - r)).negOnePow •
      (J.star (T.top (N + 1 + 1 - r)) ≫ eqToHom (congrArg T.E.X (sub_sub_cancel (N + 1 + 1) r))) =
      T.top r :=
  hTop_transpose T.δφ T.symm r

variable [HasBinaryBiproducts V]

@[reassoc]
lemma star_ΨF_comp_sndX (s : ℤ) : J.star (T.ΨF s) ≫ sndX T.i₀ (N + 1 + 1 - s) =
    J.star (T.top s ≫ inrX T.i₁ s +
      J.star (T.i₁.f (N + 1 + 1 - s)) ≫
        (X₁.D.XIsoOfEq (by omega : N + 1 + 1 - s = N + 1 - (s - 1))).hom ≫
          relTop X₁.δφ (s - 1) ≫ inlX T.i₁ (s - 1) s (down_rel_pred s)) := by
  rw [← star_sndX_ΨF, J.star_comp, J.star_star]

@[reassoc]
lemma star_ΨF_comp_fstX (s k : ℤ) (hk : (ComplexShape.down ℤ).Rel (N + 1 + 1 - s) k) :
    J.star (T.ΨF s) ≫ fstX T.i₀ (N + 1 + 1 - s) k hk =
      J.star ((X₀.D.XIsoOfEq (by simp at hk; omega : k = N + 1 - s)).hom ≫
      ((s + 1).negOnePow • (relTop X₀.δφ s ≫ T.i₀.f s ≫ inrX T.i₁ s) +
        s.negOnePow • (J.star (X₀.j.f (N + 1 - s)) ≫
          (P.C.XIsoOfEq (by omega : N + 1 - s = N - (s - 1))).hom ≫ P.φ.f (s - 1) ≫
            X₁.j.f (s - 1) ≫ inlX T.i₁ (s - 1) s (down_rel_pred s)))) := by
  rw [← star_fstX_ΨF, J.star_comp, J.star_star]

lemma Ψ_swap : T.swap.Ψ = -transposeHom J (N + 1 + 1) T.Ψ := by
  ext r
  apply cone.ext_star (J := J) T.swap.i₀ (N + 1 + 1 - r) (N + 1 - r) (down_rel_sub (N + 1) r)
  · apply ext_to_X T.swap.i₁ r (r - 1) (down_rel_pred r)
    · simp only [Ψ_f, neg_f_apply, comp_neg, neg_comp, transposeHom_f, Linear.units_smul_comp,
        Linear.comp_units_smul, assoc, star_fstX_ΨF_assoc]
      erw [eqToHom_fstX (j := T.i₀) (sub_sub_cancel (N + 1 + 1) r) _
        (down_rel_sub (N + 1) (N + 1 + 1 - r)) (down_rel_pred r)]
      rw [T.star_ΨF_comp_fstX_assoc]
      simp [J.star_add, J.star_comp]
      rw [cone.star_fstX_inlX'_assoc (J := J) T.i₁,
        star_φ_f_eq P.symm (N + 1 + 1 - r - 1) (r - 1) (by omega)]
      rw [← star_f_XIsoOfEq_assoc]
      simp only [Linear.units_smul_comp, Linear.comp_units_smul, smul_smul, assoc,
        XIsoOfEq_hom_comp_XIsoOfEq_hom_assoc, XIsoOfEq_comp_f_comp_eqToHom]
      rw [← Units.neg_smul]
      congr 1
      triad_sign_tac
    · simp only [Ψ_f, neg_f_apply, comp_neg, neg_comp, transposeHom_f, Linear.units_smul_comp,
        Linear.comp_units_smul, assoc, star_fstX_ΨF_assoc]
      erw [eqToHom_sndX (j := T.i₀) (sub_sub_cancel (N + 1 + 1) r)]
      rw [T.star_ΨF_comp_sndX_assoc]
      simp [J.star_add, J.star_comp]
      rw [cone.star_fstX_inlX'_assoc (J := J) T.i₁, relTop_eq_hTop,
        star_hTop X₁.δφ X₁.symm (N + 1 + 1 - r - 1) r (by omega)]
      simp only [Linear.units_smul_comp, Linear.comp_units_smul, smul_smul, assoc, XIsoOfEq,
        eqToIso.hom, eqToHom_trans_assoc, eqToHom_refl, id_comp]
      rw [← Units.neg_smul]
      congr 1
      triad_sign_tac
  · apply ext_to_X T.swap.i₁ r (r - 1) (down_rel_pred r)
    · simp only [Ψ_f, neg_f_apply, comp_neg, neg_comp, transposeHom_f, Linear.units_smul_comp,
        Linear.comp_units_smul, assoc, star_sndX_ΨF_assoc]
      erw [eqToHom_fstX (j := T.i₀) (sub_sub_cancel (N + 1 + 1) r) _
        (down_rel_sub (N + 1) (N + 1 + 1 - r)) (down_rel_pred r)]
      rw [T.star_ΨF_comp_fstX_assoc]
      simp [J.star_add, J.star_comp]
      rw [relTop_eq_hTop, star_hTop X₀.δφ X₀.symm (N + 1 + 1 - r) (r - 1) (by omega)]
      simp only [Linear.units_smul_comp, Linear.comp_units_smul, smul_smul, assoc, XIsoOfEq,
        eqToIso.hom, eqToHom_trans, eqToHom_refl, comp_id]
      rw [← Units.neg_smul]
      conv_lhs => rw [← one_smul ℤˣ (J.star (T.i₀.f (N + 1 + 1 - r)) ≫ _)]
      congr 1
      triad_sign_tac
    · simp only [Ψ_f, neg_f_apply, comp_neg, neg_comp, transposeHom_f, Linear.units_smul_comp,
        Linear.comp_units_smul, assoc, star_sndX_ΨF_assoc]
      erw [eqToHom_sndX (j := T.i₀) (sub_sub_cancel (N + 1 + 1) r)]
      rw [T.star_ΨF_comp_sndX_assoc]
      simp [J.star_add, J.star_comp]
      exact (T.top_transpose r).symm

/-- The swap of a triad with Poincaré top has Poincaré top (`Ψ(T.swap) = -TΨ(T)`). -/
lemma swap_isPoincareTop {T : TriadOn X₀ X₁} (h : T.IsPoincareTop) : T.swap.IsPoincareTop := by
  rw [IsPoincareTop, Ψ_swap]
  exact (IsKarEquiv.transposeHom (coneMap_idem _ X₀.pD_idem T.pE_idem)
    (coneMap_idem _ X₁.pD_idem T.pE_idem) h).neg

/-- The swap of a Poincaré triad is a Poincaré triad. -/
theorem swap_isPoincare {T : TriadOn X₀ X₁} (h : T.IsPoincare) : T.swap.IsPoincare :=
  ⟨h.face₁, h.face₀, swap_isPoincareTop h.top⟩

end TriadOn

/-! ### Images under duality-preserving functors -/

/-- Transport of a Kar equivalence along an isomorphism of the target. -/
lemma IsKarEquiv.conjIsoRight {X Y Y' : ChainComplex V ℤ} {e : X ⟶ X} {e' : Y ⟶ Y} {f : X ⟶ Y}
    (h : IsKarEquiv e e' f) (β : Y ≅ Y') : IsKarEquiv e (β.inv ≫ e' ≫ β.hom) (f ≫ β.hom) := by
  obtain ⟨g, hg, ⟨H₁⟩, ⟨H₂⟩⟩ := h
  refine ⟨β.inv ≫ g, by simp [hg], ⟨homotopyCongr ((H₁.compLeft β.inv).compRight β.hom)
    (by simp) (by simp)⟩, ⟨homotopyCongr H₂ (by simp) rfl⟩⟩

section Map

variable [HasBinaryBiproducts V] {W : Type u'} [Category.{v'} W] [Preadditive W]
  [HasBinaryBiproducts W] {J' : StrictInvolution W} (Φ : InvFunctor J J') {P : SymPoincare J N}

namespace PairData

/-- The image `F(C ⊂ D, (δφ, φ))` of a pair datum under a duality-preserving functor. -/
@[simps, implicit_reducible]
def map (X : PairData P) : PairData (P.map Φ) where
  D := Φ.mapC X.D
  pD := Φ.mapH X.pD
  pD_idem := by rw [← Functor.map_comp, X.pD_idem]
  support r hr := by simp [X.support r hr]
  j := Φ.mapH X.j
  j_kar := by simp only [← Functor.map_comp, X.j_kar]
  δφ := Φ.mapRel X.δφ
  δφ_kar r r' := by
    simp only [InvFunctor.mapRel_hom, dualHom_f, InvFunctor.mapH,
      Functor.mapHomologicalComplex_map_f, ← Φ.map_star, ← Functor.map_comp]
    rw [← dualHom_f, X.δφ_kar]
  symm := by
    have e : (Φ.mapRel X.δφ).hom = fun r r' ↦ Φ.F.map (X.δφ.hom r r') :=
      funext₂ fun _ _ ↦ InvFunctor.mapRel_hom _ _ _ _
    have hs := X.symm
    rw [IsSymmHomotopy, transposeHomotopy_hom] at hs ⊢
    rw [e, Φ.transposeHomFamily_map, hs]

lemma map_isPoincare {X : PairData P} (h : X.IsPoincare) : (X.map Φ).IsPoincare :=
  ((X.toPairOn h).toPair.map Φ).poincare

end PairData

namespace TriadOn

variable {X₀ X₁ : PairData P} (T : TriadOn X₀ X₁)

omit [HasBinaryBiproducts V] [HasBinaryBiproducts W] in
lemma map_comm : (X₀.map Φ).j ≫ Φ.mapH T.i₀ = (X₁.map Φ).j ≫ Φ.mapH T.i₁ := by
  simp only [PairData.map_j, ← Functor.map_comp, T.comm]

omit [HasBinaryBiproducts V] [HasBinaryBiproducts W] in
lemma map_triadCycle :
    (Φ.mapDualIso (N + 1) T.E).inv ≫ Φ.mapH (triadCycle X₀ X₁ T.i₀ T.i₁ T.comm) =
      triadCycle (X₀.map Φ) (X₁.map Φ) (Φ.mapH T.i₀) (Φ.mapH T.i₁) (T.map_comm Φ) := by
  ext r
  simp [triadCycle_f, InvFunctor.relTop_mapRel, Φ.map_star]

/-- The image of a triad under a duality-preserving functor. -/
@[implicit_reducible]
def map : TriadOn (X₀.map Φ) (X₁.map Φ) where
  E := Φ.mapC T.E
  pE := Φ.mapH T.pE
  pE_idem := by rw [← Functor.map_comp, T.pE_idem]
  support r hr := by simp [T.support r hr]
  i₀ := Φ.mapH T.i₀
  i₀_kar := by simp only [PairData.map_pD, ← Functor.map_comp, T.i₀_kar]
  i₁ := Φ.mapH T.i₁
  i₁_kar := by simp only [PairData.map_pD, ← Functor.map_comp, T.i₁_kar]
  comm := T.map_comm Φ
  δφ := homotopyCongr ((Φ.F.mapHomotopy T.δφ).compLeft (Φ.mapDualIso (N + 1) T.E).inv)
    (T.map_triadCycle Φ) (by simp)
  δφ_kar r r' := by
    simp only [homotopyCongr_hom, Homotopy.compLeft_hom, Functor.mapHomotopy_hom,
      InvFunctor.mapDualIso_inv_f, id_comp, dualHom_f, InvFunctor.mapH,
      Functor.mapHomologicalComplex_map_f, ← Φ.map_star, ← Functor.map_comp]
    rw [← dualHom_f, T.δφ_kar]
  symm := by
    have e : ((Φ.F.mapHomotopy T.δφ).compLeft (Φ.mapDualIso (N + 1) T.E).inv).hom =
        fun r r' ↦ Φ.F.map (T.δφ.hom r r') := by
      funext r r'; simp
    have hs := T.symm
    rw [IsSymmHomotopy, transposeHomotopy_hom] at hs ⊢
    change transposeHomFamily J' (N + 1)
      ((Φ.F.mapHomotopy T.δφ).compLeft (Φ.mapDualIso (N + 1) T.E).inv).hom =
        ((Φ.F.mapHomotopy T.δφ).compLeft (Φ.mapDualIso (N + 1) T.E).inv).hom
    rw [e, Φ.transposeHomFamily_map, hs]

omit [HasBinaryBiproducts V] [HasBinaryBiproducts W] in
@[simp]
lemma map_i₀ : (T.map Φ).i₀ = Φ.mapH T.i₀ := rfl

omit [HasBinaryBiproducts V] [HasBinaryBiproducts W] in
@[simp]
lemma map_i₁ : (T.map Φ).i₁ = Φ.mapH T.i₁ := rfl

omit [HasBinaryBiproducts V] [HasBinaryBiproducts W] in
@[simp]
lemma map_pE : (T.map Φ).pE = Φ.mapH T.pE := rfl

omit [HasBinaryBiproducts V] [HasBinaryBiproducts W] in
lemma map_δφ_hom (r r' : ℤ) : (T.map Φ).δφ.hom r r' = Φ.F.map (T.δφ.hom r r') := by
  simp [map]

omit [HasBinaryBiproducts V] [HasBinaryBiproducts W] in
@[simp]
lemma map_top (r : ℤ) : (T.map Φ).top r = Φ.F.map (T.top r) := by
  simp [top, hTop, map_δφ_hom, XIsoOfEq, eqToHom_map]

/-- **Naturality of `Ψ`**: under the cone comparison isomorphisms, `Ψ(F T) = F Ψ(T)`. -/
lemma dualHom_coneComparison_comp_Ψ :
    dualHom J' (N + 1 + 1) (Φ.coneComparison T.i₀) ≫ (T.map Φ).Ψ ≫ Φ.coneComparison T.i₁ =
      Φ.mapDual T.Ψ := by
  ext r
  have h₁ := congrArg J'.star (Φ.inrX_coneComparison_f T.i₀ (N + 1 + 1 - r))
  have h₂ := congrArg J'.star (Φ.inlX_coneComparison_f T.i₀ _ _ (down_rel_sub (N + 1) r))
  simp only [J'.star_comp, ← Φ.map_star] at h₁ h₂
  simp [ΨF, reassoc_of% h₁, reassoc_of% h₂, Φ.map_star, InvFunctor.relTop_mapRel, eqToHom_map,
    XIsoOfEq]

/-- The image of a triad with Poincaré top has Poincaré top. -/
lemma map_isPoincareTop {T : TriadOn X₀ X₁} (h : T.IsPoincareTop) : (T.map Φ).IsPoincareTop := by
  have h₀ := (h.map Φ.F).conjIso (Φ.mapDualIso (N + 1 + 1) (cone T.i₀))
  rw [← Φ.dualHom_mapH, ← Φ.mapDual_eq, ← T.dualHom_coneComparison_comp_Ψ Φ] at h₀
  have h₁ := (h₀.conjIso (dualIso J' (N + 1 + 1) (asIso (Φ.coneComparison T.i₀)))).conjIsoRight
    (asIso (Φ.coneComparison T.i₁)).symm
  have e₀ := Φ.coneComparison_comp_map_coneMap T.i₀
    (comm_of_kar X₀.pD_idem T.pE_idem T.i₀_kar)
  have e₁ := Φ.coneComparison_comp_map_coneMap T.i₁
    (comm_of_kar X₁.pD_idem T.pE_idem T.i₁_kar)
  rw [← cancel_mono (inv (Φ.coneComparison T.i₀)), assoc, assoc, IsIso.hom_inv_id, comp_id] at e₀
  rw [← cancel_mono (inv (Φ.coneComparison T.i₁)), assoc, assoc, IsIso.hom_inv_id, comp_id] at e₁
  have hs : (dualIso J' (N + 1 + 1) (asIso (Φ.coneComparison T.i₀))).inv ≫
      dualHom J' (N + 1 + 1) (Φ.mapH T.coneIdem₀) ≫
        (dualIso J' (N + 1 + 1) (asIso (Φ.coneComparison T.i₀))).hom =
      dualHom J' (N + 1 + 1) (T.map Φ).coneIdem₀ := by
    simp only [dualIso_inv, dualIso_hom, asIso_hom, asIso_inv, ← dualHom_comp, assoc, e₀]
    rfl
  have ht : (asIso (Φ.coneComparison T.i₁)).symm.inv ≫ Φ.mapH T.coneIdem₁ ≫
      (asIso (Φ.coneComparison T.i₁)).symm.hom = (T.map Φ).coneIdem₁ := by
    simp only [Iso.symm_inv, Iso.symm_hom, asIso_hom, asIso_inv, e₁]
    rfl
  have hf : ((dualIso J' (N + 1 + 1) (asIso (Φ.coneComparison T.i₀))).inv ≫
      dualHom J' (N + 1 + 1) (Φ.coneComparison T.i₀) ≫ (T.map Φ).Ψ ≫ Φ.coneComparison T.i₁) ≫
        (asIso (Φ.coneComparison T.i₁)).symm.hom = (T.map Φ).Ψ := by
    simp only [dualIso_inv, asIso_inv, Iso.symm_hom, assoc, IsIso.hom_inv_id, comp_id]
    rw [← assoc, ← dualHom_comp, IsIso.hom_inv_id, dualHom_id, id_comp]
  rw [hs, ht, hf] at h₁
  exact h₁

/-- The image of a Poincaré triad is a Poincaré triad. -/
theorem map_isPoincare {T : TriadOn X₀ X₁} (h : T.IsPoincare) : (T.map Φ).IsPoincare :=
  ⟨PairData.map_isPoincare Φ h.face₀, PairData.map_isPoincare Φ h.face₁,
    map_isPoincareTop Φ h.top⟩

end TriadOn

end Map

/-! ### Cobordism of pairs relative to the boundary -/

/-- Poincaré pairs `Y₀`, `Y₁` on the same boundary `P` are **cobordant rel `P`**: they are the
faces of a Poincaré triad. -/
def PairOn.RelCobordant [HasBinaryBiproducts V] {P : SymPoincare J N} (Y₀ Y₁ : PairOn P) : Prop :=
  ∃ T : TriadOn (PairData.ofPairOn Y₀) (PairData.ofPairOn Y₁), T.IsPoincareTop

namespace PairOn

variable [HasBinaryBiproducts V] {P : SymPoincare J N}

/-- Cobordism rel boundary is reflexive (the cylinder). -/
lemma RelCobordant.refl (Y : PairOn P) : Y.RelCobordant Y :=
  ⟨TriadOn.cylinder _, TriadOn.cylinder_isPoincareTop _⟩

/-- Cobordism rel boundary is symmetric (exchange the faces). -/
lemma RelCobordant.symm {Y₀ Y₁ : PairOn P} (h : Y₀.RelCobordant Y₁) : Y₁.RelCobordant Y₀ := by
  obtain ⟨T, hT⟩ := h
  exact ⟨T.swap, TriadOn.swap_isPoincareTop hT⟩

/-- The faces of a Poincaré triad are cobordant rel boundary. -/
lemma _root_.HSFormal.LTheory.TriadOn.relCobordant {X₀ X₁ : PairData P} {T : TriadOn X₀ X₁}
    (h : T.IsPoincare) : (TriadOn.pair₀ h).RelCobordant (TriadOn.pair₁ h) :=
  ⟨T, h.top⟩

end PairOn

end

end HSFormal.LTheory

end

end _Consolidated_001

-- Source: HSFormal.LTheory.Model.UnionRelCone
section _Consolidated_002

@[expose] public section

/-!
# Cones of degreewise split surjections and pairs with vanishing relative structure

Support for the union relation (R) (`Model/UnionRel.lean`).

* `KarSplit.d_t`, `KarSplit.s_d_t_d`, …: the identities of a Kar degreewise split sequence
  `0 ⟶ K ⟶ M ⟶ Q ⟶ 0` (Kar versions of `DegreewiseSplit.d_t`, …).
* `KarSplit.isKarEquiv_coneDualFst` (**G1**): for such a sequence, the restriction
  `Cone(q)^{n+1-*} ⟶ K^{n-*}` to the kernel (`coneDualFst`) is a Kar equivalence
  (`Cone(q) ≃ ΣK`; the inverse is the dual of `(x, w) ↦ t x + t d s w`, the homotopy the dual of
  `(x, w) ↦ (s w, 0)`).
* `KarSplit.relDuality_eq` (**P2**): if a structure `φ : M^{n-*} ⟶ M` satisfies
  `q^* φ q = 0`, the relative duality map of the pair `(q : M ⟶ Q, (0, φ))` factors strictly as
  `-(coneDualFst ≫ λ)` with `λ = t^* φ q : K^{n-*} ⟶ Q` (a chain map), so the pair is Poincaré
  as soon as `λ` is a Kar equivalence (`KarSplit.isKarEquiv_relDuality`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex homotopyCofiber
  HSFormal.Compression

noncomputable section

universe v u

variable {V : Type u} [Category.{v} V] [Preadditive V]

namespace KarSplit

variable {K M Q : ChainComplex V ℤ} {eK : K ⟶ K} {eM : M ⟶ M} {eQ : Q ⟶ Q} {i : K ⟶ M}
  {q : M ⟶ Q} (S : KarSplit eK eM eQ i q)

section Identities

variable (heK : eK ≫ eK = eK) (heM : eM ≫ eM = eM) (heQ : eQ ≫ eQ = eQ)
  (hi : eK ≫ i ≫ eM = i) (hq : eM ≫ q ≫ eQ = q)

include heK in
@[reassoc]
lemma t_eK (n : ℤ) : S.t n ≫ eK.f n = S.t n := by
  rw [← S.t_kar n]; simp [idem_f heK]

include heM in
@[reassoc]
lemma eM_t (n : ℤ) : eM.f n ≫ S.t n = S.t n := by
  rw [← S.t_kar n]; simp [idem_f_assoc heM]

include heM in
@[reassoc]
lemma s_eM (n : ℤ) : S.s n ≫ eM.f n = S.s n := by
  rw [← S.s_kar n]; simp [idem_f heM]

include heQ in
@[reassoc]
lemma eQ_s (n : ℤ) : eQ.f n ≫ S.s n = S.s n := by
  rw [← S.s_kar n]; simp [idem_f_assoc heQ]

include heK heM heQ in
@[reassoc]
lemma s_t (n : ℤ) : S.s n ≫ S.t n = 0 := by
  have h : S.s n ≫ S.t n = S.s n ≫ (S.t n ≫ i.f n + q.f n ≫ S.s n) ≫ S.t n := by
    rw [S.total, S.s_eM_assoc heM]
  rw [add_comp, comp_add, assoc, assoc, S.it, S.t_eK heK, ← assoc (S.s n) (q.f n), S.sq,
    S.eQ_s_assoc heQ] at h
  simpa using h

include heK hi in
@[reassoc]
lemma i_t (n : ℤ) : eK.f n ≫ i.f n = i.f n := kar_left_f heK hi n

include heM hi in
@[reassoc]
lemma i_eM (n : ℤ) : i.f n ≫ eM.f n = i.f n := kar_right_f heM hi n

include heQ hq in
@[reassoc]
lemma q_eQ (n : ℤ) : q.f n ≫ eQ.f n = q.f n := kar_right_f heQ hq n

include heM hq in
@[reassoc]
lemma eM_q (n : ℤ) : eM.f n ≫ q.f n = q.f n := kar_left_f heM hq n

include S heK heM heQ hi hq in
@[reassoc]
lemma i_q (n : ℤ) : i.f n ≫ q.f n = 0 := by
  have h : i.f n ≫ q.f n = i.f n ≫ (S.t n ≫ i.f n + q.f n ≫ S.s n) ≫ q.f n := by
    rw [S.total, i_eM_assoc heM hi]
  rw [add_comp, comp_add, assoc, assoc, ← assoc (i.f n) (S.t n), S.it, i_t_assoc heK hi,
    S.sq, q_eQ heQ hq] at h
  simpa using h

include heK heM in
/-- `d t = t d + q s d t`. -/
lemma d_t (a b : ℤ) : M.d a b ≫ S.t b = S.t a ≫ K.d a b + q.f a ≫ S.s a ≫ M.d a b ≫ S.t b := by
  have h : M.d a b ≫ S.t b = eM.f a ≫ M.d a b ≫ S.t b := by
    rw [Hom.comm_assoc, S.eM_t heM]
  have h₂ : S.t a ≫ i.f a ≫ M.d a b ≫ S.t b = S.t a ≫ K.d a b := by
    rw [Hom.comm_assoc, S.it, ← Hom.comm, S.t_eK_assoc heK]
  conv_lhs => rw [h, ← S.total a, add_comp, assoc, assoc, h₂]

include heK heM in
/-- `t d = d t - q s d t`. -/
lemma t_d (a b : ℤ) : S.t a ≫ K.d a b = M.d a b ≫ S.t b - q.f a ≫ S.s a ≫ M.d a b ≫ S.t b :=
  eq_sub_of_add_eq (S.d_t heK heM a b).symm

include heK heM heQ in
/-- `θ = s d t` anticommutes with the differentials. -/
@[reassoc]
lemma s_d_t_d (a b c : ℤ) :
    S.s a ≫ M.d a b ≫ S.t b ≫ K.d b c = -(Q.d a b ≫ S.s b ≫ M.d b c ≫ S.t c) := by
  rw [S.t_d heK heM b c, comp_sub, comp_sub, M.d_comp_d_assoc, ← q.comm_assoc, ← assoc (S.s a) (q.f a), S.sq,
    Hom.comm_assoc, S.eQ_s_assoc heQ]
  simp

include heM heQ in
/-- `s d = d s + s d t i`. -/
@[reassoc]
lemma d_s (a b : ℤ) :
    S.s a ≫ M.d a b = Q.d a b ≫ S.s b + S.s a ≫ M.d a b ≫ S.t b ≫ i.f b := by
  have h : S.s a ≫ M.d a b = S.s a ≫ M.d a b ≫ eM.f b := by
    rw [← Hom.comm, S.s_eM_assoc heM]
  rw [h, ← S.total b, comp_add, comp_add, ← q.comm_assoc, ← assoc (S.s a) (q.f a), S.sq,
    Hom.comm_assoc, S.eQ_s heQ, add_comm]

end Identities

/-! ### The cone of `q` and the suspension of the kernel -/

section Cone

variable [HasBinaryBiproducts V] (heK : eK ≫ eK = eK) (heM : eM ≫ eM = eM)
  (heQ : eQ ≫ eQ = eQ) (hi : eK ≫ i ≫ eM = i) (hq : eM ≫ q ≫ eQ = q)

/-- The component `(x, w) ↦ t x + t d s w` of the retraction `Cone(q)_a ⟶ K_b` (`a = b + 1`). -/
def ρ (a b : ℤ) (h : (ComplexShape.down ℤ).Rel a b) : (cone q).X a ⟶ K.X b :=
  fstX q a b h ≫ S.t b + sndX q a ≫ S.s a ≫ M.d a b ≫ S.t b

lemma ρ_eq (a b b' : ℤ) (h : (ComplexShape.down ℤ).Rel a b)
    (h' : (ComplexShape.down ℤ).Rel a b') :
    S.ρ a b' h' = S.ρ a b h ≫ (K.XIsoOfEq (by simp at h h'; omega : b = b')).hom := by
  obtain rfl : b' = b := by simp at h h'; omega
  simp

@[reassoc (attr := simp)]
lemma inlX_ρ (a b : ℤ) (h : (ComplexShape.down ℤ).Rel a b) :
    inlX q b a h ≫ S.ρ a b h = S.t b := by
  simp [ρ]

@[reassoc (attr := simp)]
lemma inrX_ρ (a b : ℤ) (h : (ComplexShape.down ℤ).Rel a b) :
    inrX q a ≫ S.ρ a b h = S.s a ≫ M.d a b ≫ S.t b := by
  simp [ρ]

include heK heM heQ in
/-- `ρ` anticommutes with the differentials (it is a chain map `Cone(q) ⟶ ΣK`). -/
lemma d_ρ (a b c : ℤ) (hab : (ComplexShape.down ℤ).Rel a b)
    (hbc : (ComplexShape.down ℤ).Rel b c) :
    (cone q).d a b ≫ S.ρ b c hbc = -(S.ρ a b hab ≫ K.d b c) := by
  apply ext_from_X q b a hab
  · rw [homotopyCofiber_d, inlX_d_assoc q a b c hab hbc]
    simp only [add_comp, assoc, inlX_ρ, inrX_ρ, neg_comp, inlX_ρ_assoc, comp_neg]
    rw [S.t_d heK heM b c]
    abel
  · rw [homotopyCofiber_d, inrX_d_assoc]
    simp only [inrX_ρ, inrX_ρ_assoc, comp_neg]
    rw [S.s_d_t_d heK heM heQ]
    simp

include heM heQ in
lemma coneMap_ρ (hc : eM ≫ q = q ≫ eQ) (a b : ℤ) (h : (ComplexShape.down ℤ).Rel a b) :
    (coneMap eM eQ hc).f a ≫ S.ρ a b h = S.ρ a b h := by
  simp [ρ, coneMap_f_fstX_assoc, coneMap_f_sndX_assoc, S.eM_t heM, S.eQ_s_assoc heQ]

include heK in
lemma ρ_eK (a b : ℤ) (h : (ComplexShape.down ℤ).Rel a b) :
    S.ρ a b h ≫ eK.f b = S.ρ a b h := by
  simp [ρ, add_comp, S.t_eK heK]

/-- The null-homotopy `(x, w) ↦ (s w, 0)`. -/
def hcone (a b : ℤ) (h : (ComplexShape.down ℤ).Rel b a) : (cone q).X a ⟶ (cone q).X b :=
  sndX q a ≫ S.s a ≫ inlX q a b h

/-- `Π = p_{Cone} - (dh + hd)`, the composite `Cone(q) ⟶ ΣK ⟶ Cone(q)`. -/
def conePi (hc : eM ≫ q = q ≫ eQ) : cone q ⟶ cone q :=
  coneMap eM eQ hc - Homotopy.nullHomotopicMap' S.hcone

include heM heQ in
lemma conePi_f (hc : eM ≫ q = q ≫ eQ) (m m' : ℤ) (h : (ComplexShape.down ℤ).Rel m m') :
    (S.conePi hc).f m = S.ρ m m' h ≫ i.f m' ≫ inlX q m' m h := by
  obtain rfl : m' = m - 1 := by simp at h; omega
  rw [conePi, sub_f_apply, Homotopy.nullHomotopicMap'_f (down_rel_succ m) (down_rel_pred m)]
  apply ext_from_X q (m - 1) m h
  · simp only [hcone, comp_sub, comp_add, inlX_coneMap_f, homotopyCofiber_d,
      inlX_d_assoc q m (m - 1) (m - 1 - 1) h (down_rel_pred (m - 1)), add_comp, neg_comp, assoc,
      inlX_sndX_assoc, zero_comp, inrX_sndX_assoc, comp_zero, neg_zero, zero_add, add_zero,
      inlX_ρ_assoc]
    rw [← S.total (m - 1), add_comp, assoc, assoc]
    exact add_sub_cancel_right _ _
  · simp only [hcone, comp_sub, comp_add, inrX_coneMap_f, homotopyCofiber_d, inrX_d_assoc,
      inrX_sndX_assoc, assoc, inlX_d q (m + 1) m (m - 1) (down_rel_succ m) h, comp_neg,
      inrX_ρ_assoc]
    rw [S.d_s_assoc heM heQ m (m - 1) (inlX q (m - 1) m h), ← assoc (S.s m) (q.f m), S.sq]
    simp only [add_comp, assoc, neg_add]
    rw [sub_eq_iff_eq_add]
    abel

/-- `p_{Cone(q)} ≃ Π` by the null-homotopy `(x, w) ↦ (s w, 0)`. -/
def conePiHomotopy (hc : eM ≫ q = q ≫ eQ) : Homotopy (coneMap eM eQ hc) (S.conePi hc) :=
  homotopyCongr ((Homotopy.nullHomotopy' S.hcone).add (Homotopy.refl (S.conePi hc)))
    (by rw [conePi]; abel) (zero_add _)

end Cone

/-! ### G1: `Cone(q)^{n+1-*} ≃ K^{n-*}` -/

section Dual

variable [HasBinaryBiproducts V] {J : StrictInvolution V} {n : ℤ} (heK : eK ≫ eK = eK)
  (heM : eM ≫ eM = eM) (heQ : eQ ≫ eQ = eQ)

include heK heM heQ in
/-- The dual `(-1)^r ρ^*` of the retraction `Cone(q) ⟶ ΣK`: a chain map
`K^{n-*} ⟶ Cone(q)^{n+1-*}`. -/
def coneDualInv : dualComplex J n K ⟶ dualComplex J (n + 1) (cone q) where
  f r := r.negOnePow • J.star (S.ρ (n + 1 - r) (n - r) (down_rel_sub n r))
  comm' r r' h := by
    obtain rfl : r = r' + 1 := by simp at h; omega
    have hab : (ComplexShape.down ℤ).Rel (n + 1 - r') (n + 1 - (r' + 1)) := by simp; omega
    simp only [Linear.units_smul_comp, Linear.comp_units_smul, smul_smul,
      ← J.star_comp]
    rw [S.d_ρ heK heM heQ _ _ _ hab (down_rel_sub n (r' + 1)),
      S.ρ_eq _ _ _ hab (down_rel_sub n r'), assoc, XIsoOfEq_hom_comp_d, J.star_neg, smul_neg,
      Int.units_mul_self, Int.negOnePow_succ, mul_neg, Int.units_mul_self, Units.neg_smul]

@[simp]
lemma coneDualInv_f (r : ℤ) : (S.coneDualInv heK heM heQ (J := J) (n := n)).f r =
    r.negOnePow • J.star (S.ρ (n + 1 - r) (n - r) (down_rel_sub n r)) := rfl

variable (hi : eK ≫ i ≫ eM = i) (hq : eM ≫ q ≫ eQ = q)

lemma coneDualInv_comp_coneDualFst (hiq : i ≫ q = 0) :
    S.coneDualInv heK heM heQ ≫ coneDualFst (J := J) (N := n) q i hiq = dualHom J n eK := by
  ext r
  simp only [comp_f, coneDualInv_f, coneDualFst_f, Linear.units_smul_comp, Linear.comp_units_smul,
    smul_smul, Int.units_mul_self, one_smul, ← J.star_comp, assoc, inlX_ρ, S.it, dualHom_f]

lemma coneDualFst_comp_coneDualInv (hc : eM ≫ q = q ≫ eQ) (hiq : i ≫ q = 0) :
    coneDualFst (J := J) (N := n) q i hiq ≫ S.coneDualInv heK heM heQ =
      dualHom J (n + 1) (S.conePi hc) := by
  ext r
  simp only [comp_f, coneDualInv_f, coneDualFst_f, Linear.units_smul_comp, Linear.comp_units_smul,
    smul_smul, Int.units_mul_self, one_smul, ← J.star_comp, dualHom_f,
    S.conePi_f heM heQ hc (n + 1 - r) (n - r) (down_rel_sub n r)]

include S heK heM heQ in
/-- **G1**: for a Kar degreewise split sequence `0 ⟶ K ⟶ M ⟶ Q ⟶ 0`, the restriction
`Cone(q)^{n+1-*} ⟶ K^{n-*}` to the kernel is a Kar equivalence (`Cone(q) ≃ ΣK`). -/
theorem isKarEquiv_coneDualFst (hc : eM ≫ q = q ≫ eQ) (hiq : i ≫ q = 0) :
    IsKarEquiv (dualHom J (n + 1) (coneMap eM eQ hc)) (dualHom J n eK)
      (coneDualFst (J := J) (N := n) q i hiq) := by
  refine ⟨S.coneDualInv heK heM heQ, ?_,
    ⟨Homotopy.ofEq (S.coneDualInv_comp_coneDualFst heK heM heQ hiq)⟩, ⟨?_⟩⟩
  · ext r
    simp only [comp_f, coneDualInv_f, dualHom_f, Linear.units_smul_comp, Linear.comp_units_smul,
      ← J.star_comp, S.ρ_eK heK, S.coneMap_ρ heM heQ hc]
  · rw [S.coneDualFst_comp_coneDualInv heK heM heQ hc hiq]
    exact (dualHomotopy J (n + 1) (S.conePiHomotopy hc)).symm

/-! ### P2: pairs with vanishing relative structure -/

variable (φ : dualComplex J n M ⟶ M) (hφ0 : dualHom J n q ≫ φ ≫ q = 0)

include hφ0 in
omit [HasBinaryBiproducts V] in
lemma star_q_φ_q (r : ℤ) : J.star (q.f (n - r)) ≫ φ.f r ≫ q.f r = 0 := by
  have := congrArg (fun f ↦ f.f r) hφ0
  simpa only [comp_f, dualHom_f, zero_f] using this

include heK heM hφ0 in
/-- `λ = t^* φ q : K^{n-*} ⟶ Q`, a chain map since `q^* φ q = 0`. -/
def lam : dualComplex J n K ⟶ Q where
  f r := J.star (S.t (n - r)) ≫ φ.f r ≫ q.f r
  comm' r r' h := by
    obtain rfl : r = r' + 1 := by simp at h; omega
    have e : J.star (S.t (n - (r' + 1))) ≫ J.star (M.d (n - r') (n - (r' + 1))) =
        J.star (K.d (n - r') (n - (r' + 1))) ≫ J.star (S.t (n - r')) +
          (J.star (S.t (n - (r' + 1))) ≫ J.star (M.d (n - r') (n - (r' + 1))) ≫
            J.star (S.s (n - r'))) ≫ J.star (q.f (n - r')) := by
      conv_lhs => rw [← J.star_comp, S.d_t heK heM, J.star_add]
      simp only [J.star_comp, assoc]
    simp only [assoc]
    rw [Hom.comm, Hom.comm_assoc φ]
    rw [Linear.units_smul_comp, Linear.units_smul_comp, Linear.comp_units_smul, reassoc_of% e]
    simp only [add_comp, assoc, star_q_φ_q (q := q) φ hφ0, comp_zero, add_zero]

omit [HasBinaryBiproducts V] in
@[simp]
lemma lam_f (r : ℤ) :
    (S.lam heK heM φ hφ0).f r = J.star (S.t (n - r)) ≫ φ.f r ≫ q.f r := rfl

include heQ hq in
omit [HasBinaryBiproducts V] in
lemma lam_kar : dualHom J n eK ≫ S.lam heK heM φ hφ0 ≫ eQ = S.lam heK heM φ hφ0 := by
  ext r
  simp only [comp_f, dualHom_f, lam_f, assoc, q_eQ heQ hq]
  rw [← assoc, ← J.star_comp, S.t_eK heK]


/-- **P2**: the relative duality map of `(q : M ⟶ Q, (0, φ))` is `-(coneDualFst ≫ λ)`. -/
lemma relDuality_eq (hφ : dualHom J n eM ≫ φ = φ) (hiq : i ≫ q = 0)
    (H : Homotopy (dualHom J n q ≫ φ ≫ q) 0) (hH : ∀ a b, H.hom a b = 0) :
    relDuality H = -(coneDualFst (J := J) (N := n) q i hiq ≫ S.lam heK heM φ hφ0) := by
  have hφr (r : ℤ) {Z : V} (x : M.X r ⟶ Z) : J.star (eM.f (n - r)) ≫ φ.f r ≫ x = φ.f r ≫ x := by
    rw [← dualHom_f, ← comp_f_assoc, hφ]
  have e (r : ℤ) : J.star (i.f (n - r)) ≫ J.star (S.t (n - r)) ≫ φ.f r ≫ q.f r =
      φ.f r ≫ q.f r := by
    rw [← assoc, ← J.star_comp, eq_sub_of_add_eq (S.total (n - r)), J.star_sub, sub_comp,
      J.star_comp, assoc, star_q_φ_q (q := q) φ hφ0, comp_zero, sub_zero, hφr]
  ext r
  simp only [relDuality_f, relTop, hH, comp_zero, zero_add, neg_f_apply, comp_f,
    coneDualFst_f, lam_f, Linear.units_smul_comp, assoc, e, Int.negOnePow_succ, Units.neg_smul]

include S heK heM heQ hi hq in
omit [HasBinaryBiproducts V] in
lemma i_comp_q_cone : i ≫ q = 0 := by
  ext n
  exact S.i_q heK heM heQ hi hq n

include heQ hi hq in
/-- **A pair `(q : M ⟶ Q, (0, φ))` over a Kar degreewise split surjection is Poincaré** as soon
as `λ = t^* φ q : K^{n-*} ⟶ Q` is a Kar equivalence (P2 and G1). -/
theorem isKarEquiv_relDuality (hc : eM ≫ q = q ≫ eQ) (hφ : dualHom J n eM ≫ φ = φ)
    (H : Homotopy (dualHom J n q ≫ φ ≫ q) 0) (hH : ∀ a b, H.hom a b = 0)
    (hlam : IsKarEquiv (dualHom J n eK) eQ (S.lam heK heM φ hφ0)) :
    IsKarEquiv (dualHom J (n + 1) (coneMap eM eQ hc)) eQ (relDuality H) := by
  have hiq := i_comp_q_cone S heK heM heQ hi hq
  rw [S.relDuality_eq heK heM φ hφ0 hφ hiq H hH]
  exact ((S.isKarEquiv_coneDualFst heK heM heQ hc hiq).comp hlam
    (dualHom_idem (coneMap_idem hc heM heQ)) (dualHom_idem heK) heQ).neg

end Dual

end KarSplit

end

end HSFormal.LTheory

end

end _Consolidated_002

-- Source: HSFormal.LTheory.Model.UnionRelDouble
section _Consolidated_003

@[expose] public section

/-!
# The double of a Poincaré pair is null-cobordant

For a Poincaré pair `X` with boundary `R`, the **double** `X ∪_R -X` (`PairOn.union X X.neg`)
bounds the `(N+2)`-dimensional pair `X × I`: the boundary map is the fold
`j_D : D_X ∪_C D_X ⟶ D_X`, `(x, y, z) ↦ y - z` (`Double.jD`), which kills the union structure
strictly (`j_D δφ_∪ j_D^* = 0`, so the relative structure is `0`), and is split by the chain maps
`k = (x, y) ↦ (x, y, y) : Cone(j_X) ⟶ D_X ∪ D_X`, `t = (x, y, z) ↦ (x, z)` and `y ↦ (0, y, 0)`.
By `KarSplit.isKarEquiv_relDuality` (P2, G1) its relative duality map is Poincaré because
`λ = t^* φ_∪ j_D` is exactly the relative duality map `Ψ_X` of `X` (`Double.lam_eq`).

* `Union.*`: unfolding lemmas for `PairOn.union` (the union structure is the symmetrization of
  `Glue.Hns`).
* `PairOn.doublePair`, `PairOn.nullCobordant_union_neg` (**the double bounds**),
  `Lconc.cls_union_neg_self`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex homotopyCofiber
  HSFormal.Compression

noncomputable section

attribute [local implicit_reducible] PairOn.toPair SymPair.neg SymPair.toPairOn PairOn.union PairOn.glue
  SymPair.closedOfIsZero

universe v u

variable {V : Type u} [Category.{v} V] [Preadditive V] {J : StrictInvolution V} {N : ℤ}

variable [HasBinaryBiproducts V] [HasFiniteBiproducts V]

namespace Union

/-- The splitting `B ≅ 0 ⊕ B` used by `PairOn.union`. -/
abbrev σ (B : SymPoincare J N) : BdSplit B zeroP B := BdSplit.ofRight B zeroP rfl

variable {B : SymPoincare J N} (X : PairOn B) (Y : PairOn B.neg)

lemma β_eq : Glue.β (σ B) X = B.p ≫ X.j := rfl

@[reassoc]
lemma β_f (r : ℤ) : (Glue.β (σ B) X).f r = X.j.f r := by
  rw [β_eq, comp_f, PairOn.p_j_f]

@[reassoc (attr := simp)]
lemma K'_hom_eq (a b : ℤ) (h : (ComplexShape.down ℤ).Rel b a) :
    (Glue.K' (σ B) X Y).hom a b = inlX (Glue.u (σ B) X Y) a b h := by
  rw [Glue.K'_hom, inrCompHomotopy_hom _ _ _ _ h]

lemma K'_hom_eq_zero (a b : ℤ) (h : ¬ (ComplexShape.down ℤ).Rel b a) :
    (Glue.K' (σ B) X Y).hom a b = 0 := by
  rw [Glue.K'_hom, inrCompHomotopy_hom_eq_zero _ _ _ _ h]

lemma HW_hom (a b : ℤ) : (Glue.HW (σ B) X Y).hom a b =
    (dualHom J N (Glue.ιW (σ B) X Y)).f a ≫ X.δφ.hom a b ≫ (Glue.ιW (σ B) X Y).f b := by
  simp [Glue.HW]

lemma HY_hom (a b : ℤ) : (Glue.HY (σ B) X Y).hom a b =
    (dualHom J N (Glue.ιY (σ B) X Y)).f a ≫ Y.δφ.hom a b ≫ (Glue.ιY (σ B) X Y).f b := by
  simp [Glue.HY]

lemma G_hom (a b : ℤ) : (Glue.G (σ B) X Y).hom a b =
    (dualHomotopy J N (Glue.K' (σ B) X Y)).hom a b ≫ (-B.φ).f b ≫ (Glue.β' (σ B) X Y).f b +
      (dualHom J N (-Glue.c' (σ B) X Y)).f a ≫ (-B.φ).f a ≫ (Glue.K' (σ B) X Y).hom a b := by
  rw [Glue.G, conjHomotopy_refl_hom]

lemma TG_hom (a b : ℤ) : (transposeHomotopy J N (Glue.G (σ B) X Y)).hom a b =
    (dualHom J N (Glue.β' (σ B) X Y)).f a ≫ (-B.φ).f a ≫ (Glue.K' (σ B) X Y).hom a b +
      (dualHomotopy J N (Glue.K' (σ B) X Y)).hom a b ≫ (-B.φ).f b ≫
        (-Glue.c' (σ B) X Y).f b := by
  rw [Glue.G, transposeHomotopy_conjHomotopy_hom _ _ B.symm.neg]

variable [Linear ℚ V]

lemma union_C : (X.union Y).C = Glue.U (σ B) X Y := rfl

lemma union_p : (X.union Y).p = Glue.pU (σ B) X Y := rfl

lemma union_φ_f (r : ℤ) : (X.union Y).φ.f r = relTop (Glue.δφZ (σ B) X Y) r := rfl

lemma δφZ_hom (a b : ℤ) : (Glue.δφZ (σ B) X Y).hom a b = (1 / 2 : ℚ) •
    ((Glue.Hns (σ B) X Y).hom a b + (transposeHomotopy J N (Glue.Hns (σ B) X Y)).hom a b) := by
  rw [Glue.δφZ, symmHomotopy_hom, ← transposeHomotopy_hom]
  rfl

/-- A sandwich of the union structure equals a common value of the sandwiches of `Hns` and
`T Hns`. -/
lemma sandwich_δφZ {Z₀ Z₁ : V} (a b : ℤ) (P : Z₀ ⟶ (dualComplex J N (Glue.U (σ B) X Y)).X a)
    (Q : (Glue.U (σ B) X Y).X b ⟶ Z₁) (T : Z₀ ⟶ Z₁)
    (h₁ : P ≫ (Glue.Hns (σ B) X Y).hom a b ≫ Q = T)
    (h₂ : P ≫ (transposeHomotopy J N (Glue.Hns (σ B) X Y)).hom a b ≫ Q = T) :
    P ≫ (Glue.δφZ (σ B) X Y).hom a b ≫ Q = T := by
  rw [δφZ_hom, Linear.smul_comp, Linear.comp_smul, add_comp, comp_add, h₁, h₂, ← two_smul ℚ T,
    smul_smul]
  norm_num

end Union

/-! ### The fold map of the double -/

namespace Double

variable {R : SymPoincare J N} (X : PairOn R)

/-- `-X`, a pair on `-R`. -/
abbrev Xn : PairOn R.neg := X.toPair.neg.toPairOn

omit [HasFiniteBiproducts V] in
@[simp] lemma Xn_pD : (Xn X).pD = X.pD := rfl
omit [HasFiniteBiproducts V] in
@[simp] lemma Xn_j : (Xn X).j = X.j := rfl
omit [HasFiniteBiproducts V] in
lemma Xn_δφ_hom (a b : ℤ) : (Xn X).δφ.hom a b = -X.δφ.hom a b := by
  simp [Xn, PairOn.toPair, SymPair.toPairOn]

/-- The interior `D_X ⊕ D_X` of the double. -/
abbrev bS := Glue.bS X (Xn X)

/-- The gluing map `u = (j, j) : C_R ⟶ D_X ⊕ D_X`. -/
abbrev u := Glue.u (Union.σ R) X (Xn X)

/-- The fold `(y, z) ↦ p y - p z`. -/
def fold : Glue.S X (Xn X) ⟶ X.D := sumFst (bS X) ≫ X.pD - sumSnd (bS X) ≫ X.pD

omit [HasFiniteBiproducts V] in
@[reassoc (attr := simp)]
lemma inl_fold : sumInl (bS X) ≫ fold X = X.pD := by simp [fold]

omit [HasFiniteBiproducts V] in
@[reassoc (attr := simp)]
lemma inr_fold : sumInr (bS X) ≫ fold X = -X.pD := by simp [fold]

omit [HasFiniteBiproducts V] in
@[reassoc (attr := simp)]
lemma inl_fold_f (r : ℤ) : (sumInl (bS X)).f r ≫ (fold X).f r = X.pD.f r := by
  rw [← comp_f, inl_fold]

omit [HasFiniteBiproducts V] in
@[reassoc (attr := simp)]
lemma inr_fold_f (r : ℤ) : (sumInr (bS X)).f r ≫ (fold X).f r = -X.pD.f r := by
  rw [← comp_f, inr_fold, neg_f_apply]

lemma u_fold : u X ≫ fold X = 0 := by
  simp only [u, Glue.u, add_comp, assoc, inl_fold, inr_fold, comp_neg, Union.β_eq,
    PairOn.j_comp_pD, Glue.jY, PairOn.p_comp_j, Xn_j]
  simp

/-- The fold `j_D : D_X ∪_C D_X ⟶ D_X`, `(x, y, z) ↦ p y - p z`. -/
def jD : Glue.U (Union.σ R) X (Xn X) ⟶ X.D := desc (u X) (fold X) (Homotopy.ofEq (u_fold X))

@[reassoc (attr := simp)]
lemma inlX_jD (i j : ℤ) (h : (ComplexShape.down ℤ).Rel j i) :
    inlX (u X) i j h ≫ (jD X).f j = 0 := by
  rw [jD, inlX_desc_f _ _ _ _ _ h]
  rfl

@[reassoc (attr := simp)]
lemma inrX_jD (i : ℤ) : inrX (u X) i ≫ (jD X).f i = (fold X).f i := by
  rw [jD, inrX_desc_f]

@[reassoc (attr := simp)]
lemma ιW_jD : Glue.ιW (Union.σ R) X (Xn X) ≫ jD X = X.pD := by
  rw [Glue.ιW, assoc, jD, inr_desc, inl_fold]

@[reassoc (attr := simp)]
lemma ιY_jD : Glue.ιY (Union.σ R) X (Xn X) ≫ jD X = -X.pD := by
  rw [Glue.ιY, assoc, jD, inr_desc, inr_fold]

@[reassoc (attr := simp)]
lemma ιW_f_jD_f (r : ℤ) : (Glue.ιW (Union.σ R) X (Xn X)).f r ≫ (jD X).f r = X.pD.f r := by
  rw [← comp_f, ιW_jD]

@[reassoc (attr := simp)]
lemma ιY_f_jD_f (r : ℤ) : (Glue.ιY (Union.σ R) X (Xn X)).f r ≫ (jD X).f r = -X.pD.f r := by
  rw [← comp_f, ιY_jD, neg_f_apply]

@[reassoc (attr := simp)]
lemma K'_hom_jD (a b : ℤ) : (Glue.K' (Union.σ R) X (Xn X)).hom a b ≫ (jD X).f b = 0 := by
  by_cases h : (ComplexShape.down ℤ).Rel b a
  · rw [Union.K'_hom_eq _ _ _ _ h, inlX_jD]
  · rw [Union.K'_hom_eq_zero _ _ _ _ h, zero_comp]

lemma jD_kar : Glue.pU (Union.σ R) X (Xn X) ≫ jD X ≫ X.pD = jD X := by
  ext r
  apply ext_from_X (u X) (r - 1) r (down_rel_pred r)
  · simp
  · simp only [comp_f, inrX_coneMap_f_assoc, inrX_jD_assoc, inrX_jD]
    apply biprod.hom_ext' <;> simp [Glue.pS, fold, comp_f]

/-! ### The splitting `0 ⟶ Cone(j_X) ⟶ D_X ∪ D_X ⟶ D_X ⟶ 0` -/

/-- The second inclusion, typed on `D_X`. -/
def inr' : X.D ⟶ Glue.S X (Xn X) := sumInr (bS X)

/-- The diagonal `y ↦ (y, y)`. -/
def diag : X.D ⟶ Glue.S X (Xn X) := sumInl (bS X) + inr' X

omit [HasFiniteBiproducts V] in
@[reassoc (attr := simp)]
lemma diag_fst : diag X ≫ sumFst (bS X) = 𝟙 _ := by simp [diag, inr']

omit [HasFiniteBiproducts V] in
@[reassoc (attr := simp)]
lemma diag_snd : diag X ≫ sumSnd (bS X) = 𝟙 _ := by simp [diag, inr']

lemma kD_comm : R.p ≫ u X = X.j ≫ X.pD ≫ diag X := by
  simp [u, Glue.u, Union.β_eq, Glue.jY, comp_add, diag, inr']

/-- `k : Cone(j_X) ⟶ D_X ∪ D_X`, `(x, y) ↦ (x, y, y)`. -/
def kD : cone X.j ⟶ Glue.U (Union.σ R) X (Xn X) :=
  coneMap R.p (X.pD ≫ diag X) (kD_comm X)

lemma tD_comm : R.p ≫ X.j = u X ≫ sumSnd (bS X) ≫ X.pD := by
  simp [u, Glue.u, Glue.jY, add_comp]

/-- `t : D_X ∪ D_X ⟶ Cone(j_X)`, `(x, y, z) ↦ (x, z)`. -/
def tD : Glue.U (Union.σ R) X (Xn X) ⟶ cone X.j :=
  coneMap R.p (sumSnd (bS X) ≫ X.pD) (tD_comm X)

/-- `s : D_X ⟶ D_X ∪ D_X`, `y ↦ (0, y, 0)`. -/
def sD : X.D ⟶ Glue.U (Union.σ R) X (Xn X) := X.pD ≫ Glue.ιW (Union.σ R) X (Xn X)

/-- The Kar degreewise (in fact chain-level) split sequence
`0 ⟶ Cone(j_X) ⟶ D_X ∪ D_X ⟶ D_X ⟶ 0`. -/
def split : KarSplit X.coneIdem (Glue.pU (Union.σ R) X (Xn X)) X.pD (kD X) (jD X) :=
  KarSplit.ofHom (tD X) (sD X)
    (by
      simp only [tD, coneMap_comp]
      exact coneMap_ext' _ _ (by simp) (by ext r : 1; simp [Glue.pS]))
    (by simp [sD, Glue.ιW_pU])
    (by
      simp only [kD, tD, coneMap_comp]
      exact coneMap_ext' _ _ (by simp) (by simp))
    (by simp [sD])
    (by
      ext r
      apply ext_from_X (u X) (r - 1) r (down_rel_pred r)
      · simp [kD, tD, sD]
      · simp only [kD, tD, sD, comp_f, add_f_apply, comp_add, inrX_coneMap_f_assoc,
          inrX_jD_assoc, inrX_coneMap_f]
        apply biprod.hom_ext' <;> simp [Glue.pS, fold, Glue.ιW, diag, inr', comp_add, add_comp,
          sub_comp])

/-! ### The fold kills the union structure; `λ = Ψ_X` -/

@[reassoc (attr := simp)]
lemma star_jD_star_ιW (m : ℤ) : J.star ((jD X).f m) ≫ J.star ((Glue.ιW (Union.σ R) X (Xn X)).f m) =
    J.star (X.pD.f m) := by
  rw [← J.star_comp, ιW_f_jD_f]

@[reassoc (attr := simp)]
lemma star_jD_star_ιY (m : ℤ) : J.star ((jD X).f m) ≫ J.star ((Glue.ιY (Union.σ R) X (Xn X)).f m) =
    -J.star (X.pD.f m) := by
  rw [← J.star_comp, ιY_f_jD_f, J.star_neg]

@[reassoc (attr := simp)]
lemma star_jD_star_K' (a b : ℤ) :
    J.star ((jD X).f a) ≫ J.star ((Glue.K' (Union.σ R) X (Xn X)).hom b a) = 0 := by
  rw [← J.star_comp, K'_hom_jD, J.star_zero]

omit [HasFiniteBiproducts V] in
@[reassoc (attr := simp)]
lemma star_pD_δφ_pD (a b : ℤ) : J.star (X.pD.f (N - a)) ≫ X.δφ.hom a b ≫ X.pD.f b = X.δφ.hom a b := by
  rw [← dualHom_f, X.δφ_kar]

omit [HasFiniteBiproducts V] in
@[reassoc (attr := simp)]
lemma star_pD_δφ (a b : ℤ) : J.star (X.pD.f (N - a)) ≫ X.δφ.hom a b = X.δφ.hom a b := by
  rw [← X.δφ_kar, ← assoc, ← assoc, ← dualHom_f, ← comp_f, ← dualHom_comp, X.pD_idem,
    assoc, X.δφ_kar]

omit [HasFiniteBiproducts V] in
@[reassoc (attr := simp)]
lemma δφ_pD (a b : ℤ) : X.δφ.hom a b ≫ X.pD.f b = X.δφ.hom a b := by
  rw [← X.δφ_kar, assoc, assoc, ← comp_f, X.pD_idem, X.δφ_kar]

lemma sandHns (a b : ℤ) :
    (dualHom J N (jD X)).f a ≫ (Glue.Hns (Union.σ R) X (Xn X)).hom a b ≫ (jD X).f b = 0 := by
  rw [Glue.Hns_hom]
  simp only [Union.HW_hom, Union.HY_hom, Union.G_hom, dualHom_f, comp_add, add_comp, assoc,
    star_jD_star_ιW_assoc, star_jD_star_ιY_assoc, ιW_f_jD_f, ιY_f_jD_f, K'_hom_jD, comp_zero,
    dualHomotopy_hom, Linear.comp_units_smul, Linear.units_smul_comp, star_jD_star_K'_assoc,
    zero_comp, smul_zero, zero_add, add_zero, Xn_δφ_hom, neg_comp, comp_neg, neg_neg,
    star_pD_δφ_pD]
  abel

lemma sandTHns (a b : ℤ) :
    (dualHom J N (jD X)).f a ≫ (transposeHomotopy J N (Glue.Hns (Union.σ R) X (Xn X))).hom a b ≫
      (jD X).f b = 0 := by
  have h := congrFun (congrFun (transposeHomFamily_conjMap (J := J) (N := N) (jD X)
    (Glue.Hns (Union.σ R) X (Xn X)).hom) a) b
  rw [transposeHomotopy_hom, ← h]
  have h0 : (fun i k ↦ (dualHom J N (jD X)).f i ≫ (Glue.Hns (Union.σ R) X (Xn X)).hom i k ≫
      (jD X).f k) = fun _ _ ↦ 0 := funext₂ (sandHns X)
  rw [h0]
  simp [transposeHomFamily]

lemma ιW_tD : Glue.ιW (Union.σ R) X (Xn X) ≫ tD X = 0 := by
  rw [Glue.ιW, assoc, tD, Glue.inr_coneMap, ← assoc, sumInl_sumSnd_assoc, zero_comp, zero_comp]

lemma ιY_tD : Glue.ιY (Union.σ R) X (Xn X) ≫ tD X = X.pD ≫ inr X.j := by
  rw [Glue.ιY, assoc, tD, Glue.inr_coneMap, ← assoc, sumInr_sumSnd_assoc]

@[reassoc (attr := simp)]
lemma star_tD_star_ιW (m : ℤ) :
    J.star ((tD X).f m) ≫ J.star ((Glue.ιW (Union.σ R) X (Xn X)).f m) = 0 := by
  rw [← J.star_comp, ← comp_f, ιW_tD, zero_f, J.star_zero]

@[reassoc (attr := simp)]
lemma star_tD_star_ιY (m : ℤ) :
    J.star ((tD X).f m) ≫ J.star ((Glue.ιY (Union.σ R) X (Xn X)).f m) =
      J.star (inrX X.j m) ≫ J.star (X.pD.f m) := by
  rw [← J.star_comp, ← comp_f, ιY_tD, comp_f, J.star_comp, inr_f]

@[reassoc]
lemma star_tD_star_K' (a b : ℤ) (h : (ComplexShape.down ℤ).Rel a b) :
    J.star ((tD X).f a) ≫ J.star ((Glue.K' (Union.σ R) X (Xn X)).hom b a) =
      J.star (inlX X.j b a h) ≫ J.star (R.p.f b) := by
  rw [← J.star_comp, Union.K'_hom_eq _ _ _ _ h, tD, inlX_coneMap_f, J.star_comp]

@[reassoc (attr := simp)]
lemma β'_f_jD_f (m : ℤ) :
    (Glue.β' (Union.σ R) X (Xn X)).f m ≫ (jD X).f m = X.j.f m := by
  rw [Glue.β', comp_f, assoc, ιW_f_jD_f, Union.β_f, PairOn.j_pD_f]

@[reassoc (attr := simp)]
lemma c'_f_jD_f (m : ℤ) :
    (Glue.c' (Union.σ R) X (Xn X)).f m ≫ (jD X).f m = -X.j.f m := by
  rw [Glue.c', comp_f, assoc, ιY_f_jD_f, Glue.jY_f, Xn_j, comp_neg, PairOn.j_pD_f]

omit [HasBinaryBiproducts V] [HasFiniteBiproducts V] in
@[reassoc]
lemma star_p_φ (m : ℤ) : J.star (R.p.f (N - m)) ≫ R.φ.f m = R.φ.f m := by
  rw [← dualHom_f, ← comp_f, R.dualHom_p_comp_φ]

lemma sandT_Hns (b : ℤ) (h : (ComplexShape.down ℤ).Rel (N - (b - 1)) (N - b)) :
    J.star ((tD X).f (N - (b - 1))) ≫ (Glue.Hns (Union.σ R) X (Xn X)).hom (b - 1) b ≫
      (jD X).f b = J.star (inrX X.j (N - (b - 1))) ≫ X.δφ.hom (b - 1) b +
        (b + 1).negOnePow • (J.star (inlX X.j (N - b) (N - (b - 1)) h) ≫ R.φ.f b ≫ X.j.f b) := by
  rw [Glue.Hns_hom]
  simp only [Union.HW_hom, Union.HY_hom, Union.G_hom, dualHom_f, comp_add, add_comp, assoc,
    star_tD_star_ιW_assoc, star_tD_star_ιY_assoc, ιY_f_jD_f, K'_hom_jD, comp_zero,
    dualHomotopy_hom, Linear.comp_units_smul, Linear.units_smul_comp,
    star_tD_star_K'_assoc X _ _ h, zero_comp, zero_add, Xn_δφ_hom, neg_comp,
    comp_neg, neg_neg, star_pD_δφ_pD, neg_f_apply, β'_f_jD_f, star_p_φ_assoc, sub_add_cancel,
    Int.negOnePow_succ, Units.neg_smul]
  abel

lemma sandT_THns (b : ℤ) (h : (ComplexShape.down ℤ).Rel (N - (b - 1)) (N - b)) :
    J.star ((tD X).f (N - (b - 1))) ≫
      (transposeHomotopy J N (Glue.Hns (Union.σ R) X (Xn X))).hom (b - 1) b ≫
      (jD X).f b = J.star (inrX X.j (N - (b - 1))) ≫ X.δφ.hom (b - 1) b +
        (b + 1).negOnePow • (J.star (inlX X.j (N - b) (N - (b - 1)) h) ≫ R.φ.f b ≫ X.j.f b) := by
  rw [Glue.transposeHomotopy_Hns_hom]
  simp only [Union.HW_hom, Union.HY_hom, Union.TG_hom, dualHom_f, comp_add, add_comp, assoc,
    star_tD_star_ιW_assoc, star_tD_star_ιY_assoc, ιY_f_jD_f, K'_hom_jD, comp_zero,
    dualHomotopy_hom, Linear.comp_units_smul, Linear.units_smul_comp,
    star_tD_star_K'_assoc X _ _ h, zero_comp, zero_add, Xn_δφ_hom, neg_comp,
    comp_neg, neg_neg, star_pD_δφ_pD, neg_f_apply, c'_f_jD_f, star_p_φ_assoc, sub_add_cancel,
    Int.negOnePow_succ, Units.neg_smul, smul_neg]
  abel

variable [Linear ℚ V]

lemma jD_union_jD : dualHom J (N + 1) (jD X) ≫ (X.union (Xn X)).φ ≫ jD X = 0 := by
  ext r
  simp only [comp_f, dualHom_f, Union.union_φ_f, relTop, assoc, zero_f]
  rw [star_f_XIsoOfEq_assoc, ← dualHom_f,
    Union.sandwich_δφZ X (Xn X) _ _ _ _ 0 (sandHns X _ _) (sandTHns X _ _), comp_zero]

omit [Linear ℚ V] in
lemma hc : Glue.pU (Union.σ R) X (Xn X) ≫ jD X = jD X ≫ X.pD :=
  comm_of_kar (Glue.pU_idem _ X (Xn X)) X.pD_idem (jD_kar X)

omit [Linear ℚ V] in
lemma hi : X.coneIdem ≫ kD X ≫ Glue.pU (Union.σ R) X (Xn X) = kD X := by
  simp only [kD, coneMap_comp]
  exact coneMap_ext' _ _ (by simp) (by simp [diag, inr', Glue.pS, comp_add, add_comp])

/-- `λ = t^* φ_∪ j_D` is the relative duality map of `X`. -/
lemma lam_eq : (split X).lam (J := J) (n := N + 1) (Glue.coneIdem_idem X)
    (Glue.pU_idem _ X (Xn X)) (X.union (Xn X)).φ (jD_union_jD X) = relDuality X.δφ := by
  ext r
  have h : (ComplexShape.down ℤ).Rel (N - (r - 1)) (N - r) := by simp; omega
  have e : (split X).t (N + 1 - r) = (tD X).f (N + 1 - r) := rfl
  simp only [KarSplit.lam_f, e, Union.union_φ_f, relTop, assoc, relDuality_f]
  rw [star_f_XIsoOfEq_assoc,
    Union.sandwich_δφZ X (Xn X) _ _ _ _ _ (sandT_Hns X r h) (sandT_THns X r h), comp_add,
    Glue.XIsoOfEq_star_inrX_assoc, Linear.comp_units_smul,
    Glue.XIsoOfEq_star_inlX_assoc (hk := down_rel_sub N r)]

/-- The null-cobordism `X × I` of the double `X ∪_R -X`: the fold `D_X ∪ D_X ⟶ D_X` with
vanishing relative structure. -/
def doublePair : SymPair J (N + 1) where
  bd := X.union (Xn X)
  D := X.D
  pD := X.pD
  pD_idem := X.pD_idem
  support := X.support.mono le_rfl (by omega)
  j := jD X
  j_kar := jD_kar X
  δφ := Homotopy.ofEq (jD_union_jD X)
  δφ_kar r r' := by simp [Homotopy.ofEq]
  symm := by
    rw [IsSymmHomotopy, transposeHomotopy_hom]
    funext a b
    simp [Homotopy.ofEq, transposeHomFamily]
  poincare := by
    refine (split X).isKarEquiv_relDuality (Glue.coneIdem_idem X) (Glue.pU_idem _ X (Xn X))
      X.pD_idem (hi X) (jD_kar X) (X.union (Xn X)).φ (jD_union_jD X) (hc X)
      (X.union (Xn X)).dualHom_p_comp_φ _ (fun _ _ ↦ rfl) ?_
    rw [lam_eq]
    exact X.poincare

end Double

variable [Linear ℚ V] in
/-- **The double of a Poincaré pair is null-cobordant**: `X ∪_R -X` bounds `X × I`. -/
theorem PairOn.nullCobordant_union_neg {R : SymPoincare J N} (X : PairOn R) :
    NullCobordant (X.union X.toPair.neg.toPairOn) :=
  ⟨Double.doublePair X, rfl⟩

/-- The double has class `0`. -/
theorem Lconc.cls_union_neg_self {A : InvCat} {N : ℤ} {R : SymPoincare A.inv N} (X : PairOn R) :
    Lconc.cls (X.union X.toPair.neg.toPairOn) = 0 :=
  Lconc.cls_eq_zero X.nullCobordant_union_neg

end

end HSFormal.LTheory

end

end _Consolidated_003

-- Source: HSFormal.LTheory.Model.UnionRelStatement
section _Consolidated_004

@[expose] public section

/-!
# Statement of the union relation (R) (lower L-theory model, module 22)

Relation (R) of `blueprint/lower-L-construction.md` §3.2: for Poincaré pairs `Y`, `Y'` with the
same boundary `B` and a pair `Z` with boundary `-B`,

  `[Y ∪ Z] - [Y' ∪ Z] = [Y ∪ -Y']`  in `Lconc A (N + 1)`.

Only the **statement** is recorded here (as a `Prop`), so that the surjectivity half of
`DecBij` (`Model/CutLine.lean`) can take it as an explicit hypothesis while it is proved
elsewhere.  The equalities of boundaries are explicit hypotheses (all three are `Prop`s, so any
proofs may be supplied; they are mutually consistent: `Y'.neg.bd = Y'.bd.neg` by definition).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

noncomputable section

/-- **Relation (R)**: for `(N+1)`-dimensional Poincaré pairs `Y`, `Y'`, `Z` over `A` with
`∂Z = -∂Y = -∂Y'`, `[Y ∪ Z] - [Y' ∪ Z] = [Y ∪ -Y']` in `Lconc A (N + 1)`. -/
def UnionRel (A : InvCat) (N : ℤ) : Prop :=
  ∀ (Y Y' Z : SymPair A.inv N) (hYZ : Z.bd = Y.bd.neg) (hY'Z : Z.bd = Y'.bd.neg)
    (hYY' : Y'.neg.bd = Y.bd.neg),
    Lconc.cls (SymPair.union Y Z hYZ) - Lconc.cls (SymPair.union Y' Z hY'Z) =
      Lconc.cls (SymPair.union Y Y'.neg hYY')

end

end HSFormal.LTheory

end

end _Consolidated_004

-- Source: HSFormal.LTheory.Model.UnionRelTrans
section _Consolidated_005

@[expose] public section

/-!
# The transposed union structure

For the union `U = X ∪_B Y` (`PairOn.union`, `X` first), the union structure is the
symmetrization `δφZ = ½(Hns + T Hns)` of `Glue.Hns`.  This file studies the **transposed**
structure `T Hns` (`Union.THns`), a relative boundary on the same map, with top `φᵀ`
(`Union.phiT`, a chain map `U^{N+1-*} ⟶ U`):

* `Union.unionPhiTHomotopy`: `φ_U ≃ φᵀ`, by the second-order homotopy
  `L = ½ K'^* (-φ_B) K'` (as in `Glue.relDualityδφZHomotopy`), with explicit components.
* `Union.phiT_comp_π` (**right square**): `φᵀ` followed by the projection
  `π : U ⟶ Cone(j_X)` (killing `D_Y`) is `ι_W^* ∘ TΨ_X`.
* `Union.star_sndX_phiT` (**reading `D_Y`**): on the `D_Y`-summand, `φᵀ` is `δφ_Y ι_Y`.
* `Union.star_fstX_phiT` (**reading `ΣC`**): on the `ΣC`-summand, `φᵀ` is `± φ_B j_Y ι_Y`.
* `Union.phiT_kar`: `φᵀ` is a Kar morphism.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex homotopyCofiber
  HSFormal.Compression

noncomputable section

attribute [local implicit_reducible] PairOn.toPair SymPair.neg SymPair.toPairOn PairOn.union PairOn.glue
  SymPair.closedOfIsZero IsStrictSymm

universe v u

variable {V : Type u} [Category.{v} V] [Preadditive V] {J : StrictInvolution V} {N : ℤ}

variable [HasBinaryBiproducts V] [HasFiniteBiproducts V]

namespace Union

variable {B : SymPoincare J N} (X : PairOn B) (Y : PairOn B.neg)

omit [HasFiniteBiproducts V] in
@[reassoc]
lemma star_sndX_XIsoOfEq {A' B' : ChainComplex V ℤ} (j : A' ⟶ B') {k k' : ℤ} (h : k = k') :
    J.star (sndX j k) ≫ ((cone j).XIsoOfEq h).hom = (B'.XIsoOfEq h).hom ≫ J.star (sndX j k') := by
  subst h; simp

omit [HasFiniteBiproducts V] in
@[reassoc]
lemma star_fstX_XIsoOfEq {A' B' : ChainComplex V ℤ} (j : A' ⟶ B') {m k k' : ℤ} (h : k = k')
    (hk : (ComplexShape.down ℤ).Rel k m) (hk' : (ComplexShape.down ℤ).Rel k' m) :
    J.star (fstX j k m hk) ≫ ((cone j).XIsoOfEq h).hom = J.star (fstX j k' m hk') := by
  subst h; simp

omit [HasBinaryBiproducts V] [HasFiniteBiproducts V] in
@[reassoc]
lemma star_sumSnd_XIsoOfEq {C D : ChainComplex V ℤ} (b : ∀ r, BinaryBicone (C.X r) (D.X r))
    {k k' : ℤ} (h : k = k') :
    J.star ((sumSnd b).f k) ≫ ((sumComplex b).XIsoOfEq h).hom =
      (D.XIsoOfEq h).hom ≫ J.star ((sumSnd b).f k') := by
  subst h; simp

lemma isStrictSymm_a' :
    IsStrictSymm J N (dualHom J N (Glue.a' (σ B) X Y) ≫ (zeroP : SymPoincare J N).φ ≫
      Glue.a' (σ B) X Y) := (zeroP : SymPoincare J N).symm.conj _

/-- The transposed union structure `T Hns`, a relative boundary on `a' : 0 ⟶ U`. -/
def THns : Homotopy (dualHom J N (Glue.a' (σ B) X Y) ≫ (zeroP : SymPoincare J N).φ ≫
    Glue.a' (σ B) X Y) 0 :=
  homotopyCongr (transposeHomotopy J N (Glue.Hns (σ B) X Y)) (isStrictSymm_a' X Y)
    transposeHom_zero

lemma THns_hom (a b : ℤ) : (THns X Y).hom a b =
    (Glue.HW (σ B) X Y).hom a b + ((transposeHomotopy J N (Glue.G (σ B) X Y)).hom a b +
      (Glue.HY (σ B) X Y).hom a b) := by
  rw [THns, homotopyCongr_hom, Glue.transposeHomotopy_Hns_hom]

lemma THns_kar (r r' : ℤ) :
    (dualHom J N (Glue.pU (σ B) X Y)).f r ≫ (THns X Y).hom r r' ≫ (Glue.pU (σ B) X Y).f r' =
      (THns X Y).hom r r' := by
  have h := congrFun (congrFun (transposeHomFamily_conjMap (J := J) (N := N)
    (Glue.pU (σ B) X Y) (Glue.Hns (σ B) X Y).hom) r) r'
  have e : (fun i k ↦ (dualHom J N (Glue.pU (σ B) X Y)).f i ≫ (Glue.Hns (σ B) X Y).hom i k ≫
      (Glue.pU (σ B) X Y).f k) = (Glue.Hns (σ B) X Y).hom :=
    funext₂ (Glue.Hns_kar (σ B) X Y)
  rw [e] at h
  simp only [THns, homotopyCongr_hom, transposeHomotopy_hom]
  exact h.symm

variable [Linear ℚ V]

/-- `φ_U - φᵀ = relTop δφZ - relTop (T Hns)`. -/
abbrev diffT : dualComplex J (N + 1) (Glue.U (σ B) X Y) ⟶ Glue.U (σ B) X Y :=
  relTopDiff (Glue.δφZ (σ B) X Y) (THns X Y)

/-- The union structure `φ_U`, typed on `Glue.U`. -/
@[implicit_reducible]
def unionφ : dualComplex J (N + 1) (Glue.U (σ B) X Y) ⟶ Glue.U (σ B) X Y := (X.union Y).φ

/-- The top `φᵀ` of the transposed union structure, a chain map `U^{N+1-*} ⟶ U`. -/
@[implicit_reducible]
def phiT : dualComplex J (N + 1) (Glue.U (σ B) X Y) ⟶ Glue.U (σ B) X Y :=
  unionφ X Y - diffT X Y

@[simp]
lemma phiT_f (r : ℤ) : (phiT X Y).f r = relTop (THns X Y) r := by
  simp [phiT, unionφ, union_φ_f]

/-- The second-order homotopy `L = ½ K'^*(-φ_B)K'`. -/
def L (i k : ℤ) : (dualComplex J N (Glue.U (σ B) X Y)).X i ⟶ (Glue.U (σ B) X Y).X k :=
  (1 / 2 : ℚ) • conjL (-B.φ) (Glue.K' (σ B) X Y) i k

lemma δφZ_sub_THns (i i₀ i₁ i₂ : ℤ) (h₀ : i₀ + 1 = i) (h₁ : i + 1 = i₁) (h₂ : i₁ + 1 = i₂) :
    (Glue.δφZ (σ B) X Y).hom i i₁ - (THns X Y).hom i i₁ =
      L X Y i i₂ ≫ (Glue.U (σ B) X Y).d i₂ i₁ -
        (dualComplex J N (Glue.U (σ B) X Y)).d i i₀ ≫ L X Y i₀ i₁ := by
  have h : (Glue.G (σ B) X Y).hom i i₁ - (transposeHomotopy J N (Glue.G (σ B) X Y)).hom i i₁ =
      conjL (-B.φ) (Glue.K' (σ B) X Y) i i₂ ≫ (Glue.U (σ B) X Y).d i₂ i₁ -
        (dualComplex J N (Glue.U (σ B) X Y)).d i i₀ ≫ conjL (-B.φ) (Glue.K' (σ B) X Y) i₀ i₁ :=
    conjHomotopy_sub_transpose (-B.φ) (Glue.K' (σ B) X Y) B.symm.neg i i₀ i₁ i₂ h₀ h₁ h₂
  rw [δφZ_hom, THns_hom, Glue.Hns_hom, Glue.transposeHomotopy_Hns_hom, L, L, Linear.smul_comp,
    Linear.comp_smul, ← smul_sub, ← h]
  module

/-- `φ_U - φᵀ ≃ 0`. -/
def diffTHomotopy : Homotopy (diffT X Y) 0 :=
  relTopDiffHomotopy _ _ (L X Y) (δφZ_sub_THns X Y)

/-- **`φ_U ≃ φᵀ`**. -/
def unionPhiTHomotopy : Homotopy (X.union Y).φ (phiT X Y) :=
  homotopyCongr ((diffTHomotopy X Y).add (Homotopy.refl (phiT X Y)))
    (by rw [phiT, unionφ, add_sub_cancel]) (zero_add _)

lemma unionPhiTHomotopy_hom (r r' : ℤ) (h : (ComplexShape.down ℤ).Rel r' r) :
    (unionPhiTHomotopy X Y).hom r r' =
      ((Glue.U (σ B) X Y).XIsoOfEq (by omega : N + 1 - r = N - (r - 1))).hom ≫
        L X Y (r - 1) r' := by
  have h' : r + 1 = r' := h
  simp [unionPhiTHomotopy, diffTHomotopy, relTopDiffHomotopy, Homotopy.nullHomotopy'_hom, h']

omit [Linear ℚ V] in
lemma THns_kar_left (r r' : ℤ) :
    (dualHom J N (Glue.pU (σ B) X Y)).f r ≫ (THns X Y).hom r r' = (THns X Y).hom r r' := by
  conv_lhs => rw [← THns_kar]
  rw [← assoc, ← comp_f, ← dualHom_comp, Glue.pU_idem, THns_kar]

/-- `φᵀ` is a Kar morphism. -/
lemma phiT_kar : dualHom J (N + 1) (Glue.pU (σ B) X Y) ≫ phiT X Y = phiT X Y := by
  ext r
  simp only [comp_f, dualHom_f, phiT_f, relTop]
  rw [star_f_XIsoOfEq_assoc, ← dualHom_f, THns_kar_left]

/-- The projection `π : U ⟶ Cone(j_X)`, `(x, y_X, y_Y) ↦ (x, y_X)`. -/
def π : Glue.U (σ B) X Y ⟶ cone X.j :=
  coneMap B.p (sumFst (Glue.bS X Y) ≫ X.pD) (by simp [Glue.u, β_eq, Glue.jY, add_comp])

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma ιW_f_sumFst_f (r : ℤ) : (Glue.ιW (σ B) X Y).f r ≫ sndX (Glue.u (σ B) X Y) r ≫
    (sumFst (Glue.bS X Y)).f r = 𝟙 _ := by
  simp

/-- **Right square**: `φᵀ` followed by `π : U ⟶ Cone(j_X)` is `ι_W^* ∘ TΨ_X`. -/
lemma phiT_comp_π : phiT X Y ≫ π X Y =
    dualHom J (N + 1) (Glue.ιW (σ B) X Y) ≫ transposeHom J (N + 1) (relDuality X.δφ) := by
  have hφ : B.φ ≫ B.p = B.φ := B.φ_comp_p
  have hφ' (m : ℤ) : B.φ.f m ≫ B.p.f m = B.φ.f m := by rw [← comp_f, hφ]
  ext r
  have hrel : (ComplexShape.down ℤ).Rel r (r - 1) := down_rel_pred r
  apply ext_to_X X.j r (r - 1) hrel
  · rw [comp_f, assoc, comp_f, assoc, transposeHom_relDuality_f_fstX _ B.symm, π, coneMap_f_fstX]
    simp only [phiT_f, relTop, THns_hom, assoc, add_comp, comp_add, Union.HW_hom, Union.HY_hom,
      Union.TG_hom, Glue.ιW_f_fstX_assoc, Glue.ιY_f_fstX_assoc, comp_zero, zero_comp, zero_add,
      add_zero, neg_neg,
      K'_hom_eq _ _ _ _ hrel, inlX_fstX_assoc, neg_f_apply, neg_comp, Glue.c', comp_f,
      comp_neg, hφ', dualHom_f, Glue.β', β_f, J.star_comp, dualHom_f]
    rw [star_f_XIsoOfEq_assoc (Glue.ιW (σ B) X Y) (by omega : N + 1 - r = N - (r - 1))]
  · rw [comp_f, assoc, comp_f, assoc, transposeHom_relDuality_f_sndX _ X.symm, π, coneMap_f_sndX]
    simp only [phiT_f, relTop, THns_hom, assoc, add_comp, comp_add, Union.HW_hom, Union.HY_hom,
      Union.TG_hom, Glue.ιW_f_sndX_assoc, Glue.ιY_f_sndX_assoc, comp_zero, add_zero,
      K'_hom_eq _ _ _ _ hrel, inlX_sndX_assoc, zero_comp, neg_f_apply, neg_comp, Glue.c',
      comp_f, comp_neg, neg_zero, dualHom_f, sumFst_f, BinaryBiproduct.bicone_fst,
      biprod.inl_fst_assoc, biprod.inr_fst_assoc]
    rw [star_f_XIsoOfEq_assoc (Glue.ιW (σ B) X Y) (by omega : N + 1 - r = N - (r - 1)),
      Double.δφ_pD]

/-! ### Reading the `D_Y`- and `ΣC`-summands of `φᵀ` -/

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma star_snd_star_sndX_star_ιW (m : ℤ) :
    J.star ((sumSnd (Glue.bS X Y)).f m) ≫ J.star (sndX (Glue.u (σ B) X Y) m) ≫
      J.star ((Glue.ιW (σ B) X Y).f m) = 0 := by
  rw [← J.star_comp, ← J.star_comp, assoc, Glue.ιW_f_sndX_assoc]
  simp

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma star_snd_star_sndX_star_ιY (m : ℤ) :
    J.star ((sumSnd (Glue.bS X Y)).f m) ≫ J.star (sndX (Glue.u (σ B) X Y) m) ≫
      J.star ((Glue.ιY (σ B) X Y).f m) = 𝟙 _ := by
  rw [← J.star_comp, ← J.star_comp, assoc, Glue.ιY_f_sndX_assoc]
  simp

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma star_snd_star_sndX_star_inlX (a m : ℤ) (h : (ComplexShape.down ℤ).Rel m a) :
    J.star ((sumSnd (Glue.bS X Y)).f m) ≫ J.star (sndX (Glue.u (σ B) X Y) m) ≫
      J.star (inlX (Glue.u (σ B) X Y) a m h) = 0 := by
  rw [cone.star_sndX_inlX, comp_zero]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma star_fstX_star_ιW (m a : ℤ) (h : (ComplexShape.down ℤ).Rel m a) :
    J.star (fstX (Glue.u (σ B) X Y) m a h) ≫ J.star ((Glue.ιW (σ B) X Y).f m) = 0 := by
  rw [← J.star_comp, Glue.ιW_f_fstX, J.star_zero]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma star_fstX_star_ιY (m a : ℤ) (h : (ComplexShape.down ℤ).Rel m a) :
    J.star (fstX (Glue.u (σ B) X Y) m a h) ≫ J.star ((Glue.ιY (σ B) X Y).f m) = 0 := by
  rw [← J.star_comp, Glue.ιY_f_fstX, J.star_zero]

/-- **Reading `D_Y`**: on the `D_Y`-summand, `φᵀ` is `δφ_Y` followed by `ι_Y`. -/
lemma star_sndX_phiT (r : ℤ) :
    J.star ((sumSnd (Glue.bS X Y)).f (N + 1 - r)) ≫ J.star (sndX (Glue.u (σ B) X Y) (N + 1 - r)) ≫
      (phiT X Y).f r = relTop Y.δφ r ≫ (Glue.ιY (σ B) X Y).f r := by
  have hk : N + 1 - r = N - (r - 1) := by omega
  have h₂ : (ComplexShape.down ℤ).Rel (N - (r - 1)) (N - r) := by simp; omega
  simp only [phiT_f, relTop]
  rw [star_sndX_XIsoOfEq_assoc _ hk, star_sumSnd_XIsoOfEq_assoc _ hk]
  simp only [THns_hom, comp_add, Union.HW_hom, Union.HY_hom, Union.TG_hom, dualHom_f,
    Glue.β', comp_f, J.star_comp, assoc, star_snd_star_sndX_star_ιW_assoc,
    star_snd_star_sndX_star_ιY_assoc, dualHomotopy_hom, K'_hom_eq _ _ _ _ h₂,
    Linear.comp_units_smul, Linear.units_smul_comp, star_snd_star_sndX_star_inlX_assoc,
    zero_comp, smul_zero, zero_add, add_zero]

/-- **Reading `ΣC`**: on the `ΣC`-summand, `φᵀ` is `± φ_B j_Y ι_Y`. -/
lemma star_fstX_phiT (r : ℤ) :
    J.star (fstX (Glue.u (σ B) X Y) (N + 1 - r) (N - r) (down_rel_sub N r)) ≫ (phiT X Y).f r =
      r.negOnePow • (B.φ.f r ≫ Y.j.f r ≫ (Glue.ιY (σ B) X Y).f r) := by
  have hk : N + 1 - r = N - (r - 1) := by omega
  have h₂ : (ComplexShape.down ℤ).Rel (N - (r - 1)) (N - r) := by simp; omega
  simp only [phiT_f, relTop]
  rw [star_fstX_XIsoOfEq_assoc _ hk _ h₂]
  simp only [THns_hom, comp_add, Union.HW_hom, Union.HY_hom, Union.TG_hom, dualHom_f,
    Glue.β', comp_f, J.star_comp, assoc, star_fstX_star_ιW_assoc, star_fstX_star_ιY_assoc,
    dualHomotopy_hom, K'_hom_eq _ _ _ _ h₂, Linear.comp_units_smul, Linear.units_smul_comp,
    cone.star_fstX_inlX_assoc, zero_add, add_zero, neg_f_apply, neg_comp, comp_neg, neg_neg,
    Glue.c', Glue.jY_f, sub_add_cancel, zero_comp, neg_zero]

end Union

end

end HSFormal.LTheory

end

end _Consolidated_005

-- Source: HSFormal.LTheory.Model.UnionRelTurn
section _Consolidated_006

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
  simp [SymPoincare.sum]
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
  simp [cJ, add_comp, comp_add]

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
  simp [fold, sndD]

omit [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma inr_fold : sumInr (PairSum.bD Z (Zn Z)) ≫ fold Z = Z.pD := by
  simp [fold, sndD]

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
  simp [uturn, PairSum.j, cJ, kZ, add_comp, h]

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
  · simp [Glue.pS, na, pSW]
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
  simp

lemma ιW_fb : Glue.ιW (σ (Q b)) X (cyl b) ≫ fb Z X = X.pD ≫ ιX Z X := by
  rw [Glue.ιW, assoc, fb, Glue.inr_coneMap, ← assoc, nb]
  simp

omit [Linear ℚ V] in
lemma ιY_fa : Glue.ιY (σ (Q b)) X (uturn b Z) ≫ fa Z X = fold Z ≫ ιZ Z X := by
  rw [Glue.ιY, assoc, fa, Glue.inr_coneMap, ← assoc, na]
  simp

lemma ιY_fb : Glue.ιY (σ (Q b)) X (cyl b) ≫ fb Z X = kZ Z ≫ ιZ Z X := by
  rw [Glue.ιY, assoc, fb, Glue.inr_coneMap, ← assoc, nb]
  simp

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
lemma inl_jj : sumInl (bb Z X) ≫ jj Z X = fa Z X := by simp [jj]

@[reassoc (attr := simp)]
lemma inr_jj : sumInr (bb Z X) ≫ jj Z X = fb Z X := by simp [jj]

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

end _Consolidated_006

-- Source: HSFormal.LTheory.Model.UnionRelSplit
section _Consolidated_007

@[expose] public section

/-!
# The U-turn: the kernel of the boundary map

The boundary map `j = f_a ⊕ f_b : U_a ⊕ U_b ⟶ W'` of `Model/UnionRelTurn.lean` is degreewise split
surjective (`UTurn.split`), with kernel

  `K = Cone(v : C_Q ⟶ D_X ⊕ (D_Z ⊕ C_B))`,  `v = (β, (j_Z ∘ pr₁, c))`,

included by `k(x, y, e, c) = ((x, y, (e, j_Z c - e)), (-x, -y, -c))`; the degreewise retraction is
`t(a, b) = (-x_b, -y_b, -e₂ - j_Z c_b, -c_b)` and the section `s(x, y, e) = ((x, y, (e, 0)), 0)`.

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

/-! ### The kernel `K` -/

/-- The bicones of `D_Z ⊕ C_B`. -/
abbrev bB (r : ℤ) : BinaryBicone (Z.D.X r) (B.C.X r) := BinaryBiproduct.bicone _ _

/-- `D_Z ⊕ C_B`. -/
abbrev SB : ChainComplex V ℤ := sumComplex (bB Z)

/-- The bicones of `D_X ⊕ (D_Z ⊕ C_B)`. -/
abbrev bK (r : ℤ) : BinaryBicone (X.D.X r) ((SB Z).X r) := BinaryBiproduct.bicone _ _

/-- `D_X ⊕ (D_Z ⊕ C_B)`. -/
abbrev SK : ChainComplex V ℤ := sumComplex (bK Z X)

variable (b) in
/-- The first projection `C_Q ⟶ C_B`. -/
def fstQ : (Q b).C ⟶ B.C := sumFst b

variable (b) in
/-- `v_B = (j_Z ∘ pr₁, c) : C_Q ⟶ D_Z ⊕ C_B`. -/
def vB : (Q b).C ⟶ SB Z := (fstQ b ≫ kZ Z) ≫ sumInl (bB Z) + cJ b ≫ sumInr (bB Z)

/-- `v = (β, v_B) : C_Q ⟶ D_X ⊕ (D_Z ⊕ C_B)`. -/
def v : (Q b).C ⟶ SK Z X := Glue.β (σ (Q b)) X ≫ sumInl (bK Z X) + vB b Z ≫ sumInr (bK Z X)

/-- **The kernel** `K = Cone(v)`. -/
abbrev K : ChainComplex V ℤ := cone (v Z X)

/-- The idempotent `p_Z ⊕ p_B` of `D_Z ⊕ C_B`. -/
def pSB : SB Z ⟶ SB Z :=
  sumFst (bB Z) ≫ Z.pD ≫ sumInl (bB Z) + sumSnd (bB Z) ≫ B.p ≫ sumInr (bB Z)

/-- The idempotent of `D_X ⊕ (D_Z ⊕ C_B)`. -/
def pSK : SK Z X ⟶ SK Z X :=
  sumFst (bK Z X) ≫ X.pD ≫ sumInl (bK Z X) + sumSnd (bK Z X) ≫ pSB Z ≫ sumInr (bK Z X)

omit [HasBinaryBiproducts V] [HasFiniteBiproducts V] [Linear ℚ V] in
lemma Qp_fst : (Q b).p ≫ fstQ b = fstQ b ≫ B.p := by simp [fstQ]

omit [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc]
lemma vB_comm : (Q b).p ≫ vB b Z = vB b Z ≫ pSB Z := by
  simp (config := {proj := false}) only [vB, pSB, comp_add, add_comp, assoc, sumInl_sumFst_assoc, sumInl_sumSnd_assoc,
    sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero, add_zero, zero_add,
    kZ_pD_assoc]
  rw [← assoc (Q b).p, Qp_fst, assoc, B_p_kZ_assoc]
  simp [cJ, add_comp]

omit [Linear ℚ V] in
lemma v_comm : (Q b).p ≫ v Z X = v Z X ≫ pSK Z X := by
  simp (config := {proj := false}) only [v, pSK, comp_add, add_comp, assoc, sumInl_sumFst_assoc, sumInl_sumSnd_assoc,
    sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero, add_zero, zero_add,
    reassoc_of% (Qp_β X), reassoc_of% (β_pD X)]
  rw [vB_comm_assoc]

/-- The idempotent of `K`. -/
abbrev pK : K Z X ⟶ K Z X := coneMap (Q b).p (pSK Z X) (v_comm Z X)

omit [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma biprod_inl_fold_f (n : ℤ) : (biprod.inl : Z.D.X n ⟶ _) ≫ (fold Z).f n = Z.pD.f n :=
  inl_fold_f Z n

omit [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma biprod_inr_fold_f (n : ℤ) : (biprod.inr : (Zn Z).D.X n ⟶ _) ≫ (fold Z).f n = Z.pD.f n :=
  inr_fold_f Z n

/-! ### The inclusion `k : K ⟶ U_a ⊕ U_b` -/

/-- The second inclusion `D_Z ⟶ D_Z ⊕ D_Z`, typed on `D_Z`. -/
def inrD : Z.D ⟶ PairSum.D Z (Zn Z) := sumInr (PairSum.bD Z (Zn Z))

omit [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma inrD_fold : inrD Z ≫ fold Z = Z.pD := inr_fold Z

/-- `m_B : (e, c) ↦ (e, j_Z c - e) : D_Z ⊕ C_B ⟶ D_Z ⊕ D_Z`. -/
def mB : SB Z ⟶ PairSum.D Z (Zn Z) :=
  sumFst (bB Z) ≫ Z.pD ≫ (sumInl (PairSum.bD Z (Zn Z)) - inrD Z) + sumSnd (bB Z) ≫ kZ Z ≫ inrD Z

/-- `(y, e, c) ↦ (y, (e, j_Z c - e))`. -/
def nka : SK Z X ⟶ Glue.S X (uturn b Z) :=
  sumFst (bK Z X) ≫ X.pD ≫ sumInl (Glue.bS X (uturn b Z)) +
    sumSnd (bK Z X) ≫ mB Z ≫ sumInr (Glue.bS X (uturn b Z))

/-- `(y, e, c) ↦ -(y, c)`. -/
def nkb : SK Z X ⟶ Glue.S X (cyl b) :=
  -(sumFst (bK Z X) ≫ X.pD ≫ sumInl (Glue.bS X (cyl b)) +
    sumSnd (bK Z X) ≫ sumSnd (bB Z) ≫ B.p ≫ sumInr (Glue.bS X (cyl b)))

omit [Linear ℚ V] in
lemma Qp_uj : (Q b).p ≫ (uturn b Z).j = (uturn b Z).j := (uturn b Z).p_comp_j

omit [HasBinaryBiproducts V] [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc]
lemma cJ_Bp : cJ b ≫ B.p = cJ b := by simp [cJ, add_comp]

omit [Linear ℚ V] in
lemma vB_mB : vB b Z ≫ mB Z = (uturn b Z).j := by
  have h : B.p ≫ Z.j = Z.j := Z.p_comp_j
  simp [vB, mB, uturn, PairSum.j, inrD, cJ, fstQ, comp_add, add_comp, comp_sub, kZ,
    reassoc_of% h]
  abel

omit [Linear ℚ V] in
lemma hka : (Q b).p ≫ Glue.u (σ (Q b)) X (uturn b Z) = v Z X ≫ nka Z X := by
  simp (config := {proj := false}) only [Glue.u, v, nka, comp_add, add_comp, assoc, sumInl_sumFst_assoc, sumInl_sumSnd_assoc,
    sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero, add_zero, zero_add,
    reassoc_of% (Qp_β X), reassoc_of% (β_pD X), Glue.jY]
  rw [← assoc (Q b).p, Qp_uj, ← assoc (vB b Z), vB_mB]

lemma hkb : (-(Q b).p) ≫ Glue.u (σ (Q b)) X (cyl b) = v Z X ≫ nkb Z X := by
  simp (config := {proj := false}) only [Glue.u, v, nkb, comp_add, add_comp, assoc, sumInl_sumFst_assoc, sumInl_sumSnd_assoc,
    sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero, add_zero, zero_add,
    reassoc_of% (β_pD X), Glue.jY, neg_comp, comp_neg, cyl_j]
  rw [← assoc (Q b).p, Qp_β, ← assoc (Q b).p, Qp_cJ]
  simp [vB, add_comp, cJ_Bp_assoc]
  abel

/-- `k_a : K ⟶ U_a`. -/
def ka : K Z X ⟶ Glue.U (σ (Q b)) X (uturn b Z) := coneMap (Q b).p (nka Z X) (hka Z X)

/-- `k_b : K ⟶ U_b`. -/
def kb : K Z X ⟶ Glue.U (σ (Q b)) X (cyl b) := coneMap (-(Q b).p) (nkb Z X) (hkb Z X)

/-- **The kernel inclusion** `k = (k_a, k_b) : K ⟶ U_a ⊕ U_b`. -/
def kK : K Z X ⟶ (bd Z X).C := ka Z X ≫ sumInl (bb Z X) + kb Z X ≫ sumInr (bb Z X)

/-! ### The degreewise retraction `t` and section `s` -/

/-- `u_a`, the gluing map of `U_a`. -/
abbrev ua := Glue.u (σ (Q b)) X (uturn b Z)

/-- `u_b`, the gluing map of `U_b`. -/
abbrev ub := Glue.u (σ (Q b)) X (cyl b)

/-- `t_a : U_a ⟶ K`, `(x, y, (e₁, e₂)) ↦ (0, 0, -e₂, 0)`. -/
def ta (n : ℤ) : (Glue.U (σ (Q b)) X (uturn b Z)).X n ⟶ (K Z X).X n :=
  -(sndX (ua Z X) n ≫ (sumSnd (Glue.bS X (uturn b Z))).f n ≫ (sndD Z).f n ≫ Z.pD.f n ≫
    (sumInl (bB Z)).f n ≫ (sumInr (bK Z X)).f n ≫ inrX (v Z X) n)

/-- `t_b : U_b ⟶ K`, `(x, y, c) ↦ -(x, y, j_Z c, c)`. -/
def tb (n : ℤ) : (Glue.U (σ (Q b)) X (cyl b)).X n ⟶ (K Z X).X n :=
  -(fstX (ub X) n (n - 1) (down_rel_pred n) ≫ (Q b).p.f (n - 1) ≫
      inlX (v Z X) (n - 1) n (down_rel_pred n)) -
    sndX (ub X) n ≫ (sumFst (Glue.bS X (cyl b))).f n ≫ X.pD.f n ≫ (sumInl (bK Z X)).f n ≫
      inrX (v Z X) n -
    sndX (ub X) n ≫ (sumSnd (Glue.bS X (cyl b))).f n ≫ B.p.f n ≫
      ((kZ Z).f n ≫ (sumInl (bB Z)).f n + (sumInr (bB Z)).f n) ≫ (sumInr (bK Z X)).f n ≫
        inrX (v Z X) n

/-- **The degreewise retraction** `t : U_a ⊕ U_b ⟶ K`. -/
def tS (n : ℤ) : (bd Z X).C.X n ⟶ (K Z X).X n :=
  (sumFst (bb Z X)).f n ≫ ta Z X n + (sumSnd (bb Z X)).f n ≫ tb Z X n

/-- `s_a : W' ⟶ U_a`, `(x, y, e) ↦ (x, y, (e, 0))`. -/
def sW (n : ℤ) : (W' Z X).X n ⟶ (Glue.U (σ (Q b)) X (uturn b Z)).X n :=
  fstX (w Z X) n (n - 1) (down_rel_pred n) ≫ (Q b).p.f (n - 1) ≫
      inlX (ua Z X) (n - 1) n (down_rel_pred n) +
    sndX (w Z X) n ≫ (sumFst (bW Z X)).f n ≫ X.pD.f n ≫
      (sumInl (Glue.bS X (uturn b Z))).f n ≫ inrX (ua Z X) n +
    sndX (w Z X) n ≫ (sumSnd (bW Z X)).f n ≫ Z.pD.f n ≫ (sumInl (PairSum.bD Z (Zn Z))).f n ≫
      (sumInr (Glue.bS X (uturn b Z))).f n ≫ inrX (ua Z X) n

/-- **The degreewise section** `s : W' ⟶ U_a ⊕ U_b`. -/
def sS (n : ℤ) : (W' Z X).X n ⟶ (bd Z X).C.X n := sW Z X n ≫ (sumInl (bb Z X)).f n

lemma sq (n : ℤ) : sS Z X n ≫ (jj Z X).f n = (pW Z X).f n := by
  have e : (sumInl (bb Z X)).f n ≫ (jj Z X).f n = (fa Z X).f n := by rw [← comp_f, inl_jj]
  rw [sS, assoc, e]
  apply ext_from_X (w Z X) (n - 1) n (down_rel_pred n)
  · simp [sW, fa]
  · simp only [sW, fa, inrX_coneMap_f]
    apply biprod.hom_ext' <;> simp [na, pSW]

omit [HasBinaryBiproducts V] [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma Qp_f_idem (n : ℤ) : (Q b).p.f n ≫ (Q b).p.f n = (Q b).p.f n := by
  rw [← comp_f, (Q b).p_idem]

lemma it (n : ℤ) : (kK Z X).f n ≫ tS Z X n = (pK Z X).f n := by
  simp only [kK, tS, add_f_apply, comp_f, add_comp, comp_add, assoc, sumInl_f_sumFst_f_assoc,
    sumInl_f_sumSnd_f_assoc, sumInr_f_sumFst_f_assoc, sumInr_f_sumSnd_f_assoc, zero_comp,
    comp_zero, add_zero, zero_add]
  apply ext_from_X (v Z X) (n - 1) n (down_rel_pred n)
  · simp [ka, kb, ta, tb]
    abel
  · simp only [ka, kb, ta, tb, comp_add, inrX_coneMap_f_assoc, comp_neg, comp_sub,
      inrX_coneMap_f]
    apply biprod.hom_ext'
    · simp [nka, nkb, pSK]
    · apply biprod.hom_ext' <;> simp [nka, nkb, pSK, pSB, mB, inrD, sndD]

@[reassoc (attr := simp)]
lemma inl_bd_p_f (n : ℤ) : (sumInl (bb Z X)).f n ≫ (bd Z X).p.f n =
    (Glue.pU (σ (Q b)) X (uturn b Z)).f n ≫ (sumInl (bb Z X)).f n := by
  simp [comp_add, union_p]

@[reassoc (attr := simp)]
lemma inr_bd_p_f (n : ℤ) : (sumInr (bb Z X)).f n ≫ (bd Z X).p.f n =
    (Glue.pU (σ (Q b)) X (cyl b)).f n ≫ (sumInr (bb Z X)).f n := by
  simp [SymPoincare.neg, comp_add, union_p]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma uturn_pD_sndD_f (n : ℤ) : (uturn b Z).pD.f n ≫ (sndD Z).f n = (sndD Z).f n ≫ Z.pD.f n := by
  simp [uturn, sndD, PairSum.pD, add_comp]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma inlD_uturn_pD_f (n : ℤ) : (sumInl (PairSum.bD Z (Zn Z))).f n ≫ (uturn b Z).pD.f n =
    Z.pD.f n ≫ (sumInl (PairSum.bD Z (Zn Z))).f n := by
  simp [uturn, PairSum.pD, comp_add]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma biprod_inl_uturn_pD_f (n : ℤ) : (biprod.inl : Z.D.X n ⟶ _) ≫ (uturn b Z).pD.f n =
    Z.pD.f n ≫ biprod.inl :=
  inlD_uturn_pD_f Z n

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma biprod_inr_uturn_pD_f (n : ℤ) : (biprod.inr : (Zn Z).D.X n ⟶ _) ≫ (uturn b Z).pD.f n =
    Z.pD.f n ≫ biprod.inr := by
  simp [uturn, PairSum.pD, comp_add]
  rfl

omit [Linear ℚ V] in
lemma ta_kar (n : ℤ) : (Glue.pU (σ (Q b)) X (uturn b Z)).f n ≫ ta Z X n ≫ (pK Z X).f n =
    ta Z X n := by
  simp [ta, Glue.pS, pSK, pSB, add_comp, comp_add]

lemma tb_kar (n : ℤ) : (Glue.pU (σ (Q b)) X (cyl b)).f n ≫ tb Z X n ≫ (pK Z X).f n =
    tb Z X n := by
  simp [tb, Glue.pS, pSK, pSB, cyl_pD, add_comp, comp_add]

lemma t_kar (n : ℤ) : (bd Z X).p.f n ≫ tS Z X n ≫ (pK Z X).f n = tS Z X n := by
  refine biprod.hom_ext' _ _ ?_ ?_
  · change (sumInl (bb Z X)).f n ≫ _ = (sumInl (bb Z X)).f n ≫ _
    simp only [tS, inl_bd_p_f_assoc, comp_add, sumInl_f_sumFst_f_assoc, sumInl_f_sumSnd_f_assoc,
      zero_comp, add_zero, add_comp, assoc, comp_zero]
    exact ta_kar Z X n
  · change (sumInr (bb Z X)).f n ≫ _ = (sumInr (bb Z X)).f n ≫ _
    simp only [tS, inr_bd_p_f_assoc, comp_add, sumInr_f_sumFst_f_assoc, sumInr_f_sumSnd_f_assoc,
      zero_comp, zero_add, add_comp, assoc, comp_zero]
    exact tb_kar Z X n

omit [Linear ℚ V] in
lemma sW_kar (n : ℤ) : (pW Z X).f n ≫ sW Z X n ≫ (Glue.pU (σ (Q b)) X (uturn b Z)).f n =
    sW Z X n := by
  simp [sW, pSW, Glue.pS, add_comp, comp_add]

lemma s_kar (n : ℤ) : (pW Z X).f n ≫ sS Z X n ≫ (bd Z X).p.f n = sS Z X n := by
  simp (config := {proj := false}) only [sS, assoc, inl_bd_p_f]
  rw [← assoc, ← assoc, assoc _ (sW Z X n), sW_kar]

omit [Linear ℚ V] in
lemma totA (n : ℤ) : ta Z X n ≫ (ka Z X).f n + (fa Z X).f n ≫ sW Z X n =
    (Glue.pU (σ (Q b)) X (uturn b Z)).f n := by
  apply ext_from_X (ua Z X) (n - 1) n (down_rel_pred n)
  · simp [ta, ka, fa, sW]
  · simp only [ta, ka, fa, sW, comp_add, inrX_coneMap_f_assoc, assoc, comp_neg, inrX_coneMap_f, neg_comp, inrX_sndX_assoc, inrX_fstX_assoc, zero_comp]
    apply biprod.hom_ext'
    · simp [nka, na, Glue.pS]
    · apply biprod.hom_ext' <;> simp [nka, na, Glue.pS, mB, inrD, sndD, fold]; rfl

lemma totB (n : ℤ) : ta Z X n ≫ (kb Z X).f n = 0 := by
  simp [ta, kb, nkb]

lemma totC (n : ℤ) : tb Z X n ≫ (ka Z X).f n + (fb Z X).f n ≫ sW Z X n = 0 := by
  apply ext_from_X (ub X) (n - 1) n (down_rel_pred n)
  · simp [tb, ka, fb, sW]
  · simp only [tb, ka, fb, sW, comp_add, inrX_coneMap_f_assoc, assoc, comp_neg, add_comp,
      inrX_coneMap_f, neg_comp, inrX_sndX_assoc, inrX_fstX_assoc, zero_comp, comp_sub,
      sub_comp]
    apply biprod.hom_ext' <;> simp [nka, nb, mB, inrD]

lemma totD (n : ℤ) : tb Z X n ≫ (kb Z X).f n = (Glue.pU (σ (Q b)) X (cyl b)).f n := by
  apply ext_from_X (ub X) (n - 1) n (down_rel_pred n)
  · simp [tb, kb]
    abel
  · simp only [tb, kb, comp_add, assoc, comp_neg, add_comp,
      inrX_coneMap_f, neg_comp, inrX_sndX_assoc, inrX_fstX_assoc, zero_comp, comp_sub,
      sub_comp]
    apply biprod.hom_ext' <;> simp [nkb, Glue.pS, cyl_pD]

@[reassoc (attr := simp)]
lemma inl_jj_f (n : ℤ) : (sumInl (bb Z X)).f n ≫ (jj Z X).f n = (fa Z X).f n := by
  rw [← comp_f, inl_jj]

@[reassoc (attr := simp)]
lemma inr_jj_f (n : ℤ) : (sumInr (bb Z X)).f n ≫ (jj Z X).f n = (fb Z X).f n := by
  rw [← comp_f, inr_jj]

lemma total (n : ℤ) : tS Z X n ≫ (kK Z X).f n + (jj Z X).f n ≫ sS Z X n = (bd Z X).p.f n := by
  refine biprod.hom_ext' _ _ ?_ ?_
  · change (sumInl (bb Z X)).f n ≫ _ = (sumInl (bb Z X)).f n ≫ _
    have e : (sumInl (bb Z X)).f n ≫ (tS Z X n ≫ (kK Z X).f n + (jj Z X).f n ≫ sS Z X n) =
        (ta Z X n ≫ (ka Z X).f n + (fa Z X).f n ≫ sW Z X n) ≫ (sumInl (bb Z X)).f n +
          (ta Z X n ≫ (kb Z X).f n) ≫ (sumInr (bb Z X)).f n := by
      simp only [tS, sS, kK, comp_add, add_comp, assoc, sumInl_f_sumFst_f_assoc,
        sumInl_f_sumSnd_f_assoc, zero_comp, add_zero, add_f_apply, comp_f, inl_jj_f_assoc]
      abel
    rw [e, totA, totB, zero_comp, add_zero, inl_bd_p_f]
  · change (sumInr (bb Z X)).f n ≫ _ = (sumInr (bb Z X)).f n ≫ _
    have e : (sumInr (bb Z X)).f n ≫ (tS Z X n ≫ (kK Z X).f n + (jj Z X).f n ≫ sS Z X n) =
        (tb Z X n ≫ (ka Z X).f n + (fb Z X).f n ≫ sW Z X n) ≫ (sumInl (bb Z X)).f n +
          (tb Z X n ≫ (kb Z X).f n) ≫ (sumInr (bb Z X)).f n := by
      simp only [tS, sS, kK, comp_add, add_comp, assoc, sumInr_f_sumFst_f_assoc,
        sumInr_f_sumSnd_f_assoc, zero_comp, zero_add, add_f_apply, comp_f, inr_jj_f_assoc]
      abel
    rw [e, totC, totD, zero_comp, zero_add, inr_bd_p_f]

/-- **The U-turn kernel sequence** `0 → K → U_a ⊕ U_b → W' → 0`, Kar degreewise split. -/
def split : KarSplit (pK Z X) (bd Z X).p (pW Z X) (kK Z X) (jj Z X) where
  t := tS Z X
  s := sS Z X
  t_kar := t_kar Z X
  s_kar := s_kar Z X
  it := it Z X
  sq := sq Z X
  total := total Z X

end UTurn

end

end HSFormal.LTheory

end

end _Consolidated_007

-- Source: HSFormal.LTheory.Model.UnionRelLadder
section _Consolidated_008

@[expose] public section

/-!
# The U-turn: the two rows of the `λ`-ladder

For the U-turn null-cobordism `W' = Cone(w)` of `Model/UnionRelTurn.lean` with kernel
`K = Cone(v)` (`Model/UnionRelSplit.lean`):

* `UTurn.splitK`: the Kar degreewise split sequence `0 → D_X → K → B' → 0`, `B' = Cone(v_B)`;
* `UTurn.splitW`: the Kar degreewise split sequence `0 → D_Z → W' → Cone(j_X) → 0`;
* `UTurn.isKarEquiv_c`: the comparison `c : Cone(j_Z) ⟶ B'`, `c = ((1, -1), (1, 0))`, is a Kar
  homotopy equivalence (inverse `c' = (-pr₂, pr₁ - j_Z pr₂)`).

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

section StarBiprod

variable {A A' : V}

omit [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma star_biprod_fst_inl : J.star (biprod.fst : A ⊞ A' ⟶ A) ≫ J.star biprod.inl = 𝟙 _ := by
  rw [← J.star_comp, biprod.inl_fst, J.star_id]

omit [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma star_biprod_fst_inr : J.star (biprod.fst : A ⊞ A' ⟶ A) ≫ J.star biprod.inr = 0 := by
  rw [← J.star_comp, biprod.inr_fst, J.star_zero]

omit [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma star_biprod_snd_inl : J.star (biprod.snd : A ⊞ A' ⟶ A') ≫ J.star biprod.inl = 0 := by
  rw [← J.star_comp, biprod.inl_snd, J.star_zero]

omit [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma star_biprod_snd_inr : J.star (biprod.snd : A ⊞ A' ⟶ A') ≫ J.star biprod.inr = 𝟙 _ := by
  rw [← J.star_comp, biprod.inr_snd, J.star_id]

omit [HasBinaryBiproducts V] [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc]
lemma star_comp_star {A₁ A₂ A₃ : V} (f : A₁ ⟶ A₂) (g : A₂ ⟶ A₃) :
    J.star g ≫ J.star f = J.star (f ≫ g) := (J.star_comp f g).symm

omit [HasFiniteBiproducts V] [Linear ℚ V] in
/-- Maps out of a biproduct are determined on the dual summands `fst^*`, `snd^*`. -/
lemma biprod_ext_star {T : V} {f g : A ⊞ A' ⟶ T}
    (h₁ : J.star biprod.fst ≫ f = J.star biprod.fst ≫ g)
    (h₂ : J.star biprod.snd ≫ f = J.star biprod.snd ≫ g) : f = g := by
  have e (x : A ⊞ A' ⟶ T) : x = J.star biprod.inl ≫ J.star biprod.fst ≫ x +
      J.star biprod.inr ≫ J.star biprod.snd ≫ x := by
    rw [← assoc, ← assoc, ← J.star_comp, ← J.star_comp, ← add_comp, ← J.star_add,
      biprod.total, J.star_id, id_comp]
  rw [e f, e g, h₁, h₂]

end StarBiprod

namespace UTurn

open _root_.HSFormal.LTheory.Union

variable {B : SymPoincare J N} {b : ∀ r, BinaryBicone (B.C.X r) (B.C.X r)} (Z : PairOn B.neg)
  (X : PairOn (Q b))

/-! ### `0 → D_X → K → B' → 0` -/

variable (b) in
/-- `B' = Cone(v_B)`. -/
abbrev Bc : ChainComplex V ℤ := cone (vB b Z)

variable (b) in
/-- The idempotent of `B'`. -/
abbrev pBc : Bc b Z ⟶ Bc b Z := coneMap (Q b).p (pSB Z) (vB_comm Z)

/-- `D_X ⟶ K`. -/
def iK : X.D ⟶ K Z X := X.pD ≫ sumInl (bK Z X) ≫ inr (v Z X)

omit [Linear ℚ V] in
lemma v_sumSnd : v Z X ≫ sumSnd (bK Z X) = vB b Z := by simp [v, add_comp]

omit [Linear ℚ V] in
lemma qK_comm : (Q b).p ≫ vB b Z = v Z X ≫ sumSnd (bK Z X) ≫ pSB Z := by
  rw [← assoc, v_sumSnd, vB_comm]

/-- `K ⟶ B'`. -/
def qK : K Z X ⟶ Bc b Z := coneMap (Q b).p (sumSnd (bK Z X) ≫ pSB Z) (qK_comm Z X)

/-- The retraction `K ⟶ D_X`. -/
def tK (n : ℤ) : (K Z X).X n ⟶ X.D.X n :=
  sndX (v Z X) n ≫ (sumFst (bK Z X)).f n ≫ X.pD.f n

/-- The section `B' ⟶ K`. -/
def sK (n : ℤ) : (Bc b Z).X n ⟶ (K Z X).X n :=
  fstX (vB b Z) n (n - 1) (down_rel_pred n) ≫ (Q b).p.f (n - 1) ≫
      inlX (v Z X) (n - 1) n (down_rel_pred n) +
    sndX (vB b Z) n ≫ (pSB Z).f n ≫ (sumInr (bK Z X)).f n ≫ inrX (v Z X) n

omit [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma pSB_idem_f (n : ℤ) : (pSB Z).f n ≫ (pSB Z).f n = (pSB Z).f n := by
  apply biprod.hom_ext' <;> simp [pSB]

/-- **The kernel sequence** `0 → D_X → K → B' → 0`. -/
def splitK : KarSplit X.pD (pK Z X) (pBc b Z) (iK Z X) (qK Z X) where
  t := tK Z X
  s := sK Z X
  t_kar n := by simp [tK, pSK]
  s_kar n := by
    apply ext_from_X (vB b Z) (n - 1) n (down_rel_pred n)
    · simp [sK]
    · simp [sK, pSK]
  it n := by simp [iK, tK]
  sq n := by
    apply ext_from_X (vB b Z) (n - 1) n (down_rel_pred n)
    · simp [sK, qK]
    · simp [sK, qK]
  total n := by
    apply ext_from_X (v Z X) (n - 1) n (down_rel_pred n)
    · simp [tK, iK, qK, sK]
    · simp only [tK, iK, qK, sK, comp_f, comp_add, assoc, inrX_sndX_assoc,
        inrX_coneMap_f_assoc, inrX_coneMap_f, inrX_fstX_assoc, zero_comp]
      apply biprod.hom_ext' <;> simp [pSK]

/-! ### `0 → D_Z → W' → Cone(j_X) → 0` -/

/-- The idempotent of `Cone(j_X)`. -/
abbrev pcX : cone X.j ⟶ cone X.j :=
  coneMap (Q b).p X.pD (comm_of_kar (Q b).p_idem X.pD_idem X.j_kar)

/-- `D_Z ⟶ W'`. -/
def ιZk : Z.D ⟶ W' Z X := Z.pD ≫ ιZ Z X

omit [Linear ℚ V] in
lemma πW_comm : (Q b).p ≫ X.j = w Z X ≫ sumFst (bW Z X) ≫ X.pD := by
  have h : (Q b).p ≫ X.j = X.j := X.p_comp_j
  simp [w, add_comp, β_eq, h, X.j_comp_pD]

/-- `W' ⟶ Cone(j_X)`. -/
def πW : W' Z X ⟶ cone X.j := coneMap (Q b).p (sumFst (bW Z X) ≫ X.pD) (πW_comm Z X)

/-- The retraction `W' ⟶ D_Z`. -/
def tW (n : ℤ) : (W' Z X).X n ⟶ Z.D.X n := sndX (w Z X) n ≫ (sumSnd (bW Z X)).f n ≫ Z.pD.f n

/-- The section `Cone(j_X) ⟶ W'`. -/
def sWc (n : ℤ) : (cone X.j).X n ⟶ (W' Z X).X n :=
  fstX X.j n (n - 1) (down_rel_pred n) ≫ (Q b).p.f (n - 1) ≫
      inlX (w Z X) (n - 1) n (down_rel_pred n) +
    sndX X.j n ≫ X.pD.f n ≫ (sumInl (bW Z X)).f n ≫ inrX (w Z X) n

/-- **The `D_Z`-sequence** `0 → D_Z → W' → Cone(j_X) → 0`. -/
def splitW : KarSplit Z.pD (pW Z X) (pcX X) (ιZk Z X) (πW Z X) where
  t := tW Z X
  s := sWc Z X
  t_kar n := by simp [tW, pSW]
  s_kar n := by
    apply ext_from_X X.j (n - 1) n (down_rel_pred n)
    · simp [sWc]
    · simp [sWc, pSW]
  it n := by simp [ιZk, tW]
  sq n := by
    apply ext_from_X X.j (n - 1) n (down_rel_pred n)
    · simp [sWc, πW]
    · simp [sWc, πW]
  total n := by
    apply ext_from_X (w Z X) (n - 1) n (down_rel_pred n)
    · simp [tW, ιZk, πW, sWc]
    · simp only [tW, ιZk, πW, sWc, comp_f, comp_add, assoc, inrX_sndX_assoc,
        inrX_coneMap_f_assoc, inrX_coneMap_f, inrX_fstX_assoc, zero_comp]
      apply biprod.hom_ext' <;> simp [pSW]

/-! ### The comparison `c : Cone(j_Z) ⟶ B'` -/

variable (b) in
/-- `c₀ = (1, -1) : C_B ⟶ C_Q`. -/
def c₀ : B.C ⟶ (Q b).C := (sumInl b - sumInr b) ≫ (Q b).p

/-- `c₁ = (1, 0) : D_Z ⟶ D_Z ⊕ C_B`. -/
def c₁ : Z.D ⟶ SB Z := Z.pD ≫ sumInl (bB Z)

omit [HasFiniteBiproducts V] [Linear ℚ V] in
lemma c_comm : c₀ b ≫ vB b Z = Z.j ≫ c₁ Z := by
  have h : B.p ≫ Z.j = Z.j := Z.p_comp_j
  rw [c₀, assoc, vB_comm, ← assoc]
  simp [vB, fstQ, cJ, kZ, pSB, c₁, add_comp, comp_add, sub_comp]

/-- **The comparison** `c : Cone(j_Z) ⟶ B'`. -/
def c : cone Z.j ⟶ Bc b Z := coneMap (c₀ b) (c₁ Z) (c_comm Z)

variable (b) in
/-- `c'₀ = -pr₂ : C_Q ⟶ C_B`. -/
def c'₀ : (Q b).C ⟶ B.C := -(sumSnd b ≫ B.p)

/-- `c'₁ = pr₁ - j_Z pr₂ : D_Z ⊕ C_B ⟶ D_Z`. -/
def c'₁ : SB Z ⟶ Z.D := sumFst (bB Z) ≫ Z.pD - sumSnd (bB Z) ≫ kZ Z

omit [HasFiniteBiproducts V] [Linear ℚ V] in
lemma c'_comm : c'₀ b ≫ Z.j = vB b Z ≫ c'₁ Z := by
  have h : B.p ≫ Z.j = Z.j := Z.p_comp_j
  simp [vB, fstQ, cJ, kZ, c'₀, c'₁, add_comp, comp_sub, Z.j_comp_pD,
    h]

/-- The inverse comparison `c' : B' ⟶ Cone(j_Z)`. -/
def c' : Bc b Z ⟶ cone Z.j := coneMap (c'₀ b) (c'₁ Z) (c'_comm Z)

/-- The idempotent of `Cone(j_Z)`. -/
abbrev pcZ : cone Z.j ⟶ cone Z.j :=
  coneMap B.neg.p Z.pD (comm_of_kar B.neg.p_idem Z.pD_idem Z.j_kar)

omit [HasFiniteBiproducts V] [Linear ℚ V] in
lemma c_c' : c Z (b := b) ≫ c' Z = pcZ Z := by
  rw [c, c', coneMap_comp]
  apply coneMap_ext'
  · simp [c₀, c'₀, SymPoincare.neg, sub_comp, add_comp, comp_add]
  · simp [c₁, c'₁, comp_sub]

omit [HasFiniteBiproducts V] [Linear ℚ V] in
lemma c'_kar : pBc b Z ≫ c' Z ≫ pcZ Z = c' Z := by
  rw [c', coneMap_comp, coneMap_comp]
  apply coneMap_ext'
  · simp [c'₀, SymPoincare.neg, add_comp]
  · ext n : 1
    apply biprod.hom_ext' <;> simp [c'₁, pSB, comp_sub, sub_comp]

omit [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma vB_f_fst (m : ℤ) : (vB b Z).f m ≫ (biprod.fst : (SB Z).X m ⟶ _) =
    (sumFst b).f m ≫ (kZ Z).f m := by
  simp [vB, fstQ, add_comp]

omit [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma vB_f_snd (m : ℤ) : (vB b Z).f m ≫ (biprod.snd : (SB Z).X m ⟶ _) =
    (sumFst b).f m ≫ B.p.f m + (sumSnd b).f m ≫ B.p.f m := by
  simp [vB, cJ, add_comp]

omit [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma inl_vB_f (m : ℤ) : (b m).inl ≫ (vB b Z).f m =
    (kZ Z).f m ≫ (biprod.inl : _ ⟶ (SB Z).X m) + B.p.f m ≫ biprod.inr := by
  simp [vB, fstQ, cJ, add_comp, comp_add]

variable (b) in
/-- The null-homotopy `(x, e, c) ↦ ((c, 0), 0)` of `p - c c'`. -/
def hB (a a' : ℤ) (h : (ComplexShape.down ℤ).Rel a' a) : (Bc b Z).X a ⟶ (Bc b Z).X a' :=
  sndX (vB b Z) a ≫ (sumSnd (bB Z)).f a ≫ B.p.f a ≫ (sumInl b).f a ≫ inlX (vB b Z) a a' h

omit [HasFiniteBiproducts V] [Linear ℚ V] in
lemma c'_c_add (n : ℤ) : (c' Z ≫ c Z).f n + (Homotopy.nullHomotopicMap' (hB b Z)).f n =
    (pBc b Z).f n := by
  rw [Homotopy.nullHomotopicMap'_f (down_rel_succ n) (down_rel_pred n)]
  apply ext_from_X (vB b Z) (n - 1) n (down_rel_pred n)
  · simp [c, c', hB, homotopyCofiber_d,
      inlX_d_assoc (vB b Z) n (n - 1) (n - 1 - 1) (down_rel_pred n) (down_rel_pred (n - 1)),
      c₀, c'₀, add_comp, comp_add, sub_comp]
    abel
  · simp [c, c', hB, homotopyCofiber_d,
      inlX_d (vB b Z) (n + 1) n (n - 1) (down_rel_succ n) (down_rel_pred n),
      c₁, c'₁, pSB, add_comp, comp_add, sub_comp]
    abel

/-- `c' c ≃ p_{B'}`. -/
def c'cHomotopy : Homotopy (c' Z ≫ c Z) (pBc b Z) :=
  (homotopyCongr ((Homotopy.refl (c' Z ≫ c Z)).add (Homotopy.nullHomotopy' (hB b Z)))
    (by ext n; exact c'_c_add Z n) (add_zero _)).symm

omit [HasFiniteBiproducts V] [Linear ℚ V] in
/-- **`c : Cone(j_Z) ⟶ B'` is a Kar equivalence.** -/
lemma isKarEquiv_c : IsKarEquiv (pcZ Z) (pBc b Z) (c Z) :=
  ⟨c' Z, c'_kar Z, ⟨c'cHomotopy Z⟩, ⟨Homotopy.ofEq (c_c' Z)⟩⟩

/-! ### The middle map `λ = t^* φᵀ_∂ j : K^{N+1-*} ⟶ W'` -/

omit [HasFiniteBiproducts V] [Linear ℚ V] in
lemma pSK_idem : pSK Z X ≫ pSK Z X = pSK Z X := by
  ext n : 1
  apply biprod.hom_ext'
  · simp [pSK]
  · apply biprod.hom_ext' <;> simp [pSK, pSB]

omit [Linear ℚ V] in
lemma pK_idem : pK Z X ≫ pK Z X = pK Z X := coneMap_idem _ (Q b).p_idem (pSK_idem Z X)

/-- **The middle map** `λ = t^* φᵀ_∂ j : K^{N+1-*} ⟶ W'`. -/
def lamT : dualComplex J (N + 1) (K Z X) ⟶ W' Z X :=
  (split Z X).lam (pK_idem Z X) (bd Z X).p_idem (phiD Z X) (jj_phiD_jj Z X)

lemma lamT_f (r : ℤ) : (lamT Z X).f r =
    J.star (tS Z X (N + 1 - r)) ≫ (phiD Z X).f r ≫ (jj Z X).f r := rfl

/-! #### The retraction `t` followed by `q_K` -/

lemma tS_qK_fstX (n k : ℤ) (h : (ComplexShape.down ℤ).Rel n k) :
    tS Z X n ≫ (qK Z X).f n ≫ fstX (vB b Z) n k h =
      -((sumSnd (bb Z X)).f n ≫ fstX (ub X) n k h ≫ (Q b).p.f k) := by
  obtain rfl : k = n - 1 := by simp at h; omega
  simp [tS, ta, tb, qK]
  abel

lemma tS_qK_sndX_fst (n : ℤ) :
    tS Z X n ≫ (qK Z X).f n ≫ sndX (vB b Z) n ≫ (biprod.fst : (SB Z).X n ⟶ _) =
      -((sumFst (bb Z X)).f n ≫ sndX (ua Z X) n ≫ (sumSnd (Glue.bS X (uturn b Z))).f n ≫
        (sndD Z).f n ≫ Z.pD.f n) -
      (sumSnd (bb Z X)).f n ≫ sndX (ub X) n ≫ (sumSnd (Glue.bS X (cyl b))).f n ≫ B.p.f n ≫
        (kZ Z).f n := by
  simp [tS, ta, tb, qK, pSB, comp_add, add_comp]
  abel

lemma tS_qK_sndX_snd (n : ℤ) :
    tS Z X n ≫ (qK Z X).f n ≫ sndX (vB b Z) n ≫ (biprod.snd : (SB Z).X n ⟶ _) =
      -((sumSnd (bb Z X)).f n ≫ sndX (ub X) n ≫ (sumSnd (Glue.bS X (cyl b))).f n ≫ B.p.f n) := by
  simp [tS, ta, tb, qK, pSB, comp_add, add_comp]

/-! #### Reading `φᵀ_∂` -/

lemma star_fst_phiD_jj (r : ℤ) :
    J.star ((sumFst (bb Z X)).f (N + 1 - r)) ≫ (phiD Z X).f r ≫ (jj Z X).f r =
      (phiT X (uturn b Z)).f r ≫ (fa Z X).f r := by
  simp only [phiD, sub_f_apply, comp_f, dualHom_f, sub_comp, comp_sub, assoc, inl_jj_f, inr_jj_f,
    star_sumFst_sumInl_assoc, star_sumFst_sumInr_assoc, zero_comp, sub_zero]

lemma star_snd_phiD_jj (r : ℤ) :
    J.star ((sumSnd (bb Z X)).f (N + 1 - r)) ≫ (phiD Z X).f r ≫ (jj Z X).f r =
      -((phiT X (cyl b)).f r ≫ (fb Z X).f r) := by
  simp only [phiD, sub_f_apply, comp_f, dualHom_f, sub_comp, comp_sub, assoc, inl_jj_f, inr_jj_f,
    star_sumSnd_sumInl_assoc, star_sumSnd_sumInr_assoc, zero_comp, zero_sub]

omit [Linear ℚ V] in
@[reassoc]
lemma star_sndD_relTop_fold (r : ℤ) :
    J.star ((sndD Z).f (N + 1 - r)) ≫ relTop (uturn b Z).δφ r ≫ (fold Z).f r =
      -relTop Z.δφ r := by
  simp only [relTop, assoc]
  erw [star_f_XIsoOfEq_assoc (sndD Z) (by omega : N + 1 - r = N - (r - 1))]
  simp [uturn, PairSum.δφ_hom, sndD, Double.Xn_δφ_hom, Double.δφ_pD]

@[reassoc]
lemma star_sndX_phiT_fa (r : ℤ) :
    J.star ((sumSnd (Glue.bS X (uturn b Z))).f (N + 1 - r)) ≫
      J.star (sndX (ua Z X) (N + 1 - r)) ≫ (phiT X (uturn b Z)).f r ≫ (fa Z X).f r =
        relTop (uturn b Z).δφ r ≫ (fold Z).f r ≫ (ιZ Z X).f r := by
  rw [reassoc_of% (star_sndX_phiT X (uturn b Z) r), ιY_f_fa_f]

@[reassoc]
lemma star_sndX_phiT_cyl (r : ℤ) :
    J.star ((sumSnd (Glue.bS X (cyl b))).f (N + 1 - r)) ≫
      J.star (sndX (ub X) (N + 1 - r)) ≫ (phiT X (cyl b)).f r = 0 := by
  rw [star_sndX_phiT X (cyl b) r]
  simp [relTop, cyl_δφ_hom]

@[reassoc]
lemma star_fstX_phiT_fb (r : ℤ) :
    J.star (fstX (ub X) (N + 1 - r) (N - r) (down_rel_sub N r)) ≫ (phiT X (cyl b)).f r ≫
      (fb Z X).f r = r.negOnePow • ((Q b).φ.f r ≫ (cJ b).f r ≫ (kZ Z).f r ≫ (ιZ Z X).f r) := by
  rw [reassoc_of% (star_fstX_phiT X (cyl b) r)]
  have h : (Glue.ιY (σ (Q b)) X (cyl b)).f r ≫ (fb Z X).f r = (kZ Z).f r ≫ (ιZ Z X).f r := by
    rw [← comp_f, ιY_fb, comp_f]
  simp [Linear.units_smul_comp, h, cyl_j]

omit [HasBinaryBiproducts V] [HasFiniteBiproducts V] [Linear ℚ V] in
lemma Qφ_cJ (r : ℤ) : (Q b).φ.f r ≫ (cJ b).f r =
    (J.star ((sumInl b).f (N - r)) - J.star ((sumInr b).f (N - r))) ≫ B.φ.f r := by
  have hφ (m : ℤ) : B.φ.f m ≫ B.p.f m = B.φ.f m := by rw [← comp_f, B.φ_comp_p]
  simp [cJ, add_comp, comp_add, sub_comp, hφ]
  abel

/-! #### The left square -/

omit [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma c₁_f_fst (n : ℤ) : (c₁ Z).f n ≫ (biprod.fst : (SB Z).X n ⟶ _) = Z.pD.f n := by simp [c₁]

omit [HasFiniteBiproducts V] [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma c₁_f_snd (n : ℤ) : (c₁ Z).f n ≫ (biprod.snd : (SB Z).X n ⟶ _) = 0 := by simp [c₁]

omit [Linear ℚ V] [HasFiniteBiproducts V] in
lemma relTop_pD (r : ℤ) : relTop Z.δφ r ≫ Z.pD.f r = relTop Z.δφ r := by
  simp only [relTop, assoc, Double.δφ_pD]

/-- The left map `l = c^* Ψ_Z : B'^{N+1-*} ⟶ D_Z`. -/
def lL : dualComplex J (N + 1) (Bc b Z) ⟶ Z.D := dualHom J (N + 1) (c Z) ≫ relDuality Z.δφ

lemma left_square : dualHom J (N + 1) (qK Z X) ≫ lamT Z X = lL Z ≫ ιZk Z X := by
  ext r
  have hr : (ComplexShape.down ℤ).Rel (N + 1 - r) (N - r) := down_rel_sub N r
  simp only [comp_f, dualHom_f, lamT_f, lL, assoc]
  apply cone.ext_star (J := J) (vB b Z) (N + 1 - r) (N - r) hr
  · rw [star_comp_star_assoc, star_comp_star_assoc, tS_qK_fstX Z X _ _ hr,
      star_comp_star_assoc, c, coneMap_f_fstX, J.star_neg, neg_comp, J.star_comp, J.star_comp,
      assoc, assoc, star_snd_phiD_jj, comp_neg, comp_neg, neg_neg, star_fstX_phiT_fb,
      J.star_comp, assoc, relDuality_f]
    simp only [add_comp, comp_add, assoc, cone.star_fstX_inrX_assoc, cone.star_fstX_inlX_assoc,
      Linear.comp_units_smul, Linear.units_smul_comp, zero_comp, zero_add, reassoc_of% (Qφ_cJ (b := b))]
    have e : J.star ((c₀ b).f (N - r)) = J.star ((Q b).p.f (N - r)) ≫
        (J.star ((sumInl b).f (N - r)) - J.star ((sumInr b).f (N - r))) := by
      rw [c₀, comp_f, J.star_comp, sub_f_apply, J.star_sub]
    have hj : Z.j.f r ≫ Z.pD.f r = Z.j.f r := by rw [← comp_f, Z.j_comp_pD]
    rw [e]
    simp only [ιZk, SymPoincare.neg, comp_f, neg_f_apply, Int.negOnePow_succ, kZ,
      Units.neg_smul, neg_comp, comp_neg, smul_neg, neg_neg, assoc, reassoc_of% hj]
  · apply biprod_ext_star (J := J)
    · simp only [star_comp_star_assoc, assoc]
      rw [tS_qK_sndX_fst, c, coneMap_f_sndX_assoc, c₁_f_fst]
      simp only [J.star_sub, J.star_neg, J.star_comp, sub_comp, neg_comp, assoc,
        star_fst_phiD_jj, star_snd_phiD_jj, comp_neg, star_sndX_phiT_fa,
        star_sndX_phiT_cyl_assoc, star_sndD_relTop_fold_assoc, zero_comp, comp_zero, neg_zero,
        sub_zero, neg_neg, relDuality_f, add_comp, comp_add, cone.star_sndX_inrX_assoc,
        cone.star_sndX_inlX_assoc, Linear.comp_units_smul, Linear.units_smul_comp, smul_zero,
        add_zero, ιZk, comp_f, reassoc_of% (relTop_pD Z r)]
    · simp only [star_comp_star_assoc, assoc]
      rw [tS_qK_sndX_snd, c, coneMap_f_sndX_assoc, c₁_f_snd]
      simp only [J.star_neg, J.star_comp, neg_comp, assoc,
        star_snd_phiD_jj, comp_neg, star_sndX_phiT_cyl_assoc, zero_comp,
        comp_zero, neg_zero, J.star_zero]

/-! #### The right square -/

/-- The right map `TΨ_X : D_X^{N+1-*} ⟶ Cone(j_X)`. -/
abbrev TΨ : dualComplex J (N + 1) X.D ⟶ cone X.j := transposeHom J (N + 1) (relDuality X.δφ)

omit [Linear ℚ V] in
lemma fa_πW : fa Z X ≫ πW Z X = π X (uturn b Z) := by
  rw [fa, πW, π, coneMap_comp]
  apply coneMap_ext'
  · exact (Q b).p_idem
  · simp [na, add_comp]

lemma fb_πW : fb Z X ≫ πW Z X = π X (cyl b) := by
  rw [fb, πW, π, coneMap_comp]
  apply coneMap_ext'
  · exact (Q b).p_idem
  · simp [nb, add_comp]

lemma phiD_jj_πW : phiD Z X ≫ jj Z X ≫ πW Z X =
    dualHom J (N + 1) (Glue.ιW (σ (Q b)) X (uturn b Z) ≫ sumInl (bb Z X) -
      Glue.ιW (σ (Q b)) X (cyl b) ≫ sumInr (bb Z X)) ≫ TΨ X := by
  simp only [phiD, assoc, inl_jj_assoc, inr_jj_assoc, fa_πW, fb_πW, phiT_comp_π,
    sub_eq_add_neg, dualHom_add, dualHom_neg, dualHom_comp, add_comp, neg_comp]

lemma ιW_tS (m : ℤ) : (Glue.ιW (σ (Q b)) X (uturn b Z) ≫ sumInl (bb Z X) -
    Glue.ιW (σ (Q b)) X (cyl b) ≫ sumInr (bb Z X)).f m ≫ tS Z X m = (iK Z X).f m := by
  simp [tS, ta, tb, iK, sub_comp, Glue.ιW]

lemma right_square : dualHom J (N + 1) (iK Z X) ≫ TΨ X = lamT Z X ≫ πW Z X := by
  ext r
  simp only [comp_f, lamT_f, dualHom_f, assoc]
  rw [← comp_f (jj Z X) (πW Z X), ← comp_f (phiD Z X), phiD_jj_πW, comp_f, dualHom_f,
    star_comp_star_assoc, ιW_tS]

end UTurn

end

end HSFormal.LTheory

end

end _Consolidated_008

-- Source: HSFormal.LTheory.Model.UnionRelNull
section _Consolidated_009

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
  simp [iK, pSK]

omit [Linear ℚ V] in
lemma qK_kar : pK Z X ≫ qK Z X ≫ pBc b Z = qK Z X := by
  rw [qK, coneMap_comp, coneMap_comp]
  apply coneMap_ext'
  · simp
  · ext n : 1
    apply biprod.hom_ext'
    · simp [pSK]
    · apply biprod.hom_ext' <;> simp [pSK, pSB]

omit [Linear ℚ V] in
lemma ιZk_kar : Z.pD ≫ ιZk Z X ≫ pW Z X = ιZk Z X := by
  ext n
  simp [ιZk, pSW]

omit [Linear ℚ V] in
lemma πW_kar : pW Z X ≫ πW Z X ≫ pcX X = πW Z X := by
  rw [πW, coneMap_comp, coneMap_comp]
  apply coneMap_ext'
  · simp
  · ext n : 1
    apply biprod.hom_ext' <;> simp [pSW]

omit [HasFiniteBiproducts V] [Linear ℚ V] in
lemma c_kar : pcZ Z ≫ c Z ≫ pBc b Z = c Z := by
  rw [c, coneMap_comp, coneMap_comp]
  apply coneMap_ext'
  · simp [c₀, SymPoincare.neg]
  · ext n : 1
    simp [c₁, pSB]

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
  · simp
  · ext n : 1
    apply biprod.hom_ext'
    · simp [pSK, nka, Glue.pS]
    · apply biprod.hom_ext' <;> simp [pSK, pSB, nka, Glue.pS, mB, inrD, comp_sub, sub_comp]
      all_goals rfl

lemma pK_kK_kar_b : pK Z X ≫ kb Z X ≫ Glue.pU (σ (Q b)) X (cyl b) = kb Z X := by
  rw [kb, coneMap_comp, coneMap_comp]
  apply coneMap_ext'
  · simp [add_comp, comp_add]
    abel
  · ext n : 1
    apply biprod.hom_ext'
    · simp [pSK, nkb, Glue.pS]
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
    (by simp [phiD, sub_eq_add_neg])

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
  simp [pSW, X.support r (by omega), Z.support r (by omega)]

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
  δφ_kar r r' := by simp [Homotopy.ofEq]
  symm := by
    rw [IsSymmHomotopy, transposeHomotopy_hom]
    funext a b
    simp [Homotopy.ofEq, transposeHomFamily]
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

end _Consolidated_009

-- Source: HSFormal.LTheory.Model.UnionRelSum
section _Consolidated_010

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
lemma Qp_fst : (Q (bQ B)).p ≫ sumFst (bQ B) = sumFst (bQ B) ≫ B.p := by simp

omit [HasFiniteBiproducts V] in
lemma Qp_snd : (Q (bQ B)).p ≫ sumSnd (bQ B) = sumSnd (bQ B) ≫ B.p := by simp [SymPoincare.neg]

omit [HasFiniteBiproducts V] in
lemma inl_Qp : sumInl (bQ B) ≫ (Q (bQ B)).p = B.p ≫ sumInl (bQ B) := by simp

omit [HasFiniteBiproducts V] in
lemma inr_Qp : sumInr (bQ B) ≫ (Q (bQ B)).p = B.p ≫ sumInr (bQ B) := by simp [SymPoincare.neg]

lemma comm₁ : sumFst (bQ B) ≫ u₁ Y Z = uL Y Y₂ Z ≫ π₁ Y Y₂ Z := by
  simp only [Glue.u, π₁, Glue.β, comp_add, add_comp, assoc, sumInl_sumFst_assoc,
    sumInl_sumSnd_assoc, sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero,
    add_zero, zero_add, Glue.jY]
  rw [← assoc (σ B).ιB, ← assoc (σ (Q (bQ B))).ιB]
  simp [Union.σ, BdSplit.ofRight, XS, PairOn.sum, PairSum.j, uturn, add_comp, reassoc_of% (Qp_fst (B := B))]

lemma comm₂ : sumSnd (bQ B) ≫ u₂ Y₂ Z = uL Y Y₂ Z ≫ π₂ Y Y₂ Z := by
  simp only [Glue.u, π₂, Glue.β, comp_add, add_comp, assoc, sumInl_sumFst_assoc,
    sumInl_sumSnd_assoc, sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero,
    add_zero, zero_add, Glue.jY]
  rw [← assoc (σ B.neg).ιB, ← assoc (σ (Q (bQ B))).ιB]
  simp [Union.σ, BdSplit.ofRight, XS, PairOn.sum, PairSum.j, uturn, add_comp, reassoc_of% (Qp_snd (B := B))]

lemma comm₁' : sumInl (bQ B) ≫ uL Y Y₂ Z = u₁ Y Z ≫ ι₁ Y Y₂ Z := by
  simp only [Glue.u, ι₁, Glue.β, comp_add, add_comp, assoc, sumInl_sumFst_assoc,
    sumInl_sumSnd_assoc, sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero,
    add_zero, zero_add, Glue.jY]
  simp [Union.σ, BdSplit.ofRight, XS, PairOn.sum, PairSum.j, uturn, add_comp]

lemma comm₂' : sumInr (bQ B) ≫ uL Y Y₂ Z = u₂ Y₂ Z ≫ ι₂ Y Y₂ Z := by
  simp only [Glue.u, ι₂, Glue.β, comp_add, add_comp, assoc, sumInl_sumFst_assoc,
    sumInl_sumSnd_assoc, sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero,
    add_zero, zero_add, Glue.jY]
  simp [Union.σ, BdSplit.ofRight, XS, PairOn.sum, PairSum.j, uturn, add_comp]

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
  · simp [E, Einv, e₁, e₂, f₁, f₂]
    rw [← assoc, ← assoc, ← add_comp, biprod.total, id_comp]
    erw [comp_id]
  · simp [E, Einv, e₁, e₂, f₁, f₂]
    rw [← assoc, ← assoc, ← add_comp, πι_total]
    erw [id_comp, comp_id]

lemma Einv_E : Einv Y Y₂ Z ≫ E Y Y₂ Z = 𝟙 _ := by
  ext n : 1
  apply biprod.hom_ext'
  · apply ext_from_X (u₁ Y Z) (n - 1) n (down_rel_pred n)
    · simp [E, Einv, e₁, e₂, f₁, f₂]
    · simp [E, Einv, e₁, e₂, f₁, f₂]
  · apply ext_from_X (u₂ Y₂ Z) (n - 1) n (down_rel_pred n)
    · simp [E, Einv, e₁, e₂, f₁, f₂]
    · simp [E, Einv, e₁, e₂, f₁, f₂]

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
  simp [π₁]

omit [Linear ℚ V] in
lemma ιW_e₂ : Glue.ιW (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z) ≫ e₂ Y Y₂ Z =
    sumSnd (bY Y Y₂) ≫ Glue.ιW (σ B.neg) Y₂ (Zn Z) := by
  rw [Glue.ιW, assoc, e₂, Glue.inr_coneMap, ← assoc, Glue.ιW]
  simp [π₂]

omit [Linear ℚ V] in
lemma ιY_e₁ : Glue.ιY (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z) ≫ e₁ Y Y₂ Z =
    sumFst (bZ Z) ≫ Glue.ιY (σ B) Y Z := by
  rw [Glue.ιY, assoc, e₁, Glue.inr_coneMap, ← assoc, Glue.ιY]
  simp [π₁]

omit [Linear ℚ V] in
lemma ιY_e₂ : Glue.ιY (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z) ≫ e₂ Y Y₂ Z =
    sumSnd (bZ Z) ≫ Glue.ιY (σ B.neg) Y₂ (Zn Z) := by
  rw [Glue.ιY, assoc, e₂, Glue.inr_coneMap, ← assoc, Glue.ιY]
  simp [π₂]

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
  simp [XS, PairOn.sum, PairSum.δφ_hom, uturn, SymPoincare.sum]

omit [Linear ℚ V] in
lemma Hns₁₂ (a b : ℤ) : (dualHom J N (e₁ Y Y₂ Z)).f a ≫
    (Glue.Hns (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).hom a b ≫ (e₂ Y Y₂ Z).f b = 0 := by
  rw [Glue.Hns_hom]
  simp only [HW_hom, HY_hom, G_hom, dualHom_f, comp_add, add_comp, assoc, dualHomotopy_hom,
    Linear.comp_units_smul, Linear.units_smul_comp, neg_f_apply, J.star_neg, neg_comp, comp_neg,
    star_e₁_star_ιW_assoc, star_e₁_star_ιY_assoc, star_e₁_star_K'_assoc, star_e₁_star_c'_assoc,
    ιW_f_e₂_f, ιY_f_e₂_f, β'_f_e₂_f, K'_e₂_f]
  simp [XS, PairOn.sum, PairSum.δφ_hom, uturn, SymPoincare.sum]

omit [Linear ℚ V] in
lemma Hns₂₁ (a b : ℤ) : (dualHom J N (e₂ Y Y₂ Z)).f a ≫
    (Glue.Hns (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).hom a b ≫ (e₁ Y Y₂ Z).f b = 0 := by
  rw [Glue.Hns_hom]
  simp only [HW_hom, HY_hom, G_hom, dualHom_f, comp_add, add_comp, assoc, dualHomotopy_hom,
    Linear.comp_units_smul, Linear.units_smul_comp, neg_f_apply, J.star_neg, neg_comp, comp_neg,
    star_e₂_star_ιW_assoc, star_e₂_star_ιY_assoc, star_e₂_star_K'_assoc, star_e₂_star_c'_assoc,
    ιW_f_e₁_f, ιY_f_e₁_f, β'_f_e₁_f, K'_e₁_f]
  simp [XS, PairOn.sum, PairSum.δφ_hom, uturn, SymPoincare.sum]

omit [Linear ℚ V] in
lemma Hns₂₂ (a b : ℤ) : (dualHom J N (e₂ Y Y₂ Z)).f a ≫
    (Glue.Hns (σ (Q (bQ B))) (XS Y Y₂) (uturn (bQ B) Z)).hom a b ≫ (e₂ Y Y₂ Z).f b =
      (Glue.Hns (σ B.neg) Y₂ (Zn Z)).hom a b := by
  rw [Glue.Hns_hom, Glue.Hns_hom]
  simp only [HW_hom, HY_hom, G_hom, dualHom_f, comp_add, add_comp, assoc, dualHomotopy_hom,
    Linear.comp_units_smul, Linear.units_smul_comp, neg_f_apply, J.star_neg, neg_comp, comp_neg,
    star_e₂_star_ιW_assoc, star_e₂_star_ιY_assoc, star_e₂_star_K'_assoc, star_e₂_star_c'_assoc,
    ιW_f_e₂_f, ιY_f_e₂_f, β'_f_e₂_f, K'_e₂_f]
  simp [XS, PairOn.sum, PairSum.δφ_hom, uturn, SymPoincare.sum]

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
  simp [transposeHomFamily]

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

end _Consolidated_010

-- Source: HSFormal.LTheory.Model.UnionRel
section _Consolidated_011

@[expose] public section

/-!
# The union relation (R)

**Relation (R)** of the concrete lower L-theory model (`UnionRel`, stated in
`Model/UnionRelStatement.lean`): for Poincaré pairs `Y`, `Y'` with boundary `B` and `Z` with
boundary `-B`,

  `[Y ∪ Z] - [Y' ∪ Z] = [Y ∪ -Y']`  in `Lconc A (N + 1)`.

Proof:
* (**U-turn**, `UTurn.cls_union_uturn_eq`, `Model/UnionRelNull.lean`) for a pair `X` on
  `B ⊕ -B`, the class `[X ∪ (Z ⊕ -Z)]` does not depend on `Z`: the U-turn
  `D_X ∪_{C_{B ⊕ B}} D_Z` is a null-cobordism of `(X ∪ (Z ⊕ -Z)) ⊕ -(X ∪ (B × I))`;
* (**sums**, `UnionSum.cls_union_sum`, `Model/UnionRelSum.lean`)
  `[(Y ⊕ Y₂) ∪ (Z ⊕ -Z)] = [Y ∪ Z] + [Y₂ ∪ -Z]`;
* (**doubles**, `Lconc.cls_union_neg_self`, `Model/UnionRelDouble.lean`) `[X ∪ -X] = 0`.

Hence `[Y ∪ Z] + [Y₂ ∪ -Z]` does not depend on `Z` (`unionRel_key`); with `Y₂ = -Y'` and
`Z := -Y'` this gives `[Y' ∪ Z] + [-Y' ∪ -Z] = 0` and `[Y ∪ Z] + [-Y' ∪ -Z] = [Y ∪ -Y']`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory

noncomputable section

attribute [local implicit_reducible] PairOn.toPair SymPair.neg SymPair.toPairOn PairOn.union PairOn.glue
  SymPair.closedOfIsZero IsStrictSymm PairOn.sum SymPoincare.HomotopyIsometry.cylinder

variable {A : InvCat} {N : ℤ} {B : SymPoincare A.inv N}

/-- `[Y ∪ Z] + [Y₂ ∪ -Z]` does not depend on `Z`. -/
theorem unionRel_key (Y : PairOn B) (Y₂ Z Z' : PairOn B.neg) :
    Lconc.cls (Y.union Z) + Lconc.cls (Y₂.union (UTurn.Zn Z)) =
      Lconc.cls (Y.union Z') + Lconc.cls (Y₂.union (UTurn.Zn Z')) := by
  rw [← UnionSum.cls_union_sum, ← UnionSum.cls_union_sum]
  exact UTurn.cls_union_uturn_eq Z Z' (UnionSum.XS Y Y₂)

/-- **Relation (R) for pairs on a fixed boundary**: `[Y ∪ Z] - [Y' ∪ Z] = [Y ∪ -Y']`. -/
theorem PairOn.unionRel (Y Y' : PairOn B) (Z : PairOn B.neg) :
    Lconc.cls (Y.union Z) - Lconc.cls (Y'.union Z) =
      Lconc.cls (Y.union Y'.toPair.neg.toPairOn) := by
  have h₁ := unionRel_key Y' Y'.toPair.neg.toPairOn Z Y'.toPair.neg.toPairOn
  have h₂ := unionRel_key Y Y'.toPair.neg.toPairOn Z Y'.toPair.neg.toPairOn
  have d₁ : Lconc.cls (Y'.union Y'.toPair.neg.toPairOn) = 0 := Lconc.cls_union_neg_self Y'
  have d₂ : Lconc.cls (Y'.toPair.neg.toPairOn.union (UTurn.Zn Y'.toPair.neg.toPairOn)) = 0 :=
    Lconc.cls_union_neg_self _
  rw [d₁, d₂, add_zero] at h₁
  rw [d₂, add_zero] at h₂
  rw [eq_sub_of_add_eq h₂, eq_neg_of_add_eq_zero_left h₁]
  abel

/-- **Relation (R)** (`UnionRel`): for `(N+1)`-dimensional Poincaré pairs `Y`, `Y'`, `Z` over `A`
with `∂Z = -∂Y = -∂Y'`, `[Y ∪ Z] - [Y' ∪ Z] = [Y ∪ -Y']` in `Lconc A (N + 1)`. -/
theorem unionRel (A : InvCat) (N : ℤ) : UnionRel A N := by
  intro Y Y' Z hYZ hY'Z hYY'
  rcases Y with ⟨bY, _, _, _, _, _, _, _, _, _, _⟩
  rcases Y' with ⟨bY', _, _, _, _, _, _, _, _, _, _⟩
  rcases Z with ⟨bZ, _, _, _, _, _, _, _, _, _, _⟩
  dsimp only at hYZ hY'Z hYY'
  subst hYZ
  have hB : bY' = bY := by
    rw [← SymPoincare.neg_neg bY', ← SymPoincare.neg_neg bY]
    exact congrArg SymPoincare.neg hY'Z.symm
  subst hB
  exact PairOn.unionRel _ _ _

end

end HSFormal.LTheory

end

end _Consolidated_011
