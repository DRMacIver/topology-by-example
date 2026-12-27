/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalArgumentLifts
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Topology.Piecewise
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.Algebra.Group.ZPow

/-!
# A continuous argument is impossible around a bounded region

On the boundary of any bounded planar set the direction from a point
of the interior has no continuous real lift. Such a lift would extend
to the plane by Tietze's theorem. Taking its exponential on the bounded
set would extend the direction map continuously over the plane, which
is impossible on restriction to a large circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Function Metric Set Topology

namespace TopologyByExample

variable {D S : Set ℂ} {p : ℂ}

/-- The direction from a fixed point is continuous away from that point. -/
theorem continuousOn_direction (p : ℂ) :
    ContinuousOn (fun z : ℂ ↦ Circle.exp (Complex.arg (z - p))) {p}ᶜ := by
  intro z hz
  have harg := Complex.continuousAt_arg_coe_angle (sub_ne_zero.mpr (show z ≠ p from hz))
  have hs : ContinuousAt (fun z : ℂ ↦ z - p) z := continuousAt_id.sub continuousAt_const
  have ht := harg.comp_of_eq hs rfl
  exact (AddCircle.homeomorphCircle'.continuous.continuousAt.comp ht).continuousWithinAt

/-- A circle-valued map on the plane that agrees outside a bounded
set with an integer power of the direction map has exponent zero. -/
theorem eq_zero_of_continuous_eqOn_direction_zpow {f : ℂ → Circle} {n : ℤ}
    (hb : IsBounded D) (hf : Continuous f)
    (he : EqOn f (fun z : ℂ ↦ Circle.exp (Complex.arg (z - p)) ^ n) Dᶜ) : n = 0 := by
  have hn : (⟨f, hf⟩ : C(ℂ, Circle)).Nullhomotopic :=
    (id_nullhomotopic ℂ).comp_right ⟨f, hf⟩
  obtain ⟨L, hl⟩ := exists_lift_of_nullhomotopic Circle.isCoveringMap_exp
    Circle.exp_surjective hn
  obtain ⟨R, hR, hs⟩ := hb.subset_ball_lt 0 p
  let i : Circle → ℂ := fun z ↦ p + R • (z : ℂ)
  have hi : Continuous i := continuous_const.add
    ((show Continuous (fun z : Circle ↦ (z : ℂ)) from continuous_subtypeVal).const_smul R)
  apply eq_zero_of_exp_eq_zpow (L.comp ⟨i, hi⟩)
  intro z
  have hz : i z ∈ Dᶜ := by
    intro h
    have hlt := mem_ball.mp (hs h)
    rw [dist_eq_norm, show i z - p = R • (z : ℂ) from add_sub_cancel_left ..,
      norm_smul, Circle.norm_coe, mul_one, Real.norm_of_nonneg hR.le] at hlt
    exact lt_irrefl R hlt
  refine (hl _).trans ((he hz).trans ?_)
  change Circle.exp (Complex.arg ((p + R • (z : ℂ)) - p)) ^ n = z ^ n
  rw [add_sub_cancel_left, Complex.real_smul, Complex.arg_ofReal_mul hR, Circle.exp_arg]

/-- A continuous circle-valued map on the plane cannot agree with the
direction map outside a bounded set. -/
theorem not_continuous_of_eqOn_direction {f : ℂ → Circle} (hb : IsBounded D)
    (he : EqOn f (fun z : ℂ ↦ Circle.exp (Complex.arg (z - p))) Dᶜ) : ¬Continuous f :=
  fun hf ↦ one_ne_zero (eq_zero_of_continuous_eqOn_direction_zpow (n := 1) (p := p)
    hb hf (by simpa only [zpow_one] using he))

/-- Multiplication by a map extending over a bounded region cannot
cancel a nonzero power of the direction around an interior point.
Only the restriction to the frontier needs to have a real lift. -/
theorem eq_zero_of_argument_direction_zpow_mul {n : ℤ} {f : ℂ → Circle}
    (hb : IsBounded D) (hp : p ∈ interior D) (hs : frontier D ⊆ S)
    (hf : ContinuousOn f (closure D)) (u : C(S, ℝ))
    (hu : ∀ z : S, Circle.exp (u z) = Circle.exp (Complex.arg (z.val - p)) ^ n * f z) :
    n = 0 := by
  classical
  let v : C(frontier D, ℝ) :=
    ⟨fun z ↦ u (inclusion hs z), u.continuous.comp (continuous_inclusion hs)⟩
  obtain ⟨w, hw⟩ := v.exists_restrict_eq isClosed_frontier
  let g := fun z : ℂ ↦ Circle.exp (Complex.arg (z - p)) ^ n
  let F := fun z : ℂ ↦ Circle.exp (w z) / f z
  refine eq_zero_of_continuous_eqOn_direction_zpow (p := p) hb ?_ (D.piecewise_eqOn_compl F g)
  have he : ContinuousOn (fun z : ℂ ↦ Circle.exp (Complex.arg (z - p))) (closure Dᶜ) :=
    (continuousOn_direction p).mono
      (by rw [closure_compl]; exact compl_subset_compl.mpr (singleton_subset_iff.mpr hp))
  apply continuous_piecewise _
    ((Circle.exp.continuous.comp w.continuous).continuousOn.div' hf) (he.zpow n)
  intro z hz
  have h : w z = u (inclusion hs ⟨z, hz⟩) := DFunLike.congr_fun hw ⟨z, hz⟩
  exact div_eq_iff_eq_mul.mpr ((congrArg Circle.exp h).trans (hu _))

/-- Every set containing the boundary of a bounded region prevents a
continuous choice of arguments around an interior point of that region. -/
theorem not_exists_argument_of_frontier_subset (hb : IsBounded D) (hp : p ∈ interior D)
    (hs : frontier D ⊆ S) :
    ¬ ∃ u : C(S, ℝ), ∀ z : S, Circle.exp (u z) = Circle.exp (Complex.arg (z.val - p)) := by
  rintro ⟨u, hu⟩
  apply one_ne_zero (α := ℤ)
  exact eq_zero_of_argument_direction_zpow_mul (f := fun _ ↦ 1)
    hb hp hs continuousOn_const u (by simpa only [zpow_one, mul_one] using hu)

end TopologyByExample
