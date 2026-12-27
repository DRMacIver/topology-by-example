/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.HalfSpace.Stages
public import TopologyByExample.Theorems.Banach.HalfSpace.GlueStages
public import Mathlib.Topology.Instances.NNReal.Lemmas
import Mathlib.Tactic.Linarith

/-!
# A path from coordinate inclusion to linear isomorphisms

On a countable c₀ sum we concatenate the successive parity splittings,
at time u using stage floor(u) with the fractional part as parameter.
The path converges pointwise to inclusion into the first factor as
time tends to infinity, with common Lipschitz bounds in both directions.
Reparametrizing by inverse time puts the limiting inclusion at zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped Nat NNReal ZeroAtInfty

namespace TopologyByExample.Banach.C0Blocks

open BanachCK

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

local notation "F" => C₀(ℕ, E)

/-- Concatenate the successive parity splittings. -/
def run (u : ℝ) : F ≃L[ℝ] F × F := stage ⌊u⌋₊ (u - ⌊u⌋₊)

/-- The concatenated path is continuous at each input. -/
theorem continuous_run (x : F) : Continuous (fun u ↦ run u x) :=
  continuous_consecutive (f := fun n t ↦ stage n t x)
    (fun n ↦ continuous_stage n x) (fun n ↦ stage_end n x)

private theorem parameter_mem {u : ℝ} (hu : 0 ≤ u) : u - ⌊u⌋₊ ∈ Icc (0 : ℝ) 1 :=
  ⟨sub_nonneg.mpr (Nat.floor_le hu), sub_le_iff_le_add'.mpr (Nat.lt_floor_add_one _).le⟩

/-- The path starts at inclusion into the first factor and is a linear
isomorphism at every positive parameter. -/
def path (s : ℝ≥0) (x : F) : F × F := if s = 0 then (x, 0) else run (s : ℝ)⁻¹ x

/-- At zero only the first output factor is used. -/
@[simp] theorem path_zero (x : F) : path 0 x = (x, 0) := by simp [path]

/-- At every positive time the map is onto the product. -/
theorem surjective_path {s : ℝ≥0} (hs : s ≠ 0) : Function.Surjective (path (E := E) s) := by
  intro y
  exact ⟨(run (s : ℝ)⁻¹).symm y, by rw [path, ite_eq_right hs,
    ContinuousLinearEquiv.apply_symm_apply]⟩

/-- Uniform Lipschitz bounds in both directions, including the limiting inclusion. -/
theorem dist_path (s : ℝ≥0) (x y : F) :
    dist (path s x) (path s y) ≤ 8 * dist x y ∧
      dist x y ≤ 8 * dist (path s x) (path s y) := by
  by_cases hs : s = 0
  · rw [hs, path_zero, path_zero, Prod.dist_eq, dist_self, max_eq_left dist_nonneg]
    exact ⟨le_mul_of_one_le_left dist_nonneg (by norm_num),
      le_mul_of_one_le_left dist_nonneg (by norm_num)⟩
  rw [path, path, ite_eq_right hs, ite_eq_right hs, dist_eq_norm, dist_eq_norm, ← map_sub]
  exact norm_stage _ (parameter_mem (inv_nonneg.mpr s.coe_nonneg)) _

/-- The inverse bound gives injectivity at every time. -/
theorem injective_path (s : ℝ≥0) : Function.Injective (path (E := E) s) := by
  intro x y h
  have hh := (dist_path s x y).2
  rw [h, dist_self, mul_zero] at hh
  exact dist_le_zero.mp hh

/-- Each fixed input varies continuously, including at the limiting inclusion. -/
theorem continuous_path (x : F) : Continuous (fun s ↦ path s x) := by
  refine continuous_iff_continuousAt.mpr fun s ↦ ?_
  by_cases hs : s = 0
  · rw [hs, ContinuousAt, path_zero]
    refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
    have he : 0 < ε / 10 := by positivity
    have ht := (C0.tendsto_cofinite x).norm
    rw [Nat.cofinite_eq_atTop, norm_zero] at ht
    obtain ⟨N, hN⟩ := eventually_atTop.mp (ht.eventually_lt_const he)
    have hp : 0 < (N : ℝ) + 1 := by positivity
    have hu : ∀ᶠ t : ℝ≥0 in 𝓝 0, (t : ℝ) < ((N : ℝ) + 1)⁻¹ :=
      (NNReal.continuous_coe.tendsto 0).eventually_lt_const (inv_pos.mpr hp)
    filter_upwards [hu] with t ht'
    by_cases h0 : t = 0
    · rwa [h0, path_zero, dist_self]
    have ht0 : 0 < (t : ℝ) := NNReal.coe_pos.mpr (pos_iff_ne_zero.mpr h0)
    have hl : N ≤ ⌊(t : ℝ)⁻¹⌋₊ :=
      Nat.le_floor ((lt_add_one _).trans ((lt_inv_comm₀ hp ht0).mpr ht')).le
    rw [path, ite_eq_right h0]
    exact (dist_stage_inclusion_le _ (parameter_mem (inv_pos.mpr ht0).le) x he.le
      (fun i hi ↦ (hN i (hl.trans hi)).le)).trans_lt (by linarith)
  have hc := (continuous_run x).continuousAt.comp
    (NNReal.continuous_coe.continuousAt.inv₀ (show (s : ℝ) ≠ 0 from NNReal.coe_ne_zero.mpr hs))
  exact hc.congr (by
    filter_upwards [isOpen_ne.mem_nhds hs] with t ht
    exact (ite_eq_right ht).symm)

end TopologyByExample.Banach.C0Blocks
