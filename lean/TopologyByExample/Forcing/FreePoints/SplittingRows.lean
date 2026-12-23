/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.FreePoints.Partners
import TopologyByExample.Forcing.CreatureModel.Instance
import TopologyByExample.Forcing.CreatureModel.MillerSouslin
import TopologyByExample.Forcing.CreatureTower.Facts
import TopologyByExample.Forcing.FiniteNorm.Instance
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.FreePoints.Iterand
import all TopologyByExample.Forcing.CreatureModel.Model
import all TopologyByExample.Forcing.CreatureQSet.Params
import all TopologyByExample.Forcing.FiniteNorm.AlternateModel
import all TopologyByExample.Forcing.JointProfiles.CreatureQSets

/-!
# Uncountable `Q`-sets and free sets of points with `𝔟 = cov(ℳ) = ℵ₁ < 𝔡`

The iterations of splitting posets with Miller forcing, or with iterands which add unsplit reals,
give models with an uncountable `Q`-set and `𝔟 = cov(ℳ) = ℵ₁`. At the stages without a task we
alternate a freeing iterand with the second iterand. The profiles do not change, and every point
family has an uncountable free set of points.

The proofs of the profiles repeat those in `Forcing/JointProfiles/CreatureQSets.lean`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different
open CreatureModel ProperPreservation
open PartitionForcing hiding stagePoset
open CreatureQSet hiding Avoiding

/-- **An uncountable `Q`-set and free sets of points with `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = non(ℳ)`.** Some
model without Souslin trees has this profile, and in this model every point family has an
uncountable free set of points. The model is an iteration of splitting posets, of the freeing
iterand alternating with Miller forcing, and of Souslin trees. -/
theorem exists_qSet_splitting_pointFamiliesFreeIn :
    ∃ N : CTM.{u}, (withQSet true false true false true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨J, hJ⟩ := exists_isFreeing M
  obtain ⟨D⟩ := exists_params hCH
  obtain ⟨F, -, -⟩ := CreatureModel.exists_splittingPoset (CreatureTower.treeFacts D)
  obtain ⟨b, hb, hB, hfree⟩ := exists_splitsFreeStages (hM.gch rfl)
  obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
  have hT := isPartner_withTrees hb hk (isPartner_alternate (hJ.isPartner F) (isPartner_miller F))
  have hcof (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) (h : ZFSet.pair β ∅ ∈ b) :=
    (sameStage_withSplitting (F := F) hb hB hβ h).trans
    (sameStage_withTrees (R := alternate J (millerIterSpec M)) hb hk hB hβ h)
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (F.withSplitting hb _)
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hAll := hT.allPic hb
  have hd := hAll.not_dominating hCH hG ((hfree.cofinally hcof).2 _ supplies_miller_addsUnbounded)
  obtain ⟨hQ, hcov, hn, hbd, hs, hc, hp⟩ := hT.last_model hb (hM.gch rfl) hB.1 hB.2 hG
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hBo := not_borelIn_of_boundingNumberEqAleph1In hbd
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨_, holds_withQSet ?_ (iff_of_true rfl
    (no_souslinTree_withTrees hb hk hT.toIsLocalizing hkf hCH hB hG)) hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hbd), hc,
    hJ.pointFamiliesFreeIn hAll hCH (hT.toIsLocalizing.small_conditions hb hCH) hfree
      hcof hG⟩
  constructor <;> simp [withQSet, withTree, *]

/-- **An uncountable `Q`-set and free sets of points with `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`.** Some model
without Souslin trees has this profile, and in this model every point family has an uncountable free
set of points. The model is an iteration of splitting posets, of the freeing iterand alternating
with iterands which add unsplit reals, and of Souslin trees. -/
theorem exists_qSet_unsplit_pointFamiliesFreeIn :
    ∃ N : CTM.{u}, (withQSet false false true false true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨J, hJ⟩ := exists_isFreeing M
  obtain ⟨D⟩ := exists_params hCH
  obtain ⟨F, h𝒲, h𝓑⟩ := CreatureModel.exists_splittingPoset (CreatureTower.treeFacts D)
  obtain ⟨U⟩ : Nonempty (FiniteNorm.UnsplitIteration M F.𝒲 F.𝓑) :=
    h𝒲 ▸ h𝓑 ▸ FiniteNorm.nonempty_unsplitIteration M
  obtain ⟨b, hb, hB, hfree⟩ := exists_splitsFreeStages (hM.gch rfl)
  obtain ⟨k, hk, hkf⟩ := exists_digitCode M.carrier
  have hT := isCompanion_withTrees hb hk
    (isCompanion_alternate (hJ.isCompanion F) (FiniteNorm.isCompanion_unsplit U))
  have hcof (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) (h : ZFSet.pair β ∅ ∈ b) :=
    (sameStage_withSplitting (F := F) hb hB hβ h).trans
    (sameStage_withTrees (R := alternate J U.T) hb hk hB hβ h)
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (F.withSplitting hb _)
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hAll := hT.allPic hb
  obtain ⟨hQ, hcov, hbd, hs, hc, hp⟩ := hT.last_model hb (hM.gch rfl) hB.1 hB.2
    ((hfree.cofinally hcof).2 _ (U.supplies.mono fun _ _ h ↦ h.unsplit)) hG
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hd := mt dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hs
  have hn := mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs
  have hBo := not_borelIn_of_boundingNumberEqAleph1In hbd
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨_, holds_withQSet ?_ (iff_of_true rfl
    (no_souslinTree_withTrees hb hk hT.toIsLocalizing hkf hCH hB hG)) hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hbd), hc,
    hJ.pointFamiliesFreeIn hAll hCH (hT.toIsLocalizing.small_conditions hb hCH) hfree
      hcof hG⟩
  constructor <;> simp [withQSet, withTree, *]

assert_standard_axioms exists_qSet_splitting_pointFamiliesFreeIn
assert_standard_axioms exists_qSet_unsplit_pointFamiliesFreeIn

end TopologyByExample.Forcing.UniverseProfile
