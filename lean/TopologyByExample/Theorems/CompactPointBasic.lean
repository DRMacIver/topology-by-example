/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Data.List.TakeDrop
public import Mathlib.Data.List.Infix

/-!
# Bounded-memory strategies in Gruenhage's compact-point game

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactPoint

/-- A strategy for K can use the current round number and the last
`depth` points played. -/
structure Strategy (X : Type) [TopologicalSpace X] where
  /-- The number of previous points retained. -/
  depth : ℕ
  /-- The reply in a given round to a given list of recent moves. -/
  response : ℕ → List X → Set X
  /-- Every reply is a compact set. -/
  compact : ∀ n l, IsCompact (response n l)

variable {X : Type} [TopologicalSpace X]

/-- The first `n` moves of an infinite play. -/
def initial (p : ℕ → X) (n : ℕ) : List X := (List.range n).map p

/-- Every point has a neighbourhood visited only finitely many times. -/
def Escapes (p : ℕ → X) : Prop :=
  ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ {n : ℕ | p n ∈ U}.Finite

namespace Strategy

variable (s : Strategy X)

/-- The part of the history that K can inspect. -/
def recent (h : List X) := h.drop (h.length - s.depth)

/-- K's reply immediately after this history. -/
def reply (h : List X) := s.response h.length (s.recent h)

/-- All points forbidden on the next turn, including the latest reply. -/
def spent (h : List X) := ⋃ i ≤ h.length, s.reply (h.take i)

/-- Legality of a finite history. -/
def Legal (h : List X) : Prop :=
  ∀ i (hi : i < h.length), h[i] ∉ s.spent (h.take i)

/-- The requirement on P for an infinite play. -/
def Plays (p : ℕ → X) : Prop :=
  ∀ n : ℕ, ∀ i ≤ n, p n ∉ s.response i ((initial p i).drop (i - s.depth))

/-- K wins if every legal play escapes. -/
def Wins : Prop := ∀ p : ℕ → X, s.Plays p → Escapes p

theorem spent_nil : s.spent [] = s.reply [] := by simp [spent]

theorem spent_append (h : List X) (y : X) :
    s.spent (h ++ [y]) = s.spent h ∪ s.reply (h ++ [y]) := by
  ext x
  simp only [spent, mem_iUnion, exists_prop, mem_union]
  constructor
  · rintro ⟨i, hi, hx⟩
    by_cases ht : i ≤ h.length
    · rw [List.take_append_of_le_length ht] at hx
      exact Or.inl ⟨i, ht, hx⟩
    have he : i = (h ++ [y]).length := by simp at hi ⊢; omega
    rw [he, List.take_length] at hx
    exact Or.inr hx
  · rintro (⟨i, hi, hx⟩ | hx)
    · exact ⟨i, by simp; omega, by rwa [List.take_append_of_le_length hi]⟩
    exact ⟨_, le_rfl, by rwa [List.take_length]⟩

theorem spent_compact (h : List X) : IsCompact (s.spent h) := by
  induction h using List.reverseRecOn with
  | nil => rw [spent_nil]; exact s.compact _ _
  | append_singleton h y ih => rw [spent_append]; exact ih.union (s.compact _ _)

theorem legal_nil : s.Legal [] := by simp [Legal]

theorem legal_append {h : List X} {y : X} (hh : s.Legal h) (hy : y ∉ s.spent h) :
    s.Legal (h ++ [y]) := by
  intro i hi
  by_cases ht : i < h.length
  · rw [List.getElem_append_left ht, List.take_append_of_le_length ht.le]
    exact hh i ht
  have he : i = h.length := by simp at hi; omega
  subst i
  simpa only [List.getElem_append_right le_rfl, Nat.sub_self, List.getElem_cons_zero,
    List.take_append_length] using hy

end Strategy

end TopologyByExample.CompactPoint
