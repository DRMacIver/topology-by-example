/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.Model
public import TopologyByExample.Forcing.JointProfiles.Localization
import TopologyByExample.Forcing.BoundedLocalization.Models
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.LargePower.Models
import TopologyByExample.Forcing.Miller.Model
import TopologyByExample.Forcing.SouslinExtension.Models

/-!
# Bounded localisation in the numbered Laver, Miller and Sacks models

Each theorem gives one model with the properties proved for Model 11, 11a, 13, 13a, B or B1 in
`TopologyByExample.Forcing.Examples.LaverModel`, `TopologyByExample.Forcing.LargePower.Models`,
`TopologyByExample.Forcing.Miller.Model` and `TopologyByExample.Forcing.Sacks.Model`, together with
`𝔠 = ℵ₂` and bounded localisation by `ℵ₁` slaloms. For Models B and B1 the slalom property is
included. The models are the extensions of a model of the diamond principle by the iterations of
Laver, Miller and Sacks forcing of length `ω₂`.

The files on Models 11 and B were written by Gemini (Google's AI model), and strengthened by
Codex (OpenAI's AI model), working under the direction of David R. MacIver; the lists of
properties and the computation of `2^𝔠` follow them.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation

variable {M : CTM.{u}} {G : Set ZFSet.{u}}

/-- Over a model of GCH, an iteration with `𝔠 = ℵ₂` in the last model gives `2^ℵ₁ = 𝔠` and
`2^𝔠 < ℵ_ω`. -/
theorem power_of_iteration (hM : GCHIn M.carrier) {S : CSIterSpec M (aleph2In M.carrier)}
    (hAll : AllPic S) (hSt : ∀ γ P L, S.stageB γ P L = laverNiceB M.carrier P L)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G)
    (hc : ContinuumEqAleph2In (M.extend _ hG).carrier) :
    PowerAleph1EqContinuumIn (M.extend _ hG).carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn (M.extend _ hG).carrier := by
  have hw := omega_mem (M := (M.extend _ hG).carrier)
  obtain ⟨h1, h0, h2⟩ := csIter_cardinal_upper_bounds _ (hAll.aleph2CC (gchIn_implies_chIn hM)) hSt
    (hAll.isProper_stage (ZFSet.mem_insert _ _)) hM hG
  exact ⟨hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem hw) h1
      hc.1,
    fun hGe ↦ isCardinalIn_alephOmegaIn.2 _ (alephNatIn_mem_alephOmegaIn 3)
      (hasInjectionIn_trans alephOmegaIn_mem (powersetIn_mem (powersetIn_mem hw)) aleph3In_mem hGe
        (hasInjectionIn_trans (powersetIn_mem (powersetIn_mem hw)) (powersetIn_mem aleph2In_mem)
          aleph3In_mem (hasInjectionIn_powersetIn_of_hasInjectionIn (powersetIn_mem hw)
            aleph2In_mem h0) h2))⟩

/-- The Laver iteration over a model of CH gives `𝔠 = ℵ₂`. -/
theorem continuumEqAleph2In_laver (hCH : CHIn M.carrier) (hG : IsGeneric (laverIterPoset M) G) :
    ContinuumEqAleph2In (M.extend _ hG).carrier :=
  ⟨laverIter_aleph2_injects_powerset_omega M hCH hG,
    csIter_continuum_le _ hCH (laverIterSpec_allProper M) (laverIterSpec_isoFixed M) hG⟩

/-- The Miller iteration over a model of CH gives `𝔠 = ℵ₂`. -/
theorem continuumEqAleph2In_miller (hCH : CHIn M.carrier) (hG : IsGeneric (millerIterPoset M) G) :
    ContinuumEqAleph2In (M.extend _ hG).carrier :=
  ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem
    (millerPrinciplesIn_miller M hCH hG).2.2.not_chIn,
    csIter_continuum_le _ hCH (millerIterSpec_allProper M) (millerIterSpec_isoFixed M) hG⟩

/-- The Sacks iteration over a model of CH gives `𝔠 = ℵ₂`. -/
theorem continuumEqAleph2In_sacks (hCH : CHIn M.carrier) (hG : IsGeneric (sacksIterPoset M) G) :
    ContinuumEqAleph2In (M.extend _ hG).carrier :=
  ⟨sacksIter_aleph2_injects_powerset_omega M hCH hG,
    csIter_continuum_le _ hCH (sacksIterSpec_allProper M) (sacksIterSpec_isoFixed M) hG⟩

