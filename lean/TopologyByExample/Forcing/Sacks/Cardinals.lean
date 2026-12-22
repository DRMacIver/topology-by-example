/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Sacks.Localize
public import TopologyByExample.Forcing.Iteration.Succ
public import TopologyByExample.Forcing.Examples.LaverModel
public import TopologyByExample.Forcing.Examples.CichonInternal
public import TopologyByExample.Forcing.FSRandom.Bounding

/-!
# Cardinal Arithmetic and `𝔡 = 𝔟 = 𝔰 = 𝔱 = cov(ℳ) = ℵ₁` in Iterated Sacks Forcing

This module establishes the cardinal arithmetic and cardinal-invariant properties of the
length-`ω₂` countable-support iteration of Sacks forcing `sacksIterPoset M` over a ground model
`M ⊨ ZFC + GCH`:

1. **Cardinal upper bounds** (`hasInjectionIn_sacksIterP_aleph2`,
   `sacksIter_cardinal_upper_bounds`): `|P_α| ≤ ℵ₂`, `2^{ℵ₁} ≤ ℵ₂`, `𝔠 ≤ ℵ₂`, and `2^{ℵ₂} ≤ ℵ₃`.
2. **Stage-`α` Sacks reals and `ℵ₂ ≤ 𝔠`** (`sacksIter_stage`,
   `sacksIter_aleph2_injects_powerset_omega`, `sacksIter_cardinals`): each coordinate `α < ω₂^M`
   adds a new subset of `ω` over `M[G_α]` that lies in `M[G_{α+1}]`, yielding `¬ CH`, `𝔠 = ℵ₂`,
   `2^{ℵ₁} = 𝔠`, and `¬ (ℵ_ω ≤ 2^𝔠)`.
3. **Low dominating and Cichoń invariants** (`sacksIter_dominatingNumberEqAleph1In`,
   `sacksIter_boundingNumberEqAleph1In`, `sacksIter_splittingNumberEqAleph1In`,
   `sacksIter_towerNumberEqAleph1In`, `sacksIter_meagreCoveringEqAleph1In`): by `sacksIter_slalom`,
   ground-model reals `ω^ω ∩ M` remain dominating in `M[G]`, so `𝔡 = 𝔟 = 𝔰 = 𝔱 = cov(ℳ) = ℵ₁`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-! ## Section 1: Size of `sacksIterPoset` and Cardinal Upper Bounds -/

section CardinalsUpper

private theorem sacks_isFunction_wfRecGraph (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u})
    (a : ZFSet.{u}) : IsFunction (wfRecGraph G a) := by
  refine ⟨fun z hz => let ⟨x, _, hEq⟩ := mem_wfRecGraph.mp hz; ⟨x, wfRec G x, hEq⟩,
    fun x y₁ y₂ h1 h2 => ?_⟩
  obtain ⟨x₁, _, hE1⟩ := mem_wfRecGraph.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
  obtain ⟨x₂, _, hE2⟩ := mem_wfRecGraph.mp h2; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
  rfl

/-- Under `GCH`, if stage `P_γ` of the Sacks iteration has size `≤ ℵ₂`, then `laverNiceB M P_γ le_γ`
has size `≤ ℵ₂`. -/
private theorem hasInjectionIn_sacksNiceB_aleph2 (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {γ : ZFSet.{u}} (hγ2 : γ ∈ aleph2In M.carrier)
    (hPγ2 : HasInjectionIn M.carrier (csIterP M (sacksIterSpec M) γ) (aleph2In M.carrier)) :
    HasInjectionIn M.carrier
      (laverNiceB M.carrier (csIterP M (sacksIterSpec M) γ) (csIterLe M (sacksIterSpec M) γ))
      (aleph2In M.carrier) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hCH : CHIn M.carrier := gchIn_implies_chIn hGCH
  have hγIn : γ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hγ2
  let Pγ := csIterPoset M (sacksIterSpec M) hγIn
  have hccγ : HasAleph2CC M.carrier Pγ := sacksIter_stage_hasAleph2CC M hCH hγIn
  have hCkImgCnt : IsCountableIn M.carrier (finSeqsCkImg M.carrier) :=
    isCountableIn_of_hasSurjectionIn (finSeqsCkImg_mem M.carrier)
      (finSeqs_mem_of_mem hW) ⟨finSeqsCkMap M.carrier, finSeqsCkMap_mem M.carrier,
        finSeqsCkMap_isFunc M.carrier, fun c hc => let ⟨s, hs, hcs⟩ := mem_finSeqsCkImg.mp hc
          ⟨s, hs, pair_mem_finSeqsCkMap.mpr ⟨hs, hcs⟩⟩⟩ isCountableIn_finSeqs_omega
  have hProdM := prod_mem (finSeqsCkImg_mem M.carrier) Pγ.P_mem
  have hProd2 : HasInjectionIn M.carrier (ZFSet.prod (finSeqsCkImg M.carrier) Pγ.P)
      (aleph2In M.carrier) :=
    hasInjectionIn_trans hProdM (prod_mem h2M h2M) h2M
      (hasInjectionIn_prod_map (finSeqsCkImg_mem M.carrier) Pγ.P_mem h2M h2M
        (hasInjectionIn_trans (finSeqsCkImg_mem M.carrier) hW h2M hCkImgCnt
          (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 2))) hPγ2)
      (hasInjectionIn_card_prod_self h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
  refine hasInjectionIn_aleph2_of_small_subsets_of_gch hGCH
    (laverNiceB_mem Pγ.P_mem Pγ.le_mem) hProdM hProd2
    (fun τ hτ => let ⟨hτM, hτSub, _⟩ := (mem_laverNiceB Pγ.P_mem).mp hτ
      (mem_powersetIn hProdM).mpr ⟨hτM, hτSub⟩)
    fun τ hτ => ?_
  obtain ⟨hτM, hτSub, hτAnti⟩ := (mem_laverNiceB Pγ.P_mem).mp hτ
  let Fib := ZFSet.sep (fun pr => ∃ c ∈ finSeqsCkImg M.carrier,
    ∃ B ∈ powersetIn M.carrier τ, pr = ZFSet.pair c B ∧
      (∀ z ∈ B, z ∈ τ ∧ ∃ q ∈ Pγ.P, z = ZFSet.pair c q) ∧
      ∀ q ∈ Pγ.P, ZFSet.pair c q ∈ τ → ZFSet.pair c q ∈ B)
    (ZFSet.prod (finSeqsCkImg M.carrier) (powersetIn M.carrier τ))
  have hFibM : Fib ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ c ∈ ρ 1, ∃ B ∈ ρ 2, ρ 0 = ZFSet.pair c B ∧
          (∀ z ∈ B, z ∈ ρ 3 ∧ ∃ q ∈ ρ 4, z = ZFSet.pair c q) ∧
          ∀ q ∈ ρ 4, ZFSet.pair c q ∈ ρ 3 → ZFSet.pair c q ∈ B) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and
          (PureDelta0.bex 7 (PureDelta0.isPair 3 0 1)))).and
          (PureDelta0.ball 6 ((PureDelta0.pair_mem 2 0 6).imp (PureDelta0.pair_mem 2 0 1))))))
    exact sep_mem_of_definable ((hRaw.toDefinable1 (M := M.carrier)
      [finSeqsCkImg M.carrier, powersetIn M.carrier τ, τ, Pγ.P] fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact finSeqsCkImg_mem M.carrier
        · exact powersetIn_mem hτM
        · exact hτM
        · exact Pγ.P_mem).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (prod_mem (finSeqsCkImg_mem M.carrier) (powersetIn_mem hτM))
  have hFibFunc : ZFSet.IsFunc (finSeqsCkImg M.carrier) (powersetIn M.carrier τ) Fib := by
    refine ⟨ZFSet.sep_subset, fun c hc => ?_⟩
    let Bc := ZFSet.sep (fun z => ∃ q ∈ Pγ.P, z = ZFSet.pair c q) τ
    have hBcM : Bc ∈ M.carrier := sep_mem_of_definable
      (((PureDelta0.bex 1 (PureDelta0.isPair 3 0 1)).toDefinable1 [Pγ.P, c] fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl
          · exact Pγ.P_mem
          · exact hTrans (finSeqsCkImg_mem M.carrier) hc).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) hτM
    have hBcP : Bc ∈ powersetIn M.carrier τ := (mem_powersetIn hτM).mpr ⟨hBcM, ZFSet.sep_subset⟩
    refine ⟨Bc, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hc, hBcP⟩, c, hc, Bc, hBcP, rfl,
      fun z hz => ZFSet.mem_sep.mp hz,
      fun q hq hcq => ZFSet.mem_sep.mpr ⟨hcq, q, hq, rfl⟩⟩, fun B' hB' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, hB'1, hB'2⟩ := ZFSet.mem_sep.mp hB'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    ext z; rw [ZFSet.mem_sep]
    exact ⟨hB'1 z, fun ⟨hzτ, q, hq, hE⟩ => hE ▸ hB'2 q hq (hE ▸ hzτ)⟩
  have hτSubU : τ ⊆ ZFSet.sUnion (ran Fib) := fun z hz => by
    obtain ⟨c, hc, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hτSub hz)
    have hApp := pair_apply_mem (isFunction_of_isFunc hFibFunc)
      (dom_eq_of_isFunc hFibFunc ▸ hc)
    obtain ⟨_, _, _, _, _, hEq, _, hB2⟩ := ZFSet.mem_sep.mp hApp
    obtain ⟨rfl, hBEq⟩ := ZFSet.pair_inj.mp hEq
    exact ZFSet.mem_sUnion.mpr ⟨apply Fib c, mem_ran.mpr ⟨c, hApp⟩, hBEq ▸ hB2 q hq hz⟩
  refine hasInjectionIn_trans hτM (sUnion_mem (ran_mem hFibM)) h1M
    (hasInjectionIn_of_subset hτM hτSubU)
    (hasInjectionIn_sUnion_of_indexed_card h1M isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1) (finSeqsCkImg_mem M.carrier)
      (hasInjectionIn_trans (finSeqsCkImg_mem M.carrier) hW h1M hCkImgCnt
        (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1)))
      hFibM (isFunction_of_isFunc hFibFunc) (dom_eq_of_isFunc hFibFunc) fun c hc => ?_)
  have hApp := pair_apply_mem (isFunction_of_isFunc hFibFunc) (dom_eq_of_isFunc hFibFunc ▸ hc)
  obtain ⟨_, _, _, B, hBP, hEq, hB1, _⟩ := ZFSet.mem_sep.mp hApp
  obtain ⟨rfl, hBEq⟩ := ZFSet.pair_inj.mp hEq
  have hBM := ((mem_powersetIn hτM).mp hBP).1
  rw [hBEq]
  have hRanAnti : Pγ.IsAntichain (ran B) := by
    refine ⟨fun q hq => by
        obtain ⟨c', hc'q⟩ := mem_ran.mp hq
        obtain ⟨_, q', hq'P, hE⟩ := hB1 _ hc'q
        exact (ZFSet.pair_inj.mp hE).2 ▸ hq'P,
      fun p₁ hp₁ p₂ hp₂ hne => ?_⟩
    obtain ⟨c₁, hc₁⟩ := mem_ran.mp hp₁; obtain ⟨hc₁τ, q₁, hq₁, hE1⟩ := hB1 _ hc₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1.symm
    obtain ⟨c₂, hc₂⟩ := mem_ran.mp hp₂; obtain ⟨hc₂τ, q₂, hq₂, hE2⟩ := hB1 _ hc₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2.symm
    exact hτAnti c hc q₁ hq₁ q₂ hq₂ hc₁τ hc₂τ hne
  have hBInjRan : HasInjectionIn M.carrier B (ran B) := by
    let g := ZFSet.sep (fun pr => ∃ z ∈ B, ∃ q ∈ ran B, pr = ZFSet.pair z q ∧
      z = ZFSet.pair c q) (ZFSet.prod B (ran B))
    have hgM : g ∈ M.carrier := sep_mem_of_definable
      (((PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.isPair 5 0 1)))).toDefinable1 [B, ran B, c] fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact hBM
          · exact ran_mem hBM
          · exact hTrans (finSeqsCkImg_mem M.carrier) hc).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (prod_mem hBM (ran_mem hBM))
    refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun z hz => ?_⟩, fun z₁ _ z₂ _ q _ h1 h2 => ?_⟩
    · obtain ⟨_, q, hq, rfl⟩ := hB1 z hz
      have hqR : q ∈ ran B := mem_ran.mpr ⟨c, hz⟩
      refine ⟨q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hqR⟩,
        _, hz, q, hqR, rfl, rfl⟩, fun q' hq' => ?_⟩
      obtain ⟨_, _, _, _, _, hE1, hE2⟩ := ZFSet.mem_sep.mp hq'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
      exact (ZFSet.pair_inj.mp hE2).2.symm
    · obtain ⟨_, _, _, _, _, hE1, hz1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨_, _, _, _, _, hE2, hz2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
      exact hz1.trans hz2.symm
  exact hasInjectionIn_trans hBM (ran_mem hBM) h1M hBInjRan
    (hccγ (ran B) (ran_mem hBM) hRanAnti)

