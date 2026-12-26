/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.BinarySouslinTree
public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.OstaszewskiTrees.CompactBridge
public import TopologyByExample.Forcing.OstaszewskiTrees.CompactSyntax
import TopologyByExample.Forcing.NoNewReals.Main
import TopologyByExample.Forcing.OstaszewskiFull.Ground
import TopologyByExample.Forcing.OstaszewskiTrees.Iterate

/-!
# A countably compact dense system with CH and without Souslin trees

In a model of diamond there is a dense system of neighbourhoods on `ω₁` in which every sequence has
a cluster point. The countable support iteration of length `ω₂` of the tree poset preserves it and
CH, and it destroys all Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel SubOstaszewski ProperIteration CSIter

/-- **There is a countable transitive model of CH without Souslin trees which has a countably
compact dense system of neighbourhoods on `ω₁`.** The remaining universe properties are the values
of the profile. -/
theorem exists_ctm_compactDenseSystem_continuumHypothesis_souslinHypothesis :
    ∃ N : CTM.{u}, (UniverseProfile.continuumHypothesis true).Holds N.carrier ∧
      ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, -, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  obtain ⟨T, hT, h, hc⟩ := exists_compactSystem_of_diamondIn hD
  have hκ : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have ho : (aleph2In M.carrier).IsOrdinal := isOrdinal_aleph2In
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (TreePoset.iterSpec M hκ ho) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  obtain ⟨-, hCH, hS⟩ := NoNewReals.iterSpec_spec (gchIn_implies_chIn hGCH) hκ ho hG
  exact ⟨_, UniverseProfile.holds_continuumHypothesis hCH true (by simp [hS]), T,
    subset_genericExtension _ hG.one_mem hT, denseSystem_iterSpec hT h hc hκ ho hG⟩

/-- A closed sentence expressing the existence of a countably compact dense system of neighbourhoods
on `ω₁`. -/
def compactDenseSystemSentence : ZFFormula :=
  ExistsCompactDenseSystemIn.exists_sentence.choose

/-- The sentence has its intended meaning in each transitive model. -/
theorem compactDenseSystemSentence_iff (N : Set ZFSet.{0}) [TransitiveModel N] :
    Satisfies N compactDenseSystemSentence ↔ ExistsCompactDenseSystemIn N :=
  ExistsCompactDenseSystemIn.exists_sentence.choose_spec.2 N

/-- **It is consistent with ZFC that there is a countably compact dense system of neighbourhoods on
`ω₁`, that CH holds and that there are no Souslin trees.** -/
def compactDenseSystemSouslinHypothesisConsistent : ConsistentWithZFC (ExistsCompactDenseSystem ∧
    Cardinal.continuum.{0} = Cardinal.aleph 1 ∧ ¬ SuslinLine.ExistsBinarySouslinTree) where
  sentence := .and compactDenseSystemSentence
    (.and chSentence (.not existsBinarySouslinTreeSentence))
  isSentence := by
    change max _ (max _ _) = 0
    have h : compactDenseSystemSentence.freeBound = 0 :=
      ExistsCompactDenseSystemIn.exists_sentence.choose_spec.1
    rw [h]
    rfl
  faithful := and_congr
    ((compactDenseSystemSentence_iff Set.univ).trans existsCompactDenseSystemIn_univ_iff)
    (and_congr satisfies_chSentence_univ_iff
      (not_congr satisfies_existsBinarySouslinTreeSentence_univ_iff))
  model := by
    obtain ⟨N, hN, hD⟩ :=
      exists_ctm_compactDenseSystem_continuumHypothesis_souslinHypothesis.{0}
    exact ⟨N, (compactDenseSystemSentence_iff N.carrier).mpr hD,
      satisfies_chSentence_iff.mpr (hN.ch.mp rfl),
      fun h ↦ hN.souslinHypothesis.mp rfl (satisfies_existsBinarySouslinTreeSentence_iff.mp h)⟩

end TopologyByExample.Forcing
