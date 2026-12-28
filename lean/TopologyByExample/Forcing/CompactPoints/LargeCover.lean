/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.CodeStages
public import TopologyByExample.Forcing.OneSidedCoding.LargeCover
public import TopologyByExample.Forcing.UnseparatedSteps.FillerRows
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.HitSystems.SmallTree
import TopologyByExample.Forcing.OstaszewskiFull.Linked

/-!
# Free sequences, compact points and a Q-set with large covering number

Use one-sided coding for Q-sets. The remaining task stages are used for Cohen
forcing. At stages with no task choose whether to add unsplit sets, make the old
reals meagre or keep adding Cohen reals. These choices all preserve escaping pairs,
so the models also have inseparable steps of towers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarQSetRows

open TransitiveModel ProperIteration StageReflect UniverseProfile
open BoundedQSet CompactPoints RowHitting TrivialInPowerRows
open PartitionForcing.SmallTrees

open ProperPreservation PartitionForcing.Different

variable {M : CTM.{u}} {A : CSIterSpec M (aleph2In M.carrier)}

/-- Use `A` on all five reserved stages. To keep a Souslin tree it suffices
that `A` preserves one. To eliminate all Souslin trees let `A` use the small
tree poset on the remaining free stages. -/
theorem exists_qSet_largeCover_reserved (hM : IsGround M.carrier false)
    (s n sh : Bool) (h : n = false → s = true)
    (hAp : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hAr : Supplies A fun N Q ↦ RowPreserving N.carrier Q)
    (ha : Iterand.HasSmallNames A) (hAS : sh = false → Supplies A PreservesSouslin)
    (hAT : sh = true → ∀ β, IsFree M β → SameStage A (smallTreeSpec M) β) :
    ∃ S : CSIterSpec M (aleph2In M.carrier), AllPic S ∧
      (full S).P ⊆ PartitionForcing.Small M.carrier ∧
      (∀ β, ¬ IsFree M β → SameStage S A β) ∧
      (Supplies S fun N Q ↦ KeepsEscape N.carrier Q) ∧
      (∀ Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop, Supplies A Φ →
        Supplies (cohenSpec M aleph2In_mem isOrdinal_aleph2In) Φ →
        Supplies (largeCoverSpec M s n) Φ →
        (∀ D : Ground M.carrier, ∀ b, ∀ hb : b ∈ M.carrier,
          Supplies (OneSidedCoding.taskSpec D hb) Φ) → Supplies S Φ) ∧
      ∃ G, ∃ hG : IsGeneric (full S) G,
        (withQSet s false true true n false false sh).Holds (finalModel hG).carrier ∧
          ContinuumEqAleph2In (finalModel hG).carrier := by
  obtain ⟨b, hb, hB⟩ := exists_isPointBook (M := M) (hM.gch rfl)
  let R := largeCoverSpec M s n
  obtain ⟨hR, hr, hrS, hRE, hR'⟩ := largeCoverSpec_supplies M s n
  obtain ⟨T, A₀, e, E⟩ := exists_setting hM.ch
  let D : Ground M.carrier := ⟨T, A₀, e, E.memB, E.memA, E.meme⟩
  let C := cohenSpec M aleph2In_mem isOrdinal_aleph2In
  let J := codeStages hb (OneSidedCoding.taskSpec D hb) C
  let S := mix J (mix R A (available_mem hb)) (tasks_mem hb)
  have hJR : Supplies J (fun N Q ↦ RowPreserving N.carrier Q) :=
    supplies_mix _ (OneSidedCoding.supplies_task_rowPreserving D hb)
      (supplies_cohen_rowPreserving M _ _)
  have hJP : Supplies J (fun N Q ↦ IsPicIn N.carrier Q) :=
    supplies_mix _ (OneSidedCoding.supplies_task_isPicIn D hb) (supplies_cohen_isPicIn M _ _)
  have hkeep : Supplies S (KeepsRows s) :=
    supplies_mix _ ((hJP.and hJR).mono fun _ _ h ↦ .of_rows h.1 h.2)
      (supplies_mix _ hR ((hAp.and hAr).mono fun _ _ h ↦ .of_rows h.1 h.2))
  have hAll : AllPic S := (hkeep.mono fun _ _ h ↦ h.pic).stage
  have hj : Iterand.HasSmallNames J :=
    .mix _ (fun _ _ ↦ OneSidedCoding.taskData_small D) (cohenBounded M).spec_small
  have hSm : (full S).P ⊆ PartitionForcing.Small M.carrier :=
    Iterand.small_conditions_of_stage _ (hAll.aleph2CC hM.ch) (.mix _ hj (.mix _ hr ha)) _ _
  obtain ⟨G, hG, -⟩ := exists_generic M (full S) (ForcingPoset.one_mem_P _)
  have htree : sh ↔ ¬ ExistsBinarySouslinTreeIn (finalModel hG).carrier := by
    cases sh
    · have hs : Supplies S PreservesSouslin :=
        supplies_mix _ (supplies_mix _ (OneSidedCoding.supplies_task_preservesSouslin D hb)
          (supplies_cohen_preservesSouslin M _ _)) (supplies_mix _ hrS (hAS rfl))
      exact iff_of_false Bool.false_ne_true
        (not_not_intro (existsSouslinTree_of_stages hM hAll hs.stage hG))
    · exact iff_of_true rfl (not_existsBinarySouslinTreeIn_of_smallTree hAll hM.ch
        (fun _ h ↦ hB.cofinally_mixed hb (tasks_mem hb) (hAT rfl)
          hB.isClearBook.notMem_tasks (.inr h)) hG)
  obtain ⟨hQ, hbnd, hsplit⟩ := qSet_of_unbounded hM.ch hb hB.func E
    (OneSidedCoding.addsCodes_taskData D .unbounded) (hB.codesOccur_interleave hb D) hkeep hSm hG
  have hrows (hn : n = false) : Supplies S fun N Q ↦ RowPreserving N.carrier Q := by
    subst n
    exact supplies_mix _ hJR (supplies_mix _ hR' hAr)
  have hesc : Supplies S fun N Q ↦ KeepsEscape N.carrier Q :=
    supplies_mix _ (hJR.mono fun _ _ h ↦ h.keepsEscape)
      (supplies_mix _ hRE (hAr.mono fun _ _ h ↦ h.keepsEscape))
  refine ⟨S, hAll, hSm, fun β hf ↦ ?_, hesc,
    fun _ hA hC hR hJ ↦ supplies_mix _ (supplies_mix _ (hJ D b hb) hC) (supplies_mix _ hR hA),
    G, hG,
    holds_qSet_largeCover_of_stages hAll hM.ch hG hQ htree hbnd hsplit h
      (hB.cofinally_uncoded hb (supplies_cohen_addsCohen M _ _))
      (hB.cofinally_mixed hb (tasks_mem hb) (fun β _ ↦ SameStage.refl A β)
        hB.isClearBook.notMem_tasks (.inl hR')) hrows⟩
  exact (SameStage.mix_right _ fun hx ↦ hf (hB.isFree_of_mem_tasks hx)).trans
    (.mix_right _ fun hx ↦ hf (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hx).1).2)

open FarRelationRows hiding withTree

/-- Put `A` at the limits outside `U`. In the case with no Souslin tree, reserve
the remaining limits for the guesses of free sequences and omitted points. -/
theorem exists_qSet_largeCover_points_extension (hM : IsGround M.carrier false)
    {U : ZFSet.{u}} (hU : U ∈ M.carrier) (B : FarRelationRows.Book M)
    (hB : ∀ α ∈ aleph2In M.carrier, α ∉ U → ZFSet.pair α ∅ ∈ B.g)
    (hAp : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hAr : Supplies A fun N Q ↦ RowPreserving N.carrier Q)
    (ha : Iterand.HasSmallNames A) (hAS : Supplies A PreservesSouslin)
    (s n sh : Bool) (h : n = false → s = true) :
    ∃ S : CSIterSpec M (aleph2In M.carrier), AllPic S ∧
      (full S).P ⊆ PartitionForcing.Small M.carrier ∧
      (∀ α ∈ aleph2In M.carrier, IsLimitOrdinal α → α ∉ U → SameStage S A α) ∧
      (Supplies S fun N Q ↦ KeepsEscape N.carrier Q) ∧
      ∃ G, ∃ hG : IsGeneric (full S) G,
        (withQSet s false true true n false false sh).Holds (finalModel hG).carrier ∧
          ContinuumEqAleph2In (finalModel hG).carrier ∧
          (sh = true → SplittingFarHasFreeSequenceIn (finalModel hG).carrier ∧
            SeqCompactPointsFullIn (finalModel hG).carrier) := by
  let T := if sh then reserved B (smallTreeSpec M) else A
  have hW := sdiff_mem (limits_mem (M := M)) hU
  let X := mix A T hW
  have ht : Supplies T (fun N Q ↦ IsPicIn N.carrier Q) ∧
      (Supplies T fun N Q ↦ RowPreserving N.carrier Q) ∧ Iterand.HasSmallNames T := by
    cases sh
    · exact ⟨hAp, hAr, ha⟩
    · have hf := isFiller_reserved (B := B) isFiller_smallTree
      exact ⟨hf.pic, hf.total.mono fun _ _ h ↦ h.rowPreserving, hf.small⟩
  have hs (he : sh = false) : Supplies X PreservesSouslin := by
    subst sh
    exact supplies_mix _ hAS hAS
  have hf (he : sh = true) (β) (hβ : IsFree M β) : SameStage X (smallTreeSpec M) β := by
    subst sh
    exact (SameStage.mix_right hW fun h ↦ hβ.1.1 (ZFSet.mem_sdiff.mp h).1).trans
      (sameStage_reserved hβ)
  obtain ⟨S, hAll, hSm, hstage, hesc, -, G, hG, hp, hc⟩ :=
    exists_qSet_largeCover_reserved hM s n sh h (supplies_mix _ hAp ht.1)
      (supplies_mix _ hAr ht.2.1) (.mix _ ha ht.2.2) hs hf
  refine ⟨S, hAll, hSm, ?_, hesc, G, hG, hp, hc, ?_⟩
  · intro α hα hl hu
    have hx : α ∈ limits M :=
      ZFSet.mem_sep.mpr ⟨hα, fun y hy ↦ ⟨_, hl.2.2 y hy, ZFSet.mem_insert _ _⟩⟩
    exact (hstage _ fun hf ↦ hf.1.1 hx).trans (.mix_left _ (ZFSet.mem_sdiff.mpr ⟨hx, hu⟩))
  · rintro rfl
    refine (usesPoints_of_reserved_on isFiller_smallTree hB ?_).last hAll (hM.gch rfl) hSm hG
    exact fun β hβ hu ↦ (hstage _ hβ).trans (.mix_right _ fun hx ↦
      (ZFSet.mem_sdiff.mp hx).2 (hu (ZFSet.mem_sdiff.mp hx).1))

end TopologyByExample.Forcing.FarQSetRows