/-- Under `GCH`, every stage `csIterP M (sacksIterSpec M) α` (`α ≤ ω₂^M`) has size `≤ ℵ₂`. -/
theorem hasInjectionIn_sacksIterP_aleph2 (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {α : ZFSet.{u}} (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) :
    HasInjectionIn M.carrier (csIterP M (sacksIterSpec M) α) (aleph2In M.carrier) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  induction hrk : α.rank using WellFoundedLT.induction generalizing α with
  | ind rk ih =>
    have hαM := csIter_mem_M (sacksIterSpec M) hα
    have hαSub2 := csIter_subset_kappa (sacksIterSpec M) hα
    have hPαM := csIterP_mem (sacksIterSpec M) hαM
    have hStageB2 : ∀ γ ∈ α,
        HasInjectionIn M.carrier
          (laverNiceB M.carrier (csIterP M (sacksIterSpec M) γ) (csIterLe M (sacksIterSpec M) γ))
          (aleph2In M.carrier) := fun γ hγα =>
      hasInjectionIn_sacksNiceB_aleph2 M hGCH (hαSub2 hγα)
        (ih γ.rank (hrk ▸ ZFSet.rank_lt_of_mem hγα) (ZFSet.mem_insert_of_mem _ (hαSub2 hγα)) rfl)
    let rα := wfRecGraph (csIterStep M (sacksIterSpec M)) α
    have hrαM : rα ∈ M.carrier := wfRecGraph_mem
      (fun _ hx _ hr => csIterStep_mem (sacksIterSpec M) hx hr)
      (definable3_csIterStep (sacksIterSpec M)) hαM
    obtain ⟨Uα, hUαM, hUαMem⟩ := exists_csIterStepU (sacksIterSpec M) hαM hrαM
    let BMap := ZFSet.sep (fun pr => ∃ γ ∈ α, ∃ B ∈ powersetIn M.carrier Uα,
      pr = ZFSet.pair γ B ∧ ∃ Pγ leγ, ZFSet.pair γ (ZFSet.pair Pγ leγ) ∈ rα ∧
        B = laverNiceB M.carrier Pγ leγ) (ZFSet.prod α (powersetIn M.carrier Uα))
    have hBMapM : BMap ∈ M.carrier := by
      have hBDef := definable_laverNiceB M.carrier
      have hD1 : Definable1 M.carrier (fun pr => ∃ γ ∈ α,
          ∃ B ∈ powersetIn M.carrier Uα, pr = ZFSet.pair γ B ∧
            ∃ pairPL ∈ ran rα, ZFSet.pair γ pairPL ∈ rα ∧
              ∃ Pγ ∈ M.carrier, ∃ leγ ∈ M.carrier,
                pairPL = ZFSet.pair Pγ leγ ∧ B = laverNiceB M.carrier Pγ leγ) :=
        (DefinablePred.bex_const hTrans hαM
          (DefinablePred.bex_const hTrans (powersetIn_mem hUαM)
            ((Delta0Pred.isPair hTrans nonempty 1 0 2).toDefinable.and
              (DefinablePred.bex_const hTrans (ran_mem hrαM)
                ((Delta0Pred.pair_mem_const hTrans nonempty hrαM 2 0).toDefinable.and
                  (DefinablePred.ex (DefinablePred.ex
                    ((Delta0Pred.isPair hTrans nonempty 1 0 2).toDefinable.and
                      (hBDef.reindex (fun | 0 => 1 | 1 => 0 | _ => 3)))))))))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
      refine sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) (prod_mem hαM (powersetIn_mem hUαM))
      refine exists_congr fun γ => and_congr_right fun hγα => exists_congr fun B =>
        and_congr_right fun _ => and_congr_right fun _ =>
        ⟨fun ⟨pr, _, hγpr, Pγ, _, leγ, _, hEq, hB⟩ => ⟨Pγ, leγ, hEq ▸ hγpr, hB⟩,
          fun ⟨Pγ, leγ, hγpr, hB⟩ => by
            obtain ⟨_, rfl, rfl⟩ := (pair_mem_wfRecGraph_csIter (sacksIterSpec M)).mp hγpr
            exact ⟨ZFSet.pair _ _, mem_ran.mpr ⟨γ, hγpr⟩, hγpr,
              _, csIterP_mem (sacksIterSpec M) (hTrans hαM hγα),
              _, csIterLe_mem (sacksIterSpec M) (hTrans hαM hγα), rfl, hB⟩⟩
    have hrαFn : IsFunction rα := sacks_isFunction_wfRecGraph (csIterStep M (sacksIterSpec M)) α
    have hBMapFunc : ZFSet.IsFunc α (powersetIn M.carrier Uα) BMap := by
      refine ⟨ZFSet.sep_subset, fun γ hγα => ?_⟩
      have hγPair : ZFSet.pair γ (ZFSet.pair (csIterP M (sacksIterSpec M) γ)
          (csIterLe M (sacksIterSpec M) γ)) ∈ rα :=
        (pair_mem_wfRecGraph_csIter (sacksIterSpec M)).mpr ⟨hγα, rfl, rfl⟩
      let Bγ := laverNiceB M.carrier (csIterP M (sacksIterSpec M) γ)
        (csIterLe M (sacksIterSpec M) γ)
      have hBγM : Bγ ∈ M.carrier := laverNiceB_mem
        (csIterP_mem (sacksIterSpec M) (hTrans hαM hγα))
        (csIterLe_mem (sacksIterSpec M) (hTrans hαM hγα))
      have hBγP : Bγ ∈ powersetIn M.carrier Uα :=
        (mem_powersetIn hUαM).mpr ⟨hBγM, fun x hx =>
          (hUαMem x).mpr ⟨hrαFn, γ, hγα, _, _, hγPair, hx⟩⟩
      refine ⟨Bγ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγα, hBγP⟩, γ, hγα, Bγ, hBγP, rfl,
        _, _, hγPair, rfl⟩, fun B' hB' => ?_⟩
      obtain ⟨_, _, _, _, _, hEq, P', le', hγP', hB'Eq⟩ := ZFSet.mem_sep.mp hB'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hrαFn.2 γ _ _ hγP' hγPair)
      exact hB'Eq
    have hUαSub : Uα ⊆ ZFSet.sUnion (ran BMap) := fun x hx => by
      obtain ⟨_, γ, hγα, Pγ, leγ, hγP, hxB⟩ := (hUαMem x).mp hx
      have hγPair : ZFSet.pair γ (ZFSet.pair (csIterP M (sacksIterSpec M) γ)
          (csIterLe M (sacksIterSpec M) γ)) ∈ rα :=
        (pair_mem_wfRecGraph_csIter (sacksIterSpec M)).mpr ⟨hγα, rfl, rfl⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hrαFn.2 γ _ _ hγP hγPair)
      have hApp := pair_apply_mem (isFunction_of_isFunc hBMapFunc)
        (dom_eq_of_isFunc hBMapFunc ▸ hγα)
      obtain ⟨_, _, _, _, _, hEq, P', le', hγP', hBEq⟩ := ZFSet.mem_sep.mp hApp
      obtain ⟨rfl, hAEq⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hrαFn.2 γ _ _ hγP' hγPair)
      exact ZFSet.mem_sUnion.mpr ⟨apply BMap γ, mem_ran.mpr ⟨γ, hApp⟩, hAEq ▸ hBEq.symm ▸ hxB⟩
    have hUα2 : HasInjectionIn M.carrier Uα (aleph2In M.carrier) := by
      refine hasInjectionIn_trans hUαM (sUnion_mem (ran_mem hBMapM)) h2M
        (hasInjectionIn_of_subset hUαM hUαSub)
        (hasInjectionIn_sUnion_of_indexed_card h2M isCardinalIn_aleph2In
          (omega_subset_alephNatIn 2) hαM (hasInjectionIn_of_subset hαM hαSub2)
          hBMapM (isFunction_of_isFunc hBMapFunc) (dom_eq_of_isFunc hBMapFunc) fun γ hγα => ?_)
      have hApp := pair_apply_mem (isFunction_of_isFunc hBMapFunc)
        (dom_eq_of_isFunc hBMapFunc ▸ hγα)
      obtain ⟨_, _, _, _, _, hEq, P', le', hγP', hBEq⟩ := ZFSet.mem_sep.mp hApp
      obtain ⟨rfl, hAEq⟩ := ZFSet.pair_inj.mp hEq
      have hγPair : ZFSet.pair γ (ZFSet.pair (csIterP M (sacksIterSpec M) γ)
          (csIterLe M (sacksIterSpec M) γ)) ∈ rα :=
        (pair_mem_wfRecGraph_csIter (sacksIterSpec M)).mpr ⟨hγα, rfl, rfl⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hrαFn.2 γ _ _ hγP' hγPair)
      rw [hAEq, hBEq]; exact hStageB2 γ hγα
    have hProdM := prod_mem hαM hUαM
    have hProd2 : HasInjectionIn M.carrier (ZFSet.prod α Uα) (aleph2In M.carrier) :=
      hasInjectionIn_trans hProdM (prod_mem h2M h2M) h2M
        (hasInjectionIn_prod_map hαM hUαM h2M h2M (hasInjectionIn_of_subset hαM hαSub2) hUα2)
        (hasInjectionIn_card_prod_self h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
    refine hasInjectionIn_aleph2_of_small_subsets_of_gch hGCH hPαM hProdM hProd2 (fun p hp => ?_)
      fun p hp => ?_
    · have hpS := (mem_csIterP (sacksIterSpec M) hα).mp hp
      refine (mem_powersetIn hProdM).mpr ⟨hpS.1, fun z hz => ?_⟩
      obtain ⟨γ, v, rfl⟩ := hpS.2.1.1 z hz
      have hγd : γ ∈ dom p := mem_dom.mpr ⟨v, hz⟩
      have hγα : γ ∈ α := hpS.2.2.1 hγd
      have hvEq : v = apply p γ := (apply_eq_of_mem hpS.2.1 hz).symm
      have hvB : v ∈ (sacksIterSpec M).stageB γ (csIterP M (sacksIterSpec M) γ)
          (csIterLe M (sacksIterSpec M) γ) :=
        (csIterStageQ_B (sacksIterSpec M) (hαSub2 hγα)) ▸ (hvEq ▸ (hpS.2.2.2.2 γ hγα hγd).1)
      exact ZFSet.pair_mem_prod.mpr ⟨hγα, (hUαMem v).mpr ⟨hrαFn, γ, hγα, _, _,
        (pair_mem_wfRecGraph_csIter (sacksIterSpec M)).mpr ⟨hγα, rfl, rfl⟩, hvB⟩⟩
    · have hpS := (mem_csIterP (sacksIterSpec M) hα).mp hp
      let π := ZFSet.sep (fun pr => ∃ z ∈ p, ∃ γ ∈ dom p, ∃ v ∈ Uα,
        z = ZFSet.pair γ v ∧ pr = ZFSet.pair z γ) (ZFSet.prod p (dom p))
      have hπM : π ∈ M.carrier := sep_mem_of_definable
        (((PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
            ((PureDelta0.isPair 1 0 2).and (PureDelta0.isPair 2 1 3))))).toDefinable1
          [p, dom p, Uα] fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl
            · exact hpS.1
            · exact dom_mem hpS.1
            · exact hUαM).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) (prod_mem hpS.1 (dom_mem hpS.1))
      have hpInjDom : HasInjectionIn M.carrier p (dom p) := by
        refine ⟨π, hπM, ⟨ZFSet.sep_subset, fun z hz => ?_⟩, fun z₁ hz₁ z₂ hz₂ γ _ h1 h2 => ?_⟩
        · obtain ⟨γ, v, rfl⟩ := hpS.2.1.1 z hz
          have hγd : γ ∈ dom p := mem_dom.mpr ⟨v, hz⟩
          have hγα : γ ∈ α := hpS.2.2.1 hγd
          have hvB : v ∈ (sacksIterSpec M).stageB γ (csIterP M (sacksIterSpec M) γ)
              (csIterLe M (sacksIterSpec M) γ) :=
            (csIterStageQ_B (sacksIterSpec M) (hαSub2 hγα)) ▸
              ((apply_eq_of_mem hpS.2.1 hz).symm ▸ (hpS.2.2.2.2 γ hγα hγd).1)
          have hvU : v ∈ Uα := (hUαMem v).mpr ⟨hrαFn, γ, hγα, _, _,
            (pair_mem_wfRecGraph_csIter (sacksIterSpec M)).mpr ⟨hγα, rfl, rfl⟩, hvB⟩
          refine ⟨γ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hγd⟩,
            _, hz, γ, hγd, v, hvU, rfl, rfl⟩, fun γ' hγ' => ?_⟩
          obtain ⟨_, _, _, γ'', _, v'', _, hzEq, hEq⟩ := ZFSet.mem_sep.mp hγ'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          exact (ZFSet.pair_inj.mp hzEq).1.symm
        · obtain ⟨_, _, _, _, _, v₁, _, hz1, hE1⟩ := ZFSet.mem_sep.mp h1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
          obtain ⟨_, _, _, _, _, v₂, _, hz2, hE2⟩ := ZFSet.mem_sep.mp h2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
          rw [hz1, hz2, hpS.2.1.2 γ v₁ v₂ (hz1 ▸ hz₁) (hz2 ▸ hz₂)]
      exact hasInjectionIn_trans hpS.1 (dom_mem hpS.1) h1M hpInjDom
        (hasInjectionIn_trans (dom_mem hpS.1) hW h1M hpS.2.2.2.1
          (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1)))

