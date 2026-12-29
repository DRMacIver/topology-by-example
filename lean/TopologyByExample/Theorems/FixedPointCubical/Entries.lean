/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Walls
public import TopologyByExample.Theorems.FixedPointCubical.Matrices

/-!
# Indices of the cells of a wall

An edge belongs to the wall precisely when it is one of the four
sides of some marked face. Vertices are endpoints of such edges.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Steps

variable {α : Type*} {s : Steps α} {q : Marks α}

/-- An oriented coordinate axis and a base vertex. -/
abbrev Entry (α : Type*) := Axis × α

/-- The marked entries, as an index type. -/
abbrev Chosen (q : Marks α) := {e : Entry α // q e.1 e.2}

/-- Edges of the wall. -/
abbrev Seg (s : Steps α) (q : Marks α) := Chosen (s.edges q)

/-- Incident vertices. -/
def node (s : Steps α) (q : Marks α) (x : α) : Prop :=
  ∃ i, s.edges q i x ∨ s.edges q i (s⁻¹ i x)

/-- Vertex set as an index type. -/
abbrev Node (s : Steps α) (q : Marks α) := {x // s.node q x}

/-- First endpoint of a marked edge. -/
def start (s : Steps α) (q : Marks α) (e : Seg s q) : Node s q :=
  ⟨e.val.2, e.val.1, .inl e.property⟩

/-- Last endpoint of a marked edge. -/
def stop (s : Steps α) (q : Marks α) (e : Seg s q) : Node s q :=
  ⟨s e.val.1 e.val.2, e.val.1, .inr (by rw [back_forward]; exact e.property)⟩

/-- Four possible sides of a face. -/
def onEdge (s : Steps α) (e f : Entry α) : Prop :=
  e = (prevAxis f.1, f.2) ∨ e = (prevAxis f.1, s (nextAxis f.1) f.2) ∨
  e = (nextAxis f.1, f.2) ∨ e = (nextAxis f.1, s (prevAxis f.1) f.2)

theorem onEdge_iff {e f : Entry α} :
    s.onEdge e f ↔ f = (nextAxis e.1, e.2) ∨ f = (nextAxis e.1, s⁻¹ (prevAxis e.1) e.2) ∨
      f = (prevAxis e.1, e.2) ∨ f = (prevAxis e.1, s⁻¹ (nextAxis e.1) e.2) := by
  rcases e with ⟨i, x⟩
  rcases f with ⟨j, y⟩
  constructor
  · rintro (h | h | h | h) <;> cases h <;>
      simp only [next_next, next_prev, prev_next, prev_prev, back_forward, true_or, or_true]
  · rintro (h | h | h | h) <;> cases h <;>
      simp only [onEdge, next_next, next_prev, prev_next, prev_prev, forward_back,
        true_or, or_true]

theorem edge_iff {e : Entry α} :
    s.edges q e.1 e.2 ↔ ∃ f : Chosen q, s.onEdge e f.val := by
  constructor
  · rintro (h | h | h | h)
    · exact ⟨⟨_, h⟩, onEdge_iff.mpr (.inl rfl)⟩
    · exact ⟨⟨_, h⟩, onEdge_iff.mpr (.inr (.inl rfl))⟩
    · exact ⟨⟨_, h⟩, onEdge_iff.mpr (.inr (.inr (.inl rfl)))⟩
    · exact ⟨⟨_, h⟩, onEdge_iff.mpr (.inr (.inr (.inr rfl)))⟩
  rintro ⟨⟨f, hf⟩, he⟩
  rcases onEdge_iff.mp he with rfl | rfl | rfl | rfl
  · exact .inl hf
  · exact .inr (.inl hf)
  · exact .inr (.inr (.inl hf))
  · exact .inr (.inr (.inr hf))

/-- The vertex, edge and face counts enter with alternating signs. -/
def euler (s : Steps α) (q : Marks α) : ℤ :=
  (Nat.card (Node s q) : ℤ) - Nat.card (Seg s q) + Nat.card (Chosen q)

end TopologyByExample.FixedPointIndex.Cubical.Steps
