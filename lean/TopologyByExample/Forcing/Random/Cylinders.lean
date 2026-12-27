/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Luzin
public import TopologyByExample.Forcing.CantorSpace.NullCodes
public import TopologyByExample.Forcing.CantorSpace.Rothberger
public import TopologyByExample.Forcing.CantorSpace.Sierpinski
public import TopologyByExample.Forcing.Cohen.Covering
public import TopologyByExample.Forcing.Cohen.Luzin
public import TopologyByExample.Forcing.Cohen.Reals
public import TopologyByExample.Forcing.Random.MeasureAlgebra
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Independent coordinates

A cylinder tree restricts finitely many coordinates to a set of patterns. If these coordinates lie
outside the support of a tree, then the measure of the intersection is the product of the measure of
the tree and the proportion of allowed patterns.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section

section MeasureAlgebra

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Product Cylinder Trees and Disjoint-Support Measure Factorization -/

/-- Cylinder tree on `2^{<ω}` restricting the `m` coordinates `idx : Fin m → ℕ` to lie in `Pat`:
a finite sequence `s ∈ rndBinSeqs` belongs to `rndCylTree idx Pat` iff whenever `dom s` contains all
`idx r` (`r : Fin m`), the induced vector `r ↦ bit(s, idx r)` lies in `Pat`. -/
def rndCylTree {m : ℕ} (idx : Fin m → ℕ) (Pat : Finset (Fin m → Bool)) : ZFSet.{u} :=
  ZFSet.sep (fun s => (∀ r : Fin m, zfNat.{u} (idx r) ∈ dom s) →
    ∃ w ∈ Pat, ∀ r : Fin m,
      ZFSet.pair (zfNat.{u} (idx r)) (if w r then zfNat.{u} 1 else zfNat.{u} 0) ∈ s)
    rndBinSeqs.{u}

theorem rndCylTree_isTree {m : ℕ} (idx : Fin m → ℕ) (Pat : Finset (Fin m → Bool)) :
    rndIsTree (rndCylTree.{u} idx Pat) := by
  refine ⟨ZFSet.sep_subset, fun s hs k hk hsub => ZFSet.mem_sep.mpr ⟨?_, fun hAll => ?_⟩⟩
  · exact (rndBinSeqs_isPrunedTree.1.2 s (ZFSet.sep_subset hs) k hk hsub)
  · have hAllS : ∀ r : Fin m, zfNat.{u} (idx r) ∈ dom s := fun r => by
      obtain ⟨b, hb⟩ := mem_dom.mp (hAll r); exact mem_dom.mpr ⟨b, (mem_restrict.mp hb).1⟩
    obtain ⟨w, hwP, hwS⟩ := (ZFSet.mem_sep.mp hs).2 hAllS
    refine ⟨w, hwP, fun r => ?_⟩
    obtain ⟨b, hb⟩ := mem_dom.mp (hAll r)
    obtain ⟨_, x, hx, _, hp⟩ := mem_restrict.mp hb
    have hkr : zfNat.{u} (idx r) ∈ k := (ZFSet.pair_inj.mp hp).1 ▸ hx
    exact mem_restrict.mpr ⟨hwS r, zfNat (idx r), hkr, _, rfl⟩

