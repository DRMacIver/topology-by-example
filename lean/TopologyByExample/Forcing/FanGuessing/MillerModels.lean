/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.IterationModels
public import TopologyByExample.Forcing.ConvergenceModels.SplittingDiamondInternal
public import TopologyByExample.Forcing.FanGuessing.Internal
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.BoundedLocalization.Models
import TopologyByExample.Forcing.DiamondModels.Category
import TopologyByExample.Forcing.DiamondModels.MillerSplit
import TopologyByExample.Forcing.Miller.Model
import TopologyByExample.Forcing.SouslinFree.Countable.MillerStep
import TopologyByExample.Forcing.FanGuessing.Iteration
import all TopologyByExample.Forcing.JointProfiles.IterationPower

/-!
# The fan guessing principle in the Miller model

The fan guessing principle holds in the Miller model. We realise it together with the profile of
this model, with a Souslin tree, for `2^ℵ₁ > 𝔠` and for `2^ℵ₁ = 𝔠`. The statements also contain the
splitting diamond. The models are those of `DiamondModels.MillerModels`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Capturing

open TransitiveModel ProperIteration UniverseProfile DiamondModels
  _root_.TopologyByExample.Forcing.SplittingColumns PartitionForcing ProperPreservation

/-- **The fan guessing principle holds in the Miller model.** -/
theorem fanGuessingIn_miller {M : CTM.{u}} {G : Set ZFSet.{u}} (hCH : CHIn M.carrier)
    (hG : IsGeneric (millerIterPoset M) G) : FanGuessingIn (M.extend _ hG).carrier := by
  have hloc := AllLaver.localizes (S := millerIterSpec M) supplies_miller_hasLaverProperty.stage
    (millerIterSpec_allProper M) (Unpredictable.zero_mem (millerIterSpec M)) hG
  have hw : ZFSet.omega.{u} ∈ (M.extend _ hG).carrier := omega_mem
  exact fanGuessingIn_iteration hG allPic_miller hCH invariant_miller subsetsOf_miller
    (finSeqs_mem_of_mem omega_mem) isCountableIn_finSeqs_omega showsValue_mem
    (fun _ hA ↦ reads_miller_coord hA) hloc
    (fun D hD hd ↦ exists_ground_function (S := millerIterSpec M) (millerIterSpec_allProper M)
      isLimitOrdinal_aleph2In.2.2 supplies_miller_rowPreserving.stage hG hw
      (hasInjectionIn_refl hw) hD hd)
    fun _ _ hT ↦ canRead_miller hG hT hloc

/-- `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡 = 𝔠 = ℵ₂ < 2^ℵ₁`, with a Souslin tree, bounded localisation,
the splitting diamond and the fan guessing principle, and without the splitting columns
condition. -/
theorem realised_miller_largePower_fanGuessing :
    ∃ N : CTM.{u}, (withTree true true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      ¬ SplittingColumnsIn N.carrier ∧ SplittingDiamondIn N.carrier ∧ FanGuessingIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  obtain ⟨G, hG, -⟩ := exists_generic M (millerIterPoset M) (millerIterPoset M).one_mem_P
  have hCH := hM.ch
  have hp := millerPrinciplesIn_miller M hCH hG
  have hc := continuumEqAleph2In_miller hCH hG
  have hv := InvariantValues.of_miller (miller_meagreUniformityEqAleph1In M hCH hG)
    hp.1.meagreCoveringEqAleph1In hp.2.2.not_dominatingNumberEqAleph1In
  have hpow := allPic_miller.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl)
  obtain ⟨T, hT, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  exact ⟨M.extend _ hG, holds_of_power (hv.cell_withTree true hc (iff_of_true rfl hpow))
      ⟨T, subset_genericExtension _ hG.one_mem hT,
        millerIter_preserves_binarySouslinTree M hT hTS hG⟩,
    hc, boundedLocalizationIn_miller hCH hG, fun h ↦ hpow ((splittingColumnsIn_iff hc).mp h).1,
    splittingDiamondIn_miller hCH hG, fanGuessingIn_miller hCH hG⟩

/-- **Model 13, the Miller model, with the fan guessing principle and the splitting
diamond.** Here `2^ℵ₁ = 𝔠`. -/
theorem exists_ctm_model13_miller_fanGuessing :
    ∃ N : CTM.{u}, (MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      MillerApproximationIn N.carrier) ∧ BoundingNumberEqAleph1In N.carrier ∧
      ¬ DominatingNumberEqAleph1In N.carrier ∧ MeagreCoveringEqAleph1In N.carrier ∧
      MeagreUniformityEqAleph1In N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧ ExistsBinarySouslinTreeIn N.carrier ∧
      BoundedLocalizationIn N.carrier ∧ SplittingColumnsIn N.carrier ∧
      SplittingDiamondIn N.carrier ∧ FanGuessingIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨T, hT, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  obtain ⟨G, hG, -⟩ := exists_generic M (millerIterPoset M) (millerIterPoset M).one_mem_P
  have hc := continuumEqAleph2In_miller hCH hG
  obtain ⟨hp, -⟩ := power_of_iteration (hM.gch rfl) allPic_miller (fun _ _ _ ↦ rfl) hG hc
  have h := millerPrinciplesIn_miller M hCH hG
  exact ⟨M.extend _ hG, h, h.1.boundingNumberEqAleph1In, h.2.2.not_dominatingNumberEqAleph1In,
    h.1.meagreCoveringEqAleph1In, miller_meagreUniformityEqAleph1In M hCH hG, hc, hp,
    ⟨T, subset_genericExtension _ hG.one_mem hT,
      millerIter_preserves_binarySouslinTree M hT hTS hG⟩, boundedLocalizationIn_miller hCH hG,
    (splittingColumnsIn_iff hc).mpr ⟨hp, smallTestsIn_miller hCH hG⟩,
    splittingDiamondIn_miller hCH hG, fanGuessingIn_miller hCH hG⟩

assert_standard_axioms fanGuessingIn_miller
assert_standard_axioms realised_miller_largePower_fanGuessing
assert_standard_axioms exists_ctm_model13_miller_fanGuessing

end TopologyByExample.Forcing.Capturing
