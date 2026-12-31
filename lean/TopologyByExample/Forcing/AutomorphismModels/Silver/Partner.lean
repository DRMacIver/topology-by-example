/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperModels.ReachingMix
public import TopologyByExample.Forcing.SilverModels.Spec
public import TopologyByExample.Forcing.ThinSets.Schedule
public import TopologyByExample.Forcing.SouslinFree.Countable.PairRows

/-!
# Partners for the reserved stages of a Silver iteration

The iterands between tasks must preserve escaping pairs. We can use two
different iterands at limit stages on disjoint reaching sets, reserving
a third set for the compactness principles when removing Souslin trees.
When keeping a ground tree, require all the iterands to preserve it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.BranchingTower

open TransitiveModel ProperIteration TrivialInPowerRows Silver PartitionForcing.Different

variable {M : CTM.{u}} {A X : CSIterSpec M (aleph2In M.carrier)} {sh : Bool}

/-- An iteration that can occupy the stages between the coding tasks. -/
structure SlotPartner (sh : Bool) (A : CSIterSpec M (aleph2In M.carrier)) : Prop where
  pic : Supplies A fun N Q ↦ IsPicIn N.carrier Q
  small : Iterand.HasSmallNames A
  escape : Supplies A fun N Q ↦ KeepsEscape N.carrier Q
  souslin : sh = false → Supplies A PreservesSouslin

/-- Silver forcing can be used with either choice about Souslin trees. -/
theorem slotPartner_silver : SlotPartner sh (silverSpec M) :=
  ⟨supplies_silver_isPicIn, silverSpec_small,
    supplies_silver_rowPreserving.mono fun _ _ h ↦ h.keepsEscape,
    fun _ ↦ supplies_silver_preservesSouslin⟩

/-- Choose between two partners using a ground set of stages. -/
theorem SlotPartner.mix {s : ZFSet.{u}} (hs : s ∈ M.carrier)
    (hA : SlotPartner sh A) (hX : SlotPartner sh X) :
    SlotPartner sh (ProperIteration.mix A X hs) :=
  ⟨supplies_mix hs hA.pic hX.pic, .mix hs hA.small hX.small, supplies_mix hs hA.escape hX.escape,
    fun h ↦ supplies_mix hs (hA.souslin h) (hX.souslin h)⟩

/-- Insert the reserved stages for compactness outside the prescribed limits. -/
theorem SlotPartner.beside {U : ZFSet.{u}} (hU : U ∈ M.carrier)
    (B : FarRelationRows.Book M) (hA : SlotPartner sh A) :
    SlotPartner sh (ThinSets.besidePoints A B hU sh) := by
  cases sh
  · exact .mix _ hA hA
  · have hf := ThinSets.filler_schedule (B := B)
    exact .mix _ hA ⟨hf.pic, hf.small, hf.total.mono fun _ _ h ↦ h.rowPreserving.keepsEscape,
      fun h ↦ nomatch h⟩

/-- A mixture away from the reserved limits agrees with each specified iterand
on the corresponding reaching set. -/
theorem sameAtLimits_pair {S : CSIterSpec M (aleph2In M.carrier)}
    {U : ℕ → ZFSet.{u}} (h0 : U 0 ∈ M.carrier)
    (disj : ∀ i j, i ≠ j → ∀ ξ ∈ U i, ξ ∉ U j)
    (hl : ∀ ξ ∈ aleph2In M.carrier, IsLimitOrdinal ξ → ξ ∉ U 2 → SameStage S (mix A X h0) ξ) :
    SameAtLimits S A (U 0) ∧ SameAtLimits S X (U 1) :=
  ⟨fun ξ hξ h ht ↦ (hl ξ hξ h (disj 0 2 (by decide) ξ ht)).trans (.mix_left _ ht),
    fun ξ hξ h ht ↦ (hl ξ hξ h (disj 1 2 (by decide) ξ ht)).trans
      (.mix_right _ (disj 1 0 (by decide) ξ ht))⟩

end TopologyByExample.Forcing.BranchingTower
