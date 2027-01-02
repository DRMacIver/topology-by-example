/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.FSRandom.Syntax
import TopologyByExample.Forcing.Cardinals.FiniteSubsets
import TopologyByExample.Forcing.Cardinals.Injection

/-!
# Forcing a named binary tree to have positive measure

The assertion that a name evaluates to a pruned tree of positive measure can be
forced by a single condition of the filter. The condition forces the empty node
into the tree, ensures prefix closure and extendibility, and gives a uniform lower
bound on level densities. The bound has finite witnesses in the ground model.

This argument was written by Gemini (Google's AI model) under the direction of
David R. MacIver. Codex (OpenAI's AI model) applied `FSInA` and the common tree measure
under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem fsRndTreeGood_mono {α leα τ p q : ZFSet.{u}}
    (hTrans : ∀ a b c, ZFSet.pair a b ∈ leα → ZFSet.pair b c ∈ leα → ZFSet.pair a c ∈ leα)
    (hqp : ZFSet.pair q p ∈ leα) (h : fsRndTreeGood M α leα τ p) :
    fsRndTreeGood M α leα τ q :=
  ⟨fun u hu huq ↦ h.1 u hu (hTrans u q p huq hqp),
   fun u hu huq ↦ h.2.1 u hu (hTrans u q p huq hqp),
   fun u hu huq ↦ h.2.2 u hu (hTrans u q p huq hqp)⟩

/-- Semantic equivalence for `FSInA`. -/
theorem fsRndTreeMem_iff_forall_generic (M : CTM.{u}) {book α τ p s : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hτ : τ ∈ fsRndTreeNames M.carrier α)
    (hp : p ∈ fsDomain M.carrier α) (hs : s ∈ rndBinSeqs.{u}) :
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
    FSInA (fsDomain M.carrier α) (fsIterLe M.carrier book α) τ p s ↔
      ∀ K : Set ZFSet.{u}, IsGeneric Pα K → p ∈ K →
        s ∈ fsRndEvalTree τ (genericSet Pα K) := by
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
  have hτM := TransitiveModel.trans (fsRndTreeNames_mem ((fsFrame M.carrier).stage_mem hα)) hτ
  have hiff := fsInA_iff (P := Pα) hτM hp (TransitiveModel.trans rndBinSeqs_mem hs)
  refine hiff.trans (forall_congr' fun K ↦ forall₂_congr fun hK _ ↦ ?_)
  exact ((mem_nameValue_genericSet hK).trans (and_iff_right hs)).symm

/-- Positivity of `rndMeas T` in `N ⊇ M` is witnessed by finite level injections in
`fsRndFinInjSet M`. -/
theorem fsRnd_posMeas_iff_finInj {N : Set ZFSet.{u}} [TransitiveModel N]
    (hSub : M ⊆ N) {T : ZFSet.{u}} (hTN : T ∈ N) :
    0 < rndMeas T ↔
      ∃ k ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u},
        ∃ f ∈ fsRndFinInjSet M, fsRndIsLevelInj k n f ∧
          ∀ pr ∈ f, ∃ s ∈ rndBinSeqs.{u}, ∃ a ∈ ZFSet.omega.{u}, ∃ t ∈ rndBinSeqs.{u},
            pr = ZFSet.pair s (ZFSet.pair a t) ∧ t ∈ T := by
  have hProdM : ZFSet.prod rndBinSeqs.{u} (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}) ∈ M :=
    TransitiveModel.prod_mem rndBinSeqs_mem
      (TransitiveModel.prod_mem TransitiveModel.omega_mem rndBinSeqs_mem)
  rw [rndMeas_pos_iff_hasInjectionIn hTN]
  refine exists_congr fun k ↦ and_congr_right fun hk ↦
    forall_congr' fun n ↦ forall_congr' fun hn ↦ ?_
  constructor
  · rintro ⟨f, hfN, hf⟩
    have hsub : insert k k ⊆ ZFSet.omega := by
      intro i hi
      rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
      · exact hk
      · exact isOrdinal_omega.isTransitive _ hk hi
    have hg : fsRndIsLevelInj k n f := by
      refine isInjection_of_subset hf fun z hz ↦ ?_
      obtain ⟨a, ha, t, ht, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.mem_inter.mp ht).2⟩
    have hpr (pr) (h : pr ∈ f) : ∃ s ∈ rndBinSeqs, ∃ a ∈ ZFSet.omega, ∃ t ∈ rndBinSeqs,
        pr = ZFSet.pair s (ZFSet.pair a t) ∧ t ∈ T := by
      obtain ⟨s, hs, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hf.1.1 h)
      obtain ⟨a, ha, t, ht, rfl⟩ := ZFSet.mem_prod.mp hy
      obtain ⟨htT, htL⟩ := ZFSet.mem_inter.mp ht
      exact ⟨s, ZFSet.sep_subset hs, a, hsub ha, t, ZFSet.sep_subset htL, rfl, htT⟩
    refine ⟨f, mem_finSubsetsIn_of_finite hProdM ?_ ?_, hg, hpr⟩
    · refine (isFiniteIn_of_isFunction_dom_finite hfN (isFunction_of_isFunc hf.1) ?_).finite
      rw [dom_eq_of_isFunc hf.1]
      refine isFiniteIn_of_finite (rndLevel_mem hn) ?_
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      refine (Set.finite_range (rndOfFinBool.{u} (n := n))).subset fun s hs ↦ ?_
      obtain ⟨v, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega n)).mp hs)
      exact ⟨v, rfl⟩
    · intro pr h
      obtain ⟨s, hs, a, ha, t, ht, rfl, -⟩ := hpr pr h
      exact ZFSet.pair_mem_prod.mpr ⟨hs, ZFSet.pair_mem_prod.mpr ⟨ha, ht⟩⟩
  · rintro ⟨f, hf, hg, hpr⟩
    refine ⟨f, hSub (TransitiveModel.trans fsRndFinInjSet_mem hf),
      isInjection_of_apply_inj ⟨?_, hg.1.2⟩ (fun _ hx _ hy ↦ hg.apply_inj hx hy)⟩
    intro pr h
    obtain ⟨s, -, a, -, t, -, rfl, ht⟩ := hpr pr h
    obtain ⟨hs, hy⟩ := ZFSet.pair_mem_prod.mp (hg.1.1 h)
    obtain ⟨ha, htL⟩ := ZFSet.pair_mem_prod.mp hy
    exact ZFSet.pair_mem_prod.mpr ⟨hs, ZFSet.pair_mem_prod.mpr ⟨ha,
      ZFSet.mem_inter.mpr ⟨ht, htL⟩⟩⟩

