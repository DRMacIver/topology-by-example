/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Data.Fintype.Pi

/-!
# Coding branches by sequences in one countable set

A label is a finite binary word together with a binary colouring of all words of
the same length. A sequence of labels represents one node of a binary tree. For
each cut in the tree there are two ways to read a branch. Up to the cut, inspect
the successive words to recover the bit at each node. Above it, inspect the
successive colourings to recover the bit at the cut.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Filter

namespace TopologyByExample.ExtremalTree

/-- A binary word of length `n`. -/
abbrev Word (n : ℕ) := Fin n → Bool

/-- The initial word of length `n`. -/
def initial (a : ℕ → Bool) (n : ℕ) : Word n := fun i ↦ a i

/-- One binary colouring of the words at each length. -/
abbrev Reader := ∀ n, Word n → Bool

/-- A word and a binary colouring at its length. -/
abbrev Label := Σ n : ℕ, Word n × (Word n → Bool)

variable {I : Type} [LinearOrder I]

/-- Labels for nodes of a binary tree indexed by `I`, with tests on either side of each cut. -/
structure Coding (I : Type) [LinearOrder I] where
  /-- The sequence at a node. -/
  node : (I → Bool) → I → ℕ → Label
  /-- A node depends only on the strict initial segment of its branch. -/
  agree : ∀ f g i, (∀ j < i, f j = g j) → node f i = node g i
  /-- A test for the bit at each node up to the cut. -/
  before : (I → Bool) → I → Label → Bool
  /-- A test for the bit at the cut on all later nodes. -/
  after : I → Label → Bool
  /-- Each test on an initial segment eventually gives the right bit at each node. -/
  before_eq : ∀ f i j, j ≤ i → ∀ᶠ n in atTop, before f i (node f j n) = f j
  /-- On a later node the test for the bit at the cut is eventually correct. -/
  after_eq : ∀ f i j, i < j → ∀ᶠ n in atTop, after i (node f j n) = f i

/-- Code the level by a word and the strict initial segment by a colouring. The hypothesis
requires only that arbitrary binary functions on each initial segment can be read eventually
correctly from the words at each level. -/
theorem coding_of_readers (e : I → ℕ → Bool)
    (h : ∀ (i : I) (f : I → Bool), ∃ r : Reader,
      ∀ j ≤ i, ∀ᶠ n in atTop, r n (initial (e j) n) = f j) : Nonempty (Coding I) := by
  choose read hr using h
  let cut (f : I → Bool) (i j : I) := if j < i then f j else false
  refine ⟨⟨fun f i n ↦ ⟨n, initial (e i) n, read i (cut f i) n⟩, ?_,
    fun f i t ↦ read i f t.1 t.2.1, fun i t ↦ t.2.2 (initial (e i) t.1),
    fun f i ↦ hr i f, ?_⟩⟩
  · intro f g i hfg
    have he : cut f i = cut g i := by
      funext j
      unfold cut
      split
      · exact hfg j ‹_›
      · rfl
    rw [he]
  · intro f i j hj
    have hc : cut f j i = f i := ite_eq_left hj
    exact hc ▸ hr j (cut f j) i hj.le

end TopologyByExample.ExtremalTree
