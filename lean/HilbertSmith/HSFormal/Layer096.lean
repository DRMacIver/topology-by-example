/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Layer074
public import HSFormal.Layer082
public import HSFormal.Layer087
public import HSFormal.Layer088

/-!
# `HSFormal.Layer096`

DAG-level consolidated bundle of 2 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HSFormal.LTheory.Model.LiftingPairLine
section _Consolidated_001

@[expose] public section

/-!
# Lifting pairs and the line transitions (lower L-theory model, module 16, end)

`blueprint/lower-L-construction.md` §3.2 ("Lifting pairs", "(L1)") and §6: the lifting pairs of
`LiftingPair.lean` connected to the transitions `⊗ ℝ` of the colimit model, for a Karoubi
filtration `F : U ⊂ A` and its iterates `F.czIter j : C_ℤ^{∘j} U ⊂ C_ℤ^{∘j} A`.

## Main results

* (1) **Existence after one transition** (`nonempty_liftingPair_sym`): for every closed
  `D : SymPoincare F.quot.inv (N + 1)` (any Kar complex) with `0 ≤ N + 1`, the transition image
  `D ⊗ ℝ = (CZ.lineData F.quot).sym D`, transported along
  `F.czQuotIso : (C_ℤ F).quot ≅ C_ℤ(A/U)`, has a lifting pair over `F.cz`.  Proof: the free
  model `freeSym D` (identity idempotent, support `[0, N + 2]`) is transported along
  `czQuotIso.inv` and `nonempty_liftingPair_of_isometric_free` is applied at `N + 1`.  The
  negative `-(D ⊗ ℝ)` then has the lifting pair `P.neg`.  At every level:
  `nonempty_liftingPairAt_succ j D` (lifting pairs at level `j` are `F.LiftingPairAt j D`,
  over `F.czIter j`, of `D.map (F.czIterQuotIso j).inv`).
* (2) **Compatibility with the transitions** (H2 at higher levels): for `P : F.LiftingPair D'`,
  `P.line` has `X = (CZ.lineData A).pair P.X` and is a lifting pair over `F.cz` of
  `-(D' ⊗ ℝ)` (quotient sign `t_N = -1`, `CZ.pair_toQuot`), and
  `line_bdCls : czSubIso_*(P.line.bdCls) = tensorLine P.bdCls` (boundary sign `s_N = +1`).
  `P.lineNeg = -(P.line)` is a lifting pair of `D' ⊗ ℝ` itself with
  `lineNeg_bdCls : czSubIso_*(P.lineNeg.bdCls) = -tensorLine P.bdCls`.  Level-`j` versions:
  `LiftingPairAt.line`, `line_bdClsAt`, `lineNeg`, `lineNeg_bdClsAt`, where
  `bdClsAt = (czIterSubIso j)_* bdCls ∈ Lconc (C_ℤ^{∘j} U) N`.
* (3) **Naturality**: `LiftingPairAt.map Φ` (for `Φ : FiltrationHom F F'`) with
  `map_bdClsAt : (P.map Φ).bdClsAt = (mapIter j Φ.sub)_* P.bdClsAt`, and the line construction
  commutes with it on boundary classes (`line_map_bdClsAt`, `lineNeg_map_bdClsAt`).
* Helpers: `LineData.symIsometry` (`P ≃ Q ⇒ P ⊗ ℝ ≃ Q ⊗ ℝ`),
  `SymPoincare.HomotopyIsometry.unmapSubIncl` (isometries are reflected by full subcategory
  inclusions), `SymPoincare.map_hom_inv`/`map_inv_hom` (strict isos).

## Sign bookkeeping for module 18 (`Bdry`) and the colimit transitions

