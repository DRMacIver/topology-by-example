/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRowIdeals
public import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Overlap conditions for α₁.₅

For each point of an array, record the rows containing that point.
A row bound constrains the sizes of these incidence sets. Compact
incidence asks that all their limits still be finite.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha

variable {X : Type*}

/-- Each point in row n occurs in at most g(n) rows in total. -/
def RowBound (g : ℕ → ℕ) (s : ℕ → Set X) : Prop :=
  ∀ n, ∀ z ∈ s n, ∀ I : Finset ℕ, (∀ i ∈ I, z ∈ s i) → I.card ≤ g n

/-- Every ultrafilter belongs to the closures in the discrete Stone–Čech
compactification of at most finitely many rows. -/
def CompactIncidence (s : ℕ → Set X) : Prop :=
  ∀ u : Ultrafilter X, {n | s n ∈ u}.Finite

/-- Each point belongs to only finitely many rows. -/
def PointFinite (s : ℕ → Set X) : Prop :=
  ∀ z, {n | z ∈ s n}.Finite

/-- The cofinite selection requirement on the indicated arrays. -/
def HalfFor [TopologicalSpace X] (x : X) (P : (ℕ → Set X) → Prop) : Prop :=
  ∀ s, Rows x s → P s → ∃ A, Converges x A ∧ {n | (s n \ A).Finite}.Infinite

variable {s : ℕ → Set X} {g : ℕ → ℕ}

/-- Lowering the bound restricts the eligible arrays. -/
theorem RowBound.mono {h : ℕ → ℕ} (hs : RowBound g s) (hle : g ≤ h) : RowBound h s :=
  fun n z hz I hi ↦ (hs n z hz I hi).trans (hle n)

/-- Compact incidence implies point-finiteness. -/
theorem CompactIncidence.pointFinite (h : CompactIncidence s) : PointFinite s :=
  fun z ↦ h (pure z)

variable [TopologicalSpace X] {x : X}

/-- Restricting the family of arrays preserves the selection requirement. -/
theorem HalfFor.mono {P Q : (ℕ → Set X) → Prop} (h : HalfFor x P) (le : Q ≤ P) :
    HalfFor x Q :=
  fun s hs hq ↦ h s hs (le _ hq)

end TopologyByExample.Alpha
