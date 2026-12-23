/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingCompacta.RandomOver
public import TopologyByExample.Forcing.RandomExtension.Borel
public import TopologyByExample.Forcing.RandomSouslin.Bounding.Models
import all TopologyByExample.Forcing.RandomExtension.Model
import all TopologyByExample.Forcing.RandomExtension.Borel
import all TopologyByExample.Forcing.RandomSouslin.Models
import all TopologyByExample.Forcing.RandomSouslin.Bounding.Models
import TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import TopologyByExample.Forcing.Examples.ModelProfiles
import TopologyByExample.Forcing.RandomExtension.Bounding
import TopologyByExample.Forcing.RandomExtension.Splitting
import TopologyByExample.Forcing.RandomSouslin.StrongLimit

/-!
# Random models with splitting reals with supports

For the models obtained by adding random reals, this file states in one theorem the known values
of the cardinal invariants together with the existence of `𝔠` splitting reals with countable
supports. The constructions are those of the theorems without the last property. The one for Model 9
is adapted from a file written by Gemini (Google's AI model), working under the direction of
David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingCompacta

open TransitiveModel CanjarIteration BorelIn

/-- The random extension of a ground model, with every value that the ground determines
and the assumption on supports. -/
theorem exists_random_extension_splitting (M : CTM.{u})
    (hc : HasInjectionIn M.carrier (powersetIn M.carrier ZFSet.omega) (aleph2In M.carrier))
    (hS : ExistsBinarySouslinTreeIn M.carrier) :
    ∃ N : CTM.{u}, RandomProfile N ∧
      (BoundingNumberEqAleph1In N.carrier ↔ BoundingNumberEqAleph1In M.carrier) ∧
      (DominatingNumberEqAleph1In N.carrier ↔ DominatingNumberEqAleph1In M.carrier) ∧
      (PowerAleph1EqContinuumIn N.carrier ↔
        HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
          (aleph2In M.carrier)) ∧
      SupportedSplittingIn N.carrier := by
  obtain ⟨G, hG, -⟩ := exists_generic M (randomAleph2 M) (randomAleph2 M).one_mem_P
  exact ⟨M.extend _ hG, randomAleph2_profile M hG hc hS,
    randomPoset_boundingNumberEqAleph1In_iff M _ _ hG,
    randomPoset_dominatingNumberEqAleph1In_iff M _ _ hG, randomAleph2_power_iff M hG hc,
    randomPoset_aleph2_supportedSplittingIn M hG (randomAleph2_continuum M hG hc)⟩

/-- Random reals over a model of `ℵ₁ < 𝔟`, with `2^ℵ₁ = 𝔠`. -/
theorem exists_ctm_random_over_large_bounding_splitting :
    ∃ N : CTM.{u}, RandomProfile N ∧ ¬ BoundingNumberEqAleph1In N.carrier ∧
      ¬ DominatingNumberEqAleph1In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      SupportedSplittingIn N.carrier := by
  obtain ⟨M, hS, -, -, hc, hp, -, -, hb, -⟩ := exists_ctm_model7a_st_ma_sigma_centred.{u}
  obtain ⟨N, hN, hbN, hdN, hpN, hL⟩ := exists_random_extension_splitting M hc.2 hS
  exact ⟨N, hN, fun h ↦ hb (hbN.mp h),
    fun h ↦ hb (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In (hdN.mp h)),
    hpN.mpr ((power_iff_of_continuum hc).mpr hp), hL⟩

/-- Random reals over a model of `ℵ₁ < 𝔟`, with `2^ℵ₁ > 𝔠`. -/
theorem exists_ctm_random_over_large_bounding_large_power_splitting :
    ∃ N : CTM.{u}, RandomProfile N ∧ ¬ BoundingNumberEqAleph1In N.carrier ∧
      ¬ DominatingNumberEqAleph1In N.carrier ∧ ¬ PowerAleph1EqContinuumIn N.carrier ∧
      SupportedSplittingIn N.carrier := by
  obtain ⟨M, hS, -, hb, hc, -, hp, -⟩ := exists_ctm_model7b_st_not_s1_large_2aleph1.{u}
  obtain ⟨N, hN, hbN, hdN, hpN, hL⟩ := exists_random_extension_splitting M hc.2 hS
  exact ⟨N, hN, fun h ↦ hb (hbN.mp h),
    fun h ↦ hb (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In (hdN.mp h)),
    fun h ↦ hp ((power_iff_of_continuum hc).mp (hpN.mp h)), hL⟩

/-- Random reals over the Cohen model: `𝔟 = ℵ₁ < 𝔡`, with `2^ℵ₁ = 𝔠`. -/
theorem exists_ctm_random_over_cohen_splitting :
    ∃ N : CTM.{u}, RandomProfile N ∧ BoundingNumberEqAleph1In N.carrier ∧
      ¬ DominatingNumberEqAleph1In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      SupportedSplittingIn N.carrier := by
  obtain ⟨M, -, hc, hp, -, -, hS, hb, hd, -⟩ := exists_ctm_model2_cohen_cichon_profile.{u}
  obtain ⟨N, hN, hbN, hdN, hpN, hL⟩ := exists_random_extension_splitting M hc.2 hS
  exact ⟨N, hN, hbN.mpr hb, fun h ↦ hd (hdN.mp h),
    hpN.mpr ((power_iff_of_continuum hc).mpr hp), hL⟩

/-- Random reals over a model of CH: `𝔡 = ℵ₁`, with `2^ℵ₁ > 𝔠`. -/
theorem exists_ctm_random_over_ch_large_power_splitting :
    ∃ N : CTM.{u}, RandomProfile N ∧ BoundingNumberEqAleph1In N.carrier ∧
      DominatingNumberEqAleph1In N.carrier ∧ ¬ PowerAleph1EqContinuumIn N.carrier ∧
      SupportedSplittingIn N.carrier := by
  obtain ⟨M, hCH, hS, hp⟩ := exists_ctm_ch_large_power.{u}
  obtain ⟨N, hN, hbN, hdN, hpN, hL⟩ := exists_random_extension_splitting M (continuum_le_of_ch
    hCH) hS
  have hd := chIn_implies_dominatingNumberEqAleph1In hCH
  exact ⟨N, hN, hbN.mpr (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd),
    hdN.mpr hd, fun h ↦ hp (hpN.mp h), hL⟩

/-- Random reals over a model of GCH: `𝔡 = ℵ₁`, with `2^ℵ₁ = 𝔠`. -/
theorem exists_ctm_random_over_gch_splitting :
    ∃ N : CTM.{u}, RandomProfile N ∧ BoundingNumberEqAleph1In N.carrier ∧
      DominatingNumberEqAleph1In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      SupportedSplittingIn N.carrier := by
  obtain ⟨M, -, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨N, hN, hbN, hdN, hpN, hL⟩ := exists_random_extension_splitting M (continuum_le_of_ch hCH)
    (diamondIn_implies_existsBinarySouslinTreeIn hD)
  have hd := chIn_implies_dominatingNumberEqAleph1In hCH
  exact ⟨N, hN, hbN.mpr (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd),
    hdN.mpr hd, hpN.mpr (hGCH _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In), hL⟩

/-- Random reals over Cohen reals, starting with many subsets of `ω₁`: `𝔟 = ℵ₁ < 𝔡`,
with `2^ℵ₁ > 𝔠`. -/
theorem exists_ctm_random_over_cohen_large_power_splitting :
    ∃ N : CTM.{u}, RandomProfile N ∧ BoundingNumberEqAleph1In N.carrier ∧
      ¬ DominatingNumberEqAleph1In N.carrier ∧ ¬ PowerAleph1EqContinuumIn N.carrier ∧
      SupportedSplittingIn N.carrier := by
  obtain ⟨M, hCH, ⟨T, hT, hTS⟩, hp⟩ := exists_ctm_ch_large_power.{u}
  let P := cohenPoset M.carrier (aleph2In M.carrier) aleph2In_mem
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  let K := M.extend P hG
  obtain ⟨N, hN, hbN, hdN, hpN, hL⟩ := exists_random_extension_splitting K
    (cohenPoset_aleph2_continuumEqAleph2_of_ch M hCH hG).2
    ⟨T, subset_genericExtension P hG.one_mem hT,
      cohenPoset_preserves_binarySouslinTree M aleph2In_mem hG hT hTS⟩
  exact ⟨N, hN, hbN.mpr (cohenPoset_preserves_boundingNumberEqAleph1 M hCH aleph2In_mem hG),
    fun h ↦ cohenPoset_aleph2_not_dominatingNumberEqAleph1In M hG (hdN.mp h),
    fun h ↦ hp (power_le_of_extension M P hG
      (ccc_alephNatIn_eq M P (cohenPoset_hasCCC aleph2In_mem) hG) (hpN.mp h)), hL⟩

/-- **Model 9 (`L[Random(ω₂)]`) Extended Cichoń Profile**: Random forcing over `L` yields `¬ CH`,
`𝔠 = ℵ₂`, a binary Souslin tree, `𝔟 = 𝔡 = cov(ℳ) = ℵ₁`, a Sierpiński set, and `non(ℳ) > ℵ₁`,
no Luzin set. -/
theorem exists_ctm_model9_random_cichon_profile_splitting :
    ∃ M : CTM.{u},
      ¬ CHIn M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      DominatingNumberEqAleph1In M.carrier ∧
      MeagreCoveringEqAleph1In M.carrier ∧
      ¬ MeagreUniformityEqAleph1In M.carrier ∧
      ¬ ExistsLuzinSetIn M.carrier ∧
      ExistsSierpinskiSetIn M.carrier ∧
      SupportedSplittingIn M.carrier := by
  obtain ⟨M₀, _, hGCH, _, hD⟩ := exists_ctm_constructible.{u}
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  have hD1₀ : DominatingNumberEqAleph1In M₀.carrier := chIn_implies_dominatingNumberEqAleph1In hCH₀
  obtain ⟨S₀, hS₀M, hS₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
  let κ := aleph2In M₀.carrier
  have hκM : κ ∈ M₀.carrier := aleph2In_mem
  have hωκ : ZFSet.omega.{u} ⊆ κ := omega_subset_alephNatIn 2
  have h1Sub : aleph1In M₀.carrier ⊆ κ := fun _ hx =>
    isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hx
  let poset := randomPoset M₀.carrier κ hκM hωκ
  have hccc : HasCCC M₀.carrier poset := randomPoset_hasCCC (M := M₀.carrier) hκM hωκ
  have hPInj : HasInjectionIn M₀.carrier poset.P (aleph2In M₀.carrier) :=
    randomPoset_P_inj_aleph2_of_gch (M := M₀.carrier) hGCH
  have hProdInj : HasInjectionIn M₀.carrier (ZFSet.prod κ ZFSet.omega.{u}) κ :=
    hasInjectionIn_infinite_ord_prod_omega hκM isOrdinal_aleph2In hωκ
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  let MG := (M₀.extend poset hG).carrier
  have h2Eq : aleph2In MG = aleph2In M₀.carrier := ccc_aleph2In_eq M₀ poset hccc hG
  have hRealsGe : HasInjectionIn MG (aleph2In MG) (TransitiveModel.powersetIn MG ZFSet.omega.{u}) :=
    h2Eq.symm ▸ randomPoset_adds_kappa_reals M₀ hκM hωκ hProdInj hG
  obtain ⟨hRealsLe, hPow1Le, hNotPowGe⟩ :=
    ccc_aleph2_poset_cardinal_bounds M₀ poset hccc hPInj hGCH hG
  have hP1 : PowerAleph1EqContinuumIn MG :=
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hPow1Le hRealsGe
  have hC2 : ContinuumEqAleph2In MG := ⟨hRealsGe, hRealsLe⟩
  have hD1 : DominatingNumberEqAleph1In MG :=
    randomPoset_preserves_dominatingNumberEqAleph1 M₀ hκM hωκ hG hD1₀
  exact ⟨M₀.extend poset hG, continuumEqAleph2In_implies_not_chIn hC2, hC2, hP1, hNotPowGe,
    dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hD1,
    ⟨S₀, subset_genericExtension poset hG.one_mem hS₀M,
      randomPoset_preserves_binarySouslinTree M₀ hκM hωκ hG hS₀M hS₀⟩,
    dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hD1, hD1,
    dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hD1,
    randomPoset_not_meagreUniformityEqAleph1In M₀ hκM hωκ (fun _ h => h) hProdInj hG,
    randomPoset_not_existsLuzinSetIn M₀ hκM hωκ (fun _ h => h) hProdInj hG,
    randomPoset_existsSierpinskiSetIn M₀ hκM hωκ h1Sub hProdInj hG,
    randomPoset_aleph2_supportedSplittingIn M₀ hG hC2⟩

/-- Souslin's hypothesis holds in the model obtained by adding `ℵ₂` random reals to a model of
Martin's axiom, which has `𝔠 = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_random_over_martin_splitting :
    ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      SplittingNumberEqAleph1In N.carrier ∧ ¬ BoundingNumberEqAleph1In N.carrier ∧
      ¬ MeagreUniformityEqAleph1In N.carrier ∧ MeagreCoveringEqAleph1In N.carrier ∧
      ¬ BorelIn N.carrier ∧ ¬ ExistsQSetIn N.carrier ∧
      ¬ ExistsBinarySouslinTreeIn N.carrier ∧
      SupportedSplittingIn N.carrier := by
  obtain ⟨M, -, hc, -, -, -, hp, -, -, -, -, -, -, hMA⟩ := exists_ctm_model4_ma_aleph1_profile.{u}
  obtain ⟨G, hG, -⟩ := exists_generic M (randomAleph2 M) (randomAleph2 M).one_mem_P
  obtain ⟨h1, h2, h3, h4, h5, h6, h7⟩ := randomPoset_martinProfile M aleph2In_mem
    isOrdinal_aleph2In (omega_subset_alephNatIn 2) (fun _ h ↦ h) hMA hG
  exact ⟨M.extend (randomAleph2 M) hG, randomAleph2_continuum M hG hc.2,
    (randomAleph2_power_iff M hG hc.2).mpr (hasInjectionIn_trans (powersetIn_mem aleph1In_mem)
      (powersetIn_mem omega_mem) aleph2In_mem hp hc.2), h1, h2, h3, h4, h5, h6, h7,
    randomPoset_aleph2_supportedSplittingIn M hG (randomAleph2_continuum M hG hc.2)⟩

/-- Souslin's hypothesis holds in the model obtained by adding `κ` random reals to a model of
Martin's axiom, for a suitable cardinal `κ` of cofinality `ω₁`. It has `2^ℵ₁ > 𝔠`. -/
theorem exists_ctm_random_over_martin_large_power_splitting :
    ∃ N : CTM.{u}, ¬ PowerAleph1EqContinuumIn N.carrier ∧
      SplittingNumberEqAleph1In N.carrier ∧ ¬ BoundingNumberEqAleph1In N.carrier ∧
      ¬ MeagreUniformityEqAleph1In N.carrier ∧ MeagreCoveringEqAleph1In N.carrier ∧
      ¬ BorelIn N.carrier ∧ ¬ ExistsQSetIn N.carrier ∧
      ¬ ExistsBinarySouslinTreeIn N.carrier ∧
      SupportedSplittingIn N.carrier := by
  obtain ⟨M, -, -, -, -, -, -, -, -, -, -, -, -, hMA⟩ := exists_ctm_model4_ma_aleph1_profile.{u}
  obtain ⟨κ, hκ, hcard, h2, hF, hc, t, ht, htf, htd, htc, hts⟩ := exists_strong_limit M.carrier
  have hω : ZFSet.omega ⊆ κ := fun _ h ↦ h2 (omega_subset_alephNatIn 2 h)
  let P := randomPoset M.carrier κ hκ hω
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  obtain ⟨h3, h4, h5, h6, h7, h8, h9⟩ := randomPoset_martinProfile M hκ hcard.1 hω h2 hMA hG
  exact ⟨M.extend P hG, not_power_of_short_union M hκ hcard hω hF hc ht htf htd htc hts hG,
    h3, h4, h5, h6, h7, h8, h9,
    randomPoset_cardinal_supportedSplittingIn M hκ hcard h2 hω hF hc hG⟩

/-- There is a model with `𝔠 = 2^ℵ₁ = ℵ₂`, `𝔰 = 𝔟 = cov(ℳ) = ℵ₁`, `𝔡, non(ℳ) > ℵ₁`, no Souslin
trees and no uncountable `Q`-sets. -/
theorem exists_ctm_random_over_keeping_splitting :
    ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      RandomKeepingProfile N ∧
      SupportedSplittingIn N.carrier := by
  obtain ⟨M, ⟨B, hB, hinc, hu, hMA⟩, hb, hC, hc, hp⟩ := exists_ctm_keepingMartinAxiom.{u}
  obtain ⟨G, hG, -⟩ := exists_generic M (randomAleph2 M) (randomAleph2 M).one_mem_P
  exact ⟨M.extend (randomAleph2 M) hG, randomAleph2_continuum M hG hc.2,
    (randomAleph2_power_iff M hG hc.2).mpr hp, randomPoset_keepingProfile M aleph2In_mem
      isOrdinal_aleph2In (omega_subset_alephNatIn 2) (fun _ h ↦ h) hB hinc hu hMA hb hC hG,
    randomPoset_aleph2_supportedSplittingIn M hG (randomAleph2_continuum M hG hc.2)⟩

/-- There is a model with `2^ℵ₁ > 𝔠`, `𝔰 = 𝔟 = cov(ℳ) = ℵ₁`, `𝔡, non(ℳ) > ℵ₁` and no Souslin
trees. -/
theorem exists_ctm_random_over_keeping_large_power_splitting :
    ∃ N : CTM.{u}, ¬ PowerAleph1EqContinuumIn N.carrier ∧ RandomKeepingProfile N ∧
      SupportedSplittingIn N.carrier := by
  obtain ⟨M, ⟨B, hB, hinc, hu, hMA⟩, hb, hC, -, -⟩ := exists_ctm_keepingMartinAxiom.{u}
  obtain ⟨κ, hκ, hcard, h2, hF, hc, t, ht, htf, htd, htc, hts⟩ := exists_strong_limit M.carrier
  have hω : ZFSet.omega ⊆ κ := fun _ h ↦ h2 (omega_subset_alephNatIn 2 h)
  let P := randomPoset M.carrier κ hκ hω
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  exact ⟨M.extend P hG, not_power_of_short_union M hκ hcard hω hF hc ht htf htd htc hts hG,
    randomPoset_keepingProfile M hκ hcard.1 hω h2 hB hinc hu hMA hb hC hG,
    randomPoset_cardinal_supportedSplittingIn M hκ hcard h2 hω hF hc hG⟩

/-- The random extension of a ground model in which Borel's conjecture fails. -/
private theorem exists_random_extension_not_borelIn_splitting (M : CTM.{u})
    (hc : HasInjectionIn M.carrier (powersetIn M.carrier ZFSet.omega) (aleph2In M.carrier))
    (hS : ExistsBinarySouslinTreeIn M.carrier) (hB : ¬ BorelIn M.carrier) :
    ∃ N : CTM.{u}, RandomProfile N ∧ ¬ BorelIn N.carrier ∧
      (BoundingNumberEqAleph1In N.carrier ↔ BoundingNumberEqAleph1In M.carrier) ∧
      (DominatingNumberEqAleph1In N.carrier ↔ DominatingNumberEqAleph1In M.carrier) ∧
      (PowerAleph1EqContinuumIn N.carrier ↔
        HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
          (aleph2In M.carrier)) ∧
      SupportedSplittingIn N.carrier := by
  obtain ⟨G, hG, -⟩ := exists_generic M (randomAleph2 M) (randomAleph2 M).one_mem_P
  exact ⟨M.extend _ hG, randomAleph2_profile M hG hc hS, randomPoset_not_borelIn M _ _ hG hB,
    randomPoset_boundingNumberEqAleph1In_iff M _ _ hG,
    randomPoset_dominatingNumberEqAleph1In_iff M _ _ hG, randomAleph2_power_iff M hG hc,
    randomPoset_aleph2_supportedSplittingIn M hG (randomAleph2_continuum M hG hc)⟩

/-- Random reals over a model of `ℵ₁ < 𝔟` in which Borel's conjecture fails, with `2^ℵ₁ = 𝔠`. -/
theorem exists_ctm_random_over_large_bounding_not_borelIn_splitting :
    ∃ N : CTM.{u}, RandomProfile N ∧ ¬ BoundingNumberEqAleph1In N.carrier ∧
      ¬ DominatingNumberEqAleph1In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      ¬ BorelIn N.carrier ∧
      SupportedSplittingIn N.carrier := by
  obtain ⟨M, hS, hMA, hCH, hc, hp, -, -, hb, -⟩ := exists_ctm_model7a_st_ma_sigma_centred.{u}
  obtain ⟨N, hN, hB, hbN, hdN, hpN, hL⟩ := exists_random_extension_not_borelIn_splitting M hc.2 hS
    (not_borelIn_of_not_meagreCoveringEqAleph1In
      (martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hMA hCH))
  exact ⟨N, hN, fun h ↦ hb (hbN.mp h),
    fun h ↦ hb (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In (hdN.mp h)),
    hpN.mpr ((power_iff_of_continuum hc).mpr hp), hB, hL⟩

/-- Random reals over a model of `ℵ₁ < 𝔟` in which Borel's conjecture fails, with `2^ℵ₁ > 𝔠`. -/
theorem exists_ctm_random_over_large_bounding_large_power_not_borelIn_splitting :
    ∃ N : CTM.{u}, RandomProfile N ∧ ¬ BoundingNumberEqAleph1In N.carrier ∧
      ¬ DominatingNumberEqAleph1In N.carrier ∧ ¬ PowerAleph1EqContinuumIn N.carrier ∧
      ¬ BorelIn N.carrier ∧
      SupportedSplittingIn N.carrier := by
  obtain ⟨M, hS, -, hb, hc, hp, hX⟩ := exists_ctm_model7b_predicts.{u}
  obtain ⟨N, hN, hBN, hbN, hdN, hpN, hL⟩ := exists_random_extension_not_borelIn_splitting M hc.2 hS
    (BorelIn.not_borelIn_of_exists_predicts hX)
  exact ⟨N, hN, fun h ↦ hb (hbN.mp h),
    fun h ↦ hb (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In (hdN.mp h)),
    fun h ↦ hp ((power_iff_of_continuum hc).mp (hpN.mp h)), hBN, hL⟩

end TopologyByExample.Forcing.SplittingCompacta
