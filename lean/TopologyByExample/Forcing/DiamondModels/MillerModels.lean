/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.IterationModels
public import TopologyByExample.Forcing.DiamondModels.MillerSplit
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.BoundedLocalization.Models
import TopologyByExample.Forcing.Miller.Model
import TopologyByExample.Forcing.SouslinFree.Countable.MillerStep
import all TopologyByExample.Forcing.JointProfiles.IterationPower

/-!
# The profile of the Miller model with the splitting diamond

We realise the splitting diamond together with the profile of the Miller model with `2^ℵ₁ > 𝔠` and a
Souslin tree, and with bounded localisation. In this case no last step is necessary. For
`2^ℵ₁ = 𝔠` we realise it together with the splitting columns condition and the values of the
invariants in the extension by the iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiamondModels

open TransitiveModel ProperIteration UniverseProfile
  _root_.TopologyByExample.Forcing.SplittingColumns PartitionForcing ProperPreservation

/-- `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡 = 𝔠 = ℵ₂ < 2^ℵ₁`, with a Souslin tree, bounded localisation
and the splitting diamond, and without the splitting columns condition. -/
theorem realised_miller_largePower_splittingDiamond :
    ∃ N : CTM.{u}, (withTree true true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      ¬ SplittingColumnsIn N.carrier ∧ SplittingDiamondIn N.carrier := by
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
    splittingDiamondIn_miller hCH hG⟩

/-- **Model 13, the Miller model, with the splitting diamond.** Here `2^ℵ₁ = 𝔠`. -/
theorem exists_ctm_model13_miller_splittingDiamond :
    ∃ N : CTM.{u}, (MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      MillerApproximationIn N.carrier) ∧ BoundingNumberEqAleph1In N.carrier ∧
      ¬ DominatingNumberEqAleph1In N.carrier ∧ MeagreCoveringEqAleph1In N.carrier ∧
      MeagreUniformityEqAleph1In N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧ ExistsBinarySouslinTreeIn N.carrier ∧
      BoundedLocalizationIn N.carrier ∧ SplittingColumnsIn N.carrier ∧
      SplittingDiamondIn N.carrier := by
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
    splittingDiamondIn_miller hCH hG⟩

assert_standard_axioms splittingDiamondIn_miller
assert_standard_axioms realised_miller_largePower_splittingDiamond
assert_standard_axioms exists_ctm_model13_miller_splittingDiamond

end TopologyByExample.Forcing.DiamondModels
