/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.Analysis.Calculus.FDeriv.Defs
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.Topology.Algebra.Module.Determinant
import Mathlib.Analysis.Calculus.FDeriv.Equiv
import Mathlib.Geometry.Manifold.SmoothApprox
import Mathlib.MeasureTheory.Function.Jacobian
import Mathlib.Tactic

/-!
# Approximation by maps with finitely many zeros

A continuous map from a finite-dimensional normed space to itself can be approximated by continuous
maps which have only finitely many zeros in a given compact set. One takes a smooth approximation
and subtracts a small regular value, which exists by Sard's lemma.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Metric Filter MeasureTheory

namespace TopologyByExample.OpenProblems.Resolved.DrilledSeparators

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

/-- A smooth map has small regular values. -/
theorem exists_regular_value {g : E → E} (hg : Differentiable ℝ g) {ε : ℝ} (hε : 0 < ε) :
    ∃ v : E, ‖v‖ < ε ∧ ∀ x, g x = v → (fderiv ℝ g x).det ≠ 0 := by
  let _ : MeasurableSpace E := borel E
  have : BorelSpace E := ⟨rfl⟩
  let μ : Measure E := Measure.addHaar
  have h0 : μ (g '' {x | (fderiv ℝ g x).det = 0}) = 0 :=
    addHaar_image_eq_zero_of_det_fderivWithin_eq_zero μ
      (fun x _ ↦ (hg x).hasFDerivAt.hasFDerivWithinAt) fun x hx ↦ hx
  have h1 : ¬ ball (0 : E) ε ⊆ g '' {x | (fderiv ℝ g x).det = 0} := fun h ↦
    (measure_ball_pos μ 0 hε).ne' (measure_mono_null h h0)
  obtain ⟨v, hv, hvn⟩ := not_subset.1 h1
  exact ⟨v, by simpa using hv, fun x hx h ↦ hvn ⟨x, h, hx⟩⟩

/-- The solutions of an equation with a regular value are isolated. -/
theorem finite_of_regular {g : E → E} (hg : Differentiable ℝ g) {v : E}
    (hv : ∀ x, g x = v → (fderiv ℝ g x).det ≠ 0) {K : Set E} (hK : IsCompact K) :
    (K ∩ {x | g x = v}).Finite := by
  by_contra hinf
  obtain ⟨x, -, hx⟩ := Set.Infinite.exists_accPt_of_subset_isCompact hinf hK inter_subset_left
  have hcl : IsClosed {x | g x = v} := isClosed_eq hg.continuous continuous_const
  have hxv : g x = v := hcl.closure_subset_iff.2 inter_subset_right
    (mem_closure_iff_clusterPt.2 hx.clusterPt)
  have hd := (hg x).hasFDerivAt
  have hinj : ∃ C, AntilipschitzWith C (fderiv ℝ g x) := by
    refine ⟨_, ((fderiv ℝ g x).toContinuousLinearEquivOfDetNeZero (hv x hxv)).antilipschitzWith⟩
  have h1 := hd.eventually_ne (c := v) hinj
  obtain ⟨y, hy, hy'⟩ := ((accPt_iff_frequently_nhdsNE.1 hx).and_eventually h1).exists
  exact hy' hy.2

/-- Approximation by a map with finitely many zeros in a compact set. -/
theorem exists_finite_zeros {f : E → E} (hf : Continuous f) {ε : ℝ} (hε : 0 < ε) {K : Set E}
    (hK : IsCompact K) : ∃ g : E → E, Continuous g ∧ (∀ x, ‖g x - f x‖ < ε) ∧
      (K ∩ {x | g x = 0}).Finite := by
  obtain ⟨g, hg, hgf, -⟩ := Continuous.exists_contDiff_approx (f := f) (n := 1)
    (f_cont := hf) (ε := fun _ ↦ ε / 2) continuous_const fun _ ↦ half_pos hε
  have hgd : Differentiable ℝ g := hg.differentiable (by simp)
  obtain ⟨v, hv, hvr⟩ := exists_regular_value hgd (half_pos hε)
  refine ⟨fun x ↦ g x - v, by fun_prop, fun x ↦ ?_, ?_⟩
  · have h1 : ‖g x - f x‖ < ε / 2 := by rw [← dist_eq_norm]; exact hgf x
    calc ‖g x - v - f x‖ = ‖(g x - f x) - v‖ := by congr 1; abel
      _ ≤ ‖g x - f x‖ + ‖v‖ := norm_sub_le _ _
      _ < ε := by linarith
  · simpa only [sub_eq_zero] using finite_of_regular hgd hvr hK

end TopologyByExample.OpenProblems.Resolved.DrilledSeparators
