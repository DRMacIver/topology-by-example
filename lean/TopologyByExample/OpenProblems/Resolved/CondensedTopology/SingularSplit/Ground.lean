/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Memory

/-!
# Automorphisms of a memory structure

The two permutations need only be in the model when restricted to a countable
set in the corresponding sort. We ask the same for the inverse permutations.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Memory

open Forcing Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- An automorphism whose countable restrictions in both directions belong to the model. -/
structure Aut (D : Memory V) where
  /-- The index permutation. -/
  i : Equiv.Perm ZFSet.{u}
  /-- The label permutation. -/
  b : Equiv.Perm ZFSet.{u}
  /-- The index sort is invariant. -/
  i_mem : ∀ x, i x ∈ D.I ↔ x ∈ D.I
  /-- The label sort is invariant. -/
  b_mem : ∀ a, b a ∈ D.L ↔ a ∈ D.L
  /-- The memory relation is invariant. -/
  rem : ∀ {x y}, x ∈ D.I → y ∈ D.I → (D.rem (i x) (i y) ↔ D.rem x y)
  /-- Incidence is invariant. -/
  label : ∀ {x a}, x ∈ D.I → a ∈ D.L → (D.label (i x) (b a) ↔ D.label x a)
  /-- Countable restrictions of the index permutation are internal. -/
  i_graph : ∀ {s}, s ∈ V → s ⊆ D.I → IsCountableIn V s →
    ∃ g ∈ V, ZFSet.IsFunc s D.I g ∧ ∀ x ∈ s, apply g x = i x
  /-- Countable restrictions of the label permutation are internal. -/
  b_graph : ∀ {s}, s ∈ V → s ⊆ D.L → IsCountableIn V s →
    ∃ g ∈ V, ZFSet.IsFunc s D.L g ∧ ∀ x ∈ s, apply g x = b x
  /-- Countable restrictions of the inverse index permutation are internal. -/
  i_symm_graph : ∀ {s}, s ∈ V → s ⊆ D.I → IsCountableIn V s →
    ∃ g ∈ V, ZFSet.IsFunc s D.I g ∧ ∀ x ∈ s, apply g x = i.symm x
  /-- Countable restrictions of the inverse label permutation are internal. -/
  b_symm_graph : ∀ {s}, s ∈ V → s ⊆ D.L → IsCountableIn V s →
    ∃ g ∈ V, ZFSet.IsFunc s D.L g ∧ ∀ x ∈ s, apply g x = b.symm x

variable {D : Memory V}

/-- Reverse both permutations. -/
def Aut.symm (e : Aut D) : Aut D where
  i := e.i.symm
  b := e.b.symm
  i_mem x := by simpa using (e.i_mem (e.i.symm x)).symm
  b_mem a := by simpa using (e.b_mem (e.b.symm a)).symm
  rem hx hy := by
    have hi {x} (h : x ∈ D.I) : e.i.symm x ∈ D.I :=
      (e.i_mem _).mp (by simpa using h)
    simpa using (e.rem (hi hx) (hi hy)).symm
  label hx ha := by
    have hi {x} (h : x ∈ D.I) : e.i.symm x ∈ D.I :=
      (e.i_mem _).mp (by simpa using h)
    have hb {a} (h : a ∈ D.L) : e.b.symm a ∈ D.L :=
      (e.b_mem _).mp (by simpa using h)
    simpa using (e.label (hi hx) (hb ha)).symm
  i_graph := e.i_symm_graph
  b_graph := e.b_symm_graph
  i_symm_graph := e.i_graph
  b_symm_graph := e.b_graph

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Memory
