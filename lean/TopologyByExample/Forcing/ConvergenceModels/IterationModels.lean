/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Iterations
public import TopologyByExample.Forcing.ConvergenceModels.LastStep
public import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.ConvergenceModels.Rows.Requirements
import TopologyByExample.Forcing.SouslinFree.Countable.MillerStep
import TopologyByExample.Forcing.PartitionTight.SacksRows
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.BoundedLocalization.Models
import TopologyByExample.Forcing.Miller.Model
import all TopologyByExample.Forcing.JointProfiles.IterationPower
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.SouslinExtension.Models

/-!
# The splitting columns condition in the Miller and Sacks models

Miller forcing and Sacks forcing are row preserving, so in the Miller and the Sacks models, also in
their variants without Souslin trees, every free filter and every dense family of infinite sets of
naturals are tested by at most `ℵ₁` sets. If moreover `2^ℵ₁ = 𝔠`, then the splitting columns
condition holds. We realise it together with the profiles of these models, with bounded localisation
and, in the Sacks model, with the slalom property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingColumns

open TransitiveModel ProperIteration PartitionForcing ProperPreservation

variable {M : CTM.{u}} {G : Set ZFSet.{u}}

/-- The iterands of the Miller iteration are row preserving for all index sets. -/
theorem supplies_miller_rowPreserving :
    Supplies (millerIterSpec M) fun N Q ↦ IndexedRows.RowPreserving N.carrier Q :=
  supplies_miller.mono fun _ _ h ↦ h ▸
    IndexedRows.rowPreserving_of_meetsTraces RowHitting.meetsTraces_miller

/-- The iterands of the Sacks iteration are row preserving for all index sets. -/
theorem supplies_sacks_rowPreserving :
    Supplies (sacksIterSpec M) fun N Q ↦ IndexedRows.RowPreserving N.carrier Q :=
  supplies_sacks.mono fun _ _ h ↦ h ▸
    IndexedRows.rowPreserving_of_meetsTraces PartitionTight.meetsTraces_sacks

/-- Small testing families in the Miller model. -/
theorem smallTestsIn_miller (hCH : CHIn M.carrier) (hG : IsGeneric (millerIterPoset M) G) :
    SmallTestsIn (M.extend _ hG).carrier :=
  smallTestsIn_iteration allPic_miller supplies_miller_rowPreserving.stage hCH hG

/-- Small testing families in the Sacks model. -/
theorem smallTestsIn_sacks (hCH : CHIn M.carrier) (hG : IsGeneric (sacksIterPoset M) G) :
    SmallTestsIn (M.extend _ hG).carrier :=
  smallTestsIn_iteration allPic_sacks supplies_sacks_rowPreserving.stage hCH hG

