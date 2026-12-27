/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingCompacta.RandomOver
public import TopologyByExample.Forcing.RandomExtension.Borel
public import TopologyByExample.Forcing.RandomSouslin.Bounding.Models
import TopologyByExample.Forcing.RandomExtension.Model
import TopologyByExample.Forcing.RandomSouslin.Models
import TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import TopologyByExample.Forcing.Examples.SigmaCentredModel7b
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
    ∃ N : CTM.{u}, RandomProfile N ∧ (¬ BorelIn M.carrier → ¬ BorelIn N.carrier) ∧
      (BoundingNumberEqAleph1In N.carrier ↔ BoundingNumberEqAleph1In M.carrier) ∧
      (DominatingNumberEqAleph1In N.carrier ↔ DominatingNumberEqAleph1In M.carrier) ∧
      (PowerAleph1EqContinuumIn N.carrier ↔
        HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
          (aleph2In M.carrier)) ∧
      SupportedSplittingIn N.carrier := by
  obtain ⟨G, hG, -⟩ := exists_generic M (randomAleph2 M) (randomAleph2 M).one_mem_P
  exact ⟨M.extend _ hG, randomAleph2_profile M hG hc hS, randomPoset_not_borelIn M _ _ hG,
    randomPoset_boundingNumberEqAleph1In_iff M _ _ hG,
    randomPoset_dominatingNumberEqAleph1In_iff M _ _ hG, randomAleph2_power_iff M hG hc,
    randomPoset_aleph2_supportedSplittingIn M hG (randomAleph2_continuum M hG hc)⟩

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
  obtain ⟨N, hN, -, hbN, hdN, hpN, hL⟩ := exists_random_extension_splitting K
    (cohenPoset_aleph2_continuumEqAleph2_of_ch M hCH hG).2
    ⟨T, subset_genericExtension P hG.one_mem hT,
      cohenPoset_preserves_binarySouslinTree M aleph2In_mem hG hT hTS⟩
  exact ⟨N, hN, hbN.mpr (cohenPoset_preserves_boundingNumberEqAleph1 M hCH aleph2In_mem hG),
    fun h ↦ cohenPoset_aleph2_not_dominatingNumberEqAleph1In M hG (hdN.mp h),
    fun h ↦ hp (power_le_of_extension M P hG
      (ccc_alephNatIn_eq M P (cohenPoset_hasCCC aleph2In_mem) hG) (hpN.mp h)), hL⟩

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

/-- Random reals over a model of `ℵ₁ < 𝔟` in which Borel's conjecture fails, with `2^ℵ₁ > 𝔠`. -/
theorem exists_ctm_random_over_large_bounding_large_power_not_borelIn_splitting :
    ∃ N : CTM.{u}, RandomProfile N ∧ ¬ BoundingNumberEqAleph1In N.carrier ∧
      ¬ DominatingNumberEqAleph1In N.carrier ∧ ¬ PowerAleph1EqContinuumIn N.carrier ∧
      ¬ BorelIn N.carrier ∧
      SupportedSplittingIn N.carrier := by
  obtain ⟨M, hS, -, hb, hc, hp, hX⟩ := exists_ctm_model7b_predicts.{u}
  obtain ⟨N, hN, hBN, hbN, hdN, hpN, hL⟩ := exists_random_extension_splitting M hc.2 hS
  exact ⟨N, hN, fun h ↦ hb (hbN.mp h),
    fun h ↦ hb (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In (hdN.mp h)),
    fun h ↦ hp ((power_iff_of_continuum hc).mp (hpN.mp h)),
    hBN (BorelIn.not_borelIn_of_exists_predicts hX), hL⟩

end TopologyByExample.Forcing.SplittingCompacta

namespace TopologyByExample.Forcing

open TransitiveModel SplittingCompacta

/-- Souslin's hypothesis holds in the model obtained by adding `ℵ₂` random reals to a model of
Martin's axiom, which has `𝔠 = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_random_over_martin :
    ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      SplittingNumberEqAleph1In N.carrier ∧ ¬ BoundingNumberEqAleph1In N.carrier ∧
      ¬ MeagreUniformityEqAleph1In N.carrier ∧ MeagreCoveringEqAleph1In N.carrier ∧
      ¬ BorelIn N.carrier ∧ ¬ ExistsQSetIn N.carrier ∧
      ¬ ExistsBinarySouslinTreeIn N.carrier :=
  let ⟨N, hc, hp, hs, hb, hn, hm, hB, hQ, hT, _⟩ := exists_ctm_random_over_martin_splitting
  ⟨N, hc, hp, hs, hb, hn, hm, hB, hQ, hT⟩

/-- Souslin's hypothesis holds in the model obtained by adding `κ` random reals to a model of
Martin's axiom, for a suitable cardinal `κ` of cofinality `ω₁`. It has `2^ℵ₁ > 𝔠`. -/
theorem exists_ctm_random_over_martin_large_power :
    ∃ N : CTM.{u}, ¬ PowerAleph1EqContinuumIn N.carrier ∧
      SplittingNumberEqAleph1In N.carrier ∧ ¬ BoundingNumberEqAleph1In N.carrier ∧
      ¬ MeagreUniformityEqAleph1In N.carrier ∧ MeagreCoveringEqAleph1In N.carrier ∧
      ¬ BorelIn N.carrier ∧ ¬ ExistsQSetIn N.carrier ∧
      ¬ ExistsBinarySouslinTreeIn N.carrier :=
  let ⟨N, hp, hs, hb, hn, hm, hB, hQ, hT, _⟩ := exists_ctm_random_over_martin_large_power_splitting
  ⟨N, hp, hs, hb, hn, hm, hB, hQ, hT⟩

/-- There is a model with `𝔠 = 2^ℵ₁ = ℵ₂`, `𝔰 = 𝔟 = cov(ℳ) = ℵ₁`, `𝔡, non(ℳ) > ℵ₁`, no Souslin
trees and no uncountable `Q`-sets. -/
theorem exists_ctm_random_over_keeping :
    ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      RandomKeepingProfile N :=
  let ⟨N, hc, hp, h, _⟩ := exists_ctm_random_over_keeping_splitting
  ⟨N, hc, hp, h⟩

end TopologyByExample.Forcing
