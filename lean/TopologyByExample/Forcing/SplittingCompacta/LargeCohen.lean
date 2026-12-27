/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Luzin
public import TopologyByExample.Forcing.CantorSpace.NullCodes
public import TopologyByExample.Forcing.CantorSpace.Rothberger
public import TopologyByExample.Forcing.CantorSpace.Sierpinski
public import TopologyByExample.Forcing.Cohen.ChainCondition
public import TopologyByExample.Forcing.Cohen.ClubGuessing
public import TopologyByExample.Forcing.Cohen.Covering
public import TopologyByExample.Forcing.Cohen.Luzin
public import TopologyByExample.Forcing.Cohen.NSVTower
public import TopologyByExample.Forcing.Cohen.Reals
public import TopologyByExample.Forcing.CountablyClosed.Diamond
public import TopologyByExample.Forcing.CountablyClosed.DiamondNames
public import TopologyByExample.Forcing.CountablyClosed.Models
public import TopologyByExample.Forcing.Preservation.PowerOfAleph2
public import TopologyByExample.Forcing.SplittingCompacta.Cohen
import TopologyByExample.Forcing.Cardinals.CountablePowers

/-!
# A Cohen model with a large continuum and splitting reals with supports

Add `ℵ_{ω+1}` Cohen reals to a model of GCH. In the extension `𝔠 = 2 ^ ℵ₁ = ℵ_{ω+1}`, as after
adding `ℵ_ω` Cohen reals, and the other known values are the same. The number of coordinates is
now equal to the continuum, so the Cohen reals form a family of `𝔠` splitting reals with countable
supports.

This file was written by Claude (Anthropic's AI model), with proofs adapted from files written by
Gemini (Google's AI model), working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingCompacta

open TransitiveModel ZFFormula

section Counting

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ A : ZFSet.{u}}

/-- Under GCH the successor of `κ` is closed under powers with exponent at most `κ`. -/
theorem hasInjectionIn_funsIn_cardSuccIn (hGCH : GCHIn M) (hκ : κ ∈ M)
    (hc : IsCardinalIn M κ) (hω : ZFSet.omega ⊆ κ) (hA : A ∈ M) (hAκ : HasInjectionIn M A κ) :
    HasInjectionIn M (funsIn M A (cardSuccIn M κ)) (cardSuccIn M κ) := by
  have hs := cardSuccIn_mem hκ
  have hp := powersetIn_mem hκ
  have hAκM := prod_mem hA hκ
  have hle : HasInjectionIn M (ZFSet.prod A κ) κ :=
    hasInjectionIn_trans hAκM (prod_mem hκ hκ) hκ
      (hasInjectionIn_prod_map hA hκ hκ hκ hAκ (hasInjectionIn_refl hκ))
      (hasInjectionIn_card_prod_self hκ hc hω)
  exact hasInjectionIn_trans (funsIn_mem hA hs) (funsIn_mem hA hp) hs
    (hasInjectionIn_funsIn_of_codomain hA hs hp (hasInjectionIn_cardSuccIn_powersetIn hκ))
    (hasInjectionIn_trans (funsIn_mem hA hp) (powersetIn_mem hAκM) hs
      (hasInjectionIn_funsIn_powersetIn hA hκ)
      (hasInjectionIn_trans (powersetIn_mem hAκM) hp hs
        (hasInjectionIn_powersetIn_of_hasInjectionIn hAκM hκ hle) (hGCH κ hκ hc hω)))

end Counting

/-- Let `κ` be an uncountable cardinal of a model of GCH. After adding `κ⁺` Cohen reals there are
at most `κ⁺` subsets of `ω₁`. -/
theorem cohenPoset_cardSucc_powerAleph1 (M : CTM.{u}) (hGCH : GCHIn M.carrier) {κ : ZFSet.{u}}
    (hκ : κ ∈ M.carrier) (hc : IsCardinalIn M.carrier κ) (h1 : aleph1In M.carrier ⊆ κ)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (cardSuccIn M.carrier κ) (cardSuccIn_mem hκ)) G) :
    HasInjectionIn (M.extend _ hG).carrier
      (powersetIn (M.extend _ hG).carrier (aleph1In (M.extend _ hG).carrier))
      (cardSuccIn M.carrier κ) := by
  let P := cohenPoset M.carrier (cardSuccIn M.carrier κ) (cardSuccIn_mem hκ)
  have hs := cardSuccIn_mem hκ
  have hccc : HasCCC M.carrier P := cohenPoset_hasCCC hs
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω : ZFSet.omega ⊆ κ := fun _ h ↦ h1 (omega_subset_aleph1In h)
  have hκs : κ ⊆ cardSuccIn M.carrier κ :=
    fun _ h ↦ (isOrdinal_cardSuccIn hκ).isTransitive _ (mem_cardSuccIn_of_isOrdinal hκ hc.1) h
  have hsc := isCardinalIn_cardSuccIn hκ
  have hωs : ZFSet.omega ⊆ cardSuccIn M.carrier κ := fun _ h ↦ hκs (hω h)
  have hAnt := hasInjectionIn_antichains_of_countable_power hs hsc hωs
    (hasInjectionIn_funsIn_cardSuccIn hGCH hκ hc hω hW (hasInjectionIn_of_subset hW hω)) P hccc
    (hasInjectionIn_cohenPoset_card hs hsc hωs)
  have hF := funsIn_mem h1M (antichainsIn_mem P)
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_trans hF (funsIn_mem h1M hs) hs
    (hasInjectionIn_funsIn_of_codomain h1M (antichainsIn_mem P) hs hAnt)
    (hasInjectionIn_funsIn_cardSuccIn hGCH hκ hc hω h1M (hasInjectionIn_of_subset h1M h1))
  rw [ccc_aleph1In_eq M P hccc hG]
  exact hasInjectionIn_trans (powersetIn_mem (hsub h1M)) (hsub hF) (hsub hs)
    (ccc_powersetIn_injects_funsIn_antichains M P hG h1M) ⟨f, hsub hf, hfi⟩

