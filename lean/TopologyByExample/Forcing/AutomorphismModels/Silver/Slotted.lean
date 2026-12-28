/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AutomorphismModels.Silver.Prepared
public import TopologyByExample.Forcing.MeasuredModel.Slots.Result
public import TopologyByExample.Forcing.ThinSets.Schedule
public import TopologyByExample.Forcing.UnseparatedSteps.Iterate
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.AutomorphismModels.Silver.LaverEscape
import TopologyByExample.Forcing.BoundedQSet.Fillers
import TopologyByExample.Forcing.CompactPoints.Disjoint
import TopologyByExample.Forcing.CreatureModel.Model
import TopologyByExample.Forcing.HitSystems.SmallTree
import TopologyByExample.Forcing.JointProfiles.SplittingNoPartition
import TopologyByExample.Forcing.Laver.Souslin
import TopologyByExample.Forcing.MeasuredModel.Slots.Escape
import TopologyByExample.Forcing.MeasuredTrees.Iterand
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.SilverModels.Spec
import TopologyByExample.Forcing.SouslinFree.Countable.MillerStep
import TopologyByExample.Forcing.UnseparatedSteps.FillerRows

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

variable {M : CTM.{u}} {F : SplittingPoset M} {A X : CSIterSpec M (aleph2In M.carrier)}
  {bc sh : Bool}

/-- Requirements on the stages between splitting tasks. -/
private structure SupportsSlots (F : SplittingPoset M) (bc sh : Bool)
    (A : CSIterSpec M (aleph2In M.carrier)) : Prop where
  pic : Supplies A fun N Q ↦ IsPicIn N.carrier Q
  small : Iterand.HasSmallNames A
  step : Supplies A fun N Q ↦ ∀ hN : M.carrier ⊆ N.carrier, SlottedIterand F N hN Q
  escape : Supplies A fun N Q ↦ KeepsEscape N.carrier Q
  rows : bc = false → Supplies A fun N Q ↦ RowHitting.RowPreserving N.carrier Q
  souslin : sh = false → Supplies A PreservesSouslin

private theorem SupportsSlots.mix {s : ZFSet.{u}} (hs : s ∈ M.carrier)
    (hA : SupportsSlots F bc sh A) (hX : SupportsSlots F bc sh X) :
    SupportsSlots F bc sh (ProperIteration.mix A X hs) :=
  ⟨supplies_mix hs hA.pic hX.pic, .mix hs hA.small hX.small, supplies_mix hs hA.step hX.step,
    supplies_mix hs hA.escape hX.escape, fun h ↦ supplies_mix hs (hA.rows h) (hX.rows h),
    fun h ↦ supplies_mix hs (hA.souslin h) (hX.souslin h)⟩

private theorem supportsSlots_laver : SupportsSlots F true sh (laverIterSpec M) :=
  ⟨(LaverAlternation.isLocalizing_laver F).pic, (LaverAlternation.isLocalizing_laver F).small,
    supplies_laver.mono fun _ _ h _ ↦ .inl (.laver h),
    supplies_laver.mono fun _ _ h ↦ h ▸ LaverHitting.laverPoset_keepsEscape,
    fun h ↦ (nomatch h),
    fun _ ↦ supplies_laver.mono fun N _ h ↦ h ▸ LaverAlternation.preservesSouslin_laver N⟩

private theorem SupportsSlots.of_rows (hp : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hs : Iterand.HasSmallNames A)
    (ht : Supplies A fun N Q ↦ ∀ hN : M.carrier ⊆ N.carrier, SlottedIterand F N hN Q)
    (hr : Supplies A fun N Q ↦ RowHitting.RowPreserving N.carrier Q)
    (hu : sh = false → Supplies A PreservesSouslin) : SupportsSlots F bc sh A :=
  ⟨hp, hs, ht, hr.mono fun _ _ h ↦ h.keepsEscape, fun _ ↦ hr, hu⟩

private theorem supportsSlots_miller : SupportsSlots F bc sh (millerIterSpec M) :=
  .of_rows (isPartner_miller F).pic (isPartner_miller F).small
    (supplies_miller.mono fun _ _ h _ ↦ .inr (.inr (.inr (.inr h))))
    (supplies_miller.mono fun _ _ h ↦ h ▸ RowHitting.rowPreserving_miller)
    fun _ ↦ supplies_miller_preservesSouslin

private theorem supportsSlots_silver : SupportsSlots F bc sh (silverSpec M) :=
  .of_rows supplies_silver_isPicIn silverSpec_small
    (supplies_silver.mono fun _ _ ⟨_, h⟩ _ ↦ .inr (.inl h))
    supplies_silver_rowPreserving fun _ ↦ supplies_silver_preservesSouslin

private theorem supportsSlots_measured : SupportsSlots F bc sh (measuredSpec M) :=
  .of_rows supplies_measured_isPicIn measuredSpec_small
    (supplies_measured.mono fun _ _ ⟨_, h⟩ _ ↦ .inr (.inr (.inl h)))
    supplies_measured_rowPreserving fun _ ↦ supplies_measured_preservesSouslin

