/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.TwistedLongRay
public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic

/-!
# Stretching directions in the plane

The positive reals act on the plane by the maps which stretch the first coordinate and then restore
the norm. On each circle the points `± r` are attracting, and the points `± r i` are repelling. The
closed unit disc with this action is a fibre for the twisted products with the long ray.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.Directions

/-- The vector of length `r` in the direction of `z`. -/
noncomputable def radial (r : ℝ) (z : ℂ) : ℂ := (r / ‖z‖) • z

theorem norm_radial {r : ℝ} (hr : 0 ≤ r) {z : ℂ} (hz : z = 0 → r = 0) : ‖radial r z‖ = r := by
  by_cases h : z = 0
  · simp [radial, h, hz h]
  · have h' : ‖z‖ ≠ 0 := norm_ne_zero_iff.2 h
    rw [radial, norm_smul, Real.norm_of_nonneg (by positivity), div_mul_cancel₀ _ h']

theorem radial_smul {k : ℝ} (hk : 0 < k) (r : ℝ) (z : ℂ) : radial r (k • z) = radial r z := by
  by_cases h : z = 0
  · simp [radial, h]
  · have h' : ‖z‖ ≠ 0 := norm_ne_zero_iff.2 h
    rw [radial, radial, norm_smul, Real.norm_of_nonneg hk.le, smul_smul]
    congr 1
    field_simp

theorem radial_norm (z : ℂ) : radial ‖z‖ z = z := by
  by_cases h : z = 0
  · simp [radial, h]
  · rw [radial, div_self (norm_ne_zero_iff.2 h), one_smul]

theorem radial_radial {s : ℝ} (hs : 0 < s) (r : ℝ) (z : ℂ) :
    radial r (radial s z) = radial r z := by
  by_cases h : z = 0
  · simp [radial, h]
  · exact radial_smul (div_pos hs (norm_pos_iff.2 h)) r z

theorem continuous_radial {X : Type*} [TopologicalSpace X] {r : X → ℝ} {z : X → ℂ}
    (hr : Continuous r) (hz : Continuous z) (hr0 : ∀ x, 0 ≤ r x) (h : ∀ x, z x = 0 → r x = 0) :
    Continuous fun x ↦ radial (r x) (z x) := by
  refine continuous_iff_continuousAt.2 fun x ↦ ?_
  by_cases hx : z x = 0
  · have h0 : radial (r x) (z x) = 0 := by simp [radial, hx]
    change Tendsto _ _ (𝓝 (radial (r x) (z x)))
    rw [h0, tendsto_zero_iff_norm_tendsto_zero]
    have h1 : (fun y ↦ ‖radial (r y) (z y)‖) = r := funext fun y ↦ norm_radial (hr0 y) (h y)
    rw [h1, ← h x hx]
    exact hr.continuousAt
  · exact (hr.continuousAt.div hz.norm.continuousAt (norm_ne_zero_iff.2 hx)).smul hz.continuousAt

/-- The linear map which stretches the first coordinate. -/
def stretch (c : ℝ) (v : ℂ) : ℂ := ⟨c * v.re, v.im⟩

theorem stretch_eq (c : ℝ) (v : ℂ) :
    stretch c v = ((c * v.re : ℝ) : ℂ) + (v.im : ℂ) * Complex.I := by
  apply Complex.ext <;> simp [stretch]

theorem stretch_smul (c k : ℝ) (v : ℂ) : stretch c (k • v) = k • stretch c v := by
  apply Complex.ext <;> simp [stretch]
  ring

theorem stretch_stretch (a b : ℝ) (v : ℂ) : stretch a (stretch b v) = stretch (a * b) v := by
  apply Complex.ext <;> simp [stretch]
  ring

theorem stretch_one (v : ℂ) : stretch 1 v = v := by
  apply Complex.ext <;> simp [stretch]

theorem eq_zero_of_stretch {c : ℝ} (hc : 0 < c) {v : ℂ} (h : stretch c v = 0) : v = 0 := by
  have h1 : c * v.re = 0 := congrArg Complex.re h
  have h2 : v.im = 0 := congrArg Complex.im h
  exact Complex.ext ((mul_eq_zero.1 h1).resolve_left hc.ne') h2

/-- Stretching with the norm restored. -/
noncomputable def turn (c : ℝ) (v : ℂ) : ℂ := radial ‖v‖ (stretch c v)

theorem norm_turn {c : ℝ} (hc : 0 < c) (v : ℂ) : ‖turn c v‖ = ‖v‖ :=
  norm_radial (norm_nonneg _) fun h ↦ by rw [eq_zero_of_stretch hc h, norm_zero]

theorem turn_one (v : ℂ) : turn 1 v = v := by rw [turn, stretch_one, radial_norm]

theorem turn_turn {a b : ℝ} (hb : 0 < b) (v : ℂ) : turn a (turn b v) = turn (a * b) v := by
  by_cases hv : v = 0
  · simp [turn, hv, radial, stretch]
  have h1 : stretch b v ≠ 0 := fun h ↦ hv (eq_zero_of_stretch hb h)
  have hk : 0 < ‖v‖ / ‖stretch b v‖ := div_pos (norm_pos_iff.2 hv) (norm_pos_iff.2 h1)
  rw [turn, norm_turn hb]
  change radial ‖v‖ (stretch a ((‖v‖ / ‖stretch b v‖) • stretch b v)) = _
  rw [stretch_smul, radial_smul hk, stretch_stretch, turn]

/-- The number `±1`. -/
theorem turn_real {c : ℝ} (hc : 0 < c) (x : ℝ) : turn c (x : ℂ) = x := by
  have h : stretch c (x : ℂ) = c • (x : ℂ) := by apply Complex.ext <;> simp [stretch]
  rw [turn, h, radial_smul hc, radial_norm]

/-- Strong stretching moves the directions to the first axis. -/
theorem tendsto_turn {c : ℕ → ℝ} (hc : Tendsto c atTop atTop) {v : ℕ → ℂ} (hv : ∀ n, ‖v n‖ = 1)
    {σ δ : ℝ} (hσ : |σ| = 1) (hδ : 0 < δ) (hvδ : ∀ n, δ ≤ σ * (v n).re) :
    Tendsto (fun n ↦ turn (c n) (v n)) atTop (𝓝 (σ : ℂ)) := by
  have hσ0 : σ ≠ 0 := fun h ↦ by simp [h] at hσ
  have hσσ : σ * σ = 1 := by rw [← abs_mul_abs_self, hσ, one_mul]
  have him : Tendsto (fun n ↦ (v n).im / (c n * (σ * (v n).re))) atTop (𝓝 0) := by
    refine squeeze_zero_norm' (a := fun n ↦ (c n * δ)⁻¹) ?_
      (hc.atTop_mul_const hδ).inv_tendsto_atTop
    filter_upwards [hc.eventually_gt_atTop 0] with n hn
    have h1 := hvδ n
    have h2 : 0 < c n * δ := mul_pos hn hδ
    have h3 : c n * δ ≤ c n * (σ * (v n).re) := mul_le_mul_of_nonneg_left h1 hn.le
    rw [Real.norm_eq_abs, abs_div, abs_of_pos (h2.trans_le h3), inv_eq_one_div]
    have h4 : |(v n).im| ≤ 1 := (Complex.abs_im_le_norm _).trans (hv n).le
    exact div_le_div₀ zero_le_one h4 h2 h3
  let z : ℕ → ℂ := fun n ↦ (σ : ℂ) + ((v n).im / (c n * (σ * (v n).re)) : ℝ) * Complex.I
  have hz : Tendsto z atTop (𝓝 (σ : ℂ)) := by
    have h1 := ((Complex.continuous_ofReal.tendsto 0).comp him).mul_const Complex.I
    simpa [z] using h1.const_add (σ : ℂ)
  have hσc : (σ : ℂ) ≠ 0 := by exact_mod_cast hσ0
  have hr : ContinuousAt (radial 1) (σ : ℂ) :=
    (continuousAt_const.div continuous_norm.continuousAt (norm_ne_zero_iff.2 hσc)).smul
      continuousAt_id
  have hrσ : radial 1 (σ : ℂ) = σ := by
    have h1 : ‖(σ : ℂ)‖ = 1 := by rw [Complex.norm_real, Real.norm_eq_abs, hσ]
    conv_lhs => rw [← h1]
    exact radial_norm _
  have h := hr.tendsto.comp hz
  rw [hrσ] at h
  refine h.congr' ?_
  filter_upwards [hc.eventually_gt_atTop 0] with n hn
  have h1 : 0 < σ * (v n).re := hδ.trans_le (hvδ n)
  have hk : 0 < c n * (σ * (v n).re) := mul_pos hn h1
  have h3 : (v n).re ≠ 0 := fun h ↦ by simp [h] at h1
  have h2 : stretch (c n) (v n) = (c n * (σ * (v n).re)) • z n := by
    apply Complex.ext
    · simp only [stretch, z, Complex.real_smul, Complex.mul_re, Complex.add_re, Complex.ofReal_re,
        Complex.ofReal_im, Complex.I_re, Complex.I_im, Complex.add_im, Complex.mul_im]
      linear_combination (-(c n * (v n).re)) * hσσ
    · simp only [stretch, z, Complex.real_smul, Complex.mul_im, Complex.add_im, Complex.ofReal_re,
        Complex.ofReal_im, Complex.I_re, Complex.I_im, Complex.add_re, Complex.mul_re]
      field_simp
      ring
  change radial 1 (z n) = turn (c n) (v n)
  rw [turn, hv, h2, radial_smul hk]

/-- The closed unit disc. -/
abbrev Disc : Type := Metric.closedBall (0 : ℂ) 1

open Classical in
/-- The disc as a fibre for twisted products; all fibres are compact, so the size is zero. -/
noncomputable instance : ScaledSpace Disc where
  act c v := if hc : 0 < c then ⟨turn c v.val, by
    rw [mem_closedBall_zero_iff, norm_turn hc]
    exact mem_closedBall_zero_iff.1 v.property⟩ else v
  size _ := 0
  act_one v := by
    simp only [zero_lt_one, dite_true]
    exact Subtype.ext (turn_one _)
  act_mul a b v ha hb := by
    simp only [ha, hb, mul_pos ha hb, dite_true]
    exact Subtype.ext (turn_turn hb _)
  continuousOn_act := by
    rw [continuousOn_iff_continuous_domRestrict]
    refine continuous_induced_rng.2 ?_
    have h : Continuous fun q : {q : ℝ × Disc | 0 < q.1} ↦ turn q.val.1 q.val.2.val := by
      refine continuous_radial (by fun_prop) ?_ (fun _ ↦ norm_nonneg _) fun q hq ↦ ?_
      · simp only [stretch_eq]
        fun_prop
      · rw [eq_zero_of_stretch q.property hq, norm_zero]
    refine h.congr fun q ↦ ?_
    have hq : 0 < q.val.1 := q.property
    simp [hq]
  continuous_size := continuous_const
  size_nonneg _ := le_rfl
  size_act _ _ _ := (mul_zero _).symm
  isCompact_size_le n := by
    have : CompactSpace Disc := isCompact_iff_compactSpace.1 (isCompact_closedBall _ _)
    exact (isClosed_le continuous_const continuous_const).isCompact

theorem coe_act {c : ℝ} (hc : 0 < c) (v : Disc) :
    (ScaledSpace.act c v : Disc).val = turn c v.val := by
  simp [ScaledSpace.act, hc]

theorem size_eq (v : Disc) : ScaledSpace.size v = 0 := rfl

end TopologyByExample.OpenProblems.Resolved.Directions