/-- Helper: given a finite witness `f ∈ fsRndFinInjSet M` whose range lies in `fsRndEvalTree τ G`,
some condition `u ∈ G` below `w` satisfies `fsRndInjInTree Pα leα τ u f`. -/
private theorem exists_cond_forcing_injInTree (M : CTM.{u}) {book α τ w f : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    {K : Set ZFSet.{u}} (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α hα) K)
    (hwK : w ∈ K) (hf : f ∈ fsRndFinInjSet M.carrier)
    (hIn : ∀ pr ∈ f, ∃ s ∈ rndBinSeqs.{u}, ∃ a ∈ ZFSet.omega.{u}, ∃ t ∈ rndBinSeqs.{u},
      pr = ZFSet.pair s (ZFSet.pair a t) ∧
        t ∈ fsRndEvalTree τ (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α hα) K)) :
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
    ∃ u ∈ K, ZFSet.pair u w ∈ Pα.le ∧
      fsRndInjInTree (fsDomain M.carrier α) (fsIterLe M.carrier book α) τ u f := by
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
  have hProd := TransitiveModel.prod_mem (rndBinSeqs_mem (M := M.carrier))
    (TransitiveModel.prod_mem TransitiveModel.omega_mem rndBinSeqs_mem)
  let R (pr c : ZFSet.{u}) := ∃ s ∈ rndBinSeqs, ∃ a ∈ ZFSet.omega, ∃ t ∈ rndBinSeqs,
    pr = ZFSet.pair s (ZFSet.pair a t) ∧ c ∈ apply τ t
  have he (pr) (hp : pr ∈ f) : ∃ c ∈ K, R pr c := by
    obtain ⟨s, hs, a, ha, t, ht, rfl, htT⟩ := hIn pr hp
    obtain ⟨-, c, hcτ, hcK⟩ := (mem_nameValue_genericSet hK).mp htT
    exact ⟨c, hcK, s, hs, a, ha, t, ht, rfl, hcτ⟩
  obtain ⟨u, hu, huw, h⟩ := filter_finite_lower_bound Pα hK.toIsFilter hProd hf hwK he
  refine ⟨u, hu, huw, fun pr hp ↦ ?_⟩
  obtain ⟨c, -, ⟨s, hs, a, ha, t, ht, rfl, hcτ⟩, huc⟩ := h pr hp
  exact ⟨s, hs, a, ha, t, ht, rfl, fsInA_of_le hcτ huc⟩

