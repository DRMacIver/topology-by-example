/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.SmallSubsets
public import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.Examples.MartinAxiomConsequences
public import TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.Iteration.SequenceIterands
public import TopologyByExample.Forcing.Iteration.SequenceNames
public import TopologyByExample.Forcing.Iteration.SmallFamilies
public import TopologyByExample.Forcing.Laver.DominatingReal
public import TopologyByExample.Forcing.Laver.Iteration
public import TopologyByExample.Forcing.Laver.StageReals
public import TopologyByExample.Forcing.Proper.AlephTwoChain
public import TopologyByExample.Forcing.Proper.Laver

/-!
# The Laver model

Assume CH in `M`. Every set of at most `ℵ₁` functions from `ω` to `ω` in the extension by the
iteration of Laver forcing belongs to the extension by an earlier stage. There is a countable
transitive model in which the continuum, the bounding number and `2^ℵ₁` are `ℵ₂` and `2^𝔠` is less
than `ℵ_ω`.

This file was written by Gemini (Google's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing

universe u

section

/-- Any `≤ ℵ₁`-sized set `AllConds ⊆ (laverIterPoset M).P` in `M` is contained in `csIterP M
(laverIterSpec M) α` for some `α ∈ ω₂^M`. -/
private theorem laverIter_exists_stage_containing_aleph1_conds (M : CTM.{u})
    {AllConds : ZFSet.{u}} (hAllCondsM : AllConds ∈ M.carrier)
    (hAllSubP2 : AllConds ⊆ (laverIterPoset M).P)
    (hAllCondsInj1 : haveI : TransitiveModel M.carrier := M.model
      HasInjectionIn M.carrier AllConds (aleph1In M.carrier)) :
    ∃ (α : ZFSet.{u}), α ∈ aleph2In M.carrier ∧ AllConds ⊆ csIterP M (laverIterSpec M) α := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  let DomMap := ZFSet.sep (fun pr => ∃ p ∈ AllConds, ∃ d ∈ TransitiveModel.powersetIn M.carrier
      (aleph2In M.carrier), pr = ZFSet.pair p d ∧ (∀ γ ∈ d, γ ∈ dom p) ∧ ∀ γ ∈ dom p, γ ∈ d)
    (ZFSet.prod AllConds (TransitiveModel.powersetIn M.carrier (aleph2In M.carrier)))
  have hDomMapM : DomMap ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    (((PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.mem_dom 0 2)).and
          (PureDelta0.ball_dom 1 (PureDelta0.mem 0 1)))))).toDefinable1
      [AllConds, TransitiveModel.powersetIn M.carrier (aleph2In M.carrier)] fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl
        · exact hAllCondsM
        · exact TransitiveModel.powersetIn_mem h2M).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
    (TransitiveModel.prod_mem hAllCondsM (TransitiveModel.powersetIn_mem h2M))
  have hDomMapFunc : ZFSet.IsFunc AllConds
      (TransitiveModel.powersetIn M.carrier (aleph2In M.carrier)) DomMap := by
    refine ⟨ZFSet.sep_subset, fun p hp => ?_⟩
    have hpS := (mem_csIterP (laverIterSpec M) (ZFSet.mem_insert _ _)).mp (hAllSubP2 hp)
    have hdP : dom p ∈ TransitiveModel.powersetIn M.carrier (aleph2In M.carrier) :=
      (TransitiveModel.mem_powersetIn h2M).mpr ⟨dom_mem hpS.1, hpS.2.2.1⟩
    refine ⟨dom p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hdP⟩, p, hp, dom p, hdP, rfl,
      fun _ h => h, fun _ h => h⟩, fun d' hd' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, h1, h2⟩ := ZFSet.mem_sep.mp hd'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact ZFSet.ext fun γ => ⟨h1 γ, h2 γ⟩
  let S := ZFSet.sUnion (ran DomMap)
  have hSM : S ∈ M.carrier := TransitiveModel.sUnion_mem (ran_mem hDomMapM)
  have hSInj1 : HasInjectionIn M.carrier S (aleph1In M.carrier) := by
    refine hasInjectionIn_sUnion_of_indexed_card h1M isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1) hAllCondsM hAllCondsInj1 hDomMapM
      (isFunction_of_isFunc hDomMapFunc) (dom_eq_of_isFunc hDomMapFunc) fun p hp => ?_
    have hpS := (mem_csIterP (laverIterSpec M) (ZFSet.mem_insert _ _)).mp (hAllSubP2 hp)
    have hApp : apply DomMap p = dom p := apply_eq_of_mem (isFunction_of_isFunc hDomMapFunc)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp,
        (TransitiveModel.mem_powersetIn h2M).mpr ⟨dom_mem hpS.1, hpS.2.2.1⟩⟩, p, hp, dom p,
        (TransitiveModel.mem_powersetIn h2M).mpr ⟨dom_mem hpS.1, hpS.2.2.1⟩, rfl,
        fun _ h => h, fun _ h => h⟩)
    rw [hApp]
    exact hasInjectionIn_trans (dom_mem hpS.1) hW h1M hpS.2.2.2.1
      (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1))
  have hSSub2 : S ⊆ aleph2In M.carrier := fun γ hγ => by
    obtain ⟨d, hdR, hγd⟩ := ZFSet.mem_sUnion.mp hγ
    obtain ⟨p, hpd⟩ := mem_ran.mp hdR
    exact ((TransitiveModel.mem_powersetIn h2M).mp
      (ZFSet.pair_mem_prod.mp (hDomMapFunc.1 hpd)).2).2 hγd
  have hW2 : ZFSet.omega.{u} ∈ aleph2In M.carrier :=
    isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
      (mem_cardSuccIn_of_isOrdinal hW isOrdinal_omega)
  have h2Reg : IsRegularCardinalIn M.carrier (aleph2In M.carrier) :=
    (isRegularCardinalIn_cardSuccIn h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)).1
  obtain ⟨α, hα2, hαBnd⟩ := exists_bound_lt_of_regular h2M h2Reg hW2 hSM hSSub2
    ⟨aleph1In M.carrier, aleph1In_mem_aleph2In, hSInj1⟩
  refine ⟨α, hα2, fun p hp => ?_⟩
  have hp2 := hAllSubP2 hp
  have hpS := (mem_csIterP (laverIterSpec M) (ZFSet.mem_insert _ _)).mp hp2
  have hDomSubα : dom p ⊆ α := fun γ hγ => hαBnd γ (ZFSet.mem_sUnion.mpr ⟨dom p,
    mem_ran.mpr ⟨p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp,
      (TransitiveModel.mem_powersetIn h2M).mpr ⟨dom_mem hpS.1, hpS.2.2.1⟩⟩, p, hp, dom p,
      (TransitiveModel.mem_powersetIn h2M).mpr ⟨dom_mem hpS.1, hpS.2.2.1⟩, rfl,
      fun _ h => h, fun _ h => h⟩⟩, hγ⟩)
  have hRestrEq : restrict p α = p := by
    ext z; rw [mem_restrict]
    exact ⟨fun h => h.1, fun hz => let ⟨γ, v, hE⟩ := hpS.2.1.1 z hz
      ⟨hz, γ, hDomSubα (mem_dom.mpr ⟨v, hE ▸ hz⟩), v, hE⟩⟩
  exact hRestrEq ▸ csIterP_restrict_mem (laverIterSpec M) (isOrdinal_aleph2In.mem hα2)
    (hTrans h2M hα2) h2M hp2

