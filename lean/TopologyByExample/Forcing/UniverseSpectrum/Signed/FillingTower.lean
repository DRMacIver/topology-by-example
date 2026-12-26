/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Signed.FillingValues
public import TopologyByExample.Forcing.TowerAutomorphisms.Principle
import TopologyByExample.Forcing.MixedIteration.Base
import TopologyByExample.Forcing.MixedIteration.Posets
import TopologyByExample.Forcing.QSetIteration.Model
import TopologyByExample.Forcing.FilledTowers.Automorphism
import TopologyByExample.Forcing.FilledTowers.Exists
import TopologyByExample.Forcing.FilledTowers.Fills
import TopologyByExample.Forcing.JointProfiles.Profiles

/-!
# The mixed tower and filling iteration

Reserve the nonsuccessor stages for the tower. The remaining stages
still visit every eligible name, and the tower stages preserve the
filling family. The final model has both the filling axiom and the
nontrivial automorphism.

This adapts `FilledTowers.FillingRow` by Claude (Anthropic's AI model).
This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Signed

theorem builds_filling_automorphism :
    CTM.Builds Ground.{u} fun N ↦ FillingResult N ∧ NontrivialAutomorphismIn N.carrier := by
  refine CTM.Builds.single fun M hg ↦ ?_
  have hCH := gchIn_implies_chIn hg.1
  obtain ⟨f, hf, hff, hfill, hrec⟩ := Filling.exists_fills_of_chIn hCH
  have hfi := isFunction_of_isFunc hff
  obtain ⟨D, hT, ok, hD⟩ := MixedTower.exists_code hCH MixedTower.limitStages_mem
    MixedTower.limitStages_subset (fun _ ↦ MixedTower.exists_limitStage_above)
    fun _ ↦ MixedTower.exists_prev
  obtain ⟨B, ht, hBs, hB⟩ :=
    MixedTower.exists_book ok hT hg.1 (Filling.definable_stageFills hf)
  refine CTM.Next.of_change M (B.poset B.index_top) (fun h ↦ h.1.not_ch hCH) fun _ hG ↦ ?_
  refine ⟨?_, MixedTower.nontrivialAutomorphismIn hG hT ok hD ht⟩
  refine filling_values B hg.1 hf hff hrec
    (fun _ hα ↦ MixedTower.fillsRel_stages ok ht hfi hfill hBs hα) ?_ hG
  intro F hF α₀ hα₀ h
  obtain ⟨α, hα, hlt, -, he⟩ := hB F hF α₀ hα₀ h
  exact ⟨α, hα, hlt, he⟩

theorem builds_largeTowerNumber_noTree_nontrivialAutomorphism :
    CTM.Builds Ground.{u} fun N ↦ (UniverseProfile.largeTowerNumber true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NontrivialAutomorphismIn N.carrier :=
  builds_filling_automorphism.mono fun _ h ↦ ⟨h.1.profile, h.1.continuum, h.2⟩

end TopologyByExample.Forcing.Signed

namespace TopologyByExample.Forcing.UniverseProfile

/-- There is a model with `𝔱 > ℵ₁`, `cov(ℳ) > ℵ₁` and `𝔠 = ℵ₂`, without Souslin trees, in which
`MA(ℵ₁)` fails and some automorphism of the subsets of `ω` modulo finite sets is not given by a
self-map of `ω`. -/
theorem exists_largeTowerNumber_noTree_nontrivialAutomorphism :
    ∃ N : CTM.{u}, (largeTowerNumber true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NontrivialAutomorphismIn N.carrier :=
  (Signed.byRecipe Signed.builds_largeTowerNumber_noTree_nontrivialAutomorphism).exists_model

end TopologyByExample.Forcing.UniverseProfile
