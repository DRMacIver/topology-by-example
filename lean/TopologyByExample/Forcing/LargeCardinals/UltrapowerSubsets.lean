/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.Formula
public import TopologyByExample.Forcing.LargeCardinals.Laver.Formulas
public import TopologyByExample.Forcing.Names.Pools
public import TopologyByExample.Forcing.Preservation.KappaCCCardinals
public import TopologyByExample.Forcing.Proper.ClubWitness
public import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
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
# Subsets in an extension of the ultrapower

Let `κ` be supercompact in `M`, let `λ` be an ordinal of `M`, and let `N` be the ultrapower of `M`
by a normal fine `κ`-complete ultrafilter on `P_κ(λ)`. Let `P` be a poset whose set of conditions
and order lie in `H(λ⁺)`. Then every filter which is generic for `P` over `N` is generic over `M`.
If `λ` is an infinite cardinal of `M` and `A ∈ H(λ⁺)`, then every subset of `A` in `M[G]` belongs to
`N[G]`.

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

theorem check_inj_pfa {one x y : ZFSet.{u}} (h : check one x = check one y) : x = y := by
  have h1 := val_check (G := ({one} : Set ZFSet.{u})) (Set.mem_singleton one) x
  have h2 := val_check (G := ({one} : Set ZFSet.{u})) (Set.mem_singleton one) y
  rw [← h1, h, h2]

theorem subCheckPool_subset_heredCardLtIn {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {θ A : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hPH : poset.P ∈ heredCardLtIn M θ) (hAH : A ∈ heredCardLtIn M θ) :
    ∀ τ ∈ subCheckPool poset A, τ ∈ heredCardLtIn M θ := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hAM : A ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp hAH).1
  have hOneH : poset.one ∈ heredCardLtIn M θ := hHTrans _ hPH poset.one_mem_P
  have hCkH : check poset.one A ∈ heredCardLtIn M θ :=
    check_mem_heredCardLtIn hθM hθReg hWθ hOneH hAH
  have hDomH : dom (check poset.one A) ∈ heredCardLtIn M θ := by
    have hDomM := dom_mem (check_mem poset.one_mem hAM)
    have hDomSub : dom (check poset.one A) ⊆ heredCardLtIn M θ := fun π hπ => by
      obtain ⟨p, hπp⟩ := mem_dom.mp hπ
      have hPrH := hHTrans _ hCkH hπp
      have hSingH : {π} ∈ heredCardLtIn M θ :=
        hHTrans _ hPrH (ZFSet.mem_insert {π} { {π, p} })
      exact hHTrans _ hSingH (ZFSet.mem_singleton.mpr rfl)
    obtain ⟨μ, hμθ, hAμ⟩ := exists_mem_hasInjectionIn_of_mem_heredCardLtIn hθM hθReg.1 hAH
    have hDomInj : HasInjectionIn M (dom (check poset.one A)) A := by
      have hCkDef := definable2_check (M := M) poset.one_mem
      let proj := ZFSet.sep (fun pr => ∃ a ∈ A, ∃ π ∈ dom (check poset.one A),
          π = check poset.one a ∧ pr = ZFSet.pair π a) (ZFSet.prod (dom (check poset.one A)) A)
      have hProjM : proj ∈ M := by
        have hP : Definable1 M (fun pr => ∃ a ∈ A, ∃ π ∈ dom (check poset.one A),
            π = check poset.one a ∧ pr = ZFSet.pair π a) :=
          (DefinablePred.bex_const (TransitiveModel.trans (M := M)) hAM
            (DefinablePred.bex_const (TransitiveModel.trans (M := M)) hDomM
              ((hCkDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                (Delta0Pred.isPair (TransitiveModel.trans (M := M))
                  (TransitiveModel.nonempty (M := M)) 0 1 2).toDefinable))).of_iff fun _ _ => by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hDomM hAM)
      refine ⟨proj, hProjM, ⟨ZFSet.sep_subset, fun π hπ => ?_⟩, fun π₁ _ π₂ _ a _ h1 h2 => ?_⟩
      · obtain ⟨a, haA, rfl⟩ := mem_dom_check_iff.mp hπ
        refine ⟨a, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hπ, haA⟩, a, haA, _, hπ, rfl, rfl⟩,
          fun a' ha' => ?_⟩
        obtain ⟨_, a'', _, π', _, hEq, hPr⟩ := ZFSet.mem_sep.mp ha'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hPr
        exact check_inj_pfa hEq.symm
      · obtain ⟨_, a₁, _, _, _, hE1, hP1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, a₂, _, _, _, hE2, hP2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP2
        exact hE1.trans hE2.symm
    exact mem_heredCardLtIn_of_subset hθM hθReg hWθ hDomM hDomSub
      ⟨μ, hμθ, hasInjectionIn_trans hDomM hAM (TransitiveModel.trans hθM hμθ) hDomInj hAμ⟩
  have hProdH := prod_mem_heredCardLtIn hθM hθReg hWθ hDomH hPH
  intro τ hτ
  obtain ⟨hτM, hτSub⟩ := (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem
    (dom_mem (check_mem poset.one_mem hAM)) poset.P_mem)).mp hτ
  exact subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hτM hProdH hτSub

