/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Models.Result
public import TopologyByExample.Forcing.TreeNormality.Extension
import TopologyByExample.Forcing.Capture.Mixed.Final.Models
import TopologyByExample.Forcing.Capture.Models.QSetNoTree
import TopologyByExample.Forcing.Capture.Models.SignedNoTree
import TopologyByExample.Forcing.Capture.Models.Trees
import TopologyByExample.Forcing.JointProfiles.Power
import TopologyByExample.Forcing.OneRandomReal.Model
import TopologyByExample.Forcing.RandomExtension.Model

/-!
# Joint information in models of small category covering and large bounding

The capture constructions give localisation for one bound. Both the power
collapse and forcing with a Souslin tree preserve this witness. The latter
also gives separation and unpredictability. For the small splitting number
with a Q-set and a Souslin tree we add a random real, retaining the size
of the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel CoherentNormality

private theorem qset_result (sh : Bool) :
    ∃ M N : CTM.{u}, CaptureResult M N (withQSet false true true false true false false sh) := by
  obtain ⟨M, -, hg, -, hd⟩ := exists_ctm_constructible.{u}
  have hp := hg _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
  refine ⟨M, ?_⟩
  cases sh
  · exact history_capture_qset hd hp
  · exact history_capture_qset_noTree hd hp

/-- Large splitting with an uncountable Q-set, with either value of Souslin's hypothesis. -/
theorem exists_capture_qset_localization (tree : Bool) :
    ∃ N : CTM.{u}, (withQSet false true true false true false false (!tree)).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier := by
  obtain ⟨_, N, h⟩ := qset_result.{u} (!tree)
  exact ⟨N, h.profile, h.continuum, h.localization⟩

/-- The signed iteration gives small splitting with an uncountable Q-set and no Souslin tree. -/
theorem exists_signed_qset_localization :
    ∃ N : CTM.{u}, (withQSet true true true false true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier := by
  obtain ⟨M, -, hg, -, hd⟩ := exists_ctm_constructible.{u}
  obtain ⟨N, h⟩ := history_signed_qset_noTree hd
    (hg _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In)
  exact ⟨N, h.profile, h.continuum, h.localization⟩

/-- Small splitting with an uncountable Q-set, a Souslin tree and continuum `ℵ₂`. -/
theorem exists_capture_random_qset_continuum :
    ∃ N : CTM.{u}, (withQSet true true true false true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier := by
  obtain ⟨_, W, h⟩ := qset_result.{u} false
  obtain ⟨G, hG, -⟩ := exists_generic W (CaptureSmall.oneRandomPoset W) (ForcingPoset.one_mem_P _)
  exact ⟨_, CaptureSmall.holds_souslin_of_profile W h.profile hG,
    oneRandom_continuum W h.continuum hG⟩

/-- Large splitting and no Souslin tree, with either power of `ℵ₁` and no uncountable Q-set. -/
theorem exists_capture_noTree_localization (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power false true true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier := by
  obtain ⟨_, hM⟩ := exists_powerBase.{u}
  obtain ⟨_, h⟩ := history_capture_power_noTree hM
  obtain ⟨N, s, -, hv⟩ := h.profile.choosePower rfl h.continuum power
  exact ⟨N, hv, s.continuumEqAleph2In h.continuum,
    s.sameReals.oneBoundLocalizationIn h.localization⟩

/-- Large splitting and a Souslin tree, with separation and unpredictability.
In the small-power case we start with a Q-set and the tree forcing removes it. -/
theorem exists_capture_separation (power : Bool) :
    ∃ N : CTM.{u}, (withTree power false true true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ OneBoundLocalizationIn N.carrier ∧
      SeparationPrincipleIn N.carrier ∧ UnpredictabilityPrincipleIn N.carrier := by
  have hw : ∃ W : CTM.{u}, (withTree power false true true false true false false).Cell W.carrier ∧
      SouslinPairIn W.carrier ∧ ContinuumEqAleph2In W.carrier ∧
      OneBoundLocalizationIn W.carrier := by
    cases power
    · obtain ⟨_, W, h⟩ := qset_result.{u} false
      exact ⟨W, { h.profile with }, h.pair rfl, h.continuum, h.localization⟩
    · obtain ⟨_, hM⟩ := exists_powerBase.{u}
      obtain ⟨W, h⟩ := history_capture_power hM
      exact ⟨W, { h.profile with }, h.pair rfl, h.continuum, h.localization⟩
  obtain ⟨W, hv, hp, hc, hl⟩ := hw
  obtain ⟨N, h, hn⟩ := exists_treeExtension_of_pair W hv hp (fun _ ↦ rfl) (fun _ ↦ .inl rfl)
  exact ⟨N, hn, h.continuumEqAleph2In hc, h.treeStep.lastStep.sameReals.oneBoundLocalizationIn hl,
    h.separationPrincipleIn, h.unpredictabilityPrincipleIn⟩

end TopologyByExample.Forcing.UniverseProfile
