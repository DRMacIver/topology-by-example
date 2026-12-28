/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.JointRows
public import TopologyByExample.Forcing.PartitionLocalization.SplittingMiller
import TopologyByExample.Forcing.CreatureModel.Model
import TopologyByExample.Forcing.CreatureTower.Facts
import TopologyByExample.Forcing.JointProfiles.OneBoundModels
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.ProperPreservation.SplittingSteps
import TopologyByExample.Forcing.SilverModels.Unsplit

/-!
# A joint iterand with Miller and splitting forcing

Use Miller forcing at the even stages other than limits and the splitting
posets just after limits. The joint iterand at limits and the remaining
iterands for destroying Souslin trees are totally proper. Thus they
preserve the localisation and interval tests used in this construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel ProperIteration StageReflect ProperPreservation CreatureModel RowHitting
  UniverseProfile
  PartitionForcing.Different PartitionPromise

/-- Joint forcing with `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = non(ℳ)` and localisation below one bound. -/
theorem exists_splitting_miller_joint {Ψ : CTM.{u} → Prop} (h : HasJointIterands Ψ)
    (power : Bool) (hk : power = true ∨ KeptByLastStep Ψ) :
    ∃ N : CTM.{u}, (withoutTree power true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier ∧ Ψ N := by
  obtain ⟨M, hM, J, hJ⟩ := h
  obtain ⟨D⟩ := CreatureQSet.exists_params hM.ch
  obtain ⟨F, h𝒲, h𝓑⟩ := exists_splittingPoset (CreatureTower.treeFacts D)
  have hb := empty_mem M.carrier
  have hp := isPartner_miller F
  have hAll := hJ.allPic_two hp.pic (F.supplies_isPicIn hb)
  have hr : Supplies (millerIterSpec M) AddsReal :=
    supplies_miller.mono fun N _ h ↦ h ▸ addsReal_miller N
  obtain ⟨G, hG, -⟩ := exists_generic M (full (withJointTwo J (millerIterSpec M) (F.E.spec hb)))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hv, -, hl⟩ := last_model_splitting_unbounded (F := F) hM.ch (hAll.chStages hM.ch)
    (fun _ hγ _ hK ↦ hJ.stages_two
      (Φ := fun N Q ↦ M.carrier ⊆ N.carrier → F.Localizes N Q)
      (fun _ _ h hsub _ hH ↦ localizesIn_of_slalom hsub (slalom_of_totallyProper h hH) _ _)
      (hp.localizes.mono fun _ _ h _ ↦ h)
      ((F.supplies_localizes hb).mono fun _ _ h _ ↦ h) hγ hK
      (subset_genericExtension _ hK.one_mem))
    (fun _ hγ _ hK ↦ hJ.stages_two (Φ := PreservesIntervals M)
      (fun _ _ h _ _ _ ↦ RowPreservingFor.on (h.rowPreserving _))
      (fun β hβ P ho Q h₁ h₂ h₃ K hK p hpM h ↦ hp.rows p hpM h β hβ P ho Q h₁ h₂ h₃ K hK)
      (supplies_preservesIntervals F hb) hγ hK)
    (F.supplies_meagreIfAvoiding hb).cofinally_limitSucc
    supplies_miller_addsUnbounded.cofinally_nonlimit hr.cofinally_nonlimit h𝒲 h𝓑 hG
  obtain ⟨N, hN, -, hp, hc, hΨ⟩ := hJ.exists_profile hM hAll (agreesAtLimits_alternate _)
    hr.cofinally_nonlimit (supplies_treePoset_destroys _ _).cofinally_not_limitSucc hG hv power hk
  exact ⟨N, hp, hc, hN.sameReals.oneBoundLocalizationIn hl, hΨ⟩

end TopologyByExample.Forcing.FarRelationRows
