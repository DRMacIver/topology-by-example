/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Orientation.Window
public import TopologyByExample.Theorems.LefschetzComparison
import TopologyByExample.Theorems.CWFixedPoints.Local.IntervalIndex
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Testing the orientation of a stationary affine germ

Let an isotopy fix a point and end there with linear part A. The
complementary map id − A is a germ of fixed point index one. In the
chart, subtract the isotopy evaluated at a time decreasing from one
near the centre to zero on the boundary. Injectivity at each time
excludes every other fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cancellation

open Lefschetz

variable {X E : Type} [MetricSpace X] [CompactSpace X] [CWComplexSpace X]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E] [TietzeExtension.{0, 0} E]
    {e : E → X} {x : E} {A : E →ₗ[ℝ] E} {J : Isotopy X}

/-- Realize the complementary germ by a map of local index one. -/
theorem Germ.displacement_charge (L : Index X) (he : IsOpenEmbedding e)
    (hg : Germ (J.map 1) e x A) (hJ : ∀ t, J.map t (e x) = e x) :
    ∃ g : C(X, X), Germ g e x (LinearMap.id - A) ∧ L.eval {e x} g = 1 := by
  obtain ⟨c, v, hc, ha, hv, hv₁⟩ := hg.motion_window he hJ
  let τ : C(E, I) := ⟨fun y ↦ ⟨cutoff y, cutoff_mem y⟩, cutoff.continuous.subtype_mk _⟩
  let F : C(E, E) := ⟨fun y ↦ y - v (τ y, y),
    continuous_id.sub (v.continuous.comp (τ.continuous.prodMk continuous_id))⟩
  have hb (y : E) (hy : ‖y‖ = 1) : F y = 0 := by
    have hτ : τ y = 0 := Subtype.ext (cutoff_unit hy)
    have h₀ : v (0, y) = y := c.injective (he.injective
      ((hv 0 y hy.le).trans (J.start _)))
    change y - v (τ y, y) = 0
    rw [hτ, h₀, sub_self]
  let f := ContinuousMap.const X (e x)
  obtain ⟨g, hom, hgin, hgout⟩ := replace_in_ball (he.comp c.isOpenEmbedding)
    f (ContinuousMap.const E 0) F (fun _ _ ↦ congrArg e hc.symm) hb
  refine ⟨g, germ_of_window hc (ha _) ?_, ?_⟩
  · filter_upwards [closedBall_mem_nhds (0 : E)
      (show (0 : ℝ) < 1 / 2 by norm_num)] with y hy
    have hn := mem_closedBall_zero_iff.mp hy
    have hn' := hn.trans (by norm_num : (1 : ℝ) / 2 ≤ 1)
    have hτ : τ y = 1 := Subtype.ext (cutoff_small hn)
    refine (hgin y hn').trans ?_
    change e (c (y - v (τ y, y))) = e (c (y - A y))
    rw [hτ, hv₁ y hn']
  have hs (z : X) (hz : g z = z) : z ∈ ({e x} : Set X) := by
    by_cases h : z ∈ (e ∘ c) '' ball 0 1
    · obtain ⟨y, hy, rfl⟩ := h
      have hn := (mem_ball_zero_iff.mp hy).le
      have hfy : y - v (τ y, y) = y :=
        (he.comp c.isOpenEmbedding).injective ((hgin y hn).symm.trans hz)
      have h₀ : v (τ y, y) = 0 := sub_eq_self.mp hfy
      have hi := hv (τ y) y hn
      rw [h₀, hc, ← hJ (τ y)] at hi
      exact ((J.map (τ y)).injective hi).symm
    exact (hz.symm.trans (hgout z h) : z = e x)
  rw [L.support hs, ← number_homotopic hom]
  exact number_interval (ContinuousMap.const X 0) (ContinuousMap.const I (e x))

assert_standard_axioms Germ.displacement_charge

end TopologyByExample.FixedPointIndex.Cancellation
