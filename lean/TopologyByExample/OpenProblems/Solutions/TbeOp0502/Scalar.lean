/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0502.Projection
public import Mathlib.Topology.MetricSpace.Bounded

/-!
# Scalar perturbations of the doubling map

We use the real line as a coordinate along the dense ray, with the two symmetries of
the fold. The last condition is an approximate nesting formulation of the crooked
iteration property in P. Minc, *A hereditarily indecomposable tree-like continuum
without the fixed point property*, §2.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502

/-- A perturbation of the doubling map that expands intervals and bends their images. -/
structure Scalar where
  /-- The perturbed map on the real line. -/
  u : ℝ → ℝ
  /-- Continuity before folding. -/
  cont : Continuous u
  /-- Reflection symmetry. -/
  odd : ∀ x, u (-x) = -u x
  /-- Translation rule. -/
  period : ∀ (k : ℤ) (x : ℝ), u (2 * k + x) = 4 * k + u x
  /-- Uniform bound on the perturbation. -/
  near : ∀ x, |u x - 2 * x| ≤ 1 / 8
  /-- Lower bound on the expansion of every compact interval. -/
  expands : ∀ I : Set ℝ, IsCompact I → IsConnected I →
    (3 / 2) * Metric.diam I ≤ Metric.diam (u '' I)
  /-- Intersecting intervals have approximately nested images under a common iterate
  whenever their combined image stays within the specified diameter bound. -/
  bends : ∀ μ δ : ℝ, 0 < μ → 0 < δ → ∃ n : ℕ, ∀ I J : Set ℝ,
    IsCompact I → IsConnected I → IsCompact J → IsConnected J → (I ∩ J).Nonempty →
    Metric.diam (u^[n] '' (I ∪ J)) ≤ μ →
    (∀ x ∈ u^[n] '' I, ∃ y ∈ u^[n] '' J, |x - y| ≤ δ) ∨
      (∀ x ∈ u^[n] '' J, ∃ y ∈ u^[n] '' I, |x - y| ≤ δ)

end TopologyByExample.OpenProblems.Solutions.TbeOp0502
