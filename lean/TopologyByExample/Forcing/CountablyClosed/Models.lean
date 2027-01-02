/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.AddOmegaOne.Bounds
public import TopologyByExample.Forcing.Cardinals.RegularPowers
public import TopologyByExample.Forcing.Cardinals.SplittingTower
public import TopologyByExample.Forcing.Cardinals.UnderCH
public import TopologyByExample.Forcing.Cohen.ChainCondition
public import TopologyByExample.Forcing.Cohen.NSVTower
public import TopologyByExample.Forcing.Cohen.SplittingNumber
public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.Diamond
public import TopologyByExample.Forcing.Iteration.FiniteSupport.PowerBounds
public import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
public import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
public import TopologyByExample.Forcing.NSVTower.ChainCondition
public import TopologyByExample.Forcing.NSVTower.CohenTower
public import TopologyByExample.Forcing.NSVTower.Conditions
public import TopologyByExample.Forcing.NSVTower.Product
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Preservation.CCCClubs
public import TopologyByExample.Forcing.Preservation.Cardinals
public import TopologyByExample.Forcing.Preservation.ClosedCCC
public import TopologyByExample.Forcing.Preservation.PowerBounds
public import TopologyByExample.Forcing.Preservation.PowerSetNames
import TopologyByExample.Forcing.Cardinals.Continuum
import TopologyByExample.Forcing.Cardinals.TowerLength
import TopologyByExample.Forcing.Cohen.BoundingNumber
import TopologyByExample.Forcing.Cohen.Tower
import TopologyByExample.Forcing.Combinatorics.DiamondCH
import TopologyByExample.Forcing.Combinatorics.SouslinTree.Diamond
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.NSVTower.Model
import TopologyByExample.Forcing.Preservation.SmallPower

/-!
# Models with many subsets of `ω₁`

