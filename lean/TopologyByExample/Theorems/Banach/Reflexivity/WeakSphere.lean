/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.WeakLimit
public import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# Weak density of the unit sphere in the closed unit ball

In an infinite-dimensional normed space a point in the ball can be
replaced by a point on the sphere without changing any prescribed finite
set of linear measurements.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Simultaneous exact interpolation on a finite set of measurements. -/
theorem exists_unit_interpolant (hi : ¬ FiniteDimensional ℝ E) {x : E} (hx : ‖x‖ ≤ 1)
    (s : Finset (StrongDual ℝ E)) :
    ∃ y : E, ‖y‖ = 1 ∧ ∀ φ ∈ s, φ y = φ x := by
  let L := LinearMap.pi (fun φ : s ↦ φ.val.toLinearMap)
  have hn : ¬ Injective L := fun h ↦ hi (FiniteDimensional.of_injective L h)
  rw [injective_iff_map_eq_zero] at hn
  push Not at hn
  obtain ⟨u, hlu, hu⟩ := hn
  have hφ (φ : StrongDual ℝ E) (h : φ ∈ s) : φ u = 0 :=
    congrFun hlu ⟨φ, h⟩
  have hpos : 0 < ‖u‖ := norm_pos_iff.mpr hu
  let r := 2 / ‖u‖
  have hr : 0 ≤ r := by unfold r; positivity
  have hl : 1 ≤ ‖x + r • u‖ := by
    have he := norm_sub_le (x + r • u) x
    rw [add_sub_cancel_left, norm_smul, Real.norm_of_nonneg hr,
      div_mul_cancel₀ _ hpos.ne'] at he
    linarith
  have hc : Continuous fun t : ℝ ↦ ‖x + t • u‖ := by fun_prop
  obtain ⟨t, -, ht⟩ := intermediate_value_Icc hr hc.continuousOn
    (show (1 : ℝ) ∈ Icc ‖x + (0 : ℝ) • u‖ ‖x + r • u‖ from
      ⟨by simpa using hx, hl⟩)
  exact ⟨_, ht, fun φ h ↦ by rw [map_add, map_smul, hφ φ h, smul_zero, add_zero]⟩

/-- A net of sphere points converging weakly to a given point of the closed ball. -/
theorem exists_weak_unit_net (hi : ¬ FiniteDimensional ℝ E) {x : E} (hx : ‖x‖ ≤ 1) :
    ∃ f : Finset (StrongDual ℝ E) → E, (∀ i, ‖f i‖ = 1) ∧ WeakTendsto f atTop x := by
  classical
  choose f hf he using exists_unit_interpolant hi hx
  refine ⟨f, hf, fun φ ↦ tendsto_const_nhds.congr' ?_⟩
  filter_upwards [eventually_ge_atTop ({φ} : Finset (StrongDual ℝ E))] with s hs
  exact (he s φ (hs (Finset.mem_singleton_self φ))).symm

end TopologyByExample.Banach