theorem rndCylTree_mem {m : ℕ} (idx : Fin m → ℕ) (Pat : Finset (Fin m → Bool)) :
    rndCylTree.{u} idx Pat ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hTrue : Definable1 M (fun _ : ZFSet.{u} => True) :=
    ((PureDelta0.eq 0 0).toDefinable1 (M := M) [] (by simp)).of_iff fun _ _ => by simp
  have hFalse : Definable1 M (fun _ : ZFSet.{u} => False) :=
    ((PureDelta0.eq 0 0).not.toDefinable1 (M := M) [] (by simp)).of_iff fun _ _ => by simp
  have hDomFin : ∀ (S : Finset (Fin m)),
      Definable1 M (fun s : ZFSet.{u} => ∀ r ∈ S, zfNat.{u} (idx r) ∈ dom s) := by
    intro S; induction S using Finset.induction_on with
    | empty => exact hTrue.of_iff fun _ _ => by simp
    | @insert a S _ ih =>
      have hA : Definable1 M (fun s : ZFSet.{u} => zfNat.{u} (idx a) ∈ dom s) :=
        ((PureDelta0.mem_dom 1 0).toDefinable1 (M := M) [zfNat.{u} (idx a)]
          (by simp [TransitiveModel.trans hW (zfNat_mem_omega _)])).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      exact (hA.and ih).of_iff fun _ _ => by simp
  have hAllDom : Definable1 M (fun s : ZFSet.{u} => ∀ r : Fin m, zfNat.{u} (idx r) ∈ dom s) :=
    (hDomFin Finset.univ).of_iff fun _ _ => by simp
  have hVecFin : ∀ (w : Fin m → Bool) (S : Finset (Fin m)),
      Definable1 M (fun s : ZFSet.{u} => ∀ r ∈ S,
        ZFSet.pair (zfNat.{u} (idx r)) (if w r then zfNat.{u} 1 else zfNat.{u} 0) ∈ s) := by
    intro w S; induction S using Finset.induction_on with
    | empty => exact hTrue.of_iff fun _ _ => by simp
    | @insert a S _ ih =>
      let bSet := if w a then zfNat.{u} 1 else zfNat.{u} 0
      have hbM : bSet ∈ M := by
        dsimp only [bSet]; split_ifs
        · exact TransitiveModel.trans hW (zfNat_mem_omega 1)
        · exact TransitiveModel.trans hW (zfNat_mem_omega 0)
      have hA : Definable1 M (fun s : ZFSet.{u} =>
          ZFSet.pair (zfNat.{u} (idx a)) bSet ∈ s) :=
        ((PureDelta0.mem 1 0).toDefinable1 (M := M) [ZFSet.pair (zfNat.{u} (idx a)) bSet]
          (by simp [TransitiveModel.pair_mem
            (TransitiveModel.trans hW (zfNat_mem_omega _)) hbM])).of_iff
          fun _ _ => by simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      exact (hA.and ih).of_iff fun _ _ => by simp [bSet]
  have hPatDef : ∀ (P : Finset (Fin m → Bool)),
      Definable1 M (fun s : ZFSet.{u} => ∃ w ∈ P, ∀ r : Fin m,
        ZFSet.pair (zfNat.{u} (idx r)) (if w r then zfNat.{u} 1 else zfNat.{u} 0) ∈ s) := by
    intro P; induction P using Finset.induction_on with
    | empty => exact hFalse.of_iff fun _ _ => by simp
    | @insert w P _ ih =>
      have hW1 : Definable1 M (fun s : ZFSet.{u} => ∀ r : Fin m,
          ZFSet.pair (zfNat.{u} (idx r)) (if w r then zfNat.{u} 1 else zfNat.{u} 0) ∈ s) :=
        (hVecFin w Finset.univ).of_iff fun _ _ => by simp
      exact (hW1.or ih).of_iff fun _ _ => by simp
  exact TransitiveModel.sep_mem_of_definable
    ((hAllDom.imp (hPatDef Pat)).of_iff fun _ _ => Iff.rfl) hB

