/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilteredBase.Projection
import Mathlib.Tactic

/-!
# Finite sets of tests for a fixed alphabet

A word test specifies a level and finitely many letters. At each
bound on the level, tag and length, only finitely many tests use any
given finite set of letters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.FilteredBase

variable {J Y : Type} [TopologicalSpace Y]

private theorem finite_lists {L : Set J} (h : L.Finite) (N : ℕ) :
    {l : List J | l.length ≤ N ∧ ∀ a ∈ l, a ∈ L}.Finite := by
  induction N with
  | zero =>
    apply (finite_singleton ([] : List J)).subset
    intro l hl
    exact List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero hl.1)
  | succ N ih =>
    apply ((h.image2 List.cons ih).insert []).subset
    rintro (_ | ⟨a, l⟩) hl
    · exact mem_insert _ _
    refine Or.inr ⟨a, hl.2 a List.mem_cons_self, l, ⟨?_, ?_⟩, rfl⟩
    · exact Nat.le_of_succ_le_succ hl.1
    exact fun b hb ↦ hl.2 b (List.mem_cons_of_mem a hb)

private theorem finite_words {L : Set J} (h : L.Finite) (N : ℕ) :
    {w : Word J | w.letters ⊆ L ∧ w.tag ≤ N ∧ w.prev.length ≤ N}.Finite := by
  let f := fun w : Word J ↦ (w.tag, w.last, w.prev)
  have inj : Function.Injective f := by
    intro v w he
    exact Word.ext (congrArg Prod.fst he) (congrArg (fun k ↦ k.2.1) he)
      (congrArg (fun k ↦ k.2.2) he)
  apply (((finite_Iic N).prod (h.prod (finite_lists h N))).preimage inj.injOn).subset
  intro w hw
  exact ⟨hw.2.1, hw.1 w.last_mem, hw.2.2, fun a ha ↦ hw.1 (List.mem_cons_of_mem _ ha)⟩

/-- Number of letters before the last one in a word test. -/
def Probe.size : Probe J → ℕ
  | .see _ => 0
  | .initial w | .skip w | .exactWord w | .exceptWord w => w.prev.length

private theorem finite_probes {L : Set J} (h : L.Finite) (N : ℕ) :
    {p : Probe J | p.names ⊆ L ∧ p.tag ≤ N ∧ p.size ≤ N}.Finite := by
  have fw := finite_words h N
  apply ((h.image Probe.see).union ((fw.image Probe.initial).union
    ((fw.image Probe.skip).union ((fw.image Probe.exactWord).union
      (fw.image Probe.exceptWord))))).subset
  rintro (a | w | w | w | w) hp
  · exact Or.inl ⟨a, hp.1 rfl, rfl⟩
  · exact Or.inr (Or.inl ⟨w, hp, rfl⟩)
  · exact Or.inr (Or.inr (Or.inl ⟨w, hp, rfl⟩))
  · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨w, hp, rfl⟩)))
  exact Or.inr (Or.inr (Or.inr (Or.inr ⟨w, hp, rfl⟩)))

/-- A test is either inherited from the base or made on one word. -/
inductive Query (J : Type)
  | base (i : ℕ) (a : Option J)
  | probe (i : ℕ) (p : Probe J)

/-- All the labels mentioned by a test. -/
def Query.labels : Query J → Set J
  | .base _ none => ∅
  | .base _ (some a) => {a}
  | .probe _ p => p.names

theorem Query.finite (q : Query J) : q.labels.Finite := by
  rcases q with ⟨_, _ | a⟩ | ⟨_, p⟩
  · exact finite_empty
  · exact finite_singleton _
  exact p.finite

/-- The bound imposed on the level, tag and length. -/
def Query.height : Query J → ℕ
  | .base i _ => i
  | .probe i p => max i (max p.tag p.size)

/-- Only finitely many queries are needed for one bound and one finite alphabet. -/
theorem finite_queries {L : Set J} (h : L.Finite) (N : ℕ) :
    {q : Query J | q.labels ⊆ L ∧ q.height ≤ N}.Finite := by
  have fo := (h.image some).insert none
  have fn := finite_Iic N
  apply ((fn.image2 Query.base fo).union
    (fn.image2 Query.probe (finite_probes h N))).subset
  rintro (⟨i, _ | a⟩ | ⟨i, p⟩) hq
  · exact Or.inl ⟨i, hq.2, none, Or.inl rfl, rfl⟩
  · exact Or.inl ⟨i, hq.2, some a, Or.inr ⟨a, hq.1 rfl, rfl⟩, rfl⟩
  obtain ⟨hi, hp⟩ := max_le_iff.mp hq.2
  exact Or.inr ⟨i, hi, p, ⟨hq.1, max_le_iff.mp hp⟩, rfl⟩

/-- The original open set associated to a query. -/
def Query.region (m : Marking Y J) : Query J → Set (Stage m)
  | .base i a => Stage.pt ⁻¹' m.sub i a
  | .probe i p => window m i p

theorem Query.mem_subbasis (m : Marking Y J) (q : Query J) : q.region m ∈ subbasis m := by
  rcases q with ⟨i, a⟩ | ⟨i, p⟩
  · exact Or.inl ⟨(i, a), rfl⟩
  exact Or.inr ⟨(i, p), rfl⟩

theorem Query.active {m : Marking Y J} {z : Stage m} {q : Query J} (hz : z ∈ q.region m) :
    q.labels ⊆ m.active z.pt := by
  rcases q with ⟨i, _ | a⟩ | ⟨i, p⟩
  · exact empty_subset _
  · exact singleton_subset_iff.mpr (m.sub_active i a z.pt hz)
  exact hz.1

end TopologyByExample.OpenProblems.Resolved.FilteredBase