/-- After adding `κ⁺` Cohen reals to a model of GCH, for an uncountable cardinal `κ`, the
extension splits with supports over the ground model. -/
theorem cohenPoset_cardSucc_splittingOver (M : CTM.{u}) (hGCH : GCHIn M.carrier) {κ : ZFSet.{u}}
    (hκ : κ ∈ M.carrier) (hc : IsCardinalIn M.carrier κ) (h1 : aleph1In M.carrier ⊆ κ)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (cardSuccIn M.carrier κ) (cardSuccIn_mem hκ)) G) :
    SplittingOver M.carrier (M.extend _ hG).carrier := by
  have h1' : aleph1In (M.extend _ hG).carrier ∈ (M.extend _ hG).carrier := aleph1In_mem
  exact cohenPoset_splittingOver M _ hG (hasInjectionIn_trans (powersetIn_mem omega_mem)
    (powersetIn_mem h1') (subset_genericExtension _ hG.one_mem (cardSuccIn_mem hκ))
    (hasInjectionIn_powersetIn_of_hasInjectionIn omega_mem h1'
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))
    (cohenPoset_cardSucc_powerAleph1 M hGCH hκ hc h1 hG))

/-- **Model 3 with splitting reals with supports.** Adding one Cohen real and then `ℵ_{ω+1}` Cohen
reals to a constructible model gives the known values of the model with `𝔠 = 2 ^ ℵ₁ = ℵ_{ω+1}`,
together with `𝔠` splitting reals with countable supports. -/
theorem exists_ctm_cohen_alephOmega_splitting :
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
      ExistsBinarySouslinTreeIn M.carrier ∧
      ClubGuessingStarIn M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      ¬ PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      ¬ MartinAxiomSigmaCentredIn M.carrier ∧
      ¬ MartinAxiomAleph1In M.carrier ∧
      ExistsNSVTowerIn M.carrier ∧
      ¬ DominatingNumberEqAleph1In M.carrier ∧
      ¬ MeagreCoveringEqAleph1In M.carrier ∧
      MeagreUniformityEqAleph1In M.carrier ∧
      ExistsLuzinSetIn M.carrier ∧
      ¬ ExistsSierpinskiSetIn M.carrier ∧
      SupportedSplittingIn M.carrier := by
  obtain ⟨M₀, _, hGCH₀, hDS₀, hD₀⟩ := exists_ctm_constructible.{u}
  have : TransitiveModel M₀.carrier := M₀.model
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH₀
  have hClub₀ : ClubGuessingStarIn M₀.carrier := diamondStarIn_implies_clubGuessingStarIn hDS₀
  obtain ⟨S₀, hS₀M, hS₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD₀
  obtain ⟨B₀, hB₀M, hB₀⟩ := exists_incOmega1Tower_of_ch hCH₀
  have h1NatM : zfNat.{u} 1 ∈ M₀.carrier :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let pos1 := cohenPoset M₀.carrier (zfNat 1) h1NatM
  have hCCC1 : HasCCC M₀.carrier pos1 := cohenPoset_hasCCC h1NatM
  obtain ⟨Gc, hGc, _⟩ := exists_generic M₀ pos1 pos1.one_mem_P
  let M₁ := M₀.extend pos1 hGc
  have : TransitiveModel M₁.carrier := M₁.model
  have hSub01 : M₀.carrier ⊆ M₁.carrier := subset_genericExtension pos1 hGc.one_mem
  have hGCH₁ : GCHIn M₁.carrier :=
    countable_forcing_preserves_gchIn M₀ pos1
      (isCountableIn_cohenPoset_of_isCountableIn h1NatM
        (isCountableIn_of_isFiniteIn h1NatM (isFiniteIn_zfNat 1))) hGc hGCH₀
  have hCH₁ : CHIn M₁.carrier := gchIn_implies_chIn hGCH₁
  have hClub₁ : ClubGuessingStarIn M₁.carrier :=
    cohenPoset_preserves_clubGuessingStarIn M₀ h1NatM hGc hClub₀
  have hS₁ : IsBinarySouslinTreeIn M₁.carrier S₀ :=
    cohenPoset_preserves_binarySouslinTree M₀ h1NatM hGc hS₀M hS₀
  obtain ⟨T₁, hT₁M, hT₁⟩ := chIn_implies_towerNumberEqAleph1In hCH₁
  obtain ⟨A, hAM₁, hATower₁, hAEq⟩ := exists_cohen_intersected_tower M₀ hB₀M hB₀ hGc
  have hω₁ : alephOmegaIn M₁.carrier ∈ M₁.carrier := alephOmegaIn_mem
  have hωc : IsCardinalIn M₁.carrier (alephOmegaIn M₁.carrier) := isCardinalIn_alephOmegaIn
  have h1ω : aleph1In M₁.carrier ⊆ alephOmegaIn M₁.carrier := alephNatIn_subset_alephOmegaIn 1
  have hκ : cardSuccIn M₁.carrier (alephOmegaIn M₁.carrier) ∈ M₁.carrier := cardSuccIn_mem hω₁
  have hωκ : alephOmegaIn M₁.carrier ⊆ cardSuccIn M₁.carrier (alephOmegaIn M₁.carrier) :=
    fun _ h ↦ (isOrdinal_cardSuccIn hω₁).isTransitive _
      (mem_cardSuccIn_of_isOrdinal hω₁ hωc.1) h
  have h1κ := h1ω.trans hωκ
  have hnot : ¬ HasInjectionIn M₁.carrier (cardSuccIn M₁.carrier (alephOmegaIn M₁.carrier))
      (aleph1In M₁.carrier) := fun h ↦ not_hasInjectionIn_cardSuccIn hω₁
    (hasInjectionIn_trans hκ aleph1In_mem hω₁ h (hasInjectionIn_of_subset aleph1In_mem h1ω))
  let pos2 := cohenPoset M₁.carrier (cardSuccIn M₁.carrier (alephOmegaIn M₁.carrier)) hκ
  have hCCC2 : HasCCC M₁.carrier pos2 := cohenPoset_hasCCC hκ
  obtain ⟨G, hG, _⟩ := exists_generic M₁ pos2 pos2.one_mem_P
  let M₂ := M₁.extend pos2 hG
  have : TransitiveModel M₂.carrier := M₂.model
  have hSub12 : M₁.carrier ⊆ M₂.carrier := subset_genericExtension pos2 hG.one_mem
  have h1Eq12 : aleph1In M₂.carrier = aleph1In M₁.carrier := ccc_aleph1In_eq M₁ pos2 hCCC2 hG
  have hR : powersetIn M₂.carrier ZFSet.omega ∈ M₂.carrier := powersetIn_mem omega_mem
  have hκR := cohenPoset_hasInjectionIn_powersetIn_omega M₁ hκ hG
  have hAω : alephOmegaIn M₂.carrier ∈ M₂.carrier := alephOmegaIn_mem
  have hGeAω : ContinuumGeAlephOmegaIn M₂.carrier := by
    refine hasInjectionIn_trans hAω (hSub12 hκ) hR ?_ hκR
    rw [ccc_alephOmegaIn_eq M₁ pos2 hCCC2 hG]
    exact hasInjectionIn_of_subset (hSub12 hω₁) hωκ
  have hGt2 : ContinuumGtAleph2In M₂.carrier := fun h ↦
    not_hasInjectionIn_cardSuccIn (M := M₂.carrier) aleph2In_mem
      (hasInjectionIn_trans aleph3In_mem hAω aleph2In_mem
        (hasInjectionIn_of_subset aleph3In_mem (alephNatIn_subset_alephOmegaIn 3))
        (hasInjectionIn_trans hAω hR aleph2In_mem hGeAω h))
  have hPowGe : PowerContinuumGeAlephOmegaIn M₂.carrier :=
    hasInjectionIn_trans hAω hR (powersetIn_mem hR) hGeAω (hasInjectionIn_self_powersetIn hR)
  have hP1 : PowerAleph1EqContinuumIn M₂.carrier :=
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) (hSub12 hκ) hR
      (cohenPoset_cardSucc_powerAleph1 M₁ hGCH₁ hω₁ hωc h1ω hG) hκR
  have hNotCH := continuumGeAlephOmegaIn_implies_not_chIn hGeAω
  have hNotC2 := continuumGeAlephOmegaIn_implies_not_continuumEqAleph2In hGeAω
  have hB1 := cohenPoset_preserves_boundingNumberEqAleph1 M₁ hCH₁ hκ hG
  have hT1₂ : TowerNumberEqAleph1In M₂.carrier :=
    ⟨T₁, hSub12 hT₁M, cohenPoset_preserves_omega1_tower M₁ hκ hG hT₁M hT₁⟩
  have hNotTC := not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hNotCH hT1₂
  have hST : ExistsBinarySouslinTreeIn M₂.carrier :=
    ⟨S₀, hSub12 (hSub01 hS₀M),
      cohenPoset_preserves_binarySouslinTree M₁ hκ hG (hSub01 hS₀M) hS₁⟩
  have hClub : ClubGuessingStarIn M₂.carrier :=
    cohenPoset_preserves_clubGuessingStarIn M₁ hκ hG hClub₁
  have hS1 := cohenPoset_preserves_splitting_aleph1 M₁ hCH₁ hκ hG
  have hNotPC : ¬ PseudoIntersectionNumberEqContinuumIn M₂.carrier :=
    fun hPC => hNotTC (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn hPC)
  have hcov := cohenPoset_not_meagreCoveringEqAleph1In M₁ hκ hnot hG
  have hNSV : ExistsNSVTowerIn M₂.carrier := by
    have hATower₂ : IsIncOmega1TowerIn M₂.carrier A := by
      refine ⟨⟨fun pr hpr => ?_, fun α hα => hATower₁.1.2 α (h1Eq12 ▸ hα)⟩,
        fun α hα => hATower₁.2.1 α (h1Eq12 ▸ hα),
        fun α hα β hβ => hATower₁.2.2 α (h1Eq12 ▸ hα) β (h1Eq12 ▸ hβ)⟩
      obtain ⟨α, hα, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hATower₁.1.1 hpr)
      obtain ⟨haM₁,
        haSub⟩ := (TransitiveModel.mem_powersetIn (M := M₁.carrier) TransitiveModel.omega_mem).mp ha
      exact ZFSet.pair_mem_prod.mpr ⟨h1Eq12.symm ▸ hα,
        (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr ⟨hSub12 haM₁, haSub⟩⟩
    refine ⟨A, hSub12 hAM₁, hATower₂, fun C hCM₂ hCClub => ?_⟩
    obtain ⟨C₁, hC₁M₁, hC₁Club,
      hC₁Sub⟩ := ccc_club_contains_ground_club M₁ pos2 hCCC2 hG hCM₂ hCClub
    obtain ⟨C₀, hC₀M₀, hC₀Club,
      hC₀Sub⟩ := ccc_club_contains_ground_club M₀ pos1 hCCC1 hGc hC₁M₁ hC₁Club
    have hCCC₀ := cohenPoset_one_nsvPoset_hasCCC M₀ hB₀M hB₀ hGc hAM₁ hAEq hC₀M₀ hC₀Club
    have hPres := cohenPoset_preserves_hasCCC M₁ hκ hG
      (nsvPoset M₁.carrier A C₀ hAM₁ (hSub01 hC₀M₀)) hCCC₀
    have hPEq : nsvPosetP M₂.carrier A C₀ = nsvPosetP M₁.carrier A C₀ :=
      nsvPosetP_eq_of_aleph1_eq hSub12 h1Eq12 (hSub01 hC₀M₀)
    have hCCC₀₂ : HasCCC M₂.carrier
        (nsvPoset M₂.carrier A C₀ (hSub12 hAM₁) (hSub12 (hSub01 hC₀M₀))) := by
      intro X hXM hXAnti
      refine hPres X hXM ⟨fun p hp => by
          change p ∈ nsvPosetP M₁.carrier A C₀; rw [← hPEq]; exact hXAnti.1 hp, ?_⟩
      intro p hp q hq hne hComp
      obtain ⟨w, hwP, hwp, hwq⟩ := hComp
      have hp1 : p ∈ nsvPosetP M₁.carrier A C₀ := hPEq ▸ hXAnti.1 hp
      have hq1 : q ∈ nsvPosetP M₁.carrier A C₀ := hPEq ▸ hXAnti.1 hq
      have hw1 : w ∈ nsvPosetP M₁.carrier A C₀ := hwP
      obtain ⟨Fp0, _, Fp1, _, hpEq, _⟩ := (mem_nsvPoset_P hAM₁ (hSub01 hC₀M₀)).mp hp1
      obtain ⟨Fq0, _, Fq1, _, hqEq, _⟩ := (mem_nsvPoset_P hAM₁ (hSub01 hC₀M₀)).mp hq1
      obtain ⟨Fw0, _, Fw1, _, hwEq, _⟩ := (mem_nsvPoset_P hAM₁ (hSub01 hC₀M₀)).mp hw1
      have h1 := (nsvPoset_le_iff hAM₁ (hSub01 hC₀M₀) (hwEq ▸ hw1) (hpEq ▸ hp1)).mp
        (hwEq ▸ hpEq ▸ hwp)
      have h2 := (nsvPoset_le_iff hAM₁ (hSub01 hC₀M₀) (hwEq ▸ hw1) (hqEq ▸ hq1)).mp
        (hwEq ▸ hqEq ▸ hwq)
      have hw2 : ZFSet.pair Fw0 Fw1 ∈ nsvPosetP M₂.carrier A C₀ := by
        rw [hPEq, ← hwEq]; exact hw1
      have hle1 : (nsvPoset M₂.carrier A C₀ (hSub12 hAM₁) (hSub12 (hSub01 hC₀M₀))).Le
          (ZFSet.pair Fw0 Fw1) p := by
        rw [hpEq]
        exact (nsvPoset_le_iff (hSub12 hAM₁) (hSub12 (hSub01 hC₀M₀)) hw2
          (hpEq ▸ hXAnti.1 hp)).mpr h1
      have hle2 : (nsvPoset M₂.carrier A C₀ (hSub12 hAM₁) (hSub12 (hSub01 hC₀M₀))).Le
          (ZFSet.pair Fw0 Fw1) q := by
        rw [hqEq]
        exact (nsvPoset_le_iff (hSub12 hAM₁) (hSub12 (hSub01 hC₀M₀)) hw2
          (hqEq ▸ hXAnti.1 hq)).mpr h2
      exact hXAnti.2 p hp q hq hne ⟨ZFSet.pair Fw0 Fw1, hw2, hle1, hle2⟩
    exact nsvPoset_hasCCC_of_subset (hSub12 hAM₁) (hSub12 (hSub01 hC₀M₀)) hCM₂
      (fun x hx => hC₁Sub (hC₀Sub hx)) hCCC₀₂
  exact ⟨M₂, hNotCH, hNotC2, hGt2, hGeAω, hPowGe, hP1, hB1, hT1₂, hNotTC,
    fun hD => hNotCH (diamondIn_implies_chIn hD), hST, hClub, hS1, hNotPC,
    fun hMA => hNotPC (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hMA),
    fun hMA => martinAxiomAleph1In_implies_not_splittingNumberEqAleph1In hMA hS1,
    hNSV,
    fun h ↦ hcov (dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In h), hcov,
    cohenPoset_meagreUniformityEqAleph1In M₁ hκ h1κ hG,
    cohenPoset_existsLuzinSetIn M₁ hκ h1κ hG,
    cohenPoset_not_existsSierpinskiSetIn M₁ hκ hnot hG,
    (cohenPoset_cardSucc_splittingOver M₁ hGCH₁ hω₁ hωc h1ω hG).supportedSplittingIn⟩

end TopologyByExample.Forcing.SplittingCompacta
