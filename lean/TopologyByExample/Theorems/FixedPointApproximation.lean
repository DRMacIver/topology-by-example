/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.Constructions
public import Mathlib.Topology.ContinuousMap.Basic
import Mathlib.Analysis.Calculus.BumpFunction.SmoothApprox
import Mathlib.MeasureTheory.Function.Jacobian
import Mathlib.Topology.TietzeExtension
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Perturbing a boundary displacement off zero

Extend a continuous vector field on a sphere to the ambient space, then
approximate the extension by a smooth map. The sphere has measure zero,
so its smooth image also has measure zero. A small translation now makes
the field nonvanishing on the whole sphere.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open MeasureTheory Metric Set Topology
open scoped ContDiff

namespace TopologyByExample.FixedPointIndex

private theorem smooth_approximation {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [FiniteDimensional ℝ E] (f : C(E, E)) {s : Set E} (hs : IsCompact s)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ g : C(E, E), ContDiff ℝ ∞ g ∧ ∀ x ∈ s, dist (g x) (f x) < ε := by
  have h := ContinuousMap.dense_setOfPred_contDiff f
  rw [mem_closure_iff_nhds_basis
    (nhds_basis_uniformity uniformity_basis_dist.compactConvergenceUniformity)] at h
  exact h (s, ε) ⟨hs, hε⟩

/-- Continuous displacement fields on the boundary of a cube admit
arbitrarily close approximations that never vanish. -/
theorem exists_nonvanishing_approximation {m : ℕ} [NeZero m]
    (G : C(sphere (0 : Fin m → ℝ) 1, Fin m → ℝ)) {ε : ℝ} (hε : 0 < ε) :
    ∃ H : C(sphere (0 : Fin m → ℝ) 1, Fin m → ℝ),
      (∀ u, H u ≠ 0) ∧ ∀ u, dist (H u) (G u) < ε := by
  let S := sphere (0 : Fin m → ℝ) 1
  obtain ⟨f, hf⟩ := G.exists_restrict_eq isClosed_sphere
  obtain ⟨g, hg, hgf⟩ := smooth_approximation f (isCompact_sphere 0 1) (half_pos hε)
  let μ : Measure (Fin m → ℝ) := Measure.addHaar
  have hzero : μ (g '' S) = 0 :=
    addHaar_image_eq_zero_of_differentiableOn_of_addHaar_eq_zero μ
      (hg.differentiable (by decide)).differentiableOn
      (Measure.addHaar_sphere μ 0 1)
  have hmiss : ¬ ball 0 (ε / 2) ⊆ g '' S := fun h ↦
    (measure_ball_pos μ 0 (half_pos hε)).not_ge ((measure_mono h).trans_eq hzero)
  obtain ⟨a, ha, hna⟩ := not_subset.mp hmiss
  refine ⟨⟨fun u ↦ g u.val - a,
    (g.continuous.comp continuous_subtypeVal).sub continuous_const⟩, ?_, ?_⟩
  · intro u hu
    exact hna ⟨u.val, u.property, sub_eq_zero.mp hu⟩
  intro u
  have ha' : dist (g u.val - a) (g u.val) < ε / 2 := by
    rw [dist_eq_norm, sub_right_comm, sub_self, zero_sub, norm_neg]
    rwa [mem_ball, dist_zero_right] at ha
  rw [← hf]
  exact (dist_triangle _ (g u.val) _).trans_lt
    ((add_lt_add ha' (hgf u.val u.property)).trans_eq (add_halves ε))

assert_standard_axioms exists_nonvanishing_approximation

end TopologyByExample.FixedPointIndex
