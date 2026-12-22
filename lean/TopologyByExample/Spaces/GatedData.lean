/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeafBundle016
public import TopologyByExample.Theorems.TinyBundle012
public import TopologyByExample.Theorems.TinyBundle045
public import TopologyByExample.Theorems.TinyBundle047
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Interval constraints with auxiliary coordinates

Each gate may be suppressed by moving auxiliary coordinates. A finite set of
constraints can be treated simultaneously while protecting any prescribed
finite set of auxiliary coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample.Gated

/-- A family of continuous real coordinates, indexed by the continuum, separates points. -/
def Small (X : Type) [TopologicalSpace X] : Prop :=
  ∃ f : ℝ → C(X, I), ∀ x y, (∀ i, f i x = f i y) → x = y

/-- A family of gates for the terms of a family of sequence tests. -/
structure Gates (J : Type) where
  /-- Multiplier for each constraint. -/
  g : J → ℕ → C((ℕ → I), I)
  /-- Move to an open region suppressing a tail without strengthening any constraint. -/
  escape : ∀ (F : Finset J) (K : Finset ℕ),
    ∃ (move : C((ℕ → I), ℕ → I)) (O : Set (ℕ → I)) (N : ℕ),
      IsOpen O ∧ (∀ s, move s ∈ O) ∧ (∀ s, ∀ i ∈ K, move s i = s i) ∧
      (∀ s ∈ O, ∀ j ∈ F, ∀ n ≥ N, g j n s = 0) ∧
      (∀ s t, (∀ i, t i ∈ uIcc (s i) (move s i)) →
        ∀ j ∈ F, ∀ n, g j n t ≤ g j n s)

/-- Continuous lower and upper restrictions on each new coordinate. -/
structure Tests (X J : Type) [TopologicalSpace X] where
  /-- Gate multipliers. -/
  G : Gates J
  /-- Lower bound before multiplication by a gate. -/
  lo : J → ℕ → C(X, I)
  /-- Lower bound on the complementary coordinate before multiplication. -/
  hi : J → ℕ → C(X, I)
  /-- Bounds at distinct terms must also be compatible. -/
  compat : ∀ j n m x, (lo j n x : ℝ) + (hi j m x : ℝ) ≤ 1

namespace Tests

variable {X J : Type} [TopologicalSpace X] (T : Tests X J)

/-- All simultaneous constraints on one coordinate. -/
def allowed (x : X) (s : ℕ → I) (j : J) (z : I) : Prop :=
  ∀ n, (T.lo j n x : ℝ) * (T.G.g j n s : ℝ) ≤ z ∧
    (T.hi j n x : ℝ) * (T.G.g j n s : ℝ) ≤ 1 - (z : ℝ)

/-- The space obtained by enforcing all tests. -/
abbrev space := ↥{p : (X × (ℕ → I)) × (J → I) | ∀ j, T.allowed p.1.1 p.1.2 j (p.2 j)}

end Tests
end TopologyByExample.Gated
