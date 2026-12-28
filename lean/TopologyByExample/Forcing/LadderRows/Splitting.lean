/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderRows.General
public import TopologyByExample.Forcing.PartitionLocalization.SplittingMiller
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.CreatureModel.MillerSouslin
import TopologyByExample.Forcing.CreatureModel.Model
import TopologyByExample.Forcing.CreatureTower.Facts
import TopologyByExample.Forcing.HitSystems.CreatureRows
import TopologyByExample.Forcing.JointProfiles.OneBoundModels
import TopologyByExample.Forcing.OstaszewskiFull.SilverRows
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.ProperPreservation.SplittingSteps
import TopologyByExample.Forcing.SilverModels.Unsplit

/-!
# Ladder uniformisation with Miller forcing and splitting posets

The splitting posets depend on a family of the ground model. Along with Miller forcing they
preserve localisation for its classes of widths and bounds, so they make the preceding reals
meagre. The ladder and tree posets add no reals and preserve the same localisation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation CreatureModel RowHitting UniverseProfile
  PartitionForcing.Different PartitionPromise LadderPoset SubOstaszewski
open PartitionForcing hiding stagePoset

/-- **Ladder uniformisation with `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = non(ℳ)`**, a countably compact
dense system, and localisation below one bound. -/
theorem exists_splitting_miller_ladder (power tree : Bool) :
    ∃ N : CTM.{u},
      (withoutQSet power tree true false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LadderUniformisationIn N.carrier ∧
      ExistsCompactDenseSystemIn N.carrier ∧ OneBoundLocalizationIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  obtain ⟨D⟩ := CreatureQSet.exists_params hM.ch
  obtain ⟨F, h𝒲, h𝓑, -, s, hs, hF⟩ := exists_splittingPoset_fullDescribed
    (CreatureTower.treeFacts D)
  have hb := empty_mem M.carrier
  have hp := isPartner_miller F
  have hr : Supplies (millerIterSpec M) AddsReal :=
    supplies_miller.mono fun N _ h ↦ h ▸ addsReal_miller N
  have last (E L : ZFSet.{u}) (S : System M.carrier E L)
      (hAll : CHStages (S.mixedTwo tree (millerIterSpec M) (F.E.spec hb))) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (S.mixedTwo tree (millerIterSpec M) (F.E.spec hb))
        (ZFSet.mem_insert _ _)) G) :=
    last_model_splitting_unbounded (F := F) hM.ch hAll
      (fun _ hγ _ hK ↦ S.mixedTwo_stage
        (Φ := fun N Q ↦ M.carrier ⊆ N.carrier → F.Localizes N Q)
        (hp.localizes.mono fun _ _ h _ ↦ h)
        ((F.supplies_localizes hb).mono fun _ _ h _ ↦ h)
        (fun _ _ h hsub _ hH ↦ localizesIn_of_slalom hsub (slalom_of_totallyProper h hH) _ _)
        hγ hK (subset_genericExtension _ hK.one_mem))
      (fun _ hγ _ hK ↦ S.mixedTwo_stage (Φ := PreservesIntervals M)
        (fun β hβ P ho Q h₁ h₂ h₃ K hK p hpM h ↦ hp.rows p hpM h β hβ P ho Q h₁ h₂ h₃ K hK)
        (supplies_preservesIntervals F hb)
        (fun _ _ h _ _ _ ↦ RowPreservingFor.on (h.rowPreserving _)) hγ hK)
      (F.supplies_meagreIfAvoiding hb).cofinally_nonlimit
      supplies_miller_addsUnbounded.cofinally_limit hr.cofinally_limit h𝒲 h𝓑 hG
  obtain ⟨E, L, S, G, hG, N, hAll, hN, h, hc, hU, hD⟩ :=
    LadderPoset.exists_ladder_two_of_ground tree hM hp.pic (F.supplies_isPicIn hb) hr
      (supplies_miller.mono fun N _ h ↦ h ▸ preservesSouslin_miller N)
      (F.supplies_preservesSouslin hb) le_top
      (supplies_miller_keepsFull.mono fun _ _ ↦ keepsHit_top.mpr)
      (supplies_fullDescribed_keepsHit hF hb)
      (fun E L S hAll G hG ↦ (last E L S hAll G hG).1) power
  exact ⟨N, h, hc, hU, hD, hN.sameReals.oneBoundLocalizationIn (last E L S hAll G hG).2.2⟩

end TopologyByExample.Forcing

assert_standard_axioms TopologyByExample.Forcing.exists_splitting_miller_ladder