/-- If `poset.P, poset.le ∈ H(λ^+)^M`, then every `N_U`-generic filter `G'` for `poset` is also
`M`-generic for `poset`. -/
theorem isGeneric_of_ultrapower_generic (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {κ lam U : ZFSet.{u}} (hSC : IsSupercompactIn M.carrier κ)
    (hlamM : lam ∈ M.carrier) (hlamOrd : ZFSet.IsOrdinal lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U)
    (hPH : poset.P ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hLeH : poset.le ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    {G' : Set ZFSet.{u}}
    (hG' : IsGeneric
      (⟨poset.P, poset.le, poset.one,
        heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamOrd hU _ hPH,
        heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamOrd hU _ hLeH,
        TransitiveModel.trans (M := (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier)
          (heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamOrd hU _ hPH)
          poset.one_mem_P,
        poset.one_mem_P, poset.le_subset, poset.le_refl, poset.le_trans, poset.le_one⟩ :
        ForcingPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier) G') :
    IsGeneric poset G' := by
  have : TransitiveModel M.carrier := M.model
  have hθM := cardSuccIn_mem (M := M.carrier) hlamM
  have hθCard := isCardinalIn_cardSuccIn (M := M.carrier) hlamM
  refine ⟨⟨hG'.subset, hG'.one_mem, hG'.upward, hG'.directed⟩, fun D hDM hDense => ?_⟩
  have hDH : D ∩ poset.P ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    subset_mem_heredCardLtIn_of_mem hθM hθCard
      (TransitiveModel.sep_mem_of_definable
        ((Delta0Pred.mem_const poset.P_mem 0).toDefinable.of_iff fun _ _ => Iff.rfl) hDM)
      hPH (fun z hz => (ZFSet.mem_sep.mp hz).2)
  have hDN : D ∩ poset.P ∈ (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier :=
    heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamOrd hU _ hDH
  have hDense' :
      (⟨poset.P, poset.le, poset.one,
        heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamOrd hU _ hPH,
        heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamOrd hU _ hLeH,
        TransitiveModel.trans (M := (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier)
          (heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamOrd hU _ hPH)
          poset.one_mem_P,
        poset.one_mem_P, poset.le_subset, poset.le_refl, poset.le_trans, poset.le_one⟩ :
        ForcingPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier).IsDense (D ∩ poset.P) := by
    intro p hp
    obtain ⟨q, hqD, hqp⟩ := hDense p hp
    exact ⟨q, ZFSet.mem_sep.mpr ⟨hqD, hqp.mem_left⟩, hqp⟩
  obtain ⟨q, hqG, hqDP⟩ := hG'.meets_dense (D ∩ poset.P) hDN hDense'
  exact ⟨q, hqG, (ZFSet.mem_sep.mp hqDP).1⟩

/-- If `A, poset.P ∈ H(λ^+)^M` (`λ` infinite cardinal in `M`), then every subset `Y ⊆ A` in
`M[G']` already belongs to `N_U[G']`. -/
theorem subset_mem_ultrapower_extension (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {κ lam U A Y : ZFSet.{u}} (hSC : IsSupercompactIn M.carrier κ)
    (hlamM : lam ∈ M.carrier) (hlamCard : IsCardinalIn M.carrier lam)
    (hWlam : ZFSet.omega.{u} ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U)
    (hPH : poset.P ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hLeH : poset.le ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hAH : A ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    {G' : Set ZFSet.{u}} (hG'_N : IsGeneric
      (⟨poset.P, poset.le, poset.one,
        heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hPH,
        heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hLeH,
        TransitiveModel.trans (M := (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier)
          (heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hPH)
          poset.one_mem_P,
        poset.one_mem_P, poset.le_subset, poset.le_refl, poset.le_trans, poset.le_one⟩ :
        ForcingPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier) G')
    (hYMG : Y ∈ genericExtension M.carrier poset.P G') (hYSub : Y ⊆ A) :
    Y ∈ genericExtension (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier poset.P G' := by
  have : TransitiveModel M.carrier := M.model
  have hG'_M : IsGeneric poset G' :=
    isGeneric_of_ultrapower_generic M poset hSC hlamM hlamCard.1 hU hPH hLeH hG'_N
  have hθM := cardSuccIn_mem (M := M.carrier) hlamM
  obtain ⟨hθReg, hWθ⟩ := isRegularCardinalIn_cardSuccIn hlamM hlamCard hWlam
  have hAM : A ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp hAH).1
  obtain ⟨σ, hσM, hσN, rfl⟩ := hYMG
  let ρ : ℕ → ZFSet.{u} := envCons σ (envCons (check poset.one A) (fun _ => ∅))
  have hρM : ∀ i, ρ i ∈ M.carrier := fun
    | 0 => hσM | 1 => check_mem poset.one_mem hAM | _ + 2 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρ i) := fun
    | 0 => hσN | 1 => isName_check poset.one_mem_P A | _ + 2 => isName_empty poset.P
  have hRealG : Realize (genericExtension M.carrier poset.P G') (ZFFormula.subset 0 1)
      (val G' ∘ ρ) := by
    rw [realize_subset (isTransitiveClass_genericExtension (TransitiveModel.trans (M := M.carrier))
      poset.P G') ⟨σ, hσM, hσN, rfl⟩]
    simpa [ρ, val_check hG'_M.one_mem] using hYSub
  obtain ⟨r, hrG', hrF⟩ := (truth_lemma hG'_M (ZFFormula.subset 0 1) hρM hρN).mp hRealG
  have hrSub : ∀ (H : Set ZFSet.{u}), IsGeneric poset H → r ∈ H → val H σ ⊆ A := fun H hH hrH => by
    have hR := (truth_lemma hH (ZFFormula.subset 0 1) hρM hρN).mpr ⟨r, hrH, hrF⟩
    rw [realize_subset (isTransitiveClass_genericExtension (TransitiveModel.trans (M := M.carrier))
      poset.P H) ⟨σ, hσM, hσN, rfl⟩] at hR
    simpa only [ge_iff_le, Function.comp_apply, envCons_zero, envCons_succ, val_check hH.one_mem,
        ρ] using hR
  obtain ⟨τ, hτPool, hτEq⟩ := exists_subCheckPool_eq M poset hAM (hG'_M.subset hrG') hσM hσN hrSub
  have hτH : τ ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    subCheckPool_subset_heredCardLtIn poset hθM hθReg hWθ hPH hAH τ hτPool
  have hτN : τ ∈ (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier :=
    heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU τ hτH
  have hτName : IsName poset.P τ := isName_of_mem_subCheckPool poset hAM hτPool
  have hValEq : val G' τ = val G' σ :=
    (truth_eq hG'_M ((mem_heredCardLtIn hθM hθReg.1).mp hτH).1 hσM hτName hσN).mpr ⟨r, hrG', hτEq⟩
  exact ⟨τ, hτN, hτName, hValEq⟩

end

end TopologyByExample.Forcing
