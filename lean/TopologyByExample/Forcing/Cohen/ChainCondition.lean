/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.RegularPowers
public import TopologyByExample.Forcing.Cardinals.SplittingTower
public import TopologyByExample.Forcing.Cardinals.UnderCH
public import TopologyByExample.Forcing.Cohen.SplittingNumber
public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.MartinAxiom.Definitions
public import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
public import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
public import TopologyByExample.Forcing.NSVTower.Amalgamation
public import TopologyByExample.Forcing.NSVTower.ChainCondition
public import TopologyByExample.Forcing.NSVTower.CohenTower
public import TopologyByExample.Forcing.NSVTower.Conditions
public import TopologyByExample.Forcing.NSVTower.Model
public import TopologyByExample.Forcing.NSVTower.Product
public import TopologyByExample.Forcing.NSVTower.Stabilise
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Preservation.CCCClubs
public import TopologyByExample.Forcing.Preservation.PowerSetNames

/-!
# Cohen forcing keeps the countable chain condition

A ccc poset of the ground model is still ccc after Cohen forcing.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- A formula, with names as parameters, which holds in the extension iff the value of `σ` relates
every `α ∈ ω₁` to some `q ∈ Q.P` and conditions related to different `α` are incompatible. -/
private theorem cohen_ccc_formula (M : CTM.{u}) {κ σ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (Q : ForcingPoset M.carrier) (hσM : σ ∈ M.carrier)
    (hσName : IsName (cohenPoset M.carrier κ hκM).P σ) :
    let poset := cohenPoset M.carrier κ hκM
    ∃ φAnti : ZFFormula, ∃ ρ : ℕ → ZFSet.{u},
      (∀ i, ρ i ∈ M.carrier) ∧ (∀ i, IsName poset.P (ρ i)) ∧
      ∀ H : Set ZFSet.{u}, IsGeneric poset H →
        (Realize (genericExtension M.carrier poset.P H) φAnti (val H ∘ ρ) ↔
          (∀ α ∈ aleph1In M.carrier, ∃ q ∈ Q.P, ZFSet.pair α q ∈ val H σ) ∧
          (∀ α ∈ aleph1In M.carrier, ∀ β ∈ aleph1In M.carrier, ∀ q₁ ∈ Q.P, ∀ q₂ ∈ Q.P,
            ZFSet.pair α q₁ ∈ val H σ → ZFSet.pair β q₂ ∈ val H σ → α ≠ β →
              ¬ Q.Compat q₁ q₂)) := by
  let poset := cohenPoset M.carrier κ hκM
  have : TransitiveModel M.carrier := M.model
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  let φAnti : ZFFormula :=
    (ZFFormula.ball 0 (ZFFormula.bex 2 (ZFFormula.bex 5 (ZFFormula.isPair 2 1 0)))).and
    (ZFFormula.ball 0 (ZFFormula.ball 1 (ZFFormula.ball 3 (ZFFormula.ball 4
      ((ZFFormula.bex 7 (ZFFormula.isPair 4 2 0)).imp
        ((ZFFormula.bex 7 (ZFFormula.isPair 3 1 0)).imp
          ((ZFFormula.eq 3 2).not.imp
            (ZFFormula.ball 5
              (((ZFFormula.pairMemF 0 2 7).and (ZFFormula.pairMemF 0 1 7)).not)))))))))
  let ρ : ℕ → ZFSet.{u} :=
    envCons (check poset.one (aleph1In M.carrier))
      (envCons (check poset.one Q.P) (envCons (check poset.one Q.le) (envCons σ (fun _ => ∅))))
  have hρM : ∀ i, ρ i ∈ M.carrier := fun
    | 0 => check_mem poset.one_mem h1M
    | 1 => check_mem poset.one_mem Q.P_mem
    | 2 => check_mem poset.one_mem Q.le_mem
    | 3 => hσM
    | _ + 4 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρ i) := fun
    | 0 => isName_check poset.one_mem_P _ | 1 => isName_check poset.one_mem_P _
    | 2 => isName_check poset.one_mem_P _ | 3 => hσName | _ + 4 => isName_empty poset.P
  have hReal : ∀ H : Set ZFSet.{u}, IsGeneric poset H →
      (Realize (genericExtension M.carrier poset.P H) φAnti (val H ∘ ρ) ↔
        (∀ α ∈ aleph1In M.carrier, ∃ q ∈ Q.P, ZFSet.pair α q ∈ val H σ) ∧
        (∀ α ∈ aleph1In M.carrier, ∀ β ∈ aleph1In M.carrier, ∀ q₁ ∈ Q.P, ∀ q₂ ∈ Q.P,
          ZFSet.pair α q₁ ∈ val H σ → ZFSet.pair β q₂ ∈ val H σ → α ≠ β →
            ¬ Q.Compat q₁ q₂)) := by
    intro H hH
    have : TransitiveModel (M.extend poset hH).carrier := (M.extend poset hH).model
    have hTransH := isTransitiveClass_genericExtension M.model.trans poset.P H
    have hSubH : M.carrier ⊆ genericExtension M.carrier poset.P H :=
      subset_genericExtension poset hH.one_mem
    have hσH : val H σ ∈ genericExtension M.carrier poset.P H := ⟨σ, hσM, hσName, rfl⟩
    dsimp only [φAnti]
    rw [realize_and,
      realize_ball_of_transitive hTransH (by simpa [ρ, val_check hH.one_mem] using hSubH h1M),
      realize_ball_of_transitive hTransH (by simpa [ρ, val_check hH.one_mem] using hSubH h1M)]
    simp only [Function.comp_apply, ρ, envCons_zero, val_check hH.one_mem]
    refine and_congr (forall_congr' fun α => imp_congr_right fun _ => ?_)
      (forall_congr' fun α => imp_congr_right fun _ => ?_)
    · rw [realize_bex_of_transitive hTransH (by simpa [val_check hH.one_mem] using hSubH Q.P_mem)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, val_check hH.one_mem]
      refine exists_congr fun q => and_congr_right fun _ => ?_
      rw [realize_bex_of_transitive hTransH (by simpa using hσH)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply]
      exact ⟨fun ⟨pr, hpr, hp⟩ => by
          have := (ZFFormula.realize_isPair hTransH (hTransH hσH hpr)).mp hp
          simpa only using this ▸ hpr,
        fun hmem => ⟨ZFSet.pair α q, hmem,
          (ZFFormula.realize_isPair hTransH (hTransH hσH hmem)).mpr (by simp)⟩⟩
    · rw [realize_ball_of_transitive hTransH (by simpa [val_check hH.one_mem] using hSubH h1M)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, val_check hH.one_mem]
      refine forall_congr' fun β => imp_congr_right fun _ => ?_
      rw [realize_ball_of_transitive hTransH (by simpa [val_check hH.one_mem] using hSubH Q.P_mem)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, val_check hH.one_mem]
      refine forall_congr' fun q₁ => imp_congr_right fun _ => ?_
      rw [realize_ball_of_transitive hTransH (by simpa [val_check hH.one_mem] using hSubH Q.P_mem)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, val_check hH.one_mem]
      refine forall_congr' fun q₂ => imp_congr_right fun _ => ?_
      rw [realize_imp, realize_imp, realize_imp, realize_not, realize_eq,
        realize_bex_of_transitive hTransH (by simpa using hσH),
        realize_bex_of_transitive hTransH (by simpa using hσH),
        realize_ball_of_transitive hTransH (by simpa [val_check hH.one_mem] using hSubH Q.P_mem)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, val_check hH.one_mem]
      have hP1 : (∃ pr ∈ val H σ, Realize (genericExtension M.carrier poset.P H) (isPair 4 2 0)
            (envCons pr (envCons q₂ (envCons q₁ (envCons β (envCons α (val H ∘ ρ))))))) ↔
          ZFSet.pair α q₁ ∈ val H σ :=
        ⟨fun ⟨pr, hpr, hp⟩ => by
            have := (ZFFormula.realize_isPair hTransH (hTransH hσH hpr)).mp hp
            simpa only using this ▸ hpr,
         fun hm => ⟨ZFSet.pair α q₁, hm,
            (ZFFormula.realize_isPair hTransH (hTransH hσH hm)).mpr (by simp)⟩⟩
      have hP2 : (∃ pr ∈ val H σ, Realize (genericExtension M.carrier poset.P H) (isPair 3 1 0)
            (envCons pr (envCons q₂ (envCons q₁ (envCons β (envCons α (val H ∘ ρ))))))) ↔
          ZFSet.pair β q₂ ∈ val H σ :=
        ⟨fun ⟨pr, hpr, hp⟩ => by
            have := (ZFFormula.realize_isPair hTransH (hTransH hσH hpr)).mp hp
            simpa only using this ▸ hpr,
         fun hm => ⟨ZFSet.pair β q₂, hm,
            (ZFFormula.realize_isPair hTransH (hTransH hσH hm)).mpr (by simp)⟩⟩
      refine imp_congr hP1 (imp_congr hP2 (imp_congr_right fun _ => ?_))
      change (∀ w ∈ Q.P, Realize (M.extend poset hH).carrier _ _) ↔ ¬ Q.Compat q₁ q₂
      simp only [ForcingPoset.Compat, not_exists, not_and]
      refine forall_congr' fun w => imp_congr_right fun _ => ?_
      have hQleH : Q.le ∈ (M.extend poset hH).carrier :=
        subset_genericExtension poset hH.one_mem Q.le_mem
      rw [realize_not, realize_and,
        realize_pairMemF (M := (M.extend poset hH).carrier)
          (by simpa [ρ, val_check hH.one_mem] using hQleH),
        realize_pairMemF (M := (M.extend poset hH).carrier)
          (by simpa [ρ, val_check hH.one_mem] using hQleH)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, val_check hH.one_mem,
        ForcingPoset.Le, not_and]
  exact ⟨φAnti, ρ, hρM, hρN, hReal⟩

/-- In `M` there is a function which sends every `α ∈ ω₁` to a pair `(r, q)` such that `r ≤ p₀` lies
below a member of `F(α, q)`. -/
private theorem cohen_ccc_build_sel (M : CTM.{u}) {κ σ p₀ F : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (Q : ForcingPoset M.carrier) (hp₀P : p₀ ∈ (cohenPoset M.carrier κ hκM).P)
    (hFFuns : F ∈ TransitiveModel.funsIn M.carrier (ZFSet.prod (aleph1In M.carrier) Q.P)
      (antichainsIn M.carrier (cohenPoset M.carrier κ hκM)))
    (hFIff : ∀ z ∈ ZFSet.prod (aleph1In M.carrier) Q.P, ∀ H : Set ZFSet.{u},
      IsGeneric (cohenPoset M.carrier κ hκM) H →
      (z ∈ val H σ ↔ ∃ t ∈ apply F z, t ∈ H))
    (hWitness : ∀ α ∈ aleph1In M.carrier, ∃ H : Set ZFSet.{u},
      IsGeneric (cohenPoset M.carrier κ hκM) H ∧ p₀ ∈ H ∧
      ∃ q ∈ Q.P, ZFSet.pair α q ∈ val H σ) :
    let poset := cohenPoset M.carrier κ hκM
    ∃ sel ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) (ZFSet.prod poset.P Q.P) sel ∧
      ∀ α ∈ aleph1In M.carrier, ∀ r ∈ poset.P, ∀ q ∈ Q.P,
        ZFSet.pair α (ZFSet.pair r q) ∈ sel →
        poset.Le r p₀ ∧ ∃ t ∈ apply F (ZFSet.pair α q), poset.Le r t := by
  let poset := cohenPoset M.carrier κ hκM
  have : TransitiveModel M.carrier := M.model
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hp₀M : p₀ ∈ M.carrier := TransitiveModel.trans poset.P_mem hp₀P
  have h1QM : ZFSet.prod (aleph1In M.carrier) Q.P ∈ M.carrier :=
    TransitiveModel.prod_mem h1M Q.P_mem
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn h1QM (antichainsIn_mem poset)).mp hFFuns
  let PQ := ZFSet.prod poset.P Q.P
  have hPQM : PQ ∈ M.carrier := TransitiveModel.prod_mem poset.P_mem Q.P_mem
  obtain ⟨δ, hδM, hδOrd, eWO, heWOM, heWOBij⟩ := exists_hasBijectionIn_ordinal (M := M.carrier) hPQM
  let Good := ZFSet.sep (fun z => ∃ α ∈ aleph1In M.carrier, ∃ pr ∈ PQ, z = ZFSet.pair α pr ∧
      ∃ r ∈ poset.P, ∃ q ∈ Q.P, pr = ZFSet.pair r q ∧ poset.Le r p₀ ∧
        ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair α q) S ∈ F ∧ ∃ t ∈ S, poset.Le r t)
    (ZFSet.prod (aleph1In M.carrier) PQ)
  have hGoodM : Good ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ pr ∈ ρ 2, ρ 0 = ZFSet.pair α pr ∧
          ∃ r ∈ ρ 3, ∃ q ∈ ρ 4, pr = ZFSet.pair r q ∧ ZFSet.pair r (ρ 5) ∈ ρ 6 ∧
            ∃ aq ∈ ρ 7, aq = ZFSet.pair α q ∧
              ∃ S ∈ ran (ρ 8), ZFSet.pair aq S ∈ ρ 8 ∧ ∃ t ∈ S, ZFSet.pair r t ∈ ρ 6) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.pair_mem 1 9 10).and (PureDelta0.bex 11 ((PureDelta0.isPair 4 1 0).and
            (PureDelta0.bex_ran 13 ((PureDelta0.pair_mem 1 0 14).and
              (PureDelta0.bex 0 (PureDelta0.pair_mem 4 0 13))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [aleph1In M.carrier, PQ, poset.P, Q.P, p₀, poset.le, ZFSet.prod (aleph1In M.carrier) Q.P, F]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact hPQM
        · exact poset.P_mem
        · exact Q.P_mem
        · exact hp₀M
        · exact poset.le_mem
        · exact h1QM
        · exact hFM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]
      refine exists_congr fun α => and_congr_right fun hα =>
        exists_congr fun pr => and_congr_right fun _ => and_congr_right fun _ =>
        exists_congr fun r => and_congr_right fun _ =>
        exists_congr fun q => and_congr_right fun hq => and_congr_right fun _ =>
        and_congr_right fun _ =>
        ⟨fun ⟨_, _, hEq, h⟩ => hEq ▸ h, fun h =>
          ⟨ZFSet.pair α q, ZFSet.pair_mem_prod.mpr ⟨hα, hq⟩, rfl, h⟩⟩)
      (TransitiveModel.prod_mem h1M hPQM)
  let sel := ZFSet.sep (fun z => ∃ α ∈ aleph1In M.carrier, ∃ pr ∈ PQ, z = ZFSet.pair α pr ∧
      ∃ i ∈ δ, ZFSet.pair i pr ∈ eWO ∧ ZFSet.pair α pr ∈ Good ∧
        ∀ j ∈ i, ∀ pr' ∈ PQ, ZFSet.pair j pr' ∈ eWO → ZFSet.pair α pr' ∉ Good)
    (ZFSet.prod (aleph1In M.carrier) PQ)
  have hSelM : sel ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ pr ∈ ρ 2, ρ 0 = ZFSet.pair α pr ∧
          ∃ i ∈ ρ 3, ZFSet.pair i pr ∈ ρ 4 ∧ ZFSet.pair α pr ∈ ρ 5 ∧
            ∀ j ∈ i, ∀ pr' ∈ ρ 2, ZFSet.pair j pr' ∈ ρ 4 → ZFSet.pair α pr' ∉ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 1 7).and ((PureDelta0.pair_mem 2 1 8).and
          (PureDelta0.ball 0 (PureDelta0.ball 6
            ((PureDelta0.pair_mem 1 0 9).imp (PureDelta0.pair_mem 4 0 10).not))))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [aleph1In M.carrier, PQ, δ, eWO, Good]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem h1M hPQM)
  have hSelFunc : ZFSet.IsFunc (aleph1In M.carrier) PQ sel := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    obtain ⟨H, hH, hp₀H, q₀, hq₀P, hαq₀H⟩ := hWitness α hα
    obtain ⟨t₀, ht₀F, ht₀H⟩ := (hFIff (ZFSet.pair α q₀) (ZFSet.pair_mem_prod.mpr ⟨hα,
      hq₀P⟩) H hH).mp hαq₀H
    obtain ⟨r₀, hr₀H, hr₀p₀, hr₀t₀⟩ := hH.directed hp₀H ht₀H
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hα, hq₀P⟩)
    have hpr₀In : ZFSet.pair r₀ q₀ ∈ PQ := ZFSet.pair_mem_prod.mpr ⟨hH.subset hr₀H, hq₀P⟩
    have hGood0 : ZFSet.pair α (ZFSet.pair r₀ q₀) ∈ Good := ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hpr₀In⟩, α, hα, ZFSet.pair r₀ q₀, hpr₀In, rfl,
        r₀, hH.subset hr₀H, q₀, hq₀P, rfl, hr₀p₀, apply F (ZFSet.pair α q₀),
        mem_ran.mpr ⟨_, hFapp⟩, hFapp, t₀, ht₀F, hr₀t₀⟩
    obtain ⟨i₀, hi₀δ, hi₀pr⟩ := heWOBij.2.2 _ hpr₀In
    let S : Set Ordinal.{u} :=
      { rk | ∃ i ∈ δ, rk = i.rank ∧ ∃ pr ∈ PQ, ZFSet.pair i pr ∈ eWO ∧ ZFSet.pair α pr ∈ Good }
    obtain ⟨i, hiδ, hirk, pr, hprPQ, hipr, hαpr⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨i₀.rank, i₀, hi₀δ, rfl, ZFSet.pair r₀ q₀, hpr₀In, hi₀pr, hGood0⟩
    have hMin : ∀ j ∈ i, ∀ pr' ∈ PQ, ZFSet.pair j pr' ∈ eWO → ZFSet.pair α pr' ∉ Good :=
      fun j hj pr' hpr' hjpr' hαpr' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨j, hδOrd.isTransitive _ hiδ hj, rfl, pr', hpr', hjpr', hαpr'⟩
          (hirk ▸ ZFSet.rank_lt_of_mem hj)
    refine ⟨pr, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hprPQ⟩, α, hα, pr, hprPQ, rfl,
      i, hiδ, hipr, hαpr, hMin⟩, fun pr' hpr' => ?_⟩
    obtain ⟨_, _, _, _, hpr'PQ, hp, i', hi'δ, hi'pr', hαpr', hMin'⟩ := ZFSet.mem_sep.mp hpr'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rcases ZFSet.IsOrdinal.mem_trichotomous (hδOrd.mem hi'δ) (hδOrd.mem hiδ) with hlt | heq | hgt
    · exact (hMin i' hlt pr' hpr'PQ hi'pr' hαpr').elim
    · exact (isFunction_of_isFunc heWOBij.1.1).2 i pr' pr (heq ▸ hi'pr') hipr
    · exact (hMin' i hgt pr hprPQ hipr hαpr).elim
  refine ⟨sel, hSelM, hSelFunc, fun α _ r _ q _ hαpr => ?_⟩
  obtain ⟨_, _, _, _, _, hp, _, _, _, hGα, _⟩ := ZFSet.mem_sep.mp hαpr
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  obtain ⟨_, _, _, _, _, hp2, r', _, q', _, hEq, hrp₀, S, _, hFS, t, htS, hrt⟩ :=
    ZFSet.mem_sep.mp hGα
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  have hSEq : S = apply F (ZFSet.pair α q) :=
    (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hFS).symm
  exact ⟨hrp₀, t, hSEq ▸ htS, hrt⟩

/-- The two coordinates `f : ω₁ → P` and `h : ω₁ → Q` of `sel` belong to `M`. -/
private theorem cohen_ccc_extract_fh {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset Q : ForcingPoset M) {p₀ F sel : ZFSet.{u}}
    (hSelM : sel ∈ M)
    (hSelFunc : ZFSet.IsFunc (aleph1In M) (ZFSet.prod poset.P Q.P) sel)
    (hSelSpec : ∀ α ∈ aleph1In M, ∀ r ∈ poset.P, ∀ q ∈ Q.P,
      ZFSet.pair α (ZFSet.pair r q) ∈ sel →
      poset.Le r p₀ ∧ ∃ t ∈ apply F (ZFSet.pair α q), poset.Le r t) :
    ∃ f ∈ M, ∃ h ∈ M,
      ZFSet.IsFunc (aleph1In M) poset.P f ∧ ZFSet.IsFunc (aleph1In M) Q.P h ∧
      ∀ α ∈ aleph1In M,
        poset.Le (apply f α) p₀ ∧
        ∃ t ∈ apply F (ZFSet.pair α (apply h α)), poset.Le (apply f α) t := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let PQ := ZFSet.prod poset.P Q.P
  have hPQM : PQ ∈ M := TransitiveModel.prod_mem poset.P_mem Q.P_mem
  have h1QM : ZFSet.prod (aleph1In M) Q.P ∈ M := TransitiveModel.prod_mem h1M Q.P_mem
  let f := ZFSet.sep (fun z => ∃ α ∈ aleph1In M, ∃ r ∈ poset.P, z = ZFSet.pair α r ∧
      ∃ q ∈ Q.P, ZFSet.pair α (ZFSet.pair r q) ∈ sel) (ZFSet.prod (aleph1In M) poset.P)
  let h := ZFSet.sep (fun z => ∃ α ∈ aleph1In M, ∃ q ∈ Q.P, z = ZFSet.pair α q ∧
      ∃ r ∈ poset.P, ZFSet.pair α (ZFSet.pair r q) ∈ sel) (ZFSet.prod (aleph1In M) Q.P)
  have hfM : f ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ r ∈ ρ 2, ρ 0 = ZFSet.pair α r ∧
          ∃ q ∈ ρ 3, ∃ pr ∈ ρ 4, pr = ZFSet.pair r q ∧ ZFSet.pair α pr ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 2 1 0).and
          (PureDelta0.pair_mem 3 0 9))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, poset.P, Q.P, PQ, sel]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact poset.P_mem
        · exact Q.P_mem
        · exact hPQM
        · exact hSelM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun α => and_congr_right fun _ =>
        exists_congr fun r => and_congr_right fun hr => and_congr_right fun _ =>
        exists_congr fun q => and_congr_right fun hq =>
        ⟨fun ⟨_, _, hE, hm⟩ => hE ▸ hm, fun hm =>
          ⟨ZFSet.pair r q, ZFSet.pair_mem_prod.mpr ⟨hr, hq⟩, rfl, hm⟩⟩)
      (TransitiveModel.prod_mem h1M poset.P_mem)
  have hhM : h ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ q ∈ ρ 3, ρ 0 = ZFSet.pair α q ∧
          ∃ r ∈ ρ 2, ∃ pr ∈ ρ 4, pr = ZFSet.pair r q ∧ ZFSet.pair α pr ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 4 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 (PureDelta0.bex 7 ((PureDelta0.isPair 1 2 0).and
          (PureDelta0.pair_mem 3 0 9))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, poset.P, Q.P, PQ, sel]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact poset.P_mem
        · exact Q.P_mem
        · exact hPQM
        · exact hSelM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun α => and_congr_right fun _ =>
        exists_congr fun q => and_congr_right fun hq => and_congr_right fun _ =>
        exists_congr fun r => and_congr_right fun hr =>
        ⟨fun ⟨_, _, hE, hm⟩ => hE ▸ hm, fun hm =>
          ⟨ZFSet.pair r q, ZFSet.pair_mem_prod.mpr ⟨hr, hq⟩, rfl, hm⟩⟩) h1QM
  have hfFunc : ZFSet.IsFunc (aleph1In M) poset.P f := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    obtain ⟨pr, hαpr, hU⟩ := hSelFunc.2 α hα
    obtain ⟨r, hrP, q, hqP, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hSelFunc.1 hαpr)).2
    refine ⟨r, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hrP⟩, α, hα, r, hrP, rfl, q, hqP,
      hαpr⟩,
      fun r' hr' => ?_⟩
    obtain ⟨_, _, _, _, _, hpq, q', _, hαpr'⟩ := ZFSet.mem_sep.mp hr'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    exact (ZFSet.pair_inj.mp (hU _ hαpr')).1
  have hhFunc : ZFSet.IsFunc (aleph1In M) Q.P h := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    obtain ⟨pr, hαpr, hU⟩ := hSelFunc.2 α hα
    obtain ⟨r, hrP, q, hqP, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hSelFunc.1 hαpr)).2
    refine ⟨q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hqP⟩, α, hα, q, hqP, rfl, r, hrP,
      hαpr⟩,
      fun q' hq' => ?_⟩
    obtain ⟨_, _, _, _, _, hpq, r', _, hαpr'⟩ := ZFSet.mem_sep.mp hq'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    exact (ZFSet.pair_inj.mp (hU _ hαpr')).2
  refine ⟨f, hfM, h, hhM, hfFunc, hhFunc, fun α hα => ?_⟩
  obtain ⟨pr, hαpr, _⟩ := hSelFunc.2 α hα
  obtain ⟨r, hrP, q, hqP, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hSelFunc.1 hαpr)).2
  have hfEq : apply f α = r := apply_eq_of_mem (isFunction_of_isFunc hfFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hrP⟩, α, hα, r, hrP, rfl, q, hqP, hαpr⟩)
  have hhEq : apply h α = q := apply_eq_of_mem (isFunction_of_isFunc hhFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hqP⟩, α, hα, q, hqP, rfl, r, hrP, hαpr⟩)
  rw [hfEq, hhEq]; exact hSelSpec α hα r hrP q hqP hαpr

