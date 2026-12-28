/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AutomorphismModels.Silver.SlotSchedule
public import TopologyByExample.Forcing.MeasuredModel.Slots.Result
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.AutomorphismModels.Silver.LaverEscape
import TopologyByExample.Forcing.Laver.Souslin
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.SouslinFree.Countable.MillerStep
import TopologyByExample.Forcing.UnseparatedSteps.CodingRow

/-!
# Induced automorphisms with an uncountable Q-set and small category covering

Prescribe Silver forcing and measured trees on two disjoint reaching sets of limits.
A third set supports guesses for the compact point and thin set constructions when we
want to destroy Souslin trees. Between these stages the bookkeeping runs the measured
splitting tasks. Laver forcing gives Borel's conjecture. In its place Miller forcing
gives a small bounding number with large dominating number. Separation of the ground
functions ensures that the splitting tasks preserve escapes. The tagged slaloms allow
measured trees to preserve the tests with values used by these tasks.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.BranchingTower

open TransitiveModel ProperIteration ProperPreservation BoundedQSet PartitionForcing.Different
open CreatureModel MeasuredModel CompactPoints StageReflect FarQSetRows
open TrivialGluing TrivialInPowerRows Silver MeasuredTrees UniverseProfile
open PartitionForcing.SmallTrees

variable {M : CTM.{u}} {sh : Bool}

private theorem slotPartner_laver : SlotPartner sh (laverIterSpec M) :=
  ⟨supplies_laver.mono fun _ _ h ↦ h ▸ isPicIn_laver,
    fun _ _ hcc hs _ hτ ↦ Iterand.small_niceName hcc hs hτ,
    supplies_laver.mono fun _ _ h ↦ h ▸ LaverHitting.laverPoset_keepsEscape,
    fun _ ↦ supplies_laver.mono fun N _ h ↦ h ▸ LaverAlternation.preservesSouslin_laver N⟩

private theorem slotPartner_miller : SlotPartner sh (millerIterSpec M) :=
  ⟨supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller,
    fun _ _ hcc hs _ hτ ↦ Iterand.small_niceName hcc hs hτ,
    supplies_miller_escape, fun _ ↦ supplies_miller_preservesSouslin⟩

/-- Induced automorphisms with an uncountable Q-set, small category covering and
large dominating number. The first argument chooses Borel's conjecture or small bounding.
The second chooses Souslin's hypothesis. The models without Souslin trees also satisfy
the thin set, free sequence and compact point principles. -/
theorem exists_qSet_measured_automorphismsInduced (bc sh : Bool) :
    ∃ N : CTM.{u}, (withQSet true bc true false true bc false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier ∧
      UnseparatedStepsIn N.carrier ∧ ¬ MillerReapingIn N.carrier ∧
      ¬ SmallHittingSubfamiliesIn N.carrier ∧
      (sh = true → ThinSetPrincipleIn N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
        SeqCompactPointsFullIn N.carrier) := by
  let R := fun M : CTM.{u} ↦ cond bc (laverIterSpec M) (millerIterSpec M)
  have hR : ∀ M, SlotPartner sh (R M) := by
    intro M
    cases bc
    · exact slotPartner_miller
    exact slotPartner_laver
  obtain ⟨M, ι, r, Y, D, F, b, hb, T, G, hG, hGCH, hY, hD, hF, hx, hw, hBk, run⟩ :=
    exists_slotRun R sh hR
  let S := F.withSplitting hb T
  have hT : Supplies T fun N Q ↦ ∀ hN : M.carrier ⊆ N.carrier, SlottedIterand F N hN Q := by
    refine run.other ?_ (supplies_silver.mono fun _ _ ⟨_, h⟩ _ ↦ .inr (.inl h))
      (supplies_measured.mono fun _ _ ⟨_, h⟩ _ ↦ .inr (.inr (.inl h)))
      (fun _ _ h _ ↦ .inr (.inr (.inr (.inl h))))
    cases bc
    · exact supplies_miller.mono fun _ _ h _ ↦ .inr (.inr (.inr (.inr h)))
    exact supplies_laver.mono fun _ _ h _ ↦ .inl (.laver h)
  have hS : SlottedStages F S :=
    (supplies_mix (tasks_mem hb) (F.E.supplies_spec hb fun _ _ _ _ hd hg _ ↦
      .inl (.split hd hg rfl)) hT).stage
  have hL : bc = true → LaverStages S := by
    rintro rfl α hα
    obtain ⟨β, hβ, hαβ, h⟩ := run.cofinal supplies_laver α hα
    exact ⟨β, hβ, hαβ, h hβ⟩
  have hU : bc = false → Cofinally S AddsUnbounded := by
    rintro rfl
    exact run.cofinal supplies_miller_addsUnbounded
  have hr : bc = false → Supplies T fun N Q ↦ RowHitting.RowPreserving N.carrier Q := by
    rintro rfl
    exact run.other (supplies_miller.mono fun _ _ h ↦ h ▸ RowHitting.rowPreserving_miller)
      supplies_silver_rowPreserving supplies_measured_rowPreserving fun _ _ h ↦ h.rowPreserving
  obtain ⟨h, hc, hn⟩ := hS.holds run.allPic run.small hL hU hr hGCH hBk hY hD hF hx hw hG run.tree
  exact ⟨_, h, hc, run.induced, run.steps, run.reaping, hn, run.points⟩

assert_standard_axioms exists_qSet_measured_automorphismsInduced

end TopologyByExample.Forcing.BranchingTower