/-- Cardinal upper bounds in `M[G]` for `G` generic for `sacksIterPoset M` under `GCH`:
`𝒫^{M[G]}(ω₁) ↪ ω₂`, `𝒫^{M[G]}(ω) ↪ ω₂`, and `𝒫^{M[G]}(ω₂) ↪ ω₃`. -/
theorem sacksIter_cardinal_upper_bounds (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (sacksIterPoset M) G) :
    let MG := (M.extend (sacksIterPoset M) hG).carrier
    haveI : TransitiveModel MG := (M.extend (sacksIterPoset M) hG).model
    HasInjectionIn MG (powersetIn MG (aleph1In MG)) (aleph2In MG) ∧
    HasInjectionIn MG (powersetIn MG ZFSet.omega.{u}) (aleph2In MG) ∧
    HasInjectionIn MG (powersetIn MG (aleph2In MG)) (aleph3In MG) := by
  have : TransitiveModel M.carrier := M.model
  let P2 := sacksIterPoset M
  let MG := (M.extend P2 hG).carrier
  have : TransitiveModel MG := (M.extend P2 hG).model
  have hCH : CHIn M.carrier := gchIn_implies_chIn hGCH
  have hProp := sacksIterPoset_isProper M
  have hcc := sacksIterPoset_hasAleph2CC M hCH
  have h1Eq : aleph1In MG = aleph1In M.carrier :=
    proper_and_aleph2CC_preserves_alephNat M P2 hProp hcc hG 1
  have h2Eq : aleph2In MG = aleph2In M.carrier :=
    proper_and_aleph2CC_preserves_alephNat M P2 hProp hcc hG 2
  have h3Eq : aleph3In MG = aleph3In M.carrier :=
    proper_and_aleph2CC_preserves_alephNat M P2 hProp hcc hG 3
  have hP2Size : HasInjectionIn M.carrier P2.P (aleph2In M.carrier) :=
    hasInjectionIn_sacksIterP_aleph2 M hGCH (ZFSet.mem_insert _ _)
  have hAnt2 : HasInjectionIn M.carrier (antichainsIn M.carrier P2) (aleph2In M.carrier) :=
    hasInjectionIn_aleph2_of_small_subsets_of_gch hGCH (antichainsIn_mem P2) P2.P_mem hP2Size
      (fun A hA => let ⟨hAM, hAAnti⟩ := (mem_antichainsIn P2).mp hA
        (mem_powersetIn P2.P_mem).mpr ⟨hAM, hAAnti.1⟩)
      fun A hA => let ⟨hAM, hAAnti⟩ := (mem_antichainsIn P2).mp hA; hcc A hAM hAAnti
  have hLift : ∀ {A B}, HasInjectionIn M.carrier A B → HasInjectionIn MG A B :=
    fun ⟨f, hfM, hfI⟩ => ⟨f, subset_genericExtension P2 hG.one_mem hfM, hfI⟩
  have hPow1 : HasInjectionIn MG (powersetIn MG (aleph1In MG)) (aleph2In MG) := by
    rw [h1Eq, h2Eq]
    have hF1Ant := ccc_powersetIn_injects_funsIn_antichains M P2 hG aleph1In_mem
    have hAntTo2 := hasInjectionIn_funsIn_of_codomain aleph1In_mem (antichainsIn_mem P2)
      aleph2In_mem hAnt2
    exact hasInjectionIn_trans (powersetIn_mem (h1Eq ▸ aleph1In_mem))
      (subset_genericExtension P2 hG.one_mem (funsIn_mem aleph1In_mem (antichainsIn_mem P2)))
      (subset_genericExtension P2 hG.one_mem aleph2In_mem) hF1Ant
      (hLift (hasInjectionIn_trans (funsIn_mem aleph1In_mem (antichainsIn_mem P2))
        (funsIn_mem aleph1In_mem aleph2In_mem) aleph2In_mem hAntTo2
        (hasInjectionIn_funsIn_aleph1_aleph2_of_gch hGCH)))
  have hPowW : HasInjectionIn MG (powersetIn MG ZFSet.omega.{u}) (aleph2In MG) :=
    hasInjectionIn_trans (powersetIn_mem omega_mem) (powersetIn_mem aleph1In_mem) aleph2In_mem
      (hasInjectionIn_powersetIn_of_hasInjectionIn omega_mem aleph1In_mem
        (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1))) hPow1
  have hPow2 : HasInjectionIn MG (powersetIn MG (aleph2In MG)) (aleph3In MG) := by
    rw [h2Eq, h3Eq]
    have hF2Ant := ccc_powersetIn_injects_funsIn_antichains M P2 hG aleph2In_mem
    have hAntTo2 := hasInjectionIn_funsIn_of_codomain aleph2In_mem (antichainsIn_mem P2)
      aleph2In_mem hAnt2
    exact hasInjectionIn_trans (powersetIn_mem (h2Eq ▸ aleph2In_mem))
      (subset_genericExtension P2 hG.one_mem (funsIn_mem aleph2In_mem (antichainsIn_mem P2)))
      (subset_genericExtension P2 hG.one_mem aleph3In_mem) hF2Ant
      (hLift (hasInjectionIn_trans (funsIn_mem aleph2In_mem (antichainsIn_mem P2))
        (funsIn_mem aleph2In_mem aleph2In_mem) aleph3In_mem hAntTo2
        (hasInjectionIn_funsIn_aleph2_aleph2_of_gch hGCH)))
  exact ⟨hPow1, hPowW, hPow2⟩

end CardinalsUpper

/-! ## Section 2: Stage-`α` Sacks Reals and `ℵ₂ ≤ 𝔠` -/

section StageReals

/-- The initial Sacks extension at stage `α < ω₂^M`. -/
abbrev sacksStageModel (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sacksIterPoset M) G) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) :=
  M.extend (csIterPoset M (sacksIterSpec M) (ZFSet.mem_insert_of_mem _ hα))
    (csIter_generic_restrict (sacksIterSpec M) (ZFSet.mem_insert_of_mem _ hα)
      (ZFSet.mem_insert _ _) (isOrdinal_aleph2In.isTransitive _ hα) hG)

/-- Stage inclusion `M[G_β] ⊆ M[G_α]` whenever `β ⊆ α < ω₂^M`. -/
theorem sacksStage_subset_stage (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sacksIterPoset M) G) {β α : ZFSet.{u}}
    (hβ : β ∈ aleph2In M.carrier) (hα : α ∈ aleph2In M.carrier) (hβα : β ⊆ α) :
    (sacksStageModel M hG hβ).carrier ⊆ (sacksStageModel M hG hα).carrier := by
  let S := sacksIterSpec M
  have hβIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ
  have hαIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  have h := (csIterInclEmbedding M S hβIn hαIn hβα).genericExtension_subset
    { p | p ∈ (csIterPoset M S hαIn).P ∧ p ∈ G }
  rw [csIterInclEmbedding_preimage] at h
  have hEq : { p | p ∈ (csIterPoset M S hβIn).P ∧
      p ∈ { p | p ∈ (csIterPoset M S hαIn).P ∧ p ∈ G } } =
      { p | p ∈ (csIterPoset M S hβIn).P ∧ p ∈ G } := by
    ext p; refine ⟨fun hp => ⟨hp.1, hp.2.2⟩, fun hp => ⟨hp.1, ?_, hp.2⟩⟩
    exact csIterP_mono S (M.model.trans aleph2In_mem hβ) (M.model.trans aleph2In_mem hα) hβα hp.1
  rw [hEq] at h
  exact h

/-- Stage inclusion `M[G_α] ⊆ M[G]`. -/
theorem sacksStage_subset (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sacksIterPoset M) G) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) :
    (sacksStageModel M hG hα).carrier ⊆ (M.extend (sacksIterPoset M) hG).carrier := by
  have h := (csIterInclEmbedding M (sacksIterSpec M) (ZFSet.mem_insert_of_mem _ hα)
    (ZFSet.mem_insert _ _) (isOrdinal_aleph2In.isTransitive _ hα)).genericExtension_subset G
  rw [csIterInclEmbedding_preimage] at h
  exact h

private theorem csIterSucc_split_full (s : CSIterSucc.Stage.{u}) {K : Set ZFSet.{u}}
    (hK : IsGeneric s.pre K) (he : s.K = K)
    {Q : ForcingPoset (s.M.extend s.pre hK).carrier} (hQ : s.Q.eval hK = Q) :
    ∃ H, ∃ hH : IsGeneric Q H,
      s.after.carrier = ((s.M.extend s.pre hK).extend Q hH).carrier ∧
      (∀ T ∈ H, ∃ p ∈ s.J, s.α ∈ dom p ∧ val K (apply p s.α) = T) ∧
      ∀ p ∈ s.J, s.α ∈ dom p → val K (apply p s.α) ∈ H := by
  subst K Q
  exact ⟨s.H, s.hH, s.after_eq_step, fun _ hT => hT, fun _ hp => s.coord_mem hp⟩

/-- Successor-stage splitting for iterated Sacks forcing: at every `α < ω₂^M`, `G_{α+1}` splits
as `G_α * H_α` where `H_α` is generic for `sacksPoset M[G_α]` and
`M[G_α][H_α] = M[G_{α+1}] ⊆ M[G]`. -/
theorem sacksIter_stage (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sacksIterPoset M) G) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) :
    let N := sacksStageModel M hG hα
    let K := { p | p ∈ (csIterPoset M (sacksIterSpec M)
      (ZFSet.mem_insert_of_mem _ hα)).P ∧ p ∈ G }
    let hα1 : insert α α ∈ aleph2In M.carrier := isLimitOrdinal_aleph2In.2.2 _ hα
    ∃ H, ∃ hH : IsGeneric (sacksPoset N.carrier) H,
      (sacksStageModel M hG hα1).carrier = (N.extend _ hH).carrier ∧
      (∀ T ∈ H, ∃ p ∈ G, α ∈ dom p ∧ val K (apply p α) = T) ∧
      ∀ p ∈ G, α ∈ dom p → val K (apply p α) ∈ H := by
  let S := sacksIterSpec M
  have hs : insert α α ∈ aleph2In M.carrier := isLimitOrdinal_aleph2In.2.2 _ hα
  have hi := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hs
  have lo := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  have he := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  have hsub := isOrdinal_aleph2In.isTransitive _ hs
  have hJ := csIter_generic_restrict S hi he hsub hG
  have hK := csIter_generic_restrict S lo he (isOrdinal_aleph2In.isTransitive _ hα) hG
  let s : CSIterSucc.Stage := ⟨M, _, S, α, hα, hi, _, hJ⟩
  have hk : s.K = { p | p ∈ s.pre.P ∧ p ∈ G } := by
    refine Set.ext fun _ => ⟨fun h => ⟨h.1, h.2.2⟩, fun h => ⟨h.1, ?_, h.2⟩⟩
    exact csIterP_mono S s.index_mem (csIter_mem_M S hi) s.lo_subset h.1
  obtain ⟨H, hH, hafter, hsurj, hcoord⟩ :=
    csIterSucc_split_full s hK hk (sacksIterStageQ_eval M hα hK)
  refine ⟨H, hH, hafter, fun T hT => ?_, fun p hp ha => ?_⟩
  · obtain ⟨p, hpJ, hαp, rfl⟩ := hsurj T hT
    exact ⟨p, hpJ.2, hαp, rfl⟩
  · have hr := csIter_le_restrict_self S hi he hsub (hG.subset hp)
    have hpJ : restrict p (insert α α) ∈ s.J :=
      ⟨(csIter_le_restrict S hi he hr).mem_left, hG.upward hp hr.mem_right hr⟩
    have ha' : α ∈ dom (restrict p (insert α α)) := by
      rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨ha, ZFSet.mem_insert _ _⟩
    have h := hcoord _ hpJ ha'
    rwa [apply_restrict ((mem_csIterP S he).mp (hG.subset hp)).2.1 ha (ZFSet.mem_insert _ _)] at h

private theorem sacks_pureDelta0_isRestrict (tIdx mIdx rIdx : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ rIdx = restrict (ρ tIdx) (ρ mIdx)) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ pr ∈ ρ rIdx, pr ∈ ρ tIdx ∧ ∃ a b, pr = ZFSet.pair a b ∧ a ∈ ρ mIdx) ∧
      (∀ pr ∈ ρ tIdx, ∀ a b, pr = ZFSet.pair a b → a ∈ ρ mIdx → pr ∈ ρ rIdx)) :=
    (PureDelta0.ball rIdx ((PureDelta0.mem 0 (tIdx + 1)).and
      (PureDelta0.bex_pair 0 (PureDelta0.mem 1 (mIdx + 3))))).and
    (PureDelta0.ball tIdx (PureDelta0.ball_pair 0
      ((PureDelta0.mem 1 (mIdx + 3)).imp (PureDelta0.mem 2 (rIdx + 3)))))
  refine h.of_iff fun ρ => ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun pr => ?_, fun heq => heq ▸ ⟨?_, ?_⟩⟩
  · rw [mem_restrict]
    exact ⟨fun hpr => let ⟨hprt, a, b, hEq, ham⟩ := h1 pr hpr; ⟨hprt, a, ham, b, hEq⟩,
      fun ⟨hprt, a, ham, b, hEq⟩ => h2 pr hprt a b hEq ham⟩
  · intro pr hpr; obtain ⟨hprt, a, ham, b, hEq⟩ := mem_restrict.mp hpr; exact ⟨hprt, a, b, hEq, ham⟩
  · intro pr hprt a b hEq ham; exact mem_restrict.mpr ⟨hprt, a, ham, b, hEq⟩

