/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Bases

/-!
# Quasi-metrics and convergent play

Distances can vanish in one direction between distinct points. Completeness
uses forward Cauchy sequences and requires convergence in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample

/-- A compatible quasi-metric with the two-sided separation axiom. -/
structure CompatibleQuasiMetric (X : Type*) [TopologicalSpace X] where
  /-- Directed distance. -/
  d : X → X → ℝ
  nonneg : ∀ x y, 0 ≤ d x y
  self : ∀ x, d x x = 0
  sep : ∀ x y, d x y = 0 → d y x = 0 → x = y
  triangle : ∀ x y z, d x z ≤ d x y + d y z
  basis : ∀ x, (𝓝 x).HasBasis (fun ε : ℝ ↦ 0 < ε) (fun ε ↦ {y | d x y < ε})

variable {X : Type*} [TopologicalSpace X]

/-- Only distances from earlier to later terms are tested. -/
def CompatibleQuasiMetric.ForwardCauchy (q : CompatibleQuasiMetric X) (u : ℕ → X) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ i ≥ N, ∀ j ≥ i, q.d (u i) (u j) < ε

/-- Forward Cauchy sequences converge for the symmetrized distance. -/
def CompatibleQuasiMetric.SmythComplete (q : CompatibleQuasiMetric X) : Prop :=
  ∀ u : ℕ → X, q.ForwardCauchy u → ∃ x, ∀ ε : ℝ, 0 < ε →
    ∀ᶠ i in atTop, q.d x (u i) < ε ∧ q.d (u i) x < ε

/-- Existence of a compatible quasi-metric. -/
def QuasiMetrizableSpace (X : Type*) [TopologicalSpace X] : Prop :=
  Nonempty (CompatibleQuasiMetric X)

/-- Existence of a compatible Smyth-complete quasi-metric. -/
def CompletelyQuasiMetrizableSpace (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ q : CompatibleQuasiMetric X, q.SmythComplete

/-- Countably based and completely quasi-metrizable. -/
def QuasiPolishSpace (X : Type*) [TopologicalSpace X] : Prop :=
  SecondCountableTopology X ∧ CompletelyQuasiMetrizableSpace X

/-- The second player can force the marked neighbourhoods to converge to a
point in their intersection. One may always shrink replies into interiors. -/
def ConvergentlyStronglyChoquetSpace (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ V : (n : ℕ) → (Fin n → X × Set X) → X × Set X → Set X,
    (∀ n t p, p.2 ∈ 𝓝 p.1 → V n t p ∈ 𝓝 p.1 ∧ V n t p ⊆ p.2) ∧
    ∀ p : ℕ → X × Set X, (∀ n, (p n).2 ∈ 𝓝 (p n).1) →
      (∀ n, (p (n + 1)).2 ⊆ V n (fun i ↦ p i) (p n)) →
      ∃ x, (∀ n, x ∈ (p n).2) ∧ ∀ U ∈ 𝓝 x, ∃ n, (p n).2 ⊆ U

end TopologyByExample