/-- **Model 11, the Laver model**, with bounded localisation. -/
theorem exists_ctm_model11_laver_localization :
    ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      ¬ CHIn N.carrier ∧ ¬ BoundingNumberEqAleph1In N.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn N.carrier ∧ SmallHittingIn N.carrier ∧
      SparseAgreementIn N.carrier ∧ ExistsBinarySouslinTreeIn N.carrier ∧
      BoundedLocalizationIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨T, hT, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  obtain ⟨G, hG, -⟩ := exists_generic M (laverIterPoset M) (laverIterPoset M).one_mem_P
  have hc := continuumEqAleph2In_laver hCH hG
  obtain ⟨hp, hpc⟩ := power_of_iteration (hM.gch rfl) allPic_laver (fun _ _ _ ↦ rfl) hG hc
  exact ⟨M.extend _ hG, hc, hp, continuumEqAleph2In_implies_not_chIn hc,
    not_boundingNumberEqAleph1In_laver M hCH hG, hpc, smallHittingIn_laver M hCH hG,
    sparseAgreementIn_laver M hCH hG, ⟨T, subset_genericExtension _ hG.one_mem hT,
      laverIter_preserves_binarySouslinTree M hT hTS hG⟩, boundedLocalizationIn_laver hCH hG⟩

/-- **Model 11a, the Laver model with `2^ℵ₁ > 𝔠`**, with bounded localisation. -/
theorem exists_ctm_laver_large_power_localization :
    ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧ ¬ PowerAleph1EqContinuumIn N.carrier ∧
      ¬ BoundingNumberEqAleph1In N.carrier ∧ SmallHittingIn N.carrier ∧
      SparseAgreementIn N.carrier ∧ ExistsBinarySouslinTreeIn N.carrier ∧
      BoundedLocalizationIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  have hCH := hM.ch
  obtain ⟨T, hT, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  obtain ⟨G, hG, -⟩ := exists_generic M (laverIterPoset M) (laverIterPoset M).one_mem_P
  exact ⟨M.extend _ hG, continuumEqAleph2In_laver hCH hG,
    allPic_laver.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl),
    not_boundingNumberEqAleph1In_laver M hCH hG, smallHittingIn_laver M hCH hG,
    sparseAgreementIn_laver M hCH hG, ⟨T, subset_genericExtension _ hG.one_mem hT,
      laverIter_preserves_binarySouslinTree M hT hTS hG⟩, boundedLocalizationIn_laver hCH hG⟩

/-- **Model 13, the Miller model**, with bounded localisation. -/
theorem exists_ctm_model13_miller_localization :
    ∃ N : CTM.{u}, (MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      MillerApproximationIn N.carrier) ∧ ¬ CHIn N.carrier ∧
      BoundingNumberEqAleph1In N.carrier ∧ ¬ DominatingNumberEqAleph1In N.carrier ∧
      ¬ MartinAxiomAleph1In N.carrier ∧ MeagreCoveringEqAleph1In N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn N.carrier ∧ ExistsBinarySouslinTreeIn N.carrier ∧
      BoundedLocalizationIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨T, hT, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  obtain ⟨G, hG, -⟩ := exists_generic M (millerIterPoset M) (millerIterPoset M).one_mem_P
  have hc := continuumEqAleph2In_miller hCH hG
  obtain ⟨hp, hpc⟩ := power_of_iteration (hM.gch rfl) allPic_miller (fun _ _ _ ↦ rfl) hG hc
  have h := millerPrinciplesIn_miller M hCH hG
  exact ⟨M.extend _ hG, h, h.2.2.not_chIn, h.1.boundingNumberEqAleph1In,
    h.2.2.not_dominatingNumberEqAleph1In, h.1.not_martinAxiomAleph1In,
    h.1.meagreCoveringEqAleph1In, hc, hp, hpc, ⟨T, subset_genericExtension _ hG.one_mem hT,
      millerIter_preserves_binarySouslinTree M hT hTS hG⟩, boundedLocalizationIn_miller hCH hG⟩

/-- **Model 13a, the Miller model with `2^ℵ₁ > 𝔠`**, with bounded localisation. -/
theorem exists_ctm_miller_large_power_localization :
    ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧ ¬ PowerAleph1EqContinuumIn N.carrier ∧
      MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      MillerApproximationIn N.carrier ∧ ExistsBinarySouslinTreeIn N.carrier ∧
      BoundedLocalizationIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  have hCH := hM.ch
  obtain ⟨T, hT, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  obtain ⟨G, hG, -⟩ := exists_generic M (millerIterPoset M) (millerIterPoset M).one_mem_P
  have h := millerPrinciplesIn_miller M hCH hG
  exact ⟨M.extend _ hG, continuumEqAleph2In_miller hCH hG,
    allPic_miller.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl), h.1, h.2.1, h.2.2,
    ⟨T, subset_genericExtension _ hG.one_mem hT,
      millerIter_preserves_binarySouslinTree M hT hTS hG⟩, boundedLocalizationIn_miller hCH hG⟩

