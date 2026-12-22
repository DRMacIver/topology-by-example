/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Tasks
public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.Examples.CohenAndRandomTheory
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Hereditary
import TopologyByExample.Forcing.PartitionForcing.Rows
import TopologyByExample.Forcing.ProperIteration.Continuum
import TopologyByExample.Forcing.ProperIteration.Iterands
import all TopologyByExample.Forcing.ProperModels.Bounded

/-!
# The iteration with tasks and another iterand

We mix the iteration for the tasks with an arbitrary iteration of proper bounding posets with small
conditions, which is used at the stages without a task. The properties of the last model which do
not depend on the other iteration are collected in one theorem: there is an uncountable `Q`-set,
point-countable families of closed sets omit points, and `𝔡 = ℵ₁` and `2^ℵ₁ = 𝔠 = ℵ₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel PartitionForcing ProperIteration PartitionForcing.Different

variable {M : CTM.{u}} (D : Ground M.carrier) {b : ZFSet.{u}} (hb : b ∈ M.carrier)

/-! ### The iterands for the tasks -/

/-- Over every poset, the iterand is the forcing for the task given by the bookkeeping. -/
theorem eval_eq_stagePoset {β : ZFSet.{u}} (hβ : β ∈ M.carrier) (P : ForcingPoset M.carrier)
    (ho : P.one = ∅) (Q : ForcedPosetData M P) (h₁ : Q.qP = (spec M D hb).stageQP β P.P P.le)
    (h₂ : Q.qLe = (spec M D hb).stageQle β P.P P.le)
    (h₃ : Q.qOne = (spec M D hb).stageQone β P.P P.le) {K : Set ZFSet.{u}} (hK : IsGeneric P K) :
    Q.eval hK = stagePoset M D P hK hb hβ := by
  refine BoundedPoset.poset_ext ?_ ?_ ?_
  · exact (Q.eval_P hK).trans (h₁ ▸ val_stageQP M D P ho hK hb hβ)
  · exact (Q.eval_le hK).trans (h₂ ▸ val_stageQle M D P ho hK hb hβ)
  · exact ((Q.eval_one hK).trans (h₃ ▸ val_check (ho ▸ hK.one_mem) _)).trans mixPoset_one.symm

/-- The iterands for the tasks satisfy the isomorphism condition. -/
theorem supplies_task_isPicIn : Supplies (spec M D hb) fun N Q ↦ IsPicIn N.carrier Q := by
  intro β hβ P ho Q h₁ h₂ h₃ K hK
  rw [eval_eq_stagePoset D hb (trans aleph2In_mem hβ) P ho Q h₁ h₂ h₃ hK]
  exact isPicIn_of_finSeqs (mixPoset_isProper (isIndex_extend M hK))
    fun T hT _ hx ↦ rndBinSeqs_subset_finSeqs (mixPoset_subset hT hx)

/-- The iterands for the tasks have the slalom property. -/
theorem supplies_task_slalom : Supplies (spec M D hb) fun N Q ↦
    ∀ H (hH : IsGeneric Q H), Slalom N.carrier (N.extend Q hH).carrier := by
  intro β hβ P ho Q h₁ h₂ h₃ K hK H hH
  exact mixPoset_slalom (isIndex_extend M hK)
    (eval_eq_stagePoset D hb (trans aleph2In_mem hβ) P ho Q h₁ h₂ h₃ hK) hH

/-- The iterands for the tasks give bounding extensions. -/
theorem supplies_task_givesBounding : Supplies (spec M D hb) GivesBounding :=
  (supplies_task_slalom D hb).mono fun _ _ h H hH ↦ (h H hH).bounding

/-- The iterands for the tasks preserve Souslin trees. -/
theorem supplies_task_preservesSouslin : Supplies (spec M D hb) PreservesSouslin := by
  intro β hβ P ho Q h₁ h₂ h₃ K hK H hH T hT hTS
  exact mixPoset_souslin (M.extend P hK) (isIndex_extend M hK)
    (eval_eq_stagePoset D hb (trans aleph2In_mem hβ) P ho Q h₁ h₂ h₃ hK) hT hTS hH

/-! ### The mixed iteration -/

/-- The stages at which the bookkeeping gives a task. -/
noncomputable def tasks (M : CTM.{u}) (b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun β ↦ ∃ y ∈ ran b, ZFSet.pair β y ∈ b ∧ y ≠ ∅ ∧ y ≠ mark) (aleph2In M.carrier)

include hb in
/-- The set of stages with a task belongs to the model. -/
theorem tasks_mem : tasks M b ∈ M.carrier := by
  have hr := ran_mem hb
  have h0 := empty_mem M.carrier
  have hm : mark ∈ M.carrier := singleton_mem (singleton_mem h0)
  exact sep_mem_of_definable (by zfdef) aleph2In_mem

/-- A stage at which the bookkeeping gives a set has a task if this set describes one. -/
theorem mem_tasks (hf : IsFunction b) {β c : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier)
    (hc : ZFSet.pair β c ∈ b) : β ∈ tasks M b ↔ c ≠ ∅ ∧ c ≠ mark := by
  refine (ZFSet.mem_sep.trans (and_iff_right hβ)).trans ⟨?_, fun h ↦
    ⟨c, mem_ran.mpr ⟨β, hc⟩, hc, h⟩⟩
  rintro ⟨y, -, hy, h⟩
  exact hf.2 _ _ _ hy hc ▸ h

variable (T : CSIterSpec M (aleph2In M.carrier))

/-- The iteration which uses the forcing for the task at the stages with a task, and the iterands
of `T` at the others. -/
noncomputable def withTasks : CSIterSpec M (aleph2In M.carrier) :=
  mix (spec M D hb) T (tasks_mem hb)

/-- A property of both kinds of iterands holds at all stages. -/
theorem withTasks_stage {T : CSIterSpec M (aleph2In M.carrier)}
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : Supplies (spec M D hb) Φ) (h' : Supplies T Φ)
    {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (withTasks D hb T) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (withTasks D hb T) hγ).eval hK) := by
  by_cases hs : γ ∈ tasks M b
  exacts [mix_of_mem _ h hγ hs hK, mix_of_notMem _ h' hγ hs hK]

/-- The mixed iteration uses the forcing for the given task. -/
theorem usesTasks_withTasks (hf : IsFunction b) : UsesTasks D hb (withTasks D hb T) := by
  intro β hβ c hc h0 h1 K hK
  have hs : β ∈ tasks M b := (mem_tasks hf hβ hc).mpr ⟨h0, h1⟩
  refine eval_eq_stagePoset D hb (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
  · exact (csIterStageQ_QP _ hβ).trans (by simp only [withTasks, mix, ite_eq_left hs]; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans (by simp only [withTasks, mix, ite_eq_left hs]; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans (by simp only [withTasks, mix, ite_eq_left hs]; rfl)

/-- The iteration `T` can be used at the stages without a task: its iterands satisfy the
isomorphism condition and give bounding extensions, and the names of its conditions are small. -/
structure IsBackdrop : Prop where
  pic : Supplies T fun N Q ↦ IsPicIn N.carrier Q
  bounding : Supplies T GivesBounding
  small : ∀ γ, ∀ P : ForcingPoset M.carrier, HasAleph2CC M.carrier P →
    P.P ⊆ PartitionForcing.Small M.carrier →
      T.stageB γ P.P P.le ⊆ PartitionForcing.Small M.carrier

variable {T}

/-- All iterands of the mixed iteration satisfy the isomorphism condition. -/
theorem IsBackdrop.allPic (hT : IsBackdrop T) : AllPic (withTasks D hb T) :=
  allPic_mix _ (supplies_task_isPicIn D hb) hT.pic

/-- The conditions of the mixed iteration are small. -/
theorem IsBackdrop.small_withTasks (hT : IsBackdrop T) (hCH : CHIn M.carrier) :
    (csIterPoset M (withTasks D hb T) (ZFSet.mem_insert _ _)).P ⊆
      PartitionForcing.Small M.carrier := by
  refine small_conditions_of_stage _ ((hT.allPic D hb).aleph2CC hCH) (fun γ P hcc hs ↦ ?_) _ _
  by_cases h : γ ∈ tasks M b
  · simp only [withTasks, mix, ite_eq_left h]
    exact fun _ ↦ small_niceName hcc hs
  · simp only [withTasks, mix, ite_eq_right h]
    exact hT.small γ P hcc hs

/-- **The last model of the mixed iteration.** Over a model of GCH there are an uncountable `Q`-set
and `𝔡 = ℵ₁`, `2^ℵ₁ = 𝔠 = ℵ₂`, and point-countable families of closed sets omit points. -/
theorem IsBackdrop.last_model (hT : IsBackdrop T) (hD : Setting M.carrier D.B D.A D.e ∅)
    (hGCH : GCHIn M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (withTasks D hb T) (ZFSet.mem_insert _ _)) G) :
    ExistsQSetIn (M.extend _ hG).carrier ∧ Avoiding (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend _ hG).carrier ∧
      DominatingNumberEqAleph1In (M.extend _ hG).carrier := by
  have hCH := gchIn_implies_chIn hGCH
  have hAll := hT.allPic D hb
  have hprop := hAll.proper
  have hcc := hAll.aleph2CC hCH
  have hPs := hT.small_withTasks D hb hCH
  have hsub := subset_genericExtension _ hG.one_mem
  have h1 := proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG
  have hst := usesTasks_withTasks D hb T (isFunction_of_isFunc hbf)
  have hbd := bounding_iteration hprop fun γ hγ K hK H hH ↦
    withTasks_stage D hb (supplies_task_givesBounding D hb) hT.bounding hγ hK H hH
  have ha := avoiding_of_tasks D hb hprop hcc hPs hst hbf hbs hG
  have h2 := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem)
    aleph1In_mem ha.not_ch
  exact ⟨existsQSetIn_of_tasks D hb hD (fun β hβ K hK _ hf ↦ (hbd β hβ K hK).dominated hf)
      hprop hcc hPs hst hbf hbs hG, ha, ⟨h2, hAll.continuum_le hCH hG⟩,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      (powerset_aleph1_le hGCH hprop hcc hPs hG) h2,
    (hbd _ _ G hG).dominatingNumberEqAleph1In hsub hCH h1⟩

end TopologyByExample.Forcing.BoundedQSet
