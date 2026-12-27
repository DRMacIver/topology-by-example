/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TreeEmbedding.Coinduction
public import TopologyByExample.Theorems.BetterQuasiOrder.Laver

/-!
# Words describing paths and side subtrees

Traverse a path through a tree in increasing order. Record each
spine point as a node, each intervening side subtree either explicitly
or by a marker requesting another application of the same construction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.TreeEmbedding

open BetterQuasiOrder

variable {T : Type} [PartialOrder T]

/-- One position of a path pattern. -/
inductive Letter (T : Type)
  /-- One point of the path, below all later positions. -/
  | node
  /-- A side subtree to be matched by recursion. -/
  | recur
  /-- A side subtree specified explicitly. -/
  | side (A : Set T)

namespace Letter

/-- Match identical kinds of positions and require embeddability for
explicitly specified side trees. -/
inductive Below : Letter T → Letter T → Prop
  /-- Match two spine positions. -/
  | node : Below node node
  /-- Match two recursion markers. -/
  | recur : Below recur recur
  /-- Embed one explicit side subtree into another. -/
  | side {A B} : Embeds A B → Below (side A) (side B)

/-- Comparison of positions is reflexive. -/
theorem Below.refl (i : Letter T) : Below i i := by
  cases i with
  | node => exact .node
  | recur => exact .recur
  | side A => exact .side (.refl A)

/-- Comparison of positions is transitive. -/
theorem Below.trans {i j k : Letter T} (h : Below i j) (g : Below j k) :
    Below i k := by
  cases h with
  | node => cases g; exact .node
  | recur => cases g; exact .recur
  | side h => cases g with | side g => exact .side (h.trans g)

/-- A matched pair consists of two spine positions or of two side positions. -/
theorem Below.node_iff {i j : Letter T} (h : Below i j) : i = .node ↔ j = .node := by
  cases h <;> simp

/-- Restrict the explicit letters to the specified family of trees. -/
def Uses (C : Set (Set T)) : Set (Letter T) := {q | ∀ S, q = side S → S ∈ C}

private def tree : Letter T → Set T
  | side A => A
  | _ => ∅

/-- Adding the two markers preserves relative better quasi ordering. -/
theorem good {P : Ellentuck → Set (Set T)} (h : Good Embeds P) :
    Good Below (fun X ↦ Uses (P X)) := by
  intro A f hf hp
  obtain ⟨B, hb, hs | hs⟩ := homogeneous A (hf.test (· = node))
  · refine ⟨B, hb, ?_⟩
    rw [hs B le_rfl, hs _ (shift_le B)]
    exact .node
  obtain ⟨C, hc, hr | hr⟩ := homogeneous B (hf.test (· = recur))
  · refine ⟨C, hc.trans hb, ?_⟩
    rw [hr C le_rfl, hr _ (shift_le C)]
    exact .recur
  have he (X) (hx : X ≤ C) : f X = side (tree (f X)) := by
    cases heq : f X with
    | node => exact (hs _ (hx.trans hc) heq).elim
    | recur => exact (hr _ hx heq).elim
    | side _ => rfl
  obtain ⟨X, hx, hm⟩ := h C _ (hf.map tree) fun X hx ↦
    hp X ((hx.trans hc).trans hb) _ (he X hx)
  refine ⟨X, (hx.trans hc).trans hb, ?_⟩
  rw [he X hx, he _ ((shift_le X).trans hx)]
  exact .side hm

end Letter

/-- A countable linearly ordered pattern of path positions and side trees. -/
abbrev Pattern (T : Type) := Word (Letter T)

/-- Domination of path patterns, allowing positions to be skipped. -/
abbrev Matches : Pattern T → Pattern T → Prop := Word.Below Letter.Below

/-- A pattern realizable inside A with recursion markers designating members
of the family S. No requirement of covering all of A is imposed. -/
structure Realization (A : Set T) (S : Set (Set T)) (w : Pattern T) where
  /-- Points assigned to each pattern position. -/
  piece : w.carrier → Set T
  /-- Every piece lies in A. -/
  sub : ∀ i, piece i ⊆ A
  /-- Spine positions are singletons. -/
  node : ∀ i, w.label i = .node → (piece i).Subsingleton ∧ (piece i).Nonempty
  /-- Marker positions designate recursive states. -/
  recur : ∀ i, w.label i = .recur → piece i ∈ S
  /-- The other side positions denote their own labels. -/
  side : ∀ i B, w.label i = .side B → piece i = B
  /-- An earlier node is below every later piece. Earlier side pieces are
  incomparable with every later point. -/
  cross : ∀ ⦃i j⦄, i < j → ∀ x ∈ piece i, ∀ y ∈ piece j,
    (x ≤ y ↔ w.label i = .node) ∧ ¬ y ≤ x

namespace Realization

variable {A : Set T} {S : Set (Set T)} {w : Pattern T}

/-- Distinct positions have disjoint pieces. -/
theorem unique (d : Realization A S w) {i j : w.carrier} {x}
    (hi : x ∈ d.piece i) (hj : x ∈ d.piece j) : i = j := by
  rcases lt_trichotomy i j with h | h | h
  · exact ((d.cross h x hi x hj).2 le_rfl).elim
  · exact h
  · exact ((d.cross h x hj x hi).2 le_rfl).elim

/-- A full decomposition through a particular spine point. -/
def Through (d : Realization A S w) (a : T) : Prop :=
  (∀ x ∈ A, ∃ i, x ∈ d.piece i) ∧ ∃ i, a ∈ d.piece i ∧ w.label i = .node

end Realization

end TopologyByExample.TreeEmbedding
