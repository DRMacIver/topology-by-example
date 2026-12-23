/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.SplittingCompacta
public import TopologyByExample.Forcing.Examples.SigmaCentredPart1
public import TopologyByExample.Forcing.Examples.CohenAndRandomTheory
import all TopologyByExample.Forcing.Examples.SigmaCentredPart1
import all TopologyByExample.Forcing.Examples.CohenAndRandomTheory
import all TopologyByExample.Forcing.Examples.ModelProfiles

/-!
# Cohen models with splitting reals with supports

For the models obtained by adding `ℵ₂` Cohen reals to a model of CH, this file states in one theorem
the known values of the cardinal invariants together with the existence of `𝔠` splitting reals with
countable supports. The constructions are those of the theorems without the last property.

This file was written by Claude (Anthropic's AI model), with proofs adapted from files written by
Gemini (Google's AI model), working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingCompacta

open TransitiveModel ZFFormula

/-- **Model 2 (`L[Add(ω, ω₂)]`) Profile (11 / 12 axioms)**: forcing with `Add(ω, ω₂)` over `L`
yields a countable transitive model deciding 11 of the 12 tracked axioms (leaving only `♣*` open):
- True (5): `𝔠 = ℵ₂`, `2^{ℵ₁} = 𝔠`, `𝔟 = ℵ₁`, `𝔱 = ℵ₁`, binary Souslin tree.
- False (6): `CH`, `ℵ₂ < 𝔠`, `ℵ_ω ≤ 𝔠`, `ℵ_ω ≤ 2^𝔠`, `𝔱 = 𝔠`, `♢`. -/
theorem exists_ctm_model2_cohen_aleph2_profile_splitting :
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
      ExistsBinarySouslinTreeIn M.carrier ∧
      SupportedSplittingIn M.carrier := by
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
    hNotD, hST,
    cohenPoset_aleph2_supportedSplittingIn M₀ hCH₀ hG⟩

/-- **Model 2 (`L[Add(ω, ω₂)]`) Extended Cichoń Profile**: Cohen forcing over `L` yields `¬ CH`,
`𝔠 = ℵ₂`, a binary Souslin tree, `𝔟 = non(ℳ) = ℵ₁`, a Luzin set, and `𝔡 > ℵ₁`, `cov(ℳ) > ℵ₁`,
no Sierpiński set. -/
theorem exists_ctm_model2_cohen_cichon_profile_splitting :
    ∃ M : CTM.{u},
      ¬ CHIn M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      ¬ DominatingNumberEqAleph1In M.carrier ∧
      ¬ MeagreCoveringEqAleph1In M.carrier ∧
      MeagreUniformityEqAleph1In M.carrier ∧
      ExistsLuzinSetIn M.carrier ∧
      ¬ ExistsSierpinskiSetIn M.carrier ∧
      SupportedSplittingIn M.carrier := by
  obtain ⟨M₀, _, hGCH, _, hD⟩ := exists_ctm_constructible.{u}
  let κ := aleph2In M₀.carrier
  let poset := cohenPoset M₀.carrier κ aleph2In_mem
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  obtain ⟨S₀, hS₀M, hS₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  obtain ⟨hC2, hP1, hNotCH, _⟩ := cohenPoset_aleph2_cardinal_axioms M₀ hGCH hG
  have hPInj : HasInjectionIn M₀.carrier poset.P (aleph2In M₀.carrier) :=
    hasInjectionIn_cohenPoset_card aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
  obtain ⟨_, _, hNotPowGe⟩ := ccc_aleph2_poset_cardinal_bounds M₀ poset
    (cohenPoset_hasCCC aleph2In_mem) hPInj hGCH hG
  have h1Sub : aleph1In M₀.carrier ⊆ κ := fun _ hx =>
    isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hx
  exact ⟨M₀.extend poset hG, hNotCH, hC2, hP1, hNotPowGe,
    cohenPoset_preserves_splitting_aleph1 M₀ hCH₀ aleph2In_mem hG,
    ⟨S₀, subset_genericExtension poset hG.one_mem hS₀M,
      cohenPoset_preserves_binarySouslinTree M₀ aleph2In_mem hG hS₀M hS₀⟩,
    cohenPoset_preserves_boundingNumberEqAleph1 M₀ hCH₀ aleph2In_mem hG,
    cohenPoset_aleph2_not_dominatingNumberEqAleph1In M₀ hG,
    cohenPoset_not_meagreCoveringEqAleph1In M₀ aleph2In_mem
      (not_hasInjectionIn_aleph2In_aleph1In (M := M₀.carrier)) hG,
    cohenPoset_meagreUniformityEqAleph1In M₀ aleph2In_mem h1Sub hG,
    cohenPoset_existsLuzinSetIn M₀ aleph2In_mem h1Sub hG,
    cohenPoset_not_existsSierpinskiSetIn M₀ aleph2In_mem
      (not_hasInjectionIn_aleph2In_aleph1In (M := M₀.carrier)) hG,
    cohenPoset_aleph2_supportedSplittingIn M₀ hCH₀ hG⟩

/-- **Model 5b Full Profile (`L[Add(ω₁, ℵ₃)][Add(ω, 1)][Add(ω, ω₂)]`):**
extends Model 5b with `¬ (ℵ_ω ≤ 2^𝔠)`, `¬ ♢`, and `ExistsNSVTowerIn`. -/
theorem exists_ctm_model5b_full_splitting :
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
      ExistsNSVTowerIn M.carrier ∧
      SupportedSplittingIn M.carrier := by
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
    b3_addOmega1_aleph3_pow2_le_aleph5 M₀ hGCH₀ hG₁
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
  have hCH₂ : CHIn M₂.carrier := b3_cohenPoset_one_preserves_chIn M₁ hCH₁ hGc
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
      (b3_powerset_le_ground_of_inj M₁ pos_c hGc aleph2In_mem isCardinalIn_aleph2In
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
      (b3_powerset_le_ground_of_inj M₂ pos3 hG₃ aleph2In_mem isCardinalIn_aleph2In
        (omega_subset_alephNatIn 2) hP3Inj) ⟨e, hSub23 heM, heInj⟩
  have hNotPowGe := b3_not_powerContinuumGeAlephOmega_of_alephNat hC2 hPow2To5₃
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
    hNSV,
    cohenPoset_aleph2_supportedSplittingIn M₂ hCH₂ hG₃⟩

end TopologyByExample.Forcing.SplittingCompacta
