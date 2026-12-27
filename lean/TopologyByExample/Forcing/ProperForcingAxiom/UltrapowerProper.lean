/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.Formula
public import TopologyByExample.Forcing.LargeCardinals.Laver.Formulas
public import TopologyByExample.Forcing.LargeCardinals.UltrapowerSets
public import TopologyByExample.Forcing.LargeCardinals.UltrapowerSubsets
public import TopologyByExample.Forcing.Names.Pools
public import TopologyByExample.Forcing.Preservation.KappaCCCardinals
public import TopologyByExample.Forcing.Proper.ClubWitness
public import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
public import TopologyByExample.Forcing.ProperForcingAxiom.GoodStages
public import TopologyByExample.Forcing.ProperForcingAxiom.Sentence
public import TopologyByExample.Forcing.ProperForcingAxiom.Statement
public import TopologyByExample.Forcing.Submodels.FiniteCharacter
import TopologyByExample.Forcing.Boolean.Equality
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.Cardinals.SplittingTower
import TopologyByExample.Forcing.Cardinals.UnderCH
import TopologyByExample.Forcing.Cohen.SplittingNumber
import TopologyByExample.Forcing.MartinAxiom.Definitions
import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
import TopologyByExample.Forcing.OpenColouring.Statement

/-!
# Properness in an extension of the ultrapower