private theorem sacks_pureDelta0_isOpairName0 (zIdx aIdx bIdx zeroIdx : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ zIdx = opairName (ρ zeroIdx) (ρ aIdx) (ρ bIdx)) := by
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ u₁ ∈ ρ zIdx, ∃ u₂ ∈ ρ zIdx, (∀ x ∈ ρ zIdx, x = u₁ ∨ x = u₂) ∧
        ∃ s₁ ∈ dom (ρ zIdx), u₁ = ZFSet.pair s₁ (ρ zeroIdx) ∧
          (∀ y ∈ s₁, y = ZFSet.pair (ρ aIdx) (ρ zeroIdx)) ∧
          ZFSet.pair (ρ aIdx) (ρ zeroIdx) ∈ s₁ ∧
        ∃ s₂ ∈ dom (ρ zIdx), u₂ = ZFSet.pair s₂ (ρ zeroIdx) ∧
          (∀ y ∈ s₂, y = ZFSet.pair (ρ aIdx) (ρ zeroIdx) ∨ y = ZFSet.pair (ρ bIdx) (ρ zeroIdx)) ∧
          ZFSet.pair (ρ aIdx) (ρ zeroIdx) ∈ s₂ ∧ ZFSet.pair (ρ bIdx) (ρ zeroIdx) ∈ s₂) :=
    PureDelta0.bex zIdx (PureDelta0.bex (zIdx + 1)
      ((PureDelta0.ball (zIdx + 2) ((PureDelta0.eq 0 2).or (PureDelta0.eq 0 1))).and
        (PureDelta0.bex_dom (zIdx + 2)
          ((PureDelta0.isPair 0 (zeroIdx + 3) 2).and
            ((PureDelta0.ball 0 (PureDelta0.isPair (aIdx + 4) (zeroIdx + 4) 0)).and
              ((PureDelta0.pair_mem (aIdx + 3) (zeroIdx + 3) 0).and
                (PureDelta0.bex_dom (zIdx + 3)
                  ((PureDelta0.isPair 0 (zeroIdx + 4) 2).and
                    ((PureDelta0.ball 0 ((PureDelta0.isPair (aIdx + 5) (zeroIdx + 5) 0).or
                        (PureDelta0.isPair (bIdx + 5) (zeroIdx + 5) 0))).and
                      ((PureDelta0.pair_mem (aIdx + 4) (zeroIdx + 4) 0).and
                        (PureDelta0.pair_mem (bIdx + 4) (zeroIdx + 4) 0)))))))))))
  refine hRaw.of_iff fun ρ => ⟨?_, ?_⟩
  · rintro ⟨u₁, hu₁, u₂, hu₂, hAll, s₁, _, rfl, hs₁All, hs₁a, s₂, _, rfl, hs₂All, hs₂a, hs₂b⟩
    have hs₁Eq : s₁ = upairName (ρ zeroIdx) (ρ aIdx) (ρ aIdx) := ZFSet.ext fun y => by
      rw [upairName, ZFSet.mem_pair]
      exact ⟨fun hy => Or.inl (hs₁All y hy), fun h => h.elim (· ▸ hs₁a) (· ▸ hs₁a)⟩
    have hs₂Eq : s₂ = upairName (ρ zeroIdx) (ρ aIdx) (ρ bIdx) := ZFSet.ext fun y => by
      rw [upairName, ZFSet.mem_pair]
      exact ⟨hs₂All y, fun h => h.elim (· ▸ hs₂a) (· ▸ hs₂b)⟩
    ext x; rw [opairName, upairName, ZFSet.mem_pair, ← hs₁Eq, ← hs₂Eq]
    exact ⟨hAll x, fun h => h.elim (· ▸ hu₁) (· ▸ hu₂)⟩
  · intro hEq; rw [hEq]
    let s₁ := upairName (ρ zeroIdx) (ρ aIdx) (ρ aIdx)
    let s₂ := upairName (ρ zeroIdx) (ρ aIdx) (ρ bIdx)
    have h1 : ZFSet.pair s₁ (ρ zeroIdx) ∈ opairName (ρ zeroIdx) (ρ aIdx) (ρ bIdx) :=
      ZFSet.mem_pair.mpr (Or.inl rfl)
    have h2 : ZFSet.pair s₂ (ρ zeroIdx) ∈ opairName (ρ zeroIdx) (ρ aIdx) (ρ bIdx) :=
      ZFSet.mem_pair.mpr (Or.inr rfl)
    refine ⟨_, h1, _, h2, fun x hx => ZFSet.mem_pair.mp hx,
      s₁, mem_dom.mpr ⟨_, h1⟩, rfl,
      fun y hy => (ZFSet.mem_pair.mp hy).elim id id, ZFSet.mem_pair.mpr (Or.inl rfl),
      s₂, mem_dom.mpr ⟨_, h2⟩, rfl,
      fun y hy => ZFSet.mem_pair.mp hy, ZFSet.mem_pair.mpr (Or.inl rfl),
      ZFSet.mem_pair.mpr (Or.inr rfl)⟩

/-- `PureDelta0` predicate stating that every node `t ∈ T` of length `> n` has bit `b` at `n`. -/
private theorem pureDelta0_sacksForcesBit :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ t ∈ ρ 0, ρ 1 ∈ dom t → ZFSet.pair (ρ 1) (ρ 2) ∈ t) :=
  PureDelta0.ball 0 ((PureDelta0.mem_dom 2 0).imp (PureDelta0.pair_mem 2 3 0))

