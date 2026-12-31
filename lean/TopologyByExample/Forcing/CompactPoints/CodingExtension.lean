/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.CreatureQSets
public import TopologyByExample.Forcing.UnseparatedSteps.CodingRow
public import TopologyByExample.Forcing.UnseparatedSteps.FillerRows
import TopologyByExample.Forcing.HitSystems.SmallTree
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.RandomGuess.Model
import TopologyByExample.Forcing.SouslinFree.Countable.MillerStep
import TopologyByExample.Forcing.UnseparatedSteps.Fillers

/-!
# Coding with small uniformity and prescribed iterands at limit stages

Use Miller forcing cofinally often for unbounded reals. A companion of the coding
forcing can occupy all limits outside the set supporting the point guesses.
If a Souslin tree is to survive, the companion occupies the other limits too.
Otherwise the five reserved stages give free sequences and compact points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarQSetRows

open TransitiveModel ProperIteration ProperPreservation BoundedQSet UniverseProfile
open CreatureModel CompactPoints StageReflect TrivialInPowerRows
open PartitionForcing.Different PartitionForcing.SmallTrees
open FarRelationRows hiding withTree

variable {M : CTM.{u}} {A : CSIterSpec M (aleph2In M.carrier)}

/-- Insert coding and Miller iterands around a companion and a book of compact points. -/
theorem exists_coding_points_extension (hM : IsGround M.carrier false)
    {U : ZFSet.{u}} (hU : U ∈ M.carrier) (B : FarRelationRows.Book M)
    (hg : ∀ α ∈ aleph2In M.carrier, α ∉ U → ZFSet.pair α ∅ ∈ B.g)
    {D : RandomGuess.CodingGround M} (hA : D.Companion A)
    (hAe : Supplies A fun N Q ↦ KeepsEscape N.carrier Q)
    (hAS : Supplies A PreservesSouslin) (sh : Bool) :
    ∃ S : CSIterSpec M (aleph2In M.carrier), AllPic S ∧
      (∀ α ∈ aleph2In M.carrier, IsLimitOrdinal α → α ∉ U → SameStage S A α) ∧
      (Supplies S fun N Q ↦ KeepsEscape N.carrier Q) ∧
      ∃ G, ∃ hG : IsGeneric (full S) G,
        (withQSet true false true false false false false sh).Holds (finalModel hG).carrier ∧
          ContinuumEqAleph2In (finalModel hG).carrier ∧
          (sh = true → SplittingFarHasFreeSequenceIn (finalModel hG).carrier ∧
            SeqCompactPointsFullIn (finalModel hG).carrier) := by
  obtain ⟨b, hb, hB⟩ := exists_isPointBook (M := M) (hM.gch rfl)
  let X := besidePoints A B hU sh
  let T := mix (millerIterSpec M) X (available_mem hb)
  let S := D.spec hb T
  have hx : D.Companion X ∧ (Supplies X fun N Q ↦ KeepsEscape N.carrier Q) := by
    cases sh
    · exact ⟨companion_mix _ hA hA, supplies_mix _ hAe hAe⟩
    · have hf := isFiller_reserved (B := B) isFiller_smallTree
      exact ⟨companion_mix _ hA (hf.companion D), supplies_mix _ hAe
        (hf.total.mono fun _ _ h ↦ h.rowPreserving.keepsEscape)⟩
  have hT : D.Companion T := companion_mix _ (RandomGuess.companion_miller D) hx.1
  have he : Supplies S fun N Q ↦ KeepsEscape N.carrier Q :=
    D.supplies_escape hb (supplies_mix (available_mem hb) supplies_miller_escape hx.2)
  have hAll := hT.allPic D.ground hb
  obtain ⟨G, hG, -⟩ := exists_generic M (full S) (ForcingPoset.one_mem_P _)
  have ht : sh ↔ ¬ ExistsBinarySouslinTreeIn (finalModel hG).carrier := by
    cases sh
    · exact iff_of_false Bool.false_ne_true (not_not_intro
        (existsSouslinTree_of_stages hM hAll (RandomGuess.CodingGround.preservesSouslin hb hT
          (supplies_mix _ supplies_miller_preservesSouslin (supplies_mix _ hAS hAS))) hG))
    · exact iff_of_true rfl (not_existsBinarySouslinTreeIn_of_smallTree hAll hM.ch
        (fun _ h ↦ hB.cofinally_mixed hb (tasks_mem hb) (besidePoints_free hU rfl)
          hB.isClearBook.notMem_tasks (.inr h)) hG)
  obtain ⟨hc, hp⟩ := RandomGuess.CodingGround.holds hb hT (hM.gch rfl)
    hB.isClearBook.isBookkeeping hG (hB.cofinally_mixed hb (tasks_mem hb)
      (fun β _ ↦ SameStage.refl X β) hB.isClearBook.notMem_tasks
      (.inl supplies_miller_addsUnbounded)) ht
  have hstage : ∀ β, ¬ IsFree M β → SameStage S X β := sameStage_of_not_isFree hb hB
  obtain ⟨hl, hpoints⟩ := besidePoints_stages hU hg hstage
  exact ⟨S, hAll, hl, he, G, hG, hp, hc, fun hs ↦
    (hpoints hs).last hAll (hM.gch rfl) (hT.small_conditions D.ground hb hM.ch) hG⟩

end TopologyByExample.Forcing.FarQSetRows
