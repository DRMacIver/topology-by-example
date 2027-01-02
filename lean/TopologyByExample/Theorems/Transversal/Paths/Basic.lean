/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle051
public import Mathlib.Topology.MetricSpace.PiNat

/-!
# Two convergence tests on a binary tree in ZFC

The first test excludes accumulation at paths of finite support.
The second allows accumulation at an infinite-support path only
if the path codes a scale member, and bounds heights nearby by
the value of that scale member at the length of the word.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.Paths

open CardinalCharacteristics

/-- Infinite binary paths. -/
abbrev Path := ℕ → Bool

/-- Finite binary words. -/
abbrev Word := Σ n : ℕ, Fin n → Bool

/-- The grid of words and heights. -/
abbrev D := Word × ℕ

/-- Extend a word by zeroes. -/
def extend (p : Word) (n : ℕ) : Bool := if h : n < p.1 then p.2 ⟨n, h⟩ else false

/-- The prefix of length `n`. -/
def word (z : Path) (n : ℕ) : Word := ⟨n, fun j ↦ z j⟩

/-- The words extending the prefix of `z` of length `n`, at all heights. -/
def cone (z : Path) (n : ℕ) : Set D :=
  {d | n ≤ d.1.1 ∧ ∀ j < n, extend d.1 j = z j}

/-- The fibre over a word. -/
def fibre (p : Word) : Set D := {d | d.1 = p}

/-- An unbounded family strictly increasing modulo finite. -/
structure Scale (f : BoundingIndex → ℕ → ℕ) : Prop where
  /-- Every term is strictly increasing. -/
  strict : ∀ i, StrictMono (f i)
  /-- Reserve the all-ones path. -/
  pos : ∀ i, 0 < f i 0
  /-- Later functions eventually strictly dominate earlier functions. -/
  increasing : ∀ i j, i < j → ∀ᶠ n in atTop, f i n < f j n
  /-- No single function dominates the family. -/
  unbounded : IsUnbounded (range f)

/-- Code a scale member by its range. -/
noncomputable def code (f : BoundingIndex → ℕ → ℕ) (i : BoundingIndex) : Path :=
  ScaleSets.rangeCode (f i)

/-- Exclude accumulation at every path in the given set. -/
def Avoids (S : Set Path) (A : Set D) : Prop := ∀ z ∈ S, ∃ n, Disjoint A (cone z n)

/-- Exclude accumulation at paths of finite support. -/
def Confined (A : Set D) : Prop := Avoids ScaleSets.finiteSupport A

/-- At paths of infinite support, require a scale code and a height bound. -/
def Bounded (f : BoundingIndex → ℕ → ℕ) (A : Set D) : Prop :=
  Avoids (ScaleSets.finiteSupport ∪ range (code f))ᶜ A ∧
    ∀ i, ∃ n, ∀ d ∈ A, d ∈ cone (code f i) n → d.2 ≤ f i d.1.1

end TopologyByExample.Alpha.Transversal.Paths
