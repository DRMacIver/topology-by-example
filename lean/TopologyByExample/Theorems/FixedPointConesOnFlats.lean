/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointAffineRules
public import Mathlib.Analysis.Normed.Group.Constructions
public import Mathlib.Analysis.Normed.Group.Real
import Mathlib.Tactic.Ring

/-!
# Finitely many affine rules for a finite envelope of cones

In the maximum norm a coordinate attains each distance. The active
cone, that coordinate and its sign determine the affine rule for
the lower envelope at a given point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric

namespace TopologyByExample.FixedPointIndex

variable {ι : Type*} [Fintype ι] [Nonempty ι]
local notation "V" => (ι → ℝ)

/-- A lower envelope of finitely many maximum-norm cones agrees
pointwise with one of finitely many affine maps. -/
theorem AffineRules.cones {J : Type*} (s : Finset J) (hs : s.Nonempty)
    (p : J → V) (a : J → ℝ) (L : ℝ) :
    AffineRules fun x ↦ s.inf' hs (fun i ↦ a i + L * dist x (p i)) := by
  let d (j : ι) : V →ₗ[ℝ] ℝ := LinearMap.proj j
  let u i j := (L • d j, a i - L * p i j)
  let v i j := ((-L) • d j, a i + L * p i j)
  refine ⟨_, s.finite_toSet.biUnion (fun i _ ↦
    (finite_range (u i)).union (finite_range (v i))), fun x ↦ ?_⟩
  obtain ⟨i, hi, he⟩ := Finset.exists_mem_eq_inf' hs fun k ↦ a k + L * dist x (p k)
  obtain ⟨j, hj⟩ := (IsGreatest.pi_norm (x - p i)).1
  change ‖x j - p i j‖ = ‖x - p i‖ at hj
  rw [Real.norm_eq_abs] at hj
  dsimp only
  rw [he, dist_eq_norm, ← hj]
  rcases le_total 0 (x j - p i j) with h | h
  · refine ⟨u i j, mem_iUnion₂.mpr ⟨i, hi, Or.inl (mem_range_self _)⟩, ?_⟩
    rw [abs_of_nonneg h]
    change _ = L * x j + (a i - L * p i j)
    ring
  refine ⟨v i j, mem_iUnion₂.mpr ⟨i, hi, Or.inr (mem_range_self _)⟩, ?_⟩
  rw [abs_of_nonpos h]
  change _ = -L * x j + (a i + L * p i j)
  ring

end TopologyByExample.FixedPointIndex