/-- The invariants of the Sacks model, with a Luzin set, a Sierpiński set and a Souslin tree. -/
private theorem sacks_invariants (hD : DiamondIn M.carrier)
    (hG : IsGeneric (sacksIterPoset M) G) :
    DominatingNumberEqAleph1In (M.extend _ hG).carrier ∧
      BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend _ hG).carrier ∧
      TowerNumberEqAleph1In (M.extend _ hG).carrier ∧
      MeagreCoveringEqAleph1In (M.extend _ hG).carrier ∧
      MeagreUniformityEqAleph1In (M.extend _ hG).carrier ∧
      ExistsLuzinSetIn (M.extend _ hG).carrier ∧ ExistsSierpinskiSetIn (M.extend _ hG).carrier ∧
      ExistsBinarySouslinTreeIn (M.extend _ hG).carrier ∧
      ClosedPartitionIn (M.extend _ hG).carrier := by
  have hCH := diamondIn_implies_chIn hD
  obtain ⟨T, hT, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
  exact ⟨sacksIter_dominatingNumberEqAleph1In M hCH hG, sacksIter_boundingNumberEqAleph1In M hCH hG,
    sacksIter_splittingNumberEqAleph1In M hCH hG, sacksIter_towerNumberEqAleph1In M hCH hG,
    sacksIter_meagreCoveringEqAleph1In M hCH hG, sacksIter_meagreUniformityEqAleph1In M hCH hG,
    sacksIter_existsLuzinSetIn M hCH hG, sacksIter_existsSierpinskiSetIn M hCH hG,
    ⟨T, subset_genericExtension _ hG.one_mem hT,
      sacksIter_preserves_binarySouslinTree M hT hTS hG⟩, sacksIter_closedPartitionIn M hD hG⟩

/-- **Model B, the Sacks model**, with the slalom property and bounded localisation. -/
theorem exists_ctm_modelB_sacks_slalom :
    ∃ N : CTM.{u}, ¬ CHIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧ ¬ PowerContinuumGeAlephOmegaIn N.carrier ∧
      (DominatingNumberEqAleph1In N.carrier ∧ BoundingNumberEqAleph1In N.carrier ∧
        SplittingNumberEqAleph1In N.carrier ∧ TowerNumberEqAleph1In N.carrier ∧
        MeagreCoveringEqAleph1In N.carrier ∧ MeagreUniformityEqAleph1In N.carrier ∧
        ExistsLuzinSetIn N.carrier ∧ ExistsSierpinskiSetIn N.carrier ∧
        ExistsBinarySouslinTreeIn N.carrier ∧ ClosedPartitionIn N.carrier) ∧
      SlalomPropertyIn N.carrier ∧ BoundedLocalizationIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨G, hG, -⟩ := exists_generic M (sacksIterPoset M) (sacksIterPoset M).one_mem_P
  have hc := continuumEqAleph2In_sacks hCH hG
  obtain ⟨hp, hpc⟩ := power_of_iteration (hM.gch rfl) allPic_sacks (fun _ _ _ ↦ rfl) hG hc
  exact ⟨M.extend _ hG, continuumEqAleph2In_implies_not_chIn hc, hc, hp, hpc,
    sacks_invariants hM.diamond hG, slalomPropertyIn_sacks hCH hG,
    boundedLocalizationIn_sacks hCH hG⟩

/-- **Model B1, the Sacks model with `2^ℵ₁ > 𝔠`**, with the slalom property and bounded
localisation. -/
theorem exists_ctm_sacks_large_power_slalom :
    ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧ ¬ PowerAleph1EqContinuumIn N.carrier ∧
      (DominatingNumberEqAleph1In N.carrier ∧ BoundingNumberEqAleph1In N.carrier ∧
        SplittingNumberEqAleph1In N.carrier ∧ TowerNumberEqAleph1In N.carrier ∧
        MeagreCoveringEqAleph1In N.carrier ∧ MeagreUniformityEqAleph1In N.carrier ∧
        ExistsLuzinSetIn N.carrier ∧ ExistsSierpinskiSetIn N.carrier ∧
        ExistsBinarySouslinTreeIn N.carrier ∧ ClosedPartitionIn N.carrier) ∧
      SlalomPropertyIn N.carrier ∧ BoundedLocalizationIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  have hCH := hM.ch
  obtain ⟨G, hG, -⟩ := exists_generic M (sacksIterPoset M) (sacksIterPoset M).one_mem_P
  exact ⟨M.extend _ hG, continuumEqAleph2In_sacks hCH hG,
    allPic_sacks.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl),
    sacks_invariants hM.diamond hG, slalomPropertyIn_sacks hCH hG,
    boundedLocalizationIn_sacks hCH hG⟩

end TopologyByExample.Forcing
