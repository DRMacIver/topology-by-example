/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.Succ
public import TopologyByExample.Forcing.Examples.LaverModel
import TopologyByExample.Forcing.Miller.ChainCondition

/-!
# Powers of cardinals after a countable-support iteration over GCH

Suppose the conditions at each stage of a countable-support iteration of length `ω₂` are nice
names for sets of finite sequences. Under GCH each stage has at most `ℵ₂` conditions. If the
iteration is proper with the `ℵ₂` chain condition, the extension satisfies `2^ℵ₁ ≤ ℵ₂` and
`2^ℵ₂ ≤ ℵ₃`. This covers the iterations of Sacks, Miller and Laver forcing.

The argument was first written by Gemini (Google's AI model) for Sacks forcing. Claude
(Anthropic's AI model) made it general, working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel


/-- The graph of a recursion is a function. -/
theorem csIter_isFunction_wfRecGraph (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u})
    (a : ZFSet.{u}) : IsFunction (wfRecGraph G a) := by
  refine ⟨fun z hz => let ⟨x, _, hEq⟩ := mem_wfRecGraph.mp hz; ⟨x, wfRec G x, hEq⟩,
    fun x y₁ y₂ h1 h2 => ?_⟩
  obtain ⟨x₁, _, hE1⟩ := mem_wfRecGraph.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
  obtain ⟨x₂, _, hE2⟩ := mem_wfRecGraph.mp h2; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
  rfl

variable {M : CTM.{u}} (spec : CSIterSpec M (aleph2In M.carrier))
  (hcc : HasAleph2CC M.carrier (csIterPoset M spec (ZFSet.mem_insert _ _)))
include hcc

/-- Under `GCH`, if stage `P_γ` of the iteration has size `≤ ℵ₂`, then `laverNiceB M P_γ le_γ`
has size `≤ ℵ₂`. -/
private theorem hasInjectionIn_niceB_aleph2 (hGCH : GCHIn M.carrier)
    {γ : ZFSet.{u}} (hγ2 : γ ∈ aleph2In M.carrier)
    (hPγ2 : HasInjectionIn M.carrier (csIterP M spec γ) (aleph2In M.carrier)) :
    HasInjectionIn M.carrier
      (laverNiceB M.carrier (csIterP M spec γ) (csIterLe M spec γ))
      (aleph2In M.carrier) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hCH : CHIn M.carrier := gchIn_implies_chIn hGCH
  have hγIn : γ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hγ2
  let Pγ := csIterPoset M spec hγIn
  have hccγ : HasAleph2CC M.carrier Pγ := csIter_stage_hasAleph2CC spec hcc hγIn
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

variable (hB : ∀ γ P le, spec.stageB γ P le = laverNiceB M.carrier P le)
include hB

/-- Under `GCH`, every stage `csIterP M spec α` (`α ≤ ω₂^M`) has size `≤ ℵ₂`. -/
theorem csIter_size_le_aleph2 (hGCH : GCHIn M.carrier)
    {α : ZFSet.{u}} (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) :
    HasInjectionIn M.carrier (csIterP M spec α) (aleph2In M.carrier) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  induction hrk : α.rank using WellFoundedLT.induction generalizing α with
  | ind rk ih =>
    have hαM := csIter_mem_M spec hα
    have hαSub2 := csIter_subset_kappa spec hα
    have hPαM := csIterP_mem spec hαM
    have hStageB2 : ∀ γ ∈ α,
        HasInjectionIn M.carrier
          (laverNiceB M.carrier (csIterP M spec γ) (csIterLe M spec γ))
          (aleph2In M.carrier) := fun γ hγα =>
      hasInjectionIn_niceB_aleph2 spec hcc hGCH (hαSub2 hγα)
        (ih γ.rank (hrk ▸ ZFSet.rank_lt_of_mem hγα) (ZFSet.mem_insert_of_mem _ (hαSub2 hγα)) rfl)
    let rα := wfRecGraph (csIterStep M spec) α
    have hrαM : rα ∈ M.carrier := wfRecGraph_mem
      (fun _ hx _ hr => csIterStep_mem spec hx hr)
      (definable3_csIterStep spec) hαM
    obtain ⟨Uα, hUαM, hUαMem⟩ := exists_csIterStepU spec hαM hrαM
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
            obtain ⟨_, rfl, rfl⟩ := (pair_mem_wfRecGraph_csIter spec).mp hγpr
            exact ⟨ZFSet.pair _ _, mem_ran.mpr ⟨γ, hγpr⟩, hγpr,
              _, csIterP_mem spec (hTrans hαM hγα),
              _, csIterLe_mem spec (hTrans hαM hγα), rfl, hB⟩⟩
    have hrαFn : IsFunction rα := csIter_isFunction_wfRecGraph (csIterStep M spec) α
    have hBMapFunc : ZFSet.IsFunc α (powersetIn M.carrier Uα) BMap := by
      refine ⟨ZFSet.sep_subset, fun γ hγα => ?_⟩
      have hγPair : ZFSet.pair γ (ZFSet.pair (csIterP M spec γ)
          (csIterLe M spec γ)) ∈ rα :=
        (pair_mem_wfRecGraph_csIter spec).mpr ⟨hγα, rfl, rfl⟩
      let Bγ := laverNiceB M.carrier (csIterP M spec γ)
        (csIterLe M spec γ)
      have hBγM : Bγ ∈ M.carrier := laverNiceB_mem
        (csIterP_mem spec (hTrans hαM hγα))
        (csIterLe_mem spec (hTrans hαM hγα))
      have hBγP : Bγ ∈ powersetIn M.carrier Uα :=
        (mem_powersetIn hUαM).mpr ⟨hBγM, fun x hx =>
          (hUαMem x).mpr ⟨hrαFn, γ, hγα, _, _, hγPair, (hB _ _ _).symm ▸ hx⟩⟩
      refine ⟨Bγ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγα, hBγP⟩, γ, hγα, Bγ, hBγP, rfl,
        _, _, hγPair, rfl⟩, fun B' hB' => ?_⟩
      obtain ⟨_, _, _, _, _, hEq, P', le', hγP', hB'Eq⟩ := ZFSet.mem_sep.mp hB'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hrαFn.2 γ _ _ hγP' hγPair)
      exact hB'Eq
    have hUαSub : Uα ⊆ ZFSet.sUnion (ran BMap) := fun x hx => by
      obtain ⟨_, γ, hγα, Pγ, leγ, hγP, hxB⟩ := (hUαMem x).mp hx
      have hγPair : ZFSet.pair γ (ZFSet.pair (csIterP M spec γ)
          (csIterLe M spec γ)) ∈ rα :=
        (pair_mem_wfRecGraph_csIter spec).mpr ⟨hγα, rfl, rfl⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hrαFn.2 γ _ _ hγP hγPair)
      have hApp := pair_apply_mem (isFunction_of_isFunc hBMapFunc)
        (dom_eq_of_isFunc hBMapFunc ▸ hγα)
      obtain ⟨_, _, _, _, _, hEq, P', le', hγP', hBEq⟩ := ZFSet.mem_sep.mp hApp
      obtain ⟨rfl, hAEq⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hrαFn.2 γ _ _ hγP' hγPair)
      exact ZFSet.mem_sUnion.mpr ⟨apply BMap γ, mem_ran.mpr ⟨γ, hApp⟩,
        hAEq ▸ hBEq.symm ▸ hB _ _ _ ▸ hxB⟩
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
      have hγPair : ZFSet.pair γ (ZFSet.pair (csIterP M spec γ)
          (csIterLe M spec γ)) ∈ rα :=
        (pair_mem_wfRecGraph_csIter spec).mpr ⟨hγα, rfl, rfl⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hrαFn.2 γ _ _ hγP' hγPair)
      rw [hAEq, hBEq]; exact hStageB2 γ hγα
    have hProdM := prod_mem hαM hUαM
    have hProd2 : HasInjectionIn M.carrier (ZFSet.prod α Uα) (aleph2In M.carrier) :=
      hasInjectionIn_trans hProdM (prod_mem h2M h2M) h2M
        (hasInjectionIn_prod_map hαM hUαM h2M h2M (hasInjectionIn_of_subset hαM hαSub2) hUα2)
        (hasInjectionIn_card_prod_self h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
    refine hasInjectionIn_aleph2_of_small_subsets_of_gch hGCH hPαM hProdM hProd2 (fun p hp => ?_)
      fun p hp => ?_
    · have hpS := (mem_csIterP spec hα).mp hp
      refine (mem_powersetIn hProdM).mpr ⟨hpS.1, fun z hz => ?_⟩
      obtain ⟨γ, v, rfl⟩ := hpS.2.1.1 z hz
      have hγd : γ ∈ dom p := mem_dom.mpr ⟨v, hz⟩
      have hγα : γ ∈ α := hpS.2.2.1 hγd
      have hvEq : v = apply p γ := (apply_eq_of_mem hpS.2.1 hz).symm
      have hvB : v ∈ spec.stageB γ (csIterP M spec γ) (csIterLe M spec γ) :=
        (csIterStageQ_B spec (hαSub2 hγα)) ▸ (hvEq ▸ (hpS.2.2.2.2 γ hγα hγd).1)
      exact ZFSet.pair_mem_prod.mpr ⟨hγα, (hUαMem v).mpr ⟨hrαFn, γ, hγα, _, _,
        (pair_mem_wfRecGraph_csIter spec).mpr ⟨hγα, rfl, rfl⟩, hvB⟩⟩
    · have hpS := (mem_csIterP spec hα).mp hp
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
          have hvB : v ∈ spec.stageB γ (csIterP M spec γ) (csIterLe M spec γ) :=
            (csIterStageQ_B spec (hαSub2 hγα)) ▸
              ((apply_eq_of_mem hpS.2.1 hz).symm ▸ (hpS.2.2.2.2 γ hγα hγd).1)
          have hvU : v ∈ Uα := (hUαMem v).mpr ⟨hrαFn, γ, hγα, _, _,
            (pair_mem_wfRecGraph_csIter spec).mpr ⟨hγα, rfl, rfl⟩, hvB⟩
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

variable (hProp : IsProperIn M.carrier (csIterPoset M spec (ZFSet.mem_insert _ _)))
include hProp

/-- Cardinal upper bounds in `M[G]` for `G` generic for the full iteration under `GCH`:
`𝒫^{M[G]}(ω₁) ↪ ω₂`, `𝒫^{M[G]}(ω) ↪ ω₂`, and `𝒫^{M[G]}(ω₂) ↪ ω₃`. -/
theorem csIter_cardinal_upper_bounds (hGCH : GCHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert _ _)) G) :
    let MG := (M.extend (csIterPoset M spec (ZFSet.mem_insert _ _)) hG).carrier
    haveI : TransitiveModel MG := (M.extend (csIterPoset M spec (ZFSet.mem_insert _ _)) hG).model
    HasInjectionIn MG (powersetIn MG (aleph1In MG)) (aleph2In MG) ∧
    HasInjectionIn MG (powersetIn MG ZFSet.omega.{u}) (aleph2In MG) ∧
    HasInjectionIn MG (powersetIn MG (aleph2In MG)) (aleph3In MG) := by
  have : TransitiveModel M.carrier := M.model
  let P2 := csIterPoset M spec (ZFSet.mem_insert _ _)
  let MG := (M.extend P2 hG).carrier
  have : TransitiveModel MG := (M.extend P2 hG).model
  have hCH : CHIn M.carrier := gchIn_implies_chIn hGCH
  have h1Eq : aleph1In MG = aleph1In M.carrier :=
    proper_and_aleph2CC_preserves_alephNat M P2 hProp hcc hG 1
  have h2Eq : aleph2In MG = aleph2In M.carrier :=
    proper_and_aleph2CC_preserves_alephNat M P2 hProp hcc hG 2
  have h3Eq : aleph3In MG = aleph3In M.carrier :=
    proper_and_aleph2CC_preserves_alephNat M P2 hProp hcc hG 3
  have hP2Size : HasInjectionIn M.carrier P2.P (aleph2In M.carrier) :=
    csIter_size_le_aleph2 spec hcc hB hGCH (ZFSet.mem_insert _ _)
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

end TopologyByExample.Forcing
