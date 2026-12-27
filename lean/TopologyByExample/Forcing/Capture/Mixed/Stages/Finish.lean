/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Stages.Direct
public import TopologyByExample.Forcing.Capture.Mixed.Stages.Inverse
public import TopologyByExample.Forcing.Capture.Mixed.Threads.Limit

/-!
# Selecting direct and inverse limits

A countable cofinal sequence calls for the full thread order.
All other nonzero limits retain the direct union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStages

open TransitiveModel TreePoset CaptureFormula CaptureIteration
open FormulaMeta (term_ran)

open CaptureCanonical CaptureCuts CaptureThreads

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ : ZFSet.{u}}

/-- A countable cofinal subset in the current universe of a limit ordinal. -/
@[nolint unusedArguments]
def Short (V : Set ZFSet.{u}) [TransitiveModel V] (δ : ZFSet.{u}) :=
  ∃ X ∈ V, X ⊆ δ ∧ IsCountableIn V X ∧ δ = ZFSet.sUnion X

/-- The test for countable cofinality. -/
theorem short : Uniform.{u} fun V _ ρ ↦ Short V (ρ 0) := by
  unfold Short
  uform [uniform_countable]

/-- The limit clause of the recursion. -/
def finish : Requirement.{u} where
  test V _ Z f i _ := ∃ D ∈ V, D = dom (ran f) ∧
    ∃ U ∈ V, U = triple (ZFSet.sUnion D) (ZFSet.sUnion (dom (ran (ran f)))) ∅ ∧
      (Short V i → Complete V Z U D i) ∧ (¬Short V i → Z = U)
  uniform := by unfold triple; uform [term_ran, Term.domain, short, complete]

/-- Labelling persists to any larger index. -/
theorem extend_labels (h : Labelled A i) (hj : j.IsOrdinal) (hi : i ∈ j) : Labelled A j := by
  intro p hp
  rcases h p hp with he | ⟨k, hk, hx⟩
  · exact Or.inl he
  refine Or.inr ⟨_, ZFSet.mem_insert_of_mem j ?_, hx⟩
  rcases ZFSet.mem_insert_iff.mp hk with rfl | hk
  exacts [hi, hj.isTransitive _ hi hk]

/-- Adjoining representatives with the current label preserves the label bound. -/
theorem adjoin_labels {π : ZFSet.{u} → ZFSet.{u}} (t : Tags P Q i π)
    (h : Labelled P.P i) : Labelled t.poset.P i := by
  intro p hp
  rcases Tags.mem_adjoin.mp hp with ha | ⟨x, _, he⟩
  exacts [h p ha, Or.inr ⟨i, ZFSet.mem_insert_iff.mpr (Or.inl rfl), x, he⟩]

/-- The stage obtained after a two-step iteration. -/
theorem Stage.successor {P : ForcingPoset M.carrier} (h : Stage P i)
    (R : ForcedPosetData M P) (hj : j ∈ M.carrier) (ho : j.IsOrdinal) (hi : i ∈ j) :
    Stage (present R hj (h.fresh ho hi)).poset j :=
  ⟨CaptureStages.normal R hj (h.fresh ho hi), h.top, adjoin_labels _ (extend_labels h.labels ho hi)⟩

namespace Line

variable (s : Line V δ f) (hz : ∅ ∈ δ) (hd : δ ∈ V)

/-- Well-formedness of the direct limit. -/
theorem direct_stage : Stage (s.direct hz) δ := by
  refine ⟨s.normal hz, rfl, fun p hp ↦ ?_⟩
  obtain ⟨_, hi, hv⟩ := s.points.mp hp
  exact extend_labels (s.stage hi).labels s.ord hi p hv

/-- At a short limit take the inverse limit, otherwise take the direct limit. -/
def result : ForcingPoset V := by
  classical
  exact if Short V δ then ((s.system hz).present hd (s.fresh hz)).poset else s.direct hz

/-- Characterisation at countable cofinality. -/
theorem result_short (h : Short V δ) :
    s.result hz hd = ((s.system hz).present hd (s.fresh hz)).poset := ite_eq_left h

/-- Characterisation at uncountable cofinality. -/
theorem result_long (h : ¬Short V δ) : s.result hz hd = s.direct hz := ite_eq_right h

/-- At countable cofinality all the threads occur. -/
theorem inverse (h : Short V δ) : Inverse (s.direct hz) (s.result hz hd) (dom (ran f)) := by
  rw [s.result_short hz hd h]
  exact (s.system hz).inverse hd (s.fresh hz)

/-- Every earlier stage is complete in the limit. -/
theorem toResult (hi : i ∈ δ) : Cut (s.order hi) (s.result hz hd) := by
  by_cases h : Short V δ
  · exact (s.inverse hz hd h).cut (s.earlier hz hi)
  rw [s.result_long hz hd h]
  exact s.toDirect hz hi

/-- The limit is a well-formed stage. -/
theorem result_stage : Stage (s.result hz hd) δ := by
  by_cases h : Short V δ
  · have hn := (s.inverse hz hd h).toDetected.normal
    refine ⟨hn, ?_, ?_⟩ <;> rw [s.result_short hz hd h]
    · rfl
    exact adjoin_labels _ (s.direct_stage hz).labels
  rw [s.result_long hz hd h]
  exact s.direct_stage hz

/-- Correctness of the uniform limit clause. -/
theorem finish_iff :
    finish.test V Z f δ x ↔ Z = record (s.result hz hd) := by
  have h : ((Short V δ → Complete V Z (record (s.direct hz)) (dom (ran f)) δ) ∧
      (¬Short V δ → Z = record (s.direct hz))) ↔ Z = record (s.result hz hd) := by
    rw [complete_iff (s.system hz) hd (s.fresh hz)]
    by_cases hv : Short V δ
    · rw [s.result_short hz hd hv]
      simp only [hv, true_implies, not_true_eq_false, false_implies, and_true]
    rw [s.result_long hz hd hv]
    simp only [hv, false_implies, not_false_eq_true, true_implies, true_and]
  refine ⟨?_, fun he ↦ ⟨_, (s.system hz).mem, rfl, _, record_mem (s.direct hz), rfl, h.mpr he⟩⟩
  rintro ⟨_, -, rfl, _, -, rfl, hv⟩
  exact h.mp hv

end Line

end TopologyByExample.Forcing.CaptureStages
