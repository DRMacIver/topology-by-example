/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.OKUltrafilters

/-!
# Simon systems of ultrafilters

A tree of ultrafilters on `ℕ` indexed by finite sequences, with the combinatorial properties
that Simon's construction provides.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2150

open LinkedFilters

/-- The data and properties of Simon's tree of ultrafilters: ultrafilters `x φ` on `ℕ`
indexed by finite sequences, separated level by level by the sets `A φ`, each `x φ` the
`y φ`-limit of its children `x (φ ++ [j])`, the `y φ` free OK ultrafilters, together with the
OK-type property `ok4` and the retraction-killing property `kill5`. -/
structure SimonSystem where
  /-- The points of the countable set. -/
  x : List ℕ → Ultrafilter ℕ
  /-- The ultrafilters on the indices of the children. -/
  y : List ℕ → Ultrafilter ℕ
  /-- The separating sets. -/
  A : List ℕ → Set ℕ
  /-- Each point contains its separating set. -/
  mem_A : ∀ φ, A φ ∈ x φ
  /-- Separating sets of children are nested in that of the parent. -/
  A_child : ∀ φ j, A (φ ++ [j]) ⊆ A φ
  /-- Separating sets of distinct sequences of equal length are disjoint. -/
  A_disjoint : ∀ φ ψ, φ.length = ψ.length → φ ≠ ψ → Disjoint (A φ) (A ψ)
  /-- Each point is the `y φ`-limit of its children. -/
  lim : ∀ φ F, F ∈ x φ → {j | F ∈ x (φ ++ [j])} ∈ y φ
  /-- The index ultrafilters are free. -/
  y_free : ∀ φ, (y φ : Filter ℕ) ≤ cofinite
  /-- The index ultrafilters are continuum-OK. -/
  y_ok : ∀ φ, IsOKUltrafilter LinkedMatrix.Index (y φ)
  /-- Simon's property (4), in the form used here. -/
  ok4 : ∀ (n0 : ℕ) (U : ℕ → Set ℕ), (∀ χ : List ℕ, χ.length < n0 → U 0 ∉ x χ) →
    (∀ (χ : List ℕ) (i k : ℕ), χ.length = n0 + i → i < k → U i ∈ x χ → U k ∈ x χ) →
    ∃ V : LinkedMatrix.Index → Set ℕ, (∀ χ, (∀ k, U k ∈ x χ) → ∀ α, V α ∈ x χ) ∧
      ∀ E : Finset LinkedMatrix.Index, E.Nonempty →
        (finiteIntersection V E \ decreasingSequence U E.card).Finite
  /-- Simon's property (5): every map into the tree misses most children somewhere. -/
  kill5 : ∀ g : ℕ → List ℕ, ∃ (T : Set ℕ) (n1 : ℕ), (∃ ψ, T ∈ x ψ) ∧
    ∀ φ : List ℕ, n1 ≤ φ.length → {j | φ ++ [j] ∉ g '' T} ∈ y φ

end TopologyByExample.OpenProblems.Solutions.TbeOp2150
