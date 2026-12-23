/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.NoSouslin
public import TopologyByExample.Forcing.TrivialInPowerRows.Escape
public import TopologyByExample.Forcing.OneSidedCoding.LastModel
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.BranchingTower.Souslin
import all TopologyByExample.Forcing.BoundedQSet.Mixed

/-!
# One-sided tasks together with other iterands

The iteration `withOneSided D hb T` of length `ω₂` uses the forcing for one-sided codes and for
families of closed sets at the stages where the bookkeeping gives a task, and the iterands of `T` at
the others. In contrast to the two-sided codes of `BoundedQSet`, the forcings for the tasks are row
preserving, so they keep escaping pairs and nonmeagre sets of reals.

* `codePoset_keepsEscape`, `supplies_task_keepsEscape`: escaping pairs are kept.
* `supplies_task_preservesSouslin`: Souslin trees are preserved.
* `withOneSided_rowPreserving`: all iterands are row preserving if those of `T` are.
* `allPic_withOneSided`, `small_withOneSided`, `bounding_withOneSided`: the hypotheses of the
  theorems on iterations.
* `tasksOccur_withOneSided`: all tasks occur, so the theorems on the last model apply.
* `no_souslinTree_withOneSided`: no Souslin trees if `T` also uses the decoded trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.OneSidedCoding

open TransitiveModel PartitionForcing PartitionForcing.Different ProperIteration
open BoundedQSet (Ground Described tag IsBackdrop tasks tasks_mem mem_tasks tagged mem_tagged
  withTrees digits)
open RowHitting (RowPreserving)
open TrivialInPowerRows (KeepsEscape)

/-- Forcing with one-sided codes keeps escaping pairs. -/
theorem codePoset_keepsEscape {V : Set ZFSet.{u}} [TransitiveModel V] {B A e Y : ZFSet.{u}}
    {hB : B ∈ V} {hA : A ∈ V} {he : e ∈ V} {hY : Y ∈ V} :
    KeepsEscape V (codePoset V aleph1In_mem hB hA he hY) :=
  codePoset_rowPreserving.keepsEscape

variable {M : CTM.{u}} (D : Ground M.carrier) {b : ZFSet.{u}} (hb : b ∈ M.carrier)
  {T : CSIterSpec M (aleph2In M.carrier)}

/-- The iterands for the tasks keep escaping pairs. -/
theorem supplies_task_keepsEscape :
    Supplies (taskSpec D hb) fun N Q ↦ KeepsEscape N.carrier Q :=
  (supplies_task_rowPreserving D hb).mono fun _ _ h ↦ h.keepsEscape

/-- The forcing for a task preserves Souslin trees. -/
theorem taskPoset_souslin (N : CTM.{u}) {I B A e c g W : ZFSet.{u}} {hI : I ∈ N.carrier}
    (hi : BoundedQSet.IsIndex N.carrier I) {hB : B ∈ N.carrier} {hA : A ∈ N.carrier}
    {he : e ∈ N.carrier} {hc : c ∈ N.carrier} {hg : g ∈ N.carrier} {Q : ForcingPoset N.carrier}
    (hQ : Q = taskPoset N.carrier hI hB hA he hc hg) (hW : W ∈ N.carrier)
    (hWS : IsBinarySouslinTreeIn N.carrier W) {H : Set ZFSet.{u}} (hH : IsGeneric Q H) :
    IsBinarySouslinTreeIn (N.extend Q hH).carrier W := by
  by_cases h : ∅ ∈ c
  · rw [taskPoset_code h] at hQ
    subst hQ
    by_cases ht : BoundedQSet.IsCode e ∧ BoundedQSet.IsTower N.carrier I B A
    · obtain rfl := ht.2.eq_aleph1 hI hB hi
      exact codePoset_souslin N hW hWS hH
    · exact (codePoset_single ht).souslin N hW hWS hH
  · rw [taskPoset_thin h] at hQ
    subst hQ
    exact (thinPoset_finitelyDecisive _ _).souslin N hW hWS hH