/-- Helper: build the ambient set of pair names `{ opairName ∅ (check ∅ α) (check ∅ n) |
α ∈ ω₂^M, n ∈ ω }` inside `M`. -/
private theorem exists_aleph2OmegaPairNames (M : CTM.{u}) :
    ∃ A ∈ M.carrier, ∀ z, z ∈ A ↔
      ∃ α ∈ aleph2In M.carrier, ∃ n ∈ ZFSet.omega.{u},
        z = opairName ∅ (check ∅ α) (check ∅ n) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem M.carrier
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hCk := definable2_check (M := M.carrier) h0M
  have hOp := ((sacks_pureDelta0_isOpairName0 0 1 2 3).toDefinablePred.reindex
    (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)).spec h0M
  let R (pr y : ZFSet.{u}) : Prop :=
    ∃ α ∈ aleph2In M.carrier, ∃ n ∈ ZFSet.omega.{u}, pr = ZFSet.pair α n ∧
      ∃ cα ∈ M.carrier, cα = check ∅ α ∧ ∃ cn ∈ M.carrier, cn = check ∅ n ∧
        y = opairName ∅ cα cn
  have hRDef : Definable2 M.carrier R :=
    (DefinablePred.bex_const hTrans h2M (DefinablePred.bex_const hTrans hW
      ((Delta0Pred.isPair hTrans nonempty 1 0 2).toDefinable.and
        (DefinablePred.ex ((hCk.reindex (fun | 0 => 2 | _ => 0)).and
          (DefinablePred.ex ((hCk.reindex (fun | 0 => 2 | _ => 0)).and
            (hOp.reindex (fun | 0 => 5 | 1 => 1 | _ => 0))))))))).of_iff fun _ _ => by
      simp only [R, Function.comp_apply, envCons_zero, envCons_succ]
  obtain ⟨A, hAM, hAMem⟩ := replacement_of_definable hRDef (prod_mem h2M hW) fun pr hpr => by
    obtain ⟨α, hα, n, hn, rfl⟩ := ZFSet.mem_prod.mp hpr
    have hyM : opairName ∅ (check ∅ α) (check ∅ n) ∈ M.carrier :=
      opairName_mem h0M (check_mem h0M (hTrans h2M hα)) (check_mem h0M (hTrans hW hn))
    refine ⟨_, ⟨hyM, α, hα, n, hn, rfl, check ∅ α, check_mem h0M (hTrans h2M hα), rfl,
      check ∅ n, check_mem h0M (hTrans hW hn), rfl, rfl⟩,
      fun y' ⟨_, α', _, n', _, hEq, _, _, hcα', _, _, hcn', hy'⟩ => ?_⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    rw [hy', hcα', hcn']
  refine ⟨A, hAM, fun z => ?_⟩
  rw [hAMem]
  constructor
  · rintro ⟨_, _, _, α, hα, n, hn, _, _, _, rfl, _, _, rfl, rfl⟩
    exact ⟨α, hα, n, hn, rfl⟩
  · rintro ⟨α, hα, n, hn, rfl⟩
    exact ⟨opairName_mem h0M (check_mem h0M (hTrans h2M hα)) (check_mem h0M (hTrans hW hn)),
      ZFSet.pair α n, ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩,
      α, hα, n, hn, rfl, check ∅ α, check_mem h0M (hTrans h2M hα), rfl,
      check ∅ n, check_mem h0M (hTrans hW hn), rfl, rfl⟩

/-- A `sacksIterPoset M`-name for the `ω₂^M × ω` binary relation encoding all stage-`α` Sacks reals
as subsets of `ω`: `(α, n) ∈ val G X_dot` iff some `p ∈ G` with `α ∈ dom p` has `restrict p α`
forcing every `t ∈ apply p α` with `n ∈ dom t` to satisfy `t(n) = 1`. -/
private theorem exists_sacksAllRealsName (M : CTM.{u}) :
    let φ := pureDelta0_sacksForcesBit.{u}.exists_formula.choose
    ∃ X_dot ∈ M.carrier, IsName (sacksIterPoset M).P X_dot ∧
      ∀ {G : Set ZFSet.{u}}, IsGeneric (sacksIterPoset M) G →
        ∀ {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) {n : ZFSet.{u}}, n ∈ ZFSet.omega.{u} →
          (ZFSet.pair α n ∈ val G X_dot ↔
            ∃ p ∈ G, α ∈ dom p ∧
              Forces (csIterPoset M (sacksIterSpec M) (ZFSet.mem_insert_of_mem _ hα)) φ
                (restrict p α)
                (fun | 0 => apply p α | 1 => check ∅ n | _ => check ∅ (zfNat.{u} 1))) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem M.carrier
  have h1M : zfNat.{u} 1 ∈ M.carrier := hTrans omega_mem (zfNat_mem_omega 1)
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  let P2 := sacksIterPoset M
  let S := sacksIterSpec M
  let φ := pureDelta0_sacksForcesBit.{u}.exists_formula.choose
  obtain ⟨A, hAM, hAMem⟩ := exists_aleph2OmegaPairNames M
  let r2 := wfRecGraph (csIterStep M S) (aleph2In M.carrier)
  have hr2M : r2 ∈ M.carrier := wfRecGraph_mem
    (fun _ hx _ hr => csIterStep_mem S hx hr) (definable3_csIterStep S) h2M
  have hr2Fn : IsFunction r2 := sacks_isFunction_wfRecGraph (csIterStep M S) (aleph2In M.carrier)
  let Cond (c p : ZFSet.{u}) : Prop :=
    ∃ α ∈ aleph2In M.carrier, ∃ n ∈ ZFSet.omega.{u},
      c = opairName ∅ (check ∅ α) (check ∅ n) ∧
      ∃ τ ∈ ran p, ZFSet.pair α τ ∈ p ∧
      ∃ r ∈ csIterP M S α, r = restrict p α ∧
      UniformForces M.carrier (csIterP M S α) (csIterLe M S α) φ r
        (fun | 0 => τ | 1 => check ∅ n | _ => check ∅ (zfNat.{u} 1))
  have hCondDef : Definable2 M.carrier Cond := by
    have hCk := definable2_check (M := M.carrier) h0M
    have hOp := ((sacks_pureDelta0_isOpairName0 0 1 2 3).toDefinablePred.reindex
      (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)).spec h0M
    have hRestr := (sacks_pureDelta0_isRestrict 0 1 2).toDefinablePred (M := M.carrier)
    have hUF := (DefinablePred.uniformForces (M := M.carrier) φ 1 2 5
      (fun | 0 => 3 | 1 => 4 | _ => 0)).spec (check_mem h0M h1M)
    have hUF' := hUF.reindex (fun | 0 => 2 | 1 => 1 | 2 => 4 | 3 => 5 | _ => 0)
    have hD : Definable2 M.carrier (fun c p =>
        ∃ α ∈ aleph2In M.carrier, ∃ n ∈ ZFSet.omega.{u},
          ∃ cα ∈ M.carrier, cα = check ∅ α ∧ ∃ cn ∈ M.carrier, cn = check ∅ n ∧
            c = opairName ∅ cα cn ∧
          ∃ τ ∈ M.carrier, ZFSet.pair α τ ∈ p ∧
          ∃ PL ∈ ran r2, ZFSet.pair α PL ∈ r2 ∧
          ∃ Pα ∈ M.carrier, ∃ leα ∈ M.carrier, PL = ZFSet.pair Pα leα ∧
          ∃ r ∈ Pα, r = restrict p α ∧
            UniformForces M.carrier Pα leα φ r
              (fun | 0 => τ | 1 => cn | _ => check ∅ (zfNat.{u} 1))) := by
      refine (DefinablePred.bex_const hTrans h2M (DefinablePred.bex_const hTrans hW
        (DefinablePred.ex ((hCk.reindex (fun | 0 => 2 | _ => 0)).and
          (DefinablePred.ex ((hCk.reindex (fun | 0 => 2 | _ => 0)).and
            ((hOp.reindex (fun | 0 => 4 | 1 => 1 | _ => 0)).and
              (DefinablePred.ex
                ((PureDelta0.pair_mem 4 0 6).toDefinablePred.and
                  (DefinablePred.bex_const hTrans (ran_mem hr2M)
                    ((Delta0Pred.pair_mem_const hTrans nonempty hr2M 5 0).toDefinable.and
                      (DefinablePred.ex (DefinablePred.ex
                        ((Delta0Pred.isPair hTrans nonempty 1 0 2).toDefinable.and
                          (DefinablePred.bex hTrans 1
                            ((hRestr.reindex (fun | 0 => 10 | 1 => 8 | _ => 0)).and
                              hUF')))))))))))))))).of_iff fun ρ _ => ?_
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
      refine exists_congr fun α => and_congr_right fun _ =>
        exists_congr fun n => and_congr_right fun _ =>
        exists_congr fun cα => and_congr_right fun _ => and_congr_right fun _ =>
        exists_congr fun cn => and_congr_right fun _ => and_congr_right fun _ =>
        and_congr_right fun _ =>
        exists_congr fun τ => and_congr_right fun _ => and_congr_right fun _ =>
        exists_congr fun PL => and_congr_right fun _ => and_congr_right fun _ =>
        exists_congr fun Pα => and_congr_right fun _ =>
        exists_congr fun leα => and_congr_right fun _ => and_congr_right fun _ =>
        exists_congr fun r => and_congr_right fun _ => and_congr_right fun _ => ?_
      apply iff_of_eq
      apply congrArg (UniformForces M.carrier Pα leα φ r)
      funext i; rcases i with _ | _ | _ <;> rfl
    refine hD.of_iff fun ρ hρ => ?_
    simp only [Cond]
    constructor
    · rintro ⟨α, hα, n, hn, cα, _, rfl, cn, _, rfl, hcEq, τ, _, hατ, PL, _, hαPL,
        Pα, _, leα, _, hPLEq, r, hrP, hrEq, hU⟩
      have hαPair : ZFSet.pair α (ZFSet.pair (csIterP M S α) (csIterLe M S α)) ∈ r2 :=
        (pair_mem_wfRecGraph_csIter S).mpr ⟨hα, rfl, rfl⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hPLEq.symm.trans (hr2Fn.2 α _ _ hαPL hαPair))
      exact ⟨α, hα, n, hn, hcEq, τ, mem_ran.mpr ⟨α, hατ⟩, hατ, r, hrP, hrEq, hU⟩
    · rintro ⟨α, hα, n, hn, hEq, τ, hτR, hατ, r, hrP, hrEq, hU⟩
      have hαPair : ZFSet.pair α (ZFSet.pair (csIterP M S α) (csIterLe M S α)) ∈ r2 :=
        (pair_mem_wfRecGraph_csIter S).mpr ⟨hα, rfl, rfl⟩
      exact ⟨α, hα, n, hn, check ∅ α, check_mem h0M (hTrans h2M hα), rfl,
        check ∅ n, check_mem h0M (hTrans hW hn), rfl, hEq, τ, hTrans (ran_mem (hρ 1)) hτR, hατ,
        _, mem_ran.mpr ⟨α, hαPair⟩, hαPair,
        _, csIterP_mem S (hTrans h2M hα), _, csIterLe_mem S (hTrans h2M hα), rfl, r, hrP, hrEq, hU⟩
  let X_dot := ZFSet.pairSep Cond A P2.P
  have hXM : X_dot ∈ M.carrier := pairSep_mem hCondDef hAM P2.P_mem
  have hXN : IsName P2.P X_dot := by
    rw [isName_iff]
    intro z hz
    obtain ⟨c, hcA, p, hpP, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
    obtain ⟨α, _, n, _, rfl⟩ := (hAMem c).mp hcA
    exact ⟨_, p, rfl, hpP,
      isName_opairName P2.one_mem_P (isName_check P2.one_mem_P α) (isName_check P2.one_mem_P n)⟩
  refine ⟨X_dot, hXM, hXN, fun {G} hG {α} hα {n} hn => ?_⟩
  have h0G : (∅ : ZFSet.{u}) ∈ G := hG.one_mem
  have hαIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  let Pα := csIterPoset M S hαIn
  rw [mem_val]
  constructor
  · rintro ⟨c, p, hcp, hpG, hValEq⟩
    obtain ⟨c', _, p', hp'P, hEq, α', hα', n', hn', rfl, τ, _, hα'τ, r, hrP, hrEq, hU⟩ :=
      ZFSet.mem_pairSep.mp hcp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    rw [val_opairName h0G, val_check h0G, val_check h0G] at hValEq
    obtain ⟨hαEq, hnEq⟩ := ZFSet.pair_inj.mp hValEq
    subst hαEq hnEq
    have hpS := (mem_csIterP S (ZFSet.mem_insert _ _)).mp hp'P
    have hαd : α' ∈ dom p := mem_dom.mpr ⟨τ, hα'τ⟩
    have hτEq : τ = apply p α' := (apply_eq_of_mem hpS.2.1 hα'τ).symm
    have hEnvM : ∀ i, (fun | 0 => apply p α' | 1 => check ∅ n' | _ => check ∅ (zfNat.{u} 1)) i ∈
        M.carrier := fun i => by
      rcases i with _ | _ | _
      · exact hTrans (csIterStageQ M S hα).B_mem (hpS.2.2.2.2 α' hα hαd).1
      · exact check_mem h0M (hTrans hW hn)
      · exact check_mem h0M h1M
    refine ⟨p, hpG, hαd, ?_⟩
    rw [← hrEq, ← hτEq]
    exact (uniformForces_iff_forces Pα φ (hTrans Pα.P_mem hrP)
      (hτEq ▸ hEnvM)).mp hU
  · rintro ⟨p, hpG, hαd, hForc⟩
    have hpP : p ∈ P2.P := hG.subset hpG
    have hpS := (mem_csIterP S (ZFSet.mem_insert _ _)).mp hpP
    have hrP : restrict p α ∈ Pα.P :=
      (csIter_le_restrict S hαIn (ZFSet.mem_insert _ _) (.refl hpP)).mem_left
    have hEnvM : ∀ i, (fun | 0 => apply p α | 1 => check ∅ n | _ => check ∅ (zfNat.{u} 1)) i ∈
        M.carrier := fun i => by
      rcases i with _ | _ | _
      · exact hTrans (csIterStageQ M S hα).B_mem (hpS.2.2.2.2 α hα hαd).1
      · exact check_mem h0M (hTrans hW hn)
      · exact check_mem h0M h1M
    have hU := (uniformForces_iff_forces Pα φ (hTrans Pα.P_mem hrP) hEnvM).mpr hForc
    have hPairMem : ZFSet.pair α (apply p α) ∈ p := pair_apply_mem hpS.2.1 hαd
    refine ⟨opairName ∅ (check ∅ α) (check ∅ n), p, ZFSet.mem_pairSep.mpr
      ⟨_, (hAMem _).mpr ⟨α, hα, n, hn, rfl⟩, p, hpP, rfl, α, hα, n, hn, rfl,
        apply p α, mem_ran.mpr ⟨α, hPairMem⟩, hPairMem, restrict p α, hrP, rfl, hU⟩, hpG, ?_⟩
    rw [val_opairName h0G, val_check h0G, val_check h0G]

/-- Helper: every single-step Sacks generic filter `H` over `N` defines a new subset of `ω`
(`sacksRealSet H ∉ N`) belonging to `N[H]`. -/
private theorem sacks_generic_new_subset (N : CTM.{u}) {H : Set ZFSet.{u}}
    (hH : IsGeneric (sacksPoset N.carrier) H) :
    let X := ZFSet.sep (fun n => ∃ T ∈ H, ∀ t ∈ T, n ∈ dom t → ZFSet.pair n (zfNat.{u} 1) ∈ t)
      ZFSet.omega.{u}
    X ∈ (N.extend (sacksPoset N.carrier) hH).carrier ∧ X ∉ N.carrier := by
  have : TransitiveModel N.carrier := N.model
  let NH := (N.extend (sacksPoset N.carrier) hH).carrier
  have : TransitiveModel NH := (N.extend (sacksPoset N.carrier) hH).model
  have hSub : N.carrier ⊆ NH := subset_genericExtension (sacksPoset N.carrier) hH.one_mem
  let Hset := genericSet (sacksPoset N.carrier) H
  have hHsetM : Hset ∈ NH := genericSet_mem_genericExtension (sacksPoset N.carrier) hH.toIsFilter
  have h1M : zfNat.{u} 1 ∈ N.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  let X := ZFSet.sep (fun n => ∃ T ∈ H, ∀ t ∈ T, n ∈ dom t → ZFSet.pair n (zfNat.{u} 1) ∈ t)
    ZFSet.omega.{u}
  have hXEq : X = ZFSet.sep (fun n => ∃ T ∈ Hset,
      ∀ t ∈ T, n ∈ dom t → ZFSet.pair n (zfNat.{u} 1) ∈ t) ZFSet.omega.{u} := by
    ext n; simp only [X, ZFSet.mem_sep]
    exact and_congr_right fun _ => exists_congr fun T =>
      and_congr_left fun _ => (mem_genericSet hH.subset).symm
  have hXNH : X ∈ NH := by
    rw [hXEq]
    have hD1 : Definable1 NH (fun n => ∃ T ∈ Hset,
        ∀ t ∈ T, n ∈ dom t → ZFSet.pair n (zfNat.{u} 1) ∈ t) :=
      ((PureDelta0.bex 1 (PureDelta0.ball 0 ((PureDelta0.mem_dom 2 0).imp
        (PureDelta0.pair_mem 2 4 0)))).toDefinable1 [Hset, zfNat.{u} 1] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl
          · exact hHsetM
          · exact hSub h1M)).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]
    exact sep_mem_of_definable hD1 omega_mem
  refine ⟨hXNH, fun hXN => ?_⟩
  -- For any `X ∈ N`, the set of trees forcing `X_H ≠ X` is dense in `sacksPoset N`.
  have hDef : Definable1 N.carrier (fun T =>
      ∃ n ∈ ZFSet.omega.{u},
        (n ∈ X ∧ ∀ t ∈ T, n ∈ dom t → ZFSet.pair n (∅ : ZFSet.{u}) ∈ t) ∨
        (n ∉ X ∧ ∀ t ∈ T, n ∈ dom t → ZFSet.pair n (zfNat.{u} 1) ∈ t)) := by
    have hForm : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1,
          (n ∈ ρ 2 ∧ ∀ t ∈ ρ 0, n ∈ dom t → ZFSet.pair n (ρ 3) ∈ t) ∨
          (n ∉ ρ 2 ∧ ∀ t ∈ ρ 0, n ∈ dom t → ZFSet.pair n (ρ 4) ∈ t)) :=
      PureDelta0.bex 1
        (((PureDelta0.mem 0 3).and (PureDelta0.ball 1
          ((PureDelta0.mem_dom 1 0).imp (PureDelta0.pair_mem 1 5 0)))).or
         (((PureDelta0.mem 0 3).not).and (PureDelta0.ball 1
          ((PureDelta0.mem_dom 1 0).imp (PureDelta0.pair_mem 1 6 0)))))
    exact (hForm.toDefinable1 [ZFSet.omega.{u}, X, ∅, zfNat.{u} 1] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact omega_mem
      · exact hXN
      · exact empty_mem N.carrier
      · exact h1M)).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  have hDense : ∀ T ∈ (sacksPoset N.carrier).P, ∃ S ∈ (sacksPoset N.carrier).P,
      (sacksPoset N.carrier).Le S T ∧
      ∃ n ∈ ZFSet.omega.{u},
        (n ∈ X ∧ ∀ t ∈ S, n ∈ dom t → ZFSet.pair n (∅ : ZFSet.{u}) ∈ t) ∨
        (n ∉ X ∧ ∀ t ∈ S, n ∈ dom t → ZFSet.pair n (zfNat.{u} 1) ∈ t) := by
    intro T hTP
    have hT := mem_sacksP.mp hTP
    let u := sacksMinSplit T ∅
    have hsp := sacksMinSplit_spec hT hT.2.2.1
    have huFin := hT.subset_finSeqs hsp.1
    obtain ⟨m, hmW, huF⟩ := mem_finSeqs.mp huFin
    have hdomU : dom u = m := dom_eq_of_isFunc huF
    have hStep : ∀ b ∈ zfNat.{u} 2, snoc u b ∈ T →
        ∀ t ∈ sacksSubtree T (snoc u b), m ∈ dom t → ZFSet.pair m b ∈ t := by
      intro b hb hsn t ht hmt
      obtain ⟨htT, htu | hut⟩ := ZFSet.mem_sep.mp ht
      · have hdomSn : dom (snoc u b) = insert m m :=
          hdomU ▸ dom_snoc huFin (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb)
        obtain ⟨k, hkW, htF⟩ := mem_finSeqs.mp (hT.subset_finSeqs htT)
        have hdomT : dom t = k := dom_eq_of_isFunc htF
        have hsubDom : k ⊆ insert m m := fun a ha => by
          obtain ⟨y, hy⟩ := mem_dom.mp (hdomT.symm ▸ ha)
          exact hdomSn ▸ mem_dom.mpr ⟨y, htu hy⟩
        have hmk : m ∈ k := hdomT ▸ hmt
        have hkOrd : ZFSet.IsOrdinal k := by
          obtain ⟨j, rfl⟩ := mem_omega_iff.mp hkW; exact isOrdinal_zfNat j
        have hEqK : k = insert m m := ZFSet.ext fun a =>
          ⟨fun ha => hsubDom ha, fun ha => by
            rcases ZFSet.mem_insert_iff.mp ha with rfl | ham
            · exact hmk
            · exact hkOrd.isTransitive _ hmk ham⟩
        have hEqT : t = snoc u b := ZFSet.ext fun pr => ⟨fun h => htu h, fun h => by
          have hsnF := finSeqs_isFunction (rndBinSeqs_subset_finSeqs
            (snoc_mem_rndBinSeqs (hT.2.1 hsp.1) hb))
          obtain ⟨a, y, rfl⟩ := hsnF.1 pr h
          have haK : a ∈ dom t := hdomT.symm ▸ hEqK ▸ hdomSn ▸ mem_dom.mpr ⟨y, h⟩
          obtain ⟨y', hy'⟩ := mem_dom.mp haK
          exact (hsnF.2 a y' y (htu hy') h) ▸ hy'⟩
        exact hEqT ▸ (hdomU ▸ mem_snoc.mpr (Or.inl rfl))
      · exact hut (hdomU ▸ mem_snoc.mpr (Or.inl rfl))
    by_cases hmX : m ∈ X
    · refine ⟨sacksSubtree T (snoc u ∅), mem_sacksP.mpr (hT.subtree hsp.2.2.1.1),
        sacksSubtree_le hT hsp.2.2.1.1, m, hmW,
        Or.inl ⟨hmX, hStep ∅ empty_mem_zfNat_two hsp.2.2.1.1⟩⟩
    · refine ⟨sacksSubtree T (snoc u (zfNat.{u} 1)), mem_sacksP.mpr (hT.subtree hsp.2.2.1.2),
        sacksSubtree_le hT hsp.2.2.1.2, m, hmW,
        Or.inr ⟨hmX, hStep (zfNat.{u} 1) one_mem_zfNat_two hsp.2.2.1.2⟩⟩
  obtain ⟨T, hTH, ⟨n, hnW, hCase⟩, -⟩ :=
    hH.meets_definable_denseBelow hH.one_mem hDef (fun T hTP _ => hDense T hTP)
  rcases hCase with ⟨hnX, hForce0⟩ | ⟨hnNotX, hForce1⟩
  · obtain ⟨_, T', hT'H, hForce1⟩ := ZFSet.mem_sep.mp hnX
    obtain ⟨R, hRH, hRT, hRT'⟩ := hH.directed hTH hT'H
    have hR := mem_sacksP.mp (hH.subset hRH)
    have hRTsub := (sacksPoset_le_iff.mp hRT).2.2
    have hRT'sub := (sacksPoset_le_iff.mp hRT').2.2
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hnW
    -- Any Sacks tree contains a node of domain length `≥ j + 1`.
    have hLong : ∀ k : ℕ, ∃ t ∈ R, zfNat.{u} k ⊆ dom t := by
      intro k
      induction k with
      | zero => exact ⟨∅, hR.2.2.1, ZFSet.empty_subset _⟩
      | succ k ih =>
        obtain ⟨t, htR, htk⟩ := ih
        have hsp := sacksMinSplit_spec hR htR
        let t' := snoc (sacksMinSplit R t) ∅
        have ht'R : t' ∈ R := hsp.2.2.1.1
        have hdtSub : dom t ⊆ dom (sacksMinSplit R t) := fun a ha => by
          obtain ⟨y, hy⟩ := mem_dom.mp ha; exact mem_dom.mpr ⟨y, hsp.2.1 hy⟩
        have hdomT' : dom t' = insert (dom (sacksMinSplit R t)) (dom (sacksMinSplit R t)) :=
          dom_snoc (hR.subset_finSeqs hsp.1) ZFSet.omega_zero
        refine ⟨t', ht'R, fun a ha => ?_⟩
        rw [hdomT']
        rcases ZFSet.mem_insert_iff.mp ha with rfl | hak
        · obtain ⟨m, hmW, hmsF⟩ := mem_finSeqs.mp (hR.subset_finSeqs hsp.1)
          obtain ⟨m', rfl⟩ := mem_omega_iff.mp hmW
          rw [dom_eq_of_isFunc hmsF]
          have hle : k ≤ m' := by
            by_contra hlt; push Not at hlt
            have hm'k : zfNat.{u} m' ∈ zfNat.{u} k := zfNat_mem_iff.mpr hlt
            have := hdtSub (htk hm'k)
            rw [dom_eq_of_isFunc hmsF] at this
            exact ZFSet.mem_irrefl _ this
          rcases Nat.eq_or_lt_of_le hle with rfl | hlt
          · exact ZFSet.mem_insert _ _
          · exact ZFSet.mem_insert_of_mem _ (zfNat_mem_iff.mpr hlt)
        · exact ZFSet.mem_insert_of_mem _ (hdtSub (htk hak))
    obtain ⟨t, htR, htj⟩ := hLong (j + 1)
    have hdomT : zfNat.{u} j ∈ dom t := htj (ZFSet.mem_insert _ _)
    have h0 := hForce0 t (hRTsub htR) hdomT
    have h1 := hForce1 t (hRT'sub htR) hdomT
    exact empty_ne_zfNat_one ((finSeqs_isFunction (hR.subset_finSeqs htR)).2 _ _ _ h0 h1)
  · exact hnNotX (ZFSet.mem_sep.mpr ⟨hnW, T, hTH, hForce1⟩)

/-- Helper: the `α`-slice of `val G X_dot` equals the stage-`α` Sacks generic subset of `ω`. -/
private theorem sacksAllReals_slice (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sacksIterPoset M) G) {X_dot : ZFSet.{u}}
    (hXSpec : ∀ {G : Set ZFSet.{u}}, IsGeneric (sacksIterPoset M) G →
      ∀ {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) {n : ZFSet.{u}}, n ∈ ZFSet.omega.{u} →
        (ZFSet.pair α n ∈ val G X_dot ↔
          ∃ p ∈ G, α ∈ dom p ∧
            Forces (csIterPoset M (sacksIterSpec M) (ZFSet.mem_insert_of_mem _ hα))
              pureDelta0_sacksForcesBit.{u}.exists_formula.choose
              (restrict p α)
              (fun | 0 => apply p α | 1 => check ∅ n | _ => check ∅ (zfNat.{u} 1))))
    {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) :
    let N := sacksStageModel M hG hα
    let hα1 : insert α α ∈ aleph2In M.carrier := isLimitOrdinal_aleph2In.2.2 _ hα
    ∃ H, ∃ hH : IsGeneric (sacksPoset N.carrier) H,
      (sacksStageModel M hG hα1).carrier = (N.extend _ hH).carrier ∧
      ZFSet.sep (fun n => ZFSet.pair α n ∈ val G X_dot) ZFSet.omega.{u} =
        ZFSet.sep (fun n => ∃ T ∈ H, ∀ t ∈ T, n ∈ dom t → ZFSet.pair n (zfNat.{u} 1) ∈ t)
          ZFSet.omega.{u} := by
  have : TransitiveModel M.carrier := M.model
  let S := sacksIterSpec M
  let φ := pureDelta0_sacksForcesBit.{u}.exists_formula.choose
  have hαIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  let Pα := csIterPoset M S hαIn
  let K := { p | p ∈ Pα.P ∧ p ∈ G }
  have hK : IsGeneric Pα K := csIter_generic_restrict S hαIn (ZFSet.mem_insert _ _)
    (isOrdinal_aleph2In.isTransitive _ hα) hG
  obtain ⟨H, hH, hEqModel, hHsurj, hHcoord⟩ := sacksIter_stage M hG hα
  refine ⟨H, hH, hEqModel, ZFSet.ext fun n => ?_⟩
  simp only [ZFSet.mem_sep]
  refine and_congr_right fun hn => ?_
  rw [hXSpec hG hα hn]
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem M.carrier
  have h1M : zfNat.{u} 1 ∈ M.carrier := M.model.trans omega_mem (zfNat_mem_omega 1)
  have h0K : (∅ : ZFSet.{u}) ∈ K := hK.one_mem
  constructor
  · rintro ⟨p, hpG, hαd, hForc⟩
    have hpP := hG.subset hpG
    have hpS := (mem_csIterP S (ZFSet.mem_insert _ _)).mp hpP
    have hτB := (hpS.2.2.2.2 α hα hαd).1
    have hrK : restrict p α ∈ K := by
      have hle := csIter_le_restrict_self S hαIn (ZFSet.mem_insert _ _)
        (isOrdinal_aleph2In.isTransitive _ hα) hpP
      exact ⟨(csIter_le_restrict S hαIn (ZFSet.mem_insert _ _) (.refl hpP)).mem_left,
        hG.upward hpG hle.mem_right hle⟩
    let env : ℕ → ZFSet.{u} := fun | 0 => apply p α | 1 => check ∅ n | _ => check ∅ (zfNat.{u} 1)
    have hEnvM : ∀ i, env i ∈ M.carrier := fun i => by
      rcases i with _ | _ | _
      · exact M.model.trans (csIterStageQ M S hα).B_mem hτB
      · exact check_mem h0M (M.model.trans omega_mem hn)
      · exact check_mem h0M h1M
    have hEnvN : ∀ i, IsName Pα.P (env i) := fun i => by
      rcases i with _ | _ | _
      · exact (csIterStageQ M S hα).B_names _ hτB
      · exact isName_check Pα.one_mem_P n
      · exact isName_check Pα.one_mem_P _
    have hReal := (truth_lemma hK φ hEnvM hEnvN).mpr ⟨restrict p α, hrK, hForc⟩
    have hHold := (pureDelta0_sacksForcesBit.{u}.exists_formula.choose_spec.2
      (M.extend Pα hK).carrier (M.extend Pα hK).model.trans (val K ∘ env)
      (fun i => ⟨_, hEnvM i, hEnvN i, rfl⟩)).mp hReal
    simp only [Function.comp_apply, env, val_check h0K] at hHold
    exact ⟨val K (apply p α), hHcoord p hpG hαd, hHold⟩
  · rintro ⟨T, hTH, hHold⟩
    obtain ⟨p₀, hp₀G, hαp₀, hTval⟩ := hHsurj T hTH
    have hp₀P := hG.subset hp₀G
    have hp₀S := (mem_csIterP S (ZFSet.mem_insert _ _)).mp hp₀P
    have hτ₀B := (hp₀S.2.2.2.2 α hα hαp₀).1
    let env₀ : ℕ → ZFSet.{u} :=
      fun | 0 => apply p₀ α | 1 => check ∅ n | _ => check ∅ (zfNat.{u} 1)
    have hEnv₀M : ∀ i, env₀ i ∈ M.carrier := fun i => by
      rcases i with _ | _ | _
      · exact M.model.trans (csIterStageQ M S hα).B_mem hτ₀B
      · exact check_mem h0M (M.model.trans omega_mem hn)
      · exact check_mem h0M h1M
    have hEnv₀N : ∀ i, IsName Pα.P (env₀ i) := fun i => by
      rcases i with _ | _ | _
      · exact (csIterStageQ M S hα).B_names _ hτ₀B
      · exact isName_check Pα.one_mem_P n
      · exact isName_check Pα.one_mem_P _
    have hReal₀ : Realize (M.extend Pα hK).carrier φ (val K ∘ env₀) :=
      (pureDelta0_sacksForcesBit.{u}.exists_formula.choose_spec.2
        (M.extend Pα hK).carrier (M.extend Pα hK).model.trans (val K ∘ env₀)
        (fun i => ⟨_, hEnv₀M i, hEnv₀N i, rfl⟩)).mpr (by
          simp only [Function.comp_apply, env₀, val_check h0K]
          rwa [hTval])
    obtain ⟨r, hrK, hrForc⟩ := (truth_lemma hK φ hEnv₀M hEnv₀N).mp hReal₀
    obtain ⟨w, hwG, hwp₀, hwr⟩ := hG.directed hp₀G hrK.2
    have hαw : α ∈ dom w := ((csIterPoset_le_iff S (ZFSet.mem_insert _ _)).mp hwp₀).2.2.1 hαp₀
    have hwP := hG.subset hwG
    have hwS := (mem_csIterP S (ZFSet.mem_insert _ _)).mp hwP
    have hτwB := (hwS.2.2.2.2 α hα hαw).1
    let envW : ℕ → ZFSet.{u} :=
      fun | 0 => apply w α | 1 => check ∅ n | _ => check ∅ (zfNat.{u} 1)
    have hEnvWM : ∀ i, envW i ∈ M.carrier := fun i => by
      rcases i with _ | _ | _
      · exact M.model.trans (csIterStageQ M S hα).B_mem hτwB
      · exact check_mem h0M (M.model.trans omega_mem hn)
      · exact check_mem h0M h1M
    have hEnvWN : ∀ i, IsName Pα.P (envW i) := fun i => by
      rcases i with _ | _ | _
      · exact (csIterStageQ M S hα).B_names _ hτwB
      · exact isName_check Pα.one_mem_P n
      · exact isName_check Pα.one_mem_P _
    have hrwLe : Pα.Le (restrict w α) r := by
      have h1 := csIter_le_restrict S hαIn (ZFSet.mem_insert _ _) hwr
      have hrSelf : restrict r α = r := by
        have hrS := (mem_csIterP S hαIn).mp hrK.1
        exact ZFSet.ext fun pr => by
          rw [mem_restrict]
          refine ⟨And.left, fun h => ?_⟩
          obtain ⟨a, b, rfl⟩ := hrS.2.1.1 pr h
          exact ⟨h, a, hrS.2.2.1 (mem_dom.mpr ⟨b, h⟩), b, rfl⟩
      rwa [hrSelf] at h1
    refine ⟨w, hwG, hαw,
      (forces_iff_forall_generic M Pα φ hrwLe.mem_left hEnvWM hEnvWN).mpr fun K' hK' hwk' => ?_⟩
    have hrK' := hK'.upward hwk' hrwLe.mem_right hrwLe
    have hReal' := (truth_lemma hK' φ hEnv₀M hEnv₀N).mpr ⟨r, hrK', hrForc⟩
    have hHold' := (pureDelta0_sacksForcesBit.{u}.exists_formula.choose_spec.2
      (M.extend Pα hK').carrier (M.extend Pα hK').model.trans (val K' ∘ env₀)
      (fun i => ⟨_, hEnv₀M i, hEnv₀N i, rfl⟩)).mp hReal'
    have h0K' : (∅ : ZFSet.{u}) ∈ K' := hK'.one_mem
    simp only [Function.comp_apply, env₀, val_check h0K'] at hHold'
    have hFLe := ((csIterPoset_le_iff S (ZFSet.mem_insert _ _)).mp hwp₀).2.2.2 α hα hαp₀
    have hSubVal : val K' (apply w α) ⊆ val K' (apply p₀ α) := by
      let Qα := csIterStageQ M S hα
      have hMemLe : ZFSet.pair (val K' (apply w α)) (val K' (apply p₀ α)) ∈
          sacksLe (M.extend Pα hK').carrier := by
        have hE : (Qα.eval hK').le = sacksLe (M.extend Pα hK').carrier :=
          congrArg ForcingPoset.le (sacksIterStageQ_eval M hα hK')
        rw [← hE, Qα.eval_le hK', ← val_opairName h0K']
        exact (truth_mem hK' (opairName_mem Pα.one_mem (M.model.trans Qα.B_mem hτwB)
          (M.model.trans Qα.B_mem hτ₀B)) Qα.Q_le_mem (isName_opairName Pα.one_mem_P
            (Qα.B_names _ hτwB) (Qα.B_names _ hτ₀B)) Qα.Q_le_name).mpr ⟨restrict w α, hwk', hFLe⟩
      exact (sacksPoset_le_iff.mp hMemLe).2.2
    exact (pureDelta0_sacksForcesBit.{u}.exists_formula.choose_spec.2
      (M.extend Pα hK').carrier (M.extend Pα hK').model.trans (val K' ∘ envW)
      (fun i => ⟨_, hEnvWM i, hEnvWN i, rfl⟩)).mpr (by
        simp only [Function.comp_apply, envW, val_check h0K']
        exact fun t ht => hHold' t (hSubVal ht))

/-- **Lower Bound `ℵ₂ ≤ 𝔠` in Iterated Sacks Forcing**: the `ω₂^M` stage-`α` Sacks reals are
pairwise distinct subsets of `ω`, forming an injection `aleph2In M[G] ↪ 𝒫^{M[G]}(ω)` in `M[G]`. -/
theorem sacksIter_aleph2_injects_powerset_omega (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (sacksIterPoset M) G) :
    let MG := (M.extend (sacksIterPoset M) hG).carrier
    haveI : TransitiveModel MG := (M.extend (sacksIterPoset M) hG).model
    HasInjectionIn MG (aleph2In MG) (powersetIn MG ZFSet.omega.{u}) := by
  have : TransitiveModel M.carrier := M.model
  let P2 := sacksIterPoset M
  let MG := (M.extend P2 hG).carrier
  have : TransitiveModel MG := (M.extend P2 hG).model
  have hSubMG : M.carrier ⊆ MG := subset_genericExtension P2 hG.one_mem
  have h2Eq : aleph2In MG = aleph2In M.carrier :=
    proper_and_aleph2CC_preserves_alephNat M P2 (sacksIterPoset_isProper M)
      (sacksIterPoset_hasAleph2CC M hCH) hG 2
  obtain ⟨X_dot, hXM, hXN, hXSpec⟩ := exists_sacksAllRealsName M
  let X := val G X_dot
  have hXMG : X ∈ MG := ⟨X_dot, hXM, hXN, rfl⟩
  -- Build the injective slice map `α ↦ { n ∈ ω | (α, n) ∈ X }` inside `MG`.
  change HasInjectionIn MG (aleph2In MG) (powersetIn MG ZFSet.omega.{u})
  rw [h2Eq]
  let f := ZFSet.sep (fun pr => ∃ α ∈ aleph2In M.carrier, ∃ Y ∈ powersetIn MG ZFSet.omega.{u},
      pr = ZFSet.pair α Y ∧ (∀ n ∈ Y, n ∈ ZFSet.omega.{u} ∧ ZFSet.pair α n ∈ X) ∧
      (∀ n ∈ ZFSet.omega.{u}, ZFSet.pair α n ∈ X → n ∈ Y))
    (ZFSet.prod (aleph2In M.carrier) (powersetIn MG ZFSet.omega.{u}))
  have hfMG : f ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ Y ∈ ρ 2, ρ 0 = ZFSet.pair α Y ∧
          (∀ n ∈ Y, n ∈ ρ 3 ∧ ZFSet.pair α n ∈ ρ 4) ∧
          (∀ n ∈ ρ 3, ZFSet.pair α n ∈ ρ 4 → n ∈ Y)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and (PureDelta0.pair_mem 2 0 7))).and
          (PureDelta0.ball 5 ((PureDelta0.pair_mem 2 0 7).imp (PureDelta0.mem 0 1))))))
    exact sep_mem_of_definable ((hRaw.toDefinable1 (M := MG)
      [aleph2In M.carrier, powersetIn MG ZFSet.omega.{u}, ZFSet.omega.{u}, X] fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hSubMG aleph2In_mem
        · exact powersetIn_mem omega_mem
        · exact omega_mem
        · exact hXMG).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (prod_mem (hSubMG aleph2In_mem) (powersetIn_mem omega_mem))
  refine ⟨f, hfMG, ⟨ZFSet.sep_subset, fun α hα => ?_⟩, fun α₁ hα₁ α₂ hα₂ Y _ h1 h2 => ?_⟩
  · let Y := ZFSet.sep (fun n => ZFSet.pair α n ∈ X) ZFSet.omega.{u}
    have hYMG : Y ∈ MG := sep_mem_of_definable
      (((PureDelta0.pair_mem 1 0 2).toDefinable1 (M := MG) [α, X] fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl
        · exact hSubMG (M.model.trans aleph2In_mem hα)
        · exact hXMG).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) omega_mem
    have hYP : Y ∈ powersetIn MG ZFSet.omega.{u} :=
      (mem_powersetIn omega_mem).mpr ⟨hYMG, ZFSet.sep_subset⟩
    refine ⟨Y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hYP⟩, α, hα, Y, hYP, rfl,
      fun n hn => ZFSet.mem_sep.mp hn, fun n hn hpn => ZFSet.mem_sep.mpr ⟨hn, hpn⟩⟩,
      fun Y' hY' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, h1, h2⟩ := ZFSet.mem_sep.mp hY'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact ZFSet.ext fun n => by rw [ZFSet.mem_sep]; exact ⟨h1 n, fun ⟨a, b⟩ => h2 n a b⟩
  · obtain ⟨_, _, _, _, _, hE1, h1a, h1b⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
    obtain ⟨_, _, _, _, _, hE2, h2a, h2b⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
    have hYEq : ZFSet.sep (fun n => ZFSet.pair α₁ n ∈ X) ZFSet.omega.{u} =
        ZFSet.sep (fun n => ZFSet.pair α₂ n ∈ X) ZFSet.omega.{u} :=
      ZFSet.ext fun n => by
        simp only [ZFSet.mem_sep]
        exact ⟨fun ⟨hn, h⟩ => h2a n (h1b n hn h), fun ⟨hn, h⟩ => h1a n (h2b n hn h)⟩
    have hNeOfLt : ∀ {β α : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (hα : α ∈ aleph2In M.carrier),
        β ∈ α → ZFSet.sep (fun n => ZFSet.pair β n ∈ X) ZFSet.omega.{u} ≠
          ZFSet.sep (fun n => ZFSet.pair α n ∈ X) ZFSet.omega.{u} := by
      intro β α hβ hα hβα hEq
      obtain ⟨Hβ, hHβ, hModβ, hSlβ⟩ := sacksAllReals_slice M hG hXSpec hβ
      obtain ⟨Hα, hHα, _, hSlα⟩ := sacksAllReals_slice M hG hXSpec hα
      have hβ1 : insert β β ∈ aleph2In M.carrier := isLimitOrdinal_aleph2In.2.2 _ hβ
      have hβ1Sub : insert β β ⊆ α := fun γ hγ => by
        rcases ZFSet.mem_insert_iff.mp hγ with rfl | h
        · exact hβα
        · exact (isOrdinal_aleph2In.mem hα).isTransitive _ hβα h
      have hInβ1 := (sacks_generic_new_subset (sacksStageModel M hG hβ) hHβ).1
      rw [← hModβ] at hInβ1
      have hInα : ZFSet.sep (fun n => ZFSet.pair α n ∈ X) ZFSet.omega.{u} ∈
          (sacksStageModel M hG hα).carrier := by
        rw [← hEq, hSlβ]
        exact sacksStage_subset_stage M hG hβ1 hα hβ1Sub hInβ1
      rw [hSlα] at hInα
      exact (sacks_generic_new_subset (sacksStageModel M hG hα) hHα).2 hInα
    rcases (isOrdinal_aleph2In.mem hα₁).mem_trichotomous (isOrdinal_aleph2In.mem hα₂) with h | h | h
    · exact (hNeOfLt hα₁ hα₂ h hYEq).elim
    · exact h
    · exact (hNeOfLt hα₂ hα₁ h hYEq.symm).elim

/-- **Cardinal Arithmetic of Iterated Sacks Forcing**: over `M ⊨ ZFC + GCH`, `M[G]` satisfies
`¬ CH`, `𝔠 = ℵ₂`, `2^{ℵ₁} = 𝔠`, and `¬ (ℵ_ω ≤ 2^𝔠)`. -/
theorem sacksIter_cardinals (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (sacksIterPoset M) G) :
    let MG := (M.extend (sacksIterPoset M) hG).carrier
    haveI : TransitiveModel MG := (M.extend (sacksIterPoset M) hG).model
    ¬ CHIn MG ∧ ContinuumEqAleph2In MG ∧ PowerAleph1EqContinuumIn MG ∧
      ¬ PowerContinuumGeAlephOmegaIn MG := by
  let MG := (M.extend (sacksIterPoset M) hG).carrier
  have : TransitiveModel MG := (M.extend (sacksIterPoset M) hG).model
  have hCH : CHIn M.carrier := gchIn_implies_chIn hGCH
  obtain ⟨hPow1, hPowW, hPow2⟩ := sacksIter_cardinal_upper_bounds M hGCH hG
  have h2ToPowW := sacksIter_aleph2_injects_powerset_omega M hCH hG
  have hC2 : ContinuumEqAleph2In MG := ⟨h2ToPowW, hPowW⟩
  have hP1 : PowerAleph1EqContinuumIn MG :=
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      hPow1 h2ToPowW
  have hNotPow : ¬ PowerContinuumGeAlephOmegaIn MG := fun hGe =>
    (isCardinalIn_alephOmegaIn (M := MG)).2 (aleph3In MG) (alephNatIn_mem_alephOmegaIn 3)
      (hasInjectionIn_trans alephOmegaIn_mem (powersetIn_mem (powersetIn_mem omega_mem))
        aleph3In_mem hGe (hasInjectionIn_trans (powersetIn_mem (powersetIn_mem omega_mem))
          (powersetIn_mem aleph2In_mem) aleph3In_mem
          (hasInjectionIn_powersetIn_of_hasInjectionIn (powersetIn_mem omega_mem)
            aleph2In_mem hPowW) hPow2))
  exact ⟨continuumEqAleph2In_implies_not_chIn hC2, hC2, hP1, hNotPow⟩

end StageReals

/-! ## Section 3: Dominating, Bounding, Splitting, Tower, and Meagre Covering Numbers -/

section SmallInvariants

/-- Helper: if `S ⊆ ω` is the range of a function `g : sacksIndexSet M (zfNat k) → ω`, then
`ZFSet.sUnion S ∈ ω` and `insert (ZFSet.sUnion S) (ZFSet.sUnion S)` dominates every `a ∈ S`. -/
theorem sUnion_sacksSlalom_omega_mem {N : Set ZFSet.{u}} [TransitiveModel N] {k : ℕ}
    {g : ZFSet.{u}} (hg : g ∈ funsIn N (sacksIndexSet N (zfNat.{u} k)) ZFSet.omega.{u}) :
    ZFSet.sUnion (ran g) ∈ ZFSet.omega.{u} ∧
      ∀ a ∈ ran g, a ⊆ insert (ZFSet.sUnion (ran g)) (ZFSet.sUnion (ran g)) := by
  have hgF := ((mem_funsIn (sacksIndexSet_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega k)))
    omega_mem).mp hg).2
  obtain ⟨e⟩ := sacksIndexSet_equiv (N := N) k
  have hVal : ∀ j : Fin (2 ^ (k ^ 3)), ∃ m : ℕ, apply g (e j).val = zfNat.{u} m := fun j =>
    mem_omega_iff.mp (apply_mem_codomain hgF (e j).property)
  choose mOf hmOf using hVal
  let Mmax : ℕ := Finset.univ.sup mOf
  have hSubM : ZFSet.sUnion (ran g) ⊆ zfNat.{u} Mmax := by
    intro x hx
    obtain ⟨a, haRan, hxa⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨idx, hidxA⟩ := mem_ran.mp haRan
    have hidxDom : idx ∈ sacksIndexSet N (zfNat.{u} k) := (ZFSet.pair_mem_prod.mp (hgF.1 hidxA)).1
    let j := e.symm ⟨idx, hidxDom⟩
    have haEq : a = zfNat.{u} (mOf j) := by
      have hApp := apply_eq_of_mem (isFunction_of_isFunc hgF) hidxA
      have hej : (e j).val = idx := congrArg Subtype.val (e.apply_symm_apply ⟨idx, hidxDom⟩)
      rw [← hApp, ← hej, hmOf j]
    have hxLe : x ∈ zfNat.{u} (mOf j) := haEq ▸ hxa
    have hmLe : mOf j ≤ Mmax := Finset.le_sup (Finset.mem_univ j)
    obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hxLe)
    exact zfNat_mem_iff.mpr (Nat.lt_of_lt_of_le (zfNat_mem_iff.mp hxLe) hmLe)
  have hOrd : ZFSet.IsOrdinal (ZFSet.sUnion (ran g)) := by
    have hAllOrd : ∀ a ∈ ran g, ZFSet.IsOrdinal a := fun a ha => by
      obtain ⟨idx, hidx⟩ := mem_ran.mp ha
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hgF.1 hidx)).2
      exact isOrdinal_zfNat r
    refine ⟨?_, ?_⟩
    · intro x hx y hy
      obtain ⟨a, ha, hxa⟩ := ZFSet.mem_sUnion.mp hx
      exact ZFSet.mem_sUnion.mpr ⟨a, ha, (hAllOrd a ha).isTransitive _ hxa hy⟩
    · intro x y z hxy hyz hz
      obtain ⟨a, ha, hza⟩ := ZFSet.mem_sUnion.mp hz
      exact (hAllOrd a ha).mem_trans' hxy hyz hza
  have hMemW : ZFSet.sUnion (ran g) ∈ ZFSet.omega.{u} := by
    rcases hOrd.mem_trichotomous (isOrdinal_zfNat Mmax) with h | h | h
    · exact isOrdinal_omega.isTransitive _ (zfNat_mem_omega Mmax) h
    · exact h ▸ zfNat_mem_omega Mmax
    · exact (ZFSet.mem_irrefl (zfNat.{u} Mmax) (hSubM h)).elim
  refine ⟨hMemW, fun a ha => ?_⟩
  obtain ⟨idx, hidx⟩ := mem_ran.mp ha
  obtain ⟨r, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hgF.1 hidx)).2
  rcases r with _ | r
  · exact ZFSet.empty_subset _
  · intro x hx
    have hrIn : zfNat.{u} r ∈ ZFSet.sUnion (ran g) :=
      ZFSet.mem_sUnion.mpr ⟨zfNat.{u} (r + 1), ha, ZFSet.mem_insert _ _⟩
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hxr
    · exact ZFSet.mem_insert_of_mem _ hrIn
    · exact ZFSet.mem_insert_of_mem _ (hOrd.isTransitive _ hrIn hxr)

/-- **`𝔡 = ℵ₁` in Iterated Sacks Forcing**: every real `f ∈ ω^ω ∩ M[G]` is dominated pointwise by
a ground-model real `h ∈ ω^ω ∩ M`; under `CH` in `M`, `|ω^ω ∩ M| ≤ ℵ₁^M = ℵ₁^{M[G]}`. -/
theorem sacksIter_dominatingNumberEqAleph1In (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (sacksIterPoset M) G) :
    DominatingNumberEqAleph1In (M.extend (sacksIterPoset M) hG).carrier := by
  have : TransitiveModel M.carrier := M.model
  let P2 := sacksIterPoset M
  let MG := (M.extend P2 hG).carrier
  have : TransitiveModel MG := (M.extend P2 hG).model
  have hSubMG : M.carrier ⊆ MG := subset_genericExtension P2 hG.one_mem
  have h1Eq : aleph1In MG = aleph1In M.carrier :=
    proper_preserves_aleph1 M P2 (sacksIterPoset_isProper M) hG
  have hDomSize : HasInjectionIn M.carrier (omegaFunsIn M.carrier) (aleph1In M.carrier) := by
    have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
    have hWW := prod_mem hW hW
    exact hasInjectionIn_trans omegaFunsIn_mem (powersetIn_mem hW) aleph1In_mem
      (hasInjectionIn_trans omegaFunsIn_mem (powersetIn_mem hWW) (powersetIn_mem hW)
        (hasInjectionIn_of_subset omegaFunsIn_mem fun f hf =>
          let ⟨hm, hF⟩ := mem_omegaFunsIn.mp hf; (mem_powersetIn hWW).mpr ⟨hm, hF.1⟩)
        (hasInjectionIn_powersetIn_of_hasInjectionIn hWW hW hasInjectionIn_omega_prod_omega)) hCH
  obtain ⟨inj, hinjM, hinj⟩ := hDomSize
  refine ⟨omegaFunsIn M.carrier, hSubMG omegaFunsIn_mem,
    ⟨inj, hSubMG hinjM, h1Eq ▸ hinj⟩,
    fun h hh => let ⟨hM, hF⟩ := mem_omegaFunsIn.mp hh; mem_omegaFunsIn.mpr ⟨hSubMG hM, hF⟩, ?_⟩
  intro f hf
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨Sl, hSlF, hSlSpec⟩ := sacksIter_slalom M hG hW hf
  obtain ⟨hSlM, hSlIsF⟩ := (mem_funsIn hW (powersetIn_mem hW)).mp hSlF
  -- Build `h ∈ omegaFunsIn M` with `h(n) = insert (sUnion (Sl(n))) (sUnion (Sl(n)))`.
  let h := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ S ∈ powersetIn M.carrier ZFSet.omega.{u},
      ZFSet.pair n S ∈ Sl ∧ ∃ u ∈ ZFSet.omega.{u},
        (∀ x ∈ u, ∃ a ∈ S, x ∈ a) ∧ (∀ a ∈ S, ∀ x ∈ a, x ∈ u) ∧
        ∃ y ∈ ZFSet.omega.{u}, y = insert u u ∧ pr = ZFSet.pair n y)
    (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hhM : h ∈ M.carrier := by
    have hForm : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ S ∈ ρ 2, ZFSet.pair n S ∈ ρ 3 ∧
          ∃ u ∈ ρ 1, (∀ x ∈ u, ∃ a ∈ S, x ∈ a) ∧ (∀ a ∈ S, ∀ x ∈ a, x ∈ u) ∧
            ∃ y ∈ ρ 1, y = insert u u ∧ ρ 0 = ZFSet.pair n y) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and
        (PureDelta0.bex 3
          ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.mem 1 0))).and
            ((PureDelta0.ball 1 (PureDelta0.ball 0 (PureDelta0.mem 0 2))).and
              (PureDelta0.bex 4 ((PureDelta0.isSucc 1 0).and (PureDelta0.isPair 3 0 4))))))))
    exact sep_mem_of_definable ((hForm.toDefinable1 (M := M.carrier)
      [ZFSet.omega.{u}, powersetIn M.carrier ZFSet.omega.{u}, Sl] fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hW
        · exact powersetIn_mem hW
        · exact hSlM).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (prod_mem hW hW)
  have hhFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} h := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨_, g, hg, hSlEq⟩ := hSlSpec k
    have hSU := sUnion_sacksSlalom_omega_mem hg
    have hSmem : apply Sl (zfNat.{u} k) ∈ powersetIn M.carrier ZFSet.omega.{u} :=
      apply_mem_codomain hSlIsF hn
    have hPairSl : ZFSet.pair (zfNat.{u} k) (apply Sl (zfNat.{u} k)) ∈ Sl :=
      pair_apply_mem (isFunction_of_isFunc hSlIsF) (dom_eq_of_isFunc hSlIsF ▸ hn)
    let u := ZFSet.sUnion (apply Sl (zfNat.{u} k))
    have huW : u ∈ ZFSet.omega.{u} := by dsimp only [u]; rw [hSlEq]; exact hSU.1
    refine ⟨insert u u, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.omega_succ huW⟩,
      zfNat.{u} k, hn, apply Sl (zfNat.{u} k), hSmem, hPairSl, u, huW,
      fun x hx => ZFSet.mem_sUnion.mp hx, fun a ha x hx => ZFSet.mem_sUnion.mpr ⟨a, ha, hx⟩,
      insert u u, ZFSet.omega_succ huW, rfl, rfl⟩, fun y' hy' => ?_⟩
    obtain ⟨_, _, _, S', _, hSl', u', _, hu1, hu2, _, _, rfl, hEq⟩ := ZFSet.mem_sep.mp hy'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hSEq : S' = apply Sl (zfNat.{u} k) :=
      (isFunction_of_isFunc hSlIsF).2 _ S' _ hSl' hPairSl
    have huEq : u' = u := ZFSet.ext fun x => by
      rw [ZFSet.mem_sUnion, ← hSEq]; exact ⟨hu1 x, fun ⟨a, ha, hx⟩ => hu2 a ha x hx⟩
    rw [huEq]
  refine ⟨h, mem_omegaFunsIn.mpr ⟨hhM, hhFunc⟩, ∅, ZFSet.omega_zero, fun n hn _ => ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨hfIn, g, hg, hSlEq⟩ := hSlSpec k
  have hSU := sUnion_sacksSlalom_omega_mem hg
  have hPairSl : ZFSet.pair (zfNat.{u} k) (apply Sl (zfNat.{u} k)) ∈ Sl :=
    pair_apply_mem (isFunction_of_isFunc hSlIsF) (dom_eq_of_isFunc hSlIsF ▸ hn)
  let u := ZFSet.sUnion (apply Sl (zfNat.{u} k))
  have huW : u ∈ ZFSet.omega.{u} := by dsimp only [u]; rw [hSlEq]; exact hSU.1
  have hhVal : apply h (zfNat.{u} k) = insert u u :=
    apply_eq_of_mem (isFunction_of_isFunc hhFunc) (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.omega_succ huW⟩, zfNat.{u} k, hn,
        apply Sl (zfNat.{u} k), apply_mem_codomain hSlIsF hn, hPairSl, u, huW,
        fun x hx => ZFSet.mem_sUnion.mp hx, fun a ha x hx => ZFSet.mem_sUnion.mpr ⟨a, ha, hx⟩,
        insert u u, ZFSet.omega_succ huW, rfl, rfl⟩)
  rw [hhVal]
  have hdom : apply f (zfNat.{u} k) ⊆ insert u u := by
    have := hSU.2 (apply f (zfNat.{u} k)) (hSlEq ▸ hfIn)
    rwa [← hSlEq] at this
  exact hdom