Let `κ` be supercompact in `M`, let `N` be the ultrapower of `M` by a normal fine `κ`-complete
ultrafilter on `P_κ(λ)`, and let `P` be a poset with greatest element `∅` and the `κ`-chain
condition. Consider names which are forced over `M` by the empty condition to be a proper poset. If
`λ ≥ κ` is a cardinal of `M` which is large enough for `P` and the names, then they are forced over
`N` to be a proper poset.

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- If `S ∈ M` consists of `P`-names and `Y ∈ M[G]` satisfies `Y ⊆ { val G σ | σ ∈ S }`, then
`HasInjectionIn M[G] Y S`. -/
theorem hasInjectionIn_of_subset_val_image (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) {S Y : ZFSet.{u}}
    (hSM : S ∈ M.carrier) (hSNames : ∀ σ ∈ S, IsName poset.P σ)
    (hYMG : Y ∈ (M.extend poset hG).carrier) (hYSub : ∀ y ∈ Y, ∃ σ ∈ S, val G σ = y) :
    HasInjectionIn (M.extend poset hG).carrier Y S := by
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub := subset_genericExtension poset hG.one_mem
  have hSMG : S ∈ MG := hSub hSM
  rcases ZFSet.eq_empty_or_nonempty Y with rfl | ⟨y₀, hy₀⟩
  · exact ⟨∅, TransitiveModel.empty_mem MG,
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun x hx => (ZFSet.notMem_empty _ hx).elim⟩,
      fun x hx => (ZFSet.notMem_empty _ hx).elim⟩
  · -- Construct the `P`-name `E_S = { (opairName one (check one σ) σ, one) | σ ∈ S } ∈ M`.
    have hCkDef := definable2_check (M := M.carrier) poset.one_mem
    have hOpDef := definable3_opairName (M := M.carrier) poset.one_mem
    have hDef : Definable2 M.carrier (fun σ pr =>
        pr = ZFSet.pair (opairName poset.one (check poset.one σ) σ) poset.one) := by
      have hT := TransitiveModel.trans (M := M.carrier)
      have hNe := TransitiveModel.nonempty (M := M.carrier)
      have hEx : DefinablePred M.carrier (fun ρ =>
          ∃ c ∈ M.carrier, c = check poset.one (ρ 0) ∧
          ∃ op ∈ M.carrier, op = opairName poset.one c (ρ 0) ∧
          ρ 1 = ZFSet.pair op poset.one) :=
        (DefinablePred.ex
          ((hCkDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
            (DefinablePred.ex
              ((hOpDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).and
                (((Delta0Pred.isPair hT hNe 0 1 2).reindex
                  (fun | 0 => 1 | 1 => 0 | 2 => 4 | n => n)).spec
                    poset.one_mem).toDefinable)))).of_iff
          fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact hEx.of_iff fun ρ hρ =>
        ⟨fun ⟨_, _, rfl, _, _, rfl, hE⟩ => hE, fun hE =>
          ⟨_, check_mem poset.one_mem (hρ 0), rfl, _,
           opairName_mem poset.one_mem (check_mem poset.one_mem (hρ 0)) (hρ 0), rfl, hE⟩⟩
    obtain ⟨ES, hESM, hESMem⟩ := TransitiveModel.replacement_of_definable hDef hSM
      (fun σ hσ => let hσM := TransitiveModel.trans hSM hσ
        ⟨_, ⟨TransitiveModel.pair_mem
          (opairName_mem poset.one_mem (check_mem poset.one_mem hσM) hσM) poset.one_mem, rfl⟩,
         fun _ ⟨_, hEq⟩ => hEq⟩)
    have hESName : IsName poset.P ES := by
      rw [isName_iff]; intro pr hpr
      obtain ⟨_, σ, hσS, rfl⟩ := (hESMem pr).mp hpr
      exact ⟨_, poset.one, rfl, poset.one_mem_P,
        isName_opairName poset.one_mem_P (isName_check poset.one_mem_P σ) (hSNames σ hσS)⟩
    let ev := val G ES
    have hevMG : ev ∈ MG := ⟨ES, hESM, hESName, rfl⟩
    have hevMem : ∀ pr, pr ∈ ev ↔ ∃ σ ∈ S, pr = ZFSet.pair σ (val G σ) := fun pr => by
      change pr ∈ val G ES ↔ _; rw [mem_val]
      constructor
      · rintro ⟨τ, p, hτp, _, rfl⟩
        obtain ⟨_, σ, hσS, hEq⟩ := (hESMem _).mp hτp
        obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq
        exact ⟨σ, hσS, (val_opairName hG.one_mem).trans (by rw [val_check hG.one_mem])⟩
      · rintro ⟨σ, hσS, rfl⟩
        exact ⟨opairName poset.one (check poset.one σ) σ, poset.one,
          (hESMem _).mpr ⟨TransitiveModel.pair_mem
            (opairName_mem poset.one_mem (check_mem poset.one_mem (TransitiveModel.trans hSM hσS))
              (TransitiveModel.trans hSM hσS)) poset.one_mem, σ, hσS, rfl⟩,
          hG.one_mem, (val_opairName hG.one_mem).trans (by rw [val_check hG.one_mem])⟩
    let g := ZFSet.sep (fun pr => ∃ σ ∈ S, ∃ y ∈ Y, pr = ZFSet.pair σ y ∧
        (ZFSet.pair σ y ∈ ev ∨ (y = y₀ ∧ ∀ z ∈ Y, ZFSet.pair σ z ∉ ev))) (ZFSet.prod S Y)
    have hgMG : g ∈ MG := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ σ ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair σ y ∧
            (ZFSet.pair σ y ∈ ρ 3 ∨ (y = ρ 4 ∧ ∀ z ∈ ρ 2, ZFSet.pair σ z ∉ ρ 3))) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.pair_mem 1 0 5).or
            ((PureDelta0.eq 0 6).and (PureDelta0.ball 4 (PureDelta0.pair_mem 2 0 6).not)))))
      have hD := hRaw.toDefinable1 (M := MG) [S, Y, ev, y₀] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hSMG
        · exact hYMG
        · exact hevMG
        · exact TransitiveModel.trans hYMG hy₀)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (TransitiveModel.prod_mem hSMG hYMG)
    have hSurj : HasSurjectionIn MG S Y := by
      refine ⟨g, hgMG, ⟨ZFSet.sep_subset, fun σ hσS => ?_⟩, fun y hyY => ?_⟩
      · by_cases hIn : val G σ ∈ Y
        · refine ⟨val G σ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hσS, hIn⟩,
              σ, hσS, val G σ, hIn, rfl, Or.inl ((hevMem _).mpr ⟨σ, hσS, rfl⟩)⟩, fun y' hy' => ?_⟩
          obtain ⟨_, _, _, _, _, hEq, hOr⟩ := ZFSet.mem_sep.mp hy'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          rcases hOr with hEv | ⟨_, hNone⟩
          · obtain ⟨σ', _, hE⟩ := (hevMem _).mp hEv
            obtain ⟨rfl, hY⟩ := ZFSet.pair_inj.mp hE; exact hY
          · exact (hNone (val G σ) hIn ((hevMem _).mpr ⟨σ, hσS, rfl⟩)).elim
        · have hNone : ∀ z ∈ Y, ZFSet.pair σ z ∉ ev := fun z hzY hEv => by
            obtain ⟨σ', _, hE⟩ := (hevMem _).mp hEv
            obtain ⟨rfl, hY⟩ := ZFSet.pair_inj.mp hE
            exact hIn (hY ▸ hzY)
          refine ⟨y₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hσS, hy₀⟩,
              σ, hσS, y₀, hy₀, rfl, Or.inr ⟨rfl, hNone⟩⟩, fun y' hy' => ?_⟩
          obtain ⟨_, _, _, y'', hy''Y, hEq, hOr⟩ := ZFSet.mem_sep.mp hy'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          rcases hOr with hEv | ⟨rfl, _⟩
          · exact (hNone y' hy''Y hEv).elim
          · rfl
      · obtain ⟨σ, hσS, rfl⟩ := hYSub y hyY
        exact ⟨σ, hσS, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hσS, hyY⟩,
          σ, hσS, val G σ, hyY, rfl, Or.inl ((hevMem _).mpr ⟨σ, hσS, rfl⟩)⟩⟩
    exact hasInjectionIn_of_hasSurjectionIn hYMG hSMG hSurj

/-- If `poset` has `κ`-cc, `λ ≥ κ` is a cardinal in `M`, and `poset.P, poset.le ∈ H(λ^+)^M`, then
`heredCardLtIn M[G'] (cardSuccIn M[G'] lam) ⊆ N_U[G']`. -/
theorem heredCardLtIn_extension_subset_ultrapower (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {κ lam U : ZFSet.{u}} (hSC : IsSupercompactIn M.carrier κ)
    (hKcc : HasKappaCC M.carrier poset κ)
    (hlamM : lam ∈ M.carrier) (hlamCard : IsCardinalIn M.carrier lam) (hκLam : κ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U)
    (hPH : poset.P ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hLeH : poset.le ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    {G' : Set ZFSet.{u}}
    (hG'_N : IsGeneric
      (⟨poset.P, poset.le, poset.one,
        heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hPH,
        heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hLeH,
        TransitiveModel.trans (M := (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier)
          (heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hPH)
          poset.one_mem_P,
        poset.one_mem_P, poset.le_subset, poset.le_refl, poset.le_trans, poset.le_one⟩ :
        ForcingPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier) G') :
    let hG'_M := isGeneric_of_ultrapower_generic M poset hSC hlamM hlamCard.1 hU hPH hLeH hG'_N
    ∀ x ∈ @heredCardLtIn (M.extend poset hG'_M).carrier (M.extend poset hG'_M).model
        (@cardSuccIn (M.extend poset hG'_M).carrier (M.extend poset hG'_M).model lam),
      x ∈ genericExtension (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier poset.P G' := by
  intro hG'_M x hxH
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend poset hG'_M).carrier
  have : TransitiveModel MG := (M.extend poset hG'_M).model
  have hSub := subset_genericExtension poset hG'_M.one_mem
  have hWlam : ZFSet.omega.{u} ⊆ lam := fun z hz =>
    hκLam (hSC.2.2.1.1.1.isTransitive.mem_trans hz hSC.2.1)
  have hlamMG : lam ∈ MG := hSub hlamM
  have hlamCardMG : IsCardinalIn MG lam :=
    hasKappaCC_preserves_cardinals_ge M poset hSC.1 hSC.2.2.1 hSC.2.1 hKcc hG'_M hlamM hlamCard
      hκLam
  have hθMG := cardSuccIn_mem (M := MG) hlamMG
  obtain ⟨hθRegMG, hWθMG⟩ := isRegularCardinalIn_cardSuccIn hlamMG hlamCardMG hWlam
  have hxSingH : ({x} : ZFSet.{u}) ∈ heredCardLtIn MG (cardSuccIn MG lam) :=
    singleton_mem_heredCardLtIn hθMG hθRegMG hWθMG hxH
  obtain ⟨hxMG, _⟩ := (mem_heredCardLtIn hθMG hθRegMG.1).mp hxH
  obtain ⟨_, α, hαθ, hTcInjα⟩ := (mem_heredCardLtIn hθMG hθRegMG.1).mp hxSingH
  have hTcInjLam : HasInjectionIn MG (tc {x}) lam :=
    hasInjectionIn_trans (tc_mem (TransitiveModel.singleton_mem hxMG))
      (TransitiveModel.trans hθMG hαθ) hlamMG hTcInjα
      (hasInjectionIn_of_mem_cardSuccIn hlamMG hαθ)
  exact mem_ultrapower_extension_of_hasInjectionIn_tc M poset hSC hlamM hlamCard hWlam hU hPH hLeH
    hG'_N hxMG hTcInjLam

/-- Let `poset` have the `κ`-chain condition, let `λ ≥ κ` be a cardinal in `M`, and let
`QP' ∈ H(λ^+)^M` be a `P`-name such that `𝒫^M(dom QP' × P.P)` injects into `λ`. Then both
`val G' QP'` and `𝒫^{M[G']}(val G' QP')` lie in `H(λ^+)^{M[G']}`. -/
theorem val_and_powerset_mem_heredCardLtIn (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {κ lam QP' : ZFSet.{u}} (hSC : IsSupercompactIn M.carrier κ)
    (hKcc : HasKappaCC M.carrier poset κ)
    (hlamM : lam ∈ M.carrier) (hlamCard : IsCardinalIn M.carrier lam) (hκLam : κ ⊆ lam)
    (hQP'N : IsName poset.P QP')
    (hQP'H : QP' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hPowDom : HasInjectionIn M.carrier
      (TransitiveModel.powersetIn M.carrier (ZFSet.prod (dom QP') poset.P)) lam)
    {G' : Set ZFSet.{u}} (hG' : IsGeneric poset G') :
    val G' QP' ∈ @heredCardLtIn (M.extend poset hG').carrier (M.extend poset hG').model
        (@cardSuccIn (M.extend poset hG').carrier (M.extend poset hG').model lam) ∧
    @TransitiveModel.powersetIn (M.extend poset hG').carrier (M.extend poset hG').model
        (val G' QP') ∈
      @heredCardLtIn (M.extend poset hG').carrier (M.extend poset hG').model
        (@cardSuccIn (M.extend poset hG').carrier (M.extend poset hG').model lam) := by
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend poset hG').carrier
  have : TransitiveModel MG := (M.extend poset hG').model
  have hSub := subset_genericExtension poset hG'.one_mem
  have hWlam : ZFSet.omega.{u} ⊆ lam := fun z hz =>
    hκLam (hSC.2.2.1.1.1.isTransitive.mem_trans hz hSC.2.1)
  have hθM := cardSuccIn_mem (M := M.carrier) hlamM
  have hθCardM := isCardinalIn_cardSuccIn (M := M.carrier) hlamM
  obtain ⟨hQP'M, μ₀, hμ₀θ, hTcQP'Inj⟩ := (mem_heredCardLtIn hθM hθCardM).mp hQP'H
  have hTcQP'Lam : HasInjectionIn M.carrier (tc QP') lam :=
    hasInjectionIn_trans (tc_mem hQP'M) (TransitiveModel.trans hθM hμ₀θ) hlamM hTcQP'Inj
      (hasInjectionIn_of_mem_cardSuccIn hlamM hμ₀θ)
  have hlamMG : lam ∈ MG := hSub hlamM
  have hlamCardMG : IsCardinalIn MG lam :=
    hasKappaCC_preserves_cardinals_ge M poset hSC.1 hSC.2.2.1 hSC.2.1 hKcc hG' hlamM hlamCard
      hκLam
  have hθMG := cardSuccIn_mem (M := MG) hlamMG
  obtain ⟨hθRegMG, hWθMG⟩ := isRegularCardinalIn_cardSuccIn hlamMG hlamCardMG hWlam
  have hlamθMG : lam ∈ cardSuccIn MG lam := mem_cardSuccIn_of_isOrdinal hlamMG hlamCardMG.1
  -- 1. `val G' QP' ∈ H(λ^+)^{M[G']}` via `mem_tc_val_exists_mem_tc` on `Stc`.
  let Stc := ZFSet.sep (IsName poset.P) (tc QP')
  have hStcM : Stc ∈ M.carrier := by
    have hD : Definable1 M.carrier (IsName poset.P) :=
      ⟨ZFFormula.isNameF 1 0, fun _ => poset.P, fun _ => poset.P_mem, fun ρ hρ => by
        have h1 : interleave ρ (fun _ => poset.P) 1 = poset.P := interleave_odd ρ _ 0
        have h0 : interleave ρ (fun _ => poset.P) 0 = ρ 0 := interleave_even ρ _ 0
        rw [realize_isNameF (h1.symm ▸ poset.P_mem) (h0.symm ▸ hρ 0), h1, h0]⟩
    exact TransitiveModel.sep_mem_of_definable hD (tc_mem hQP'M)
  have hValMG : val G' QP' ∈ MG := ⟨QP', hQP'M, hQP'N, rfl⟩
  have hTcValInj : HasInjectionIn MG (tc (val G' QP')) lam := by
    have h1 : HasInjectionIn MG (tc (val G' QP')) Stc :=
      hasInjectionIn_of_subset_val_image M poset hG' hStcM (fun σ hσ => (ZFSet.mem_sep.mp hσ).2)
        (tc_mem hValMG) (fun y hy =>
          let ⟨σ, hσTc, hσN, hEq⟩ := mem_tc_val_exists_mem_tc hQP'N y hy
          ⟨σ, ZFSet.mem_sep.mpr ⟨hσTc, hσN⟩, hEq⟩)
    obtain ⟨f, hfM, hfI⟩ := hasInjectionIn_trans hStcM (tc_mem hQP'M) hlamM
      (hasInjectionIn_of_subset hStcM ZFSet.sep_subset) hTcQP'Lam
    exact hasInjectionIn_trans (tc_mem hValMG) (hSub hStcM) hlamMG h1 ⟨f, hSub hfM, hfI⟩
  have hValH : val G' QP' ∈ heredCardLtIn MG (cardSuccIn MG lam) :=
    (mem_heredCardLtIn hθMG hθRegMG.1).mpr ⟨hValMG, lam, hlamθMG, hTcValInj⟩
  -- 2. `𝒫^{M[G']}(val G' QP') ∈ H(λ^+)^{M[G']}` via `niceNamePool`.
  let Pool := TransitiveModel.powersetIn M.carrier (ZFSet.prod (dom QP') poset.P)
  have hPoolM : Pool ∈ M.carrier :=
    TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem (dom_mem hQP'M) poset.P_mem)
  have hPoolNames : ∀ τ ∈ Pool, IsName poset.P τ := fun τ hτ => by
    have hτSub := ((TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem (dom_mem hQP'M)
      poset.P_mem)).mp hτ).2
    rw [isName_iff]; intro pr hpr
    obtain ⟨σ, hσDom, p, hpP, rfl⟩ := ZFSet.mem_prod.mp (hτSub hpr)
    obtain ⟨q, hσq⟩ := mem_dom.mp hσDom
    obtain ⟨σ', q', hEq, _, hσN⟩ := (isName_iff.mp hQP'N) _ hσq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact ⟨σ, p, rfl, hpP, hσN⟩
  have hPowSubVal : ∀ D ∈ TransitiveModel.powersetIn MG (val G' QP'),
      ∃ τ ∈ Pool, val G' τ = D := fun D hD => by
    obtain ⟨hDMG, hDSub⟩ := (TransitiveModel.mem_powersetIn hValMG).mp hD
    obtain ⟨σD, hσDM, hσDN, rfl⟩ := hDMG
    let τ := ZFSet.sep (fun pr => ∃ σ ∈ dom QP', ∃ p ∈ poset.P,
        pr = ZFSet.pair σ p ∧ ForcesMem poset p σ σD) (ZFSet.prod (dom QP') poset.P)
    have hτM : τ ∈ M.carrier := by
      have hFM : Definable2 M.carrier (fun p σ => ForcesMem poset p σ σD) := by
        let params : ℕ → ZFSet.{u} := fun | 0 => poset.P | 1 => poset.le | _ => σD
        refine ⟨ZFFormula.forcesMemF 1 3 0 2 5, params, fun i => by
            rcases i with _ | _ | i <;> [exact poset.P_mem; exact poset.le_mem; exact hσDM],
          fun ρ hρ => ?_⟩
        exact (realize_forcesMemF (ρ := interleave ρ params) (iP := 1) (iLe := 3) (ip := 0)
          (iσ := 2) (iτ := 5) poset
          (by change interleave ρ params (2 * 0 + 1) = _; rw [interleave_odd]; rfl)
          (by change interleave ρ params (2 * 1 + 1) = _; rw [interleave_odd]; rfl)
          (by change interleave ρ params (2 * 1) ∈ _; rw [interleave_even]; exact hρ 1)
          (by change interleave ρ params (2 * 2 + 1) ∈ _; rw [interleave_odd]; exact hσDM)).symm
      have hP : Definable1 M.carrier (fun pr => ∃ σ ∈ dom QP', ∃ p ∈ poset.P,
          pr = ZFSet.pair σ p ∧ ForcesMem poset p σ σD) :=
        (DefinablePred.bex_const (TransitiveModel.trans (M := M.carrier)) (dom_mem hQP'M)
          (DefinablePred.bex_const (TransitiveModel.trans (M := M.carrier)) poset.P_mem
            ((Delta0Pred.isPair (TransitiveModel.trans (M := M.carrier))
              (TransitiveModel.nonempty (M := M.carrier)) 1 0 2).toDefinable.and
              (hFM.reindex (fun | 0 => 0 | 1 => 1 | n => n))))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hP
        (TransitiveModel.prod_mem (dom_mem hQP'M) poset.P_mem)
    have hτPool : τ ∈ Pool := (TransitiveModel.mem_powersetIn
      (TransitiveModel.prod_mem (dom_mem hQP'M) poset.P_mem)).mpr ⟨hτM, ZFSet.sep_subset⟩
    refine ⟨τ, hτPool, ?_⟩
    ext x; rw [mem_val]
    constructor
    · rintro ⟨σ, p, hσp, hpG', rfl⟩
      obtain ⟨_, σ', hσ'D, p', _, hEq, hFM⟩ := ZFSet.mem_sep.mp hσp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hσM := TransitiveModel.trans (dom_mem hQP'M) hσ'D
      obtain ⟨q, hσq⟩ := mem_dom.mp hσ'D
      obtain ⟨σ'', q'', hE, _, hσN⟩ := (isName_iff.mp hQP'N) _ hσq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
      exact (truth_mem hG' hσM hσDM hσN hσDN).mpr ⟨p, hpG', hFM⟩
    · intro hxD
      obtain ⟨σ, q, hσq, _, rfl⟩ := mem_val.mp (hDSub hxD)
      have hσD : σ ∈ dom QP' := mem_dom.mpr ⟨q, hσq⟩
      have hσM := TransitiveModel.trans (dom_mem hQP'M) hσD
      obtain ⟨σ', q', hE, _, hσN⟩ := (isName_iff.mp hQP'N) _ hσq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
      obtain ⟨p, hpG', hFM⟩ := (truth_mem hG' hσM hσDM hσN hσDN).mp hxD
      exact ⟨σ, p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hσD, hG'.subset hpG'⟩,
        σ, hσD, p, hG'.subset hpG', rfl, hFM⟩, hpG', rfl⟩
  have hPowInjLam : HasInjectionIn MG (TransitiveModel.powersetIn MG (val G' QP')) lam := by
    have h1 := hasInjectionIn_of_subset_val_image M poset hG' hPoolM hPoolNames
      (TransitiveModel.powersetIn_mem hValMG) hPowSubVal
    obtain ⟨f, hfM, hfI⟩ := hPowDom
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem hValMG) (hSub hPoolM) hlamMG h1
      ⟨f, hSub hfM, hfI⟩
  have hPowH : TransitiveModel.powersetIn MG (val G' QP') ∈ heredCardLtIn MG (cardSuccIn MG lam) :=
    mem_heredCardLtIn_of_subset hθMG hθRegMG hWθMG (TransitiveModel.powersetIn_mem hValMG)
      (fun D hD => let ⟨hDMG, hDSub⟩ := (TransitiveModel.mem_powersetIn hValMG).mp hD
        subset_mem_heredCardLtIn_of_mem hθMG hθRegMG.1 hDMG hValH hDSub)
      ⟨lam, hlamθMG, hPowInjLam⟩
  exact ⟨hValH, hPowH⟩

/-- If `(QP', Qle', Qone')` is forced by `∅` over `(poset, M)` to be a proper forcing poset,
`poset` has `κ`-cc, and `λ ≥ κ` is a cardinal in `M` large enough to capture `poset`, `QP', Qle',
Qone'`, and `𝒫^M(dom QP' × poset.P)`, then `(QP', Qle', Qone')` is also forced by `∅` over
`(poset, N_U)` to be a proper forcing poset. -/
theorem isProperIn_ultrapower_transfer (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {κ lam U QP' Qle' Qone' : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hOne : poset.one = ∅)
    (hKcc : HasKappaCC M.carrier poset κ)
    (hlamM : lam ∈ M.carrier) (hlamCard : IsCardinalIn M.carrier lam) (hκLam : κ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U)
    (hPH : poset.P ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hLeH : poset.le ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hQP'H : QP' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hQle'H : Qle' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hQone'H : Qone' ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hPowDom : HasInjectionIn M.carrier
      (TransitiveModel.powersetIn M.carrier (ZFSet.prod (dom QP') poset.P)) lam)
    (hGood : IsGoodStageTriple M.carrier poset.P poset.le QP' Qle' Qone') :
    IsGoodStageTriple (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier
      poset.P poset.le QP' Qle' Qone' := by
  have : TransitiveModel M.carrier := M.model
  let N_U := ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU
  have : TransitiveModel N_U.carrier := N_U.model
  have hθM := cardSuccIn_mem (M := M.carrier) hlamM
  have hθCardM := isCardinalIn_cardSuccIn (M := M.carrier) hlamM
  have hPN : poset.P ∈ N_U.carrier :=
    heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hPH
  have hLeN : poset.le ∈ N_U.carrier :=
    heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hLeH
  have hQP'N_mem : QP' ∈ N_U.carrier :=
    heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hQP'H
  have hQle'N_mem : Qle' ∈ N_U.carrier :=
    heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hQle'H
  have hQone'N_mem : Qone' ∈ N_U.carrier :=
    heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hQone'H
  obtain ⟨hPM, hLeM, hRawP, hQP'N, hQle'N, hQone'N, hForcM⟩ := hGood
  refine ⟨hPN, hLeN, hRawP, hQP'N, hQle'N, hQone'N, ?_⟩
  let posetN := mkForcingPosetOfRaw hPN hLeN (TransitiveModel.empty_mem N_U.carrier) hRawP
  let ρ : ℕ → ZFSet.{u} := envCons QP' (envCons Qle' (envCons Qone' (fun _ => ∅)))
  have hρN_mem : ∀ i, ρ i ∈ N_U.carrier := fun
    | 0 => hQP'N_mem | 1 => hQle'N_mem | 2 => hQone'N_mem
    | _ + 3 => TransitiveModel.empty_mem N_U.carrier
  have hρM : ∀ i, ρ i ∈ M.carrier := fun i =>
    ultrapowerCarrier_subset hSC.1 hSC.2.1 hlamM hU (hρN_mem i)
  have hρName : ∀ i, IsName poset.P (ρ i) := fun
    | 0 => hQP'N | 1 => hQle'N | 2 => hQone'N | _ + 3 => isName_empty poset.P
  refine (forces_iff_forall_generic N_U posetN (ZFFormula.isProperPosetF 0 1 2)
    hRawP.1 hρN_mem hρName).mpr ?_
  intro G' hG'_N h0G'
  have hPosetN_eq : posetN = ⟨poset.P, poset.le, poset.one, hPN, hLeN,
      TransitiveModel.trans hPN poset.one_mem_P, poset.one_mem_P, poset.le_subset,
      poset.le_refl, poset.le_trans, poset.le_one⟩ := ForcingPoset.ext_fields rfl rfl hOne.symm
  have hG'_N' : IsGeneric
      (⟨poset.P, poset.le, poset.one, hPN, hLeN, TransitiveModel.trans hPN poset.one_mem_P,
        poset.one_mem_P, poset.le_subset, poset.le_refl, poset.le_trans, poset.le_one⟩ :
        ForcingPoset N_U.carrier) G' := hPosetN_eq ▸ hG'_N
  have hG'_M : IsGeneric poset G' :=
    isGeneric_of_ultrapower_generic M poset hSC hlamM hlamCard.1 hU hPH hLeH hG'_N'
  let MG := (M.extend poset hG'_M).carrier
  let NG := (N_U.extend posetN hG'_N).carrier
  have : TransitiveModel MG := (M.extend poset hG'_M).model
  have : TransitiveModel NG := (N_U.extend posetN hG'_N).model
  have hNGSubMG : NG ⊆ MG := fun z hz => by
    obtain ⟨τ, hτN, hτName, hEq⟩ := hz
    exact ⟨τ, ultrapowerCarrier_subset hSC.1 hSC.2.1 hlamM hU hτN, hτName, hEq⟩
  -- Pull properness in `MG` from `hForcM`:
  have hPosetM_eq : mkForcingPosetOfRaw hPM hLeM (TransitiveModel.empty_mem M.carrier) hRawP =
      poset := ForcingPoset.ext_fields rfl rfl hOne.symm
  have hRealMG : Realize MG (ZFFormula.isProperPosetF 0 1 2) (val G' ∘ ρ) :=
    (truth_lemma hG'_M (ZFFormula.isProperPosetF 0 1 2) hρM hρName).mpr
      ⟨∅, h0G', hPosetM_eq ▸ hForcM⟩
  have hQPMG : val G' QP' ∈ MG := ⟨QP', hρM 0, hQP'N, rfl⟩
  have hQleMG : val G' Qle' ∈ MG := ⟨Qle', hρM 1, hQle'N, rfl⟩
  have hQoneMG : val G' Qone' ∈ MG := ⟨Qone', hρM 2, hQone'N, rfl⟩
  have hQPNG : val G' QP' ∈ NG := ⟨QP', hQP'N_mem, hQP'N, rfl⟩
  have hQleNG : val G' Qle' ∈ NG := ⟨Qle', hQle'N_mem, hQle'N, rfl⟩
  have hQoneNG : val G' Qone' ∈ NG := ⟨Qone', hQone'N_mem, hQone'N, rfl⟩
  rw [realize_isProperPosetF hQPMG hQleMG hQoneMG] at hRealMG
  obtain ⟨hRawQ, hPropMG⟩ := hRealMG
  change Realize NG (ZFFormula.isProperPosetF 0 1 2) (val G' ∘ ρ)
  rw [realize_isProperPosetF hQPNG hQleNG hQoneNG]
  refine ⟨hRawQ, ?_⟩
  let Q_MG := mkForcingPosetOfRaw hQPMG hQleMG hQoneMG hRawQ
  let Q_NG := mkForcingPosetOfRaw hQPNG hQleNG hQoneNG hRawQ
  -- Get club-proper witness `g ∈ MG` and show `g ∈ NG` and `IsClubProperWitness NG Q_NG g`.
  obtain ⟨g, hgMG, hgWitMG⟩ := (isProperIn_iff_exists_clubProperWitness Q_MG).mp hPropMG
  have hWlam : ZFSet.omega.{u} ⊆ lam := fun z hz =>
    hκLam (hSC.2.2.1.1.1.isTransitive.mem_trans hz hSC.2.1)
  have hlamMG : lam ∈ MG := subset_genericExtension poset hG'_M.one_mem hlamM
  have hlamCardMG := hasKappaCC_preserves_cardinals_ge M poset hSC.1 hSC.2.2.1 hSC.2.1 hKcc hG'_M
    hlamM hlamCard hκLam
  have hθMG := cardSuccIn_mem (M := MG) hlamMG
  obtain ⟨hθRegMG, hWθMG⟩ := isRegularCardinalIn_cardSuccIn hlamMG hlamCardMG hWlam
  have hHSubNG : ∀ z ∈ heredCardLtIn MG (cardSuccIn MG lam), z ∈ NG := fun z hz =>
    heredCardLtIn_extension_subset_ultrapower M poset hSC hKcc hlamM hlamCard hκLam hU hPH hLeH
      hG'_N' z hz
  obtain ⟨hValH, hPowH⟩ := val_and_powerset_mem_heredCardLtIn M poset hSC hKcc hlamM hlamCard hκLam
    hQP'N hQP'H hPowDom hG'_M
  have hgH : g ∈ heredCardLtIn MG (cardSuccIn MG lam) :=
    clubProperWitness_mem_heredCardLtIn Q_MG hθMG hθRegMG hWθMG hValH hPowH hgMG hgWitMG
  have hgNG : g ∈ NG := hHSubNG g hgH
  have hPowEq : TransitiveModel.powersetIn NG (val G' QP') =
      TransitiveModel.powersetIn MG (val G' QP') := by
    ext D
    rw [TransitiveModel.mem_powersetIn hQPNG, TransitiveModel.mem_powersetIn hQPMG]
    exact ⟨fun ⟨hDNG, hDSub⟩ => ⟨hNGSubMG hDNG, hDSub⟩,
      fun ⟨hDMG, hDSub⟩ => ⟨hHSubNG D (subset_mem_heredCardLtIn_of_mem hθMG hθRegMG.1 hDMG
        hValH hDSub), hDSub⟩⟩
  refine (isProperIn_iff_exists_clubProperWitness Q_NG).mpr ⟨g, hgNG, ?_⟩
  obtain ⟨hgFn, hgDom, hgVals, hgClose⟩ := hgWitMG
  have hHTransMG := heredCardLtIn_isTransitive hθMG hθRegMG.1
  have hμH := union_mem_heredCardLtIn hθMG hθRegMG hWθMG hValH hPowH
  have hFSμH := finSeqs_mem_heredCardLtIn hθMG hθRegMG hWθMG hμH
  have hWH : ZFSet.omega.{u} ∈ heredCardLtIn MG (cardSuccIn MG lam) :=
    omega_mem_heredCardLtIn hθMG hθRegMG.1 hWθMG
  refine ⟨hgFn, by simpa [Q_NG, Q_MG, mkForcingPosetOfRaw, hPowEq] using hgDom, fun s hs => ?_,
    fun X hXNG hXSub hXCnt hXCl p hpP hpX => ?_⟩
  · have hs' : s ∈ finSeqs (Q_MG.P ∪ TransitiveModel.powersetIn MG Q_MG.P) := by
      simpa [Q_NG, Q_MG, mkForcingPosetOfRaw, hPowEq] using hs
    obtain ⟨hSubμ, e, heMG, heInj⟩ := hgVals s hs'
    have hAppH : apply g s ∈ heredCardLtIn MG (cardSuccIn MG lam) := by
      have hPrH : ZFSet.pair s (apply g s) ∈ heredCardLtIn MG (cardSuccIn MG lam) :=
        hHTransMG g hgH (pair_apply_mem hgFn (hgDom.symm ▸ hs'))
      have hUPH : {s, apply g s} ∈ heredCardLtIn MG (cardSuccIn MG lam) :=
        hHTransMG _ hPrH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
      exact hHTransMG _ hUPH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
    have heH : e ∈ heredCardLtIn MG (cardSuccIn MG lam) :=
      subset_mem_heredCardLtIn_of_mem hθMG hθRegMG.1 heMG
        (prod_mem_heredCardLtIn hθMG hθRegMG hWθMG hAppH hWH) heInj.1.1
    exact ⟨by simpa [Q_NG, Q_MG, mkForcingPosetOfRaw, hPowEq] using hSubμ, e, hHSubNG e heH, heInj⟩
  · have hXSub' : X ⊆ Q_MG.P ∪ TransitiveModel.powersetIn MG Q_MG.P := by
      simpa [Q_NG, Q_MG, mkForcingPosetOfRaw, hPowEq] using hXSub
    have hXCnt' : IsCountableIn MG X := let ⟨e, heNG, heInj⟩ := hXCnt; ⟨e, hNGSubMG heNG, heInj⟩
    exact hgClose X (hNGSubMG hXNG) hXSub' hXCnt' hXCl p hpP hpX

end

end TopologyByExample.Forcing