/-- The iterands for the tasks preserve Souslin trees. -/
theorem supplies_task_preservesSouslin : Supplies (taskSpec D hb) PreservesSouslin :=
  supplies_task D hb fun N _ hi _ _ hc hg _ hH _ hW hWS ↦
    taskPoset_souslin N hi (hc := hc) (hg := hg) rfl hW hWS hH

/-- The iteration which uses the forcing for the task, with one-sided codes, at the stages with a
task, and the iterands of `T` at the others. -/
noncomputable def withOneSided (T : CSIterSpec M (aleph2In M.carrier)) :
    CSIterSpec M (aleph2In M.carrier) :=
  ProperIteration.mix (taskSpec D hb) T (tasks_mem hb)

/-- A property of both kinds of iterands holds at all stages. -/
theorem withOneSided_stage {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : Supplies (taskSpec D hb) Φ) (h' : Supplies T Φ)
    {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (withOneSided D hb T) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (withOneSided D hb T) hγ).eval hK) := by
  by_cases hs : γ ∈ tasks M b
  exacts [mix_of_mem _ h hγ hs hK, mix_of_notMem _ h' hγ hs hK]

/-- The mixed iteration uses the forcing for the given task. -/
theorem withOneSided_eval (hf : IsFunction b) {β c : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier)
    (hc : ZFSet.pair β c ∈ b) (h0 : c ≠ ∅) (h1 : tag ∉ c) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (withOneSided D hb T) (ZFSet.mem_insert_of_mem _ hβ)) K) :
    (csIterStageQ M (withOneSided D hb T) hβ).eval hK =
      (taskData D).stagePoset _ hK hb (trans aleph2In_mem hβ) := by
  have hs : β ∈ tasks M b := (mem_tasks hf hβ hc).mpr ⟨h0, h1⟩
  refine (taskData D).eval_eq hb (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
  · exact (csIterStageQ_QP _ hβ).trans (by simp only [withOneSided, mix, ite_eq_left hs]; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans (by simp only [withOneSided, mix, ite_eq_left hs]; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans (by simp only [withOneSided, mix, ite_eq_left hs]; rfl)

/-- Equal posets have the same generic extensions. -/
private theorem exists_generic_of_eq {N : CTM.{u}} {Q Q' : ForcingPoset N.carrier} (h : Q = Q')
    {H : Set ZFSet.{u}} (hH : IsGeneric Q H) :
    ∃ H', ∃ hH' : IsGeneric Q' H', (N.extend Q' hH').carrier ⊆ (N.extend Q hH).carrier := by
  subst h
  exact ⟨H, hH, fun _ h ↦ h⟩

/-- All tasks occur in the mixed iteration. -/
theorem tasksOccur_withOneSided
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b) :
    TasksOccur D hb (withOneSided D hb T) := by
  intro x hx h0 h1 α hα
  obtain ⟨β, hβ, hαβ, hbβ⟩ := hbs x hx α hα
  refine ⟨β, hβ, hαβ, hbβ, fun K hK H hH ↦ ?_⟩
  exact exists_generic_of_eq (withOneSided_eval D hb (isFunction_of_isFunc hbf) hβ hbβ h0 h1 hK) hH

/-- All iterands of the mixed iteration satisfy the isomorphism condition. -/
theorem allPic_withOneSided (hT : IsBackdrop T) : AllPic (withOneSided D hb T) :=
  allPic_mix _ (supplies_task_isPicIn D hb) hT.pic

/-- The iterands of the mixed iteration give bounding extensions. -/
theorem bounding_withOneSided (hT : IsBackdrop T) {γ : ZFSet.{u}}
    (hγ : γ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (withOneSided D hb T) hγ) K) :
    Different.Bounding M.carrier (M.extend _ hK).carrier :=
  bounding_iteration (allPic_withOneSided D hb hT).proper (fun _ hγ _ hK _ hH ↦
    withOneSided_stage D hb (supplies_task_givesBounding D hb) hT.bounding hγ hK _ hH) _ hγ _ hK

/-- The iterands of the mixed iteration are row preserving. -/
theorem withOneSided_rowPreserving (hT : Supplies T fun N Q ↦ RowPreserving N.carrier Q)
    {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (withOneSided D hb T) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    RowPreserving (M.extend _ hK).carrier ((csIterStageQ M (withOneSided D hb T) hγ).eval hK) :=
  withOneSided_stage (Φ := fun N Q ↦ RowPreserving N.carrier Q) D hb
    (supplies_task_rowPreserving D hb) hT hγ hK

/-- The names of the conditions for the tasks are small. -/
theorem taskData_small {P : ForcingPoset M.carrier} (hcc : HasAleph2CC M.carrier P)
    (hs : P.P ⊆ PartitionForcing.Small M.carrier) :
    (taskData D).names P.P P.le ⊆ PartitionForcing.Small M.carrier := by
  have h1 := aleph1In_mem (M := M.carrier)
  have hB := rndBinSeqs_mem (M := M.carrier)
  have hBf : (finSeqs ZFSet.omega.{u}) ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  exact (taskData D).names_small hcc hs (fun t ht ↦ small_trans
    (finSeqs_mem_heredCardLtIn aleph2In_mem aleph2_regular omega_mem_aleph2 omega_small)
      (rndBinSeqs_subset_finSeqs ht))
    (hasInjectionIn_trans hB hBf h1 (hasInjectionIn_of_subset hB rndBinSeqs_subset_finSeqs)
      (hasInjectionIn_trans hBf omega_mem h1 isCountableIn_finSeqs_omega
        (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1))))

/-- The conditions of the mixed iteration are small. -/
theorem small_withOneSided (hT : IsBackdrop T) (hCH : CHIn M.carrier) :
    (csIterPoset M (withOneSided D hb T) (ZFSet.mem_insert _ _)).P ⊆
      PartitionForcing.Small M.carrier := by
  refine small_conditions_of_stage _ ((allPic_withOneSided D hb hT).aleph2CC hCH)
    (fun γ P hcc hs ↦ ?_) _ _
  by_cases h : γ ∈ tasks M b
  · simp only [withOneSided, mix, ite_eq_left h]
    exact taskData_small D hcc hs
  · simp only [withOneSided, mix, ite_eq_right h]
    exact hT.small γ P hcc hs

variable {k : ZFSet.{u}} (hk : k ∈ M.carrier)

/-- The iteration with tasks and trees uses the trees at the tagged stages. -/
theorem usesTrees_withOneSided (hf : IsFunction b) :
    BoundedQSet.UsesTrees hb hk (withOneSided D hb (withTrees hb hk T)) := by
  intro β hβ c hc h0 K hK
  have hs : β ∉ tasks M b := fun h ↦ ((mem_tasks hf hβ hc).mp h).2 h0
  have ht : β ∈ tagged M b := (mem_tagged hf hβ hc).mpr h0
  refine (BoundedQSet.treeData M hk).eval_eq hb (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
  · exact (csIterStageQ_QP _ hβ).trans (by
      simp only [withOneSided, withTrees, mix, ite_eq_right hs, ite_eq_left ht]; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans (by
      simp only [withOneSided, withTrees, mix, ite_eq_right hs, ite_eq_left ht]; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans (by
      simp only [withOneSided, withTrees, mix, ite_eq_right hs, ite_eq_left ht]; rfl)

/-- There are no Souslin trees in the last model of the iteration with tasks and trees. -/
theorem no_souslinTree_withOneSided (hT : IsBackdrop T)
    (hkf : IsInjection (digits M.carrier) (aleph1In M.carrier) k) (hCH : CHIn M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (withOneSided D hb (withTrees hb hk T))
      (ZFSet.mem_insert _ _)) G) : ¬ExistsBinarySouslinTreeIn (M.extend _ hG).carrier :=
  BoundedQSet.not_existsBinarySouslinTreeIn_of_trees hb hk hkf
    (allPic_withOneSided D hb (hT.withTrees hb hk)) hCH
    (small_withOneSided D hb (hT.withTrees hb hk) hCH)
    (usesTrees_withOneSided D hb hk (isFunction_of_isFunc hbf)) hbf hbs hG

end TopologyByExample.Forcing.OneSidedCoding
