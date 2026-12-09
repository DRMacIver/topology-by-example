/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Clopen
public import Mathlib.NumberTheory.Real.Irrational

/-!
# The data used in the non-orderability argument of Nikiel, Purisch and Treybig

`TopologyByExample.NikielPurischTreybig.NptData X` packages exactly the features of a space `X`
that the proof of non-orderability in J. Nikiel, S. Purisch, L. B. Treybig, *Separable
zero-dimensional spaces which are continuous images of ordered compacta*, Houston J. Math. 24
(1998), no. 1, 45–56, Theorem 4.2, uses: a closed set `Y` whose complement is a countable set of
isolated points, a projection `proj` to the reals, the clopen "cuts" `K p` at irrational
`p ∈ (0, 1)`, and the map `γ` sending an isolated point over the rational `q` to the unique point
of `Y` over `q`.

Separating these data from the concrete space lets the order-theoretic argument be stated for any
space carrying them.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.NikielPurischTreybig

/-- The data of the Nikiel–Purisch–Treybig example used in its non-orderability proof. -/
structure NptData (X : Type*) [TopologicalSpace X] where
  /-- The non-isolated part (a copy of `[0, 1] × {0} ∪ P × {1}`). -/
  Y : Set X
  isClosed_Y : IsClosed Y
  isOpen_singleton : ∀ x ∉ Y, IsOpen ({x} : Set X)
  countable_compl : Yᶜ.Countable
  /-- The first coordinate. -/
  proj : X → ℝ
  /-- The cut at `p`: the points lying below `p`. -/
  K : ℝ → Set X
  isClopen_K : ∀ p, Irrational p → 0 < p → p < 1 → IsClopen (K p)
  mem_K_of_lt : ∀ p, Irrational p → 0 < p → p < 1 → ∀ y ∈ Y, proj y < p → y ∈ K p
  not_mem_K_of_gt : ∀ p, Irrational p → 0 < p → p < 1 → ∀ y ∈ Y, p < proj y → y ∉ K p
  mem_K_iff : ∀ p, Irrational p → 0 < p → p < 1 → ∀ x ∉ Y, (x ∈ K p ↔ proj x < p)
  injOn_proj : Set.InjOn proj Yᶜ
  proj_compl_rat : ∀ x ∉ Y, ∃ q : ℚ, proj x = q
  exists_compl : ∀ q : ℚ, 0 < (q : ℝ) → (q : ℝ) < 1 → ∃ x ∉ Y, proj x = q
  /-- The point of `Y` over the same rational as an isolated point. -/
  γ : X → X
  γ_mem : ∀ x ∉ Y, γ x ∈ Y
  proj_γ : ∀ x ∉ Y, proj (γ x) = proj x
  eq_γ : ∀ x ∉ Y, ∀ y ∈ Y, proj y = proj x → y = γ x
  two_points : ∃ a ∈ Y, ∃ b ∈ Y, a ≠ b

end TopologyByExample.NikielPurischTreybig
