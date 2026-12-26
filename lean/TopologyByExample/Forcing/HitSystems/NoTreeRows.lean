/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Steps
public import TopologyByExample.Forcing.JointProfiles.CreatureQSets
import TopologyByExample.Forcing.OstaszewskiFull.SilverRows
import TopologyByExample.Forcing.SilverModels.CodingQSets
import TopologyByExample.Forcing.HitSystems.Coding
import TopologyByExample.Forcing.HitSystems.CreatureRows
import TopologyByExample.Forcing.HitSystems.GoodRows
import TopologyByExample.Forcing.HitSystems.SmallTree
import TopologyByExample.Forcing.CreatureModel.Instance
import TopologyByExample.Forcing.FiniteNorm.AlternateModel
import TopologyByExample.Forcing.CreatureModel.Model
import TopologyByExample.Forcing.CreatureTower.Facts
import TopologyByExample.Forcing.FSRandom.Bounding
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.RandomGuess.Final
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Uncountable `Q`-sets and compact dense systems without Souslin trees

We take three iterations which add an uncountable `Q`-set and keep a full system of neighbourhoods
of the ground model. At the stages without a task we alternate their second iterand with the small
poset which destroys all Souslin trees. This gives models with an uncountable `Q`-set and a
countably compact dense system, but without Souslin trees, for three profiles.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different UniverseProfile
open CreatureModel ProperPreservation SubOstaszewski
open PartitionForcing hiding stagePoset
open SmallTrees
open CreatureQSet hiding Avoiding

/-- **An uncountable `Q`-set with `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = non(ℳ)`, a countably compact dense
system and no Souslin trees.** The model satisfies `𝔠 = ℵ₂`. -/
theorem exists_qSet_splitting_noTree_compactDenseSystem :
    ∃ N : CTM.{u}, (withQSet true false true false true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨D⟩ := exists_params hCH
  obtain ⟨F, -, -, -, s, hs, hF⟩ := exists_splittingPoset_fullDescribed (CreatureTower.treeFacts D)
  obtain ⟨b, hb, hB, hfree⟩ := exists_splitsFreeStages (hM.gch rfl)
  have hT := isPartner_alternate (isPartner_miller F) (isPartner_smallTree F)
  obtain ⟨hm, ht⟩ := hfree.cofinally fun β hβ h ↦
    sameStage_withSplitting (F := F) hb (R := alternate (millerIterSpec M) (smallTreeSpec M))
      hB hβ h
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (F.withSplitting hb
    (alternate (millerIterSpec M) (smallTreeSpec M))) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  have hAll := hT.allPic hb
  have htree := not_existsBinarySouslinTreeIn_of_smallTree hAll hCH ht hG
  have hd := hAll.not_dominating hCH hG (hm _ supplies_miller_addsUnbounded)
  obtain ⟨hQ, hcov, hn, hbd, hs, hc, hp⟩ := hT.last_model hb (hM.gch rfl) hB.1 hB.2 hG
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hBo := not_borelIn_of_boundingNumberEqAleph1In hbd
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨M.extend _ hG, holds_withQSet ?_ (iff_of_true rfl htree) hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hbd), hc,
    (existsHitSystemIn_iteration (w := ⊤) le_top hM.diamond hAll.proper
      (fun _ hγ _ hK ↦ F.withSplitting_stage hb (supplies_fullDescribed_keepsHit hF hb)
        (CreatureTower.supplies_mix _ (supplies_miller_keepsFull.mono fun _ _ ↦ keepsHit_top.mpr)
          supplies_smallTree_keepsHit) hγ hK)
      hG).existsCompactDenseSystemIn le_top⟩
  constructor <;> simp [withQSet, withTree, *]

