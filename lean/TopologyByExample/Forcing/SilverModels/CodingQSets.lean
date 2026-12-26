/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.JointProfiles.CreatureQSets
public import TopologyByExample.Forcing.SilverModels.FreeStages
import TopologyByExample.Forcing.CreatureModel.Instance
import TopologyByExample.Forcing.CreatureModel.MillerSouslin
import TopologyByExample.Forcing.CreatureTower.Assembly
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.RandomGuess.MergeTests
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.SilverModels.DecisiveStep
import all TopologyByExample.Forcing.CreatureModel.Model
import all TopologyByExample.Forcing.JointProfiles.CreatureQSets
import all TopologyByExample.Forcing.RandomGuess.Model

/-!
# Uncountable `Q`-sets from coding posets, and Silver forcing

The iteration of coding posets with Miller forcing gives a model with an uncountable `Q`-set and
`𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`. Finitely decisive posets have the one-step property for the systems
of tests which are used in the proof. So we can alternate Miller forcing with Silver forcing at the
stages without a task. The profile does not change, and every family of `ℵ₁` infinite sets of
natural numbers is split by one set. So `𝔯 = 𝔠 = ℵ₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different UniverseProfile
open CreatureModel ProperPreservation Silver
open PartitionForcing hiding stagePoset

namespace RandomGuess

variable {M : CTM.{u}} {b k : ZFSet.{u}}

/-- Finitely decisive posets have the one-step property for the systems of the ground model. -/
theorem steps_finitelyDecisive {V : Set ZFSet.{u}} [TransitiveModel V] {ι r O J p₀ : ZFSet.{u}}
    {U : ZFSet.{u} → Set ℕ} (h : IsGround V ι r U) (hm : ∀ T ∈ IsGround.systems V U, T.Merges O J)
    {N : CTM.{u}} {Q : ForcingPoset N.carrier} (hQ : FinitelyDecisive N.carrier Q) :
    SystemSteps V U O J p₀ N Q := by
  intro hVN T hT z hz
  have hI := h.isIn hT
  have hI' : T.IsIn N.carrier := ⟨hVN hI.A, hVN hI.W, hVN hI.bad, hVN hI.B, hVN hI.U, hVN hI.hit,
    hVN hI.X, hVN hI.K⟩
  refine @oneStep_of_finitelyDecisive _ _ _ _ _ z hQ hI' (hm T hT) fun {θ K} hK hzK ↦ ?_
  obtain ⟨⟨h1, h2, -, -⟩, h4, -⟩ := hz θ K hK hzK
  obtain ⟨δ, hδ, rfl⟩ := hT
  exact ⟨h1, h2, h4⟩

variable (D : CodingGround M)

/-- Silver forcing can be used together with coding posets. -/
theorem companion_silver : D.Companion (niceSilver M) where
  pic := supplies_niceSilver.mono fun _ _ ⟨h, he⟩ ↦ he ▸ isPicIn_silver h
  steps := supplies_niceSilver_finitelyDecisive.mono fun _ _ ↦
    steps_finitelyDecisive D.ground D.merges
  small := niceSilver_small

variable {D} {A B : CSIterSpec M (aleph2In M.carrier)}

/-- Two companions of the coding posets can alternate. -/
theorem companion_alternate (hA : D.Companion A) (hB : D.Companion B) :
    D.Companion (alternate A B) where
  pic := CreatureTower.supplies_mix _ hA.pic hB.pic
  steps := CreatureTower.supplies_mix _ hA.steps hB.steps
  small γ P hcc hs := by
    by_cases h : γ ∈ evens (aleph2In M.carrier)
    · simp only [alternate, mix, ite_eq_left h]
      exact hA.small γ P hcc hs
    · simp only [alternate, mix, ite_eq_right h]
      exact hB.small γ P hcc hs

end RandomGuess

variable (sh : Bool)

/-- **An uncountable `Q`-set with `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡 = 𝔯`, with the profile.** The
model is an iteration of coding posets, of Miller forcing alternating with Silver forcing, and of
Souslin trees. No family of `ℵ₁` infinite sets of natural numbers is unsplit. The argument says
whether there are no Souslin trees. -/
theorem exists_qSet_coding_silver :
    ∃ (M : CTM.{u}) (D : RandomGuess.CodingGround M) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (T : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (D.spec hb T) (ZFSet.mem_insert _ _)) G),
      IsGround M.carrier false ∧ IsBookkeeping M b ∧ D.Companion T ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (withQSet true false true false false false false sh).Holds (M.extend _ hG).carrier ∧
      ¬ MillerReapingIn (M.extend _ hG).carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  obtain ⟨D⟩ := UniverseProfile.exists_codingGround M (hM.gch rfl)
  obtain ⟨b, hb, hB, hfree⟩ := exists_splitsFreeStages (hM.gch rfl)
  obtain ⟨T, hT, h, -, G, hG, hs⟩ := D.exists_filler hb hM hB (RandomGuess.companion_alternate
    (RandomGuess.companion_miller D) (RandomGuess.companion_silver D)) (CreatureTower.supplies_mix _
      supplies_miller_preservesSouslin supplies_niceSilver_preservesSouslin) sh
  obtain ⟨hm, hr⟩ := hfree.cofinally h
  obtain ⟨hc, hh⟩ :=
    RandomGuess.CodingGround.holds hb hT (hM.gch rfl) hB hG (hm _ supplies_miller_addsUnbounded) hs
  exact ⟨M, D, b, hb, T, G, hG, hM, hB, hT, hc, hh, (hT.allPic D.ground hb).not_millerReaping hM.ch
    hG (hr _ supplies_niceSilver_addsSplitting)⟩

namespace UniverseProfile

/-- The profiles with an uncountable `Q`-set and `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`, with
`𝔯 = 𝔠 = ℵ₂`. The argument says whether there are no Souslin trees. -/
theorem exists_qSet_coding_not_millerReaping : ∃ N : CTM.{u},
    (withQSet true false true false false false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ¬ MillerReapingIn N.carrier := by
  obtain ⟨M, D, b, hb, T, G, hG, -, -, -, hc, h, hr⟩ := exists_qSet_coding_silver.{u} sh
  exact ⟨_, h, hc, hr⟩

assert_standard_axioms exists_qSet_coding_not_millerReaping

end UniverseProfile

end TopologyByExample.Forcing
