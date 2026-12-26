/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OdExpansion.Diagram

/-!
# Traversals in a word

Number the word positions from zero through twice the number of arms.
An edge of a word is the first traversal, one of two sides of an
interior peak, or the last traversal. Orient it from the odd (origin)
position towards the even one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.OpenProblems.Solutions.IngramStar
open TopologyByExample.GraphApprox.Star

namespace TopologyByExample.OdExpansion

variable {n : ℕ}

/-- The individual traversals of a single old edge. -/
inductive Segment (n : ℕ) where
  /-- The first segment ends at the old origin. -/
  | first
  /-- The first visit to an internal peak. -/
  | up (q : Fin n)
  /-- The return from an internal peak. -/
  | down (q : Fin n)
  /-- The last segment ends at the old outer vertex. -/
  | last

namespace Segment

/-- Index in the word of the endpoint labelled as an origin. -/
def start : Segment n → ℕ
  | first => 1
  | up q => 2 * q.val + 1
  | down q => 2 * q.val + 3
  | last => 2 * n + 1

/-- Index of the nonzero endpoint. -/
def finish : Segment n → ℕ
  | first => 0
  | up q | down q => 2 * (q.val + 1)
  | last => 2 * n + 2

/-- Output arm on this traversal. -/
def arm : Segment n → Fin (n + 1)
  | first | last => 0
  | up q | down q => q.succ

/-- Radial parameter on this traversal, given the input arm and parameter. -/
def radius (i : Fin (n + 1)) (t : ℝ) : Segment n → ℝ
  | first => 1
  | up _ | down _ => peak i
  | last => t

/-- Every consecutive pair of indices is one of the traversals. -/
theorem covers (k : ℕ) (hk : k < 2 * n + 2) :
    ∃ s : Segment n, (k = s.start ∧ k + 1 = s.finish) ∨
      (k + 1 = s.start ∧ k = s.finish) := by
  by_cases he : k = 0
  · exact ⟨first, Or.inr (by simp [start, finish, he])⟩
  by_cases hf : k = 2 * n + 1
  · exact ⟨last, Or.inl (by simp [start, finish, hf])⟩
  by_cases ho : k % 2 = 1
  · refine ⟨up ⟨k / 2, by omega⟩, Or.inl ?_⟩
    simp only [start, finish]
    omega
  refine ⟨down ⟨k / 2 - 1, by omega⟩, Or.inr ?_⟩
  simp only [start, finish]
  omega

end Segment

namespace Diagram

variable (G : Diagram n)

/-- Add the internal positions, keeping the original vertices shared by their edges. -/
abbrev Nodes := G.V ⊕ (G.E × {k : ℕ // 0 < k ∧ k < 2 * n + 2})

/-- The vertex at index k in the word for e. -/
def node (e : G.E) (k : ℕ) : G.Nodes :=
  if h : 0 < k ∧ k < 2 * n + 2 then Sum.inr (e, ⟨k, h⟩)
  else if k = 0 then Sum.inl (G.lo e) else Sum.inl (G.hi e)

@[simp] theorem node_zero (e) : G.node e 0 = Sum.inl (G.lo e) := by simp [node]

@[simp] theorem node_last (e) : G.node e (2 * n + 2) = Sum.inl (G.hi e) := by simp [node]

theorem node_inside (e) {k : ℕ} (h : 0 < k ∧ k < 2 * n + 2) :
    G.node e k = Sum.inr (e, ⟨k, h⟩) := by simp [node, h]

/-- Adjacency of expanded vertices, without the vertex marks. -/
def link (x y : G.Nodes) : Prop := ∃ e : G.E × Segment n,
  (x = G.node e.1 e.2.start ∧ y = G.node e.1 e.2.finish) ∨
  (y = G.node e.1 e.2.start ∧ x = G.node e.1 e.2.finish)

/-- Consecutive word positions are linked. -/
theorem link_step (e : G.E) (k : ℕ) (hk : k < 2 * n + 2) :
    G.link (G.node e k) (G.node e (k + 1)) := by
  obtain ⟨s, hs⟩ := Segment.covers k hk
  exact ⟨(e, s), hs.imp (fun h ↦ ⟨congrArg _ h.1, congrArg _ h.2⟩)
    (fun h ↦ ⟨congrArg _ h.1, congrArg _ h.2⟩)⟩

/-- Connectivity is preserved by replacing edges by walks. -/
theorem connected_nodes (g : G.Nodes → Bool)
    (h : ∀ e : G.E × Segment n, g (G.node e.1 e.2.start) = g (G.node e.1 e.2.finish)) :
    ∀ x y, g x = g y := by
  have hw (e : G.E) (k : ℕ) (hk : k ≤ 2 * n + 2) :
      g (Sum.inl (G.lo e)) = g (G.node e k) := by
    induction k with
    | zero => rw [node_zero]
    | succ k ih =>
      apply (ih (by omega)).trans
      obtain ⟨p, ⟨ha, hb⟩ | ⟨hb, ha⟩⟩ := G.link_step e k hk
      · rw [ha, hb, h]
      rw [ha, hb, h]
  have hg := G.connected (fun x ↦ g (Sum.inl x)) fun e ↦ by
    simpa only [node_last] using hw e _ le_rfl
  have old (x : G.Nodes) : ∃ a, g x = g (Sum.inl a) := by
    obtain a | ⟨e, k, hk⟩ := x
    · exact ⟨a, rfl⟩
    exact ⟨G.lo e, by rw [← G.node_inside e hk]; exact (hw e k hk.2.le).symm⟩
  intro x y
  obtain ⟨a, ha⟩ := old x
  obtain ⟨b, hb⟩ := old y
  exact ha.trans ((hg a b).trans hb.symm)

end Diagram

end TopologyByExample.OdExpansion
