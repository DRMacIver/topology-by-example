/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Basic

/-!
# Cyclic links in an order complex

The link of a vertex in the order complex consists of chains of other vertices
comparable with it. A cyclic enumeration of its comparability graph of length at
least four ensures that the link has no triangles.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.CWSurfaceCharts

/-- The successor in a cyclic enumeration. -/
def nextVertex {n : ℕ} (i : Fin n) : Fin n :=
  ⟨(i.val + 1) % n, Nat.mod_lt _ (Nat.zero_lt_of_lt i.isLt)⟩

/-- The vertices comparable to `v`, excluding `v`, form a cycle in the given order. -/
def Cycle {P : Type} [PartialOrder P] (v : P) {n : ℕ} (f : Fin n → P) : Prop :=
  4 ≤ n ∧ Function.Injective f ∧
    (∀ x, (∃ i, f i = x) ↔ x ≠ v ∧ (x ≤ v ∨ v ≤ x)) ∧
    (∀ i j, (f i ≤ f j ∨ f j ≤ f i) ↔ i = j ∨ nextVertex i = j ∨ nextVertex j = i)

end TopologyByExample.CWSurfaceCharts