We construct three models: a model of CH and diamond in which `ℵ_ω ≤ 2^𝔠`, a model of `𝔠 = ℵ₂` and
`2 ^ ℵ₁ ≠ 𝔠` with a Souslin tree, and a model of Martin's axiom for `ℵ₁` dense sets. The last two
have an increasing `ω₁`-tower whose posets for all clubs are ccc.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
The shared arguments for models with towers were written by Codex (OpenAI's AI model)
working under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- Forcing with `Add(ω₁, ℵ_{ω+1})` over a model of `V = L` gives a model of `CH`, `♢`, `ℵ_ω ≤ 2^𝔠`,
`𝔟 = 𝔰 = 𝔱 = ℵ₁`, `𝔭 = 𝔱 = 𝔠` and `MA(σ-centred)` with a binary Souslin tree. The statements
`𝔠 = ℵ₂`, `ℵ₂ < 𝔠`, `ℵ_ω ≤ 𝔠`, `2^{ℵ₁} = 𝔠` and `MA(ℵ₁)` fail. -/
theorem exists_ctm_ch_largePower_profile :
    ∃ M : CTM.{u},
      CHIn M.carrier ∧
      ¬ ContinuumEqAleph2In M.carrier ∧
      ¬ ContinuumGtAleph2In M.carrier ∧
      ¬ ContinuumGeAlephOmegaIn M.carrier ∧
      PowerContinuumGeAlephOmegaIn M.carrier ∧
      ¬ PowerAleph1EqContinuumIn M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      TowerNumberEqAleph1In M.carrier ∧
      TowerNumberEqContinuumIn M.carrier ∧
      DiamondIn M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      MartinAxiomSigmaCentredIn M.carrier ∧
      ¬ MartinAxiomAleph1In M.carrier := by
  obtain ⟨M₀, _, hGCH, _, hD⟩ := exists_ctm_constructible.{u}
  have : TransitiveModel M₀.carrier := M₀.model
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  obtain ⟨T₀, hT₀M, hT₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
  let κ := cardSuccIn M₀.carrier (alephOmegaIn M₀.carrier)
  have hκM : κ ∈ M₀.carrier := cardSuccIn_mem (M := M₀.carrier) alephOmegaIn_mem
  have h0κ : (∅ : ZFSet.{u}) ∈ κ :=
    (isOrdinal_cardSuccIn alephOmegaIn_mem).isTransitive _
      (mem_cardSuccIn_of_isOrdinal alephOmegaIn_mem isOrdinal_alephOmegaIn)
      (alephNatIn_subset_alephOmegaIn 0 ZFSet.omega_zero)
  let poset := addOmega1Poset M₀.carrier κ hκM
  have hClosed : IsCountablyClosedIn M₀.carrier poset := addOmega1Poset_isCountablyClosed hκM
  have hcc : HasAleph2CC M₀.carrier poset := addOmega1Poset_aleph2_cc_of_ch hCH₀ hκM
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  let M5a := M₀.extend poset hG
  have : TransitiveModel M5a.carrier := M5a.model
  have hCH : CHIn M5a.carrier := countablyClosed_preserves_chIn M₀ poset hClosed hG hCH₀
  have hDia : DiamondIn M5a.carrier := addOmega1Poset_forces_diamondIn M₀ hκM h0κ hG
  have hST : ExistsBinarySouslinTreeIn M5a.carrier :=
    ⟨T₀, subset_genericExtension poset hG.one_mem hT₀M,
      countablyClosed_preserves_souslin_tree M₀ poset hClosed hG hT₀M hT₀⟩
  have hAωEq : alephOmegaIn M5a.carrier = alephOmegaIn M₀.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephOmega M₀ poset hClosed hcc hG
  have hκToPow1 := addOmega1Poset_adds_kappa_subsets M₀ hκM hG
  have hPowGe : PowerContinuumGeAlephOmegaIn M5a.carrier := by
    have hAωSubκ : alephOmegaIn M5a.carrier ⊆ κ := by
      rw [hAωEq]
      exact (isOrdinal_cardSuccIn alephOmegaIn_mem).isTransitive _
        (mem_cardSuccIn_of_isOrdinal alephOmegaIn_mem isOrdinal_alephOmegaIn)
    have h1ToPowW := hasInjectionIn_cardSuccIn_powersetIn (M :=
      M5a.carrier) TransitiveModel.omega_mem
    have hPow1ToPPW := hasInjectionIn_powersetIn_of_hasInjectionIn (M := M5a.carrier) aleph1In_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) h1ToPowW
    exact hasInjectionIn_trans alephOmegaIn_mem (subset_genericExtension poset hG.one_mem hκM)
      (TransitiveModel.powersetIn_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem))
      (hasInjectionIn_of_subset alephOmegaIn_mem hAωSubκ)
      (hasInjectionIn_trans (subset_genericExtension poset hG.one_mem hκM)
        (TransitiveModel.powersetIn_mem aleph1In_mem)
        (TransitiveModel.powersetIn_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem))
        hκToPow1 hPow1ToPPW)
  exact ⟨M5a, hCH,
    chIn_implies_not_continuumEqAleph2In hCH,
    chIn_implies_not_continuumGtAleph2In hCH,
    chIn_implies_not_continuumGeAlephOmegaIn hCH,
    hPowGe,
    chIn_implies_not_powerAleph1EqContinuumIn hCH,
    chIn_implies_boundingNumberEqAleph1In hCH,
    chIn_implies_towerNumberEqAleph1In hCH,
    chIn_implies_towerNumberEqContinuumIn hCH,
    hDia, hST,
    chIn_implies_splittingNumberEqAleph1In hCH,
    chIn_implies_pseudoIntersectionNumberEqContinuumIn hCH,
    chIn_implies_martinAxiomSigmaCentredIn hCH,
    chIn_implies_not_martinAxiomAleph1In hCH⟩

