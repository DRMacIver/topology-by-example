/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.Formula
public import TopologyByExample.Forcing.LargeCardinals.Laver.Formulas
public import TopologyByExample.Forcing.LargeCardinals.StageClosure
public import TopologyByExample.Forcing.Names.Pools
public import TopologyByExample.Forcing.Preservation.KappaCCCardinals
public import TopologyByExample.Forcing.Proper.ClubWitness
public import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
public import TopologyByExample.Forcing.ProperForcingAxiom.GoodStages
public import TopologyByExample.Forcing.ProperForcingAxiom.Graph
public import TopologyByExample.Forcing.ProperForcingAxiom.Iteration
public import TopologyByExample.Forcing.ProperForcingAxiom.Sentence
public import TopologyByExample.Forcing.ProperForcingAxiom.Size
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
# The iteration in the ultrapower

Let `κ` be supercompact in `M`, let `f` be a function from `κ` to `V_κ`, and let `j` be the
ultrapower embedding of a normal fine `κ`-complete ultrafilter on `P_κ(λ)`, where `κ ≤ λ`. Then `j`
maps the iteration guided by `f` to the iteration of the ultrapower guided by `j(f)`, and the stage
`κ` of the latter is the iteration guided by `f`.

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

private theorem pfaIter_stage_kappa_eq_of_lt (M : CTM.{u}) {κ f lam U : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfM : f ∈ M.carrier)
    (hlamM : lam ∈ M.carrier)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U)
    (hκLt : κ ∈ ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU κ)
    (hStageLt : ∀ α ∈ κ,
      csIterP (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
          (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) α =
        csIterP M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) α ∧
      csIterLe (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
          (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) α =
        csIterLe M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) α) :
    csIterP (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
      (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
        (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) κ =
      csIterP M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) κ ∧
    csIterLe (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
      (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
        (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
        (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) κ =
      csIterLe M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) κ := by
  have : TransitiveModel M.carrier := M.model
  have hκM := hSC.1; have hWκ := hSC.2.1; have hκReg := hSC.2.2.1; have hκOrd := hκReg.1.1
  let N_U := ultrapowerCTM M hκM hWκ hlamM hU
  have : TransitiveModel N_U.carrier := N_U.model
  let j_U := ultrapowerEmb M.carrier hκM hWκ hlamM hU
  have hκ'N := ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hκM
  have hκ'Ord := ultrapowerEmb_isOrdinal hκM hWκ hlamM hU hκM hκOrd
  have hf'N := ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hfM
  let specM := pfaIterSpec M hκM hκOrd hfM
  let specN := pfaIterSpec N_U hκ'N hκ'Ord hf'N
  have hκIn' : κ ∈ insert (j_U κ) (j_U κ) := ZFSet.mem_insert_of_mem (j_U κ) hκLt
  have hκN : κ ∈ N_U.carrier := ord_mem_ultrapowerCarrier hκM hWκ hlamM hU hκM hκOrd
  have hStageκP : csIterP N_U specN κ = csIterP M specM κ := by
    ext p
    constructor
    · intro hp
      obtain ⟨hpN, hpFn, hDomSub, hDomCntN, hCoords⟩ := (mem_csIterP specN hκIn').mp hp
      have hpM : p ∈ M.carrier := ultrapowerCarrier_subset hκM hWκ hlamM hU hpN
      have hDomCntM : IsCountableIn M.carrier (dom p) :=
        let ⟨e, heN, heInj⟩ := hDomCntN
        ⟨e, ultrapowerCarrier_subset hκM hWκ hlamM hU heN, heInj⟩
      obtain ⟨α, hακ, hαBd⟩ := exists_bound_lt_of_regular hκM hκReg hWκ (dom_mem hpM) hDomSub
        ⟨ZFSet.omega.{u}, hWκ, hDomCntM⟩
      have hαIn' : α ∈ insert (j_U κ) (j_U κ) :=
        ZFSet.mem_insert_of_mem (j_U κ) (hκ'Ord.isTransitive.mem_trans hακ hκLt)
      have hpNα : p ∈ csIterP N_U specN α :=
        (mem_csIterP specN hαIn').mpr ⟨hpN, hpFn, fun β hβd => hαBd β hβd, hDomCntN,
          fun β hβα hβd => hCoords β (hκOrd.isTransitive.mem_trans hβα hακ) hβd⟩
      exact csIterP_mono specM (TransitiveModel.trans hκM hακ) hκM
        (fun z hz => hκOrd.isTransitive.mem_trans hz hακ) ((hStageLt α hακ).1 ▸ hpNα)
    · intro hp
      obtain ⟨hpM, hpFn, hDomSub, hDomCnt, hCoords⟩ :=
        (mem_csIterP specM (ZFSet.mem_insert κ κ)).mp hp
      obtain ⟨α, hακ, hαBd⟩ := exists_bound_lt_of_regular hκM hκReg hWκ (dom_mem hpM) hDomSub
        ⟨ZFSet.omega.{u}, hWκ, hDomCnt⟩
      have hpMα : p ∈ csIterP M specM α :=
        (mem_csIterP specM (ZFSet.mem_insert_of_mem κ hακ)).mpr
          ⟨hpM, hpFn, fun β hβd => hαBd β hβd, hDomCnt,
           fun β hβα hβd => hCoords β (hκOrd.isTransitive.mem_trans hβα hακ) hβd⟩
      have hpNα : p ∈ csIterP N_U specN α := (hStageLt α hακ).1.symm ▸ hpMα
      exact csIterP_mono specN (TransitiveModel.trans (M := N_U.carrier) hκN hακ) hκN
        (fun z hz => hκOrd.isTransitive.mem_trans hz hακ) hpNα
  have hOrdMax : ∀ α' ∈ κ, ∀ α ∈ κ, α' ∪ α ∈ κ := fun α' hα'κ α hακ => by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hκOrd.mem hα'κ) (hκOrd.mem hακ) with hlt | hEq | hgt
    · have hE : α' ∪ α = α := by
        ext z; rw [ZFSet.mem_union]
        exact ⟨fun h => h.elim (fun hz => (hκOrd.mem hακ).isTransitive.mem_trans hz hlt) id, Or.inr⟩
      rw [hE]; exact hακ
    · have hE : α' ∪ α = α' := by subst hEq; ext z; simp only [ZFSet.mem_union, or_self]
      rw [hE]; exact hα'κ
    · have hE : α' ∪ α = α' := by
        ext z; rw [ZFSet.mem_union]
        exact ⟨fun h => h.elim id (fun hz => (hκOrd.mem hα'κ).isTransitive.mem_trans hz hgt),
          Or.inl⟩
      rw [hE]; exact hα'κ
  have hStageκLe : csIterLe N_U specN κ = csIterLe M specM κ := by
    ext pr
    constructor
    · intro hpr
      obtain ⟨p', hp', p, hp, rfl⟩ :=
        ZFSet.mem_prod.mp ((csIterPoset N_U specN hκIn').le_subset hpr)
      obtain ⟨_, _, hDomSub, hAllβ⟩ := (csIterPoset_le_iff specN hκIn').mp hpr
      have hp'M : p' ∈ csIterP M specM κ := hStageκP ▸ hp'
      have hpM : p ∈ csIterP M specM κ := hStageκP ▸ hp
      obtain ⟨hp'MM, _, hDom'Sub, hDom'Cnt, _⟩ := (mem_csIterP specM (ZFSet.mem_insert κ κ)).mp hp'M
      obtain ⟨hpMM, _, hDomPSub, hDomPCnt, _⟩ := (mem_csIterP specM (ZFSet.mem_insert κ κ)).mp hpM
      obtain ⟨α', hα'κ, hα'Bd⟩ := exists_bound_lt_of_regular hκM hκReg hWκ (dom_mem hp'MM)
        hDom'Sub ⟨ZFSet.omega.{u}, hWκ, hDom'Cnt⟩
      obtain ⟨α, hακ, hαBd⟩ := exists_bound_lt_of_regular hκM hκReg hWκ (dom_mem hpMM)
        hDomPSub ⟨ZFSet.omega.{u}, hWκ, hDomPCnt⟩
      have hγκ := hOrdMax α' hα'κ α hακ
      have hγIn' : α' ∪ α ∈ insert (j_U κ) (j_U κ) :=
        ZFSet.mem_insert_of_mem (j_U κ) (hκ'Ord.isTransitive.mem_trans hγκ hκLt)
      have hp'Nγ : p' ∈ csIterP N_U specN (α' ∪ α) := by
        have hS := (mem_csIterP specN hκIn').mp hp'
        exact (mem_csIterP specN hγIn').mpr ⟨hS.1, hS.2.1,
          fun β hβd => ZFSet.mem_union.mpr (Or.inl (hα'Bd β hβd)), hS.2.2.2.1,
          fun β hβγ hβd => hS.2.2.2.2 β (hκOrd.isTransitive.mem_trans hβγ hγκ) hβd⟩
      have hpNγ : p ∈ csIterP N_U specN (α' ∪ α) := by
        have hS := (mem_csIterP specN hκIn').mp hp
        exact (mem_csIterP specN hγIn').mpr ⟨hS.1, hS.2.1,
          fun β hβd => ZFSet.mem_union.mpr (Or.inr (hαBd β hβd)), hS.2.2.2.1,
          fun β hβγ hβd => hS.2.2.2.2 β (hκOrd.isTransitive.mem_trans hβγ hγκ) hβd⟩
      have hLeMγ : ZFSet.pair p' p ∈ csIterLe M specM (α' ∪ α) :=
        (hStageLt (α' ∪ α) hγκ).2 ▸ (csIterPoset_le_iff specN hγIn').mpr ⟨hp'Nγ, hpNγ, hDomSub,
          fun β hβγ hβd => hAllβ β (hκOrd.isTransitive.mem_trans hβγ hγκ) hβd⟩
      have hLeMγ' := (csIterPoset_le_iff specM (ZFSet.mem_insert_of_mem κ hγκ)).mp hLeMγ
      exact (csIterPoset_le_iff specM (ZFSet.mem_insert κ κ)).mpr ⟨hp'M, hpM, hDomSub,
        fun β _ hβd => hLeMγ'.2.2.2 β (ZFSet.mem_union.mpr (Or.inr (hαBd β hβd))) hβd⟩
    · intro hpr
      obtain ⟨p', hp', p, hp, rfl⟩ :=
        ZFSet.mem_prod.mp ((csIterPoset M specM (ZFSet.mem_insert κ κ)).le_subset hpr)
      obtain ⟨_, _, hDomSub, hAllβ⟩ := (csIterPoset_le_iff specM (ZFSet.mem_insert κ κ)).mp hpr
      obtain ⟨hp'MM, _, hDom'Sub, hDom'Cnt, _⟩ := (mem_csIterP specM (ZFSet.mem_insert κ κ)).mp hp'
      obtain ⟨hpMM, _, hDomPSub, hDomPCnt, _⟩ := (mem_csIterP specM (ZFSet.mem_insert κ κ)).mp hp
      obtain ⟨α', hα'κ, hα'Bd⟩ := exists_bound_lt_of_regular hκM hκReg hWκ (dom_mem hp'MM)
        hDom'Sub ⟨ZFSet.omega.{u}, hWκ, hDom'Cnt⟩
      obtain ⟨α, hακ, hαBd⟩ := exists_bound_lt_of_regular hκM hκReg hWκ (dom_mem hpMM)
        hDomPSub ⟨ZFSet.omega.{u}, hWκ, hDomPCnt⟩
      have hγκ := hOrdMax α' hα'κ α hακ
      have hp'Mγ : p' ∈ csIterP M specM (α' ∪ α) := by
        have hS := (mem_csIterP specM (ZFSet.mem_insert κ κ)).mp hp'
        exact (mem_csIterP specM (ZFSet.mem_insert_of_mem κ hγκ)).mpr ⟨hS.1, hS.2.1,
          fun β hβd => ZFSet.mem_union.mpr (Or.inl (hα'Bd β hβd)), hS.2.2.2.1,
          fun β hβγ hβd => hS.2.2.2.2 β (hκOrd.isTransitive.mem_trans hβγ hγκ) hβd⟩
      have hpMγ : p ∈ csIterP M specM (α' ∪ α) := by
        have hS := (mem_csIterP specM (ZFSet.mem_insert κ κ)).mp hp
        exact (mem_csIterP specM (ZFSet.mem_insert_of_mem κ hγκ)).mpr ⟨hS.1, hS.2.1,
          fun β hβd => ZFSet.mem_union.mpr (Or.inr (hαBd β hβd)), hS.2.2.2.1,
          fun β hβγ hβd => hS.2.2.2.2 β (hκOrd.isTransitive.mem_trans hβγ hγκ) hβd⟩
      have hγIn' : α' ∪ α ∈ insert (j_U κ) (j_U κ) :=
        ZFSet.mem_insert_of_mem (j_U κ) (hκ'Ord.isTransitive.mem_trans hγκ hκLt)
      have hLeNγ : ZFSet.pair p' p ∈ csIterLe N_U specN (α' ∪ α) :=
        (hStageLt (α' ∪ α) hγκ).2.symm ▸
          (csIterPoset_le_iff specM (ZFSet.mem_insert_of_mem κ hγκ)).mpr
            ⟨hp'Mγ, hpMγ, hDomSub,
              fun β hβγ hβd => hAllβ β (hκOrd.isTransitive.mem_trans hβγ hγκ) hβd⟩
      have hLeNγ' := (csIterPoset_le_iff specN hγIn').mp hLeNγ
      exact (csIterPoset_le_iff specN hκIn').mpr
        ⟨show p' ∈ csIterP N_U specN κ from hStageκP.symm ▸ hp',
         show p ∈ csIterP N_U specN κ from hStageκP.symm ▸ hp, hDomSub,
         fun β _ hβd => hLeNγ'.2.2.2 β (ZFSet.mem_union.mpr (Or.inr (hαBd β hβd))) hβd⟩
  exact ⟨hStageκP, hStageκLe⟩

/-- For any normal fine `κ`-complete ultrafilter `U` on `P_κ(λ)` (`κ ⊆ λ`), the ultrapower embedding
`j_U : M ≺ N_U` maps `pfaIterPoset M κ f` to `pfaIterPoset N_U (j_U κ) (j_U f)` and fixes every
condition `p ∈ P_κ`. The stage `κ` of `pfaIterSpec N_U (j_U κ) (j_U f)` has the same conditions and
order as `pfaIterPoset M κ f`. -/
theorem pfaIter_ultrapower_eq (M : CTM.{u}) {κ f lam U : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfM : f ∈ M.carrier)
    (hfFunc : ZFSet.IsFunc κ (vStageIn M.carrier κ) f)
    (hlamM : lam ∈ M.carrier) (hlamOrd : ZFSet.IsOrdinal lam) (hκLam : κ ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U) :
    κ ∈ ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU κ ∧
    ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU
        (csIterP M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) κ) =
      csIterP (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
          (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM))
        (ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU κ) ∧
    ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU
        (csIterLe M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) κ) =
      csIterLe (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
          (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM))
        (ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU κ) ∧
    csIterP (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
          (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) κ =
      csIterP M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) κ ∧
    csIterLe (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
        (pfaIterSpec (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hSC.1)
          (ultrapowerEmb_isOrdinal hSC.1 hSC.2.1 hlamM hU hSC.1 hSC.2.2.1.1.1)
          (ultrapowerEmb_mem_carrier hSC.1 hSC.2.1 hlamM hU hfM)) κ =
      csIterLe M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) κ ∧
    (∀ p ∈ csIterP M (pfaIterSpec M hSC.1 hSC.2.2.1.1.1 hfM) κ,
      ultrapowerEmb M.carrier hSC.1 hSC.2.1 hlamM hU p = p) := by
  have : TransitiveModel M.carrier := M.model
  have hκM : κ ∈ M.carrier := hSC.1
  have hWκ : ZFSet.omega.{u} ∈ κ := hSC.2.1
  have hκReg : IsRegularCardinalIn M.carrier κ := hSC.2.2.1
  have hκCard : IsCardinalIn M.carrier κ := hκReg.1
  have hκOrd : ZFSet.IsOrdinal κ := hκCard.1
  let N_U := ultrapowerCTM M hκM hWκ hlamM hU
  have : TransitiveModel N_U.carrier := N_U.model
  let j_U := ultrapowerEmb M.carrier hκM hWκ hlamM hU
  have hκ'N : j_U κ ∈ N_U.carrier := ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hκM
  have hκ'Ord : ZFSet.IsOrdinal (j_U κ) := ultrapowerEmb_isOrdinal hκM hWκ hlamM hU hκM hκOrd
  have hf'N : j_U f ∈ N_U.carrier := ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hfM
  have hSmallV : ∀ α ∈ κ, ∃ γ ∈ κ, HasInjectionIn M.carrier (vStageIn M.carrier α) γ :=
    fun α hα => exists_lt_hasInjectionIn_vStageIn_of_isSupercompactIn hSC hα
  have hjFix : ∀ x ∈ vStageIn M.carrier κ, j_U x = x := fun x hx =>
    j_U_eq_self_of_mem_vStageIn hκM hWκ hκOrd hSmallV hlamM hU hx
  have hLamLt : lam ∈ j_U κ := j_U_kappa_gt_lambda hκM hWκ hκCard hlamM hlamOrd hU
  have hκLt : κ ∈ j_U κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hκOrd hlamOrd with hlt | rfl | hgt
    · exact hκ'Ord.isTransitive.mem_trans hlt hLamLt
    · exact hLamLt
    · exact (ZFSet.mem_irrefl lam (hκLam hgt)).elim
  let specM := pfaIterSpec M hκM hκOrd hfM
  let specN := pfaIterSpec N_U hκ'N hκ'Ord hf'N
  have h0V : (∅ : ZFSet.{u}) ∈ vStageIn M.carrier κ := empty_mem_vStageIn hκM hWκ hκOrd
  have hTrivBV : trivB ∈ vStageIn M.carrier κ := singleton_mem_vStageIn hκM hWκ hκCard h0V
  have hTrivQPV : trivQP ∈ vStageIn M.carrier κ := by
    have hEq : trivQP = {ZFSet.pair ∅ ∅} := by
      ext z; change z ∈ check (∅ : ZFSet.{u}) {∅} ↔ _; rw [mem_check, ZFSet.mem_singleton]
      have h0 : check (∅ : ZFSet.{u}) ∅ = ∅ := by ext w; simp only [mem_check, ZFSet.notMem_empty,
          false_and, exists_const]
      refine ⟨fun ⟨y, hy, hE⟩ => ?_, fun hE => ⟨∅, ZFSet.mem_singleton.mpr rfl, ?_⟩⟩
      · rw [ZFSet.mem_singleton.mp hy, h0] at hE; exact hE
      · rw [h0]; exact hE
    rw [hEq]; exact singleton_mem_vStageIn hκM hWκ hκCard (pair_mem_vStageIn hκM hWκ hκCard h0V h0V)
  have hTrivQleV : trivQle ∈ vStageIn M.carrier κ := by
    have hChk0 : check (∅ : ZFSet.{u}) ∅ = ∅ := by ext w; simp only [mem_check, ZFSet.notMem_empty,
        false_and, exists_const]
    have hChkSing : ∀ a, check (∅ : ZFSet.{u}) {a} = {ZFSet.pair (check ∅ a) ∅} := fun a => by
      ext z; rw [mem_check, ZFSet.mem_singleton]
      exact ⟨fun ⟨y, hy, hE⟩ => (ZFSet.mem_singleton.mp hy) ▸ hE,
        fun hE => ⟨a, ZFSet.mem_singleton.mpr rfl, hE⟩⟩
    have hPair0 : ZFSet.pair (∅ : ZFSet.{u}) ∅ = { {∅} } := by ext z; simp only [ZFSet.pair,
        ZFSet.pair_eq_singleton, ZFSet.mem_singleton]
    unfold trivQle; rw [hChkSing, hPair0, hChkSing, hChkSing, hChk0]
    have h1 := pair_mem_vStageIn hκM hWκ hκCard h0V h0V
    have h2 := pair_mem_vStageIn hκM hWκ hκCard (singleton_mem_vStageIn hκM hWκ hκCard h1) h0V
    have h3 := pair_mem_vStageIn hκM hWκ hκCard (singleton_mem_vStageIn hκM hWκ hκCard h2) h0V
    exact singleton_mem_vStageIn hκM hWκ hκCard h3
  have hWV : ZFSet.omega.{u} ∈ vStageIn M.carrier κ :=
    (mem_vStageIn_iff hκM hκOrd).mpr ⟨TransitiveModel.omega_mem, ZFSet.rank_lt_of_mem hWκ⟩
  let gM := pfaIterFullGraph M hκM hκOrd hfM
  have hgMM : gM ∈ M.carrier := pfaIterFullGraph_mem M hκM hκOrd hfM
  have hRealM := realize_isPfaIterGraphF_self M hκM hκOrd hfM
  have hRealN := (ultrapowerEmb_elementary hκM hWκ hlamM hU ZFFormula.isPfaIterGraphF
    (envCons κ (envCons f (envCons gM (envCons trivB (envCons trivQP (envCons trivQle
      (envCons ZFSet.omega.{u} (fun _ => ∅))))))))
    (fun i => by
      rcases i with _ | _ | _ | _ | _ | _ | _ | i
      · exact hκM
      · exact hfM
      · exact hgMM
      · exact trivB_mem
      · exact trivQP_mem
      · exact trivQle_mem
      · exact TransitiveModel.omega_mem
      · exact TransitiveModel.empty_mem M.carrier)).mp hRealM
  have hEnvN : (j_U ∘ envCons κ (envCons f (envCons gM (envCons trivB (envCons trivQP
      (envCons trivQle (envCons ZFSet.omega.{u} (fun _ => ∅)))))))) =
      envCons (j_U κ) (envCons (j_U f) (envCons (j_U gM) (envCons trivB (envCons trivQP
        (envCons trivQle (envCons ZFSet.omega.{u} (fun _ => ∅))))))) := by
    funext i; rcases i with _ | _ | _ | _ | _ | _ | _ | i
    · rfl
    · rfl
    · rfl
    · exact hjFix trivB hTrivBV
    · exact hjFix trivQP hTrivQPV
    · exact hjFix trivQle hTrivQleV
    · exact hjFix ZFSet.omega.{u} hWV
    · exact hjFix ∅ h0V
  rw [hEnvN] at hRealN
  have hjgEq : j_U gM = pfaIterFullGraph N_U hκ'N hκ'Ord hf'N :=
    eq_pfaIterFullGraph_of_realize N_U hκ'N hκ'Ord hf'N
      (ultrapowerEmb_mem_carrier hκM hWκ hlamM hU hgMM) hRealN
  have hjPair : ∀ a b, a ∈ M.carrier → b ∈ M.carrier →
      j_U (ZFSet.pair a b) = ZFSet.pair (j_U a) (j_U b) := fun a b haM hbM => by
    have hR := (ultrapowerEmb_elementary hκM hWκ hlamM hU (ZFFormula.isPair 0 1 2)
      (envCons a (envCons b (envCons (ZFSet.pair a b) (fun _ => ∅))))
      (fun i => by rcases i with _ | _ | _ | i <;>
        [exact haM; exact hbM; exact TransitiveModel.pair_mem haM hbM;
         exact TransitiveModel.empty_mem M.carrier])).mp
      ((realize_isPair (TransitiveModel.trans (M := M.carrier))
        (TransitiveModel.pair_mem haM hbM)).mpr rfl)
    exact (realize_isPair (TransitiveModel.trans (M := N_U.carrier))
      (ultrapowerEmb_mem_carrier hκM hWκ hlamM hU (TransitiveModel.pair_mem haM hbM))).mp hR
  have hκInG : ZFSet.pair κ (ZFSet.pair (csIterP M specM κ) (csIterLe M specM κ)) ∈ gM :=
    (mem_pfaIterFullGraph hκM hκOrd hfM).mpr ⟨κ, ZFSet.mem_insert κ κ, rfl⟩
  have hjκInG : ZFSet.pair (j_U κ) (ZFSet.pair (j_U (csIterP M specM κ))
      (j_U (csIterLe M specM κ))) ∈ pfaIterFullGraph N_U hκ'N hκ'Ord hf'N := by
    rw [← hjgEq, ← hjPair _ _ (csIterP_mem specM hκM) (csIterLe_mem specM hκM),
      ← hjPair _ _ hκM (TransitiveModel.pair_mem (csIterP_mem specM hκM) (csIterLe_mem specM hκM))]
    exact (ultrapowerEmb_mem_iff hκM hWκ hlamM hU
      (TransitiveModel.pair_mem hκM
        (TransitiveModel.pair_mem (csIterP_mem specM hκM) (csIterLe_mem specM hκM))) hgMM).mpr hκInG
  obtain ⟨α', _, hEqκ'⟩ := (mem_pfaIterFullGraph hκ'N hκ'Ord hf'N).mp hjκInG
  obtain ⟨hα'Eq, hPLeEq⟩ := ZFSet.pair_inj.mp hEqκ'
  rw [← hα'Eq] at hPLeEq
  obtain ⟨hjP, hjLe⟩ := ZFSet.pair_inj.mp hPLeEq
  have hStageLt : ∀ α ∈ κ, csIterP N_U specN α = csIterP M specM α ∧
      csIterLe N_U specN α = csIterLe M specM α := by
    intro α hακ
    have hαM := TransitiveModel.trans hκM hακ
    have hαV : α ∈ vStageIn M.carrier κ :=
      (mem_vStageIn_iff hκM hκOrd).mpr ⟨hαM, ZFSet.rank_lt_of_mem hακ⟩
    obtain ⟨hPαV, hLeαV⟩ := pfaIter_stage_mem_vStageIn M hSC hfM hfFunc α hακ
    have hIn : ZFSet.pair α (ZFSet.pair (csIterP M specM α) (csIterLe M specM α)) ∈ gM :=
      (mem_pfaIterFullGraph hκM hκOrd hfM).mpr ⟨α, ZFSet.mem_insert_of_mem κ hακ, rfl⟩
    have hjIn : ZFSet.pair α (ZFSet.pair (csIterP M specM α) (csIterLe M specM α)) ∈
        pfaIterFullGraph N_U hκ'N hκ'Ord hf'N := by
      have hPrV := pair_mem_vStageIn hκM hWκ hκCard hαV
        (pair_mem_vStageIn hκM hWκ hκCard hPαV hLeαV)
      rw [← hjgEq, ← hjFix _ hPrV]
      exact (ultrapowerEmb_mem_iff hκM hWκ hlamM hU
        ((mem_vStageIn_iff hκM hκOrd).mp hPrV).1 hgMM).mpr hIn
    obtain ⟨α'', _, hEq⟩ := (mem_pfaIterFullGraph hκ'N hκ'Ord hf'N).mp hjIn
    obtain ⟨hA, hPL⟩ := ZFSet.pair_inj.mp hEq
    rw [← hA] at hPL
    exact (ZFSet.pair_inj.mp hPL).imp Eq.symm Eq.symm
  obtain ⟨hStageκP, hStageκLe⟩ :=
    pfaIter_stage_kappa_eq_of_lt M hSC hfM hlamM hU hκLt hStageLt
  exact ⟨hκLt, hjP, hjLe, hStageκP, hStageκLe, fun p hp =>
    hjFix p (pfaIterPoset_subset_vStageIn M hSC hfM hfFunc hp)⟩

end

end TopologyByExample.Forcing