/-- **An uncountable `Q`-set with `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`, a countably compact dense system and no
Souslin trees.** The model satisfies `𝔠 = ℵ₂`. -/
theorem exists_qSet_unsplit_noTree_compactDenseSystem :
    ∃ N : CTM.{u}, (withQSet false false true false true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨D⟩ := exists_params hCH
  obtain ⟨F, h𝒲, h𝓑, -, s, hs, hF⟩ := exists_splittingPoset_fullDescribed
    (CreatureTower.treeFacts D)
  obtain ⟨U, hUk⟩ : ∃ U : FiniteNorm.UnsplitIteration M F.𝒲 F.𝓑, Supplies U.T (KeepsHit ⊤) := by
    rw [h𝒲, h𝓑]
    exact FiniteNorm.exists_unsplitIteration_keepsHit M
  obtain ⟨b, hb, hB, hfree⟩ := exists_splitsFreeStages (hM.gch rfl)
  have hT := isCompanion_alternate (FiniteNorm.isCompanion_unsplit U) (isCompanion_smallTree F)
  obtain ⟨hm, ht⟩ := hfree.cofinally fun β hβ h ↦
    sameStage_withSplitting (F := F) hb (R := alternate U.T (smallTreeSpec M)) hB hβ h
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (F.withSplitting hb
    (alternate U.T (smallTreeSpec M))) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hAll := hT.allPic hb
  have htree := not_existsBinarySouslinTreeIn_of_smallTree hAll hCH ht hG
  obtain ⟨hQ, hcov, hbd, hs, hc, hp⟩ := hT.last_model hb (hM.gch rfl) hB.1 hB.2
    (hm _ (U.supplies.mono fun _ _ h ↦ h.unsplit)) hG
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hd := mt dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hs
  have hn := mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs
  have hBo := not_borelIn_of_boundingNumberEqAleph1In hbd
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨M.extend _ hG, holds_withQSet ?_ (iff_of_true rfl htree) hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hbd), hc,
    (existsHitSystemIn_iteration (w := ⊤) le_top hM.diamond hAll.proper
      (fun _ hγ _ hK ↦ F.withSplitting_stage hb (supplies_fullDescribed_keepsHit hF hb)
        (CreatureTower.supplies_mix _ hUk supplies_smallTree_keepsHit) hγ hK)
      hG).existsCompactDenseSystemIn le_top⟩
  constructor <;> simp [withQSet, withTree, *]

/-- **An uncountable `Q`-set with `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`, a countably compact dense
system and no Souslin trees.** The model satisfies `𝔠 = ℵ₂`. -/
theorem exists_qSet_coding_noTree_compactDenseSystem :
    ∃ N : CTM.{u}, (withQSet true false true false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  have hCH := hM.ch
  obtain ⟨D⟩ := UniverseProfile.exists_codingGround M (hM.gch rfl)
  obtain ⟨b, hb, hB, hfree⟩ := exists_splitsFreeStages (hM.gch rfl)
  obtain ⟨hbf, hbs⟩ := id hB
  have hT := RandomGuess.companion_alternate (RandomGuess.companion_miller D)
    (RandomGuess.companion_smallTree D)
  obtain ⟨hm, ht⟩ := hfree.cofinally fun β hβ h ↦
    RandomGuess.sameStage_withCodes (D := D) (A := alternate (millerIterSpec M) (smallTreeSpec M))
      hb hB hβ h
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (D.spec hb
    (alternate (millerIterSpec M) (smallTreeSpec M))) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  have hAll := hT.allPic D.ground hb
  have htree := not_existsBinarySouslinTreeIn_of_smallTree hAll hCH ht hG
  have hfull : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M (D.spec hb (alternate (millerIterSpec M) (smallTreeSpec M)))
        (ZFSet.mem_insert_of_mem _ hγ)) K),
      KeepsHit ⊤ (M.extend _ hK) ((csIterStageQ M (D.spec hb
        (alternate (millerIterSpec M) (smallTreeSpec M))) hγ).eval hK) := by
    intro γ hγ K hK
    have hc := RandomGuess.CodingGround.catching hb hT (ZFSet.mem_insert_of_mem _ hγ) hK
    by_cases hs : γ ∈ tasks M b
    · obtain ⟨hN, Y, hY, he⟩ := mix_of_mem _ (RandomGuess.supplies_code D.ground hb) hγ hs hK
      refine (congrArg (KeepsHit ⊤ _) he).mpr fun T hT hd hf H hH ↦ isHitIn_top.mpr ?_
      exact RandomGuess.codePoset_isFullIn D.ground hN hY hc hT hd (isHitIn_top.mp hf) hH
    · exact mix_of_notMem _ (CreatureTower.supplies_mix _
        (supplies_miller_keepsFull.mono fun _ _ ↦ keepsHit_top.mpr) supplies_smallTree_keepsHit)
        hγ hs hK
  have hd := hAll.not_dominating hCH hG (hm _ supplies_miller_addsUnbounded)
  obtain ⟨hQ, hcov, hn, hbd, hs, hc, hp⟩ := RandomGuess.CodingGround.last_model hb hT (hM.gch rfl)
    hbf hbs hG fun h ↦ hd (chIn_implies_dominatingNumberEqAleph1In h)
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hBo := not_borelIn_of_boundingNumberEqAleph1In hbd
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine ⟨M.extend _ hG, holds_withQSet ?_ (iff_of_true rfl htree) hQ
    (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In hbd), hc,
    (existsHitSystemIn_iteration (w := ⊤) le_top hM.diamond hAll.proper hfull
      hG).existsCompactDenseSystemIn le_top⟩
  constructor <;> simp [withQSet, withTree, *]

end TopologyByExample.Forcing
