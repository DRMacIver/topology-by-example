/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Homotopy.Equiv
public import Mathlib.Topology.AlexandrovDiscrete

/-!
# Structural requirements on the base of the common-property cube

The base carries a countable dense set of points for attaching rows.
Two of these points are distinguished. A point outside this dense set
either has no strict successor or lies below two incomparable points
that each start an infinite specialization chain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology ContinuousMap

namespace TopologyByExample.CoreBase

/-- A point starts an infinite sequence of strict specialization steps. -/
def Live {X : Type*} [TopologicalSpace X] (x : X) : Prop :=
  ∃ f : ℕ → X, f 0 = x ∧ ∀ i, f i ⤳ f (i + 1) ∧ f i ≠ f (i + 1)

/-- A point lies below two incomparable live points. -/
def Rich {X : Type*} [TopologicalSpace X] (x : X) : Prop :=
  ∃ y z : X, x ⤳ y ∧ x ⤳ z ∧ ¬(y ⤳ z) ∧ ¬(z ⤳ y) ∧ Live y ∧ Live z

/-- Base with the given homotopy type and choices of pseudocompactness,
cozero complementation, cut point and activity of the rows. -/
structure Data (F : Type) [TopologicalSpace F] (P C Q N : Bool) where
  /-- The underlying set. -/
  B : Type
  /-- Topology on the base. -/
  [top : TopologicalSpace B]
  /-- Separation of points by open sets. -/
  [t0 : T0Space B]
  /-- The base is connected and nonempty. -/
  [connected : ConnectedSpace B]
  /-- The base has a countable basis. -/
  [second : SecondCountableTopology B]
  /-- The base is a countable union of compact subspaces. -/
  [sigma : SigmaCompactSpace B]
  /-- The base is a countable union of zero-dimensional subspaces. -/
  [dim : CountableDimensionalSpace B]
  /-- Homotopy type of the base. -/
  homotopy : Nonempty (B ≃ₕ F)
  /-- The cozero property. -/
  cozero : CozeroComplementedSpace B ↔ C = true
  /-- Pseudocompactness. -/
  pseudo : PseudocompactSpace B ↔ P = true
  /-- Points at which to attach rows. -/
  D : Set B
  /-- There are countably many attachment points. -/
  countable : D.Countable
  /-- The attachment points are dense. -/
  dense : Dense D
  /-- The first distinguished point. -/
  p : D
  /-- The second distinguished point. -/
  q : D
  /-- The first does not specialize to the second. -/
  not_pq : ¬(p.val ⤳ q.val)
  /-- The second does not specialize to the first. -/
  not_qp : ¬(q.val ⤳ p.val)
  /-- All points above the first distinguished point belong to D. -/
  above_p : ∀ x, p.val ⤳ x → x ∈ D
  /-- All points above the second distinguished point belong to D. -/
  above_q : ∀ x, q.val ⤳ x → x ∈ D
  /-- The pointwise stabilizer of D is trivial. -/
  rigid : ∀ e : B ≃ₜ B, (∀ x ∈ D, e x = x) → e = Homeomorph.refl B
  /-- Points off D have no strict successors or are rich. -/
  off : ∀ x ∉ D, (∀ y, x ⤳ y → x = y) ∨ Rich x
  /-- A cut point away from the attachment set when requested. -/
  cut : Q = true → ∃ x ∉ D, ¬ IsPreconnected ({x}ᶜ : Set B)
  /-- Otherwise punctures are dense and connected. -/
  puncture : Q = false → ∀ x, IsPreconnected ({x}ᶜ : Set B) ∧ Dense ({x}ᶜ : Set B)
  /-- The points whose neighbourhoods must contain a tail of rows. -/
  Active : Set D
  /-- All rows are active in the nowhere locally compact case. -/
  active_all : N = true → Active = univ
  /-- Otherwise an open set in a compact subspace misses the active points. -/
  inactive : N = false → ∃ K U : Set B, IsCompact K ∧ IsOpen U ∧ U.Nonempty ∧ U ⊆ K ∧
    ∀ d : D, d.val ∈ U → d ∉ Active
  /-- Some open part has infinitely many active points in each nonempty open subset. -/
  active_many : ∃ U : Set B, IsOpen U ∧ U.Nonempty ∧ ∀ V : Set B, IsOpen V → V.Nonempty →
    V ⊆ U → {d : D | d.val ∈ V ∧ d ∈ Active}.Infinite

attribute [instance] Data.top Data.t0 Data.connected Data.second Data.sigma Data.dim

end TopologyByExample.CoreBase