/-- Exact product density of `rndPullbackTree e_I e R ∩ rndCylTree idx Pat` at any level `L`
strictly above `idx r` (`r : Fin m`), whenever `idx` is injective and maps into coordinates outside
`ran e_I`. -/
private theorem rnd_pullback_inter_cyl_density {κ e_I e R : ZFSet.{u}} {m L : ℕ}
    (_he_I : IsInjection ZFSet.omega.{u} κ e_I) (he : IsInjection ZFSet.omega.{u} κ e)
    (_hRanSub : ran e_I ⊆ ran e) (_hR : R ⊆ rndBinSeqs)
    (idx : Fin m → ℕ) (hIdxInj : Function.Injective idx)
    (hDisj : ∀ r : Fin m, apply e (zfNat.{u} (idx r)) ∉ ran e_I)
    (hLt : ∀ r : Fin m, idx r < L) (Pat : Finset (Fin m → Bool)) :
    rndDensity (rndPullbackTree e_I e R ∩ rndCylTree idx Pat) L =
      rndDensity (rndPullbackTree e_I e R) L * ((Pat.card : ℝ) / (2 : ℝ) ^ m) := by
  let ISet : Finset (Fin L) := Finset.univ.image fun r : Fin m => ⟨idx r, hLt r⟩
  have hISetCard : ISet.card = m := by
    rw [Finset.card_image_of_injective _ (fun r₁ r₂ h => hIdxInj (Fin.mk.inj h)), Finset.card_fin]
  let Rest : Finset (Fin L) := Finset.univ \ ISet
  let split : (Fin L → Bool) → (Fin m → Bool) × ({ j : Fin L // j ∈ Rest } → Bool) :=
    fun v => (fun r => v ⟨idx r, hLt r⟩, fun j => v j.val)
  have hSplitInj : Function.Injective split := fun v₁ v₂ hEq => by
    funext j
    by_cases hj : j ∈ ISet
    · obtain ⟨r, _, rfl⟩ := Finset.mem_image.mp hj
      exact congrFun (Prod.mk.inj hEq).1 r
    · exact congrFun (Prod.mk.inj hEq).2 ⟨j, Finset.mem_sdiff.mpr ⟨Finset.mem_univ j, hj⟩⟩
  have hSplitSurj : Function.Surjective split := fun ⟨w, u⟩ => by
    let v : Fin L → Bool := fun j =>
      open Classical in
      if h : ∃ r : Fin m, idx r = j.val then w (Classical.choose h)
      else u ⟨j, Finset.mem_sdiff.mpr ⟨Finset.mem_univ j, fun hj => by
        obtain ⟨r, _, hr⟩ := Finset.mem_image.mp hj
        exact h ⟨r, congrArg Fin.val hr⟩⟩⟩
    refine ⟨v, Prod.ext ?_ ?_⟩
    · funext r; dsimp only [split, v]
      have hex : ∃ r' : Fin m, idx r' = idx r := ⟨r, rfl⟩
      have hch : Classical.choose hex = r := hIdxInj (Classical.choose_spec hex)
      open Classical in simp only [hex, ↓reduceDIte, hch]
    · funext j; dsimp only [split, v]
      have hNo : ¬ ∃ r : Fin m, idx r = j.val.val := fun ⟨r, hr⟩ =>
        (Finset.mem_sdiff.mp j.property).2
          (Finset.mem_image.mpr ⟨r, Finset.mem_univ r, Fin.ext hr⟩)
      open Classical in simp only [hNo, ↓reduceDIte]
  -- Membership in `rndPullbackTree e_I e R` depends ONLY on `Rest`.
  have hPullIndep : ∀ v₁ v₂ : Fin L → Bool,
      (∀ j : Fin L, j ∈ Rest → v₁ j = v₂ j) →
      (rndOfFinBool.{u} v₁ ∈ rndPullbackTree e_I e R ↔
       rndOfFinBool.{u} v₂ ∈ rndPullbackTree e_I e R) := by
    have hDir : ∀ v₁ v₂ : Fin L → Bool, (∀ j : Fin L, j ∈ Rest → v₁ j = v₂ j) →
        rndOfFinBool.{u} v₁ ∈ rndPullbackTree e_I e R →
        rndOfFinBool.{u} v₂ ∈ rndPullbackTree e_I e R := by
      intro v₁ v₂ hAg h1
      obtain ⟨_, h1Spec⟩ := ZFSet.mem_sep.mp h1
      refine ZFSet.mem_sep.mpr
        ⟨mem_finSeqs.mpr ⟨zfNat L, zfNat_mem_omega L, rndOfFinBool_isFunc v₂⟩, fun n hnW => ?_⟩
      obtain ⟨s, hsR, hDomS, hRel⟩ := h1Spec n hnW
      refine ⟨s, hsR, hDomS, fun j hj i hi x hx hjx hix b hb hjb => ?_⟩
      obtain ⟨jf, hjEq, rfl⟩ := (pair_mem_rndOfFinBool_iff v₂ _ _).mp hjb
      subst hjEq
      have hjRest : jf ∈ Rest := Finset.mem_sdiff.mpr ⟨Finset.mem_univ jf, fun hjI => by
        obtain ⟨r, _, hr⟩ := Finset.mem_image.mp hjI
        have hEqx : apply e (zfNat.{u} (idx r)) = x := by
          have : zfNat.{u} (idx r) = zfNat.{u} jf.val :=
            congrArg (fun z : Fin L => zfNat.{u} z.val) hr
          rw [this]; exact apply_eq_of_mem (isFunction_of_isFunc he.1) hjx
        exact hDisj r (hEqx.symm ▸ hx)⟩
      have hjb1 : ZFSet.pair (zfNat.{u} jf.val) (if v₂ jf then zfNat.{u} 1 else ∅) ∈
          rndOfFinBool.{u} v₁ :=
        (pair_mem_rndOfFinBool_iff v₁ _ _).mpr ⟨jf, rfl, by rw [hAg jf hjRest]⟩
      have hjDom1 : zfNat.{u} jf.val ∈ dom (rndOfFinBool.{u} v₁) :=
        (dom_eq_of_isFunc (rndOfFinBool_isFunc v₁)).symm ▸ zfNat_mem_iff.mpr jf.isLt
      exact hRel (zfNat jf.val) hjDom1 i hi x hx hjx hix _ hb hjb1
    intro v₁ v₂ hAg
    exact ⟨hDir v₁ v₂ hAg, hDir v₂ v₁ fun j hj => (hAg j hj).symm⟩
  -- Membership in `rndCylTree idx Pat` depends ONLY on `fun r => v ⟨idx r, hLt r⟩`.
  have hCylIff : ∀ v : Fin L → Bool,
      rndOfFinBool.{u} v ∈ rndCylTree idx Pat ↔ (fun r => v ⟨idx r, hLt r⟩) ∈ Pat := by
    intro v; unfold rndCylTree; rw [ZFSet.mem_sep]
    have hvB : rndOfFinBool.{u} v ∈ rndBinSeqs.{u} :=
      mem_finSeqs.mpr ⟨zfNat L, zfNat_mem_omega L, rndOfFinBool_isFunc v⟩
    have hAllDom : ∀ r : Fin m, zfNat.{u} (idx r) ∈ dom (rndOfFinBool.{u} v) := fun r =>
      (dom_eq_of_isFunc (rndOfFinBool_isFunc v)).symm ▸ zfNat_mem_iff.mpr (hLt r)
    simp only [hvB, hAllDom, true_and, implies_true, true_implies]
    constructor
    · rintro ⟨w, hwP, hwV⟩
      have hEq : (fun r => v ⟨idx r, hLt r⟩) = w := by
        funext r
        obtain ⟨j, hj, hb⟩ := (pair_mem_rndOfFinBool_iff v _ _).mp (hwV r)
        have hEqj : j = ⟨idx r, hLt r⟩ := Fin.ext (zfNat_injective hj).symm
        subst hEqj
        cases h1 : v ⟨idx r, hLt r⟩ <;> cases h2 : w r
        · rfl
        · simp only [h1, h2, Bool.false_eq_true, ↓reduceIte] at hb
          exact (zfNat_zero_ne_zfNat_one hb.symm).elim
        · simp only [h1, h2, Bool.false_eq_true, ↓reduceIte] at hb
          exact (zfNat_zero_ne_zfNat_one hb).elim
        · rfl
      exact hEq.symm ▸ hwP
    · intro hvP
      refine ⟨fun r => v ⟨idx r, hLt r⟩, hvP, fun r => ?_⟩
      refine (pair_mem_rndOfFinBool_iff v _ _).mpr ⟨⟨idx r, hLt r⟩, rfl, ?_⟩
      cases h : v ⟨idx r, hLt r⟩ <;> simp only [h, Bool.false_eq_true, ↓reduceIte]
      · rfl
  let RestGood : Finset ({ j : Fin L // j ∈ Rest } → Bool) :=
    open Classical in
    Finset.univ.filter fun u =>
      ∃ v : Fin L → Bool, (∀ j : { j : Fin L // j ∈ Rest }, v j.val = u j) ∧
        rndOfFinBool.{u} v ∈ rndPullbackTree e_I e R
  have hImgPull : (rndLevelSet (rndPullbackTree e_I e R) L).image split =
      (Finset.univ : Finset (Fin m → Bool)) ×ˢ RestGood := by
    ext ⟨w, u⟩; simp only [Finset.mem_image, Finset.mem_product, Finset.mem_univ, true_and,
      RestGood, Finset.mem_filter, mem_rndLevelSet]
    constructor
    · rintro ⟨v, hvP, hEq⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj hEq
      exact ⟨v, fun _ => rfl, hvP⟩
    · rintro ⟨v₀, hv₀u, hv₀P⟩
      obtain ⟨v, hvEq⟩ := hSplitSurj (w, u)
      refine ⟨v, (hPullIndep v₀ v fun j hj => by
        have h2 := congrFun (Prod.mk.inj hvEq).2 ⟨j, hj⟩
        exact (hv₀u ⟨j, hj⟩).trans h2.symm).mp hv₀P, hvEq⟩
  have hImgInter : (rndLevelSet (rndPullbackTree e_I e R ∩ rndCylTree idx Pat) L).image split =
      Pat ×ˢ RestGood := by
    ext ⟨w, u⟩; simp only [Finset.mem_image, Finset.mem_product, RestGood, Finset.mem_filter,
      Finset.mem_univ, true_and, mem_rndLevelSet, ZFSet.mem_inter, hCylIff]
    constructor
    · rintro ⟨v, ⟨hvP, hvPat⟩, hEq⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj hEq
      exact ⟨hvPat, v, fun _ => rfl, hvP⟩
    · rintro ⟨hwPat, v₀, hv₀u, hv₀P⟩
      obtain ⟨v, hvEq⟩ := hSplitSurj (w, u)
      have h1 := (Prod.mk.inj hvEq).1
      have h2 := (Prod.mk.inj hvEq).2
      refine ⟨v, ⟨(hPullIndep v₀ v fun j hj => (hv₀u ⟨j, hj⟩).trans (congrFun h2 ⟨j, hj⟩).symm).mp
        hv₀P, h1.symm ▸ hwPat⟩, hvEq⟩
  have hCardPull : (rndLevelSet (rndPullbackTree e_I e R) L).card = 2 ^ m * RestGood.card := by
    rw [← Finset.card_image_of_injective _ hSplitInj, hImgPull, Finset.card_product,
      Finset.card_univ, Fintype.card_pi, Fintype.card_bool, Finset.prod_const, Finset.card_univ,
      Fintype.card_fin]
  have hCardInter : (rndLevelSet (rndPullbackTree e_I e R ∩ rndCylTree idx Pat) L).card =
      Pat.card * RestGood.card := by
    rw [← Finset.card_image_of_injective _ hSplitInj, hImgInter, Finset.card_product]
  unfold rndDensity
  rw [hCardPull, hCardInter]
  push_cast
  have h2m : (2 : ℝ) ^ m ≠ 0 := by positivity
  have h2L : (2 : ℝ) ^ L ≠ 0 := by positivity
  field_simp

theorem rndMeas_pullback_inter_cyl {κ e_I e R : ZFSet.{u}} {m : ℕ}
    (he_I : IsInjection ZFSet.omega.{u} κ e_I) (he : IsInjection ZFSet.omega.{u} κ e)
    (hRanSub : ran e_I ⊆ ran e) (hR : rndIsPrunedTree R)
    (idx : Fin m → ℕ) (hIdxInj : Function.Injective idx)
    (hDisj : ∀ r : Fin m, apply e (zfNat.{u} (idx r)) ∉ ran e_I)
    (Pat : Finset (Fin m → Bool)) :
    rndMeas (rndPullbackTree e_I e R ∩ rndCylTree idx Pat) =
      rndMeas R * ((Pat.card : ℝ) / (2 : ℝ) ^ m) := by
  let S := rndPullbackTree e_I e R
  have hSTree : rndIsTree S := (rndPullbackTree_isPrunedTree he_I he hR).1
  have hCTree : rndIsTree (rndCylTree idx Pat) := rndCylTree_isTree idx Pat
  have hSMeas : rndMeas S = rndMeas R := rndMeas_rndPullbackTree he_I he hRanSub hR
  let L₀ := Finset.univ.sup (fun r : Fin m => idx r + 1)
  have hL₀ : ∀ L ≥ L₀, ∀ r : Fin m, idx r < L := fun L hL r => by
    have : idx r + 1 ≤ L₀ := Finset.le_sup (f := fun r : Fin m => idx r + 1) (Finset.mem_univ r)
    omega
  rw [← hSMeas]
  apply le_antisymm
  · by_contra hGt; push Not at hGt
    by_cases hP0 : Pat.card = 0
    · have hD : rndDensity (S ∩ rndCylTree idx Pat) L₀ = 0 := by
        rw [rnd_pullback_inter_cyl_density he_I he hRanSub hR.1.1 idx hIdxInj hDisj
          (hL₀ L₀ le_rfl) Pat, hP0]; simp
      rw [hP0] at hGt; simp only [Nat.cast_zero, zero_div, mul_zero] at hGt
      linarith [rndMeas_le_density (S ∩ rndCylTree idx Pat) L₀]
    · have hcPos : (0 : ℝ) < (Pat.card : ℝ) / (2 : ℝ) ^ m := by
        have : 0 < Pat.card := Nat.pos_of_ne_zero hP0; positivity
      set δ := (rndMeas (S ∩ rndCylTree idx Pat) - rndMeas S * ((Pat.card : ℝ) / (2 : ℝ) ^ m)) /
        ((Pat.card : ℝ) / (2 : ℝ) ^ m)
      have hδ : 0 < δ := div_pos (by linarith) hcPos
      obtain ⟨n, hn⟩ := exists_rndDensity_lt (T := S) (by linarith : rndMeas S < rndMeas S + δ)
      let L := max n L₀
      have hDn : rndDensity S L < rndMeas S + δ :=
        lt_of_le_of_lt (rndDensity_antitone hSTree (le_max_left _ _)) hn
      have hEq := rnd_pullback_inter_cyl_density he_I he hRanSub hR.1.1 idx hIdxInj hDisj
        (hL₀ L (le_max_right _ _)) Pat
      have hMul : rndDensity S L * ((Pat.card : ℝ) / (2 : ℝ) ^ m) <
          (rndMeas S + δ) * ((Pat.card : ℝ) / (2 : ℝ) ^ m) :=
        mul_lt_mul_of_pos_right hDn hcPos
      have hCancel : (rndMeas S + δ) * ((Pat.card : ℝ) / (2 : ℝ) ^ m) =
          rndMeas (S ∩ rndCylTree idx Pat) := by
        rw [add_mul]; dsimp only [δ]; rw [div_mul_cancel₀ _ (ne_of_gt hcPos)]; ring
      linarith [rndMeas_le_density (S ∩ rndCylTree idx Pat) L]
  · refine le_rndMeas_iff.mpr fun n => ?_
    let L := max n L₀
    have hLe := rndDensity_antitone (rndIsTree_inter hSTree hCTree) (le_max_left n L₀)
    rw [rnd_pullback_inter_cyl_density he_I he hRanSub hR.1.1 idx hIdxInj hDisj
      (hL₀ L (le_max_right _ _)) Pat] at hLe
    exact le_trans (mul_le_mul_of_nonneg_right (rndMeas_le_density S L) (by positivity)) hLe

end MeasureAlgebra

end

end TopologyByExample.Forcing