The transitions of `Lmodel B m = colim_k Lconc (B.czIter k) (m + k)` are the **unsigned**
`Lconc.tensorLine`, on the `A/U` side and on the `U` side alike (both are `Lmodel` of some
`InvCat`, so a twist on the quotient side only is not available, and a uniform constant twist
`-tensorLine` cancels).  The two line signs are `s_N = +1` (`line_bdCls`) and `t_N = -1`
(`LiftingPair.line`), so a lifting pair `P` of `D` at level `j` gives the lifting pair
`P.lineNeg` of the transition image `D ⊗ ℝ` at level `j + 1` with boundary class
`-(P.bdClsAt ⊗ ℝ)` (`lineNeg_bdClsAt`).  Hence `σ_{j+1} = s t σ_j = -σ_j`, i.e. with `σ_0 = 1`
the boundary must be normalized by `σ_j = (-1)^j` (`sgnBdClsAt = (j : ℤ).negOnePow • bdClsAt`):

  `∂ (ι_k [D]) := ι_{k+1} (σ_{k+1} • [Y])`, `Y` the boundary of any lifting pair at level `k + 1`
  of `D ⊗ ℝ` (exists by `nonempty_liftingPairAt_succ` when `0 ≤ N + 1`, `N + 1 = dim D`),

and the normalized class commutes with the transitions on the nose (`lineNeg_sgnBdClsAt`:
`P.lineNeg.sgnBdClsAt = tensorLine P.sgnBdClsAt`); independence of the choices is module 17
(L2).  For a pair `X` with boundary in `U`, `X.liftingPairAt F hU` is a level-`0` lifting pair
of `X.toQuot` with `sgnBdClsAt = [X.bdLift]` and its `lineNeg` a level-`1` lifting pair of
`X.toQuot ⊗ ℝ` with `sgnBdClsAt = [X.bdLift] ⊗ ℝ` (`liftingPairAt_lineNeg_sgnBdClsAt`), so
`∂ ι_0 [X.toQuot] = ι_1 ([X.bdLift] ⊗ ℝ) = ι_0 [X.bdLift]`: **`bsign N = 1` for all `N`**.
(Equivalently the sign could be moved into degree-dependent transitions
`(-1)^M • tensorLine` on `Lconc _ M`, which would make `σ_j = 1`; not recommended.)

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex

noncomputable section

attribute [local implicit_reducible] InvCat.czIter

/-! ### Strict isomorphisms, full subcategories and the line -/

namespace SymPoincare

variable {A B : InvCat} {N : ℤ}

/-- Transport along a strict isomorphism and back is the identity. -/
@[simp]
lemma map_hom_inv (e : A ≅ B) (P : SymPoincare A.inv N) : (P.map e.hom).map e.inv = P := by
  change P.map (e.hom ≫ e.inv) = P
  rw [e.hom_inv_id]
  rfl

/-- Transport along a strict isomorphism and back is the identity. -/
@[simp]
lemma map_inv_hom (e : A ≅ B) (P : SymPoincare B.inv N) : (P.map e.inv).map e.hom = P := by
  change P.map (e.inv ≫ e.hom) = P
  rw [e.inv_hom_id]
  rfl

namespace HomotopyIsometry

