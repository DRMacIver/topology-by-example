/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.QSets
public import TopologyByExample.Forcing.SilverModels.FreeStages
public import TopologyByExample.Forcing.FreePoints.LimitStages
import TopologyByExample.Forcing.CreatureModel.LocalTests
import TopologyByExample.Forcing.CreatureModel.Model
import TopologyByExample.Forcing.CreatureTower.Assembly
import TopologyByExample.Forcing.JointProfiles.SouslinFree
import TopologyByExample.Forcing.PartitionPromise.TotallyBounding
import TopologyByExample.Forcing.PartitionTight.TotallyProper
import TopologyByExample.Forcing.ProperPreservation.TotallyProper
import all TopologyByExample.Forcing.FreePoints.LimitStages

/-!
# Freeing iterands in iterations with bookkeeping

A freeing iterand is totally proper, satisfies the isomorphism condition, has small names for its
conditions, and adds uncountable free sets of points to all point families. Such an iterand adds no
reals. So it can be used together with the posets which make a set of reals a `Q`-set: it has every
preservation property which the known iterations ask of their second iterand.

The bookkeeping functions which we use have no task at the limit stages. If a freeing iterand is
used at the even stages without a task, then in the last model every point family has an uncountable
free set of points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration BoundedQSet PartitionForcing.Different
open CreatureModel ProperPreservation RowHitting
open PartitionForcing hiding stagePoset
open CreatureQSet hiding Avoiding

variable {M : CTM.{u}} {b : ZFSet.{u}} {J A B S : CSIterSpec M (aleph2In M.carrier)}

/-- The iterand is totally proper, satisfies the isomorphism condition, has small names for its
conditions, and adds an uncountable free set of points to every point family. We ask for the free
sets only over posets which have the `ℵ₂`-chain condition and small conditions and which preserve
`ω₁`. The stages of the iterations which we consider are such posets. -/
structure IsFreeing (J : CSIterSpec M (aleph2In M.carrier)) : Prop where
  pic : Supplies J fun N Q ↦ IsPicIn N.carrier Q
  total : Supplies J fun N Q ↦ TotallyProper N.carrier Q
  free : ∀ β ∈ aleph2In M.carrier, ∀ P : ForcingPoset M.carrier, P.one = ∅ →
    HasAleph2CC M.carrier P → P.P ⊆ PartitionForcing.Small M.carrier →
      ∀ Q : ForcedPosetData M P, Q.qP = J.stageQP β P.P P.le → Q.qLe = J.stageQle β P.P P.le →
        Q.qOne = J.stageQone β P.P P.le → ∀ K (hK : IsGeneric P K),
          aleph1In (M.extend P hK).carrier = aleph1In M.carrier →
            AddsFreeSets (M.extend P hK) (Q.eval hK)
  small : ∀ γ, ∀ P : ForcingPoset M.carrier, HasAleph2CC M.carrier P →
    P.P ⊆ PartitionForcing.Small M.carrier →
      J.stageB γ P.P P.le ⊆ PartitionForcing.Small M.carrier

namespace IsFreeing

/-- The iterand gives bounding extensions. -/
theorem givesBounding (hJ : IsFreeing J) : Supplies J GivesBounding :=
  hJ.total.mono fun _ _ ↦ PartitionPromise.givesBounding_of_totallyProper

/-- The iterand has the slalom property. -/
theorem suppliesSlalom (hJ : IsFreeing J) : SuppliesSlalom J :=
  hJ.total.mono fun _ _ h _ hH ↦ slalom_of_totallyProper h hH

/-- The iterand can be used at the stages without a task in iterations with `𝔡 = ℵ₁`. -/
theorem isBackdrop (hJ : IsFreeing J) : IsBackdrop J := ⟨hJ.pic, hJ.givesBounding, hJ.small⟩

/-- The iterand can be used together with splitting posets. -/
theorem isPartner (F : SplittingPoset M) (hJ : IsFreeing J) : F.IsPartner J where
  pic := hJ.pic
  localizes β hβ P ho Q h₁ h₂ h₃ K hK H hH :=
    localizesIn_of_slalom (V := (M.extend P hK).carrier) (subset_genericExtension P hK.one_mem)
      (hJ.suppliesSlalom β hβ P ho Q h₁ h₂ h₃ K hK H hH) _ _
  small := hJ.small
  rows _ hpM hp := fun β hβ P ho Q h₁ h₂ h₃ K hK ↦
    rowPreservingOn_intervals (hJ.total β hβ P ho Q h₁ h₂ h₃ K hK).isProperIn
      (hJ.givesBounding β hβ P ho Q h₁ h₂ h₃ K hK) (subset_genericExtension P hK.one_mem hpM) hp

