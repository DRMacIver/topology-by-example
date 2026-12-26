/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.JointProfiles.RandomCohen
import all TopologyByExample.Forcing.JointProfiles.RandomCohen
public import TopologyByExample.Forcing.MillerModels.RandomModels
import all TopologyByExample.Forcing.MillerModels.RandomModels
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
public import TopologyByExample.Forcing.FiniteSupportAlpha.NullUniformity
import TopologyByExample.Forcing.FiniteSupportAlpha.NullCoveringModels
public import TopologyByExample.Forcing.ColumnModels.RandomReadingsInternal
public import TopologyByExample.Forcing.ColumnModels.RandomSystem

/-!
# The random model with random readings

Add `ℵ₂` random reals to a model of the generalised continuum hypothesis. The extension has a
system of random readings, by `RandomColumns.ae_randomReadingsAt`, and a last step which forces
with a Souslin tree or collapses the power set of `ω₁` does not change this. Hence in the random
model with its full profile, `𝔠 = ℵ₂ = 2^ℵ₁` and every separable sequentially compact compact
Hausdorff space has at most `𝔠` points
(`RandomReadingsIn.separableSeqCompactCardinality`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open MeasureTheory

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The last step does not change `ω₂`. -/
theorem LastStep.aleph2In_eq {W N : CTM.{u}} (h : LastStep W N) :
    aleph2In N.carrier = aleph2In W.carrier := by
  cases h with
  | refl => rfl
  | souslinTree hS hT hG => exact ccc_alephNatIn_eq W _ (b3SouslinTreePoset_hasCCC _ hS hT) hG 2
  | collapse hG => exact (collapseAleph2_noNewAleph1Sequences W _ hG).aleph2In_eq

/-- The last step preserves random readings. -/
theorem LastStep.randomReadingsIn {W N : CTM.{u}} (h : LastStep W N)
    (hW : RandomReadingsIn W.carrier) : RandomReadingsIn N.carrier := by
  have hs := h.sameReals
  have hP : powersetIn N.carrier ZFSet.omega = powersetIn W.carrier ZFSet.omega := by
    cases h with
    | refl => rfl
    | souslinTree hS hT hG => exact souslinTree_powersetIn_omega_eq W hS hT hG
    | collapse hG => exact (collapseAleph2_noNewAleph1Sequences W _ hG).powersetIn_omega_eq
  unfold RandomReadingsIn
  rw [hs.aleph1, h.aleph2In_eq]
  exact RandomReadingsAt.mono hW hs.subset hP

/-- Over a model of the continuum hypothesis, some extension by `ℵ₂` random reals has random
readings. -/
theorem exists_randomAleph2_randomReadingsIn (M : CTM.{u}) (hM : CHIn M.carrier) :
    ∃ (G : Set ZFSet.{u}) (hG : IsGeneric (randomAleph2 M) G),
      RandomReadingsIn (M.extend _ hG).carrier := by
  have hω2 : ZFSet.omega ⊆ aleph2In M.carrier := omega_subset_alephNatIn 2
  have := RandomColumns.ae_randomReadingsAt M aleph2In_mem hω2 isOrdinal_aleph2In aleph1In_mem
    isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
    (fun γ hγ ↦ hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hγ) hM
    (b3_hasInjectionIn_funsIn_omega_aleph1_of_ch hM)
  obtain ⟨x, hG, h⟩ := this.exists
  refine ⟨_, hG, ?_⟩
  unfold RandomReadingsIn
  rwa [ccc_aleph1In_eq M _ (randomPoset_hasCCC _ _) hG,
    ccc_aleph2In_eq M _ (randomPoset_hasCCC _ _) hG]

namespace UniverseProfile

/-- `𝔡 = ℵ₁ < non(ℳ)`, with a Souslin tree, `2^ℵ₁ = 𝔠`, `cov(𝒩) = 𝔠 = ℵ₂`, random readings
and without the Miller principles. -/
theorem realised_random_randomReadings :
    ∃ N : CTM.{u}, (withTree false true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NullCoveringEqContinuumIn N.carrier ∧
      NoMillerPrinciplesIn N.carrier ∧ RandomReadingsIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  obtain ⟨G, hG, hr⟩ := exists_randomAleph2_randomReadingsIn M hM.ch
  have hd := chIn_implies_dominatingNumberEqAleph1In hM.ch
  have hb := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd
  have hf := Bool.false_ne_true
  obtain ⟨hR, N, hN, h⟩ := hM.treeBase.exists_withTree_of_random (continuum_le_of_ch hM.ch) hG
    (iff_of_false hf (not_not_intro hb)) (iff_of_false hf (not_not_intro hd))
    (not_borelIn_of_boundingNumberEqAleph1In
      ((randomPoset_boundingNumberEqAleph1In_iff M _ _ hG).mpr hb))
    (iff_of_true rfl (randomAleph2_closedPartitionIn M hG hM.ch)) (by simp)
  exact ⟨N, h, hN.continuumEqAleph2In hR.continuum,
    hN.nullCoveringEqContinuumIn_of_random hR.continuum, hN.noMillerPrinciplesIn hR.continuum
    (randomPoset_aleph2_noMillerPrinciplesIn M hG hR.continuum), hN.randomReadingsIn hr⟩

end UniverseProfile

end TopologyByExample.Forcing

assert_standard_axioms TopologyByExample.Forcing.UniverseProfile.realised_random_randomReadings
assert_standard_axioms TopologyByExample.Forcing.RandomColumns.ae_randomReadingsAt
assert_standard_axioms
  TopologyByExample.Forcing.RandomReadingsIn.separableSeqCompactCardinality
