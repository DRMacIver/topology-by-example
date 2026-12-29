/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Spec
public import TopologyByExample.Forcing.OneSidedCoding.Rows
import TopologyByExample.Forcing.BoundedQSet.Mixed
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionPromise.Rows
import TopologyByExample.Forcing.ProperIteration.Iterands

/-!
# Iterands for one-sided codes and for partitions

A set of the ground model describes either a set of indices to be coded on one side or a family of
closed sets to be destroyed as a partition; the empty set belongs to it in the first case. The order
of the corresponding forcing is given by one formula in all models, so the forcings are the iterands
of a countable support iteration. All these forcings are row preserving, satisfy the isomorphism
condition and have bounding extensions.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OneSidedCoding

open TransitiveModel PartitionForcing ProperIteration
open BoundedQSet (Ev Has Free IsCode IsTower target target_mem IsIndex isIndex_of_subset HasOn
  CodeOn TowerOn Ground consts consts_mem)
open RowHitting (RowPreserving)
open PartitionForcing.Different (GivesBounding)

open Classical in
/-- The forcing for the task described by `c`. -/
def taskPoset (W : Set ZFSet.{u}) [TransitiveModel W] {I B A e c g : ZFSet.{u}} (hI : I ∈ W)
    (hB : B ∈ W) (hA : A ∈ W) (he : e ∈ W) (hc : c ∈ W) (hg : g ∈ W) : ForcingPoset W :=
  if ∅ ∈ c then codePoset W hI hB hA he (target_mem hI hc hg)
  else thinPoset W hI (decode_mem hI hc hg)

section Poset

variable {W : Set ZFSet.{u}} [TransitiveModel W] {I B A e c g : ZFSet.{u}} {hI : I ∈ W}
  {hB : B ∈ W} {hA : A ∈ W} {he : e ∈ W} {hc : c ∈ W} {hg : g ∈ W}

/-- The forcing for a set to be coded. -/
theorem taskPoset_code (h : ∅ ∈ c) : taskPoset W hI hB hA he hc hg =
    codePoset W hI hB hA he (target_mem hI hc hg) := ite_eq_left h

/-- The forcing for a family of closed sets. -/
theorem taskPoset_thin (h : ∅ ∉ c) : taskPoset W hI hB hA he hc hg =
    thinPoset W hI (decode_mem hI hc hg) := ite_eq_right h

/-- The largest condition consists of all finite sequences. -/
theorem taskPoset_one : (taskPoset W hI hB hA he hc hg).one = rndBinSeqs.{u} := by
  by_cases h : ∅ ∈ c
  · rw [taskPoset_code h]; rfl
  · rw [taskPoset_thin h]; rfl

/-- The conditions are sets of finite sequences. -/
theorem taskPoset_subset {T : ZFSet.{u}} (hT : T ∈ (taskPoset W hI hB hA he hc hg).P) :
    T ⊆ rndBinSeqs.{u} := by
  by_cases h : ∅ ∈ c
  · rw [taskPoset_code h] at hT; exact codeP_subset hT
  · rw [taskPoset_thin h] at hT; exact (thinPoset_mem.mp hT).subset

/-- A task either uses the code of a tower of length `ω₁`, or has finite decisions.
This includes the fallback when the index ordinal became countable. -/
theorem taskPoset_cases (hi : IsIndex W I) {Φ : ForcingPoset W → Prop}
    (hcode : ∀ Y : ZFSet.{u}, ∀ hY : Y ∈ W, Setting W B A e Y →
      Φ (codePoset W aleph1In_mem hB hA he hY))
    (hfin : ∀ Q, FinitelyDecisive W Q → Φ Q) : Φ (taskPoset W hI hB hA he hc hg) := by
  by_cases h : ∅ ∈ c
  · rw [taskPoset_code h]
    by_cases ht : IsCode e ∧ IsTower W I B A .unbounded
    · obtain rfl := ht.2.eq_aleph1 hI hB hi
      exact hcode _ _ ⟨hB, hA, he, target_mem hI hc hg, ht.1, ht.2⟩
    · exact hfin _ (codePoset_single ht)
  · rw [taskPoset_thin h]
    exact hfin _ (thinPoset_finitelyDecisive _ _)

