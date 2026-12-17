/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcLikeStages
public import TopologyByExample.Theorems.SparseTwin017
public import TopologyByExample.Theorems.TinyBundle012
public import TopologyByExample.Theorems.TinyBundle045
public import TopologyByExample.Theorems.TinyBundle047
public import Mathlib.Topology.UnitInterval
public import Mathlib.Analysis.Real.Cardinality

/-!
# Stages for suppressing convergent sequences

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample.Gated

/-- A compact connected locally connected Hausdorff space of weight at most the continuum. -/
structure Stage where
  /-- Underlying space. -/
  carrier : Type
  [top : TopologicalSpace carrier]
  [comp : CompactSpace carrier]
  [haus : T2Space carrier]
  [conn : ConnectedSpace carrier]
  [loc : LocallyConnectedSpace carrier]
  /-- Separating family. -/
  sep : ℝ → C(carrier, I)
  /-- Distinct points differ on some coordinate. -/
  inj : Function.Injective (fun x ↦ fun i ↦ sep i x)

attribute [instance] Stage.top Stage.comp Stage.haus Stage.conn Stage.loc

instance : CoeSort Stage Type := ⟨Stage.carrier⟩

/-- A monotone surjection killing all nontrivial projected convergent sequences. -/
structure Step (X Y : Stage) where
  /-- Bonding map. -/
  f : C(Y, X)
  /-- Surjectivity. -/
  onto : Function.Surjective f
  /-- Monotonicity. -/
  mono : HasConnectedFibers f
  /-- Images of convergent sequences are eventually constant. -/
  kill : ∀ (v : ℕ → Y) (y : Y), Tendsto v atTop (𝓝 y) → ∀ᶠ n in atTop, f (v n) = f y
  /-- Whenever the projected terms are distinct, one can pass to a subsequence
  on which all binary colourings arise from continuous functions. -/
  colour : ∀ v : ℕ → Y, Function.Injective (fun n ↦ f (v n)) →
    ∃ k : ℕ → ℕ, Function.Injective k ∧ ∀ S : Set ℕ, ∃ g : C(Y, I),
      ∀ n, (n ∈ S → g (v (k n)) = 1) ∧ (n ∉ S → g (v (k n)) = 0)
  /-- Preimages of locally connected subspaces remain locally connected. -/
  loc_preimage : ∀ S : Set X, LocallyConnectedSpace S → LocallyConnectedSpace ↥(f ⁻¹' S)

/-- Parametrising each new layer using independent real coordinates. -/
structure Param {X Y : Stage} (b : Step X Y) where
  /-- Lift from arbitrary parameters. -/
  lift : X × (ℝ → I) → Y
  /-- The specified base point is preserved. -/
  proj : ∀ p, b.f (lift p) = p.1
  /-- Each nonempty open set can be reached by a nonempty open set of parameters. -/
  dense : ∀ U : Set Y, IsOpen U → U.Nonempty → (interior (lift ⁻¹' U)).Nonempty

end TopologyByExample.Gated
