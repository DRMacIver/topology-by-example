/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Continuum
public import TopologyByExample.Forcing.Cardinals.TowerLength
public import TopologyByExample.Forcing.Cohen.AlephOmega
public import TopologyByExample.Forcing.Cohen.AlephTwo
public import TopologyByExample.Forcing.Cohen.BoundingNumber
public import TopologyByExample.Forcing.Cohen.ChainCondition
public import TopologyByExample.Forcing.Cohen.Tower
public import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.Iteration.FiniteSupport.FinalModel
public import TopologyByExample.Forcing.MartinAxiom.ClubGuessing
public import TopologyByExample.Forcing.Preservation.PowerBounds
import TopologyByExample.Forcing.Cardinals.SplittingTower
import TopologyByExample.Forcing.Cardinals.UnderCH
import TopologyByExample.Forcing.Cohen.SplittingNumber
import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
import TopologyByExample.Forcing.MartinAxiom.SmallSubposets

/-!
# Four basic models

The values of twelve statements in the constructible universe and in a model of Martin's axiom. In
the extensions of the constructible universe by `ℵ₂` and by `ℵ_ω` Cohen reals we have the values of
eleven of them, all but `♣*`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section

/-- A model of `V = L`. It satisfies GCH, `♢*`, `CH`, `𝔟 = ℵ₁`, `𝔱 = ℵ₁`, `𝔱 = 𝔠`, `♢` and `♣*`, and
it has a binary Souslin tree. The statements `𝔠 = ℵ₂`, `ℵ₂ < 𝔠`, `ℵ_ω ≤ 𝔠`, `ℵ_ω ≤ 2^𝔠` and
`2^{ℵ₁} = 𝔠` fail. -/
theorem exists_ctm_constructible_profile :
    ∃ M : CTM.{u},
      CHIn M.carrier ∧
      ¬ ContinuumEqAleph2In M.carrier ∧
      ¬ ContinuumGtAleph2In M.carrier ∧
      ¬ ContinuumGeAlephOmegaIn M.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M.carrier ∧
      ¬ PowerAleph1EqContinuumIn M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      TowerNumberEqAleph1In M.carrier ∧
      TowerNumberEqContinuumIn M.carrier ∧
      DiamondIn M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier ∧
      ClubGuessingStarIn M.carrier ∧
      GCHIn M.carrier ∧
      DiamondStarIn M.carrier := by
  obtain ⟨M, _, hGCH, hDS, hD⟩ := exists_ctm_constructible.{u}
  have hCH : CHIn M.carrier := gchIn_implies_chIn hGCH
  exact ⟨M, hCH,
    chIn_implies_not_continuumEqAleph2In hCH,
    chIn_implies_not_continuumGtAleph2In hCH,
    chIn_implies_not_continuumGeAlephOmegaIn hCH,
    gchIn_implies_not_powerContinuumGeAlephOmegaIn hGCH,
    chIn_implies_not_powerAleph1EqContinuumIn hCH,
    chIn_implies_boundingNumberEqAleph1In hCH,
    chIn_implies_towerNumberEqAleph1In hCH,
    chIn_implies_towerNumberEqContinuumIn hCH,
    hD,
    diamondIn_implies_existsBinarySouslinTreeIn hD,
    diamondStarIn_implies_clubGuessingStarIn hDS,
    hGCH, hDS⟩

