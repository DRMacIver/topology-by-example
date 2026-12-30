/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Topology.MetricSpace.Isometry
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Two perpendicular bisectors in a Euclidean plane

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function

namespace TopologyByExample.PlanarLipschitz

private def dot (a b : ℂ) : ℝ := a.re * b.re + a.im * b.im

private theorem zero_of_perp {a b c : ℂ} (ha : a ≠ 0) (hb : b ≠ 0)
    (hab : dot a b = 0) (hac : dot a c = 0) (hbc : dot b c = 0) : c = 0 := by
  have hd : a.re * b.im - a.im * b.re ≠ 0 := by
    have h : Complex.normSq a * Complex.normSq b =
        dot a b ^ 2 + (a.re * b.im - a.im * b.re) ^ 2 := by
      rw [Complex.normSq_apply, Complex.normSq_apply, dot]
      ring
    intro he
    rw [hab, he, zero_pow two_ne_zero, zero_add] at h
    exact (mul_pos (Complex.normSq_pos.mpr ha) (Complex.normSq_pos.mpr hb)).ne' h
  unfold dot at hac hbc
  apply Complex.ext
  · change c.re = 0
    exact (mul_eq_zero.mp (show (a.re * b.im - a.im * b.re) * c.re = 0 from
      by linear_combination b.im * hac - a.im * hbc)).resolve_left hd
  change c.im = 0
  exact (mul_eq_zero.mp (show (a.re * b.im - a.im * b.re) * c.im = 0 from
    by linear_combination a.re * hbc - b.re * hac)).resolve_left hd

private theorem perp {a b x y : ℂ} (hx : dist x a = dist x b) (hy : dist y a = dist y b) :
    dot (a - b) (x - y) = 0 := by
  have h₁ := congrArg (· ^ 2) hx
  have h₂ := congrArg (· ^ 2) hy
  simp only [dist_eq_norm, Complex.sq_norm, Complex.normSq_apply, Complex.sub_re,
    Complex.sub_im, dot] at h₁ h₂ ⊢
  linear_combination (h₂ - h₁) / 2

/-- In a plane, if distinct points x and y lie on the perpendicular
bisector of a nontrivial segment ab, the bisectors of ab and xy meet
in at most one point. The ambient space may be any Euclidean subspace. -/
theorem bisectors_unique {X : Type*} [MetricSpace X] {e : X → ℂ} (he : Isometry e)
    {a b x y z w : X} (hab : a ≠ b) (hxy : x ≠ y)
    (hx : dist x a = dist x b) (hy : dist y a = dist y b)
    (hz : dist z a = dist z b) (hw : dist w a = dist w b)
    (hz' : dist z x = dist z y) (hw' : dist w x = dist w y) : z = w := by
  have h {a b x : X} (h₁ : dist x a = dist x b) :
      dist (e x) (e a) = dist (e x) (e b) := by rwa [he.dist_eq, he.dist_eq]
  exact he.injective (sub_eq_zero.mp (zero_of_perp
    (sub_ne_zero.mpr (he.injective.ne hab)) (sub_ne_zero.mpr (he.injective.ne hxy))
    (perp (h hx) (h hy)) (perp (h hz) (h hw)) (perp (h hz') (h hw'))))

end TopologyByExample.PlanarLipschitz
