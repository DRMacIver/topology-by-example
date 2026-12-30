/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.UnitInterval
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Oscillatory attachment along an axis

At a site x the attaching function oscillates through the full
interval [-1,1]. Multiplying by the distance to x makes it continuous,
which will allow the resolution to be defined by closed equations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

/-- The oscillating function at the site x. -/
noncomputable def wave (x t : ℝ) : ℝ := Real.sin (t - x)⁻¹

/-- The weighted attaching function, continuous even at the site itself. -/
noncomputable def signal (x t : ℝ) : ℝ := |t - x| * wave x t

/-- Values of the attaching function lie in the fibre interval. -/
theorem abs_wave (x t : ℝ) : |wave x t| ≤ 1 :=
  Real.abs_sin_le_one _

/-- The weighted function is bounded by distance from the site. -/
theorem abs_signal (x t : ℝ) : |signal x t| ≤ |t - x| := by
  rw [signal, abs_mul, abs_abs]
  exact mul_le_of_le_one_right (abs_nonneg _) (abs_wave _ _)

@[simp] theorem signal_self (x : ℝ) : signal x x = 0 := by simp [signal]

/-- Away from its centre the unweighted function is continuous. -/
theorem continuousAt_wave {x t : ℝ} (h : t ≠ x) : ContinuousAt (wave x) t :=
  Real.continuous_sin.continuousAt.comp
    ((continuousAt_id.sub continuousAt_const).inv₀ (sub_ne_zero.mpr h))

@[fun_prop] theorem continuous_signal (x : ℝ) : Continuous (signal x) := by
  rw [continuous_iff_continuousAt]
  intro t
  by_cases ht : t = x
  · subst t
    change Tendsto (signal x) (𝓝 x) (𝓝 (signal x x))
    rw [signal_self]
    apply squeeze_zero_norm (a := fun t ↦ |t - x|) (fun t ↦ by
      rw [Real.norm_eq_abs]; exact abs_signal _ _)
    simpa using ((continuous_id.sub (continuous_const (y := x))).abs.tendsto x)
  exact (continuousAt_id.sub continuousAt_const).abs.mul (continuousAt_wave ht)

/-- Every prescribed value occurs arbitrarily close to the right of x. -/
theorem wave_near (x z : ℝ) (hz : |z| ≤ 1) {ε : ℝ} (hε : 0 < ε) :
    ∃ r : ℝ, x < r ∧ |r - x| < ε ∧ wave x r = z := by
  have hp : 0 < 2 * Real.pi := by positivity
  obtain ⟨n, hn⟩ := exists_nat_gt ((ε⁻¹ - Real.arcsin z) / (2 * Real.pi))
  let θ := Real.arcsin z + n * (2 * Real.pi)
  have ht : ε⁻¹ < θ := by
    unfold θ
    linarith [(div_lt_iff₀ hp).mp hn]
  have ht' : 0 < θ := (inv_pos.mpr hε).trans ht
  refine ⟨x + θ⁻¹, lt_add_of_pos_right _ (inv_pos.mpr ht'), ?_, ?_⟩
  · rw [add_sub_cancel_left, abs_of_pos (inv_pos.mpr ht')]
    exact (inv_lt_comm₀ ht' hε).mpr ht
  · rw [wave, add_sub_cancel_left, inv_inv, Real.sin_add_nat_mul_two_pi]
    exact Real.sin_arcsin (abs_le.mp hz).1 (abs_le.mp hz).2

/-- The sites around which S is dense in a real neighbourhood. -/
def interiorSites {E : Set ℝ} (S : Set E) : Set E :=
  Subtype.val ⁻¹' interior (closure (Subtype.val '' S))

/-- The only category property of the set of sites needed below.
It holds for every Luzin subset of the line. -/
def Thin (E : Set ℝ) : Prop :=
  ∀ S : Set E, (S \ interiorSites S).Countable

/-- Along a relatively dense set of sites the attaching functions
still approach every value in the fibre, even after deleting x. -/
theorem oscillates {E : Set ℝ} {S : Set E} {x : E} (hx : x ∈ interiorSites S)
    (z : ℝ) (hz : |z| ≤ 1) {ε : ℝ} (hε : 0 < ε) :
    ∃ y ∈ S, y ≠ x ∧ |(y : ℝ) - x| < ε ∧ |wave x y - z| < ε := by
  obtain ⟨δ, hd, hs⟩ := Metric.mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp hx)
  obtain ⟨r, hr, hr', he⟩ := wave_near x z hz (lt_min hd hε)
  obtain ⟨hrd, hrε⟩ := lt_min_iff.mp hr'
  have hrS : r ∈ closure (Subtype.val '' S) :=
    hs (by rwa [Metric.mem_ball, Real.dist_eq])
  have hc : ContinuousAt (wave x) r := continuousAt_wave hr.ne'
  have hv : wave x ⁻¹' Metric.ball z ε ∈ 𝓝 r :=
    hc.preimage_mem_nhds (he.symm ▸ Metric.ball_mem_nhds z hε)
  have hw : Metric.ball (x : ℝ) ε ∈ 𝓝 r :=
    Metric.isOpen_ball.mem_nhds (by rwa [Metric.mem_ball, Real.dist_eq])
  obtain ⟨_, ⟨hy, hy', hy''⟩, y, hys, rfl⟩ := mem_closure_iff_nhds.mp hrS _
    (inter_mem (Ioi_mem_nhds hr) (inter_mem hw hv))
  refine ⟨y, hys, fun h ↦ (show (x : ℝ) < y from hy).ne (congrArg Subtype.val h.symm),
    ?_, ?_⟩
  · simpa only [Metric.mem_ball, Real.dist_eq] using hy'
  · simpa only [mem_preimage, Metric.mem_ball, Real.dist_eq] using hy''

end TopologyByExample.LuzinResolution