/-- Forcing with `Add(ω, ω₂)` over a model of `V = L` gives a model of `𝔠 = ℵ₂`, `2^{ℵ₁} = 𝔠`,
`𝔟 = ℵ₁` and `𝔱 = ℵ₁` with a binary Souslin tree. The statements `CH`, `ℵ₂ < 𝔠`, `ℵ_ω ≤ 𝔠`,
`ℵ_ω ≤ 2^𝔠`, `𝔱 = 𝔠` and `♢` fail. The value of `♣*` is not stated. -/
theorem exists_ctm_cohen_aleph2_profile :
    ∃ M : CTM.{u},
      ¬ CHIn M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      ¬ ContinuumGtAleph2In M.carrier ∧
      ¬ ContinuumGeAlephOmegaIn M.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      TowerNumberEqAleph1In M.carrier ∧
      ¬ TowerNumberEqContinuumIn M.carrier ∧
      ¬ DiamondIn M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier := by
  obtain ⟨M₀, _, hGCH, _, hD⟩ := exists_ctm_constructible.{u}
  let poset := cohenPoset M₀.carrier (aleph2In M₀.carrier) aleph2In_mem
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  obtain ⟨T₀, hT₀M, hT₀⟩ := chIn_implies_towerNumberEqAleph1In hCH₀
  obtain ⟨S₀, hS₀M, hS₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
  have hPInj : HasInjectionIn M₀.carrier poset.P (aleph2In M₀.carrier) :=
    hasInjectionIn_cohenPoset_card aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
  have hccc : HasCCC M₀.carrier poset := cohenPoset_hasCCC aleph2In_mem
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  obtain ⟨hC2, hP1, hNotCH, hNotD⟩ := cohenPoset_aleph2_cardinal_axioms M₀ hGCH hG
  have ⟨_, _, hNotPowGe⟩ := ccc_aleph2_poset_cardinal_bounds M₀ poset hccc hPInj hGCH hG
  have hB1 := cohenPoset_preserves_boundingNumberEqAleph1 M₀ hCH₀ aleph2In_mem hG
  have hT1 : TowerNumberEqAleph1In (M₀.extend poset hG).carrier :=
    ⟨T₀, subset_genericExtension poset hG.one_mem hT₀M,
      cohenPoset_preserves_omega1_tower M₀ aleph2In_mem hG hT₀M hT₀⟩
  have hST : ExistsBinarySouslinTreeIn (M₀.extend poset hG).carrier :=
    ⟨S₀, subset_genericExtension poset hG.one_mem hS₀M,
      cohenPoset_preserves_binarySouslinTree M₀ aleph2In_mem hG hS₀M hS₀⟩
  exact ⟨M₀.extend poset hG, hNotCH, hC2,
    continuumEqAleph2In_implies_not_continuumGtAleph2In hC2,
    continuumEqAleph2In_implies_not_continuumGeAlephOmegaIn hC2,
    hNotPowGe, hP1, hB1, hT1,
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hNotCH hT1,
    hNotD, hST⟩

/-- Forcing with `Add(ω, ℵ_ω)` over a model of `V = L` gives a model of `ℵ₂ < 𝔠`, `ℵ_ω ≤ 𝔠`,
`ℵ_ω ≤ 2^𝔠`, `2^{ℵ₁} = 𝔠`, `𝔟 = ℵ₁` and `𝔱 = ℵ₁` with a binary Souslin tree. The statements `CH`,
`𝔠 = ℵ₂`, `𝔱 = 𝔠` and `♢` fail. The value of `♣*` is not stated. -/
theorem exists_ctm_cohen_alephOmega_profile :
    ∃ M : CTM.{u},
      ¬ CHIn M.carrier ∧
      ¬ ContinuumEqAleph2In M.carrier ∧
      ContinuumGtAleph2In M.carrier ∧
      ContinuumGeAlephOmegaIn M.carrier ∧
      PowerContinuumGeAlephOmegaIn M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      TowerNumberEqAleph1In M.carrier ∧
      ¬ TowerNumberEqContinuumIn M.carrier ∧
      ¬ DiamondIn M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier := by
  obtain ⟨M₀, _, hGCH, _, hD⟩ := exists_ctm_constructible.{u}
  let poset := cohenPoset M₀.carrier (alephOmegaIn M₀.carrier) alephOmegaIn_mem
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  obtain ⟨T₀, hT₀M, hT₀⟩ := chIn_implies_towerNumberEqAleph1In hCH₀
  obtain ⟨S₀, hS₀M, hS₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  obtain ⟨hGeAω, hGt2, hPowGe⟩ := cohenPoset_alephOmega_axioms M₀ hG
  have hP1 := cohenPoset_alephOmega_powerAleph1EqContinuum M₀ hGCH hG
  have hNotCH := continuumGeAlephOmegaIn_implies_not_chIn hGeAω
  have hNotC2 := continuumGeAlephOmegaIn_implies_not_continuumEqAleph2In hGeAω
  have hB1 := cohenPoset_preserves_boundingNumberEqAleph1 M₀ hCH₀ alephOmegaIn_mem hG
  have hT1 : TowerNumberEqAleph1In (M₀.extend poset hG).carrier :=
    ⟨T₀, subset_genericExtension poset hG.one_mem hT₀M,
      cohenPoset_preserves_omega1_tower M₀ alephOmegaIn_mem hG hT₀M hT₀⟩
  have hST : ExistsBinarySouslinTreeIn (M₀.extend poset hG).carrier :=
    ⟨S₀, subset_genericExtension poset hG.one_mem hS₀M,
      cohenPoset_preserves_binarySouslinTree M₀ alephOmegaIn_mem hG hS₀M hS₀⟩
  exact ⟨M₀.extend poset hG, hNotCH, hNotC2, hGt2, hGeAω, hPowGe, hP1, hB1, hT1,
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hNotCH hT1,
    fun hD' => hNotCH (diamondIn_implies_chIn hD'), hST⟩

