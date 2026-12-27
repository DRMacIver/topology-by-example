/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.NoSouslin
public import TopologyByExample.Forcing.Miller.Spec
public import TopologyByExample.Forcing.RandomGuess.LastModel
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.CreatureModel.MillerSouslin
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.RandomGuess.CodeOneStep
import TopologyByExample.Forcing.RandomGuess.MergeTests

/-!
# Companions of the coding posets

We iterate coding posets and Miller forcing with countable support. Miller forcing can be used at
the stages without a task, also together with the Souslin trees of the intermediate models. Over a
model of GCH the coding posets have the one-step property needed for the iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionForcing.Different BoundedQSet ProperIteration
open IsGround

variable {M : CTM.{u}} {b k : ZFSet.{u}}

/-- If the coding posets have the one-step property, then a model of the continuum hypothesis has
stages with all the properties needed for the iteration. -/
theorem nonempty_codingGround (hCH : CHIn M.carrier)
    (hstep : ∀ {ι r : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ} (h : IsGround M.carrier ι r U),
      ∃ p₀ ∈ M.carrier, CodeStep h p₀) : Nonempty (CodingGround M) := by
  obtain ⟨ι, r, U, h⟩ := exists_isGround hCH
  obtain ⟨O, hO, J, hJ, hm⟩ := exists_merges_systems M.carrier U
  obtain ⟨p₀, hp, hs⟩ := hstep h
  exact ⟨⟨ι, r, U, O, J, p₀, h, hO, hJ, hp, hm, hs⟩⟩

variable (D : CodingGround M)

/-- Miller forcing can be used together with coding posets. -/
theorem companion_miller : D.Companion (millerIterSpec M) where
  pic := supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller
  steps := supplies_miller.mono fun N _ h ↦ h ▸ steps_miller D.ground D.merges N
  small := fun _ _ hcc hs _ hτ ↦ small_niceName hcc hs hτ

/-- Souslin trees can be used together with a companion of the coding posets. -/
theorem companion_withTrees {D : CodingGround M} (hb : b ∈ M.carrier) (hk : k ∈ M.carrier)
    {A : CSIterSpec M (aleph2In M.carrier)} (hA : D.Companion A) :
    D.Companion (withTrees hb hk A) where
  pic := supplies_withTrees hb hk (supplies_tree_isPicIn M hk hb) hA.pic
  steps := supplies_withTrees hb hk (supplies_tree_steps D.ground hk hb) hA.steps
  small γ P hcc hs := by
    by_cases h : γ ∈ tagged M b
    · simp only [withTrees, mix, ite_eq_left h]
      exact treeSpec_small M hk hb γ P hcc hs
    · simp only [withTrees, mix, ite_eq_right h]
      exact hA.small γ P hcc hs

/-- Souslin trees and Miller forcing can be used together with coding posets. -/
theorem companion_trees (hb : b ∈ M.carrier) (hk : k ∈ M.carrier) :
    D.Companion (withTrees hb hk (millerIterSpec M)) :=
  companion_withTrees hb hk (companion_miller D)

/-- At a stage with the empty set as its value the coding posets are not used. -/
theorem sameStage_withCodes {D : CodingGround M} (hb : b ∈ M.carrier)
    {A : CSIterSpec M (aleph2In M.carrier)} (hB : IsBookkeeping M b) {β : ZFSet.{u}}
    (hβ : β ∈ aleph2In M.carrier) (h : ZFSet.pair β ∅ ∈ b) : SameStage (D.spec hb A) A β :=
  sameStage_tasks hb hB hβ h

end RandomGuess

/-- Over a model of GCH there are stages with all the properties needed for the iteration of coding
posets. -/
theorem UniverseProfile.exists_codingGround (M : CTM.{u}) (hGCH : GCHIn M.carrier) :
    Nonempty (RandomGuess.CodingGround M) :=
  RandomGuess.nonempty_codingGround (gchIn_implies_chIn hGCH) fun h ↦
    let ⟨p, hp, H⟩ := RandomGuess.exists_oneStep_codePoset h
    ⟨p, hp, fun N hVN hs T hT Y hY z hz ↦
      H N hVN hs T hT Y hY z fun θ K hK hzK ↦ (hz θ K hK hzK).1⟩

end TopologyByExample.Forcing
