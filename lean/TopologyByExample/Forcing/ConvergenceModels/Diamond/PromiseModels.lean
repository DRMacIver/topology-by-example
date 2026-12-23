/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.MoreIterationModels
public import TopologyByExample.Forcing.ConvergenceModels.SplittingDiamondInternal
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.ConvergenceModels.Rows.Requirements
import TopologyByExample.Forcing.DiamondModels.SouslinStep
import TopologyByExample.Forcing.JointProfiles.NoPartition
import TopologyByExample.Forcing.JointProfiles.SmallInvariants
import TopologyByExample.Forcing.ConvergenceModels.Diamond.PromiseRead

/-!
# The splitting diamond with the profiles of the models without partitions

We realise the splitting diamond together with both profiles, with `2^ℵ₁ = 𝔠` and with `2^ℵ₁ > 𝔠`,
of the model with a Souslin tree in which `𝔡 = non(ℳ) = ℵ₁` and Cantor space has no partition into
`ℵ₁` closed sets. The splitting diamond holds after the iteration of the forcing with promises, and
the last step keeps it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TraceIteration

open TransitiveModel ProperIteration UniverseProfile PartitionPromise
  _root_.TopologyByExample.Forcing.SplittingColumns ProperPreservation

/-- `𝔡 = non(ℳ) = ℵ₁` without a partition of Cantor space into `ℵ₁` closed sets, with
`2^ℵ₁ = 𝔠 = ℵ₂`, a Souslin tree, the slalom property, bounded localisation, the splitting columns
condition and the splitting diamond. -/
theorem realised_noPartition_splittingDiamond :
    ∃ N : CTM.{u}, (withTree false true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier ∧ SplittingColumnsIn N.carrier ∧
      SplittingDiamondIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hs, hc, hN, h⟩ := exists_noPartition_tree.{u} false
  have hAll := (supplies_promise_isPicIn M aleph2In_mem isOrdinal_aleph2In).stage
  obtain ⟨hSP, hBL⟩ := AllPic.principles_of_slalom hAll hM.ch hG hs
  exact ⟨N, h, hN.continuumEqAleph2In hc, hN.slalomPropertyIn hSP, hN.boundedLocalizationIn hBL,
    hN.splittingColumnsIn hc (smallTestsIn_iteration hAll
      (SplittingColumns.supplies_promise_rowPreserving _ _).stage hM.ch hG)
      (not_not.mp fun h' ↦ Bool.false_ne_true (h.largePower.mpr h')),
    hN.splittingDiamondIn (splittingDiamondIn_promise hM.ch hG)⟩

/-- `𝔡 = non(ℳ) = ℵ₁` without a partition of Cantor space into `ℵ₁` closed sets, with
`2^ℵ₁ > 𝔠 = ℵ₂`, a Souslin tree, the slalom property, bounded localisation and the splitting
diamond, and without the splitting columns condition. -/
theorem realised_noPartition_largePower_splittingDiamond :
    ∃ N : CTM.{u}, (withTree true true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier ∧ ¬ SplittingColumnsIn N.carrier ∧
      SplittingDiamondIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hs, hc, hN, h⟩ := exists_noPartition_tree.{u} true
  have hAll := (supplies_promise_isPicIn M aleph2In_mem isOrdinal_aleph2In).stage
  obtain ⟨hSP, hBL⟩ := AllPic.principles_of_slalom hAll hM.ch hG hs
  have hcN := hN.continuumEqAleph2In hc
  exact ⟨N, h, hcN, hN.slalomPropertyIn hSP, hN.boundedLocalizationIn hBL,
    fun h' ↦ h.largePower.mp rfl ((splittingColumnsIn_iff hcN).mp h').1,
    hN.splittingDiamondIn (splittingDiamondIn_promise hM.ch hG)⟩

assert_standard_axioms splittingDiamondIn_of_meetsTraces
assert_standard_axioms splittingDiamondIn_promise
assert_standard_axioms realised_noPartition_splittingDiamond
assert_standard_axioms realised_noPartition_largePower_splittingDiamond

end TopologyByExample.Forcing.TraceIteration
