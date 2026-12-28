/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Forcing.Principles.TrivialAutomorphisms
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.AutomorphismModels.Reaching.SilverCohen
import TopologyByExample.Forcing.Constructible.DiamondStat.Model
import TopologyByExample.Forcing.OneSidedCoding.LargeCover
import TopologyByExample.Forcing.OstaszewskiFull.Linked
import TopologyByExample.Forcing.SplittingTrees.Catching

/-!
# Trivial automorphisms with a Q-set and large covering

At limit stages use Cohen forcing on a reaching set and Silver forcing on its
complement. As both forcings preserve all rows, we can add the one-sided codes
along with Cohen reals and the iterands controlling splitting and uniformity.
The theorem on automorphisms applies to this iteration because all stages
preserve escaping pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u


namespace TopologyByExample.Forcing.BranchingTower

open TransitiveModel ProperIteration ProperPreservation PartitionForcing.Different
open TrivialGluing TrivialInPowerRows MillerReflect Silver UniverseProfile

private theorem exists_trivial_of_largeCover (s n sh : Bool) (h : n = false → s = true) :
    ∃ N : CTM.{u}, (withQSet s false true true n false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier := by
  obtain ⟨M, hL, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  have hM : IsGround M.carrier false :=
    ⟨hD, fun _ ↦ hGCH, fun h ↦ (Bool.false_ne_true h).elim⟩
  obtain ⟨T, hT, h₁, h₂⟩ := exists_reaching_split (diamondStatIn_of_satisfies_axL hL)
  let A := mix (cohenSpec M aleph2In_mem isOrdinal_aleph2In) (silverSpec M) hT
  have hpic : Supplies A (fun N Q ↦ IsPicIn N.carrier Q) :=
    supplies_mix _ (supplies_cohen_isPicIn M _ _) supplies_silver_isPicIn
  have hrows : Supplies A (fun N Q ↦ RowHitting.RowPreserving N.carrier Q) :=
    supplies_mix _ (supplies_cohen_rowPreserving M _ _) supplies_silver_rowPreserving
  have hs : Supplies A PreservesSouslin :=
    supplies_mix _ (supplies_cohen_preservesSouslin M _ _) supplies_silver_preservesSouslin
  obtain ⟨S, hAll, -, hlim, he, G, hG, hp, hc⟩ :=
    exists_qSet_largeCover_extension hM hpic hrows
      (.mix _ (cohenBounded M).spec_small silverSpec_small) hs s n sh h
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have key {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph2In M.carrier)
      (h : CountablyBounded (M.extend _ hG).carrier ξ) : SameStage S A ξ :=
    hlim ξ hξ (isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hξ)
      (hsub (TransitiveModel.trans aleph2In_mem hξ)) h)
  refine ⟨_, hp, hc, automorphismsInducedIn_of_silver hAll hM.ch he.stage hG h₂ h₁
    (fun ξ hξ hT h ↦ ?_) fun ξ hξ hT h ↦ ?_⟩
  · exact ((key hξ h).trans (.mix_right _ (ZFSet.mem_sdiff.mp hT).2)).stage supplies_silver hξ _
  · exact ((key hξ h).trans (.mix_left _ hT)).stage (supplies_cohen_catching M _ _) hξ _

/-- Trivial automorphisms and a Q-set with small bounding, large covering and large
uniformity. Either splitting number is possible, with or without a Souslin tree. -/
theorem exists_qSet_largeCover_automorphismsInduced (s sh : Bool) :
    ∃ N : CTM.{u}, (withQSet s false true true true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  exists_trivial_of_largeCover s true sh fun h ↦ (Bool.false_ne_true h.symm).elim

/-- Trivial automorphisms and a Q-set with small uniformity and large covering,
with or without a Souslin tree. -/
theorem exists_qSet_smallUniformity_automorphismsInduced (sh : Bool) :
    ∃ N : CTM.{u}, (withQSet true false true true false false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  exists_trivial_of_largeCover true false sh fun _ ↦ rfl

assert_standard_axioms exists_qSet_largeCover_automorphismsInduced
assert_standard_axioms exists_qSet_smallUniformity_automorphismsInduced

end TopologyByExample.Forcing.BranchingTower
