/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.IdealChains.Chain
public import TopologyByExample.Forcing.IdealChains.Common
public import TopologyByExample.Forcing.NoNewReals.Main
public import TopologyByExample.Forcing.PowerCollapse.Eventual
public import TopologyByExample.Forcing.RandomTrees.IdealIteration
public import TopologyByExample.Forcing.RandomTrees.Supplies
import TopologyByExample.Forcing.RandomTrees.LaverNoTree

/-!
# Iterating the ideal order over CH

A countable support iteration of the order for all good ideals adds no countable
sets of old objects. Iterating to the second uncountable cardinal over CH gives
the principle for directed ideals together with CH.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomTrees.IdealChains

open TransitiveModel PPointLimit TreePoset


open NoNewReals CSIter ProperIteration

variable {M : CTM.{u}} {κ c o : ZFSet.{u}} {S : CSIterSpec M κ}

/-- At any ideal stage the extensions of filters can be chosen uniformly. -/
theorem uniform (ht : TopName S o) (hp : CSIterAllProper M S)
    (he : ∀ (hc : c ∈ κ) G (hG : IsGeneric (before S hc) G),
      (csIterStageQ M S hc).eval hG = idealPoset (M.extend _ hG).carrier) :
    UniformStage S o c CondLe where
  top := ht
  proper := hp
  test := pureDelta0_condLe
  trans := fun h h' ↦ h.trans h'
  le := by
    intro hc G hG p q
    simp only [he hc G hG]
    exact idealPoset_le_iff
  common := by
    intro hc
    simp only [he hc]
    exact commonNames _ fun _ hG ↦ aleph1_stage hp (ZFSet.mem_insert_of_mem _ hc) hG

/-- The homogeneous iteration does not add countable sets of ground objects. -/
theorem noNew_idealSpec (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ) :
    NoNew (full (idealSpec M hκ ho)) := by
  let S := idealSpec M hκ ho
  have hp : CSIterAllProper M S := fun c hc G hG ↦
    (supplies_ideal_isPicIn hκ ho c hc _ rfl _ (csIterStageQ_QP _ hc) (csIterStageQ_Qle _ hc)
      (csIterStageQ_Qone _ hc) G hG).proper
  have ht : TopName S (ZFSet.prod κ {stageOne}) :=
    .constant stageOne_mem (fun c hc ↦ csIterStageQ_Qone _ hc)
  have he (c) (hc : c ∈ κ) (G) (hG : IsGeneric (before S hc) G) :
      (csIterStageQ M S hc).eval hG = idealPoset (M.extend _ hG).carrier :=
    supplies_ideal hκ ho c hc _ rfl _ (csIterStageQ_QP _ hc) (csIterStageQ_Qle _ hc)
      (csIterStageQ_Qone _ hc) G hG (aleph1_stage hp _ hG)
  have h : ChainIter S (ZFSet.prod κ {stageOne}) := by
    refine ⟨ht, hp, fun c hc G hG ↦ ?_⟩
    rw [he c hc G hG]
    exact ChainMasters.withParams chainProper.masters
  exact (h.fusion_of_uniform fun c hc _ _ ↦
    (uniform ht hp (he c)).extendsFilters hc).noNew (ZFSet.mem_insert _ _)

/-- The model of CH and the principle for directed ideals still has
GCH above a threshold. -/
theorem exists_model_eventual :
    ∃ W : CTM.{u}, EventualGCHIn W.carrier ∧ CHIn W.carrier ∧ IdealPrincipleIn W.carrier := by
  obtain ⟨M, -, hGCH, -⟩ := exists_ctm_constructible.{u}
  have hκ : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have ho : (aleph2In M.carrier).IsOrdinal := isOrdinal_aleph2In
  let S := idealSpec M hκ ho
  have hAll : AllPic S := Supplies.stage (supplies_ideal_isPicIn hκ ho)
  obtain ⟨G, hG, -⟩ := exists_generic M (full S) (full S).one_mem_P
  have hCH := gchIn_implies_chIn hGCH
  refine ⟨_, hGCH.eventual.extend hG,
    (noNew_idealSpec hκ ho).chIn hG (aleph1_stage hAll.proper _ hG) hCH,
    idealPrincipleIn_of_limits hAll hCH hG fun α hα _ K hK h1 ↦ ?_⟩
  have he := supplies_ideal hκ ho α hα _ rfl _ (csIterStageQ_QP _ hα) (csIterStageQ_Qle _ hα)
    (csIterStageQ_Qone _ hα) K hK h1
  rw [show (csIterStageQ M S hα).eval hK = _ from he]
  exact addsIdealSets_idealPoset _

/-- A countable transitive model of CH and the principle for directed ideals. -/
theorem exists_model : ∃ W : CTM.{u}, CHIn W.carrier ∧ IdealPrincipleIn W.carrier :=
  exists_model_eventual.imp fun _ h ↦ h.2

end TopologyByExample.Forcing.RandomTrees.IdealChains
