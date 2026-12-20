/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Basic
public import Mathlib.Data.Finset.Lattice.Basic
public import Mathlib.Data.Set.Finite.Basic
import Mathlib.Tactic.TypeStar

/-!
# The Reznichenko property

A closure point outside a set admits disjoint finite selections from that set,
with each neighbourhood meeting all but finitely many selections.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

/-- The Reznichenko property, also called the weak Fréchet–Urysohn property. -/
def ReznichenkoSpace (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (A : Set X) (x : X), x ∈ closure A → x ∉ A →
    ∃ F : ℕ → Finset X, (∀ n, (F n : Set X) ⊆ A) ∧
      Pairwise (fun i j ↦ Disjoint (F i) (F j)) ∧
      ∀ U : Set X, IsOpen U → x ∈ U → {n : ℕ | (F n : Set X) ∩ U = ∅}.Finite

end TopologyByExample
