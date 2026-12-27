/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.ModelProfiles
public import TopologyByExample.Forcing.Internal.FiniteSubsets
public import TopologyByExample.Forcing.Logic.CountableModels
public import TopologyByExample.Forcing.NSVTower.ChainCondition
public import TopologyByExample.Forcing.NSVTower.CohenTower
public import TopologyByExample.Forcing.NSVTower.Conditions
public import TopologyByExample.Forcing.NSVTower.Product
public import TopologyByExample.Forcing.Preservation.CCCClubs

/-!
# A model with an NSV tower

A countable transitive model of ZFC and Martin's axiom for `ℵ₁` dense sets which has an NSV tower.
So ZFC does not refute the existence of such a tower.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section Model6NSV

/-- Model 6 (Nyikos–Soukup–Veličković 1995, Theorem 0.6):
there exists a countable transitive model `M₆` of ZFC satisfying `MA(ℵ₁)`, `𝔠 = ℵ₂`,
`2^{ℵ₁} = 𝔠`, `¬ CH`, `𝔟 > ℵ₁`, `𝔱 = 𝔠 > ℵ₁`, no Souslin tree, `¬ ♣*`, and the existence
of an NSV tower (`ExistsNSVTowerIn M₆.carrier`).

Constructed in three ccc forcing steps over a constructible CTM `M₀ ⊨ GCH`:
1. Add one Cohen real `c` via `Add(ω, 1)`, obtaining `M₁ = M₀[c]` and the intersected tower
   `A(α) = B(α) ∩ c`.
2. Force with the finite-support ccc product `ℚ = nsvProdPoset M₀ M₁` of `ω`-many copies of
   `nsvPoset M₁ A C₀` across all ground-model clubs `C₀ ∈ clubsIn M₀`, obtaining `M₂ = M₁[H]`
   in which `2^{ℵ₁} = ℵ₂` still holds and every `nsvPoset M₁ A C₀` is `σ`-centred.
3. Force with the length-`ω₂` Solovay–Tennenbaum finite-support ccc iteration over `M₂`,
   obtaining `M₆ = M₂[K] ⊨ MA(ℵ₁) + 𝔠 = ℵ₂ + 2^{ℵ₁} = 𝔠`. By three applications of
   `ccc_club_contains_ground_club`, every club `C ∈ M₆` contains a ground-model club `C₀ ∈ M₀`,
   so `nsvPoset M₆ A C` inherits ccc from the `σ`-centred poset `nsvPoset M₆ A C₀`. -/
