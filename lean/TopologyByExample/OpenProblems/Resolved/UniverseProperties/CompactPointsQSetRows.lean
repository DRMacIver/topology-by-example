/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.UnseparatedSteps.Internal
public import TopologyByExample.Forcing.CompactPoints.Internal
import TopologyByExample.Forcing.BoundedQSet.Avoid
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.Constructible.DiamondStat
import TopologyByExample.Forcing.FSRandom.Bounding
import TopologyByExample.Forcing.JointProfiles.QSets
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.Sacks.Tree
import TopologyByExample.Forcing.SouslinFree.Countable.Meagre
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.UnseparatedSteps.Iterate
import TopologyByExample.OpenProblems.Resolved.AutomorphismModels.Splitting.OneSidedMix
import TopologyByExample.Forcing.CompactPoints.Books
import TopologyByExample.Forcing.CompactPoints.ModelPoints
import TopologyByExample.Forcing.OneSidedCoding.FreeTasks
import TopologyByExample.Forcing.OneSidedCoding.WideRows
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding

/-!
# Sequentially compact families with an uncountable `Q`-set and small `𝔡`

There are models with an uncountable `Q`-set and without Souslin trees, with `𝔡 = ℵ₁`,
`𝔠 = 2^ℵ₁ = ℵ₂` and no partition of Cantor space into `ℵ₁` nonempty closed sets, in which every
splitting relation of being far has a free sequence of length `ω₁`, a sequentially compact family of
points contains the points of all ultrafilters unless the relation of being far has a free sequence
of length `ω₁`, and every increasing `ω₁`-tower has two classes of steps which no set separates.

