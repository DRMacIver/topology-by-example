/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2150.State

/-!
# A well-ordered recursion of states with countable column costs

Each stage extends the state built so far, spending countably many columns. If every proper
initial segment of the stages has fewer than continuum many members, fewer than continuum many
columns have been spent before each stage, and directed limits preserve the invariant. The
structure follows Kunen's recursion as organised in `Theorems/LinkedFilterRecursion.lean`, and
the recursion code (stages, history invariants, the fixed point and its induction) is adapted
from that file, which was written by Codex (OpenAI's AI model) under the direction of
David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2150

open LinkedFilters LinkedMatrix

/-- The data retained after one stage: the state and the columns spent at that stage. -/
structure StageData where
  /-- The state after this stage. -/
  state : State
  /-- The point-filter columns spent at this stage. -/
  spentI : Set Index
  /-- The index-filter columns spent at this stage. -/
  spentK : Set Index

/-- The hypotheses of a recursion over a well-ordered set of stages. -/
structure Recursion (Stage : Type) [LinearOrder Stage] where
  /-- The initial state. -/
  init : State
  /-- The initially available point-filter columns. -/
  I₀ : Set Index
  /-- The initially available index-filter columns. -/
  K₀ : Set Index
  inv_init : Inv init I₀ K₀
  smallI : #(I₀ᶜ : Set Index) < 𝔠
  smallK : #(K₀ᶜ : Set Index) < 𝔠
  small_Iio : ∀ a : Stage, #(Iio a) < 𝔠
  /-- The requirement of each stage. -/
  Req : Stage → State → Prop
  step : ∀ (a : Stage) (s : State) (I K : Set Index), Inv s I K → #(Iᶜ : Set Index) < 𝔠 →
    #(Kᶜ : Set Index) < 𝔠 → ∃ t ≤ s, ∃ DI DK : Set Index, DI.Countable ∧ DK.Countable ∧
      Inv t (I \ DI) (K \ DK) ∧ Req a t

namespace Recursion

variable {Stage : Type} [LinearOrder Stage] (R : Recursion Stage)

/-- The point-filter columns spent before a stage. -/
def usedI {a : Stage} (old : Iio a → StageData) : Set Index := ⋃ b, (old b).spentI

/-- The index-filter columns spent before a stage. -/
def usedK {a : Stage} (old : Iio a → StageData) : Set Index := ⋃ b, (old b).spentK

/-- The invariants of an earlier history. -/
structure Good {a : Stage} (old : Iio a → StageData) : Prop where
  le_init : ∀ b, (old b).state ≤ R.init
  antitone : ∀ b c, b ≤ c → (old c).state ≤ (old b).state
  countI : ∀ b, (old b).spentI.Countable
  countK : ∀ b, (old b).spentK.Countable
  inv : ∀ b, Inv (old b).state (R.I₀ \ usedI old) (R.K₀ \ usedK old)

/-- The state at the start of a stage. -/
def past {a : Stage} (old : Iio a → StageData) : State :=
  ⨅ b : Option (Iio a), b.elim R.init (fun b ↦ (old b).state)

theorem Good.directed {a : Stage} {old : Iio a → StageData} (h : R.Good old) :
    Directed (· ≥ ·) (fun b : Option (Iio a) ↦ b.elim R.init (fun b ↦ (old b).state)) := by
  intro b c
  cases b with
  | none =>
    cases c with
    | none => exact ⟨none, le_rfl, le_rfl⟩
    | some c => exact ⟨some c, h.le_init c, le_rfl⟩
  | some b =>
    cases c with
    | none => exact ⟨some b, le_rfl, h.le_init b⟩
    | some c =>
      rcases le_total b c with hbc | hcb
      · exact ⟨some c, h.antitone b c hbc, le_rfl⟩
      · exact ⟨some b, le_rfl, h.antitone c b hcb⟩

theorem Good.inv_past {a : Stage} {old : Iio a → StageData} (h : R.Good old) :
    Inv (R.past old) (R.I₀ \ usedI old) (R.K₀ \ usedK old) := by
  apply Inv.iInf _ h.directed
  intro b
  cases b with
  | none => exact R.inv_init.restrict sdiff_subset sdiff_subset
  | some b => exact h.inv b

theorem small_used (R : Recursion Stage) {a : Stage} (S : Iio a → Set Index)
    (hS : ∀ b, (S b).Countable) :
    #(⋃ b, S b) < 𝔠 := by
  have hi : (⨆ b : Iio a, #(S b)) ≤ ℵ₀ := ciSup_le' fun b ↦ (hS b).le_aleph0
  have hb : #(⋃ b, S b) ≤ #(Iio a) * ℵ₀ :=
    (mk_iUnion_le S).trans (by gcongr)
  exact hb.trans_lt (mul_lt_of_lt aleph0_le_continuum (R.small_Iio a) aleph0_lt_continuum)

theorem small_compl_diff {I U : Set Index} (hI : #(Iᶜ : Set Index) < 𝔠) (hU : #U < 𝔠) :
    #((I \ U)ᶜ : Set Index) < 𝔠 := by
  rw [compl_sdiff]
  exact (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum hU hI)

/-- The guarantees of one completed stage. -/
structure StepProperty (a : Stage) (old : Iio a → StageData) (d : StageData) : Prop where
  le_init : d.state ≤ R.init
  le_past : ∀ b, d.state ≤ (old b).state
  countI : d.spentI.Countable
  countK : d.spentK.Countable
  inv : Inv d.state ((R.I₀ \ usedI old) \ d.spentI) ((R.K₀ \ usedK old) \ d.spentK)
  req : R.Req a d.state

theorem exists_step (a : Stage) (old : Iio a → StageData) (h : R.Good old) :
    ∃ d : StageData, R.StepProperty a old d := by
  obtain ⟨t, ht, DI, DK, hDI, hDK, hinv, hreq⟩ := R.step a (R.past old) _ _ h.inv_past
    (small_compl_diff R.smallI (R.small_used _ h.countI))
    (small_compl_diff R.smallK (R.small_used _ h.countK))
  exact ⟨⟨t, DI, DK⟩, ht.trans (iInf_le _ none), fun b ↦ ht.trans (iInf_le _ (some b)),
    hDI, hDK, hinv, hreq⟩

variable [WellFoundedLT Stage]

/-- One recursion step; the fallback is unused on the constructed history. -/
def stepData (a : Stage) (old : Iio a → StageData) : StageData := by
  classical
  exact if h : R.Good old then (R.exists_step a old h).choose else ⟨R.init, ∅, ∅⟩

omit [WellFoundedLT Stage] in
theorem stepData_spec (a : Stage) (old : Iio a → StageData) (h : R.Good old) :
    R.StepProperty a old (R.stepData a old) := by
  simpa only [stepData, dite_eq_left h] using (R.exists_step a old h).choose_spec

/-- The sequence of stages. -/
def stages : Stage → StageData :=
  wellFounded_lt.fix fun a old ↦ R.stepData a (fun b : Iio a ↦ old b b.property)

theorem stages_eq (a : Stage) :
    R.stages a = R.stepData a (fun b : Iio a ↦ R.stages b) := by
  rw [stages, WellFounded.fix_eq]

theorem stages_spec (a : Stage) :
    R.StepProperty a (fun b : Iio a ↦ R.stages b) (R.stages a) := by
  induction a using (wellFounded_lt : WellFounded ((· < ·) : Stage → Stage → Prop)).induction
    with
  | h a ih =>
    have hh : R.Good (fun b : Iio a ↦ R.stages b) := by
      refine ⟨fun b ↦ (ih b b.property).le_init, ?_, fun b ↦ (ih b b.property).countI,
        fun b ↦ (ih b b.property).countK, ?_⟩
      · intro b c hbc
        rcases lt_or_eq_of_le hbc with hbc | rfl
        · exact (ih c c.property).le_past ⟨b, hbc⟩
        · exact le_rfl
      · intro b
        apply (ih b b.property).inv.restrict
        · intro x ⟨hx0, hx⟩
          refine ⟨⟨hx0, fun hbad ↦ ?_⟩, fun hbad ↦ hx (mem_iUnion.mpr ⟨b, hbad⟩)⟩
          obtain ⟨c, hc⟩ := mem_iUnion.mp hbad
          exact hx (mem_iUnion.mpr ⟨⟨c, lt_trans c.property b.property⟩, hc⟩)
        · intro x ⟨hx0, hx⟩
          refine ⟨⟨hx0, fun hbad ↦ ?_⟩, fun hbad ↦ hx (mem_iUnion.mpr ⟨b, hbad⟩)⟩
          obtain ⟨c, hc⟩ := mem_iUnion.mp hbad
          exact hx (mem_iUnion.mpr ⟨⟨c, lt_trans c.property b.property⟩, hc⟩)
    rw [R.stages_eq a]
    exact R.stepData_spec a _ hh

theorem stages_antitone : Antitone (fun a ↦ (R.stages a).state) := by
  intro a b hab
  rcases lt_or_eq_of_le hab with hab | rfl
  · exact (R.stages_spec b).le_past ⟨a, hab⟩
  · exact le_rfl

/-- All point-filter columns ever spent. -/
def totalI : Set Index := ⋃ a, (R.stages a).spentI

/-- All index-filter columns ever spent. -/
def totalK : Set Index := ⋃ a, (R.stages a).spentK

/-- The final state. -/
def result : State := ⨅ a, (R.stages a).state

theorem result_le (a : Stage) : R.result ≤ (R.stages a).state := iInf_le _ a

theorem result_le_init [Nonempty Stage] : R.result ≤ R.init :=
  (R.result_le (Classical.arbitrary Stage)).trans (R.stages_spec _).le_init

theorem req (a : Stage) : R.Req a (R.stages a).state := (R.stages_spec a).req

theorem inv_result [Nonempty Stage] : Inv R.result (R.I₀ \ R.totalI) (R.K₀ \ R.totalK) := by
  apply Inv.iInf _ R.stages_antitone.directed_ge
  intro a
  apply (R.stages_spec a).inv.restrict
  · intro x ⟨hx0, hx⟩
    refine ⟨⟨hx0, fun hbad ↦ ?_⟩, fun hbad ↦ hx (mem_iUnion.mpr ⟨a, hbad⟩)⟩
    obtain ⟨c, hc⟩ := mem_iUnion.mp hbad
    exact hx (mem_iUnion.mpr ⟨c, hc⟩)
  · intro x ⟨hx0, hx⟩
    refine ⟨⟨hx0, fun hbad ↦ ?_⟩, fun hbad ↦ hx (mem_iUnion.mpr ⟨a, hbad⟩)⟩
    obtain ⟨c, hc⟩ := mem_iUnion.mp hbad
    exact hx (mem_iUnion.mpr ⟨c, hc⟩)

theorem totalI_countable [Countable Stage] : R.totalI.Countable :=
  countable_iUnion fun a ↦ (R.stages_spec a).countI

theorem totalK_countable [Countable Stage] : R.totalK.Countable :=
  countable_iUnion fun a ↦ (R.stages_spec a).countK

end Recursion

end TopologyByExample.OpenProblems.Solutions.TbeOp2150