/-- The iterand can be used together with splitting posets and iterands which add unsplit reals. -/
theorem isCompanion (F : SplittingPoset M) (hJ : IsFreeing J) : FiniteNorm.IsCompanion F J where
  toIsLocalizing := (hJ.isPartner F).toIsLocalizing
  almostBounding := hJ.givesBounding.mono fun _ _ ↦ .of_givesBounding

/-- The iterand preserves lines. -/
theorem preservesLines (hJ : IsFreeing J) (C Ω B X : ZFSet.{u}) :
    Supplies J fun N Q ↦ PartitionTight.PreservesLines N.carrier Q C Ω B X :=
  hJ.total.mono fun _ _ ↦ PartitionTight.preservesLines_of_totallyProper

/-- **Free sets at a stage.** A stage of an iteration with small conditions at which a freeing
iterand is used adds uncountable free sets of points to all point families. -/
theorem addsFreeSets (hJ : IsFreeing J) (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hS : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (h : SameStage S J β) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K) :
    AddsFreeSets (M.extend _ hK) ((csIterStageQ M S hβ).eval hK) := by
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  have hβ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ
  exact hJ.free β hβ _ rfl (csIter_stage_hasAleph2CC S (hAll.aleph2CC hCH) hβ')
    ((csIterP_mono S (csIter_mem_M S hβ') (csIter_mem_M S hκ) (csIter_subset_kappa S hβ')).trans
      hS) _ ((csIterStageQ_QP _ hβ).trans (congrFun₂ h.qp _ _))
    ((csIterStageQ_Qle _ hβ).trans (congrFun₂ h.qle _ _))
    ((csIterStageQ_Qone _ hβ).trans (congrFun₂ h.qone _ _)) K hK
    (ProperIteration.iter_aleph1 hAll.proper hβ' hK)

/-- **Point families after an iteration with bookkeeping.** If a freeing iterand is used at the even
stages without a task, then every point family of the last model has an uncountable free set of
points. -/
theorem pointFamiliesFreeIn (hJ : IsFreeing J) (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hS : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hB : SplitsFreeStages M b)
    (h : ∀ β ∈ aleph2In M.carrier, ZFSet.pair β ∅ ∈ b → SameStage S (alternate J B) β)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    PointFamiliesFreeIn (M.extend _ hG).carrier :=
  hAll.pointFamiliesFreeIn_of_atLimits hCH (fun β hβ hl _ hK ↦ by
    have he := mem_evens_of_isLimitOrdinal hβ hl
    exact hJ.addsFreeSets hAll hCH hS hβ ((h β hβ (hB.even β he hβ)).trans (.mix_left _ he)) hK) hG

end IsFreeing

/-- Two iterations with `𝔡 = ℵ₁` can alternate at the stages without a task. -/
theorem isBackdrop_alternate (hA : IsBackdrop A) (hB : IsBackdrop B) :
    IsBackdrop (alternate A B) where
  pic := CreatureTower.supplies_mix _ hA.pic hB.pic
  bounding := CreatureTower.supplies_mix _ hA.bounding hB.bounding
  small γ P hcc hs := by
    by_cases h : γ ∈ evens (aleph2In M.carrier)
    · simp only [alternate, mix, ite_eq_left h]
      exact hA.small γ P hcc hs
    · simp only [alternate, mix, ite_eq_right h]
      exact hB.small γ P hcc hs

/-- At a stage with the empty set as its value there is no task for an iteration with
`𝔡 = ℵ₁`. -/
theorem sameStage_withTasks {D : Ground M.carrier} (hb : b ∈ M.carrier) (hB : IsBookkeeping M b)
    {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (h : ZFSet.pair β ∅ ∈ b) :
    SameStage (withTasks D hb A) A β :=
  .mix_right _ fun hs ↦ ((mem_tasks (isFunction_of_isFunc hB.1) hβ h).mp hs).1 rfl

/-- At a stage with the empty set as its value there is no set to be coded. -/
theorem sameStage_withCodes {D : Ground M.carrier} (hb : b ∈ M.carrier) (hB : IsBookkeeping M b)
    {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (h : ZFSet.pair β ∅ ∈ b) :
    SameStage (PartitionQSet.withCodes D hb A) A β :=
  .mix_right _ fun hs ↦
    ZFSet.notMem_empty _ ((PartitionQSet.mem_codes (isFunction_of_isFunc hB.1) hβ h).mp hs).1

end TopologyByExample.Forcing