/-- The forcing is row preserving. -/
theorem taskPoset_rowPreserving (hi : IsIndex W I) :
    RowPreserving W (taskPoset W hI hB hA he hc hg) :=
  taskPoset_cases hi (fun _ _ _ ↦ codePoset_rowPreserving)
    fun _ ↦ PartitionPromise.rowPreserving_of_finitelyDecisive

end Poset

/-! ### The formula -/

/-- The property of coding the decoded set on one side, for the formula below. -/
def OneSidedOn (ρ : ℕ → ZFSet.{u}) (T : ZFSet.{u}) : Prop :=
  T ⊆ ρ 2 ∧
  (∀ s ∈ ρ 2, s ∉ T → ∃ k ∈ ρ 7, ∃ b ∈ ρ 8, ZFSet.pair k (ZFSet.pair b s) ∈ ρ 13) ∧
  (∀ k ∈ ρ 7, ¬(HasOn ρ T k (ρ 3) ∧ HasOn ρ T k (ρ 4))) ∧
  (∃ i ∈ ρ 6, ∃ m ∈ ρ 7, ∀ k ∈ ρ 7, m ⊆ k → ZFSet.pair i k ∈ ρ 11 → ∀ b ∈ ρ 8, ¬HasOn ρ T k b) ∧
  ∀ i ∈ ρ 6, ((∃ p ∈ ρ 10, ZFSet.pair p (ZFSet.pair i (ρ 3)) ∈ ρ 9) →
      ∃ m ∈ ρ 7, ∀ k ∈ ρ 7, m ⊆ k → ZFSet.pair i k ∈ ρ 12 → ¬HasOn ρ T k (ρ 4)) ∧
    ((¬∃ p ∈ ρ 10, ZFSet.pair p (ZFSet.pair i (ρ 3)) ∈ ρ 9) →
      ∀ m ∈ ρ 7, ∃ k ∈ ρ 7, m ⊆ k ∧ ZFSet.pair i k ∈ ρ 12 ∧ ¬HasOn ρ T k (ρ 3))

/-- The formula for the order. -/
def TaskOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  (ρ 3 ∈ ρ 9 → (ρ 0 = ρ 2 ∨ (CodeOn ρ ∧ TowerOn W ρ .unbounded) ∧ OneSidedOn ρ (ρ 0)) ∧
    (ρ 1 = ρ 2 ∨ (CodeOn ρ ∧ TowerOn W ρ .unbounded) ∧ OneSidedOn ρ (ρ 1)) ∧ ρ 0 ⊆ ρ 1) ∧
  (ρ 3 ∉ ρ 9 → OrderOn W ρ)

