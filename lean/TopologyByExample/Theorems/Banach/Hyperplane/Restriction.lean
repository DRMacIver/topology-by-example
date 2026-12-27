/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Hyperplane.BlockField
public import TopologyByExample.Theorems.Banach.Hyperplane.BlockDomain
public import TopologyByExample.Theorems.Banach.Sequence.C0Tendsto

/-!
# Passing from a countable set of coordinates to a moving set

Precompose each equation with restriction to the labels in its code.
Freezing the code at a particular point introduces an error which
tends to zero on every vector. For labels present in the frozen code
this follows from local agreement. For missing labels it is the role
of the continuous bounds.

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

omit [TopologicalSpace I] [DiscreteTopology I] in
/-- The injection of the coordinates selected by the code. -/
def coordinates (m : Codes A) : ℕ ↪ I := ⟨labels m, labels_injective m⟩

/-- The equation on the larger coordinate set. -/
def base (x : Domain A d.bounds) : StrongDual ℝ C₀(I, ℝ) :=
  (d.eqn x.param).comp (c0Restrict (coordinates x.code))

theorem base_norm (x : Domain A d.bounds) : ‖base d x‖ = ‖d.eqn x.param‖ :=
  norm_comp_c0Restrict _ _

/-- The label reading controls the corresponding coefficient. -/
theorem base_abs_le (x : Domain A d.bounds) (i : I) :
    |base d x (c0Unit i)| ≤ d.bounds.read x.code x.param i := by
  unfold base
  rw [ContinuousLinearMap.comp_apply]
  by_cases hi : i ∈ range (labels x.code)
  · obtain ⟨j, rfl⟩ := hi
    rw [d.bounds.read_label]
    change |d.eqn _ (c0Restrict _ (c0Unit (coordinates x.code j)))| ≤ _
    rw [c0Restrict_unit]
    exact d.majorize _ _ (x.code.property.2.1 j) _
  rw [c0Restrict_unit_of_missing _ hi, map_zero, abs_zero]
  exact d.bounds.read_nonneg _ _ _

/-- Error incurred by freezing the labels at `x` while varying the parameter. -/
def error (x y : Domain A d.bounds) : StrongDual ℝ C₀(I, ℝ) :=
  base d y - (d.eqn y.param).comp (c0Restrict (coordinates x.code))

theorem tendsto_error_unit (x : Domain A d.bounds) (i : I) :
    Tendsto (fun y ↦ error d x y (c0Unit i)) (𝓝 x) (𝓝 0) := by
  by_cases hi : i ∈ range (labels x.code)
  · obtain ⟨j, rfl⟩ := hi
    apply tendsto_const_nhds.congr'
    have ha : ∀ᶠ y in 𝓝 x, y.code.val j = x.code.val j :=
      ((isOpen_entry j _).preimage Domain.continuous_base.fst).mem_nhds rfl
    filter_upwards [ha] with y hy
    have he : coordinates y.code j = labels x.code j := congrArg Entry.label hy
    have hx : c0Restrict (coordinates x.code) (c0Unit (labels x.code j)) = c0Unit j :=
      c0Restrict_unit _ _
    have hy : c0Restrict (coordinates y.code) (c0Unit (labels x.code j)) = c0Unit j := by
      rw [← he, c0Restrict_unit]
    simp [error, base, hx, hy]
  have ht : Tendsto (fun y : Domain A d.bounds ↦ d.bounds.read y.code y.param i) (𝓝 x) (𝓝 0) :=
    (d.bounds.read_of_missing _ _ hi) ▸ (Domain.continuous_read i).continuousAt (x := x)
  refine Metric.tendsto_nhds.mpr fun ε hp ↦ ?_
  filter_upwards [ht.eventually_lt_const hp] with y hy
  rw [error, sub_apply, ContinuousLinearMap.comp_apply,
    c0Restrict_unit_of_missing _ hi, map_zero, sub_zero, dist_zero_right, Real.norm_eq_abs]
  exact (base_abs_le d y i).trans_lt hy

/-- The error tends pointwise to zero. -/
theorem tendsto_error (x : Domain A d.bounds) (v : C₀(I, ℝ)) :
    Tendsto (fun y ↦ error d x y v) (𝓝 x) (𝓝 0) := by
  refine tendsto_zero_of_c0Unit (C := 2) (by norm_num) (Eventually.of_forall fun y ↦ ?_)
    (tendsto_error_unit d x) v
  apply (norm_sub_le _ _).trans
  rw [base_norm, norm_comp_c0Restrict, show (2 : ℝ) = 1 + 1 by norm_num]
  exact add_le_add (d.norm_le _) (d.norm_le _)

end TopologyByExample.Banach.Hyperplane
