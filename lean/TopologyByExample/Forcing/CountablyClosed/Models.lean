/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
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
import TopologyByExample.Forcing.Iteration.FiniteSupport.FinalModel
import TopologyByExample.Forcing.MartinAxiom.ClubGuessing

/-!
# Models with many subsets of `ω₁`

We construct three models: a model of CH and diamond in which `ℵ_ω ≤ 2^𝔠`, a model of `𝔠 = ℵ₂` and
`2 ^ ℵ₁ ≠ 𝔠` with a Souslin tree, and a model of Martin's axiom for `ℵ₁` dense sets. The last two
have an increasing `ω₁`-tower whose posets for all clubs are ccc.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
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

/-- Adding one Cohen real preserves `CHIn`. -/
private theorem cohenPoset_one_preserves_chIn (M : CTM.{u}) (hCH : CHIn M.carrier)
    {Gc : Set ZFSet.{u}}
    (hGc : IsGeneric (cohenPoset M.carrier (zfNat 1)
      (TransitiveModel.trans (M := M.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1))) Gc) :
    CHIn (M.extend _ hGc).carrier := by
  let h1NatM : zfNat.{u} 1 ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let poset := cohenPoset M.carrier (zfNat 1) h1NatM
  let MG := (M.extend poset hGc).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hGc).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hGc.one_mem
  have hCnt : IsCountableIn M.carrier poset.P :=
    isCountableIn_cohenPoset_of_isCountableIn h1NatM
      (isCountableIn_of_isFiniteIn h1NatM (isFiniteIn_zfNat 1))
  have h1Eq : aleph1In MG = aleph1In M.carrier :=
    ccc_aleph1In_eq M poset (cohenPoset_hasCCC h1NatM) hGc
  have hPowBound := forcing_powersetIn_bound_of_small M poset hGc TransitiveModel.omega_mem
    (isCardinalIn_alephNatIn 0) (fun _ h => h) hCnt
  obtain ⟨e, heM, heInj⟩ := hCH
  change HasInjectionIn MG (TransitiveModel.powersetIn MG ZFSet.omega) (aleph1In MG)
  rw [h1Eq]
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
    (hSub (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)) (hSub aleph1In_mem)
    hPowBound ⟨e, hSub heM, heInj⟩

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
  obtain ⟨B₁, hB₁M, hB₁⟩ := exists_incOmega1Tower_of_ch hCH₁
  -- Step 2: `M₂ = M₁[Add(ω, 1)]` preserves `CH`, `ST`, `ℵ₃ ↪ 𝒫(ω₁)`, `|𝒫(ℵ₂)| ≤ ℵ₅`, and adds NSV
  -- tower `A`.
  have h1NatM : zfNat.{u} 1 ∈ M₁.carrier :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let pos_c := cohenPoset M₁.carrier (zfNat 1) h1NatM
  have hCCC_c : HasCCC M₁.carrier pos_c := cohenPoset_hasCCC h1NatM
  obtain ⟨Gc, hGc, _⟩ := exists_generic M₁ pos_c pos_c.one_mem_P
  let M₂ := M₁.extend pos_c hGc
  have : TransitiveModel M₂.carrier := M₂.model
  have hSub12 : M₁.carrier ⊆ M₂.carrier := subset_genericExtension pos_c hGc.one_mem
  have h1Eq12 : aleph1In M₂.carrier = aleph1In M₁.carrier := ccc_aleph1In_eq M₁ pos_c hCCC_c hGc
  have h2Eq12 : aleph2In M₂.carrier = aleph2In M₁.carrier := ccc_aleph2In_eq M₁ pos_c hCCC_c hGc
  have h3Eq12 : aleph3In M₂.carrier = aleph3In M₁.carrier := ccc_alephNatIn_eq M₁ pos_c hCCC_c hGc 3
  have h5Eq12 : alephNatIn M₂.carrier 5 = alephNatIn M₁.carrier 5 :=
    ccc_alephNatIn_eq M₁ pos_c hCCC_c hGc 5
  have hCH₂ : CHIn M₂.carrier := cohenPoset_one_preserves_chIn M₁ hCH₁ hGc
  have hS₂ : IsBinarySouslinTreeIn M₂.carrier S₀ :=
    cohenPoset_preserves_binarySouslinTree M₁ h1NatM hGc hS₁M hS₁
  obtain ⟨T₂, hT₂M, hT₂⟩ := chIn_implies_towerNumberEqAleph1In hCH₂
  obtain ⟨A, hAM₂, hATower₂, hAEq⟩ := exists_cohen_intersected_tower M₁ hB₁M hB₁ hGc
  have hcInj2 : HasInjectionIn M₁.carrier pos_c.P (aleph2In M₁.carrier) :=
    hasInjectionIn_trans pos_c.P_mem TransitiveModel.omega_mem aleph2In_mem
      (isCountableIn_cohenPoset_of_isCountableIn h1NatM
        (isCountableIn_of_isFiniteIn h1NatM (isFiniteIn_zfNat 1)))
      (hasInjectionIn_of_subset TransitiveModel.omega_mem (omega_subset_alephNatIn 2))
  have hPow2To5₂ : HasInjectionIn M₂.carrier
      (TransitiveModel.powersetIn M₂.carrier (aleph2In M₂.carrier)) (alephNatIn M₂.carrier 5) := by
    obtain ⟨e, heM, heInj⟩ := hPow2To5₁
    rw [h2Eq12, h5Eq12]
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hSub12 aleph2In_mem))
      (hSub12 (TransitiveModel.powersetIn_mem aleph2In_mem)) (hSub12 (alephNatIn_mem 5))
      (forcing_powersetIn_bound_of_small M₁ pos_c hGc aleph2In_mem isCardinalIn_aleph2In
        (omega_subset_alephNatIn 2) hcInj2) ⟨e, hSub12 heM, heInj⟩
  -- Step 3: `M₃ = M₂[Add(ω, ω₂^{M₂})]`.
  let pos3 := cohenPoset M₂.carrier (aleph2In M₂.carrier) aleph2In_mem
  have hCCC3 : HasCCC M₂.carrier pos3 := cohenPoset_hasCCC aleph2In_mem
  have hP3Inj : HasInjectionIn M₂.carrier pos3.P (aleph2In M₂.carrier) :=
    hasInjectionIn_cohenPoset_card aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
  obtain ⟨G₃, hG₃, _⟩ := exists_generic M₂ pos3 pos3.one_mem_P
  let M₃ := M₂.extend pos3 hG₃
  have : TransitiveModel M₃.carrier := M₃.model
  have hSub23 : M₂.carrier ⊆ M₃.carrier := subset_genericExtension pos3 hG₃.one_mem
  have h1Eq23 : aleph1In M₃.carrier = aleph1In M₂.carrier := ccc_aleph1In_eq M₂ pos3 hCCC3 hG₃
  have h2Eq23 : aleph2In M₃.carrier = aleph2In M₂.carrier := ccc_aleph2In_eq M₂ pos3 hCCC3 hG₃
  have h3Eq23 : aleph3In M₃.carrier = aleph3In M₂.carrier := ccc_alephNatIn_eq M₂ pos3 hCCC3 hG₃ 3
  have h5Eq23 : alephNatIn M₃.carrier 5 = alephNatIn M₂.carrier 5 :=
    ccc_alephNatIn_eq M₂ pos3 hCCC3 hG₃ 5
  have hC2 := cohenPoset_aleph2_continuumEqAleph2_of_ch M₂ hCH₂ hG₃
  have hNotCH := continuumEqAleph2In_implies_not_chIn hC2
  have hPow2To5₃ : HasInjectionIn M₃.carrier
      (TransitiveModel.powersetIn M₃.carrier (aleph2In M₃.carrier)) (alephNatIn M₃.carrier 5) := by
    obtain ⟨e, heM, heInj⟩ := hPow2To5₂
    rw [h2Eq23, h5Eq23]
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hSub23 aleph2In_mem))
      (hSub23 (TransitiveModel.powersetIn_mem aleph2In_mem)) (hSub23 (alephNatIn_mem 5))
      (forcing_powersetIn_bound_of_small M₂ pos3 hG₃ aleph2In_mem isCardinalIn_aleph2In
        (omega_subset_alephNatIn 2) hP3Inj) ⟨e, hSub23 heM, heInj⟩
  have hNotPowGe := not_powerContinuumGeAlephOmegaIn_of_le (j := 2) hC2.2 hPow2To5₃
  have hNotP1 : ¬ PowerAleph1EqContinuumIn M₃.carrier := by
    intro hP1
    obtain ⟨f, hfM₁, hfInj⟩ := h3ToPow1₁
    have hSub13 : M₁.carrier ⊆ M₃.carrier := fun _ hx => hSub23 (hSub12 hx)
    have hPowSub : TransitiveModel.powersetIn M₁.carrier (aleph1In M₁.carrier) ⊆
        TransitiveModel.powersetIn M₃.carrier (aleph1In M₃.carrier) := fun S hS => by
      obtain ⟨hSM, hSSub⟩ := (TransitiveModel.mem_powersetIn (M := M₁.carrier) aleph1In_mem).mp hS
      exact (TransitiveModel.mem_powersetIn aleph1In_mem).mpr
        ⟨hSub13 hSM, (h1Eq23.trans h1Eq12).symm ▸ hSSub⟩
    have h3ToPow1₃ : HasInjectionIn M₃.carrier (aleph3In M₃.carrier)
        (TransitiveModel.powersetIn M₃.carrier (aleph1In M₃.carrier)) :=
      hasInjectionIn_trans aleph3In_mem (hSub13 (TransitiveModel.powersetIn_mem (M :=
        M₁.carrier) aleph1In_mem))
        (TransitiveModel.powersetIn_mem aleph1In_mem)
        ⟨f, hSub13 hfM₁, by rw [h3Eq23, h3Eq12]; exact hfInj⟩
        (hasInjectionIn_of_subset (hSub13 (TransitiveModel.powersetIn_mem (M :=
          M₁.carrier) aleph1In_mem)) hPowSub)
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
  have hNSV : ExistsNSVTowerIn M₃.carrier := by
    have hATower₃ : IsIncOmega1TowerIn M₃.carrier A := by
      refine ⟨⟨fun pr hpr => ?_, fun α hα => hATower₂.1.2 α (h1Eq23 ▸ hα)⟩,
        fun α hα => hATower₂.2.1 α (h1Eq23 ▸ hα),
        fun α hα β hβ => hATower₂.2.2 α (h1Eq23 ▸ hα) β (h1Eq23 ▸ hβ)⟩
      obtain ⟨α, hα, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hATower₂.1.1 hpr)
      obtain ⟨haM₂,
        haSub⟩ := (TransitiveModel.mem_powersetIn (M := M₂.carrier) TransitiveModel.omega_mem).mp ha
      exact ZFSet.pair_mem_prod.mpr ⟨h1Eq23.symm ▸ hα,
        (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr ⟨hSub23 haM₂, haSub⟩⟩
    refine ⟨A, hSub23 hAM₂, hATower₃, fun C hCM₃ hCClub => ?_⟩
    obtain ⟨C₂, hC₂M₂, hC₂Club,
      hC₂Sub⟩ := ccc_club_contains_ground_club M₂ pos3 hCCC3 hG₃ hCM₃ hCClub
    obtain ⟨C₁, hC₁M₁, hC₁Club,
      hC₁Sub⟩ := ccc_club_contains_ground_club M₁ pos_c hCCC_c hGc hC₂M₂ hC₂Club
    have hCCC₀ := cohenPoset_one_nsvPoset_hasCCC M₁ hB₁M hB₁ hGc hAM₂ hAEq hC₁M₁ hC₁Club
    have hPres := cohenPoset_preserves_hasCCC M₂ aleph2In_mem hG₃
      (nsvPoset M₂.carrier A C₁ hAM₂ (hSub12 hC₁M₁)) hCCC₀
    have hPEq : nsvPosetP M₃.carrier A C₁ = nsvPosetP M₂.carrier A C₁ :=
      nsvPosetP_eq_of_aleph1_eq hSub23 h1Eq23 (hSub12 hC₁M₁)
    have hCCC₀₃ : HasCCC M₃.carrier
        (nsvPoset M₃.carrier A C₁ (hSub23 hAM₂) (hSub23 (hSub12 hC₁M₁))) := by
      intro X hXM hXAnti
      refine hPres X hXM ⟨fun p hp => by
          change p ∈ nsvPosetP M₂.carrier A C₁; rw [← hPEq]; exact hXAnti.1 hp, ?_⟩
      intro p hp q hq hne hComp
      obtain ⟨w, hwP, hwp, hwq⟩ := hComp
      have hp1 : p ∈ nsvPosetP M₂.carrier A C₁ := hPEq ▸ hXAnti.1 hp
      have hq1 : q ∈ nsvPosetP M₂.carrier A C₁ := hPEq ▸ hXAnti.1 hq
      have hw1 : w ∈ nsvPosetP M₂.carrier A C₁ := hwP
      obtain ⟨Fp0, _, Fp1, _, hpEq, _⟩ := (mem_nsvPoset_P hAM₂ (hSub12 hC₁M₁)).mp hp1
      obtain ⟨Fq0, _, Fq1, _, hqEq, _⟩ := (mem_nsvPoset_P hAM₂ (hSub12 hC₁M₁)).mp hq1
      obtain ⟨Fw0, _, Fw1, _, hwEq, _⟩ := (mem_nsvPoset_P hAM₂ (hSub12 hC₁M₁)).mp hw1
      have h1 := (nsvPoset_le_iff hAM₂ (hSub12 hC₁M₁) (hwEq ▸ hw1) (hpEq ▸ hp1)).mp
        (hwEq ▸ hpEq ▸ hwp)
      have h2 := (nsvPoset_le_iff hAM₂ (hSub12 hC₁M₁) (hwEq ▸ hw1) (hqEq ▸ hq1)).mp
        (hwEq ▸ hqEq ▸ hwq)
      have hw2 : ZFSet.pair Fw0 Fw1 ∈ nsvPosetP M₃.carrier A C₁ := by
        rw [hPEq, ← hwEq]; exact hw1
      have hle1 : (nsvPoset M₃.carrier A C₁ (hSub23 hAM₂) (hSub23 (hSub12 hC₁M₁))).Le
          (ZFSet.pair Fw0 Fw1) p := by
        rw [hpEq]
        exact (nsvPoset_le_iff (hSub23 hAM₂) (hSub23 (hSub12 hC₁M₁)) hw2
          (hpEq ▸ hXAnti.1 hp)).mpr h1
      have hle2 : (nsvPoset M₃.carrier A C₁ (hSub23 hAM₂) (hSub23 (hSub12 hC₁M₁))).Le
          (ZFSet.pair Fw0 Fw1) q := by
        rw [hqEq]
        exact (nsvPoset_le_iff (hSub23 hAM₂) (hSub23 (hSub12 hC₁M₁)) hw2
          (hqEq ▸ hXAnti.1 hq)).mpr h2
      exact hXAnti.2 p hp q hq hne ⟨ZFSet.pair Fw0 Fw1, hw2, hle1, hle2⟩
    exact nsvPoset_hasCCC_of_subset (hSub23 hAM₂) (hSub23 (hSub12 hC₁M₁)) hCM₃
      (fun x hx => hC₂Sub (hC₁Sub hx)) hCCC₀₃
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
  obtain ⟨M₀, _, hGCH₀, _⟩ := exists_ctm_constructible.{u}
  have : TransitiveModel M₀.carrier := M₀.model
  obtain ⟨B, hBM₀, hBTower₀⟩ := exists_incOmega1Tower_of_ch (gchIn_implies_chIn hGCH₀)
  have h1NatM : zfNat.{u} 1 ∈ M₀.carrier :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let poset_c := cohenPoset M₀.carrier (zfNat 1) h1NatM
  have hCCC_c : HasCCC M₀.carrier poset_c := cohenPoset_hasCCC h1NatM
  have hcInj : HasInjectionIn M₀.carrier poset_c.P (aleph2In M₀.carrier) :=
    hasInjectionIn_trans poset_c.P_mem TransitiveModel.omega_mem aleph2In_mem
      (isCountableIn_cohenPoset_of_isCountableIn h1NatM
        (isCountableIn_of_isFiniteIn h1NatM (isFiniteIn_zfNat 1)))
      (hasInjectionIn_of_subset TransitiveModel.omega_mem (omega_subset_alephNatIn 2))
  obtain ⟨Gc, hGc, _⟩ := exists_generic M₀ poset_c poset_c.one_mem_P
  let M₁ := M₀.extend poset_c hGc
  have : TransitiveModel M₁.carrier := M₁.model
  have hSub01 : M₀.carrier ⊆ M₁.carrier := subset_genericExtension poset_c hGc.one_mem
  have h1Eq01 : aleph1In M₁.carrier = aleph1In M₀.carrier := ccc_aleph1In_eq M₀ poset_c hCCC_c hGc
  have h2Eq01 : aleph2In M₁.carrier = aleph2In M₀.carrier := ccc_aleph2In_eq M₀ poset_c hCCC_c hGc
  have h3Eq01 : aleph3In M₁.carrier = aleph3In M₀.carrier :=
    ccc_alephNatIn_eq M₀ poset_c hCCC_c hGc 3
  have hPow1To2_1 := (ccc_aleph2_poset_cardinal_bounds M₀ poset_c hCCC_c hcInj hGCH₀ hGc).2.1
  have hPow2To3_1 : HasInjectionIn M₁.carrier
      (TransitiveModel.powersetIn M₁.carrier (aleph2In M₁.carrier)) (aleph3In M₁.carrier) := by
    obtain ⟨e, heM, heInj⟩ := hGCH₀ (aleph2In M₀.carrier) aleph2In_mem isCardinalIn_aleph2In
      (omega_subset_alephNatIn 2)
    rw [h2Eq01, h3Eq01]
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hSub01 aleph2In_mem))
      (hSub01 (TransitiveModel.powersetIn_mem aleph2In_mem)) (hSub01 aleph3In_mem)
      (forcing_powersetIn_bound_of_small M₀ poset_c hGc aleph2In_mem isCardinalIn_aleph2In
        (omega_subset_alephNatIn 2) hcInj) ⟨e, hSub01 heM, heInj⟩
  obtain ⟨A, hAM₁, hATower₁, hAEq⟩ := exists_cohen_intersected_tower M₀ hBM₀ hBTower₀ hGc
  let c := cohenReal1 M₀ hGc
  have hcM₁ : c ∈ M₁.carrier := cohenReal1_mem M₀ hGc
  have hcSub : c ⊆ ZFSet.omega := fun n hn => ((mem_cohenReal1_iff M₀ hGc).mp hn).1
  let Q := nsvProdPoset M₀.carrier M₁.carrier hSub01 hBM₀ hcM₁
  have hCCC_Q : HasCCC M₁.carrier Q := nsvProdPoset_hasCCC M₀ hBM₀ hBTower₀ hGc
  have hQInj : HasInjectionIn M₁.carrier Q.P (aleph2In M₁.carrier) :=
    hasInjectionIn_nsvProdPoset_aleph2 hSub01 hGCH₀ h2Eq01 hBM₀ hcM₁
  obtain ⟨H, hH, _⟩ := exists_generic M₁ Q Q.one_mem_P
  let M₂ := M₁.extend Q hH
  have : TransitiveModel M₂.carrier := M₂.model
  have hSub12 : M₁.carrier ⊆ M₂.carrier := subset_genericExtension Q hH.one_mem
  have h1Eq12 : aleph1In M₂.carrier = aleph1In M₁.carrier := ccc_aleph1In_eq M₁ Q hCCC_Q hH
  have h2Eq12 : aleph2In M₂.carrier = aleph2In M₁.carrier := ccc_aleph2In_eq M₁ Q hCCC_Q hH
  have h3Eq12 : aleph3In M₂.carrier = aleph3In M₁.carrier := ccc_alephNatIn_eq M₁ Q hCCC_Q hH 3
  have hPow1To2_2 := (ccc_aleph2_poset_pow1To2_of_pow1To2 M₁ Q hCCC_Q hQInj hPow1To2_1 hH).2
  have hPow2To3_2 : HasInjectionIn M₂.carrier
      (TransitiveModel.powersetIn M₂.carrier (aleph2In M₂.carrier)) (aleph3In M₂.carrier) := by
    obtain ⟨e, heM, heInj⟩ := hPow2To3_1
    rw [h2Eq12, h3Eq12]
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hSub12 aleph2In_mem))
      (hSub12 (TransitiveModel.powersetIn_mem aleph2In_mem)) (hSub12 aleph3In_mem)
      (forcing_powersetIn_bound_of_small M₁ Q hH aleph2In_mem isCardinalIn_aleph2In
        (omega_subset_alephNatIn 2) hQInj) ⟨e, hSub12 heM, heInj⟩
  obtain ⟨book, hBookM, hBookFunc, hBookHit⟩ :=
    exists_fsBookkeeping_of_pow1To2 (M := M₂.carrier) hPow1To2_2
  let P₂ :=
    fsIterPoset M₂.carrier book hBookM hBookFunc (aleph2In M₂.carrier) (ZFSet.mem_insert _ _)
  have hCCC₂ : HasCCC M₂.carrier P₂ :=
    fsIter_hasCCC M₂ hBookM hBookFunc (aleph2In M₂.carrier) (ZFSet.mem_insert _ _)
  have hP₂Inj : HasInjectionIn M₂.carrier P₂.P (aleph2In M₂.carrier) :=
    hasInjectionIn_fsDomain_aleph2 (M := M₂.carrier)
  obtain ⟨K, hK, _⟩ := exists_generic M₂ P₂ P₂.one_mem_P
  let M₆ := M₂.extend P₂ hK
  have : TransitiveModel M₆.carrier := M₆.model
  have hSub26 : M₂.carrier ⊆ M₆.carrier := subset_genericExtension P₂ hK.one_mem
  have h1Eq26 : aleph1In M₆.carrier = aleph1In M₂.carrier := ccc_aleph1In_eq M₂ P₂ hCCC₂ hK
  have h2Eq26 : aleph2In M₆.carrier = aleph2In M₂.carrier := ccc_aleph2In_eq M₂ P₂ hCCC₂ hK
  have h3Eq26 : aleph3In M₆.carrier = aleph3In M₂.carrier := ccc_alephNatIn_eq M₂ P₂ hCCC₂ hK 3
  obtain ⟨hPowWTo2,
    hPow1To2⟩ := ccc_aleph2_poset_pow1To2_of_pow1To2 M₂ P₂ hCCC₂ hP₂Inj hPow1To2_2 hK
  have hPow2To3_6 : HasInjectionIn M₆.carrier
      (TransitiveModel.powersetIn M₆.carrier (aleph2In M₆.carrier)) (alephNatIn M₆.carrier 3) := by
    obtain ⟨e, heM, heInj⟩ := hPow2To3_2
    change HasInjectionIn M₆.carrier _ (aleph3In M₆.carrier)
    rw [h2Eq26, h3Eq26]
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hSub26 aleph2In_mem))
      (hSub26 (TransitiveModel.powersetIn_mem aleph2In_mem)) (hSub26 aleph3In_mem)
      (forcing_powersetIn_bound_of_small M₂ P₂ hK aleph2In_mem isCardinalIn_aleph2In
        (omega_subset_alephNatIn 2) hP₂Inj) ⟨e, hSub26 heM, heInj⟩
  have hMA : MartinAxiomAleph1In M₆.carrier :=
    fsIter_satisfies_MA_aleph1 M₂ hBookM hBookFunc hBookHit hK
  have hNotB1 := martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In hMA
  have hNotT1 := martinAxiomAleph1In_implies_not_towerNumberEqAleph1In hMA
  have hNotST := martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn hMA
  have hNotClub := martinAxiomAleph1In_implies_not_clubGuessingStarIn hMA
  have hNotCH : ¬ CHIn M₆.carrier := fun hCH => hNotT1 (chIn_implies_towerNumberEqAleph1In hCH)
  have h2ToPowW := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (M := M₆.carrier)
    (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph1In_mem hNotCH
  have hC2 : ContinuumEqAleph2In M₆.carrier := ⟨h2ToPowW, hPowWTo2⟩
  have hNotPowGe := not_powerContinuumGeAlephOmegaIn_of_le (j := 2) hC2.2 hPow2To3_6
  have hP1 : PowerAleph1EqContinuumIn M₆.carrier :=
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hPow1To2 h2ToPowW
  have hTC := towerNumberEqContinuumIn_of_not_aleph1_and_le_aleph2 hNotT1 hPowWTo2
  have hMASC :=
    martinAxiomAleph1In_and_continuumEqAleph2In_implies_martinAxiomSigmaCentredIn hMA hC2
  have hSub16 : M₁.carrier ⊆ M₆.carrier := fun _ hx => hSub26 (hSub12 hx)
  have h1Eq16 : aleph1In M₆.carrier = aleph1In M₁.carrier := h1Eq26.trans h1Eq12
  have hAM₆ : A ∈ M₆.carrier := hSub16 hAM₁
  have hATower₆ : IsIncOmega1TowerIn M₆.carrier A := by
    refine ⟨⟨fun pr hpr => ?_, fun α hα => hATower₁.1.2 α (h1Eq16 ▸ hα)⟩,
      fun α hα => hATower₁.2.1 α (h1Eq16 ▸ hα),
      fun α hα β hβ => hATower₁.2.2 α (h1Eq16 ▸ hα) β (h1Eq16 ▸ hβ)⟩
    obtain ⟨α, hα, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hATower₁.1.1 hpr)
    obtain ⟨haM₁,
      haSub⟩ := (TransitiveModel.mem_powersetIn (M := M₁.carrier) TransitiveModel.omega_mem).mp ha
    exact ZFSet.pair_mem_prod.mpr ⟨h1Eq16.symm ▸ hα,
      (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr ⟨hSub16 haM₁, haSub⟩⟩
  have hNSV : ExistsNSVTowerIn M₆.carrier := by
    refine ⟨A, hAM₆, hATower₆, fun C hCM₆ hClub₆ => ?_⟩
    obtain ⟨C₂, hC₂M₂, hClub₂, hC₂Sub⟩ := ccc_club_contains_ground_club M₂ P₂ hCCC₂ hK hCM₆ hClub₆
    obtain ⟨C₁, hC₁M₁, hClub₁, hC₁Sub⟩ := ccc_club_contains_ground_club M₁ Q hCCC_Q hH hC₂M₂ hClub₂
    obtain ⟨C₀, hC₀M₀, hClub₀,
      hC₀Sub⟩ := ccc_club_contains_ground_club M₀ poset_c hCCC_c hGc hC₁M₁ hClub₁
    have hC₀In : C₀ ∈ clubsIn M₀.carrier := mem_clubsIn.mpr ⟨hC₀M₀, hClub₀⟩
    obtain ⟨XSeq, hXSeqM₂, hSep⟩ :=
      nsvProdPoset_generic_separates M₁ hSub01 h1Eq01 hBM₀ hcM₁ hcSub hAM₁ hAEq hH hC₀In
    have hC₀M₁ : C₀ ∈ M₁.carrier := hSub01 hC₀M₀
    have hC₀M₆ : C₀ ∈ M₆.carrier := hSub16 hC₀M₁
    have hPEq : nsvPosetP M₆.carrier A C₀ = nsvPosetP M₁.carrier A C₀ :=
      nsvPosetP_eq_of_aleph1_eq hSub16 h1Eq16 hC₀M₁
    have hCCC₀ : HasCCC M₆.carrier (nsvPoset M₆.carrier A C₀ hAM₆ hC₀M₆) :=
      isSigmaCentredIn_implies_hasCCC _
        (nsvPoset_isSigmaCentredIn_of_separating_seq hAM₆ hC₀M₆ (hSub26 hXSeqM₂)
          fun F₀ F₁ hF => hSep F₀ F₁ (hPEq ▸ hF))
    exact nsvPoset_hasCCC_of_subset hAM₆ hC₀M₆ hCM₆
      (fun x hx => hC₂Sub (hC₁Sub (hC₀Sub hx))) hCCC₀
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
