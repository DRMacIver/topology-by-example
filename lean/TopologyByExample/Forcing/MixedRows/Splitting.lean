/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MixedRows.Construction
public import TopologyByExample.Forcing.PartitionLocalization.SplittingMiller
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
# Miller forcing and splitting posets

The splitting posets depend on a family of the ground model. Along with Miller forcing they
preserve localisation for its classes of widths and bounds, so they make the preceding reals
meagre. Every totally proper poset preserves this localisation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedRows

open TransitiveModel ProperIteration ProperPreservation CreatureModel RowHitting UniverseProfile
  PartitionForcing.Different PartitionPromise SubOstaszewski
open PartitionForcing hiding stagePoset

/-- Miller and splitting iterands with `𝔰 = 𝔟 = cov(ℳ) = ℵ₁ < 𝔡 = non(ℳ)`. -/
theorem splitting_miller : Construction.{u} true false true false true false false
    (fun N ↦ OneBoundLocalizationIn N.carrier) := by
  intro M hCH
  obtain ⟨D⟩ := CreatureQSet.exists_params hCH
  obtain ⟨F, h𝒲, h𝓑, -, s, hs, hF⟩ := exists_splittingPoset_fullDescribed
    (CreatureTower.treeFacts D)
  have hb := empty_mem M.carrier
  have hp := isPartner_miller F
  have hr : Supplies (millerIterSpec M) AddsReal :=
    supplies_miller.mono fun N _ h ↦ h ▸ addsReal_miller N
  refine ⟨millerIterSpec M, F.E.spec hb, ⊤,
    ⟨hp.pic, F.supplies_isPicIn hb, hr,
      supplies_miller.mono fun N _ h ↦ h ▸ preservesSouslin_miller N,
      F.supplies_preservesSouslin hb, le_top,
      supplies_miller_keepsFull.mono fun _ _ ↦ keepsHit_top.mpr,
      supplies_fullDescribed_keepsHit hF hb⟩, ?_⟩
  intro U S hAll G hG
  have h :=
    last_model_splitting_unbounded (F := F) hCH hAll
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
  exact ⟨h.1, by simp, fun _ hN ↦ hN.oneBoundLocalizationIn h.2.2⟩

end TopologyByExample.Forcing.MixedRows
