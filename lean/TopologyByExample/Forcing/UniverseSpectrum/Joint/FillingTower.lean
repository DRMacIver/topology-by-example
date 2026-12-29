/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerAutomorphisms.Principle
public import TopologyByExample.Forcing.UniverseSpectrum.Joint.FillingValues
public import TopologyByExample.Forcing.UniverseSpectrum.Joint.Ground
import TopologyByExample.Forcing.FilledTowers.Automorphism
import TopologyByExample.Forcing.FilledTowers.Fills
import TopologyByExample.Forcing.FilledTowers.Schedule
import TopologyByExample.Forcing.MixedIteration.Base

/-!
# The mixed tower and filling iteration

Reserve the nonsuccessor stages for the tower. The remaining stages
still visit every eligible name, and the tower stages preserve the
filling family. The final model has both the filling axiom and the
nontrivial automorphism.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Signed

open TransitiveModel

theorem builds_filling_automorphism :
    CTM.Builds Ground.{u} fun N ↦ FillingResult N ∧ NontrivialAutomorphismIn N.carrier := by
  refine CTM.Builds.single fun M hg ↦ ?_
  have hCH := gchIn_implies_chIn hg.1
  obtain ⟨f, hf, hff, hfill, hrec⟩ := Filling.exists_fills_of_chIn hCH
  have hfi := isFunction_of_isFunc hff
  obtain ⟨D, hT, ok, hD⟩ := MixedTower.exists_code hCH MixedTower.limitStages_mem
    MixedTower.limitStages_subset (fun _ ↦ MixedTower.exists_limitStage_above)
    fun _ ↦ MixedTower.exists_prev
  have hU : Book.IsRule (M := M) fun B _ F α _ ↦
      Filling.StageFills M.carrier f α (fsIterLe M.carrier B.f α) F :=
    ⟨fun _ α l F ↦ α ∈ aleph2In M.carrier ∧ F ∈ fsNicePreorders M.carrier ∧
      Filling.StageFills M.carrier f α l F,
      (Filling.definable_stageFills hf).reindex (fun i ↦ i + 1),
      fun _ _ _ _ hF _ hα ↦ (and_iff_right hα).trans (and_iff_right hF)⟩
  obtain ⟨B, ht, hBs, hB⟩ := MixedTower.exists_active_book hg.1 ok hT hU
  refine CTM.Next.of_change M (B.poset B.index_top) (fun h ↦ h.1.not_ch hCH) fun _ hG ↦ ?_
  refine ⟨?_, MixedTower.nontrivialAutomorphismIn hG hT ok hD ht⟩
  refine FillingResult.of_output (B := B) hf hff hG ?_
  exact Filling.output_of_book (hg.1 _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In)
    hf hfi hrec B
    (fun _ hα ↦ MixedTower.fillsRel_stages ok ht hfi hfill
      (fun β hβ hn hg ↦ (hBs β hβ hn hg).choose_spec.2) hα) hB hG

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

/-- The filling axiom holds in the very same model as the automorphism. -/
theorem exists_largeTowerNumber_noTree_filling :
    ∃ N : CTM.{u}, (largeTowerNumber true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NontrivialAutomorphismIn N.carrier ∧
      FillingMartinAxiomIn N.carrier :=
  (Signed.byRecipe (Signed.builds_filling_automorphism.mono fun _ h ↦
    ⟨h.1.profile, h.1.continuum, h.2, h.1.filling⟩)).exists_model

end TopologyByExample.Forcing.UniverseProfile