theorem exists_ctm_model6_nsv_ma_aleph1 :
    ∃ M₆ : CTM.{u},
      MartinAxiomAleph1In M₆.carrier ∧
      ContinuumEqAleph2In M₆.carrier ∧
      PowerAleph1EqContinuumIn M₆.carrier ∧
      ¬ CHIn M₆.carrier ∧
      ¬ BoundingNumberEqAleph1In M₆.carrier ∧
      ¬ TowerNumberEqAleph1In M₆.carrier ∧
      TowerNumberEqContinuumIn M₆.carrier ∧
      ¬ ExistsBinarySouslinTreeIn M₆.carrier ∧
      ¬ ClubGuessingStarIn M₆.carrier ∧
      ExistsNSVTowerIn M₆.carrier := by
  -- Step 0: Constructible ground model `M₀ ⊨ GCH` with an increasing `ω₁`-tower `B`.
  obtain ⟨M₀, _, hGCH₀, _⟩ := exists_ctm_constructible.{u}
  have : TransitiveModel M₀.carrier := M₀.model
  obtain ⟨B, hBM₀, hBTower₀⟩ := exists_incOmega1Tower_of_ch (gchIn_implies_chIn hGCH₀)
  -- Step 1: Add one Cohen real `c` to obtain `M₁ = M₀[c]` and `A(α) = B(α) ∩ c`.
  have h1NatM : zfNat.{u} 1 ∈ M₀.carrier :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let poset_c := cohenPoset M₀.carrier (zfNat 1) h1NatM
  have hCCC_c : HasCCC M₀.carrier poset_c := cohenPoset_hasCCC h1NatM
  have hcInj : HasInjectionIn M₀.carrier poset_c.P (aleph2In M₀.carrier) :=
    hasInjectionIn_trans poset_c.P_mem TransitiveModel.omega_mem aleph2In_mem
      (cohenPoset_one_isCountableIn (M := M₀.carrier))
      (hasInjectionIn_of_subset TransitiveModel.omega_mem (omega_subset_alephNatIn 2))
  obtain ⟨Gc, hGc, _⟩ := exists_generic M₀ poset_c poset_c.one_mem_P
  let M₁ := M₀.extend poset_c hGc
  have : TransitiveModel M₁.carrier := M₁.model
  have hSub01 : M₀.carrier ⊆ M₁.carrier := subset_genericExtension poset_c hGc.one_mem
  have h1Eq01 : aleph1In M₁.carrier = aleph1In M₀.carrier :=
    ccc_aleph1In_eq M₀ poset_c hCCC_c hGc
  have h2Eq01 : aleph2In M₁.carrier = aleph2In M₀.carrier :=
    ccc_aleph2In_eq M₀ poset_c hCCC_c hGc
  have hPow1To2_1 : HasInjectionIn M₁.carrier
      (TransitiveModel.powersetIn M₁.carrier (aleph1In M₁.carrier)) (aleph2In M₁.carrier) :=
    (ccc_aleph2_poset_cardinal_bounds M₀ poset_c hCCC_c hcInj hGCH₀ hGc).2.1
  obtain ⟨A, hAM₁, hATower₁, hAEq⟩ := exists_cohen_intersected_tower M₀ hBM₀ hBTower₀ hGc
  let c := cohenReal1 M₀ hGc
  have hcM₁ : c ∈ M₁.carrier := cohenReal1_mem M₀ hGc
  have hcSub : c ⊆ ZFSet.omega := fun n hn => ((mem_cohenReal1_iff M₀ hGc).mp hn).1
  -- Step 2: Force with the ccc product `ℚ = nsvProdPoset M₀ M₁` of size `≤ ℵ₂`.
  let Q := nsvProdPoset M₀.carrier M₁.carrier hSub01 hBM₀ hcM₁
  have hCCC_Q : HasCCC M₁.carrier Q := nsvProdPoset_hasCCC M₀ hBM₀ hBTower₀ hGc
  have hQInj : HasInjectionIn M₁.carrier Q.P (aleph2In M₁.carrier) :=
    hasInjectionIn_nsvProdPoset_aleph2 hSub01 hGCH₀ h2Eq01 hBM₀ hcM₁
  obtain ⟨H, hH, _⟩ := exists_generic M₁ Q Q.one_mem_P
  let M₂ := M₁.extend Q hH
  have : TransitiveModel M₂.carrier := M₂.model
  have hSub12 : M₁.carrier ⊆ M₂.carrier := subset_genericExtension Q hH.one_mem
  have h1Eq12 : aleph1In M₂.carrier = aleph1In M₁.carrier := ccc_aleph1In_eq M₁ Q hCCC_Q hH
  have hPow1To2_2 : HasInjectionIn M₂.carrier
      (TransitiveModel.powersetIn M₂.carrier (aleph1In M₂.carrier)) (aleph2In M₂.carrier) :=
    (ccc_aleph2_poset_pow1To2_of_pow1To2 M₁ Q hCCC_Q hQInj hPow1To2_1 hH).2
  -- Step 3: Solovay–Tennenbaum length-`ω₂` finite-support ccc iteration over `M₂`.
  obtain ⟨book, hBookM, hBookFunc, hBookHit⟩ :=
    exists_fsBookkeeping_of_pow1To2 (M := M₂.carrier) hPow1To2_2
  let P₂ := fsIterPoset M₂.carrier book hBookM hBookFunc (aleph2In M₂.carrier)
    (ZFSet.mem_insert _ _)
  have hCCC₂ : HasCCC M₂.carrier P₂ :=
    fsIter_hasCCC M₂ hBookM hBookFunc (aleph2In M₂.carrier) (ZFSet.mem_insert _ _)
  have hP₂Inj : HasInjectionIn M₂.carrier P₂.P (aleph2In M₂.carrier) :=
    hasInjectionIn_fsDomain_aleph2 (M := M₂.carrier)
  obtain ⟨K, hK, _⟩ := exists_generic M₂ P₂ P₂.one_mem_P
  let M₆ := M₂.extend P₂ hK
  have : TransitiveModel M₆.carrier := M₆.model
  have hSub26 : M₂.carrier ⊆ M₆.carrier := subset_genericExtension P₂ hK.one_mem
  have h1Eq26 : aleph1In M₆.carrier = aleph1In M₂.carrier := ccc_aleph1In_eq M₂ P₂ hCCC₂ hK
  obtain ⟨hPowWTo2, hPow1To2⟩ :=
    ccc_aleph2_poset_pow1To2_of_pow1To2 M₂ P₂ hCCC₂ hP₂Inj hPow1To2_2 hK
  -- Verify all Model 6 properties.
  have hMA : MartinAxiomAleph1In M₆.carrier :=
    fsIter_satisfies_MA_aleph1 M₂ hBookM hBookFunc hBookHit hK
  have hNotB1 : ¬ BoundingNumberEqAleph1In M₆.carrier :=
    martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In hMA
  have hNotT1 : ¬ TowerNumberEqAleph1In M₆.carrier :=
    martinAxiomAleph1In_implies_not_towerNumberEqAleph1In hMA
  have hNotST : ¬ ExistsBinarySouslinTreeIn M₆.carrier :=
    martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn hMA
  have hNotClub : ¬ ClubGuessingStarIn M₆.carrier :=
    martinAxiomAleph1In_implies_not_clubGuessingStarIn hMA
  have hNotCH : ¬ CHIn M₆.carrier := fun hCH => hNotT1 (chIn_implies_towerNumberEqAleph1In hCH)
  have h2ToPowW : HasInjectionIn M₆.carrier (aleph2In M₆.carrier)
      (TransitiveModel.powersetIn M₆.carrier ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph1In_mem hNotCH
  have hC2 : ContinuumEqAleph2In M₆.carrier := ⟨h2ToPowW, hPowWTo2⟩
  have hP1 : PowerAleph1EqContinuumIn M₆.carrier :=
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hPow1To2 h2ToPowW
  have hTC : TowerNumberEqContinuumIn M₆.carrier :=
    towerNumberEqContinuumIn_of_not_aleph1_and_le_aleph2 hNotT1 hPowWTo2
  have hSub16 : M₁.carrier ⊆ M₆.carrier := fun _ hx => hSub26 (hSub12 hx)
  have h1Eq16 : aleph1In M₆.carrier = aleph1In M₁.carrier := h1Eq26.trans h1Eq12
  have hAM₆ : A ∈ M₆.carrier := hSub16 hAM₁
  have hATower₆ : IsIncOmega1TowerIn M₆.carrier A := by
    refine ⟨⟨fun pr hpr => ?_, fun α hα => hATower₁.1.2 α (h1Eq16 ▸ hα)⟩,
      fun α hα => hATower₁.2.1 α (h1Eq16 ▸ hα),
      fun α hα β hβ => hATower₁.2.2 α (h1Eq16 ▸ hα) β (h1Eq16 ▸ hβ)⟩
    obtain ⟨α, hα, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hATower₁.1.1 hpr)
    obtain ⟨haM₁, haSub⟩ :=
      (TransitiveModel.mem_powersetIn (M := M₁.carrier) TransitiveModel.omega_mem).mp ha
    exact ZFSet.pair_mem_prod.mpr ⟨h1Eq16.symm ▸ hα,
      (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr ⟨hSub16 haM₁, haSub⟩⟩
  have hNSV : ExistsNSVTowerIn M₆.carrier := by
    refine ⟨A, hAM₆, hATower₆, fun C hCM₆ hClub₆ => ?_⟩
    obtain ⟨C₂, hC₂M₂, hClub₂, hC₂Sub⟩ :=
      ccc_club_contains_ground_club M₂ P₂ hCCC₂ hK hCM₆ hClub₆
    obtain ⟨C₁, hC₁M₁, hClub₁, hC₁Sub⟩ :=
      ccc_club_contains_ground_club M₁ Q hCCC_Q hH hC₂M₂ hClub₂
    obtain ⟨C₀, hC₀M₀, hClub₀, hC₀Sub⟩ :=
      ccc_club_contains_ground_club M₀ poset_c hCCC_c hGc hC₁M₁ hClub₁
    have hC₀In : C₀ ∈ clubsIn M₀.carrier := mem_clubsIn.mpr ⟨hC₀M₀, hClub₀⟩
    obtain ⟨XSeq, hXSeqM₂, hSep⟩ :=
      nsvProdPoset_generic_separates M₁ hSub01 h1Eq01 hBM₀ hcM₁ hcSub hAM₁ hAEq hH hC₀In
    have hC₀M₁ : C₀ ∈ M₁.carrier := hSub01 hC₀M₀
    have hC₀M₆ : C₀ ∈ M₆.carrier := hSub16 hC₀M₁
    have hPEq : nsvPosetP M₆.carrier A C₀ = nsvPosetP M₁.carrier A C₀ :=
      nsvPosetP_eq_of_aleph1_eq hSub16 h1Eq16 hC₀M₁
    have hCCC₀ : HasCCC M₆.carrier (nsvPoset M₆.carrier A C₀ hAM₆ hC₀M₆) :=
      nsvIsSigmaCentredIn_implies_hasCCC
        (nsvPoset_isSigmaCentredIn_of_separating_seq hAM₆ hC₀M₆ (hSub26 hXSeqM₂)
          fun F₀ F₁ hF => hSep F₀ F₁ (hPEq ▸ hF))
    exact nsvPoset_hasCCC_of_subset hAM₆ hC₀M₆ hCM₆
      (fun x hx => hC₂Sub (hC₁Sub (hC₀Sub hx))) hCCC₀
  exact ⟨M₆, hMA, hC2, hP1, hNotCH, hNotB1, hNotT1, hTC, hNotST, hNotClub, hNSV⟩

/-- Relative consistency of `ExistsNSVTowerIn` with ZFC (expressed via `existsNSVTowerSentence`). -/
theorem not_provable_zfc_not_existsNSVTower :
    ¬ Provable zfcTheory (.not existsNSVTowerSentence) := by
  apply not_provable_zfc_not_of_ctm
  obtain ⟨M, _, _, _, _, _, _, _, _, _, hNSV⟩ := exists_ctm_model6_nsv_ma_aleph1.{0}
  exact ⟨M, satisfies_existsNSVTowerSentence.mpr hNSV⟩

end Model6NSV

end TopologyByExample.Forcing
