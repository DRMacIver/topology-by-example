/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Persistence of isolated zeros

The minimum modulus principle on a small disk gives nearby zeros
of a continuously varying family of holomorphic functions. The
parameter may belong to an arbitrary topological space. The zero
can have any finite multiplicity and no branch of roots is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Bornology Filter Function Metric Set Topology

namespace TopologyByExample

/-- If the modulus at an interior point is strictly smaller than on
the entire frontier of a bounded set, there is a zero inside it. -/
theorem exists_zero_of_lt_on_frontier {f : ℂ → ℂ} {U : Set ℂ} {z : ℂ}
    (hb : IsBounded U) (hd : DifferentiableOn ℂ f (closure U)) (hz : z ∈ U)
    (hl : ∀ w ∈ frontier U, ‖f z‖ < ‖f w‖) : ∃ w ∈ U, f w = 0 := by
  by_contra! hn
  have ha : ∀ w ∈ closure U, f w ≠ 0 := by
    rw [closure_eq_self_union_frontier]
    rintro w (hw | hw)
    · exact hn w hw
    · exact norm_pos_iff.mp ((norm_nonneg _).trans_lt (hl w hw))
  obtain ⟨w, hw, hmax⟩ := Complex.exists_mem_frontier_isMaxOn_norm hb ⟨z, hz⟩
    (hd.inv ha).diffContOnCl
  have hle : ‖(f z)⁻¹‖ ≤ ‖(f w)⁻¹‖ := hmax (subset_closure hz)
  rw [norm_inv, norm_inv] at hle
  exact ((inv_lt_inv₀ (norm_pos_iff.mpr (ha w (frontier_subset_closure hw)))
    (norm_pos_iff.mpr (hn z hz))).mpr (hl w hw)).not_ge hle

variable {X : Type*} [TopologicalSpace X] {f : X → ℂ → ℂ} {x : X} {z : ℂ} {U : Set ℂ}

/-- An isolated zero persists in every neighbourhood under jointly
continuous perturbations holomorphic in the second variable. -/
theorem eventually_exists_zero_of_isolated (hc : Continuous (uncurry f))
    (hd : ∀ y, DifferentiableOn ℂ (f y) U)
    (hz : f x z = 0) (hi : ∀ᶠ w in 𝓝[≠] z, f x w ≠ 0) (hu : U ∈ 𝓝 z) :
    ∀ᶠ y in 𝓝 x, ∃ w ∈ U, f y w = 0 := by
  obtain ⟨r, hr, hsub⟩ := Metric.mem_nhds_iff.mp hu
  obtain ⟨s, hs, hn⟩ := Metric.mem_nhdsWithin_iff.mp hi
  obtain ⟨t, ht, hlt⟩ := exists_between (lt_min hr hs)
  have he : ∀ᶠ y in 𝓝 x, ∀ w ∈ sphere z t, ‖f y z‖ < ‖f y w‖ := by
    apply (isCompact_sphere z t).eventually_forall_of_forall_eventually
    intro w hw
    have hw' := mem_sphere.mp hw
    have hne : w ≠ z := dist_pos.mp (ht.trans_eq hw'.symm)
    have hwz := hn ⟨mem_ball.mpr (hw'.trans_lt (lt_min_iff.mp hlt).2), hne⟩
    have hcont : Continuous (fun p : X × ℂ ↦ ‖f p.1 z‖) :=
      (hc.comp (continuous_fst.prodMk continuous_const)).norm
    exact (isOpen_lt hcont hc.norm).mem_nhds
      (show ‖f x z‖ < ‖f x w‖ by rw [hz, norm_zero]; exact norm_pos_iff.mpr hwz)
  have hcl : closure (ball z t) ⊆ U :=
    closure_ball_subset_closedBall.trans
      ((closedBall_subset_ball (lt_min_iff.mp hlt).1).trans hsub)
  filter_upwards [he] with y hy
  obtain ⟨w, hw, hw'⟩ := exists_zero_of_lt_on_frontier isBounded_ball
    ((hd y).mono hcl) (mem_ball_self ht) (by rw [frontier_ball _ ht.ne']; exact hy)
  exact ⟨w, hcl (subset_closure hw), hw'⟩

/-- For a continuous family of nonzero entire functions, having a zero
in a prescribed open set is an open condition. -/
theorem isOpen_setOf_exists_zero (hc : Continuous (uncurry f))
    (hd : ∀ y, Differentiable ℂ (f y)) (hn : ∀ y, ∃ w, f y w ≠ 0) (hu : IsOpen U) :
    IsOpen {x | ∃ z ∈ U, f x z = 0} := by
  apply isOpen_iff_mem_nhds.mpr
  rintro x ⟨z, hz, h⟩
  apply eventually_exists_zero_of_isolated hc (fun y ↦ (hd y).differentiableOn) h _ (hu.mem_nhds hz)
  refine ((hd x).analyticAt z).eventually_eq_zero_or_eventually_ne_zero.resolve_left ?_
  intro he
  have ha : AnalyticOnNhd ℂ (f x) univ := fun w _ ↦ (hd x).analyticAt w
  obtain ⟨w, hw⟩ := hn x
  exact hw (congrFun (ha.eq_of_eventuallyEq (g := 0) analyticOnNhd_const he) w)

end TopologyByExample
