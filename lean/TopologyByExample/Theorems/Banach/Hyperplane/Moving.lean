/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Hyperplane.Restriction
public import TopologyByExample.Theorems.Banach.Selection.Equations.KernelNorm

/-!
# Replacing zero equations by coordinate equations

Each point with a zero equation receives a new coordinate equation.
An injective choice suffices since a fixed vector has small values
outside finite sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach.Hyperplane

open BanachCK
open scoped ZeroAtInfty

universe u v w z

variable {I K : Type*} [TopologicalSpace I] [DiscreteTopology I]
  [TopologicalSpace K] {A : Assignment I} (d : Obstruction K)

/-- Near a solution of a base equation the corresponding residual is small. -/
theorem small_base (x : Domain A d.bounds) (v : C₀(I, ℝ)) (h : base d x v = 0)
    {ε : ℝ} (hp : 0 < ε) :
    ∀ᶠ y in 𝓝 x, |base d y v| < ε := by
  let a := c0Restrict (coordinates x.code) v
  have ht : ∀ᶠ t in 𝓝 x.param, |d.eqn t a| < ε / 2 :=
    d.upper a _ _ (by change |base d x v| < _; rw [h, abs_zero]; exact half_pos hp)
  have hp' : ∀ᶠ y in 𝓝 x, |d.eqn y.param a| < ε / 2 :=
    Domain.continuous_param.continuousAt.eventually ht
  filter_upwards [hp', Metric.tendsto_nhds.mp (tendsto_error d x v) _ (half_pos hp)] with y ha he
  rw [Real.dist_eq, sub_zero] at he
  change |base d y v - d.eqn y.param a| < ε / 2 at he
  have hle := (abs_sub_abs_le_abs_sub (base d y v) (d.eqn y.param a)).trans_lt he
  linarith

variable (e : Domain A d.bounds ↪ I)

open Classical in
/-- Force all the equations to be nonzero, preserving their solutions
as solutions of the original equations. -/
def moving (x : Domain A d.bounds) : StrongDual ℝ C₀(I, ℝ) :=
  if base d x = 0 then C0.eval (e x) else base d x

theorem norm_moving (x : Domain A d.bounds) : ‖moving d e x‖ = 1 := by
  unfold moving
  split
  · exact norm_c0_eval _
  next h =>
    rw [base_norm]
    exact (d.normalized _).resolve_left fun hz ↦ h (by simp [base, hz])

theorem eq_zero_of_moving_eq_zero (x : Domain A d.bounds) (v : C₀(I, ℝ))
    (h : moving d e x v = 0) : base d x v = 0 := by
  by_cases he : base d x = 0
  · rw [he, zero_apply]
  simpa [moving, he] using h

/-- Lower hemicontinuity of the family of proper hyperplanes. -/
theorem lowerHemicontinuous_moving [T2Space K] :
    LowerHemicontinuous fun x ↦ {v | moving d e x v = 0} := by
  refine lowerHemicontinuous_ker_of_small (fun x ↦ Or.inr (norm_moving d e x)) ?_
  intro x v hv ε hp
  have ht : Tendsto (fun y ↦ v (e y)) (𝓝[≠] x) (𝓝 0) :=
    (C0.tendsto_cofinite v).comp (e.injective.tendsto_cofinite.mono_left (nhdsNE_le_cofinite _))
  have h := eventually_nhdsWithin_iff.mp (Metric.tendsto_nhds.mp ht _ hp)
  filter_upwards [h, small_base d x v (eq_zero_of_moving_eq_zero d e x v hv) hp] with y hy hbase
  by_cases he : y = x
  · rwa [he, hv, abs_zero]
  unfold moving
  split
  · simpa [Real.dist_eq] using hy he
  exact hbase

end TopologyByExample.Banach.Hyperplane
