/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceArcExtension
import Mathlib.Analysis.Real.Sqrt
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Adjoining the boundary of a chart disc

Two applications of arc extension suffice, even if the chart circle
has infinitely many contacts with the original compact set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex.Surface

private def semi (s t : ℝ) : ℂ := t + ((s * √(1 - t ^ 2) : ℝ) : ℂ) * Complex.I

private theorem continuous_semi (s : ℝ) : Continuous (semi s) := by
  unfold semi
  fun_prop

private theorem semi_cover (z : ℂ) (hz : ‖z‖ = 1) :
    z.re ∈ Icc (-1 : ℝ) 1 ∧ (semi 1 z.re = z ∨ semi (-1) z.re = z) := by
  have h := z.sq_norm_sub_sq_re
  rw [hz, one_pow] at h
  refine ⟨abs_le.mp (z.abs_re_le_norm.trans_eq hz), ?_⟩
  rw [semi, semi, h, Real.sqrt_sq_eq_abs]
  rcases le_total 0 z.im with hp | hn
  · left
    rw [abs_of_nonneg hp, one_mul, Complex.re_add_im]
  right
  rw [abs_of_nonpos hn, neg_mul, one_mul, neg_neg, Complex.re_add_im]

variable {X : Type*} [TopologicalSpace X] [T2Space X] {e : ℂ → X} {K : Set X}

private theorem add_semi (h : Smoothed K) (hk : IsCompact K) (he : IsOpenEmbedding e)
    (s : ℝ) : Smoothed (K ∪ (e ∘ semi s) '' Icc (-1) 1) := by
  refine h.arc (d := (he.toOpenPartialHomeomorph e).symm) hk
    (he.continuous.comp (continuous_semi s)) ?_ ?_
    ((neg_nonpos.mpr zero_le_one).trans zero_le_one)
  · intro x _ y _ hxy
    have h' : semi s x = semi s y := he.injective hxy
    simpa [semi] using congrArg Complex.re h'
  · intro x _
    rw [OpenPartialHomeomorph.symm_source, he.toOpenPartialHomeomorph_target]
    exact mem_range_self _

/-- Adjoin an entire chart circle to a compact set admitting a local smooth atlas. -/
theorem Smoothed.circle (h : Smoothed K) (hk : IsCompact K) (he : IsOpenEmbedding e) :
    Smoothed (K ∪ e '' sphere 0 1) := by
  have h₁ := add_semi h hk he 1
  have h₂ := add_semi h₁ (hk.union (isCompact_Icc.image
    (he.continuous.comp (continuous_semi 1)))) he (-1)
  refine h₂.mono ?_
  rintro _ (hx | ⟨z, hz, rfl⟩)
  · exact Or.inl (Or.inl hx)
  obtain ⟨ht, hu | hv⟩ := semi_cover z (mem_sphere_zero_iff_norm.mp hz)
  · exact Or.inl (Or.inr ⟨z.re, ht, congrArg e hu⟩)
  exact Or.inr ⟨z.re, ht, congrArg e hv⟩

assert_standard_axioms Smoothed.circle

end TopologyByExample.FixedPointIndex.Surface
