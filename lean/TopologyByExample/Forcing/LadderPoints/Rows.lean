/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderPoints.Interleave
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.FreePoints.SmallPromise
import TopologyByExample.Forcing.PartitionPromise.Rows
import TopologyByExample.Forcing.PartitionPromise.SouslinFree
import TopologyByExample.Forcing.PartitionTight.Sacks
import TopologyByExample.Forcing.PartitionTight.TotallyProper
import TopologyByExample.Forcing.Sacks.ThinTrees

/-!
# Two models with ladder uniformisation, compact points and the slalom property

Interleave the point and ladder constructions with a finitely decisive forcing. The
slalom property gives a dominating family of size `ℵ₁`, and preservation of indexed
rows gives splitting columns. Sacks forcing preserves a partition into `ℵ₁` closed
sets. Forcing with promises destroys every candidate for such a partition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration StageReflect ProperPreservation
open PartitionForcing PartitionPromise

private theorem decisive_ladder_points (A : ∀ M : CTM.{u}, CSIterSpec M (aleph2In M.carrier))
    (hpic : ∀ M, Supplies (A M) fun N Q ↦ IsPicIn N.carrier Q)
    (hsmall : ∀ M, SmallNames (A M)) (hreal : ∀ M, Supplies (A M) AddsReal)
    (hdec : ∀ M, Supplies (A M) fun N Q ↦ FinitelyDecisive N.carrier Q) {p : Bool}
    (hpart : ∀ (M : CTM.{u}), CHIn M.carrier → ∀ (B : FarRelationRows.Book M)
      {b : ZFSet.{u}} (hb : b ∈ M.carrier), IsPointBook M b → ∀ {E L : ZFSet.{u}}
      (S : LadderPoset.System M.carrier E L), CHStages (interleave B hb S.smallSpec (A M)) →
      ∀ G (hG : IsGeneric (full (interleave B hb S.smallSpec (A M))) G),
        p ↔ ClosedPartitionIn (finalModel hG).carrier) :
    ∃ N : CTM.{u}, (UniverseProfile.withoutTree false true false false false false false p).Holds
      N.carrier ∧ ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier ∧
        SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier ∧
          SplittingColumns.SplittingColumnsIn N.carrier ∧ SlalomPropertyIn N.carrier ∧
            LadderUniformisationIn N.carrier := by
  refine exists_ladder_points (J := fun N ↦ SlalomPropertyIn N.carrier) A hpic hsmall hreal
    (fun M ↦ (hdec M).mono fun _ _ h ↦
      IndexedRows.rowPreserving_of_meetsTraces (meetsTraces_of_finitelyDecisive h)) ?_
  intro M hCH B b hb hB _ E L S ha G hG hn
  have hsl : Supplies (interleave B hb S.smallSpec (A M)) fun N Q ↦
      ∀ H (hH : IsGeneric Q H), Slalom N.carrier (N.extend Q hH).carrier :=
    supplies_ladderPoints ((hdec M).mono fun _ _ h _ hH ↦ h.slalom hH)
      (fun _ _ ht _ hH ↦ slalom_of_totallyProper ht hH)
  have hs := BoundedQSet.slalom_iteration_of_proper ha.proper hsl.stage _
    (ZFSet.mem_insert _ _) G hG
  have h1 := iter_aleph1 ha.proper (ZFSet.mem_insert _ _) hG
  exact ⟨.of_dominating (hs.dominatingNumberEqAleph1In (ground_subset hG) hCH h1)
    (iff_of_false Bool.false_ne_true (not_not_intro hn)) (hpart M hCH B hb hB S ha G hG),
    hs.slalomPropertyIn (ground_subset hG) hCH h1⟩

/-- **Sacks forcing with ladder uniformisation and the point principles.** There is a
partition into `ℵ₁` closed sets. -/
theorem exists_sacks_ladder_points : ∃ N : CTM.{u},
    (UniverseProfile.withoutTree false true false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier ∧
        SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier ∧
          SplittingColumns.SplittingColumnsIn N.carrier ∧ SlalomPropertyIn N.carrier ∧
            LadderUniformisationIn N.carrier := by
  refine decisive_ladder_points sacksIterSpec (fun _ ↦ supplies_sacks.mono fun _ _ h ↦
    h ▸ isPicIn_sacks) (fun _ ↦ smallNames_sacks)
    (fun _ ↦ supplies_sacks.mono fun _ _ h ↦ h ▸ addsReal_sacks _)
    (fun _ ↦ supplies_sacks.mono fun _ _ h ↦ h ▸ finitelyDecisive_sacksPoset) ?_
  intro M hCH B b hb _ E L S ha G hG
  obtain ⟨C, D, A, e, X, h⟩ := PartitionQSet.exists_lines hCH
  have hr : Supplies (interleave B hb S.smallSpec (sacksIterSpec M)) fun N Q ↦
      PartitionTight.PreservesLines N.carrier Q C (PartitionTight.Index M.carrier) D X :=
    supplies_ladderPoints (supplies_sacks.mono fun N _ hQ ↦ hQ ▸
      PartitionTight.preservesLines_sacksPoset fun θ N' hN hX ↦
        (h.params N.carrier θ N' hN hX).2.2)
      (fun _ _ ↦ PartitionTight.preservesLines_of_totallyProper)
  exact iff_of_true rfl (h.closedPartitionIn ha.proper hr.stage hG)

/-- **Forcing with promises, ladder uniformisation and the point principles.** There is no
partition into `ℵ₁` closed sets. -/
theorem exists_promise_ladder_points : ∃ N : CTM.{u},
    (UniverseProfile.withoutTree false true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PointFamiliesFreeIn N.carrier ∧
        SplittingFarHasFreeSequenceIn N.carrier ∧ SeqCompactPointsFullIn N.carrier ∧
          SplittingColumns.SplittingColumnsIn N.carrier ∧ SlalomPropertyIn N.carrier ∧
            LadderUniformisationIn N.carrier := by
  refine decisive_ladder_points fewSpec
    (fun M ↦ supplies_fewSpec (supplies_promise_isPicIn M _ _)) smallNames_fewSpec
    (fun M ↦ supplies_fewSpec (supplies_promise_addsReal M _ _))
    (fun M ↦ supplies_fewSpec (supplies_promise_finitelyDecisive M _ _)) ?_
  intro M _ B b hb hB E L S ha G hG
  have hp : PromiseStages (interleave B hb S.smallSpec (fewSpec M)) (available M b) := by
    refine .of_eq (supplies_fewSpec (supplies_promise M _ _)) (available_mem hb) ?_ ?_
    · intro α hα
      obtain ⟨β, hβ, hαβ, hf, hx⟩ := hB.late _ small_empty α hα
      exact ⟨β, hβ, ZFSet.mem_sep.mpr ⟨ZFSet.mem_sep.mpr ⟨hβ, hf⟩, hx⟩, hαβ⟩
    · intro β hβ
      obtain ⟨hf, hx⟩ := ZFSet.mem_sep.mp hβ
      have ht := hB.isClearBook.notMem_tasks β (ZFSet.mem_sep.mp hf).1 _ hx (.inl rfl)
      exact (SameStage.mix_right _ ht).trans (.mix_left _ hβ)
  exact iff_of_false Bool.false_ne_true
    (BoundedQSet.not_closedPartitionIn_of_avoiding (hp.avoiding_of_chStages ha hG))

end TopologyByExample.Forcing.CompactPoints

assert_standard_axioms TopologyByExample.Forcing.CompactPoints.exists_sacks_ladder_points
assert_standard_axioms TopologyByExample.Forcing.CompactPoints.exists_promise_ladder_points