/-- An isometry `e(P) ≃ Q` along a strict isomorphism `e` gives `P ≃ e⁻¹(Q)`. -/
def ofMapHom (e : A ≅ B) {P : SymPoincare A.inv N} {Q : SymPoincare B.inv N}
    (h : HomotopyIsometry (P.map e.hom) Q) : HomotopyIsometry P (Q.map e.inv) :=
  (HomotopyIsometry.ofEq' (map_hom_inv e P).symm).trans (h.map e.inv)

/-- **Isometries are reflected by the inclusion of a full subcategory.** -/
def unmapSubIncl {U : ObjectProperty A} [IsAdditiveSub U]
    {P Q : SymPoincare (A.sub U).inv N}
    (e : HomotopyIsometry (P.map (A.subIncl U)) (Q.map (A.subIncl U))) :
    HomotopyIsometry P Q where
  f := liftHom e.f
  g := liftHom e.g
  f_kar := HomologicalComplex.hom_ext _ _ fun r ↦ ObjectProperty.hom_ext _
    (congrArg (fun φ ↦ φ.f r) e.f_kar)
  g_kar := HomologicalComplex.hom_ext _ _ fun r ↦ ObjectProperty.hom_ext _
    (congrArg (fun φ ↦ φ.f r) e.g_kar)
  fg := liftHomotopy (homotopyCongr e.fg (by ext r; rfl) rfl)
  gf := liftHomotopy (homotopyCongr e.gf (by ext r; rfl) rfl)
  conj := liftHomotopy (homotopyCongr e.conj (by ext r; rfl) (by ext r; rfl))

end HomotopyIsometry

end SymPoincare

namespace LineData

variable {A B : InvCat} (L : LineData A B) {N : ℤ}

/-- **`P ⊗ ℝ` is functorial in homotopy isometries**: `P ≃ Q` gives `P ⊗ ℝ ≃ Q ⊗ ℝ`. -/
def symIsometry {P Q : SymPoincare A.inv N} (e : P.HomotopyIsometry Q) :
    (L.sym P).HomotopyIsometry (L.sym Q) where
  f := L.map e.f
  g := L.map e.g
  f_kar := by rw [sym_p, sym_p, ← map_comp, ← map_comp, e.f_kar]
  g_kar := by rw [sym_p, sym_p, ← map_comp, ← map_comp, e.g_kar]
  fg := homotopyCongr (L.htpy e.fg) (L.map_comp _ _) rfl
  gf := homotopyCongr (L.htpy e.gf) (L.map_comp _ _) rfl
  conj := homotopyCongr ((L.htpy e.conj).compLeft (L.θs N Q.C))
    (by simp only [sym_φ, assoc]; rw [θ_natural_assoc, map_comp, map_comp]) rfl

end LineData

/-! ### (1) Existence of lifting pairs after one transition -/

namespace KaroubiFiltration

variable {A : InvCat} (F : KaroubiFiltration A) {N : ℤ}

/-- The free model of `D ⊗ ℝ`, transported to `C_ℤ(A)/C_ℤ(U)`, is free on `[0, N + 2]`. -/
lemma freeSym_map_p_f (D : SymPoincare F.quot.inv (N + 1)) (r : ℤ) :
    ((((CZ.lineData F.quot).freeSym D).map F.czQuotIso.inv).p.f r) = 𝟙 _ := by
  simp only [SymPoincare.map_C, LineData.freeSym_C, Functor.mapHomologicalComplex_obj_X,
      LineData.freeSym_p, CategoryTheory.Functor.map_id, id_f]

theorem nonempty_liftingPair_sym (D : SymPoincare F.quot.inv (N + 1)) (hN : 0 ≤ N + 1) :
    Nonempty (F.cz.LiftingPair (((CZ.lineData F.quot).sym D).map F.czQuotIso.inv)) :=
  nonempty_liftingPair_of_isometric_free hN (fun r _ _ ↦ F.freeSym_map_p_f D r)
    (((CZ.lineData F.quot).freeSym D).map F.czQuotIso.inv).support
    ⟨((CZ.lineData F.quot).freeSymIsometry D).symm.map F.czQuotIso.inv⟩

end KaroubiFiltration

/-! ### (2) Compatibility with the transitions -/

namespace KaroubiFiltration.LiftingPair

variable {A : InvCat} {F : KaroubiFiltration A} {N : ℤ} {D' : SymPoincare F.quot.inv (N + 1)}
  (P : F.LiftingPair D')

/-- **H2 at the next level**: `X ⊗ ℝ` is a lifting pair over `C_ℤ F` of `-(D' ⊗ ℝ)`. -/
def line : F.cz.LiftingPair ((((CZ.lineData F.quot).sym D').neg).map F.czQuotIso.inv) where
  X := (CZ.lineData A).pair P.X
  mem := CZ.pair_bd_mem F P.X P.mem
  iso := SymPoincare.HomotopyIsometry.ofMapHom F.czQuotIso
    ((CZ.pair_toQuot F P.X P.mem).some.trans ((CZ.lineData F.quot).symIsometry P.iso).neg)

@[simp] lemma line_X : P.line.X = (CZ.lineData A).pair P.X := rfl

/-- The boundary of `P.line` is `P.bd ⊗ ℝ`, up to `czSubIso`. -/
def lineBdIsometry :
    P.line.bd.HomotopyIsometry (((CZ.lineData F.sub).sym P.bd).map F.czSubIso.inv) :=
  SymPoincare.HomotopyIsometry.unmapSubIncl ((CZ.lineHom F.incl).symMapIsometry P.bd)

lemma line_bdCls :
    Lconc.map F.czSubIso.hom P.line.bdCls = Lconc.tensorLine F.sub N P.bdCls := by
  rw [Lconc.map_cls, Lconc.tensorLine_cls,
    Lconc.cls_eq_of_isometry (P.lineBdIsometry.map F.czSubIso.hom), SymPoincare.map_inv_hom]

/-- `-(X ⊗ ℝ)` is a lifting pair of `D' ⊗ ℝ` itself (the transition image of `D'`). -/
def lineNeg : F.cz.LiftingPair (((CZ.lineData F.quot).sym D').map F.czQuotIso.inv) :=
  P.line.neg.ofIsometry (.ofEq' (by rw [SymPoincare.map_neg, SymPoincare.neg_neg]))

@[simp] lemma lineNeg_X : P.lineNeg.X = ((CZ.lineData A).pair P.X).neg := rfl

lemma lineNeg_bdCls :
    Lconc.map F.czSubIso.hom P.lineNeg.bdCls = -Lconc.tensorLine F.sub N P.bdCls := by
  change Lconc.map F.czSubIso.hom P.line.neg.bdCls = _
  rw [neg_bdCls, map_neg, line_bdCls]

end KaroubiFiltration.LiftingPair

/-! ### Iterates: lifting pairs at level `j` -/

namespace KaroubiFiltration

variable {A : InvCat} (F : KaroubiFiltration A) {N : ℤ}

/-- **A lifting pair at level `j`** of a closed `(N+1)`-complex `D` of `C_ℤ^{∘j}(A/U)`: a
lifting pair over `C_ℤ^{∘j} F` of the transport of `D` along
`F.czIterQuotIso j : (C_ℤ^{∘j} F).quot ≅ C_ℤ^{∘j}(A/U)`. -/
abbrev LiftingPairAt (j : ℕ) (D : SymPoincare (F.quot.czIter j).inv (N + 1)) :=
  (F.czIter j).LiftingPair (D.map (F.czIterQuotIso j).inv)

/-- **(L1) after one transition, at every level**: for a closed `(N+1)`-complex `D` of
`C_ℤ^{∘j}(A/U)` (any Kar complex) with `N + 1 ≥ 0`, its transition image `D ⊗ ℝ` has a lifting
pair at level `j + 1`. -/
theorem nonempty_liftingPairAt_succ (j : ℕ) (D : SymPoincare (F.quot.czIter j).inv (N + 1))
    (hN : 0 ≤ N + 1) :
    Nonempty (F.LiftingPairAt (j + 1) ((CZ.lineData (F.quot.czIter j)).sym D)) := by
  obtain ⟨P⟩ := (F.czIter j).nonempty_liftingPair_sym (D.map (F.czIterQuotIso j).inv) hN
  exact ⟨P.ofIsometry (((CZ.lineHom (F.czIterQuotIso j).inv).symMapIsometry D).map
    (F.czIter j).czQuotIso.inv)⟩

namespace LiftingPairAt

variable {F} {j : ℕ} {D : SymPoincare (F.quot.czIter j).inv (N + 1)} (P : F.LiftingPairAt j D)

/-- The boundary class at level `j`, in `Lconc (C_ℤ^{∘j} U) N`. -/
abbrev bdClsAt : Lconc (F.sub.czIter j) N := Lconc.map (F.czIterSubIso j).hom P.bdCls

/-- The sign-normalized boundary class `σ_j [Y] = (-1)^j [Y]` at level `j`. -/
abbrev sgnBdClsAt : Lconc (F.sub.czIter j) N := (j : ℤ).negOnePow • P.bdClsAt

/-- **Compatibility with the transitions at level `j`**: `X ⊗ ℝ` is a lifting pair at level
`j + 1` of `-(D ⊗ ℝ)`. -/
def line : F.LiftingPairAt (j + 1) ((CZ.lineData (F.quot.czIter j)).sym D).neg :=
  (LiftingPair.line P).ofIsometry
    ((((CZ.lineHom (F.czIterQuotIso j).inv).symMapIsometry D).neg.trans
      (.ofEq' (SymPoincare.map_neg _ _).symm)).map (F.czIter j).czQuotIso.inv)

/-- The boundary of `P.line` is `P.bd ⊗ ℝ` (`s_N = +1`). -/
lemma line_bdClsAt : P.line.bdClsAt = Lconc.tensorLine (F.sub.czIter j) N P.bdClsAt := by
  change Lconc.map ((F.czIter j).czSubIso.hom ≫ CZ.map (F.czIterSubIso j).hom)
    (LiftingPair.line P).bdCls = _
  rw [Lconc.map_comp, AddMonoidHom.comp_apply, LiftingPair.line_bdCls, ← Lconc.tensorLine_map]

/-- `-(X ⊗ ℝ)` is a lifting pair at level `j + 1` of the transition image `D ⊗ ℝ`. -/
def lineNeg : F.LiftingPairAt (j + 1) ((CZ.lineData (F.quot.czIter j)).sym D) :=
  (LiftingPair.neg P.line).ofIsometry (.ofEq' (by rw [SymPoincare.map_neg, SymPoincare.neg_neg]))

/-- The boundary class of `P.lineNeg` is `-(P.bdCls ⊗ ℝ)` (`s_N t_N = -1`). -/
lemma lineNeg_bdClsAt :
    P.lineNeg.bdClsAt = -Lconc.tensorLine (F.sub.czIter j) N P.bdClsAt := by
  change Lconc.map (F.czIterSubIso (j + 1)).hom (LiftingPair.neg P.line).bdCls = _
  rw [LiftingPair.neg_bdCls, map_neg, ← P.line_bdClsAt]

/-- **The normalized boundary class commutes with the transitions**: `σ_{j+1} [∂(-(X ⊗ ℝ))] =
(σ_j [∂X]) ⊗ ℝ` for `σ_j = (-1)^j`. -/
lemma lineNeg_sgnBdClsAt :
    P.lineNeg.sgnBdClsAt = Lconc.tensorLine (F.sub.czIter j) N P.sgnBdClsAt := by
  rw [sgnBdClsAt, sgnBdClsAt, lineNeg_bdClsAt, Nat.cast_succ, Int.negOnePow_succ, Units.neg_smul,
    smul_neg, neg_neg, Units.smul_def, Units.smul_def, map_zsmul]

lemma line_sgnBdClsAt :
    P.line.sgnBdClsAt = -Lconc.tensorLine (F.sub.czIter j) N P.sgnBdClsAt := by
  rw [sgnBdClsAt, sgnBdClsAt, line_bdClsAt, Nat.cast_succ, Int.negOnePow_succ, Units.neg_smul,
    Units.smul_def, Units.smul_def, map_zsmul]

end LiftingPairAt

end KaroubiFiltration

/-! ### Level `0`: H2 -/

namespace SymPair

variable {A : InvCat} (F : KaroubiFiltration A) {N : ℤ}

/-- **H2 at level `0`**: a pair with boundary in `U` is a lifting pair at level `0` of its image
(`SymPair.liftingPair`). -/
def liftingPairAt (X : SymPair A.inv N) (hU : ∀ r, F.U (X.bd.C.X r)) :
    F.LiftingPairAt 0 (X.toQuot F hU) :=
  X.liftingPair F hU

lemma liftingPairAt_bdClsAt (X : SymPair A.inv N) (hU : ∀ r, F.U (X.bd.C.X r)) :
    (X.liftingPairAt F hU).bdClsAt = Lconc.cls (X.bdLift F hU) := by
  change Lconc.map (𝟙 _) _ = _
  rw [Lconc.map_id]
  rfl

lemma liftingPairAt_sgnBdClsAt (X : SymPair A.inv N) (hU : ∀ r, F.U (X.bd.C.X r)) :
    (X.liftingPairAt F hU).sgnBdClsAt = Lconc.cls (X.bdLift F hU) := by
  rw [KaroubiFiltration.LiftingPairAt.sgnBdClsAt, liftingPairAt_bdClsAt, Nat.cast_zero,
    Int.negOnePow_zero, one_smul]

/-- **H2 through one transition** (`bsign = 1`): `-(X ⊗ ℝ)` is a lifting pair at level `1` of
the transition image `X.toQuot ⊗ ℝ`, and its normalized boundary class `σ_1 [∂] = -[∂]` is
`[X.bdLift] ⊗ ℝ`, the transition image of `[X.bdLift]`. -/
lemma liftingPairAt_lineNeg_sgnBdClsAt (X : SymPair A.inv N) (hU : ∀ r, F.U (X.bd.C.X r)) :
    (X.liftingPairAt F hU).lineNeg.sgnBdClsAt =
      Lconc.tensorLine F.sub N (Lconc.cls (X.bdLift F hU)) := by
  rw [KaroubiFiltration.LiftingPairAt.lineNeg_sgnBdClsAt, liftingPairAt_sgnBdClsAt]
  rfl

end SymPair

/-! ### (3) Naturality -/

namespace KaroubiFiltration

variable {A B : InvCat} {F : KaroubiFiltration A} {F' : KaroubiFiltration B} {N : ℤ}
  (Φ : FiltrationHom F F')

lemma czIterQuotIso_inv_comp_quot (j : ℕ) :
    (F.czIterQuotIso j).inv ≫ (Φ.czIter j).quot =
      CZ.mapIter j Φ.quot ≫ (F'.czIterQuotIso j).inv := by
  rw [Iso.inv_comp_eq, ← assoc, Iso.eq_comp_inv, Φ.czIter_quot_comp_czIterQuotIso]

namespace LiftingPairAt

variable {j : ℕ} {D : SymPoincare (F.quot.czIter j).inv (N + 1)} (P : F.LiftingPairAt j D)

/-- **Naturality of lifting pairs at level `j`** under maps of filtrations. -/
def map : F'.LiftingPairAt j (D.map (CZ.mapIter j Φ.quot)) :=
  (LiftingPair.map P (Φ.czIter j)).ofIsometry (.ofEq' (by
    change D.map ((F.czIterQuotIso j).inv ≫ (Φ.czIter j).quot) =
      D.map (CZ.mapIter j Φ.quot ≫ (F'.czIterQuotIso j).inv)
    rw [czIterQuotIso_inv_comp_quot]))

lemma map_bdClsAt : (P.map Φ).bdClsAt = Lconc.map (CZ.mapIter j Φ.sub) P.bdClsAt := by
  change Lconc.map (F'.czIterSubIso j).hom (LiftingPair.map P (Φ.czIter j)).bdCls = _
  rw [LiftingPair.map_bdCls, ← AddMonoidHom.comp_apply, ← Lconc.map_comp,
    Φ.czIter_sub_comp_czIterSubIso, Lconc.map_comp, AddMonoidHom.comp_apply]

lemma map_sgnBdClsAt : (P.map Φ).sgnBdClsAt = Lconc.map (CZ.mapIter j Φ.sub) P.sgnBdClsAt := by
  rw [sgnBdClsAt, sgnBdClsAt, map_bdClsAt, Units.smul_def, Units.smul_def, map_zsmul]

/-- **Naturality of the line construction** on boundary classes. -/
lemma line_map_bdClsAt : (P.map Φ).line.bdClsAt = (P.line.map Φ).bdClsAt := by
  rw [line_bdClsAt, map_bdClsAt, map_bdClsAt, line_bdClsAt, Lconc.tensorLine_map]
  rfl

lemma lineNeg_map_bdClsAt : (P.map Φ).lineNeg.bdClsAt = (P.lineNeg.map Φ).bdClsAt := by
  rw [lineNeg_bdClsAt, map_bdClsAt, map_bdClsAt, lineNeg_bdClsAt, Lconc.tensorLine_map, map_neg]
  rfl

end LiftingPairAt

end KaroubiFiltration

end

end HSFormal.LTheory

end

end _Consolidated_001

-- Source: HSFormal.LTheory.Model.UnionRelTrans
section _Consolidated_002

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
  subst h; simp only [homotopyCofiber_X, XIsoOfEq_rfl, Iso.refl_hom, comp_id, id_comp]

omit [HasFiniteBiproducts V] in
@[reassoc]
lemma star_fstX_XIsoOfEq {A' B' : ChainComplex V ℤ} (j : A' ⟶ B') {m k k' : ℤ} (h : k = k')
    (hk : (ComplexShape.down ℤ).Rel k m) (hk' : (ComplexShape.down ℤ).Rel k' m) :
    J.star (fstX j k m hk) ≫ ((cone j).XIsoOfEq h).hom = J.star (fstX j k' m hk') := by
  subst h; simp only [homotopyCofiber_X, XIsoOfEq_rfl, Iso.refl_hom, comp_id]

omit [HasBinaryBiproducts V] [HasFiniteBiproducts V] in
@[reassoc]
lemma star_sumSnd_XIsoOfEq {C D : ChainComplex V ℤ} (b : ∀ r, BinaryBicone (C.X r) (D.X r))
    {k k' : ℤ} (h : k = k') :
    J.star ((sumSnd b).f k) ≫ ((sumComplex b).XIsoOfEq h).hom =
      (D.XIsoOfEq h).hom ≫ J.star ((sumSnd b).f k') := by
  subst h; simp only [sumComplex_X, sumSnd_f, XIsoOfEq_rfl, Iso.refl_hom, comp_id, id_comp]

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
  simp only [dualComplex_X, homotopyCofiber_X, phiT, unionφ, sub_f_apply, union_φ_f, relTopDiff_f,
      sub_sub_cancel]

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
  simp only [dualComplex_X, unionPhiTHomotopy, diffTHomotopy, relTopDiffHomotopy,
      ComplexShape.down_Rel, homotopyCofiber_X, homotopyCongr_hom, Homotopy.add_hom,
      Homotopy.nullHomotopy'_hom, h', ↓reduceDIte, Homotopy.refl_hom, add_zero]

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
  simp only [homotopyCofiber_X, sumComplex_X, sumFst_f, BinaryBiproduct.bicone_fst,
      Glue.ιW_f_sndX_assoc, BinaryBicone.inl_fst]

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
  simp only [sumSnd_f, BinaryBiproduct.bicone_snd, BinaryBicone.inl_snd, StrictInvolution.star_zero]

omit [Linear ℚ V] in
@[reassoc (attr := simp)]
lemma star_snd_star_sndX_star_ιY (m : ℤ) :
    J.star ((sumSnd (Glue.bS X Y)).f m) ≫ J.star (sndX (Glue.u (σ B) X Y) m) ≫
      J.star ((Glue.ιY (σ B) X Y).f m) = 𝟙 _ := by
  rw [← J.star_comp, ← J.star_comp, assoc, Glue.ιY_f_sndX_assoc]
  simp only [sumSnd_f, BinaryBiproduct.bicone_snd, BinaryBicone.inr_snd, StrictInvolution.star_id]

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

end _Consolidated_002
