/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.IterationModels
public import TopologyByExample.Forcing.ConvergenceModels.SplittingDiamondInternal
public import TopologyByExample.Forcing.MillerModels.Models
public import TopologyByExample.Forcing.TreeNormality.Extension
public import TopologyByExample.Forcing.FanGuessing.Predictive
import TopologyByExample.Forcing.FanGuessing.Internal
import TopologyByExample.Forcing.BoundedLocalization.Models
import TopologyByExample.Forcing.DiamondModels.Category
import TopologyByExample.Forcing.FanGuessing.Iteration
import all TopologyByExample.Forcing.JointProfiles.IterationPower
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.DiamondModels.MillerSplit
import TopologyByExample.Forcing.DiamondModels.SouslinStep
import TopologyByExample.Forcing.FanGuessing.MillerModels
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.JointProfiles.Localization
import TopologyByExample.Forcing.Miller.Category
import TopologyByExample.Forcing.Miller.Model
import TopologyByExample.Forcing.SouslinFree.Countable.MillerStep
import TopologyByExample.Forcing.TreeNormality.Iterations
import TopologyByExample.Forcing.FanGuessing.CollapseStep
import TopologyByExample.Forcing.FanGuessing.IterationStep

/-!
# The fan guessing principle with the profile of the Miller model

The Miller model is a predictive extension of its ground model. So the fan guessing principle still
holds after forcing with a Souslin tree. We realise it together with the full profile of the Miller
model with a Souslin tree and the other principles which are known in this model. The parameter
`power` says whether `2^ℵ₁ > 𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Capturing

open TransitiveModel ProperIteration UniverseProfile DiamondModels CoherentNormality
  _root_.TopologyByExample.Forcing.SplittingColumns PartitionForcing ProperPreservation

/-- **The Miller model is a predictive extension of its ground model.** -/
theorem predictiveExtension_miller {M : CTM.{u}} {G : Set ZFSet.{u}} (hCH : CHIn M.carrier)
    (hG : IsGeneric (millerIterPoset M) G) :
    PredictiveExtension M.carrier (M.extend _ hG).carrier := by
  have hloc := AllLaver.localizes (S := millerIterSpec M) supplies_miller_hasLaverProperty.stage
    (millerIterSpec_allProper M) (Unpredictable.zero_mem (millerIterSpec M)) hG
  have hw : ZFSet.omega.{u} ∈ (M.extend _ hG).carrier := omega_mem
  exact predictiveExtension_iteration hG allPic_miller hCH invariant_miller subsetsOf_miller
    (finSeqs_mem_of_mem omega_mem) isCountableIn_finSeqs_omega showsValue_mem
    (fun _ hA ↦ reads_miller_coord hA) hloc
    (fun D hD hd ↦ exists_ground_function (S := millerIterSpec M) (millerIterSpec_allProper M)
      isLimitOrdinal_aleph2In.2.2 supplies_miller_rowPreserving.stage hG hw
      (hasInjectionIn_refl hw) hD hd)
    fun _ _ hT ↦ canRead_miller hG hT hloc

/-- **The Miller model followed by a Souslin tree.** `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`, with
`𝔠 = ℵ₂`, a Souslin tree, bounded localisation, Miller reaping, grouping and approximation, the
separation and unpredictability principles, the splitting diamond and the fan guessing principle.
The splitting columns condition holds exactly for `2^ℵ₁ = 𝔠`. -/
theorem exists_miller_tree_fanGuessing (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      MillerApproximationIn N.carrier ∧ SeparationPrincipleIn N.carrier ∧
      UnpredictabilityPrincipleIn N.carrier ∧ (SplittingColumnsIn N.carrier ↔ power = false) ∧
      SplittingDiamondIn N.carrier ∧ FanGuessingIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} power
  obtain ⟨G, hG, -⟩ := exists_generic M (millerIterPoset M) (millerIterPoset M).one_mem_P
  have hCH := hM.ch
  have hp := millerPrinciplesIn_miller M hCH hG
  have hc := continuumEqAleph2In_miller hCH hG
  obtain ⟨N, hN, h⟩ := exists_treeExtension_of_iteration hM allPic_miller (fun _ _ _ _ ↦ rfl) hG
    (fun T hT hTS ↦ millerIter_preserves_binarySouslinTree M hT hTS hG) hc
    (.of_miller (miller_meagreUniformityEqAleph1In M hCH hG)
      hp.1.meagreCoveringEqAleph1In hp.2.2.not_dominatingNumberEqAleph1In) (by simp) (by simp)
  have hL := hN.treeStep.lastStep
  have hcN := hL.continuumEqAleph2In hc
  refine ⟨N, h, hcN, hL.boundedLocalizationIn (boundedLocalizationIn_miller hCH hG),
    hN.treeStep.millerReapingIn_iff.mpr hp.1, hN.treeStep.millerGroupingIn_iff.mpr hp.2.1,
    hN.treeStep.millerApproximationIn_iff.mpr hp.2.2, hN.separationPrincipleIn,
    hN.unpredictabilityPrincipleIn, ⟨fun h' ↦ ?_, fun h' ↦ ?_⟩,
    hL.splittingDiamondIn (splittingDiamondIn_miller hCH hG),
    (predictiveExtension_miller hCH hG).fanGuessingIn_lastStep hc hL⟩
  · exact Bool.eq_false_of_not_eq_true fun hp' ↦
      h.largePower.mp hp' ((splittingColumnsIn_iff hcN).mp h').1
  · exact hL.splittingColumnsIn hc (smallTestsIn_miller hCH hG)
      (not_not.mp fun h1 ↦ Bool.false_ne_true (h' ▸ h.largePower.mpr h1))

assert_standard_axioms PredictiveExtension.fanGuessingIn_lastStep
assert_standard_axioms exists_miller_tree_fanGuessing

end TopologyByExample.Forcing.Capturing
