/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteNorm.Alternate
public import TopologyByExample.Forcing.GradedFull.ListStages
public import TopologyByExample.Forcing.GradedFull.SmallSpec
public import TopologyByExample.Forcing.HitSystems.Steps
public import TopologyByExample.Forcing.RandomGuess.LastModel
import TopologyByExample.Forcing.CreatureModel.Model
import TopologyByExample.Forcing.HitSystems.Generic

/-!
# The small poset which destroys Souslin trees, as an iterand

The poset of codes for small conditions destroys all Souslin trees, adds no countable sequences and
has small names. So it can be used together with the posets which add uncountable `Q`-sets, and it
can alternate with a further iterand. The last model of such an iteration has no Souslin trees. The
iterand keeps full systems of neighbourhoods.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different
open CreatureModel ProperPreservation SubOstaszewski
open PartitionForcing hiding stagePoset
open SmallTrees
open CreatureQSet hiding Avoiding

variable {M : CTM.{u}} {b : ZFSet.{u}}

/-- The iterand keeps systems with hits. -/
theorem supplies_smallTree_keepsHit {w : ℕ∞} : Supplies (smallTreeSpec M) (KeepsHit w) := by
  refine (supplies_smallTree M).mono fun N Q h ↦ ?_
  subst h
  by_cases hw : aleph1In M.carrier = aleph1In N.carrier
  · rw [hw, codedAt_aleph1]
    exact keepsHit_codedPoset
  · refine keepsHit_of_countable totallyProper_codedAt.isProperIn ?_
    rw [codedAt, ForcingPoset.guarded_of_not hw]
    exact isCountableIn_singleton (empty_mem _)

/-- If the iterand is used at arbitrarily late stages, then the last model has no Souslin trees. -/
theorem ProperIteration.CHStages.not_existsBinarySouslinTreeIn_of_smallTree
    {S : CSIterSpec M (aleph2In M.carrier)} (hAll : CHStages S)
    (h : ∀ Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop, Supplies (smallTreeSpec M) Φ →
      Cofinally S Φ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
  refine hAll.not_existsBinarySouslinTreeIn hG fun α hα ↦ ?_
  obtain ⟨β, hβ, hαβ, hd⟩ := h _ GradedFull.supplies_smallTree_destroys α hα
  exact ⟨β, hβ, hαβ, fun hβ K hK ↦
    hd hβ K hK
    (ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hβ) hK)⟩

@[inherit_doc ProperIteration.CHStages.not_existsBinarySouslinTreeIn_of_smallTree]
theorem not_existsBinarySouslinTreeIn_of_smallTree {S : CSIterSpec M (aleph2In M.carrier)}
    (hAll : AllPic S) (hCH : CHIn M.carrier)
    (h : ∀ Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop, Supplies (smallTreeSpec M) Φ →
      Cofinally S Φ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier :=
  (hAll.chStages hCH).not_existsBinarySouslinTreeIn_of_smallTree h hG

variable (F : SplittingPoset M)

/-- The iterand can be used together with splitting posets. -/
theorem isPartner_smallTree : F.IsPartner (smallTreeSpec M) where
  pic := (isBackdrop_smallTree M).pic
  localizes β hβ P ho Q h₁ h₂ h₃ K hK _ hH :=
    localizesIn_of_slalom (V := (M.extend P hK).carrier) (subset_genericExtension P hK.one_mem)
      (suppliesSlalom_smallTree M β hβ P ho Q h₁ h₂ h₃ K hK _ hH) _ _
  small := smallTree_small M
  rows _ hpM hp := fun β hβ P ho Q h₁ h₂ h₃ K hK ↦
    rowPreservingOn_intervals ((isBackdrop_smallTree M).pic β hβ P ho Q h₁ h₂ h₃ K hK).proper
      ((isBackdrop_smallTree M).bounding β hβ P ho Q h₁ h₂ h₃ K hK)
      (subset_genericExtension P hK.one_mem hpM) hp

/-- The iterand can be used together with splitting posets and iterands which add unsplit reals. -/
theorem isCompanion_smallTree : FiniteNorm.IsCompanion F (smallTreeSpec M) where
  toIsLocalizing := (isPartner_smallTree F).toIsLocalizing
  almostBounding := (isBackdrop_smallTree M).bounding.mono fun _ _ ↦ .of_givesBounding

/-- The iterand can be used together with coding posets. -/
theorem RandomGuess.companion_smallTree (D : RandomGuess.CodingGround M) :
    D.Companion (smallTreeSpec M) where
  pic := (isBackdrop_smallTree M).pic
  steps := (supplies_smallTree_totallyProper M).mono fun _ _ ↦ steps_totallyProper D.ground
  small := smallTree_small M

end TopologyByExample.Forcing
