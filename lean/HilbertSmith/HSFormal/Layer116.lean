/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Layer085
public import HSFormal.Layer102
public import HSFormal.Layer109
public import HSFormal.Layer111

/-!
# `HSFormal.Layer116`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HSFormal.LTheory.Model.CutInj
section _Consolidated_001

@[expose] public section

/-!
# Injectivity of the line transitions (lower L-theory model, module 22)

**Route** (germs at `-∞`, no relative cut of the null-cobordism is needed).  Let `Q` be an
`N`-dimensional Poincaré complex over `A = C_ℤ^{∘k}(B)` with `tensorLine [Q] = 0`.
1. The half-line splitting (`HalfLineSplitKar`) gives pairs `Y` on `Q` placed at `0` (interior in
   the negative half-line) and `Z` on `-(Q at 0)` (interior in the positive half-line) with
   `[Y ∪ Z] = ±tensorLine [Q] = 0`, so `Y ∪ Z` is null-cobordant (`Lconc.cls_eq_zero_iff`), and by
   the relative Wall trick under `NegK` it bounds a pair `W` with **free** interior
   (`NegK.exists_free_nullCobordism` at level `k + 1`).
2. Push `W` along the lower germ functor `lowGerm : C_ℤ(A) ⟶ C_ℤ(A)/C_ℤ^{bdd}(A)`
   (`X ↦ X|_{(-∞, 0)}`, `CutInjQuot`): `W⁻` is a pair of the quotient with free interior
   (`lowGerm` maps `1` to `1`) and boundary `(Y ∪ Z)⁻`.
3. `(Y ∪ Z)⁻ ≃ Y/C_ℤ^{bdd}` (`unionGermIso`, `negGermIso`): the germ kills the bounded boundary
   `Q at 0` and the positive-half-line interior of `Z`, and on the negative half-line it is the
   projection modulo bounded objects.  Retarget `W⁻` along this isometry
   (`PairOn.retargetIso`): `Y/C_ℤ^{bdd}` bounds a free pair of `C_ℤ(A)/C_ℤ^{bdd}(A)`.
4. The relative boundary construction (module 10, `TriadOn.nullCobordant_lift_of_quotPair` for the
   bounded Karoubi filtration) then makes the boundary `Q at 0` of `Y` null-cobordant over
   `C_ℤ^{bdd}(A) ≃ A`, i.e. `[Q] = 0` (`Lconc.czBddEquiv`).

Relation (R) (`UnionRel`) is **not** needed for injectivity.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression

noncomputable section

namespace CZ

variable {A : InvCat}

/-- **The germ at `-∞` of a union over a bounded boundary**: for pairs `X` on `B` (interior in
the negative half-line) and `Y` on `-B` (interior in the positive half-line) with `B` bounded,
`(X ∪ Y)⁻ ≃ X/C_ℤ^{bdd}(A)` in `C_ℤ(A)/C_ℤ^{bdd}(A)`. -/
def unionGermQuotIso {N : ℤ} {B : SymPoincare A.cz.inv N} (hB : ∀ r, bdd A (B.C.X r))
    (X : PairOn B) (Y : PairOn B.neg) (hX : ∀ r, negHalf A (X.D.X r))
    (hY : ∀ r, posHalf A (Y.D.X r)) :
    ((X.union Y).map (lowGerm A)).HomotopyIsometry (X.toPair.toQuot (bddF A) hB) :=
  (unionGermIso X Y hB hY).trans (negGermIso X.toPair hB hX)

