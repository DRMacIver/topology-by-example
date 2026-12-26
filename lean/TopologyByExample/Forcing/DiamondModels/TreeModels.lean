/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.IterationModels
public import TopologyByExample.Forcing.ConvergenceModels.SplittingDiamondInternal
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.BoundedLocalization.Models
import TopologyByExample.Forcing.DiamondModels.MillerSplit
import TopologyByExample.Forcing.JointProfiles.Iterations
import all TopologyByExample.Forcing.JointProfiles.IterationPower
import TopologyByExample.Forcing.DiamondModels.SacksSplit
import TopologyByExample.Forcing.DiamondModels.SouslinStep

/-!
# The splitting diamond with the profiles of the Miller and Sacks models

We realise the splitting diamond together with the profile of the Miller model with `2^ℵ₁ = 𝔠`, and
with both profiles of the Sacks model, always with a Souslin tree. The splitting diamond holds in
the extension by the iteration, and the last step keeps it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiamondModels

open TransitiveModel ProperIteration UniverseProfile
  _root_.TopologyByExample.Forcing.SplittingColumns PartitionForcing ProperPreservation

/-- `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`, with `2^ℵ₁ = 𝔠 = ℵ₂`, a Souslin tree, bounded localisation,
the splitting columns condition and the splitting diamond. -/
theorem realised_miller_splittingDiamond :
    ∃ N : CTM.{u}, (withTree false true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      SplittingColumnsIn N.carrier ∧ SplittingDiamondIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_miller_tree.{u} false
  exact ⟨N, h, hN.continuumEqAleph2In hc,
    hN.boundedLocalizationIn (boundedLocalizationIn_miller hM.ch hG),
    hN.splittingColumnsIn hc (smallTestsIn_miller hM.ch hG)
      (not_not.mp fun h' ↦ Bool.false_ne_true (h.largePower.mpr h')),
    hN.splittingDiamondIn (splittingDiamondIn_miller hM.ch hG)⟩

/-- `𝔡 = non(ℳ) = ℵ₁`, with a partition of Cantor space into `ℵ₁` closed sets, with
`2^ℵ₁ = 𝔠 = ℵ₂`, a Souslin tree, the slalom property, bounded localisation, the splitting columns
condition and the splitting diamond. -/
theorem realised_sacks_splittingDiamond :
    ∃ N : CTM.{u}, (withTree false true false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier ∧ SplittingColumnsIn N.carrier ∧
      SplittingDiamondIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_sacks_tree.{u} false
  exact ⟨N, h, hN.continuumEqAleph2In hc,
    hN.slalomPropertyIn (slalomPropertyIn_sacks hM.ch hG),
    hN.boundedLocalizationIn (boundedLocalizationIn_sacks hM.ch hG),
    hN.splittingColumnsIn hc (smallTestsIn_sacks hM.ch hG)
      (not_not.mp fun h' ↦ Bool.false_ne_true (h.largePower.mpr h')),
    hN.splittingDiamondIn (splittingDiamondIn_sacks hM.ch hG)⟩

/-- `𝔡 = non(ℳ) = ℵ₁`, with a partition of Cantor space into `ℵ₁` closed sets, with
`2^ℵ₁ > 𝔠 = ℵ₂`, a Souslin tree, the slalom property, bounded localisation and the splitting
diamond, and without the splitting columns condition. -/
theorem realised_sacks_largePower_splittingDiamond :
    ∃ N : CTM.{u}, (withTree true true false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier ∧ ¬ SplittingColumnsIn N.carrier ∧
      SplittingDiamondIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_sacks_tree.{u} true
  have hcN := hN.continuumEqAleph2In hc
  exact ⟨N, h, hcN, hN.slalomPropertyIn (slalomPropertyIn_sacks hM.ch hG),
    hN.boundedLocalizationIn (boundedLocalizationIn_sacks hM.ch hG),
    fun h' ↦ h.largePower.mp rfl ((splittingColumnsIn_iff hcN).mp h').1,
    hN.splittingDiamondIn (splittingDiamondIn_sacks hM.ch hG)⟩

/-- **Model B, the Sacks model, with the splitting columns condition and the splitting diamond.** -/
theorem exists_ctm_modelB_sacks_splittingDiamond :
    ∃ N : CTM.{u}, ¬ CHIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧ ¬ PowerContinuumGeAlephOmegaIn N.carrier ∧
      (DominatingNumberEqAleph1In N.carrier ∧ BoundingNumberEqAleph1In N.carrier ∧
        SplittingNumberEqAleph1In N.carrier ∧ TowerNumberEqAleph1In N.carrier ∧
        MeagreCoveringEqAleph1In N.carrier ∧ MeagreUniformityEqAleph1In N.carrier ∧
        ExistsLuzinSetIn N.carrier ∧ ExistsSierpinskiSetIn N.carrier ∧
        ExistsBinarySouslinTreeIn N.carrier ∧ ClosedPartitionIn N.carrier) ∧
      SlalomPropertyIn N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      SplittingColumnsIn N.carrier ∧ SplittingDiamondIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨G, hG, -⟩ := exists_generic M (sacksIterPoset M) (sacksIterPoset M).one_mem_P
  have hc := continuumEqAleph2In_sacks hCH hG
  obtain ⟨hp, hpc⟩ := power_of_iteration (hM.gch rfl) allPic_sacks (fun _ _ _ ↦ rfl) hG hc
  exact ⟨M.extend _ hG, continuumEqAleph2In_implies_not_chIn hc, hc, hp, hpc,
    sacks_invariants hM.diamond hG, slalomPropertyIn_sacks hCH hG,
    boundedLocalizationIn_sacks hCH hG,
    (splittingColumnsIn_iff hc).mpr ⟨hp, smallTestsIn_sacks hCH hG⟩,
    splittingDiamondIn_sacks hCH hG⟩

assert_standard_axioms splittingDiamondIn_souslinTree
assert_standard_axioms splittingDiamondIn_sacks
assert_standard_axioms exists_ctm_modelB_sacks_splittingDiamond
assert_standard_axioms realised_miller_splittingDiamond
assert_standard_axioms realised_sacks_splittingDiamond
assert_standard_axioms realised_sacks_largePower_splittingDiamond

end TopologyByExample.Forcing.DiamondModels
