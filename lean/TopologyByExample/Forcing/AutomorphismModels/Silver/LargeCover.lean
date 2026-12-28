/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.LargeCover
public import TopologyByExample.Forcing.MergingFamilies.Filling
public import TopologyByExample.Forcing.Principles.TrivialAutomorphisms
public import TopologyByExample.Forcing.SouslinFree.Countable.PairRows
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.AutomorphismModels.Reaching.SilverCohen
import TopologyByExample.Forcing.Constructible.DiamondStat.Model
import TopologyByExample.Forcing.FilterLaver.StepFilled
import TopologyByExample.Forcing.MergingFamilies.Schedule
import TopologyByExample.Forcing.OstaszewskiFull.Linked
import TopologyByExample.Forcing.SplittingTrees.Catching
import TopologyByExample.Forcing.SplittingTrees.GuessBeside

/-!
# Trivial automorphisms and filled pointed families with a Q-set

Use four disjoint sets of stages. Two reaching sets provide Silver and Cohen
reals. A third supports guesses of compact families in the case without
Souslin trees. A fourth supports the stationary book for merging trees.
These iterands preserve arbitrary rows, so the one-sided coding and the
choices controlling splitting and uniformity still preserve escaping pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.BranchingTower

open TransitiveModel ProperIteration ProperPreservation PartitionForcing.Different
open FarQSetRows
open TrivialGluing TrivialInPowerRows MillerReflect Silver UniverseProfile

private theorem exists_trivial_of_largeCover (s n sh : Bool) (h : n = false → s = true) :
    ∃ N : CTM.{u}, (withQSet s false true true n false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier ∧
      MergeTree.PointedFilledIn N.carrier ∧ UnseparatedStepsIn N.carrier ∧
      (sh = true → SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier) := by
  obtain ⟨M, hL, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  have hM : IsGround M.carrier false :=
    ⟨hD, fun _ ↦ hGCH, fun h ↦ (Bool.false_ne_true h).elim⟩
  have hd := diamondStatIn_of_satisfies_axL hL
  obtain ⟨U, disj, hu⟩ := exists_disjoint_guesses hd
  obtain ⟨F⟩ := FarRelationRows.exists_book M hd
  obtain ⟨g, hg, hgg, hG2⟩ := (hu 2).2.2
  let B : FarRelationRows.Book M := { F with g := g, g_mem := hg, guessing := hgg }
  obtain ⟨g', hg', hgg', hG3⟩ := (hu 3).2.2
  obtain ⟨b, hb, -, hguess⟩ := FilterLaver.Iteration.exists_stationary_book_on hGCH hg' hgg' hG3
  obtain ⟨I, hI⟩ := MergeTree.exists_isMerger (hasDefinableChoice_of_axL hL) hb
  let A := mix (silverSpec M) (mix (cohenSpec M aleph2In_mem isOrdinal_aleph2In)
    (I.spec aleph2In_mem isOrdinal_aleph2In) (hu 1).1) (hu 0).1
  have hpic : Supplies A (fun N Q ↦ IsPicIn N.carrier Q) :=
    supplies_mix _ supplies_silver_isPicIn (supplies_mix _ (supplies_cohen_isPicIn M _ _) hI.pic)
  have hrows : Supplies A (fun N Q ↦ RowHitting.RowPreserving N.carrier Q) :=
    supplies_mix _ supplies_silver_rowPreserving (supplies_mix _
      (supplies_cohen_rowPreserving M _ _) (hI.supplies fun _ _ _ hH ↦
        MergeTree.poset_rowPreserving hH))
  have hs : Supplies A PreservesSouslin :=
    supplies_mix _ supplies_silver_preservesSouslin (supplies_mix _
      (supplies_cohen_preservesSouslin M _ _) (hI.supplies fun N _ _ hH _ hG _ hT hs ↦
        MergeTree.poset_souslin N hH hT hs hG))
  obtain ⟨S, hAll, hsmall, hlim, he, G, hG, hp, hc, hpoints⟩ :=
    exists_qSet_largeCover_points_extension hM (hu 2).1 B hG2 hpic hrows
      (.mix _ silverSpec_small (.mix _ (cohenBounded M).spec_small hI.small)) hs s n sh h
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have key {i : ℕ} (hi : i ≠ 2) {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph2In M.carrier)
      (ht : ξ ∈ U i) (h : CountablyBounded (M.extend _ hG).carrier ξ) : SameStage S A ξ :=
    hlim ξ hξ (isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hξ)
      (hsub (TransitiveModel.trans aleph2In_mem hξ)) h) (disj i 2 hi ξ ht)
  refine ⟨_, hp, hc, automorphismsInducedIn_of_silver hAll hM.ch he.stage hG
    (hu 0).2.1 (hu 1).2.1 (fun ξ hξ ht h ↦ ?_) (fun ξ hξ ht h ↦ ?_),
    hI.pointedFilledIn hguess hAll hM.ch hsmall (fun α hα hl ht ↦ ?_) hG
      (continuumEqAleph2In_implies_not_chIn hc),
    unseparatedStepsIn_of_keepsEscape hAll hM.ch he hG, hpoints⟩
  · exact ((key (by decide) hξ ht h).trans (.mix_left _ ht)).stage supplies_silver hξ _
  · exact ((key (by decide) hξ ht h).trans
      ((SameStage.mix_right _ (disj 1 0 (by decide) ξ ht)).trans (.mix_left _ ht))).stage
        (supplies_cohen_catching M _ _) hξ _
  · exact (hlim α hα hl (disj 3 2 (by decide) α ht)).trans
      ((SameStage.mix_right _ (disj 3 0 (by decide) α ht)).trans
        (.mix_right _ (disj 3 1 (by decide) α ht)))

/-- Trivial automorphisms, filled pointed families, inseparable steps and a Q-set with
small bounding and large covering and uniformity. In the case without Souslin trees
the extension has both free sequences and compact points. -/
theorem exists_qSet_largeCover_automorphismsInduced (s sh : Bool) :
    ∃ N : CTM.{u}, (withQSet s false true true true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier ∧
      MergeTree.PointedFilledIn N.carrier ∧ UnseparatedStepsIn N.carrier ∧
      (sh = true → SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier) :=
  exists_trivial_of_largeCover s true sh fun h ↦ (Bool.false_ne_true h.symm).elim

/-- The same principles with small uniformity and large covering. -/
theorem exists_qSet_smallUniformity_automorphismsInduced (sh : Bool) :
    ∃ N : CTM.{u}, (withQSet true false true true false false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier ∧
      MergeTree.PointedFilledIn N.carrier ∧ UnseparatedStepsIn N.carrier ∧
      (sh = true → SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier) :=
  exists_trivial_of_largeCover true false sh fun _ ↦ rfl

assert_standard_axioms exists_qSet_largeCover_automorphismsInduced
assert_standard_axioms exists_qSet_smallUniformity_automorphismsInduced

end TopologyByExample.Forcing.BranchingTower
