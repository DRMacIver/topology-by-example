/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Power
public import TopologyByExample.Forcing.Principles.TrivialAutomorphisms
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.AutomorphismModels.Silver.Iterand
import TopologyByExample.Forcing.AutomorphismModels.Silver.LaverEscape
import TopologyByExample.Forcing.AutomorphismModels.Silver.LaverRandomSteps
import TopologyByExample.Forcing.AutomorphismModels.Silver.MathiasEscape
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.Mathias.Souslin
import TopologyByExample.Forcing.ProperModels.Offsets
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.TrivialMiller.Values

/-!
# Trivial automorphisms and Borel's conjecture with either splitting number

Silver and random forcing each occupy a reaching set of limit stages. At odd stages we use
random forcing or destroy Souslin trees. At even successor stages Laver forcing gives a large
bounding number and witnesses Borel's conjecture. For small splitting number we keep the
random points of the ground model. For large splitting number we reserve the stages `λ + 2`
for Laver forcing and use Mathias forcing at all other even successors. Both kinds of stages
are cofinal, and Mathias forcing has the Laver property needed to keep the witnesses.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.TrivialGluing

open Forcing Forcing.TransitiveModel Forcing.ProperIteration Forcing.PartitionPromise
open Forcing.PartitionForcing Forcing.PartitionForcing.Different Forcing.TrivialInPowerRows
open Forcing.CreatureModel Forcing.RowHitting Forcing.TrivialMiller Forcing.Silver
open Forcing.RandomPoint Forcing.LaverHitting Forcing.ProperPreservation

/-- Laver forcing at offset two, with optional Mathias forcing at the other even successors. -/
private noncomputable def evenStages (s : Bool) : Iterands.{u} := fun M ↦
  if s then laverIterSpec M
  else mix (laverIterSpec M) (mathiasIterSpec M) (offsets_mem M 2)

private theorem supplies_evenStages (s : Bool) {M : CTM.{u}}
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (hl : Supplies (laverIterSpec M) Φ) (hm : Supplies (mathiasIterSpec M) Φ) :
    Supplies (evenStages s M) Φ := by
  cases s
  · exact supplies_mix (offsets_mem M 2) hl hm
  · exact hl

private theorem cofinally_laver (s : Bool) {M : CTM.{u}}
    {A C : CSIterSpec M (aleph2In M.carrier)}
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (h : Supplies (laverIterSpec M) Φ) :
    Cofinally (alternate (limitMix A (evenStages s M)) C) Φ := by
  cases s
  · exact h.cofinally_offset 2 (by decide) rfl fun _ _ ho ↦
      .mix_left (offsets_mem M 2) ((ho 2).mpr rfl)
  · exact h.cofinally_nonlimit