/-- If the evaluated tree has positive measure, some condition in the generic filter
forces a fixed positive lower bound on all levels. -/
theorem exists_cond_forcing_posMeas (M : CTM.{u}) {book α τ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (hτ : τ ∈ fsRndTreeNames M.carrier α)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) K)
    (hPos : 0 < rndMeas (fsRndEvalTree τ (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) K))) :
    let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ hα2
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
    ∃ r ∈ K, ∃ k ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u},
      ∀ w ∈ Pα.P, ZFSet.pair w r ∈ Pα.le →
        ∃ u ∈ Pα.P, ZFSet.pair u w ∈ Pα.le ∧ ∃ f ∈ fsRndFinInjSet M.carrier,
          fsRndIsLevelInj k n f ∧ fsRndInjInTree Pα.P Pα.le τ u f := by
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hαM : α ∈ M.carrier := TransitiveModel.trans aleph2In_mem hα2
  have hτM : τ ∈ M.carrier := TransitiveModel.trans (fsRndTreeNames_mem hαM) hτ
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hFinM : fsRndFinInjSet M.carrier ∈ M.carrier := fsRndFinInjSet_mem
  let MK := (M.extend Pα hK).carrier
  have hSubK : M.carrier ⊆ MK := subset_genericExtension Pα hK.toIsFilter.one_mem
  have hTMK := fsRndEvalTree_mem_ext hSubK hαM hτ
    (genericSet_mem_genericExtension Pα hK.toIsFilter)
  obtain ⟨k, hk, hkAll⟩ := (fsRnd_posMeas_iff_finInj hSubK hTMK).mp hPos
  have hkM := TransitiveModel.trans hW hk
  have hP := Pα.P_mem
  have hl := Pα.le_mem
  have hInj : Definable2 M.carrier (fsRndInjInTree Pα.P Pα.le τ) :=
    definable_fsRndInjInTree (.const hP) (.const hl) (.const hτM) (.var 0) (.var 1)
  have hd : Definable1 M.carrier fun w ↦ ∀ n ∈ ZFSet.omega, ∃ u ∈ Pα.P,
      Pα.Le u w ∧ ∃ f ∈ fsRndFinInjSet M.carrier, fsRndIsLevelInj k n f ∧
        fsRndInjInTree Pα.P Pα.le τ u f := by
    unfold ForcingPoset.Le
    zfdef [hInj, definable_fsRndIsLevelInj (M := M.carrier)]
  obtain ⟨r, hr, h⟩ := hK.exists_forall_below hd fun w hw n hn ↦ by
    obtain ⟨f, hf, hi, hIn⟩ := hkAll n hn
    obtain ⟨u, hu, huw, hPr⟩ :=
      exists_cond_forcing_injInTree M hBookM hBookFunc hαIns hK hw hf hIn
    exact ⟨u, hK.subset hu, huw, f, hf, hi, hPr⟩
  exact ⟨r, hr, k, hk, fun n hn w hw hwr ↦ h w hw hwr n hn⟩