/-- A finite support iteration of length `ω₂` of ccc posets over a model of `V = L` gives a model of
`MA(ℵ₁)`, `𝔠 = ℵ₂`, `2^{ℵ₁} = 𝔠` and `𝔱 = 𝔠`. In it `CH`, `ℵ₂ < 𝔠`, `ℵ_ω ≤ 𝔠`, `ℵ_ω ≤ 2^𝔠`,
`𝔟 = ℵ₁`, `𝔱 = ℵ₁`, `♢` and `♣*` fail, and there is no binary Souslin tree. -/
theorem exists_ctm_ma_aleph1_profile :
    ∃ M : CTM.{u},
      ¬ CHIn M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      ¬ ContinuumGtAleph2In M.carrier ∧
      ¬ ContinuumGeAlephOmegaIn M.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧
      ¬ BoundingNumberEqAleph1In M.carrier ∧
      ¬ TowerNumberEqAleph1In M.carrier ∧
      TowerNumberEqContinuumIn M.carrier ∧
      ¬ DiamondIn M.carrier ∧
      ¬ ExistsBinarySouslinTreeIn M.carrier ∧
      ¬ ClubGuessingStarIn M.carrier ∧
      MartinAxiomAleph1In M.carrier := by
  obtain ⟨M₀, _, hGCH, _⟩ := exists_ctm_constructible.{u}
  obtain ⟨book, hBookM, hBookFunc, hBookHit⟩ := exists_fsBookkeeping_of_gch (M := M₀.carrier) hGCH
  let P₂ := fsIterPoset M₀.carrier book hBookM hBookFunc (aleph2In M₀.carrier)
    (ZFSet.mem_insert _ _)
  have hCCC₂ : HasCCC M₀.carrier P₂ :=
    fsIter_hasCCC M₀ hBookM hBookFunc (aleph2In M₀.carrier) (ZFSet.mem_insert _ _)
  have hPInj : HasInjectionIn M₀.carrier P₂.P (aleph2In M₀.carrier) :=
    hasInjectionIn_fsDomain_aleph2 (M := M₀.carrier)
  obtain ⟨G, hG, _⟩ := exists_generic M₀ P₂ P₂.one_mem_P
  let MG := (M₀.extend P₂ hG).carrier
  have hMA : MartinAxiomAleph1In MG := fsIter_satisfies_MA_aleph1 M₀ hBookM hBookFunc hBookHit hG
  have hNotB1 : ¬ BoundingNumberEqAleph1In MG :=
    martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In hMA
  have hNotT1 : ¬ TowerNumberEqAleph1In MG :=
    martinAxiomAleph1In_implies_not_towerNumberEqAleph1In hMA
  have hNotST : ¬ ExistsBinarySouslinTreeIn MG :=
    martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn hMA
  have hNotClub : ¬ ClubGuessingStarIn MG :=
    martinAxiomAleph1In_implies_not_clubGuessingStarIn hMA
  have hNotCH : ¬ CHIn MG := fun hCH => hNotT1 (chIn_implies_towerNumberEqAleph1In hCH)
  have h2ToPowW : HasInjectionIn MG (aleph2In MG) (TransitiveModel.powersetIn MG ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph1In_mem hNotCH
  have ⟨hPowWTo2, hPow1To2, hNotPowGe⟩ :=
    ccc_aleph2_poset_cardinal_bounds M₀ P₂ hCCC₂ hPInj hGCH hG
  have hC2 : ContinuumEqAleph2In MG := ⟨h2ToPowW, hPowWTo2⟩
  have hP1 : PowerAleph1EqContinuumIn MG :=
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hPow1To2 h2ToPowW
  have hTC : TowerNumberEqContinuumIn MG :=
    towerNumberEqContinuumIn_of_not_aleph1_and_le_aleph2 hNotT1 hPowWTo2
  exact ⟨M₀.extend P₂ hG, hNotCH, hC2,
    continuumEqAleph2In_implies_not_continuumGtAleph2In hC2,
    continuumEqAleph2In_implies_not_continuumGeAlephOmegaIn hC2,
    hNotPowGe, hP1, hNotB1, hNotT1, hTC,
    fun hD => hNotCH (diamondIn_implies_chIn hD), hNotST, hNotClub, hMA⟩

end

end TopologyByExample.Forcing
