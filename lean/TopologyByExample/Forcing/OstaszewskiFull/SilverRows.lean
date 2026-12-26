/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Internal
public import TopologyByExample.Forcing.SilverModels.Models
public import TopologyByExample.Forcing.OstaszewskiFull.Steps
public import TopologyByExample.Forcing.OstaszewskiFull.Meets
import TopologyByExample.Forcing.BoundedLocalization.Models
import TopologyByExample.Forcing.ConvergenceModels.IterationModels
import TopologyByExample.Forcing.ConvergenceModels.MoreIterationModels
import TopologyByExample.Forcing.CreatureModel.MillerSouslin
import TopologyByExample.Forcing.ProperModels.TreeIterand
import TopologyByExample.Forcing.MillerModels.CollapseModels
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.PartitionPromise.Rows
import TopologyByExample.Forcing.PartitionPromise.SouslinFree
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.ProperPreservation.Model
import TopologyByExample.Forcing.OstaszewskiFull.Miller
import all TopologyByExample.Forcing.OstaszewskiFull.MoreRows

/-!
# Models of Miller and Silver forcing with a countably compact dense system

Miller forcing and Silver forcing meet dense sets of countable elementary submodels, so they keep
full systems of neighbourhoods. Hence the models obtained by alternating them, with a Souslin tree
or with a further iterand destroying all Souslin trees, have a countably compact dense system of
neighbourhoods on `ω₁`. We state this together with the profiles of these models and the other
principles which are known there.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation UniverseProfile SubOstaszewski Silver
open PartitionForcing hiding stagePoset
open PartitionForcing.Different PartitionPromise RowHitting

variable {M : CTM.{u}}

/-- Posets which meet dense sets keep full systems. -/
theorem SubOstaszewski.keepsFull_of_meetsDense {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (hQ : MeetsDense N.carrier Q) (hp : IsProperIn N.carrier Q) : KeepsFull N Q :=
  fun _ hT h hf _ hH ↦ isFullIn_of_meetsDense hQ hT h hf hH (proper_preserves_aleph1 N Q hp hH)

/-- The iterands of the Miller iteration keep full systems. -/
theorem SubOstaszewski.supplies_miller_keepsFull : Supplies (millerIterSpec M) KeepsFull :=
  supplies_miller.mono fun _ _ h ↦ h ▸
    keepsFull_of_meetsDense meetsDense_miller millerPoset_isProper

/-- The iterands of the Silver iteration keep full systems. -/
theorem SubOstaszewski.supplies_silver_keepsFull : Supplies (silverSpec M) KeepsFull :=
  supplies_silver_finitelyDecisive.mono fun _ _ ↦ keepsFull_of_finitelyDecisive

/-- The iterands of the Silver iteration preserve indexed rows. -/
private theorem supplies_silver_indexedRows :
    Supplies (silverSpec M) fun N Q ↦ IndexedRows.RowPreserving N.carrier Q :=
  supplies_silver_finitelyDecisive.mono fun _ _ h ↦
    IndexedRows.rowPreserving_of_meetsTraces (meetsTraces_of_finitelyDecisive h)

/-- **The model of Miller and Silver forcing with a Souslin tree and with a countably compact dense
system.** The model has the invariants of the Miller model, a Souslin tree and no uncountable
`Q`-sets. No family of `ℵ₁` infinite sets of natural numbers is unsplit. Bounded localisation and a
countably compact dense system of neighbourhoods on `ω₁` hold, with either value of `2^ℵ₁ > 𝔠`. If
`2^ℵ₁ = 𝔠` the model satisfies the splitting columns condition. -/
theorem realised_miller_silver_tree_compactDenseSystem (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier ∧
      ¬ MillerReapingIn N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      (power = false → SplittingColumns.SplittingColumnsIn N.carrier) := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  have hCH := hM.ch
  have hAll : AllPic (alternate (millerIterSpec M) (silverSpec M)) :=
    allPic_alternate (supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller) supplies_silver_isPicIn
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (alternate (millerIterSpec M)
    (silverSpec M)) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hc := hAll.continuumEqAleph2In hCH hG
    (supplies_silver_addsSplitting.mono fun _ _ h ↦ h.addsReal).cofinally_right
  have hn : MeagreUniformityEqAleph1In (M.extend _ hG).carrier :=
    csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2 (fun γ hγ K hK ↦
      alternate_stage (Φ := fun N Q ↦ RowPreserving N.carrier Q)
        (supplies_miller.mono fun _ _ h ↦ h ▸ RowHitting.rowPreserving_miller)
        supplies_silver_rowPreserving hγ hK) (ZFSet.mem_insert _ _) hG
  have hv := InvariantValues.of_miller hn
    ((allLaver_alternate supplies_miller_hasLaverProperty
      supplies_silver_hasLaverProperty).meagreCoveringEqAleph1In hAll.proper hCH hG)
    (hAll.not_dominating hCH hG supplies_miller_addsUnbounded.cofinally_left)
  obtain ⟨T, hTM, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  have hT := souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH ↦
    alternate_stage (supplies_miller.mono fun N _ h ↦ h ▸ CreatureModel.preservesSouslin_miller N)
      supplies_silver_preservesSouslin hγ hK H hH T
      (subset_genericExtension _ hK.one_mem hTM)) hTM hTS _ (ZFSet.mem_insert _ _) G hG
  obtain ⟨N, hN, hWN, h⟩ := exists_withTree_noNewAleph1Sequences power _ (hv.cell_withTree true hc
    (iff_of_true rfl (hAll.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl))))
    ⟨T, subset_genericExtension _ hG.one_mem hTM, hT⟩ hc
  refine ⟨N, h, hN.continuumEqAleph2In hc, (hWN.existsFullSystemIn (existsFullSystemIn_iteration
    hM.diamond hAll.proper (fun _ hγ _ hK ↦ alternate_stage supplies_miller_keepsFull
      supplies_silver_keepsFull hγ hK) hG)).existsCompactDenseSystemIn,
    hN.millerReapingIn_iff.not.mpr (hAll.not_millerReaping hCH hG
      supplies_silver_addsSplitting.cofinally_right),
    hN.boundedLocalizationIn ((allLaver_alternate supplies_miller_hasLaverProperty
      supplies_silver_hasLaverProperty).boundedLocalizationIn hAll hCH hG), ?_⟩
  rintro rfl
  exact hN.splittingColumnsIn hc (SplittingColumns.smallTestsIn_iteration hAll
    (fun _ hγ _ hK ↦ alternate_stage SplittingColumns.supplies_miller_rowPreserving
      supplies_silver_indexedRows hγ hK) hCH hG)
    (not_not.mp fun h' ↦ Bool.false_ne_true (h.largePower.mpr h'))

