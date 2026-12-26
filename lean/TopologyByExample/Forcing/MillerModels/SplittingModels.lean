/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingCompacta.Internal
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Theorems.MillerProductPrinciples
public import TopologyByExample.Theorems.SplittingCompacta.Supports
public import TopologyByExample.Forcing.MillerModels.CollapseModels
import TopologyByExample.Forcing.Bridge.MillerPrinciplesSentence
import TopologyByExample.Forcing.SplittingCompacta.Bridge
import TopologyByExample.Forcing.SplittingCompacta.CohenOver
import TopologyByExample.Forcing.SplittingCompacta.Iteration
import TopologyByExample.Forcing.SplittingCompacta.RandomOver
import TopologyByExample.Forcing.SplittingCompacta.UniverseModels
import TopologyByExample.Forcing.JointProfiles.FiniteSupport
import TopologyByExample.Forcing.JointProfiles.RandomCohen
import TopologyByExample.Forcing.MillerModels.SplittingGrouping

/-!
# Universe profiles without Miller grouping

Miller grouping fails in the models which have splitting reals with countable supports. So it fails,
together with the full profile and `𝔠 = ℵ₂`, in the models obtained by adding Cohen reals, random
reals, or random reals with finite supports. A last step which forces with a Souslin tree or
collapses the power set of `ω₁` does not change this.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Forcing.SplittingCompacta

/-- **Splitting reals with supports refute Miller grouping.** -/
theorem _root_.TopologyByExample.SplittingCompacta.SupportedSplitting.not_millerGrouping
    (h : TopologyByExample.SplittingCompacta.SupportedSplitting) :
    ¬ SelectionPrinciples.MillerGrouping := fun hMG ↦
  (supportedSplittingIn_univ.mpr h).not_millerGroupingIn (MillerGroupingIn.univ_iff.mpr hMG)

/-- If a model has `𝔠 = ℵ₂` and splitting reals with supports, Miller grouping fails after the
last step. -/
theorem LastStep.not_millerGroupingIn {W N : CTM.{u}} (h : LastStep W N)
    (hc : ContinuumEqAleph2In W.carrier) (hs : SupportedSplittingIn W.carrier) :
    ¬ MillerGroupingIn N.carrier :=
  mt (h.millerGroupingIn_iff hc).mp hs.not_millerGroupingIn

namespace UniverseProfile

