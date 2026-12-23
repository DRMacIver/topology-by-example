/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Backdrop
public import TopologyByExample.Forcing.UnseparatedSteps.FreeBook
public import TopologyByExample.Forcing.OneSidedCoding.Copies
public import TopologyByExample.Forcing.OneSidedCoding.LastModel
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionTight.TotallyProper
import TopologyByExample.Forcing.ProperPreservation.TotallyProper
import TopologyByExample.Forcing.SequentialModels.SizeBound
import TopologyByExample.Forcing.UnseparatedSteps.QSetStages

/-!
# One-sided codes in the iteration with free sequences

Consider the iteration which adds free sequences for guessed relations and destroys guessed Souslin
trees, with the forcings for one-sided codes and for partitions at those of the other stages at
which a bookkeeping function gives a task. The remaining iterands are arbitrary, provided that they
satisfy the isomorphism condition, have small conditions and give bounding extensions. In the last
model every splitting relation of being far has a free sequence of length `ω₁`, there are no Souslin
trees, there is an uncountable `Q`-set, point-countable families of closed sets omit points,
`𝔡 = ℵ₁` and `𝔠 = ℵ₂` (`UsesTaskSpec.last_model`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.OneSidedCoding

open TransitiveModel ProperIteration StageReflect FarRelationRows
open PartitionForcing hiding stagePoset
open PartitionForcing.Different
open BoundedQSet (Ground tasks mem_tasks)
open FarQSetRows (IsFreeBook)
open RowHitting (TotallyProper)

/-- A totally proper poset gives bounding extensions. -/
theorem givesBounding_of_totallyProper {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (h : TotallyProper N.carrier Q) : GivesBounding N Q := by
  refine fun H hH ↦ bounding_of_hit hH fun X p D hD hp ↦ ?_
  obtain ⟨q, hq, hd⟩ := ProperPreservation.exists_decides h hD hp
  have hDm := hD.mem
  have hqV : q ∈ N.carrier := trans Q.P_mem hq.mem_left
  let S := ZFSet.pairSep (fun n x ↦ ZFSet.pair q (ZFSet.pair n x) ∈ D) ZFSet.omega X
  have hi {n x} : ZFSet.pair n x ∈ S ↔ ZFSet.pair q (ZFSet.pair n x) ∈ D :=
    Filling.pair_mem_pairSep.trans ⟨fun h ↦ h.2.2, fun h ↦
      ⟨(hD.sub _ _ _ h).2.1, (hD.sub _ _ _ h).2.2, h⟩⟩
  refine ⟨q, hq, S, ⟨pairSep_mem (by zfdef) omega_mem hD.set, fun z hz ↦ ?_, fun n ↦ ?_⟩,
    fun n hn s hs ↦ ?_⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · exact Set.Subsingleton.finite fun x hx y hy ↦ hD.uniq _ _ _ _ (hi.mp hx) (hi.mp hy)
  · obtain ⟨x, hx⟩ := hd n hn
    exact ⟨s, .refl hs.mem_left, x, hD.down _ _ _ _ hx hs, hi.mpr hx⟩

variable {M : CTM.{u}} (F : FarRelationRows.Book M) (D : Ground M.carrier) {b : ZFSet.{u}}
  (hb : b ∈ M.carrier) {A : CSIterSpec M (aleph2In M.carrier)}

/-- The iterand `A` is the forcing for the task at the stages at which the bookkeeping function
gives a task. -/
def UsesTaskSpec (A : CSIterSpec M (aleph2In M.carrier)) : Prop :=
  ∀ β ∈ tasks M b, A.stageQP β = (taskSpec D hb).stageQP β ∧
    A.stageQle β = (taskSpec D hb).stageQle β ∧ A.stageQone β = (taskSpec D hb).stageQone β

/-- The iterand for the tasks can be used at all stages. -/
theorem usesTaskSpec_taskSpec : UsesTaskSpec D hb (taskSpec D hb) := fun _ _ ↦ ⟨rfl, rfl, rfl⟩

variable {D hb}

namespace UsesTaskSpec

variable (hU : UsesTaskSpec D hb A) (hGCH : GCHIn M.carrier)
  (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
  (hs : Supplies A fun N Q ↦ Q.P ⊆ PartitionForcing.Small N.carrier)

include hU hGCH hA hs

/-- **The tasks occur** in the iteration with free sequences and without Souslin trees, if the
bookkeeping takes all small values at arbitrarily late free stages. -/
theorem tasksOccur (hbf : IsFreeBook M b) :
    TasksOccur D hb (withFree F (withTree F A)) := by
  intro x hx h0 h1 α hα
  obtain ⟨β, hβ, hαβ, hfree, hbx⟩ := hbf.2 x hx α hα
  refine ⟨β, hβ, hαβ, hbx, fun K hK H hH ↦ ?_⟩
  obtain ⟨h₁', h₂', h₃'⟩ := hU β ((mem_tasks (isFunction_of_isFunc hbf.1) hβ hbx).mpr ⟨h0, h1⟩)
  obtain ⟨Q, ⟨h₁, h₂, h₃⟩, π, C⟩ := FarQSetRows.exists_free_copy F hA hGCH hs hβ hfree hK
  have C := (taskData D).eval_eq hb (trans aleph2In_mem hβ) _ rfl Q (h₁.trans (congrFun₂ h₁' _ _))
    (h₂.trans (congrFun₂ h₂' _ _)) (h₃.trans (congrFun₂ h₃' _ _)) hK ▸ C
  obtain ⟨H', hH', he⟩ := C.exists_extend hH
  exact ⟨H', hH', he.le⟩

/-- **The last model.** If the remaining iterands give bounding extensions, then in the last model
every splitting relation of being far has a free sequence of length `ω₁`, there are no Souslin
trees, there is an uncountable `Q`-set, point-countable families of closed sets omit points,
`𝔠 = ℵ₂` and `𝔡 = ℵ₁`. -/
theorem last_model (hbd : Supplies A GivesBounding) (hbf : IsFreeBook M b)
    (hD : BoundedQSet.Setting M.carrier D.B D.A D.e ∅) {G : Set ZFSet.{u}}
    (hG : IsGeneric (full (withFree F (withTree F A))) G) :
    SplittingFarHasFreeSequenceIn (finalModel hG).carrier ∧
      ¬ ExistsBinarySouslinTreeIn (finalModel hG).carrier ∧ ExistsQSetIn (finalModel hG).carrier ∧
        Avoiding (finalModel hG).carrier ∧ ContinuumEqAleph2In (finalModel hG).carrier ∧
          DominatingNumberEqAleph1In (finalModel hG).carrier := by
  have hCH := gchIn_implies_chIn hGCH
  have hA' := supplies_withTree_isPicIn (B := F) hA
  have hAll := allPic_withFree F hA'
  have hcc := hAll.aleph2CC hCH
  have hPs := small_withFree F hA' hGCH
  have hst := hU.tasksOccur F hGCH hA hs hbf
  have hbd' := bounding_iteration hAll.proper fun γ hγ K hK H hH ↦
    atStages_withTree F (Φ := GivesBounding) (fun _ _ ↦ givesBounding_of_totallyProper)
      (hbd.mono fun _ _ ↦ copiesHave_givesBounding) γ hγ K hK H hH
  have hQ : ExistsQSetIn (finalModel hG).carrier := existsQSetIn_of_tasksOccur D hb hD
    (fun β hβ K hK _ hf ↦ (hbd' β hβ K hK).dominated hf) hAll.proper hcc hPs hbf.1 hst hG
  exact ⟨splittingFarHasFreeSequenceIn_withFree F hA' hGCH hG, noSouslinTree_withTree hA hGCH hG,
    hQ, avoiding_of_tasksOccur D hb hAll.proper hcc hPs hbf.1 hst hG,
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem
      (powerAleph1EqContinuumIn_implies_not_chIn hQ.powerAleph1EqContinuumIn),
        hAll.continuum_le hCH hG⟩,
    (hbd' _ _ G hG).dominatingNumberEqAleph1In (subset_genericExtension _ hG.one_mem) hCH
      (proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG)⟩

end UsesTaskSpec

end TopologyByExample.Forcing.OneSidedCoding