open CanjarIteration in
/-- Show that a predicate is given by a formula. -/
local macro "pure_steps" : tactic => `(tactic| repeat' first
    | with_reducible refine pure_bex _ ?_
    | with_reducible refine pure_ball _ ?_
    | with_reducible refine PureFormula.and ?_ ?_
    | with_reducible refine PureFormula.not ?_
    | with_reducible refine PureFormula.imp ?_ ?_
    | with_reducible exact pure_triple _ _ _ _
    | with_reducible exact (PureDelta0.pair_mem _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.subset _ _).toPureFormula
    | with_reducible exact (PureDelta0.mem _ _).toPureFormula)

private theorem pure_oneSidedOn (k : ℕ) :
    PureFormula (fun _ (ρ : ℕ → ZFSet.{u}) ↦ OneSidedOn ρ (ρ k)) := by
  unfold OneSidedOn HasOn
  pure_steps

/-- The order is given by a formula. -/
theorem pure_taskOn : PureFormula (TaskOn.{u}) := by
  have h (k : ℕ) := ((PureDelta0.eq.{u} k 2).toPureFormula.or
    ((BoundedQSet.pure_codeOn.and (BoundedQSet.pure_towerOn .unbounded)).and (pure_oneSidedOn k)))
  exact ((PureDelta0.mem 3 9).toPureFormula.imp ((h 0).and ((h 1).and
    (PureDelta0.subset 0 1).toPureFormula))).and
      ((PureDelta0.mem 3 9).toPureFormula.not.imp pure_orderOn)

/-- The formula describes the order of the forcing for the decoded task. -/
theorem taskOn_iff {W : Set ZFSet.{u}} [TransitiveModel W] {I : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}}
    (h : ∀ i, ρ i ∈ W) {hI : I ∈ W} {hB : ρ 11 ∈ W} {hA : ρ 12 ∈ W}
    {he : ρ 13 ∈ W} {hc : ρ 9 ∈ W} {hg : ρ 10 ∈ W}
    (hρ : ∀ i, 2 ≤ i → i ≤ 8 → ρ i = constants I i) :
    TaskOn W ρ ↔ (taskPoset W hI hB hA he hc hg).Le (ρ 0) (ρ 1) := by
  have h2 : ρ 2 = rndBinSeqs.{u} := hρ 2 (by decide) (by decide)
  have h3 : ρ 3 = ∅ := hρ 3 (by decide) (by decide)
  have h4 : ρ 4 = zfNat 1 := hρ 4 (by decide) (by decide)
  have h6 : ρ 6 = I := hρ 6 (by decide) (by decide)
  have h7 : ρ 7 = ZFSet.omega := hρ 7 (by decide) (by decide)
  have h8 : ρ 8 = zfNat 2 := hρ 8 (by decide) (by decide)
  have hho T k b : HasOn ρ T k b ↔ Has (ρ 13) T k b := by unfold HasOn Has; rw [h2]
  have hcode : CodeOn ρ ↔ IsCode (ρ 13) := by unfold CodeOn IsCode; rw [h2, h7, h8]
  have htower : TowerOn W ρ .unbounded ↔ IsTower W I (ρ 11) (ρ 12) .unbounded := by
    unfold TowerOn IsTower Ev; rw [h6, h7]
  have hcoding T : OneSidedOn ρ T ↔ IsCoding I (ρ 11) (ρ 12) (ρ 13)
      (· ∈ target I (ρ 9) (ρ 10)) T := by
    unfold OneSidedOn IsCoding Ev Fr Free
    simp only [hho]
    rw [h2, h3, h4, h6, h7, h8]
    refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ forall₂_congr fun i hi ↦ ?_
    have : i ∈ target I (ρ 9) (ρ 10) ↔
        ∃ p ∈ ρ 10, ZFSet.pair p (ZFSet.pair i ∅) ∈ ρ 9 := ZFSet.mem_sep.trans (and_iff_right hi)
    simp only [this]
  unfold TaskOn
  rw [h3]
  by_cases h0 : ∅ ∈ ρ 9
  · rw [taskPoset_code h0, codePoset_le, mem_codeP, mem_codeP, IsCond, IsCond, hcode, htower,
      hcoding, hcoding, h2]
    simp only [h0, h 0, h 1, true_and, not_true_eq_false, false_imp_iff, and_true, true_imp_iff]
  · rw [taskPoset_thin h0, orderOn_iff (h 0) (h 1) hρ]
    simp only [h0, not_false_eq_true, true_imp_iff, false_imp_iff, true_and]
    rfl

/-! ### The iterands -/

/-- The forcings for the tasks, as posets given by a formula. -/
def taskData {M : Set ZFSet.{u}} [TransitiveModel M] (D : Ground M) : Iterand.Described M where
  form := TaskOn
  par := consts D
  X := rndBinSeqs
  one := rndBinSeqs
  pure := pure_taskOn
  par_mem := consts_mem D
  X_mem := rndBinSeqs_mem
  one_mem := rndBinSeqs_mem
  one_subset := fun _ h ↦ h
  poset := fun N _ hN _ _ hc hg ↦
    taskPoset N (hN aleph1In_mem) (hN D.memB) (hN D.memA) (hN D.meme) hc hg
  poset_one := fun _ _ _ _ _ _ _ ↦ taskPoset_one
  poset_subset := fun _ _ _ _ _ _ _ _ ↦ taskPoset_subset
  form_iff := fun N _ hN c g hc hg σ hσ τ hτ ↦ by
    refine taskOn_iff (I := aleph1In M) (ρ := Iterand.assign (consts D) c g σ τ) (fun i ↦ ?_)
      (hI := hN aleph1In_mem) (hB := hN D.memB) (hA := hN D.memA) (he := hN D.meme) (hc := hc)
      (hg := hg) fun i h2 h8 ↦ ?_
    · have h (i) : consts D i ∈ N := hN (consts_mem D i)
      unfold Iterand.assign
      split
      exacts [hσ, hτ, hc, hg, h _]
    · rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | i <;> first | omega | rfl

section Supplies

variable {M : CTM.{u}} (D : Ground M.carrier) {b : ZFSet.{u}} (hb : b ∈ M.carrier)

/-- The iterands for the tasks given by the bookkeeping function `b`. -/
abbrev taskSpec : CSIterSpec M (aleph2In M.carrier) := (taskData D).spec hb

/-- A property of the forcings for all tasks is supplied by the iterands. -/
theorem supplies_task {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier), IsIndex N.carrier (aleph1In M.carrier) →
      ∀ {c g : ZFSet.{u}} (hc : c ∈ N.carrier) (hg : g ∈ N.carrier),
        Φ N ((taskData D).poset N.carrier hN hc hg)) : Supplies (taskSpec D hb) Φ :=
  (taskData D).supplies_spec hb fun _ hN ↦ h _ hN (isIndex_of_subset hN)

/-- For a property shared by all finitely decisive forcings, it is enough to check the
coding poset in each extension with a valid tower. -/
theorem supplies_task_of_code {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (hfin : ∀ N Q, FinitelyDecisive N.carrier Q → Φ N Q)
    (hcode : ∀ N : CTM.{u}, ∀ Y, ∀ S : Setting N.carrier D.B D.A D.e Y,
      Φ N (codePoset N.carrier aleph1In_mem S.memB S.memA S.meme S.memY)) :
    Supplies (taskSpec D hb) Φ :=
  supplies_task D hb fun N hN hi _ _ hc hg ↦
    taskPoset_cases (hB := hN D.memB) (hA := hN D.memA) (he := hN D.meme)
      (hI := hN aleph1In_mem) (hc := hc) (hg := hg) (Φ := Φ N) hi
      (fun Y _ ↦ hcode N Y) (hfin N)

/-- The iterands for the tasks are row preserving. -/
theorem supplies_task_rowPreserving :
    Supplies (taskSpec D hb) fun N Q ↦ RowPreserving N.carrier Q :=
  supplies_task D hb fun _ _ hi _ _ hc hg ↦ taskPoset_rowPreserving (hc := hc) (hg := hg) hi

/-- The iterands for the tasks satisfy the isomorphism condition. -/
theorem supplies_task_isPicIn : Supplies (taskSpec D hb) fun N Q ↦ IsPicIn N.carrier Q :=
  supplies_task D hb fun _ _ hi _ _ hc hg ↦ isPicIn_of_finSeqs
    (taskPoset_rowPreserving (hc := hc) (hg := hg) hi).isProperIn fun _ hT _ hx ↦
      rndBinSeqs_subset_finSeqs (taskPoset_subset (hc := hc) (hg := hg) hT hx)

/-- The iterands for the tasks give bounding extensions. -/
theorem supplies_task_givesBounding : Supplies (taskSpec D hb) GivesBounding :=
  supplies_task_of_code D hb (fun _ _ hd _ h ↦ (hd.slalom h).bounding)
    fun _ _ _ _ h ↦ codePoset_bounding h

/-- The conditions of the iterands for the tasks are small. -/
theorem supplies_task_small :
    Supplies (taskSpec D hb) fun N Q ↦ Q.P ⊆ PartitionForcing.Small N.carrier :=
  supplies_task D hb fun _ _ _ _ _ hc hg _ hT ↦
    subset_mem_heredCardLtIn_of_mem aleph2In_mem isCardinalIn_aleph2In
      (trans (ForcingPoset.P_mem _) hT) (finSeqs_mem_heredCardLtIn aleph2In_mem aleph2_regular
        omega_mem_aleph2 omega_small) fun _ hx ↦
          rndBinSeqs_subset_finSeqs (taskPoset_subset (hc := hc) (hg := hg) hT hx)

end Supplies

end TopologyByExample.Forcing.OneSidedCoding