/-- **The model of Miller and Silver forcing without Souslin trees and with a countably compact
dense system.** The model has the invariants of the Miller model, no Souslin trees and no
uncountable `Q`-sets. No family of `ℵ₁` infinite sets of natural numbers is unsplit. Bounded
localisation and a countably compact dense system of neighbourhoods on `ω₁` hold, with either value
of `2^ℵ₁ > 𝔠`. If `2^ℵ₁ = 𝔠` the model satisfies the splitting columns condition. -/
theorem realised_miller_silver_noTree_compactDenseSystem (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier ∧
      ¬ MillerReapingIn N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      (power = false → SplittingColumns.SplittingColumnsIn N.carrier) := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h, hc', hr⟩ := exists_miller_silver_noTree.{u} power
  have hA : Supplies (limitMix (silverSpec M) (millerIterSpec M))
      fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_limitMix supplies_silver_isPicIn (supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller)
  have hS := (souslinFree_spec hM.ch (hM.large rfl) hA
    (supplies_limitMix (supplies_silver_addsSplitting.mono fun _ _ h ↦ h.addsReal)
      (supplies_miller.mono fun _ _ h ↦ h ▸ addsReal_miller _)) hG).2.2.1
  refine ⟨N, h, hc', (hN.existsFullSystemIn hS (existsFullSystemIn_souslinFree hM.diamond hA
    (supplies_limitMix supplies_silver_keepsFull supplies_miller_keepsFull)
      hG)).existsCompactDenseSystemIn, hr,
    hN.boundedLocalizationIn (boundedLocalizationIn_alternate_treePoset _ _ hM.ch hA
      (supplies_limitMix (Φ := fun _ Q ↦ HasLaverProperty Q) supplies_silver_hasLaverProperty
        supplies_miller_hasLaverProperty) hG), ?_⟩
  rintro rfl
  exact hN.splittingColumnsIn hc (SplittingColumns.smallTestsIn_souslinFree hA
    (supplies_limitMix supplies_silver_indexedRows SplittingColumns.supplies_miller_rowPreserving)
    hM.ch hG)
    (not_not.mp fun h' ↦ Bool.false_ne_true (h.largePower.mpr h'))

end TopologyByExample.Forcing
