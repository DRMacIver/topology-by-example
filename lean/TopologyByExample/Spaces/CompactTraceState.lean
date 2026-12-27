/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactTraceInstall

/-!
# Countable partial trace assignments

A stage can both assign the next coordinate and make the integer set
currently under consideration meet a trace infinitely often.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CompactTraces

open Set Filter Function MooreTraces

variable {X I : Type} {B : I → Set X}

/-- A countable partial assignment of traces representing the point patterns. -/
structure State (B : I → Set X) where
  /-- The coordinates already represented. -/
  dom : Set I
  /-- The trace assignment, used on the given domain. -/
  trace : I → Set ℕ
  small : dom.Countable
  valid : Represents B trace dom

namespace State

/-- Extend the assignment, preserving all previously chosen traces. -/
def Extends (s t : State B) : Prop := s.dom ⊆ t.dom ∧ EqOn s.trace t.trace s.dom

/-- An infinite set on the agenda must meet some assigned trace infinitely. -/
def Meets (s : State B) (T : Set ℕ) : Prop :=
  T.Infinite → ∃ i ∈ s.dom, (T ∩ s.trace i).Infinite

theorem Extends.trans {s t u : State B} (h : s.Extends t) (k : t.Extends u) :
    s.Extends u :=
  ⟨h.1.trans k.1, fun _ hi ↦ (h.2 hi).trans (k.2 (h.1 hi))⟩

theorem add [Nonempty X] (s : State B) (i : I) :
    ∃ t : State B, s.Extends t ∧ i ∈ t.dom := by
  classical
  by_cases hi : i ∈ s.dom
  · exact ⟨s, ⟨Subset.rfl, fun _ _ ↦ rfl⟩, hi⟩
  obtain ⟨D, hd⟩ := s.valid.add s.small i
  exact ⟨⟨_, _, s.small.insert i, hd⟩, ⟨subset_insert _ _,
    fun j hj ↦ (update_of_ne (show j ≠ i from fun e ↦ hi (e ▸ hj)) _ _).symm⟩, mem_insert _ _⟩

theorem ensure (s : State B) (h : Fresh B) (T : Set ℕ) :
    ∃ t : State B, s.Extends t ∧ t.Meets T := by
  classical
  by_cases he : s.Meets T
  · exact ⟨s, ⟨Subset.rfl, fun _ _ ↦ rfl⟩, he⟩
  have ht : T.Infinite := by_contra fun hf ↦ he fun h ↦ (hf h).elim
  have hf (j) (hj : j ∈ s.dom) : (T ∩ s.trace j).Finite :=
    by_contra fun hi ↦ he fun _ ↦ ⟨j, hj, hi⟩
  obtain ⟨i, D, hp⟩ := reserve h s.small ht hf
  refine ⟨⟨_, _, s.small.insert i, hp.install s.valid⟩, ⟨subset_insert _ _,
    fun j hj ↦ (update_of_ne (show j ≠ i from fun e ↦ hp.fresh (e ▸ hj)) _ _).symm⟩,
    fun _ ↦ ⟨i, mem_insert _ _, ?_⟩⟩
  change (T ∩ update s.trace i D i).Infinite
  rw [update_self, inter_eq_right.mpr hp.subset]
  exact hp.infinite

theorem extend [Nonempty X] (s : State B) (h : Fresh B) (i : I) (T : Set ℕ) :
    ∃ u : State B, s.Extends u ∧ i ∈ u.dom ∧ u.Meets T := by
  obtain ⟨t, ht, hi⟩ := s.add i
  obtain ⟨u, hu, hm⟩ := t.ensure h T
  exact ⟨u, ht.trans hu, hu.1 hi, hm⟩

end State

end TopologyByExample.CompactTraces