/-- When a name evaluates to a pruned tree, every member of the generic
filter satisfies the extension and prefix clauses. -/
theorem fsRndPrunes_of_generic {P : ForcingPoset M} {K : Set ZFSet.{u}} {τ q : ZFSet.{u}}
    (hτ : τ ∈ M) (hK : IsGeneric P K)
    (hPr : rndIsPrunedTree (fsRndEvalTree τ (genericSet P K))) (hq : q ∈ K) :
    fsRndPrunes P.P P.le τ q := by
  intro s hs hqs
  have hsT : s ∈ fsRndEvalTree τ (genericSet P K) :=
    (mem_nameValue_genericSet hK).mpr
      ⟨hs, hqs.exists_mem hτ (TransitiveModel.trans rndBinSeqs_mem hs) hK hq⟩
  constructor
  · intro m hm hsub
    obtain ⟨-, c, hcτ, hc⟩ := (mem_nameValue_genericSet hK).mp (hPr.1.2 s hsT m hm hsub)
    obtain ⟨v, hv, hvq, hmem⟩ := exists_fsInA_of_mem hK.toIsFilter hcτ hc hq
    exact ⟨v, hK.subset hv, hvq, hmem⟩
  · obtain ⟨b, hb, ht⟩ := hPr.2.2 s hsT
    obtain ⟨-, c, hcτ, hc⟩ := (mem_nameValue_genericSet hK).mp ht
    obtain ⟨v, hv, hvq, hmem⟩ := exists_fsInA_of_mem hK.toIsFilter hcτ hc hq
    exact ⟨v, hK.subset hv, hvq, b, hb, hmem⟩

/-- If `fsRndEvalTree τ K` is a pruned positive-measure tree in `M[K]`, then some `u ∈ K`
satisfies `fsRndTreeGood M α (fsIterLe M book α) τ u`. -/
theorem exists_cond_forcing_treeGood (M : CTM.{u}) {book α τ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (hτ : τ ∈ fsRndTreeNames M.carrier α)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) K)
    (hPr : rndIsPrunedTree (fsRndEvalTree τ (genericSet
      (fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)) K)))
    (hPos : 0 < rndMeas (fsRndEvalTree τ (genericSet
      (fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)) K))) :
    ∃ u ∈ K, fsRndTreeGood M.carrier α (fsIterLe M.carrier book α) τ u := by
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hαM : α ∈ M.carrier := TransitiveModel.trans aleph2In_mem hα2
  have hτM := TransitiveModel.trans (fsRndTreeNames_mem hαM) hτ
  have hd : Definable1 M.carrier (fsRndPrunes Pα.P Pα.le τ) :=
    definable_fsRndPrunes (.const Pα.P_mem) (.const Pα.le_mem) (.const hτM) (.var 0)
  obtain ⟨u, hu, hu'⟩ :=
    hK.exists_forall_below hd fun _ hq ↦ fsRndPrunes_of_generic hτM hK hPr hq
  obtain ⟨-, c, hcτ, hc⟩ := (mem_nameValue_genericSet hK).mp hPr.2.1
  obtain ⟨v, hv, hvu, hroot⟩ := exists_fsInA_of_mem hK.toIsFilter hcτ hc hu
  obtain ⟨w, hw, k, hk, hpos⟩ := exists_cond_forcing_posMeas M hBookM hBookFunc hα2 hτ hK hPos
  obtain ⟨p, hp, hpv, hpw⟩ := hK.directed hv hw
  exact ⟨p, hp, FSInA.mono hroot hpv, fun q hq hqp ↦ hu' q hq (Pα.le_trans hqp (hpv.trans hvu)),
    fun q hq hqp ↦ ⟨q, hq, Pα.le_refl q hq, k, hk, fun n hn z hz hzq ↦
      hpos n hn z hz (Pα.le_trans hzq (Pα.le_trans hqp hpw))⟩⟩

end TopologyByExample.Forcing
