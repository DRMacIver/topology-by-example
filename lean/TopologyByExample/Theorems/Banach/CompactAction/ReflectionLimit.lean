/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Covariant.LpPermutation
public import TopologyByExample.Theorems.Banach.CompactAction.CoordinateConvergence
public import Mathlib.Analysis.InnerProductSpace.l2Space
import TopologyByExample.Theorems.Banach.Reflexivity.Hilbert

/-!
# Reflections of ℓ² tending weakly to zero

Reflecting integer coordinates around n/2 gives orthogonal involutions
which converge to zero in the weak operator topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Topology
open scoped InnerProductSpace

namespace TopologyByExample.Banach.HilbertFactor

/-- Scalar ℓ² over the integers. -/
abbrev K := lp (fun _ : ℤ ↦ ℝ) 2

/-- Reflection of the coordinate axis around n/2. -/
def flipIndex (n : ℕ) : ℤ ≃ ℤ where
  toFun i := n - i
  invFun i := n - i
  left_inv _ := sub_sub_cancel _ _
  right_inv _ := sub_sub_cancel _ _

/-- Reflection of the coordinates of a square-summable sequence. -/
def reflect (n : ℕ) : K ≃ₗᵢ[ℝ] K := lpReindex (by simp) (flipIndex n)

/-- Coordinate reflections are involutions. -/
theorem reflect_reflect (n : ℕ) (x : K) : reflect n (reflect n x) = x := by
  ext j
  change x (n - (n - j)) = x j
  rw [sub_sub_cancel]

/-- Each fixed coordinate of a reflected vector tends to zero. -/
theorem tendsto_reflect_apply (x : K) (j : ℤ) :
    Tendsto (fun n ↦ reflect n x j) atTop (𝓝 0) := by
  have hx : HasSum (fun k ↦ ‖x k‖ ^ 2) (‖x‖ ^ 2) := by
    simpa using lp.hasSum_norm (by simp) x
  have hi : Function.Injective (fun n : ℕ ↦ (n : ℤ) - j) := by
    intro a b h
    dsimp at h
    omega
  have hi' := hi.tendsto_cofinite
  rw [Nat.cofinite_eq_atTop] at hi'
  change Tendsto (fun n : ℕ ↦ x (n - j)) atTop (𝓝 0)
  rw [tendsto_zero_iff_norm_tendsto_zero]
  simpa only [Function.comp_apply, Real.sqrt_sq (norm_nonneg _), Real.sqrt_zero] using
    (hx.summable.tendsto_cofinite_zero.comp hi').sqrt

/-- The reflections converge weakly to zero. -/
theorem tendsto_inner_reflect (x y : K) :
    Tendsto (fun n ↦ ⟪y, reflect n x⟫_ℝ) atTop (𝓝 0) := by
  have hb (n : ℕ) : ‖reflect n x‖ ≤ ‖x‖ := ((reflect n).norm_map x).le
  have h : Tendsto (fun n ↦ ⟪y, reflect n x⟫_ℝ) atTop (𝓝 ⟪y, (0 : K)⟫_ℝ) :=
    (isReflexive_hilbert K).tendsto_dual_of_separating
      (lp.evalCLM ℝ (fun _ : ℤ ↦ ℝ) 2) (fun _ _ h ↦ lp.ext (funext h))
      hb (y := (0 : K)) (tendsto_reflect_apply x) (innerSL ℝ y)
  rwa [inner_zero_right] at h

end TopologyByExample.Banach.HilbertFactor
