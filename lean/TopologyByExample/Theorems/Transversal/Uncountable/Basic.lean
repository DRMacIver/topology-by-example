/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.FiniteCutoffs.Tests

/-!
# A simultaneous condition on paths for countable powers

At a common input to countably many continuous maps require each
locally unique output to be safe. A binary tree of tuples then gives
an accumulation statement in the presence of countably many tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.UncountableCutoff

open Paths

/-- A countable list of continuous path maps has a common input at
which every output locally determining the input belongs to S. -/
def Rich (S : Set Path) : Prop :=
  ∀ g : ℕ → Path → Path, (∀ i, Continuous (g i)) →
    ∃ t : Path, ∀ i, (∃ m : ℕ, ∀ u : Path, (∀ j < m, u j = t j) →
      g i u = g i t → u = t) → g i t ∈ S

/-- Closure properties for the sets that can be dealt with by a countable
collection of tests. -/
structure SmallLaw (J : Set (Set (ℕ → Path))) : Prop where
  /-- The empty set takes no tests. -/
  empty : ∅ ∈ J
  /-- The same tests cover a smaller set. -/
  lower : ∀ {A B}, A ⊆ B → B ∈ J → A ∈ J
  /-- Countably many families can be taken together. -/
  unions : ∀ {I : Type} [Countable I] (a : I → Set (ℕ → Path)),
    (∀ i, a i ∈ J) → (⋃ i, a i) ∈ J

/-- Around a tuple fix all unsafe coordinates exactly, but ask only for
prefix agreement on the other coordinates among the first n. -/
def box (S : Set Path) (z : ℕ → Path) (n : ℕ) : Set (ℕ → Path) :=
  {w | ∀ i < n, (∀ j < n, w i j = z i j) ∧ (z i ∉ S → w i = z i)}

/-- Every proper ideal of small sets has a tuple with positive boxes. -/
def PositiveBoxes (S : Set Path) : Prop :=
  ∀ J : Set (Set (ℕ → Path)), SmallLaw J → Set.univ ∉ J →
    ∃ z : ℕ → Path, ∀ n, box S z n ∉ J

end TopologyByExample.Alpha.Transversal.UncountableCutoff