/-- **`𝔟 = ℵ₁` in Iterated Sacks Forcing**. -/
theorem sacksIter_boundingNumberEqAleph1In (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (sacksIterPoset M) G) :
    BoundingNumberEqAleph1In (M.extend (sacksIterPoset M) hG).carrier :=
  dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In
    (sacksIter_dominatingNumberEqAleph1In M hCH hG)

/-- **`𝔰 = ℵ₁` in Iterated Sacks Forcing**. -/
theorem sacksIter_splittingNumberEqAleph1In (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (sacksIterPoset M) G) :
    SplittingNumberEqAleph1In (M.extend (sacksIterPoset M) hG).carrier :=
  dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In
    (sacksIter_dominatingNumberEqAleph1In M hCH hG)

/-- **`𝔱 = ℵ₁` in Iterated Sacks Forcing**. -/
theorem sacksIter_towerNumberEqAleph1In (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (sacksIterPoset M) G) :
    TowerNumberEqAleph1In (M.extend (sacksIterPoset M) hG).carrier :=
  boundingNumberEqAleph1In_implies_towerNumberEqAleph1In
    (sacksIter_boundingNumberEqAleph1In M hCH hG)

/-- **`cov(ℳ) = ℵ₁` in Iterated Sacks Forcing**. -/
theorem sacksIter_meagreCoveringEqAleph1In (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (sacksIterPoset M) G) :
    MeagreCoveringEqAleph1In (M.extend (sacksIterPoset M) hG).carrier :=
  dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In
    (sacksIter_dominatingNumberEqAleph1In M hCH hG)

end SmallInvariants

end TopologyByExample.Forcing
