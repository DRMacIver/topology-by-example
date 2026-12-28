/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AutomorphismModels.Silver.Prepared
public import TopologyByExample.Forcing.MeasuredModel.Slots.Escape
public import TopologyByExample.Forcing.MeasuredTrees.Iterand
public import TopologyByExample.Forcing.SilverModels.Spec
public import TopologyByExample.Forcing.ThinSets.Schedule
public import TopologyByExample.Forcing.UnseparatedSteps.Iterate
import TopologyByExample.Forcing.AutomorphismModels.Silver.LaverEscape
import TopologyByExample.Forcing.BoundedQSet.Fillers
import TopologyByExample.Forcing.CompactPoints.Disjoint
import TopologyByExample.Forcing.CreatureModel.Model
import TopologyByExample.Forcing.HitSystems.SmallTree
import TopologyByExample.Forcing.JointProfiles.SplittingNoPartition
import TopologyByExample.Forcing.Laver.Souslin
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.UnseparatedSteps.FillerRows

/-!
# A common schedule for automorphisms and splitting tasks

Put Silver forcing and measured trees on two disjoint reaching sets of limits.
Use a third set for the compact point and thin set constructions when destroying
Souslin trees. Between splitting tasks, unreserved stages with the empty
bookkeeping value and those with a chosen tag both occur arbitrarily late.
This allows Laver and Mathias forcing to occur cofinally in the same iteration.
Using the same forcing in both places gives the schedule for a single partner.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.BranchingTower

open TransitiveModel ProperIteration ProperPreservation BoundedQSet PartitionForcing.Different
open CreatureModel MeasuredModel CompactPoints StageReflect FarQSetRows
open TrivialGluing TrivialInPowerRows Silver MeasuredTrees UniverseProfile
open PartitionForcing.SmallTrees

variable {M : CTM.{u}} {A X : CSIterSpec M (aleph2In M.carrier)} {sh : Bool}

/-- An iteration that can occupy the stages between the coding tasks. -/
structure SlotPartner (sh : Bool) (A : CSIterSpec M (aleph2In M.carrier)) : Prop where
  pic : Supplies A fun N Q ↦ IsPicIn N.carrier Q
  small : Iterand.HasSmallNames A
  escape : Supplies A fun N Q ↦ KeepsEscape N.carrier Q
  souslin : sh = false → Supplies A PreservesSouslin

/-- Laver forcing can occupy the free stages with either choice about Souslin trees. -/
theorem slotPartner_laver : SlotPartner sh (laverIterSpec M) :=
  ⟨supplies_laver.mono fun _ _ h ↦ h ▸ isPicIn_laver,
    fun _ _ hcc hs _ hτ ↦ Iterand.small_niceName hcc hs hτ,
    supplies_laver.mono fun _ _ h ↦ h ▸ LaverHitting.laverPoset_keepsEscape,
    fun _ ↦ supplies_laver.mono fun N _ h ↦ h ▸ LaverAlternation.preservesSouslin_laver N⟩

private theorem SlotPartner.mix {s : ZFSet.{u}} (hs : s ∈ M.carrier)
    (hA : SlotPartner sh A) (hX : SlotPartner sh X) :
    SlotPartner sh (ProperIteration.mix A X hs) :=
  ⟨supplies_mix hs hA.pic hX.pic, .mix hs hA.small hX.small, supplies_mix hs hA.escape hX.escape,
    fun h ↦ supplies_mix hs (hA.souslin h) (hX.souslin h)⟩

private theorem SlotPartner.beside {U : ZFSet.{u}} (hU : U ∈ M.carrier)
    (B : FarRelationRows.Book M) (hA : SlotPartner sh A) :
    SlotPartner sh (ThinSets.besidePoints A B hU sh) := by
  cases sh
  · exact .mix _ hA hA
  · have hf := ThinSets.filler_schedule (B := B)
    exact .mix _ hA ⟨hf.pic, hf.small, hf.total.mono fun _ _ h ↦ h.rowPreserving.keepsEscape,
      fun h ↦ nomatch h⟩

