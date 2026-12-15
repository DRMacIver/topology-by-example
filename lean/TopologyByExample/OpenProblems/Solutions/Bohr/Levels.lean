/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.Bohr.Layers
public import Mathlib.Basic.Real.Basic

/-!
# Prefix graphs and their exceptional centres

These definitions use the conventions of Section 6 of *A Bohr recurrent
set of integers with a finitely colorable distance graph*, Hexagon
2612.01885v1 (Ryan Alweiss, submitting contributor), with zero-based axis
indices. All graphs live on the full product. Steps in an interval of
axes leave every coordinate outside the interval fixed.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.Bohr

variable {n : ℕ} {V : Fin n → Type} [∀ i, AddCommGroup (V i)]

/-- An oriented step in an axis belonging to the half-open interval [a,b). -/
@[expose] public def IntervalEdge (B : ∀ i, Finset (V i)) (a b : ℕ)
    (v w : (i : Fin n) → V i) : Prop :=
  ∃ i : Fin n, a ≤ i.val ∧ i.val < b ∧ ∃ s ∈ B i, w = v + Pi.single i s

/-- A small value on a nearby intermediate block, leaving the prefix fixed. -/
@[expose] public def Center (B : ∀ i, Finset (V i))
    (F : Fin n → ((i : Fin n) → V i) → ℝ) (R : ℝ) (k : Fin n)
    (u : (i : Fin n) → V i) : Prop :=
  ∃ i : Fin n, k.val ≤ i.val + 1 ∧ ∃ z, Reach (IntervalEdge B k.val (i.val + 1)) n u z ∧
    |F i z| < (n : ℝ) * R

/-- Join centres whose closed prefix balls of radius n touch or are adjacent. -/
@[expose] public def Aux (B : ∀ i, Finset (V i))
    (F : Fin n → ((i : Fin n) → V i) → ℝ) (R : ℝ) (k : Fin n)
    (u v : (i : Fin n) → V i) : Prop :=
  Center B F R k u ∧ Center B F R k v ∧ Reach (IntervalEdge B 0 k.val) (2 * n + 1) u v

end TopologyByExample.OpenProblems.Solutions.Bohr