/-- Assume CH in `M`. If `F ∈ M[G]` is a set of at most `ℵ₁` functions from `ω` to `ω`, then
`F ∈ M[G_α]` for some stage `α ∈ ω₂^M`. -/
theorem laverIter_catch_aleph1_set (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G)
    {F : ZFSet.{u}}
    (hFMG : F ∈ (M.extend (laverIterPoset M) hG).carrier)
    (hFSub : haveI : TransitiveModel (M.extend (laverIterPoset M) hG).carrier :=
        (M.extend (laverIterPoset M) hG).model
      F ⊆ omegaFunsIn (M.extend (laverIterPoset M) hG).carrier)
    (hFInj1 : haveI : TransitiveModel (M.extend (laverIterPoset M) hG).carrier :=
        (M.extend (laverIterPoset M) hG).model
      HasInjectionIn (M.extend (laverIterPoset M) hG).carrier F
        (aleph1In (M.extend (laverIterPoset M) hG).carrier)) :
    ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
      let hαIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
      let hGα := laverStageGeneric_isGeneric M hαIn hG
      F ∈ (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).carrier := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  let P2 := laverIterPoset M
  let MG := (M.extend P2 hG).carrier
  have : TransitiveModel MG := (M.extend P2 hG).model
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hWW : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M.carrier :=
    TransitiveModel.prod_mem hW hW
  have hDomM : ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ∈
      M.carrier := TransitiveModel.prod_mem h1M hWW
  rcases ZFSet.eq_empty_or_nonempty F with rfl | ⟨f₀, hf₀⟩
  · refine ⟨∅, isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
      (isOrdinal_aleph1In.isTransitive _ (mem_cardSuccIn_of_isOrdinal hW isOrdinal_omega)
        ZFSet.omega_zero), ?_⟩
    dsimp only
    exact subset_genericExtension _ (laverStageGeneric_isGeneric M _ hG).one_mem
      (TransitiveModel.empty_mem M.carrier)
  have h1Eq : aleph1In MG = aleph1In M.carrier :=
    proper_and_aleph2CC_preserves_alephNat M P2 (laverIterPoset_isProper M)
      (laverIterPoset_hasAleph2CC M hCH) hG 1
  have h1MG : aleph1In M.carrier ∈ MG := h1Eq ▸ aleph1In_mem
  obtain ⟨e, heMG, heFunc, heSurj⟩ :=
    hasSurjectionIn_of_hasInjectionIn hFMG h1MG hf₀ (h1Eq ▸ hFInj1)
  let Erel := ZFSet.sep (fun z => ∃ ξ ∈ aleph1In M.carrier,
    ∃ nk ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, z = ZFSet.pair ξ nk ∧
      ∃ f ∈ F, ZFSet.pair ξ f ∈ e ∧ nk ∈ f)
    (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))
  have hErelMG : Erel ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ nk ∈ ρ 2, ρ 0 = ZFSet.pair ξ nk ∧ ∃ f ∈ ρ 3, ZFSet.pair ξ f ∈ ρ 4 ∧ nk ∈ f) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.mem 1 0)))))
    exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 (M := MG)
      [aleph1In M.carrier, ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, F, e] fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact h1MG
        · exact subset_genericExtension P2 hG.one_mem hWW
        · exact hFMG
        · exact heMG).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (subset_genericExtension P2 hG.one_mem hDomM)
  obtain ⟨σ, hσM, hσName, hσVal⟩ := hErelMG
  obtain ⟨Fmap, hFmapFuns, _, hFmapVal⟩ := ccc_nice_antichain_map M P2 hDomM hσM hσName
  obtain ⟨hFmapM, hFmapFunc⟩ :=
    (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem P2)).mp hFmapFuns
  let AllConds := ZFSet.sUnion (ran Fmap)
  have hAllCondsM : AllConds ∈ M.carrier := TransitiveModel.sUnion_mem (ran_mem hFmapM)
  have hcc := laverIterPoset_hasAleph2CC M hCH
  have hDomInj1 : HasInjectionIn M.carrier
      (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))
      (aleph1In M.carrier) :=
    hasInjectionIn_trans hDomM (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map h1M hWW h1M h1M (hasInjectionIn_refl h1M)
        (hasInjectionIn_trans hWW hW h1M hasInjectionIn_omega_prod_omega
          (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1))))
      (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  have hAllCondsInj1 : HasInjectionIn M.carrier AllConds (aleph1In M.carrier) :=
    hasInjectionIn_sUnion_of_indexed_card h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
      hDomM hDomInj1 hFmapM (isFunction_of_isFunc hFmapFunc)
      (dom_eq_of_isFunc hFmapFunc) fun z hz =>
        let ⟨hAM, hAAnti⟩ := (mem_antichainsIn P2).mp (apply_mem_codomain hFmapFunc hz)
        hcc _ hAM hAAnti
  have hAllSubP2 : AllConds ⊆ P2.P := fun p hp => by
    obtain ⟨A, hAR, hpA⟩ := ZFSet.mem_sUnion.mp hp
    obtain ⟨z, hzA⟩ := mem_ran.mp hAR
    exact ((mem_antichainsIn P2).mp (ZFSet.pair_mem_prod.mp (hFmapFunc.1 hzA)).2).2.1 hpA
  obtain ⟨α, hα2, hAllSubPα⟩ := laverIter_exists_stage_containing_aleph1_conds M hAllCondsM
    hAllSubP2 hAllCondsInj1
  have hαIn : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := csIterPoset M (laverIterSpec M) hαIn
  let Gα := laverStageGeneric M hαIn G
  have hGα : IsGeneric Pα Gα := laverStageGeneric_isGeneric M hαIn hG
  have : TransitiveModel (M.extend Pα hGα).carrier := (M.extend Pα hGα).model
  let N := (M.extend Pα hGα).carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension Pα hGα.one_mem
  have hEN : Erel ∈ N := by
    apply mem_of_nice_support (hsub hDomM) (hsub hFmapM) hFmapFunc
      (genericSet_mem_genericExtension Pα hGα.toIsFilter) (G := G) (X := Erel)
      ZFSet.sep_subset
    · intro z hz
      rw [← hσVal]
      exact hFmapVal z hz G hG
    intro p hp
    rw [mem_genericSet hGα.subset]
    exact ⟨fun hg ↦ ⟨hAllSubPα hp, hg⟩, fun h ↦ h.2⟩
  have hEq (ξ : ZFSet.{u}) (hξ : ξ ∈ aleph1In M.carrier)
      (f : ZFSet.{u}) (hf : f ∈ F) (hpair : ZFSet.pair ξ f ∈ e) :
      ∀ x ∈ ZFSet.prod ZFSet.omega ZFSet.omega, x ∈ f ↔ ZFSet.pair ξ x ∈ Erel := by
    intro x hx
    refine ⟨fun h ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hx⟩, ξ, hξ, x, hx,
      rfl, f, hf, hpair, h⟩, fun h ↦ ?_⟩
    obtain ⟨_, _, _, _, _, he, g, _, hg, hxg⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (isFunction_of_isFunc heFunc).2 ξ g f hg hpair ▸ hxg
  refine ⟨α, hα2, family_mem_of_sections (hsub h1M) (hsub hWW) hEN fun f ↦ ?_⟩
  constructor
  · intro hf
    obtain ⟨ξ, hξ, hpair⟩ := heSurj f hf
    exact ⟨(mem_omegaFunsIn.mp (hFSub hf)).2.1, ξ, hξ, hEq ξ hξ f hf hpair⟩
  rintro ⟨hf, ξ, hξ, hfx⟩
  obtain ⟨g, hg, -⟩ := heFunc.2 ξ hξ
  have hgF := (ZFSet.pair_mem_prod.mp (heFunc.1 hg)).2
  have hgf : g = f := by
    ext x
    constructor
    · intro hx
      have hx' := (mem_omegaFunsIn.mp (hFSub hgF)).2.1 hx
      exact (hfx x hx').mpr ((hEq ξ hξ g hgF hg x hx').mp hx)
    intro hx
    exact (hEq ξ hξ g hgF hg x (hf hx)).mpr ((hfx x (hf hx)).mp hx)
  exact hgf ▸ hgF