/-- `𝔰 = 𝔟 = non(ℳ) = ℵ₁` and `𝔡, cov(ℳ) > ℵ₁`, with a Souslin tree and `𝔠 = ℵ₂`. Miller grouping
fails. The parameter says whether `2^ℵ₁ > 𝔠`. -/
theorem exists_cohen_not_grouping (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerGroupingIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_cohen_tree.{u} power
  exact ⟨N, h, hN.continuumEqAleph2In hc,
    hN.not_millerGroupingIn hc
      (cohenPoset_aleph2_splittingOver M hM.ch hG).supportedSplittingIn⟩

/-- `𝔰 = 𝔟 = non(ℳ) = ℵ₁` and `𝔡, cov(ℳ) > ℵ₁`, with a Souslin tree and `2^ℵ₁ = 𝔠 = ℵ₂`. Miller
grouping fails. -/
theorem realised_cohen_not_grouping :
    ∃ N : CTM.{u}, (withTree false true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerGroupingIn N.carrier :=
  exists_cohen_not_grouping false

/-- `𝔰 = 𝔟 = non(ℳ) = ℵ₁` and `𝔡, cov(ℳ) > ℵ₁`, with a Souslin tree and `2^ℵ₁ > 𝔠 = ℵ₂`. Miller
grouping fails. -/
theorem realised_cohen_power_not_grouping :
    ∃ N : CTM.{u}, (withTree true true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerGroupingIn N.carrier :=
  exists_cohen_not_grouping true

/-- `𝔡 = ℵ₁ < non(ℳ)`, with a Souslin tree and `𝔠 = ℵ₂`. Miller grouping fails. The parameter says
whether `2^ℵ₁ > 𝔠`. -/
theorem exists_random_not_grouping (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerGroupingIn N.carrier := by
  obtain ⟨M, G, hG, N, -, hR, hN, h⟩ := exists_random_tree.{u} power
  exact ⟨N, h, hN.continuumEqAleph2In hR.continuum, hN.not_millerGroupingIn hR.continuum
    (randomPoset_aleph2_supportedSplittingIn M hG hR.continuum)⟩

/-- `𝔡 = ℵ₁ < non(ℳ)`, with a Souslin tree and `2^ℵ₁ = 𝔠 = ℵ₂`. Miller grouping fails. -/
theorem realised_random_not_grouping :
    ∃ N : CTM.{u}, (withTree false true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerGroupingIn N.carrier :=
  exists_random_not_grouping false

/-- `𝔡 = ℵ₁ < non(ℳ)`, with a Souslin tree and `2^ℵ₁ > 𝔠 = ℵ₂`. Miller grouping fails. -/
theorem realised_random_power_not_grouping :
    ∃ N : CTM.{u}, (withTree true true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerGroupingIn N.carrier :=
  exists_random_not_grouping true

/-- `𝔰 = 𝔟 = cov(ℳ) = ℵ₁` and `𝔡, non(ℳ) > ℵ₁`, with a Souslin tree and `𝔠 = ℵ₂`. Miller grouping
fails. The parameter says whether `2^ℵ₁ > 𝔠`. -/
theorem exists_random_cohen_not_grouping (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerGroupingIn N.carrier := by
  obtain ⟨M, G, hG, H, hH, N, -, -, hR, hN, h⟩ := exists_random_cohen_tree.{u} power
  exact ⟨N, h, hN.continuumEqAleph2In hR.continuum, hN.not_millerGroupingIn hR.continuum
    (randomPoset_aleph2_supportedSplittingIn _ hH hR.continuum)⟩

/-- `𝔰 = 𝔟 = cov(ℳ) = ℵ₁` and `𝔡, non(ℳ) > ℵ₁`, with a Souslin tree and `2^ℵ₁ = 𝔠 = ℵ₂`. Miller
grouping fails. -/
theorem realised_random_cohen_not_grouping :
    ∃ N : CTM.{u}, (withTree false true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerGroupingIn N.carrier :=
  exists_random_cohen_not_grouping false

/-- `𝔰 = 𝔟 = cov(ℳ) = ℵ₁` and `𝔡, non(ℳ) > ℵ₁`, with a Souslin tree and `2^ℵ₁ > 𝔠 = ℵ₂`. Miller
grouping fails. -/
theorem realised_random_cohen_power_not_grouping :
    ∃ N : CTM.{u}, (withTree true true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerGroupingIn N.carrier :=
  exists_random_cohen_not_grouping true

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`, without Borel's conjecture, with a Souslin tree and `𝔠 = ℵ₂`. Miller
grouping fails. The parameter says whether `2^ℵ₁ > 𝔠`. -/
theorem exists_random_bounding_not_grouping (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true true true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerGroupingIn N.carrier := by
  obtain ⟨V, G, hG, N, -, -, -, hR, hN, h⟩ := exists_random_bounding_tree.{u} power
  exact ⟨N, h, hN.continuumEqAleph2In hR.continuum, hN.not_millerGroupingIn hR.continuum
    (randomPoset_aleph2_supportedSplittingIn V hG hR.continuum)⟩

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`, without Borel's conjecture, with a Souslin tree and `2^ℵ₁ = 𝔠 = ℵ₂`.
Miller grouping fails. -/
theorem realised_random_bounding_not_grouping :
    ∃ N : CTM.{u}, (withTree false true true true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerGroupingIn N.carrier :=
  exists_random_bounding_not_grouping false

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`, without Borel's conjecture, with a Souslin tree and `2^ℵ₁ > 𝔠 = ℵ₂`.
Miller grouping fails. -/
theorem realised_random_bounding_power_not_grouping :
    ∃ N : CTM.{u}, (withTree true true true true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerGroupingIn N.carrier :=
  exists_random_bounding_not_grouping true

/-- `𝔰 = 𝔟 = ℵ₁` and `𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with a Souslin tree and `𝔠 = ℵ₂`. Miller grouping
fails. The parameter says whether `2^ℵ₁ > 𝔠`. -/
theorem exists_fsRandom_not_grouping (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerGroupingIn N.carrier := by
  obtain ⟨M, b, i, hb, G, hG, N, -, hc, hN, h⟩ := exists_fsRandom_tree.{u} power
  exact ⟨N, h, hN.continuumEqAleph2In hc,
    hN.not_millerGroupingIn hc
      (RandomEscape.fsRandom_supportedSplittingIn hb hG hc)⟩

/-- `𝔰 = 𝔟 = ℵ₁` and `𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with a Souslin tree and `2^ℵ₁ = 𝔠 = ℵ₂`. Miller
grouping fails. -/
theorem realised_fsRandom_not_grouping :
    ∃ N : CTM.{u}, (withTree false true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerGroupingIn N.carrier :=
  exists_fsRandom_not_grouping false

/-- `𝔰 = 𝔟 = ℵ₁` and `𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with a Souslin tree and `2^ℵ₁ > 𝔠 = ℵ₂`. Miller
grouping fails. -/
theorem realised_fsRandom_power_not_grouping :
    ∃ N : CTM.{u}, (withTree true true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerGroupingIn N.carrier :=
  exists_fsRandom_not_grouping true

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`, with no Souslin tree and `2^ℵ₁ = 𝔠 = ℵ₂`. Miller grouping fails. -/
theorem realised_random_martin_not_grouping :
    ∃ N : CTM.{u}, (withoutTree false true true true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerGroupingIn N.carrier := by
  obtain ⟨V, G, hG, -, -, hc, h⟩ := exists_random_martin.{u}
  exact ⟨_, h, hc, (randomPoset_aleph2_supportedSplittingIn V hG hc).not_millerGroupingIn⟩

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`, with no Souslin tree and `2^ℵ₁ > 𝔠`. Miller grouping fails. -/
theorem realised_random_martin_power_not_grouping :
    ∃ N : CTM.{u}, (withoutTree true true true true false true false false).Holds N.carrier ∧
      ¬ MillerGroupingIn N.carrier := by
  obtain ⟨N, h, hs⟩ := realised_random_martin_power_splitting.{u}
  exact ⟨N, h, hs.not_millerGroupingIn⟩

/-- `𝔰 = 𝔟 = cov(ℳ) = ℵ₁` and `𝔡, non(ℳ) > ℵ₁`, with no Souslin tree and `2^ℵ₁ = 𝔠 = ℵ₂`. Miller
grouping fails. -/
theorem realised_random_keeping_not_grouping :
    ∃ N : CTM.{u}, (withoutTree false true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerGroupingIn N.carrier := by
  obtain ⟨V, G, hG, -, -, -, -, hc, h⟩ := exists_random_keeping.{u}
  exact ⟨_, h, hc, (randomPoset_aleph2_supportedSplittingIn V hG hc).not_millerGroupingIn⟩

/-- `𝔰 = 𝔟 = cov(ℳ) = ℵ₁` and `𝔡, non(ℳ) > ℵ₁`, with no Souslin tree and `2^ℵ₁ > 𝔠`. Miller
grouping fails. -/
theorem realised_random_keeping_power_not_grouping :
    ∃ N : CTM.{u}, (withoutTree true true false true false true false false).Holds N.carrier ∧
      ¬ MillerGroupingIn N.carrier := by
  obtain ⟨N, h, hs⟩ := realised_random_keeping_power_splitting.{u}
  exact ⟨N, h, hs.not_millerGroupingIn⟩

end UniverseProfile

end TopologyByExample.Forcing