/-- If `2^ℵ₁ > 𝔠` is false in the profile of the last model, then the last step gives the splitting
columns condition. -/
private theorem splittingColumnsIn_of_holds {v : UniverseProfile} {W N : CTM.{u}}
    (hN : LastStep W N) (hc : ContinuumEqAleph2In W.carrier) (hW : SmallTestsIn W.carrier)
    (h : v.Holds N.carrier) (hv : v.largePower = false) : SplittingColumnsIn N.carrier :=
  hN.splittingColumnsIn hc hW <| not_not.mp fun h' ↦
    Bool.false_ne_true (hv.symm.trans (h.largePower.mpr h'))

/-- **Model 13, the Miller model, with the splitting columns condition.** -/
theorem exists_ctm_model13_miller_splittingColumns :
    ∃ N : CTM.{u}, (MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      MillerApproximationIn N.carrier) ∧ ¬ CHIn N.carrier ∧
      BoundingNumberEqAleph1In N.carrier ∧ ¬ DominatingNumberEqAleph1In N.carrier ∧
      ¬ MartinAxiomAleph1In N.carrier ∧ MeagreCoveringEqAleph1In N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn N.carrier ∧ ExistsBinarySouslinTreeIn N.carrier ∧
      BoundedLocalizationIn N.carrier ∧ SplittingColumnsIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨T, hT, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  obtain ⟨G, hG, -⟩ := exists_generic M (millerIterPoset M) (millerIterPoset M).one_mem_P
  have hc := continuumEqAleph2In_miller hCH hG
  obtain ⟨hp, hpc⟩ := power_of_iteration (hM.gch rfl) allPic_miller (fun _ _ _ ↦ rfl) hG hc
  have h := millerPrinciplesIn_miller M hCH hG
  exact ⟨M.extend _ hG, h, h.2.2.not_chIn, h.1.boundingNumberEqAleph1In,
    h.2.2.not_dominatingNumberEqAleph1In, h.1.not_martinAxiomAleph1In,
    h.1.meagreCoveringEqAleph1In, hc, hp, hpc, ⟨T, subset_genericExtension _ hG.one_mem hT,
      millerIter_preserves_binarySouslinTree M hT hTS hG⟩, boundedLocalizationIn_miller hCH hG,
    (splittingColumnsIn_iff hc).mpr ⟨hp, smallTestsIn_miller hCH hG⟩⟩

/-- **Model B, the Sacks model, with the splitting columns condition.** -/
theorem exists_ctm_modelB_sacks_splittingColumns :
    ∃ N : CTM.{u}, ¬ CHIn N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧ ¬ PowerContinuumGeAlephOmegaIn N.carrier ∧
      (DominatingNumberEqAleph1In N.carrier ∧ BoundingNumberEqAleph1In N.carrier ∧
        SplittingNumberEqAleph1In N.carrier ∧ TowerNumberEqAleph1In N.carrier ∧
        MeagreCoveringEqAleph1In N.carrier ∧ MeagreUniformityEqAleph1In N.carrier ∧
        ExistsLuzinSetIn N.carrier ∧ ExistsSierpinskiSetIn N.carrier ∧
        ExistsBinarySouslinTreeIn N.carrier ∧ ClosedPartitionIn N.carrier) ∧
      SlalomPropertyIn N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      SplittingColumnsIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨G, hG, -⟩ := exists_generic M (sacksIterPoset M) (sacksIterPoset M).one_mem_P
  have hc := continuumEqAleph2In_sacks hCH hG
  obtain ⟨hp, hpc⟩ := power_of_iteration (hM.gch rfl) allPic_sacks (fun _ _ _ ↦ rfl) hG hc
  exact ⟨M.extend _ hG, continuumEqAleph2In_implies_not_chIn hc, hc, hp, hpc,
    sacks_invariants hM.diamond hG, slalomPropertyIn_sacks hCH hG,
    boundedLocalizationIn_sacks hCH hG,
    (splittingColumnsIn_iff hc).mpr ⟨hp, smallTestsIn_sacks hCH hG⟩⟩

open UniverseProfile

/-- `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`, with `2^ℵ₁ = 𝔠 = ℵ₂`, bounded localisation and the splitting
columns condition. -/
theorem realised_miller_splittingColumns :
    ∃ N : CTM.{u}, (withTree false true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      SplittingColumnsIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_miller_tree.{u} false
  exact ⟨N, h, hN.continuumEqAleph2In hc,
    hN.boundedLocalizationIn (boundedLocalizationIn_miller hM.ch hG),
    splittingColumnsIn_of_holds hN hc (smallTestsIn_miller hM.ch hG) h rfl⟩

/-- `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`, with `2^ℵ₁ = 𝔠 = ℵ₂`, no Souslin trees, bounded
localisation and the splitting columns condition. -/
theorem realised_miller_noTree_splittingColumns :
    ∃ N : CTM.{u}, (withoutTree false true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      SplittingColumnsIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_miller_noTree.{u} false
  have hA : Supplies (millerIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller
  exact ⟨N, h, hN.continuumEqAleph2In hc, hN.boundedLocalizationIn
      (boundedLocalizationIn_alternate_treePoset _ _ hM.ch hA supplies_miller_hasLaverProperty hG),
    splittingColumnsIn_of_holds hN hc
      (smallTestsIn_souslinFree hA supplies_miller_rowPreserving hM.ch hG) h rfl⟩

/-- `𝔡 = non(ℳ) = ℵ₁`, with a partition of Cantor space into `ℵ₁` closed sets, with
`2^ℵ₁ = 𝔠 = ℵ₂`, the slalom property, bounded localisation and the splitting columns condition. -/
theorem realised_sacks_splittingColumns :
    ∃ N : CTM.{u}, (withTree false true false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier ∧ SplittingColumnsIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_sacks_tree.{u} false
  exact ⟨N, h, hN.continuumEqAleph2In hc,
    hN.slalomPropertyIn (slalomPropertyIn_sacks hM.ch hG),
    hN.boundedLocalizationIn (boundedLocalizationIn_sacks hM.ch hG),
    splittingColumnsIn_of_holds hN hc (smallTestsIn_sacks hM.ch hG) h rfl⟩

/-- `𝔡 = non(ℳ) = ℵ₁`, with a partition of Cantor space into `ℵ₁` closed sets, with
`2^ℵ₁ = 𝔠 = ℵ₂`, no Souslin trees, the slalom property, bounded localisation and the splitting
columns condition. -/
theorem realised_sacks_noTree_splittingColumns :
    ∃ N : CTM.{u}, (withoutTree false true false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SlalomPropertyIn N.carrier ∧
      BoundedLocalizationIn N.carrier ∧ SplittingColumnsIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_sacks_noTree.{u} false
  have hA : Supplies (sacksIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_sacks.mono fun _ _ h ↦ h ▸ isPicIn_sacks
  have hd : DominatingNumberEqAleph1In (M.extend _ hG).carrier :=
    hN.dominatingNumberEqAleph1In_iff.mp
      (not_not.mp fun hd ↦ Bool.false_ne_true (h.largeDominating.mpr hd))
  exact ⟨N, h, hN.continuumEqAleph2In hc, hN.slalomPropertyIn
      (slalomPropertyIn_souslinFree hM.ch hA supplies_sacks_hasLaverProperty hG hd),
    hN.boundedLocalizationIn
      (boundedLocalizationIn_alternate_treePoset _ _ hM.ch hA supplies_sacks_hasLaverProperty hG),
    splittingColumnsIn_of_holds hN hc
      (smallTestsIn_souslinFree hA supplies_sacks_rowPreserving hM.ch hG) h rfl⟩

end TopologyByExample.Forcing.SplittingColumns

assert_standard_axioms
  TopologyByExample.Forcing.SplittingColumns.exists_ctm_model13_miller_splittingColumns
assert_standard_axioms
  TopologyByExample.Forcing.SplittingColumns.exists_ctm_modelB_sacks_splittingColumns
assert_standard_axioms TopologyByExample.Forcing.SplittingColumns.realised_miller_splittingColumns
assert_standard_axioms
  TopologyByExample.Forcing.SplittingColumns.realised_miller_noTree_splittingColumns
assert_standard_axioms TopologyByExample.Forcing.SplittingColumns.realised_sacks_splittingColumns
assert_standard_axioms
  TopologyByExample.Forcing.SplittingColumns.realised_sacks_noTree_splittingColumns