/-- Both kinds of even stages preserve the one-step property for all points. Only the small
splitting case needs to preserve randomness of the particular ground-model points. -/
private theorem givesValues (s : Bool) {C : Iterands.{u}}
    (hCs : ∀ (M : CTM.{u}) {ι r O J : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ},
      RandomGuess.IsGround M.carrier ι r U → (∀ T ∈ pointSystems M.carrier U, T.Merges O J) →
        Supplies (C M) (TrivialMiller.PointSteps M.carrier U O J))
    (hCl : ∀ M, Supplies (C M) StageSteps) :
    GivesValues randomSpec (evenStages s) C s true true false true true false := by
  intro M T hT hCH _ hAll G hG
  have hB := borelIn_of_steps hCH hAll (cofinally_laver s supplies_laver) (fun _ hγ _ hK ↦
    silverMix_stage hT supplies_random_stageSteps supplies_silver_stageSteps
      (supplies_evenStages s supplies_laver_stageSteps
        (supplies_mathias.mono fun _ _ h ↦ h ▸
          stageSteps_of_hasLaverProperty hasLaverProperty_mathias isPicIn_mathias.proper))
      (hCl M) hγ hK) hG
  have hb := hAll.not_bounding hCH hG (cofinally_laver s supplies_laver_addsDominating)
  cases s
  · exact .of_mathias (hAll.not_splitting hCH hG
      (supplies_mathias_addsUnsplit.cofinally_offset 4 (by decide) rfl fun _ _ ho ↦
        .mix_right (offsets_mem M 2) fun h ↦ (by decide : (4 : ℕ) ≠ 2) ((ho 2).mp h))) hb hB
  obtain ⟨ι, r, U, h⟩ := RandomGuess.exists_isGround hCH
  obtain ⟨O, hO, J, hJ, hm⟩ := exists_merges_points M.carrier U
  obtain ⟨p, hp, hL⟩ := exists_groundSteps_laver h O J
  have hs := splittingNumber_of_steps h hO hJ hp hm hAll.proper (fun _ hγ _ hK ↦ silverMix_stage hT
    ((supplies_random_pointSteps h hm).mono fun _ _ ↦ groundSteps_of_pointSteps)
    ((supplies_silver_pointSteps h hm).mono fun _ _ ↦ groundSteps_of_pointSteps)
    (supplies_laver.mono fun N _ h ↦ h ▸ hL N)
    ((hCs M h hm).mono fun _ _ ↦ groundSteps_of_pointSteps) hγ hK) hG
  exact .of_laver hs hb hB

/-- **Trivial automorphisms and Borel's conjecture.** Choose the splitting number, the size of
the power set of `ω₁`, and whether there is a Souslin tree. In all eight models `𝔠 = 𝔟 = ℵ₂`
and there are no uncountable `Q`-sets. -/
theorem exists_laver_random (s power tree : Bool) : ∃ N : CTM.{u},
    (UniverseProfile.withoutQSet power tree s true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier := by
  have hp (M : CTM.{u}) : Supplies (evenStages s M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_evenStages s (supplies_laver.mono fun _ _ h ↦ h ▸ isPicIn_laver)
      (supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias)
  have hk (M : CTM.{u}) : Supplies (evenStages s M) fun N Q ↦ KeepsEscape N.carrier Q :=
    supplies_evenStages s (supplies_laver.mono fun _ _ h ↦ h ▸ laverPoset_keepsEscape)
      (supplies_mathias.mono fun _ _ h ↦ h ▸ mathiasPoset_keepsEscape)
  cases tree
  · exact exists_noTree_of_iterand isCatcher_random
      (givesValues s (fun _ _ _ _ _ _ h _ ↦ supplies_treePoset_pointSteps h _ _)
        fun _ ↦ supplies_treePoset_stageSteps _ _) hp hk
      (fun _ ↦ supplies_evenStages s (supplies_laver.mono fun N _ h ↦ h ▸ addsReal_laver N)
        (supplies_mathias.mono fun N _ h ↦ h ▸ addsReal_mathias N)) power
  · exact exists_tree_of_iterand isCatcher_random
      (givesValues s (fun _ _ _ _ _ _ ↦ supplies_random_pointSteps)
        fun _ ↦ supplies_random_stageSteps) hp hk
      (fun _ ↦ supplies_evenStages s
        (supplies_laver.mono fun N _ h ↦ h ▸ LaverAlternation.preservesSouslin_laver N)
        (supplies_mathias.mono fun N _ h ↦ h ▸ preservesSouslin_mathias N)) power

/-- The small splitting case without Souslin trees. -/
theorem exists_noTree_laver_random (power : Bool) : ∃ N : CTM.{u},
    (UniverseProfile.withoutTree power true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  exists_laver_random true power false

/-- The small splitting case with a Souslin tree. -/
theorem exists_tree_laver_random (power : Bool) : ∃ N : CTM.{u},
    (UniverseProfile.withTree power true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier :=
  exists_laver_random true power true

assert_standard_axioms exists_laver_random

end TopologyByExample.TrivialGluing
