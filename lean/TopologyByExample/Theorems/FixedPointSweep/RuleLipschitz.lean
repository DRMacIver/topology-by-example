/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.RuleOperations
public import TopologyByExample.Theorems.FixedPointSweep.AlongSegment
import Mathlib.Analysis.Normed.Operator.Basic

/-!
# A continuous finite affine selection is Lipschitz

Near a specified point only the affine formulas agreeing with the
map at that point can occur. Take a common bound on all linear
parts, then propagate it along segments.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

namespace Rules

open scoped NNReal

variable {X Y : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] [FiniteDimensional ℝ X]
  [NormedAddCommGroup Y] [NormedSpace ℝ Y]
  {S : Set X} {f : X → Y}

theorem eventually_same {F : Set ((X →ₗ[ℝ] Y) × Y)} (hF : F.Finite)
    (hf : Continuous f) (x : X) :
    ∀ᶠ y in 𝓝 x, ∀ a ∈ F, f y = a.1 y + a.2 → f x = a.1 x + a.2 := by
  apply (eventually_all_finite hF).mpr
  intro a _
  by_cases h : f x = a.1 x + a.2
  · exact Eventually.of_forall fun _ _ ↦ h
  have hc := isClosed_eq hf (a.1.continuous_of_finiteDimensional.add (continuous_const (y := a.2)))
  exact (hc.isOpen_compl.eventually_mem (show x ∈ _ from h)).mono fun _ hy he ↦ (hy he).elim

theorem lipschitz (hr : Rules univ f) (hf : Continuous f) :
    ∃ K : ℝ≥0, LipschitzWith K f := by
  obtain ⟨F, hF, h⟩ := hr
  let B (a : (X →ₗ[ℝ] Y) × Y) : X →L[ℝ] Y := a.1.toContinuousLinearMap
  obtain ⟨K, hK⟩ := (hF.image fun a ↦ ‖B a‖₊).bddAbove
  refine ⟨K, lipschitz_along_segment hf K fun x ↦ ?_⟩
  filter_upwards [eventually_same hF hf x] with y hy
  obtain ⟨a, ha, he⟩ := h y (mem_univ _)
  rw [hy a ha he, he, dist_add_right]
  have hb : ‖B a‖₊ ≤ K := hK (mem_image_of_mem _ ha)
  exact (B a).lipschitzWith.dist_le_mul x y |>.trans
    (mul_le_mul_of_nonneg_right (by exact_mod_cast hb) dist_nonneg)

end Rules

end TopologyByExample.FixedPointIndex.Sweep
