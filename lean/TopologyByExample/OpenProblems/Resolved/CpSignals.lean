/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import Mathlib.Topology.NatEmbedding
import Mathlib.Topology.UrysohnsLemma

/-!
# Sample sites for pointwise function spaces

Separate two accumulation points of a countable set. Use one side for
the control points and the other side to tie pairs of samples without
disturbing finitely many prescribed values.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology Function

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.CpSignals

/-- List the two sample arrays together. -/
def dispatch {X : Type} (a b : ℕ → ℕ → X) :
    (ℕ × ℕ) ⊕ (ℕ × ℕ) → X :=
  Sum.elim (Function.uncurry a) (Function.uncurry b)

/-- Sample points allowing locally constant tails while preserving a finite test. -/
structure Sites (X : Type) [TopologicalSpace X] where
  /-- First endpoint of each pair. -/
  a : ℕ → ℕ → X
  /-- Second endpoint of each pair. -/
  b : ℕ → ℕ → X
  /-- One control per row. -/
  z : ℕ → X
  /-- The controls are distinct. -/
  z_inj : Injective z
  /-- A control cluster point outside the control sequence. -/
  acc : ∃ x, x ∈ closure (range z) ∧ x ∉ range z
  /-- Separate sample and control points by a continuous function. -/
  cut : ∃ c : X → ℝ, Continuous c ∧ (∀ n i, c (a n i) = 0 ∧ c (b n i) = 0) ∧ ∀ n, c (z n) = 1
  /-- The sampled points are distinct. -/
  inj : Function.Injective (dispatch a b)
  /-- They have pairwise disjoint open neighborhoods. -/
  sep : ∃ U : X → Set X, (∀ x ∈ Set.range (dispatch a b),
    IsOpen (U x) ∧ x ∈ U x ∧ ∀ n, z n ∉ U x) ∧
    (Set.range (dispatch a b)).PairwiseDisjoint U
  /-- Each finite restriction admits an extension tying a pair on every late row. -/
  flat : ∀ (F : Set X), F.Finite → ∀ f : CpSpace X, ∃ u : CpSpace X,
    Set.EqOn u.val f.val F ∧ ∀ᶠ n in Filter.atTop, ∃ i ≤ n, u.val (a n i) = u.val (b n i)

end TopologyByExample.OpenProblems.Resolved.CpSignals
