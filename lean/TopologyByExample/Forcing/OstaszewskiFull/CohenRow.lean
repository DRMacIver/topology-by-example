/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Internal
public import TopologyByExample.Forcing.JointProfiles.SouslinFree
public import TopologyByExample.Forcing.JointProfiles.StrongPPointInternal
public import TopologyByExample.Forcing.OstaszewskiTrees.Model
import TopologyByExample.Forcing.ConvergenceModels.MoreIterationModels
import TopologyByExample.Forcing.JointProfiles.NoTreeStrongPPoint
import TopologyByExample.Forcing.OstaszewskiTrees.CompactSyntax
import TopologyByExample.Forcing.OstaszewskiFull.Steps
import all TopologyByExample.Forcing.OstaszewskiTrees.Model

/-!
# The Cohen model without Souslin trees has a countably compact dense system

A countable support iteration of length `ω₂` which alternates Cohen forcing with the poset
destroying Souslin trees keeps a full system of neighbourhoods on `ω₁`. We state the profile of the
last model together with the other principles which are known there.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel SubOstaszewski ProperIteration UniverseProfile

/-- **Cohen forcing with countable support and without Souslin trees, with a countably compact dense
system.** The model has the invariants `𝔰 = 𝔟 = non(ℳ) = ℵ₁` and `𝔡 = cov(ℳ) = 𝔠 = ℵ₂`, no Souslin
trees, no uncountable `Q`-sets, no strong P-points and a countably compact dense system of
neighbourhoods on `ω₁`, with either value of `2^ℵ₁ > 𝔠`. If `2^ℵ₁ = 𝔠` it satisfies the splitting
columns condition. -/
theorem realised_cohen_noTree_compactDenseSystem (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier ∧
      NoStrongPPointIn N.carrier ∧
      (power = false → SplittingColumns.SplittingColumnsIn N.carrier) := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_cohen_noTree.{u} power
  have hA := supplies_cohen_isPicIn M aleph2In_mem isOrdinal_aleph2In
  have hS := (souslinFree_spec hM.ch (hM.large rfl) hA (supplies_cohen_addsReal M _ _) hG).2.2.1
  refine ⟨N, h, hN.continuumEqAleph2In hc, (hN.existsFullSystemIn hS
    (existsFullSystemIn_souslinFree hM.diamond hA (supplies_cohen_keepsFull _ _)
      hG)).existsCompactDenseSystemIn, hN.noStrongPPointIn hc (noStrongPPointIn_souslinFree hM.ch hA
        (supplies_cohen_keepsTowers _ _) hG), ?_⟩
  rintro rfl
  exact hN.splittingColumnsIn hc (SplittingColumns.smallTestsIn_souslinFree hA
    (SplittingColumns.supplies_cohen_rowPreserving _ _) hM.ch hG)
      (not_not.mp fun h' ↦ Bool.false_ne_true (h.largePower.mpr h'))

/-- **It is consistent with ZFC that there is a countably compact dense system of neighbourhoods on
`ω₁`, that CH fails and that there are no Souslin trees.** -/
def compactDenseSystemNotCHSouslinHypothesisConsistent : ConsistentWithZFC
    (ExistsCompactDenseSystem ∧ ¬ Cardinal.continuum.{0} = Cardinal.aleph 1 ∧
      ¬ SuslinLine.ExistsBinarySouslinTree) where
  sentence := .and compactDenseSystemSentence
    (.and (.not chSentence) (.not existsBinarySouslinTreeSentence))
  isSentence := by
    change max _ (max _ _) = 0
    have h : compactDenseSystemSentence.freeBound = 0 :=
      ExistsCompactDenseSystemIn.exists_sentence.choose_spec.1
    rw [h]
    rfl
  faithful := and_congr
    ((compactDenseSystemSentence_iff Set.univ).trans existsCompactDenseSystemIn_univ_iff)
    (and_congr (not_congr satisfies_chSentence_univ_iff)
      (not_congr satisfies_existsBinarySouslinTreeSentence_univ_iff))
  model := by
    obtain ⟨N, hN, -, hD, -⟩ := realised_cohen_noTree_compactDenseSystem.{0} true
    exact ⟨N, (compactDenseSystemSentence_iff N.carrier).mpr hD,
      fun h ↦ Bool.false_ne_true (hN.ch.mpr (satisfies_chSentence_iff.mp h)),
      fun h ↦ hN.souslinHypothesis.mp rfl (satisfies_existsBinarySouslinTreeSentence_iff.mp h)⟩

end TopologyByExample.Forcing