/-- Assume CH in `M`. If `F ∈ M[G]` is a set of at most `ℵ₁` functions from `ω` to `ω`, then
`F ⊆ omegaFunsIn M[G_α]` for some stage `α ∈ ω₂^M`. -/
theorem laverIter_catch_aleph1_family (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G)
    {F : ZFSet.{u}}
    (hFMG : F ∈ (M.extend (laverIterPoset M) hG).carrier)
    (hFSub : haveI : TransitiveModel (M.extend (laverIterPoset M) hG).carrier :=
        (M.extend (laverIterPoset M) hG).model
      F ⊆ omegaFunsIn (M.extend (laverIterPoset M) hG).carrier)
    (hFInj1 : haveI : TransitiveModel (M.extend (laverIterPoset M) hG).carrier :=
        (M.extend (laverIterPoset M) hG).model
      HasInjectionIn (M.extend (laverIterPoset M) hG).carrier F
        (aleph1In (M.extend (laverIterPoset M) hG).carrier)) :
    ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
      let hαIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
      let hGα := laverStageGeneric_isGeneric M hαIn hG
      haveI : TransitiveModel (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).carrier :=
        (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).model
      F ⊆ omegaFunsIn (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).carrier := by
  obtain ⟨α, hα, hF⟩ := laverIter_catch_aleph1_set M hCH hG hFMG hFSub hFInj1
  let hαIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  let hGα := laverStageGeneric_isGeneric M hαIn hG
  have := (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).model
  exact ⟨α, hα, fun _ hf ↦ mem_omegaFunsIn.mpr
    ⟨TransitiveModel.trans hF hf, (mem_omegaFunsIn.mp (hFSub hf)).2⟩⟩