private theorem SupportsSlots.beside {U : ZFSet.{u}} (hU : U ∈ M.carrier)
    (B : FarRelationRows.Book M) (hA : SupportsSlots F bc sh A) :
    SupportsSlots F bc sh (ThinSets.besidePoints A B hU sh) := by
  cases sh
  · exact .mix _ hA hA
  · have hf := ThinSets.filler_schedule (B := B)
    exact .mix _ hA (.of_rows hf.pic hf.small
      (hf.total.mono fun _ _ h _ ↦ .inr (.inr (.inr (.inl h))))
      (hf.total.mono fun _ _ h ↦ h.rowPreserving) fun h ↦ nomatch h)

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
  obtain ⟨M, hM, -, U, disj, hu, B, hg⟩ := FarRelationRows.exists_disjoint_book.{u} 2
  obtain ⟨ι, r, Y, hY⟩ := Slots.exists_ground hM.ch
  obtain ⟨D, F, hD, hF, hx, hw, -⟩ := hY.toIsBase.exists_measured (M := M)
  obtain ⟨b, hb, hB⟩ := exists_isPointBook (M := M) (hM.gch rfl)
  let A := mix (silverSpec M) (measuredSpec M) (hu 0).1
  let X := ThinSets.besidePoints A B (hu 2).1 sh
  let R := cond bc (laverIterSpec M) (millerIterSpec M)
  let T := mix R X (available_mem hb)
  let S := F.withSplitting hb T
  have hA : SupportsSlots F bc sh A := .mix _ supportsSlots_silver supportsSlots_measured
  have hR : SupportsSlots F bc sh R := by
    cases bc
    · exact supportsSlots_miller
    exact supportsSlots_laver
  have hT : SupportsSlots F bc sh T := .mix _ hR (hA.beside _ B)
  have hAll : AllPic S := allPic_mix _ (F.supplies_isPicIn hb) hT.pic
  have hSm : (full S).P ⊆ PartitionForcing.Small M.carrier :=
    Iterand.small_conditions_of_stage _ (hAll.aleph2CC hM.ch)
      (.mix _ (fun _ _ hcc hs ↦ F.E.names_small hcc hs F.small F.size) hT.small) _ _
  have hS : SlottedStages F S :=
    (supplies_mix (tasks_mem hb) (F.E.supplies_spec hb fun _ _ _ _ hd hg _ ↦
      .inl (.split hd hg rfl)) hT.step).stage
  have he := supplies_mix (tasks_mem hb) (hY.supplies_escape hb hD hF) hT.escape
  obtain ⟨G, hG, -⟩ := exists_generic M (full S) (ForcingPoset.one_mem_P _)
  have hfree {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
      (hr : Supplies R Φ) : Cofinally S Φ :=
    hB.cofinally_mixed hb (tasks_mem hb) (fun β _ ↦ SameStage.refl X β)
      hB.isClearBook.notMem_tasks (.inl hr)
  have hL : bc = true → LaverStages S := by
    rintro rfl α hα
    obtain ⟨β, hβ, hαβ, h⟩ := hfree supplies_laver α hα
    exact ⟨β, hβ, hαβ, h hβ⟩
  have hU : bc = false → Cofinally S AddsUnbounded := by
    rintro rfl
    exact hfree supplies_miller_addsUnbounded
  have ht : sh ↔ ¬ ExistsBinarySouslinTreeIn (finalModel hG).carrier := by
    cases sh
    · exact iff_of_false Bool.false_ne_true (not_not_intro
        (existsSouslinTree_of_stages hM hAll
          (supplies_mix _ (F.supplies_preservesSouslin hb) (hT.souslin rfl)).stage hG))
    · exact iff_of_true rfl (not_existsBinarySouslinTreeIn_of_smallTree hAll hM.ch
        (fun _ h ↦ hB.cofinally_mixed hb (tasks_mem hb) (ThinSets.besidePoints_free (hu 2).1 rfl)
          hB.isClearBook.notMem_tasks (.inr h)) hG)
  have hstage : ∀ β, ¬ IsFree M β → SameStage S X β := sameStage_of_not_isFree hb hB
  obtain ⟨hl, hp⟩ := ThinSets.besidePoints_stages (hu 2).1 hg hstage
  have hs : SameAtLimits S (silverSpec M) (U 0) := fun ξ hξ h ht ↦
    (hl ξ hξ h (disj 0 2 (by decide) ξ ht)).trans (.mix_left _ ht)
  have hm : SameAtLimits S (measuredSpec M) (U 1) := fun ξ hξ h ht ↦
    (hl ξ hξ h (disj 1 2 (by decide) ξ ht)).trans (.mix_right _ (disj 1 0 (by decide) ξ ht))
  have hprep := Prepared.of_reaching hAll hM.ch he.stage hG
    (hu 0).2.1 (hu 1).2.1 hs hm supplies_measured_catching
  obtain ⟨h, hc, hn⟩ := hS.holds hAll hSm hL hU hT.rows (hM.gch rfl)
    hB.isClearBook.isBookkeeping hY hD hF hx hw hG ht
  exact ⟨_, h, hc, hprep.automorphismsInducedIn,
    unseparatedStepsIn_of_keepsEscape hAll hM.ch he hG,
    hAll.not_millerReaping hM.ch hG (hs.cofinally (hu 0).2.1 supplies_silver_addsSplitting),
    hn, fun hsh ↦ hp hsh hAll (hM.gch rfl) hSm hG⟩

assert_standard_axioms exists_qSet_measured_automorphismsInduced

end TopologyByExample.Forcing.BranchingTower