/-- A ccc poset `Q` of the ground model is ccc after forcing with `Add(ω, κ)`. The proof uses that
among `ℵ₁` conditions of `Add(ω, κ)` there are uncountably many which are pairwise compatible. -/
theorem cohenPoset_preserves_hasCCC (M : CTM.{u}) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset M.carrier κ hκM) G)
    (Q : ForcingPoset M.carrier) (hQCCC : HasCCC M.carrier Q) :
    HasCCC (M.extend (cohenPoset M.carrier κ hκM) hG).carrier
      { P := Q.P, le := Q.le, one := Q.one,
        P_mem := subset_genericExtension (cohenPoset M.carrier κ hκM) hG.one_mem Q.P_mem,
        le_mem := subset_genericExtension (cohenPoset M.carrier κ hκM) hG.one_mem Q.le_mem,
        one_mem := subset_genericExtension (cohenPoset M.carrier κ hκM) hG.one_mem Q.one_mem,
        one_mem_P := Q.one_mem_P, le_subset := Q.le_subset,
        le_refl := Q.le_refl, le_trans := Q.le_trans, le_one := Q.le_one } := by
  let poset := cohenPoset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  let Q' : ForcingPoset MG :=
    { P := Q.P, le := Q.le, one := Q.one,
      P_mem := hSub Q.P_mem, le_mem := hSub Q.le_mem, one_mem := hSub Q.one_mem,
      one_mem_P := Q.one_mem_P, le_subset := Q.le_subset,
      le_refl := Q.le_refl, le_trans := Q.le_trans, le_one := Q.le_one }
  have hCCC := cohenPoset_hasCCC (M := M.carrier) hκM
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hCCC hG
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  intro A hAMG hAnti
  by_contra hAUnc
  obtain ⟨g, hgMG, hgInj⟩ := hasInjectionIn_aleph1_of_not_isCountableIn (M := MG) hAMG hAUnc
  obtain ⟨σ, hσM, hσName, rfl⟩ := hgMG
  -- Formula `φAnti` with env `[ω₁, Q.P, Q.le, σ]`: `∀ α ∈ ω₁, ∃ q ∈ Q.P, (α, q) ∈ σ` and
  -- distinct `α, β ∈ ω₁` map to incompatible elements of `Q`!
  obtain ⟨φAnti, ρ, hρM, hρN, hReal⟩ := cohen_ccc_formula M hκM Q hσM hσName
  have hRealG : Realize MG φAnti (val G ∘ ρ) := (hReal G hG).mpr ⟨fun α hα => by
      obtain ⟨q, hαq, _⟩ := hgInj.1.2 α (h1Eq.symm ▸ hα)
      exact ⟨q, hAnti.1 (ZFSet.pair_mem_prod.mp (hgInj.1.1 hαq)).2, hαq⟩,
    fun α hα β hβ q₁ _ q₂ _ h1 h2 hne => by
      have hq₁A := (ZFSet.pair_mem_prod.mp (hgInj.1.1 h1)).2
      have hq₂A := (ZFSet.pair_mem_prod.mp (hgInj.1.1 h2)).2
      have hqne : q₁ ≠ q₂ := fun h => hne (hgInj.2 α (h1Eq.symm ▸ hα) β (h1Eq.symm ▸ hβ) q₁
        hq₁A h1 (h ▸ h2))
      exact hAnti.2 q₁ hq₁A q₂ hq₂A hqne⟩
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φAnti hρM hρN).mp hRealG
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  have hp₀M : p₀ ∈ M.carrier := TransitiveModel.trans poset.P_mem hp₀P
  have h1QM : ZFSet.prod (aleph1In M.carrier) Q.P ∈ M.carrier :=
    TransitiveModel.prod_mem h1M Q.P_mem
  obtain ⟨F, hFFuns, _, hFIff⟩ := ccc_nice_antichain_map M poset h1QM hσM hσName
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn h1QM (antichainsIn_mem poset)).mp hFFuns
  -- Pick `f : ω₁ → poset.P` and `h : ω₁ → Q.P` in `M` with `f(α) ≤ p₀` forcing `(α, h(α)) ∈ σ`!
  obtain ⟨sel, hSelM, hSelFunc, hSelSpec⟩ := cohen_ccc_build_sel M hκM Q hp₀P hFFuns hFIff
    (fun α hα => by
      obtain ⟨H, hH, hp₀H⟩ := exists_generic M poset hp₀P
      obtain ⟨q₀, hq₀P, hαq₀H⟩ :=
        ((hReal H hH).mp ((truth_lemma hH φAnti hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩)).1 α hα
      exact ⟨H, hH, hp₀H, q₀, hq₀P, hαq₀H⟩)
  obtain ⟨f, hfM, h, hhM, hfFunc, hhFunc, hPickSpec⟩ :=
    cohen_ccc_extract_fh poset Q hSelM hSelFunc hSelSpec
  -- Apply `cohenPoset_precaliber_aleph1` to `f`!
  obtain ⟨U, hUM, hUSub, hUUnc, hUCompat⟩ := cohenPoset_precaliber_aleph1 hκM hfM hfFunc
  let B := ran (restrict h U)
  have hBM : B ∈ M.carrier := ran_mem (restrict_mem hhM hUM)
  have hIncomp : ∀ α ∈ U, ∀ β ∈ U, α ≠ β → ¬ Q.Compat (apply h α) (apply h β) := by
    intro α hαU β hβU hne
    obtain ⟨hαp₀, tα, htαF, hαtα⟩ := hPickSpec α (hUSub hαU)
    obtain ⟨hβp₀, tβ, htβF, hβtβ⟩ := hPickSpec β (hUSub hβU)
    obtain ⟨w, hwP, hwα, hwβ⟩ := hUCompat α hαU β hβU
    obtain ⟨H, hH, hwH⟩ := exists_generic M poset hwP
    have hfαH := hH.upward hwH (apply_mem_codomain hfFunc (hUSub hαU)) hwα
    have hfβH := hH.upward hwH (apply_mem_codomain hfFunc (hUSub hβU)) hwβ
    have hp₀H := hH.upward hfαH hp₀P hαp₀
    have htαP := ((mem_antichainsIn poset).mp (apply_mem_codomain hFFunc
      (ZFSet.pair_mem_prod.mpr ⟨hUSub hαU, apply_mem_codomain hhFunc (hUSub hαU)⟩))).2.1 htαF
    have htβP := ((mem_antichainsIn poset).mp (apply_mem_codomain hFFunc
      (ZFSet.pair_mem_prod.mpr ⟨hUSub hβU, apply_mem_codomain hhFunc (hUSub hβU)⟩))).2.1 htβF
    have hαqH := (hFIff _ (ZFSet.pair_mem_prod.mpr ⟨hUSub hαU,
      apply_mem_codomain hhFunc (hUSub hαU)⟩)
      H hH).mpr ⟨tα, htαF, hH.upward hfαH htαP hαtα⟩
    have hβqH := (hFIff _ (ZFSet.pair_mem_prod.mpr ⟨hUSub hβU,
      apply_mem_codomain hhFunc (hUSub hβU)⟩)
      H hH).mpr ⟨tβ, htβF, hH.upward hfβH htβP hβtβ⟩
    exact ((hReal H hH).mp ((truth_lemma hH φAnti hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩)).2
      α (hUSub hαU) β (hUSub hβU) (apply h α) (apply_mem_codomain hhFunc (hUSub hαU))
      (apply h β) (apply_mem_codomain hhFunc (hUSub hβU)) hαqH hβqH hne
  have hBAnti : Q.IsAntichain B := by
    refine ⟨fun q hq => by
      obtain ⟨α, hαq⟩ := mem_ran.mp hq
      exact (ZFSet.pair_mem_prod.mp (hhFunc.1 (mem_restrict.mp hαq).1)).2,
      fun q₁ hq₁ q₂ hq₂ hne => ?_⟩
    obtain ⟨α, hαq₁⟩ := mem_ran.mp hq₁; obtain ⟨β, hβq₂⟩ := mem_ran.mp hq₂
    obtain ⟨hαq₁', _, hαU, _, hEq1⟩ := mem_restrict.mp hαq₁
    obtain ⟨hβq₂', _, hβU, _, hEq2⟩ := mem_restrict.mp hβq₂
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq1
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq2
    have hq₁Eq := apply_eq_of_mem (isFunction_of_isFunc hhFunc) hαq₁'
    have hq₂Eq := apply_eq_of_mem (isFunction_of_isFunc hhFunc) hβq₂'
    have hαne : α ≠ β := fun hEq =>
      hne (hq₁Eq.symm.trans ((hEq ▸ rfl : apply h α = apply h β).trans hq₂Eq))
    exact hq₁Eq ▸ hq₂Eq ▸ hIncomp α hαU β hβU hαne
  have hUInjB : HasInjectionIn M.carrier U B := by
    refine ⟨restrict h U, restrict_mem hhM hUM, ⟨fun z hz => by
      obtain ⟨hzh, α, hαU, q, rfl⟩ := mem_restrict.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hαU, mem_ran.mpr ⟨α, hz⟩⟩, fun α hαU => by
      obtain ⟨q, hαq, hu⟩ := hhFunc.2 α (hUSub hαU)
      exact ⟨q, mem_restrict.mpr ⟨hαq, α, hαU, q, rfl⟩,
        fun q' hq' => hu q' (mem_restrict.mp hq').1⟩⟩, fun α hαU β hβU q _ h1 h2 => ?_⟩
    by_contra hne
    have h1Eq := apply_eq_of_mem (isFunction_of_isFunc hhFunc) (mem_restrict.mp h1).1
    have h2Eq := apply_eq_of_mem (isFunction_of_isFunc hhFunc) (mem_restrict.mp h2).1
    have hqP := apply_mem_codomain hhFunc (hUSub hαU)
    exact hIncomp α hαU β hβU hne ⟨apply h α, hqP, Q.le_refl _ hqP,
      (h1Eq.trans h2Eq.symm) ▸ Q.le_refl _ hqP⟩
  exact hUUnc (isCountableIn_of_hasInjectionIn hUM hBM hUInjB (hQCCC B hBM hBAnti))

end

end TopologyByExample.Forcing