/-- A countable transitive model of ZFC in which the continuum, the bounding number and `2^ℵ₁` are
`ℵ₂` and `2^𝔠` is below `ℵ_ω`. -/
theorem exists_ctm_model11_laver :
    ∃ N : CTM.{u},
      ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧
      ¬ CHIn N.carrier ∧
      ¬ BoundingNumberEqAleph1In N.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn N.carrier := by
  obtain ⟨M, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  have : TransitiveModel M.carrier := M.model
  have hCH : CHIn M.carrier := gchIn_implies_chIn hGCH
  let P2 := laverIterPoset M
  obtain ⟨G, hG, _⟩ := exists_generic M P2 P2.one_mem_P
  let N := M.extend P2 hG
  have : TransitiveModel N.carrier := N.model
  have hProp := laverIterPoset_isProper M
  have hcc := laverIterPoset_hasAleph2CC M hCH
  obtain ⟨hPow1, hPowW, hPow2⟩ := laverIter_cardinal_upper_bounds M hGCH hG
  have h2ToPowW := laverIter_aleph2_injects_powerset_omega M hCH hG
  -- 1. `ContinuumEqAleph2In N.carrier`
  have hCont : ContinuumEqAleph2In N.carrier := ⟨h2ToPowW, hPowW⟩
  -- 2. `PowerAleph1EqContinuumIn N.carrier`
  have hPow1Eq : PowerAleph1EqContinuumIn N.carrier :=
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hPow1 h2ToPowW
  -- 3. `¬ CHIn N.carrier`
  have hNotCH : ¬ CHIn N.carrier := fun hCH11 =>
    not_hasInjectionIn_cardSuccIn (M := N.carrier) aleph1In_mem
      (hasInjectionIn_trans aleph2In_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
        aleph1In_mem h2ToPowW hCH11)
  -- 4. `¬ BoundingNumberEqAleph1In N.carrier`
  have hNotB : ¬ BoundingNumberEqAleph1In N.carrier := by
    rintro ⟨F, hFM, hFInj1, hFSub, hFUnb⟩
    obtain ⟨α, hα2, hFCatch⟩ := laverIter_catch_aleph1_family M hCH hG hFM hFSub hFInj1
    have hαIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα2
    have hGα := laverStageGeneric_isGeneric M hαIn hG
    let Mα := M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα
    have : TransitiveModel Mα.carrier := Mα.model
    have hHα := stageLaverFilter_isGeneric M hα2 hG
    let ℓ := stageLaverReal M hα2 hG
    -- `ℓ ∈ omegaFunsIn N.carrier` (via `val G (laverAllRealsName M)` slice at `α`)
    have hℓFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} ℓ :=
      (mem_omegaFunsIn.mp (laverReal_mem_omegaFunsIn Mα hHα)).2
    have hℓMG : ℓ ∈ N.carrier := by
      let R := val G (laverAllRealsName M)
      have hRMG : R ∈ N.carrier := ⟨laverAllRealsName M, laverAllRealsName_mem M,
        isName_laverAllRealsName M, rfl⟩
      have hαMG : α ∈ N.carrier :=
        subset_genericExtension P2 hG.one_mem (TransitiveModel.trans aleph2In_mem hα2)
      have hWW := TransitiveModel.prod_mem (M := N.carrier)
        TransitiveModel.omega_mem TransitiveModel.omega_mem
      have hEq : ℓ = ZFSet.sep (fun z => ZFSet.pair α z ∈ R)
          (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) := by
        ext z; rw [ZFSet.mem_sep, mem_val_laverAllRealsName M hG hα2]
        exact ⟨fun hz => ⟨hℓFunc.1 hz, hz⟩, fun h => h.2⟩
      rw [hEq]
      exact TransitiveModel.sep_mem_of_definable
        (((PureDelta0.pair_mem 1 0 2).toDefinable1 [α, R] fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl <;> assumption).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) hWW
    obtain ⟨f, hfF, hNotDom⟩ := hFUnb ℓ (mem_omegaFunsIn.mpr ⟨hℓMG, hℓFunc⟩)
    exact hNotDom (laverReal_dominates_ground Mα hHα (hFCatch hfF))
  -- 5. `¬ PowerContinuumGeAlephOmegaIn N.carrier`
  have hNotPow : ¬ PowerContinuumGeAlephOmegaIn N.carrier := by
    intro hGe
    have hPowContTo3 : HasInjectionIn N.carrier
        (TransitiveModel.powersetIn N.carrier
          (TransitiveModel.powersetIn N.carrier ZFSet.omega.{u})) (aleph3In N.carrier) :=
      hasInjectionIn_trans
        (TransitiveModel.powersetIn_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem))
        (TransitiveModel.powersetIn_mem aleph2In_mem) aleph3In_mem
        (hasInjectionIn_powersetIn_of_hasInjectionIn
          (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph2In_mem hPowW) hPow2
    exact (isCardinalIn_alephOmegaIn (M := N.carrier)).2 (aleph3In N.carrier)
      (alephNatIn_mem_alephOmegaIn 3)
      (hasInjectionIn_trans alephOmegaIn_mem
        (TransitiveModel.powersetIn_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem))
        aleph3In_mem hGe hPowContTo3)
  exact ⟨N, hCont, hPow1Eq, hNotCH, hNotB, hNotPow⟩

end

end TopologyByExample.Forcing
