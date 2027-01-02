/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaGameHistory
public import Mathlib.Order.Filter.AtTopBot.Basic

/-!
# A tree of labels for convergence tests

On each branch one test contains every label. In the other direction,
every test misses all but finitely many successor subtrees at each node.
These combinatorial conditions do not involve a topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter

namespace TopologyByExample.Alpha.Obstruction

open Games

/-- A node together with the index of an outgoing edge. -/
abbrev Edge := List ℕ × ℕ

variable {X P : Type*}

/-- A test captures each branch but can explore only finitely many
successors at each node. The sequence f enumerates the support. -/
structure Scheme (f : ℕ → X) (B : P → Set X) where
  /-- Set containing all the labels in the corresponding subtree. -/
  region : List ℕ → Set X
  /-- Index of the point labelling an edge, including the edge into a subtree. -/
  index : Edge → ℕ
  /-- Subtree inclusion. -/
  sub : ∀ v n, region (n :: v) ⊆ region v
  /-- The child region contains its label. -/
  mem : ∀ v n, f (index (v, n)) ∈ region (n :: v)
  /-- At each node a test can reach only finitely many children. -/
  avoid : ∀ v p, ∀ᶠ n in atTop, Disjoint (region (n :: v)) (B p)
  /-- Every branch lies in one test. -/
  branch : ∀ a : ℕ → ℕ, ∃ p, ∀ n, f (index (past a n, a n)) ∈ B p

variable {f : ℕ → X} {B : P → Set X}

/-- Read the point attached to an edge. -/
def Scheme.label (T : Scheme f B) : Edge → X := f ∘ T.index

end TopologyByExample.Alpha.Obstruction