/-- **Cutting a free null-cobordism of a union at `0`**: if `X ∪ Y` (`X` on a bounded `B` with
interior in the negative half-line, `Y` on `-B` with interior in the positive half-line) bounds a
pair `W` with free interior, then `B` is null-cobordant over the bounded category
`C_ℤ^{bdd}(A)`. -/
theorem nullCobordant_lift_of_union_bound {N : ℤ} (hN : 0 ≤ N) {B : SymPoincare A.cz.inv N}
    (hB : ∀ r, bdd A (B.C.X r)) (X : PairOn B) (Y : PairOn B.neg)
    (hX : ∀ r, negHalf A (X.D.X r)) (hY : ∀ r, posHalf A (Y.D.X r))
    (W : SymPair A.cz.inv (N + 1)) (hW : W.bd = X.union Y)
    (hfree : ∀ r, 0 ≤ r → r ≤ N + 1 + 1 → W.pD.f r = 𝟙 _) :
    NullCobordant (B.lift (U := bdd A) hB) := by
  have e : Nonempty ((W.map (lowGerm A)).bd.HomotopyIsometry (X.toPair.toQuot (bddF A) hB)) := by
    rw [show (W.map (lowGerm A)).bd = W.bd.map (lowGerm A) from rfl, hW]
    exact ⟨unionGermQuotIso hB X Y hX hY⟩
  obtain ⟨e⟩ := e
  let Y' : PairOn (X.toPair.toQuot (bddF A) hB) := (W.map (lowGerm A)).toPairOn.retargetIso e
  refine TriadOn.nullCobordant_lift_of_quotPair (F := bddF A) (W := PairData.ofPairOn X) hB
    (PairData.isPoincare_ofPairOn X) Y' (fun r h₀ h₁ ↦ ?_) (by omega)
  change (lowGerm A).F.map (W.pD.f r) = 𝟙 _
  rw [hfree r h₀ h₁, CategoryTheory.Functor.map_id]

end CZ

/-- **Injectivity of the line transitions** (the injectivity half of `dec_bij`, lower L-theory
module 22): under `NegK B`, for every level `k ≥ 0` and every `N ≥ 0`, if the line complexes
over `C_ℤ^{∘k}(B)` split into half-lines (`HalfLineSplitKar`), then
`tensorLine : Lconc (C_ℤ^{∘k} B) N → Lconc (C_ℤ^{∘k+1} B) (N + 1)` is injective. -/
theorem NegK.tensorLine_injective_kar {B : InvCat} (hK : NegK B) (k : ℕ) {N : ℤ} (hN : 0 ≤ N)
    (hL : HalfLineSplitKar (B.czIter k) N) :
    Function.Injective (Lconc.tensorLine (B.czIter k) N) := by
  rw [injective_iff_map_eq_zero]
  intro x hx
  obtain ⟨Q, rfl⟩ := Lconc.cls_surjective x
  obtain ⟨Y, Z, hY, hZ, hYZ⟩ := hL Q
  have h₀ : Lconc.cls (Y.union Z) = 0 := by
    rcases hYZ with h | h <;> simp [h, hx]
  obtain ⟨W, hW, hfree⟩ :=
    hK.exists_free_nullCobordism (k := k + 1) (by omega) (N := N + 1) (by omega)
      (Lconc.cls_eq_zero_iff.1 h₀)
  have hnc := CZ.nullCobordant_lift_of_union_bound hN (CZ.bdd_atZero_X Q) Y Z hY hZ W hW hfree
  have h₁ : (Lconc.czBddEquiv (B.czIter k) N).symm (Lconc.cls Q) = 0 := by
    rw [Lconc.czBddEquiv_symm_apply, Lconc.map_cls]
    exact Lconc.cls_eq_zero hnc
  exact (AddEquiv.map_eq_zero_iff _).1 h₁

/-- **`tensorLine` is bijective** in degrees `N ≥ 0` under `NegK`, given relation (R) and the
half-line splitting (surjectivity: `NegK.tensorLine_surjective_kar`). -/
theorem NegK.tensorLine_bijective_kar {B : InvCat} (hK : NegK B) (k : ℕ) {N : ℤ} (hN : 0 ≤ N)
    (hR : UnionRel (B.czIter k).cz N) (hL : HalfLineSplitKar (B.czIter k) N) :
    Function.Bijective (Lconc.tensorLine (B.czIter k) N) :=
  ⟨hK.tensorLine_injective_kar k hN hL, hK.tensorLine_surjective_kar k hN hR hL⟩

end

end HSFormal.LTheory

end

end _Consolidated_001

-- Source: HSFormal.LTheory.Model.LiftingClosedSub
section _Consolidated_002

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

end _Consolidated_002

-- Source: HSFormal.LTheory.Model.UnionRel
section _Consolidated_003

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

end _Consolidated_003