/-- Structural facts about the iteration and the model obtained by forcing with it.
The choice of partner determines the tests used for validity of all coding tasks. -/
structure SlotRun (R : CSIterSpec M (aleph2In M.carrier)) (sh : Bool) (F : SplittingPoset M)
    {b : ZFSet.{u}} (hb : b ∈ M.carrier) (T : CSIterSpec M (aleph2In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric (full (F.withSplitting hb T)) G)
    (L : CSIterSpec M (aleph2In M.carrier) := R) : Prop where
  allPic : AllPic (F.withSplitting hb T)
  small : (full (F.withSplitting hb T)).P ⊆ PartitionForcing.Small M.carrier
  /-- The first partner occurs at arbitrarily late stages with a tagged value. -/
  cofinal : ∀ {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}, Supplies R Φ →
    Cofinally (F.withSplitting hb T) Φ
  /-- The second partner occurs at arbitrarily late stages with empty value. -/
  cofinal_empty : ∀ {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}, Supplies L Φ →
    Cofinally (F.withSplitting hb T) Φ
  /-- A shared property of all fillers holds at every stage of `T`. -/
  other_pair : ∀ {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}, Supplies R Φ →
    Supplies L Φ → Supplies (silverSpec M) Φ → Supplies (measuredSpec M) Φ →
    (∀ N Q, RowHitting.TotallyProper N.carrier Q → Φ N Q) → Supplies T Φ
  tree : sh ↔ ¬ ExistsBinarySouslinTreeIn (finalModel hG).carrier
  induced : AutomorphismsInducedIn (finalModel hG).carrier
  steps : UnseparatedStepsIn (finalModel hG).carrier
  reaping : ¬ MillerReapingIn (finalModel hG).carrier
  points : sh = true → ThinSetPrincipleIn (finalModel hG).carrier ∧
    SplittingFarHasFreeSequenceIn (finalModel hG).carrier ∧
    SeqCompactPointsFullIn (finalModel hG).carrier

/-- When both partners agree, it suffices to verify their property once. -/
theorem SlotRun.other {R T : CSIterSpec M (aleph2In M.carrier)} {F : SplittingPoset M}
    {b : ZFSet.{u}} {hb : b ∈ M.carrier} {G : Set ZFSet.{u}}
    {hG : IsGeneric (full (F.withSplitting hb T)) G} (run : SlotRun R sh F hb T hG)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hr : Supplies R Φ) :
    Supplies (silverSpec M) Φ → Supplies (measuredSpec M) Φ →
    (∀ N Q, RowHitting.TotallyProper N.carrier Q → Φ N Q) → Supplies T Φ :=
  run.other_pair hr hr