/-- The model `L[Add(ω₁, ℵ₃)][Add(ω, 1)][Add(ω, ω₂)]`: a binary Souslin tree, `𝔰 = 𝔟 = 𝔱 = ℵ₁`,
`𝔠 = ℵ₂`, `¬ (2^{ℵ₁} = 𝔠)` since `ℵ₃ ≤ 2^{ℵ₁}`, `¬ (ℵ_ω ≤ 2^𝔠)`, `¬ ♢`, no `MA(σ-centred)`, and an
NSV tower. -/
theorem exists_ctm_largePowerAleph1_profile :
    ∃ M : CTM.{u},
      ¬ CHIn M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      ¬ ContinuumGtAleph2In M.carrier ∧
      ¬ ContinuumGeAlephOmegaIn M.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M.carrier ∧
      ¬ PowerAleph1EqContinuumIn M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      TowerNumberEqAleph1In M.carrier ∧
      ¬ TowerNumberEqContinuumIn M.carrier ∧
      ¬ DiamondIn M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      ¬ PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      ¬ MartinAxiomSigmaCentredIn M.carrier ∧
      ¬ MartinAxiomAleph1In M.carrier ∧
      ExistsNSVTowerIn M.carrier := by
  -- Step 1: `M₁ = L[Add(ω₁, ℵ₃)]` with `CH`, `ST`, `ℵ₃ ↪ 𝒫(ω₁)`, and `|𝒫(ℵ₂)| ≤ ℵ₅`.
  obtain ⟨M₀, _, hGCH₀, _, hD₀⟩ := exists_ctm_constructible.{u}
  have : TransitiveModel M₀.carrier := M₀.model
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH₀
  obtain ⟨S₀, hS₀M, hS₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD₀
  let pos1 := addOmega1Poset M₀.carrier (aleph3In M₀.carrier) aleph3In_mem
  have hClosed₁ : IsCountablyClosedIn M₀.carrier pos1 :=
    addOmega1Poset_isCountablyClosed aleph3In_mem
  have hcc₁ : HasAleph2CC M₀.carrier pos1 := addOmega1Poset_aleph2_cc_of_ch hCH₀ aleph3In_mem
  obtain ⟨G₁, hG₁, _⟩ := exists_generic M₀ pos1 pos1.one_mem_P
  let M₁ := M₀.extend pos1 hG₁
  have : TransitiveModel M₁.carrier := M₁.model
  have hCH₁ : CHIn M₁.carrier := countablyClosed_preserves_chIn M₀ pos1 hClosed₁ hG₁ hCH₀
  have hS₁M : S₀ ∈ M₁.carrier := subset_genericExtension pos1 hG₁.one_mem hS₀M
  have hS₁ : IsBinarySouslinTreeIn M₁.carrier S₀ :=
    countablyClosed_preserves_souslin_tree M₀ pos1 hClosed₁ hG₁ hS₀M hS₀
  have h3Eq₁ : aleph3In M₁.carrier = aleph3In M₀.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephNat M₀ pos1 hClosed₁ hcc₁ hG₁ 3
  have h3ToPow1₁ : HasInjectionIn M₁.carrier (aleph3In M₁.carrier)
      (TransitiveModel.powersetIn M₁.carrier (aleph1In M₁.carrier)) :=
    h3Eq₁.symm ▸ addOmega1Poset_adds_kappa_subsets M₀ aleph3In_mem hG₁
  have hPow2To5₁ : HasInjectionIn M₁.carrier
      (TransitiveModel.powersetIn M₁.carrier (aleph2In M₁.carrier)) (alephNatIn M₁.carrier 5) :=
    addOmega1_aleph3_pow2_le_aleph5 M₀ hGCH₀ hG₁
  -- Adding a Cohen real preserves CH, the Souslin tree and both power bounds.
  have h1NatM : zfNat.{u} 1 ∈ M₁.carrier :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let pos_c := cohenPoset M₁.carrier (zfNat 1) h1NatM
  have hCCC_c : HasCCC M₁.carrier pos_c := cohenPoset_hasCCC h1NatM
  obtain ⟨Gc, hGc, _⟩ := exists_generic M₁ pos_c pos_c.one_mem_P
  let M₂ := M₁.extend pos_c hGc
  have : TransitiveModel M₂.carrier := M₂.model
  have hSub12 : M₁.carrier ⊆ M₂.carrier := subset_genericExtension pos_c hGc.one_mem
  have hCH₂ : CHIn M₂.carrier :=
    ccc_small_preserves_power_le_alephNat M₁ pos_c hCCC_c hGc (i := 0) (j := 1)
      cohenPoset_one_isCountableIn hCH₁
  have hS₂ : IsBinarySouslinTreeIn M₂.carrier S₀ :=
    cohenPoset_preserves_binarySouslinTree M₁ h1NatM hGc hS₁M hS₁
  obtain ⟨T₂, hT₂M, hT₂⟩ := chIn_implies_towerNumberEqAleph1In hCH₂
  have hcInj2 : HasInjectionIn M₁.carrier pos_c.P (aleph2In M₁.carrier) :=
    hasInjectionIn_trans pos_c.P_mem TransitiveModel.omega_mem aleph2In_mem
      cohenPoset_one_isCountableIn
      (hasInjectionIn_of_subset TransitiveModel.omega_mem (omega_subset_alephNatIn 2))
  have hPow2To5₂ := ccc_small_preserves_power_le_alephNat M₁ pos_c hCCC_c hGc
    (i := 2) (j := 5) hcInj2 hPow2To5₁
  have h3ToPow1₂ := ccc_preserves_alephNat_le_power M₁ pos_c hCCC_c hGc
    (i := 1) (j := 3) h3ToPow1₁
  -- Step 3: `M₃ = M₂[Add(ω, ω₂^{M₂})]`.
  let pos3 := cohenPoset M₂.carrier (aleph2In M₂.carrier) aleph2In_mem
  have hCCC3 : HasCCC M₂.carrier pos3 := cohenPoset_hasCCC aleph2In_mem
  have hP3Inj : HasInjectionIn M₂.carrier pos3.P (aleph2In M₂.carrier) :=
    hasInjectionIn_cohenPoset_card aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
  obtain ⟨G₃, hG₃, _⟩ := exists_generic M₂ pos3 pos3.one_mem_P
  let M₃ := M₂.extend pos3 hG₃
  have : TransitiveModel M₃.carrier := M₃.model
  have hSub23 : M₂.carrier ⊆ M₃.carrier := subset_genericExtension pos3 hG₃.one_mem
  have hC2 := cohenPoset_aleph2_continuumEqAleph2_of_ch M₂ hCH₂ hG₃
  have hNotCH := continuumEqAleph2In_implies_not_chIn hC2
  have hPow2To5₃ := ccc_small_preserves_power_le_alephNat M₂ pos3 hCCC3 hG₃
    (i := 2) (j := 5) hP3Inj hPow2To5₂
  have h3ToPow1₃ := ccc_preserves_alephNat_le_power M₂ pos3 hCCC3 hG₃ h3ToPow1₂
  have hNotPowGe := not_powerContinuumGeAlephOmegaIn_of_le (j := 2) hC2.2 hPow2To5₃
  have hNotP1 : ¬ PowerAleph1EqContinuumIn M₃.carrier := by
    intro hP1
    exact not_hasInjectionIn_cardSuccIn aleph2In_mem
      (hasInjectionIn_trans aleph3In_mem (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
        h3ToPow1₃ (hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem)
          (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph2In_mem hP1 hC2.2))
  have hB1 := cohenPoset_preserves_boundingNumberEqAleph1 M₂ hCH₂ aleph2In_mem hG₃
  have hT1 : TowerNumberEqAleph1In M₃.carrier :=
    ⟨T₂, hSub23 hT₂M, cohenPoset_preserves_omega1_tower M₂ aleph2In_mem hG₃ hT₂M hT₂⟩
  have hNotTC := not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hNotCH hT1
  have hST : ExistsBinarySouslinTreeIn M₃.carrier :=
    ⟨S₀, hSub23 (hSub12 hS₁M),
      cohenPoset_preserves_binarySouslinTree M₂ aleph2In_mem hG₃ (hSub12 hS₁M) hS₂⟩
  have hS1 := cohenPoset_preserves_splitting_aleph1 M₂ hCH₂ aleph2In_mem hG₃
  have hNotPC : ¬ PseudoIntersectionNumberEqContinuumIn M₃.carrier :=
    fun hPC => hNotTC (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn hPC)
  have hNSV := cohenPoset_preserves_existsNSVTowerIn M₂ aleph2In_mem hG₃
    (cohenPoset_one_existsNSVTowerIn M₁ hCH₁ hGc)
  exact ⟨M₃, hNotCH, hC2,
    continuumEqAleph2In_implies_not_continuumGtAleph2In hC2,
    continuumEqAleph2In_implies_not_continuumGeAlephOmegaIn hC2,
    hNotPowGe, hNotP1, hB1, hT1, hNotTC,
    fun hD => hNotCH (diamondIn_implies_chIn hD), hST, hS1, hNotPC,
    fun hMA => hNotPC (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hMA),
    fun hMA => martinAxiomAleph1In_implies_not_splittingNumberEqAleph1In hMA hS1,
    hNSV⟩

/-- A model of `MA(ℵ₁)` with an NSV tower. It satisfies `𝔠 = ℵ₂`, `2^{ℵ₁} = 𝔠`, `𝔭 = 𝔱 = 𝔠` and
`MA(σ-centred)`. The statements `CH`, `ℵ₂ < 𝔠`, `ℵ_ω ≤ 𝔠`, `ℵ_ω ≤ 2^𝔠`, `𝔟 = ℵ₁`, `𝔱 = ℵ₁`,
`𝔰 = ℵ₁`, `♢` and `♣*` fail, and there is no binary Souslin tree. -/
theorem exists_ctm_martin_nsvTower_profile :
    ∃ M₆ : CTM.{u},
      ¬ CHIn M₆.carrier ∧
      ContinuumEqAleph2In M₆.carrier ∧
      ¬ ContinuumGtAleph2In M₆.carrier ∧
      ¬ ContinuumGeAlephOmegaIn M₆.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M₆.carrier ∧
      PowerAleph1EqContinuumIn M₆.carrier ∧
      ¬ BoundingNumberEqAleph1In M₆.carrier ∧
      ¬ TowerNumberEqAleph1In M₆.carrier ∧
      TowerNumberEqContinuumIn M₆.carrier ∧
      ¬ DiamondIn M₆.carrier ∧
      ¬ ExistsBinarySouslinTreeIn M₆.carrier ∧
      ¬ ClubGuessingStarIn M₆.carrier ∧
      ¬ SplittingNumberEqAleph1In M₆.carrier ∧
      PseudoIntersectionNumberEqContinuumIn M₆.carrier ∧
      MartinAxiomSigmaCentredIn M₆.carrier ∧
      MartinAxiomAleph1In M₆.carrier ∧
      ExistsNSVTowerIn M₆.carrier := by
  obtain ⟨M₆, hPow2To3, hMA, hC2, hP1, hNotCH, hNotB1, hNotT1, hTC, hNotST, hNotClub, hNSV⟩ :=
    exists_ctm_nsv_ma_aleph1_with_power_bound.{u}
  have hNotPowGe := not_powerContinuumGeAlephOmegaIn_of_le (j := 2) (k := 3) hC2.2 hPow2To3
  have hMASC :=
    martinAxiomAleph1In_and_continuumEqAleph2In_implies_martinAxiomSigmaCentredIn hMA hC2
  exact ⟨M₆, hNotCH, hC2,
    continuumEqAleph2In_implies_not_continuumGtAleph2In hC2,
    continuumEqAleph2In_implies_not_continuumGeAlephOmegaIn hC2,
    hNotPowGe, hP1, hNotB1, hNotT1, hTC,
    fun hD => hNotCH (diamondIn_implies_chIn hD), hNotST, hNotClub,
    martinAxiomAleph1In_implies_not_splittingNumberEqAleph1In hMA,
    martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hMASC,
    hMASC, hMA, hNSV⟩

end

end TopologyByExample.Forcing