* `exists_qSet_points`: here `non(ℳ) = ℵ₁`.
* `exists_qSet_points_uniformity`: here `non(ℳ) > ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration StageReflect
open FarRelationRows FarQSetRows OneSidedCoding
open PartitionForcing.Different
open RowHitting (RowPreserving RowPreservingFor)

variable {M : CTM.{u}}

/-- The ground model, the guesses and the bookkeeping. -/
private theorem exists_ground : ∃ (M : CTM.{u}) (b : ZFSet.{u}), GCHIn M.carrier ∧
    Nonempty (FarRelationRows.Book M) ∧ b ∈ M.carrier ∧ IsPointBook M b := by
  obtain ⟨M, hL, hD, -⟩ := exists_ctm_diamondStat.{u}
  have hGCH := gchIn_of_satisfies_axL hL
  obtain ⟨b, hb, hB⟩ := exists_isPointBook hGCH
  exact ⟨M, b, hGCH, FarRelationRows.exists_book M hD, hb, hB⟩

/-- The iterands for sequentially compact families do not change the stages with a task. -/
private theorem usesTaskSpec_withPoints (F : FarRelationRows.Book M)
    {D : BoundedQSet.Ground M.carrier} {b : ZFSet.{u}} {hb : b ∈ M.carrier}
    {A : CSIterSpec M (aleph2In M.carrier)} (hB : IsPointBook M b) (hU : UsesTaskSpec D hb A) :
    UsesTaskSpec D hb (withPoints F A) := fun β hβ ↦
  let ⟨_, h₁, h₂, h₃⟩ := withPoints_of_isFree F A (hB.isFree_of_mem_tasks hβ)
  let ⟨h₁', h₂', h₃'⟩ := hU β hβ
  ⟨h₁.trans h₁', h₂.trans h₂', h₃.trans h₃'⟩

/-- **Sequentially compact families with an uncountable `Q`-set and `𝔡 = non(ℳ) = ℵ₁`.** -/
theorem exists_qSet_points : ∃ N : CTM.{u},
    (UniverseProfile.withQSet true false false false false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
        SeqCompactPointsFullIn N.carrier ∧ UnseparatedStepsIn N.carrier := by
  obtain ⟨M, b, hGCH, ⟨F⟩, hb, hbk⟩ := exists_ground.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨B, A, e, C⟩ := BoundedQSet.exists_setting hCH
  let D : BoundedQSet.Ground M.carrier := ⟨B, A, e, C.memB, C.memA, C.meme⟩
  have hA := supplies_task_isPicIn D hb
  obtain ⟨G, hG, -⟩ := exists_generic M (full (points F (taskSpec D hb)))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hfree, hT, hQ, ha, hc, hd⟩ :=
    (usesTaskSpec_withPoints F hbk (usesTaskSpec_taskSpec D hb)).last_model F hGCH
      (supplies_withPoints_isPicIn hA) (supplies_withPoints_small (supplies_task_small D hb))
      (supplies_withPoints (fun _ _ _ h _ ↦ PartitionPromise.givesBounding_of_totallyProper h)
        (supplies_task_givesBounding D hb)) hbk.isClearBook.free C hG
  have hrow := atStages_points F (Φ := fun N Q ↦ RowPreserving N.carrier Q)
    (fun _ _ h ↦ h.rowPreserving)
    ((supplies_task_rowPreserving D hb).mono fun _ _ ↦ copiesHave_rowPreserving)
  have hn : MeagreUniformityEqAleph1In (finalModel hG).carrier :=
    csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2 hrow
      (ZFSet.mem_insert _ _) hG
  obtain ⟨p, hpM, hp⟩ := exists_isCoding M.carrier
  have hf := Bool.false_ne_true
  have hv : InvariantValues (finalModel hG).carrier true false false false false false false :=
    .of_dominating hd (iff_of_false hf (not_not_intro hn))
      (iff_of_false hf (BoundedQSet.not_closedPartitionIn_of_avoiding ha))
  exact ⟨_, hv.holds_withQSet hc hQ (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In
      (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd)) (iff_of_true rfl hT), hc,
    hfree, seqCompactPointsFullIn_points hA hGCH hG,
    unseparatedStepsIn_finalModel (allPic_points hA) hCH hpM hp (fun γ hγ K hK ↦ hrow γ hγ K hK _)
      hG⟩

/-- The number codes of pairs form a relation whose rows have two elements. -/
private theorem rowsOfTwo_pairRows {p : ZFSet.{u}} (hp : FarQSetRows.IsCoding p) :
    RowsOfTwo (pairRows p) := by
  intro m hm
  have h0 : (∅ : ZFSet.{u}) ∈ zfNat 2 := zfNat_mem_iff (m := 0).mpr (by omega)
  have h1 : zfNat.{u} 1 ∈ zfNat 2 := zfNat_mem_iff.mpr (by omega)
  obtain ⟨i, hi, hpi⟩ := hp.exists_code hm h0
  obtain ⟨j, hj, hpj⟩ := hp.exists_code hm h1
  refine ⟨i, hi, j, hj, Filling.pair_mem_pairSep.mpr ⟨hm, hi, _, h0, hpi⟩,
    Filling.pair_mem_pairSep.mpr ⟨hm, hj, _, h1, hpj⟩, fun l hl h ↦ ?_⟩
  obtain ⟨-, -, c, hc, hpl⟩ := Filling.pair_mem_pairSep.mp h
  have hf := isFunction_of_isFunc hp.1
  rcases mem_zfNat_two_iff.mp hc with rfl | rfl
  exacts [.inl (hf.2 _ _ _ hpl hpi), .inr (hf.2 _ _ _ hpl hpj)]

/-- **Sequentially compact families with an uncountable `Q`-set and `𝔡 = ℵ₁ < non(ℳ)`.** -/
theorem exists_qSet_points_uniformity : ∃ N : CTM.{u},
    (UniverseProfile.withQSet true false false false true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
        SeqCompactPointsFullIn N.carrier ∧ UnseparatedStepsIn N.carrier := by
  obtain ⟨M, b, hGCH, ⟨F⟩, hb, hbk⟩ := exists_ground.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨B, A, e, C⟩ := BoundedQSet.exists_setting hCH
  obtain ⟨p, hpM, hp⟩ := exists_isCoding M.carrier
  let D : BoundedQSet.Ground M.carrier := ⟨B, A, e, C.memB, C.memA, C.meme⟩
  let W := wideSpec M aleph2In_mem isOrdinal_aleph2In
  have hU : UsesTaskSpec D hb (withOneSided D hb W) := fun β hβ ↦ by
    simp only [withOneSided, mix, ite_eq_left hβ, and_self]
  have hA : Supplies (withOneSided D hb W) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_mix (BoundedQSet.tasks_mem hb) (supplies_task_isPicIn D hb)
      (supplies_wide_isPicIn M aleph2In_mem isOrdinal_aleph2In)
  have hs : Supplies (withOneSided D hb W) fun N Q ↦ Q.P ⊆ PartitionForcing.Small N.carrier :=
    supplies_mix (BoundedQSet.tasks_mem hb) (supplies_task_small D hb)
      (supplies_wide_small M aleph2In_mem isOrdinal_aleph2In)
  have hr : Supplies (withOneSided D hb W) fun N Q ↦ RowPreservingFor N.carrier Q (pairRows p) :=
    supplies_mix (Φ := fun N Q ↦ RowPreservingFor N.carrier Q (pairRows p))
      (BoundedQSet.tasks_mem hb)
      ((supplies_task_rowPreserving D hb).mono fun _ _ h ↦ h (pairRows p))
      (supplies_wide_rowPreservingFor M aleph2In_mem isOrdinal_aleph2In (rowsOfTwo_pairRows hp))
  have hbd : Supplies (withOneSided D hb W) GivesBounding :=
    supplies_mix (BoundedQSet.tasks_mem hb) (supplies_task_givesBounding D hb)
      (supplies_wide_givesBounding M aleph2In_mem isOrdinal_aleph2In)
  obtain ⟨G, hG, -⟩ := exists_generic M (full (points F (withOneSided D hb W)))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hfree, hT, hQ, ha, hc, hd⟩ := (usesTaskSpec_withPoints F hbk hU).last_model F hGCH
    (supplies_withPoints_isPicIn hA) (supplies_withPoints_small hs)
    (supplies_withPoints (fun _ _ _ h _ ↦ PartitionPromise.givesBounding_of_totallyProper h) hbd)
      hbk.isClearBook.free C hG
  have hrow := atStages_points F (Φ := fun N Q ↦ RowPreservingFor N.carrier Q (pairRows p))
    (fun _ _ h ↦ h.rowPreserving _) (hr.mono fun _ _ ↦ copiesHave_rowPreservingFor)
  have hAll := allPic_points (B := F) hA
  -- wide trees occur at late free stages without a task
  have hn : ¬ MeagreUniformityEqAleph1In (finalModel hG).carrier :=
    hAll.not_meagreUniformity hCH hG (cofinally_points_of_stages (E := W) hA hGCH hs (fun α hα ↦ by
      obtain ⟨β, hβ, hαβ, hβf, hβb⟩ := hbk.late ∅ PartitionForcing.small_empty α hα
      have ht : β ∉ BoundedQSet.tasks M b := fun h ↦
        ((BoundedQSet.mem_tasks (isFunction_of_isFunc hbk.func) hβ hβb).mp h).1 rfl
      exact ⟨β, hβ, hαβ, hβf, by simp only [withOneSided, mix, ite_eq_right ht, and_self]⟩)
      (supplies_wide_makesMeagre M aleph2In_mem isOrdinal_aleph2In) passesToCopies_makesMeagre)
  have hv : InvariantValues (finalModel hG).carrier true false false false true false false :=
    .of_dominating hd (iff_of_true rfl hn)
      (iff_of_false Bool.false_ne_true (BoundedQSet.not_closedPartitionIn_of_avoiding ha))
  exact ⟨_, hv.holds_withQSet hc hQ (boundingNumberEqAleph1In_implies_towerNumberEqAleph1In
      (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd)) (iff_of_true rfl hT), hc,
    hfree, seqCompactPointsFullIn_points hA hGCH hG,
    unseparatedStepsIn_finalModel hAll hCH hpM hp hrow hG⟩

end TopologyByExample.Forcing.CompactPoints