/-- Run two chosen partners cofinally while ensuring the prescribed limit stages.
The separated ground family suffices for preservation of escapes by the splitting tasks. -/
theorem exists_slotRun_pair (R L : ∀ M : CTM.{u}, CSIterSpec M (aleph2In M.carrier))
    (sh : Bool) (hR : ∀ M, SlotPartner sh (R M)) (hL : ∀ M, SlotPartner sh (L M)) :
    ∃ (M : CTM.{u}) (ι r : ZFSet.{u}) (Y : ZFSet.{u} → Set ℕ) (D : CreatureQSet.Params M.carrier)
      (F : SplittingPoset M) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (T : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (full (F.withSplitting hb T)) G),
      GCHIn M.carrier ∧ Slots.Ground M.carrier ι r Y ∧ IsMeasured M Y D ∧
      F.E = fullDescribed D ∧ F.x = functions M.carrier Y ∧ F.s' = D.guardWidth ∧
      IsBookkeeping M b ∧ SlotRun (R M) sh F hb T hG (L M) := by
  obtain ⟨M, hM, -, U, disj, hu, B, hg⟩ := FarRelationRows.exists_disjoint_book.{u} 2
  obtain ⟨ι, r, Y, hY⟩ := Slots.exists_ground hM.ch
  obtain ⟨D, F, hD, hF, hx, hw, -⟩ := hY.toIsBase.exists_measured (M := M)
  obtain ⟨b, hb, hB⟩ := exists_isPointBook (M := M) (hM.gch rfl)
  let A := mix (silverSpec M) (measuredSpec M) (hu 0).1
  let X := ThinSets.besidePoints A B (hu 2).1 sh
  let T := mix (R M) (mix (L M) X (available_mem hb)) (availableTagged_mem hb)
  let S := F.withSplitting hb T
  have hs : SlotPartner sh (silverSpec M) :=
    ⟨supplies_silver_isPicIn, silverSpec_small,
      supplies_silver_rowPreserving.mono fun _ _ h ↦ h.keepsEscape,
      fun _ ↦ supplies_silver_preservesSouslin⟩
  have hm : SlotPartner sh (measuredSpec M) :=
    ⟨supplies_measured_isPicIn, measuredSpec_small,
      supplies_measured_rowPreserving.mono fun _ _ h ↦ h.keepsEscape,
      fun _ ↦ supplies_measured_preservesSouslin⟩
  have hA : SlotPartner sh A := .mix _ hs hm
  have hT : SlotPartner sh T := .mix _ (hR M) (.mix _ (hL M) (hA.beside _ B))
  have hAll : AllPic S := allPic_mix _ (F.supplies_isPicIn hb) hT.pic
  have hSm : (full S).P ⊆ PartitionForcing.Small M.carrier :=
    Iterand.small_conditions_of_stage _ (hAll.aleph2CC hM.ch)
      (.mix _ (fun _ _ hcc hs ↦ F.E.names_small hcc hs F.small F.size) hT.small) _ _
  have he := supplies_mix (tasks_mem hb) (hY.supplies_escape hb hD hF) hT.escape
  obtain ⟨G, hG, -⟩ := exists_generic M (full S) (ForcingPoset.one_mem_P _)
  have hfree {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
      (hr : Supplies (R M) Φ ∨ Supplies (L M) Φ) : Cofinally S Φ :=
    hB.cofinally_three hb (tasks_mem hb) (fun β _ ↦ SameStage.refl X β)
      hB.isClearBook.notMem_tasks (hr.imp_right Or.inl)
  have ht : sh ↔ ¬ ExistsBinarySouslinTreeIn (finalModel hG).carrier := by
    cases sh
    · exact iff_of_false Bool.false_ne_true (not_not_intro
        (existsSouslinTree_of_stages hM hAll
          (supplies_mix _ (F.supplies_preservesSouslin hb) (hT.souslin rfl)).stage hG))
    · exact iff_of_true rfl (not_existsBinarySouslinTreeIn_of_smallTree hAll hM.ch
        (fun _ h ↦ hB.cofinally_three hb (tasks_mem hb) (ThinSets.besidePoints_free (hu 2).1 rfl)
          hB.isClearBook.notMem_tasks (.inr (.inr h))) hG)
  have hstage : ∀ β, ¬ IsFree M β → SameStage S X β :=
    fun _ hn ↦ (SameStage.mix_right _ fun h ↦ hn (hB.isFree_of_mem_tasks h)).trans
      ((SameStage.mix_right _ fun h ↦ hn (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp h).1).2).trans
        (.mix_right _ fun h ↦ hn (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp h).1).2))
  obtain ⟨hl, hp⟩ := ThinSets.besidePoints_stages (hu 2).1 hg hstage
  have hs : SameAtLimits S (silverSpec M) (U 0) := fun ξ hξ h ht ↦
    (hl ξ hξ h (disj 0 2 (by decide) ξ ht)).trans (.mix_left _ ht)
  have hm : SameAtLimits S (measuredSpec M) (U 1) := fun ξ hξ h ht ↦
    (hl ξ hξ h (disj 1 2 (by decide) ξ ht)).trans (.mix_right _ (disj 1 0 (by decide) ξ ht))
  have hprep := Prepared.of_reaching hAll hM.ch he.stage hG
    (hu 0).2.1 (hu 1).2.1 hs hm supplies_measured_catching
  refine ⟨M, ι, r, Y, D, F, b, hb, T, G, hG, hM.gch rfl, hY, hD, hF, hx, hw,
    hB.isClearBook.isBookkeeping, hAll, hSm, fun h ↦ hfree (.inl h), fun h ↦ hfree (.inr h),
    ?_, ht, hprep.automorphismsInducedIn,
    unseparatedStepsIn_of_keepsEscape hAll hM.ch he hG,
    hAll.not_millerReaping hM.ch hG (hs.cofinally (hu 0).2.1 supplies_silver_addsSplitting),
    fun hsh ↦ hp hsh hAll (hM.gch rfl) hSm hG⟩
  intro Φ hr hl hs hm hf
  have ha := supplies_mix (hu 0).1 hs hm
  refine supplies_mix _ hr (supplies_mix _ hl (supplies_mix _ ha ?_))
  cases sh
  · exact ha
  exact (ThinSets.filler_schedule (B := B)).total.mono hf

/-- Run the same partner in both positions. -/
theorem exists_slotRun (R : ∀ M : CTM.{u}, CSIterSpec M (aleph2In M.carrier))
    (sh : Bool) (hR : ∀ M, SlotPartner sh (R M)) :
    ∃ (M : CTM.{u}) (ι r : ZFSet.{u}) (Y : ZFSet.{u} → Set ℕ) (D : CreatureQSet.Params M.carrier)
      (F : SplittingPoset M) (b : ZFSet.{u}) (hb : b ∈ M.carrier)
      (T : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
      (hG : IsGeneric (full (F.withSplitting hb T)) G),
      GCHIn M.carrier ∧ Slots.Ground M.carrier ι r Y ∧ IsMeasured M Y D ∧
      F.E = fullDescribed D ∧ F.x = functions M.carrier Y ∧ F.s' = D.guardWidth ∧
      IsBookkeeping M b ∧ SlotRun (R M) sh F hb T hG :=
  exists_slotRun_pair R R sh hR hR

end TopologyByExample.Forcing.BranchingTower
