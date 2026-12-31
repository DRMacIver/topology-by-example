/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Circle
public import Mathlib.LinearAlgebra.Complex.FiniteDimensional
public import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Tactic.Linarith

/-!
# Controlled progressions of distance scales

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function

namespace TopologyByExample.PlanarLipschitz

/-- Successive scales grow by at least a factor of two and control the
image of each pair close at the previous scale. -/
structure Scales (K : Set ℂ) (f : ℂ → ℂ) (r : ℕ → ℝ) : Prop where
  /-- The first scale is positive. -/
  start : 0 < r 0
  /-- The scale increases geometrically or faster. -/
  grow : ∀ i, 2 * r i ≤ r (i + 1)
  /-- The change of scale accommodates the modulus of continuity. -/
  control : ∀ i, ∀ x ∈ K, ∀ y ∈ K, dist x y < 4 * r i → dist (f x) (f y) ≤ r (i + 1)

variable {K : Set ℂ} {f : ℂ → ℂ} {r : ℕ → ℝ}

namespace Scales

variable (s : Scales K f r)

include s in
theorem pos (i : ℕ) : 0 < r i := by
  induction i with
  | zero => exact s.start
  | succ i ih => linarith [s.grow i]

include s in
theorem mono : Monotone r :=
  monotone_nat_of_le_succ fun i ↦ by linarith [s.pos i, s.grow i]

include s in
theorem sum (j : ℕ) : ∑ i ∈ Finset.range j, 2 * (2 * r (i + 1)) ≤ 8 * r j := by
  induction j with
  | zero =>
    rw [Finset.range_zero, Finset.sum_empty]
    linarith [s.start]
  | succ j ih =>
    rw [Finset.sum_range_succ]
    linarith [s.grow j]

end Scales

end TopologyByExample.PlanarLipschitz
