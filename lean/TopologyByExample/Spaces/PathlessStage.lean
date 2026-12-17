/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcLikeStages
public import TopologyByExample.Theorems.LeafBundle033
public import TopologyByExample.Theorems.SparseTwin017
public import TopologyByExample.Theorems.TinyBundle012
public import TopologyByExample.Theorems.TinyBundle043
public import TopologyByExample.Theorems.TinyBundle045
public import TopologyByExample.Theorems.TinyBundle047
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Analysis.Complex.Circle
public import Mathlib.Topology.UnitInterval

/-!
# Stages in a construction suppressing paths

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample.Pathless

/-- A separable, first countable, locally connected continuum. -/
structure Stage where
  /-- Underlying space. -/
  carrier : Type
  [top : TopologicalSpace carrier]
  [comp : CompactSpace carrier]
  [haus : T2Space carrier]
  [conn : ConnectedSpace carrier]
  [loc : LocallyConnectedSpace carrier]
  [first : FirstCountableTopology carrier]
  [sep : SeparableSpace carrier]
  [nt : Nontrivial carrier]

attribute [instance] Stage.top Stage.comp Stage.haus Stage.conn Stage.loc Stage.first Stage.sep
  Stage.nt

instance : CoeSort Stage Type := ⟨Stage.carrier⟩

/-- Monotone surjection collapsing paths. -/
structure Step (X Y : Stage) where
  /-- Bonding map. -/
  f : C(Y, X)
  /-- Surjectivity. -/
  onto : Function.Surjective f
  /-- Monotonicity. -/
  mono : HasConnectedFibers f
  /-- Every path projects to a point. -/
  kill : ∀ γ : C(I, Y), ∀ s t, f (γ s) = f (γ t)

/-- A resolution of a point by an interval. -/
structure Split {Y : Type} [TopologicalSpace Y] (a : Y) where
  /-- Graph with a single interval fiber. -/
  R : Set (Y × ℝ)
  /-- Closed graph. -/
  closed : IsClosed R
  /-- The exceptional fiber. -/
  full : ∀ z, (a, z) ∈ R ↔ z ∈ Icc (-1 : ℝ) 1
  /-- Other fibers are singletons in the same interval. -/
  single : ∀ y, y ≠ a → ∃ z ∈ Icc (-1 : ℝ) 1, ∀ u, (y, u) ∈ R ↔ u = z
  /-- Local connectedness of the resolution. -/
  loc : LocallyConnectedSpace R

end TopologyByExample.Pathless
