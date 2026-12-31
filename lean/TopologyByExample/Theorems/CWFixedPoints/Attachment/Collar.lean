/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Attachment.Attachment
public import TopologyByExample.Theorems.CWFixedPoints.Local.Interval

/-!
# Radial coordinates for an attachment

Expand an inner ball to reach the boundary, leaving a central ball fixed.
A direction-dependent depth allows the boundary of the inner ball to
remain in the open cell in certain directions. Between the two outer
radii a family of paths describes the extension of a map of the boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

/-- Normalized interpolation time as a radius traverses an annulus. -/
def ramp (a b : ℝ) : C(ℝ, I) :=
  ⟨fun x ↦ clamp ((x - a) / (b - a)), by fun_prop⟩

theorem ramp_zero {a b x : ℝ} (h : a < b) (hx : x ≤ a) : ramp a b x = 0 :=
  clamp_zero (div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hx) (sub_nonneg.mpr h.le))

theorem ramp_one {a b x : ℝ} (h : a < b) (hx : b ≤ x) : ramp a b x = 1 :=
  clamp_one ((one_le_div (sub_pos.mpr h)).mpr (sub_le_sub_right hx a))

theorem ramp_lt {a b x : ℝ} (h : a < b) (hx : x < b) : (ramp a b x : ℝ) < 1 := by
  apply lt_of_le_of_ne (ramp a b x).property.2
  intro he
  have ht : clamp ((x - a) / (b - a)) = 1 := Subtype.ext he
  exact ((div_lt_one (sub_pos.mpr h)).mpr (sub_lt_sub_right hx _)).not_ge
    (projIcc_eq_one.mp ht)

/-- Three radii separating the stationary core, inner ball and terminal collar. -/
structure Collar where
  /-- Radius through which the original disk is unchanged. -/
  core : ℝ
  /-- Radius at which the path in the collar begins. -/
  start : ℝ
  /-- Radius at which the path is complete. -/
  stop : ℝ
  /-- The stationary core is a neighbourhood of zero. -/
  pos : 0 < core
  /-- The transition to the start of the path has positive width. -/
  lt_start : core < start
  /-- The path has positive radial width. -/
  lt_stop : start < stop
  /-- There is room for a terminal collar. -/
  lt_one : stop < 1

namespace Collar

variable (C : Collar)

theorem start_pos : 0 < C.start := C.pos.trans C.lt_start

theorem start_lt : C.start < 1 := C.lt_stop.trans C.lt_one

theorem core_lt : C.core < 1 := C.lt_start.trans C.start_lt

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [Nontrivial E]

local notation "S" => sphere (0 : E) 1

/-- Expansion before entering the collar, with prescribed depth at its edge. -/
def inner (a : S → I) (x : E) : E :=
  let t := (ramp C.core C.start ‖x‖ : ℝ)
  (1 - t) • x + t • ((1 - (a (direction x) : ℝ)) • (direction x).val)

theorem inner_core (a : S → I) {x : E} (hx : ‖x‖ ≤ C.core) : C.inner a x = x := by
  simp only [inner, ramp_zero C.lt_start hx, show ((0 : I) : ℝ) = 0 from rfl,
    sub_zero, one_smul, zero_smul, add_zero]

theorem inner_start (a : S → I) {x : E} (hx : C.start ≤ ‖x‖) :
    C.inner a x = (1 - (a (direction x) : ℝ)) • (direction x).val := by
  simp only [inner, ramp_one C.lt_start hx, show ((1 : I) : ℝ) = 1 from rfl,
    sub_self, zero_smul, one_smul, zero_add]

theorem norm_inner_lt (a : S → I) {x : E} (hx : ‖x‖ < C.start) :
    ‖C.inner a x‖ < 1 := by
  let t := ramp C.core C.start ‖x‖
  have ht : (t : ℝ) < 1 := ramp_lt C.lt_start hx
  have hb : ‖(1 - (a (direction x) : ℝ)) • (direction x).val‖ ≤ 1 := by
    rw [norm_smul, Real.norm_of_nonneg (sub_nonneg.mpr (a _).property.2),
      mem_sphere_zero_iff_norm.mp (direction x).property, mul_one]
    exact sub_le_self _ (a _).property.1
  refine (norm_add_le ((1 - (t : ℝ)) • x) ((t : ℝ) • _)).trans_lt ?_
  rw [norm_smul, norm_smul, Real.norm_of_nonneg (sub_nonneg.mpr ht.le),
    Real.norm_of_nonneg t.property.1]
  have h₁ := mul_lt_mul_of_pos_left (hx.trans C.start_lt) (sub_pos.mpr ht)
  have h₂ := mul_le_of_le_one_right t.property.1 hb
  linarith

theorem continuous_inner {T : Type} [TopologicalSpace T] (a : T → S → I)
    (ha : Continuous (Function.uncurry a)) :
    Continuous fun p : T × E ↦ C.inner (a p.1) p.2 := by
  rw [continuous_iff_continuousAt]
  rintro ⟨t, x⟩
  by_cases hx : ‖x‖ < C.core
  · apply continuousAt_snd.congr
    filter_upwards [(continuous_snd.norm.continuousAt.eventually (gt_mem_nhds hx))]
      with p hp
    exact (C.inner_core _ (le_of_lt hp)).symm
  have hx' : x ≠ 0 := norm_ne_zero_iff.mp (C.pos.trans_le (not_lt.mp hx)).ne'
  have hd : ContinuousAt (fun p : T × E ↦ direction p.2) (t, x) :=
    (continuousAt_direction hx').comp_of_eq continuousAt_snd rfl
  have hA : ContinuousAt (fun p : T × E ↦ a p.1 (direction p.2)) (t, x) :=
    ha.continuousAt.comp (continuousAt_fst.prodMk hd)
  have hq : ContinuousAt (fun p : T × E ↦ (ramp C.core C.start ‖p.2‖ : ℝ)) (t, x) :=
    (continuous_subtypeVal.comp ((ramp C.core C.start).continuous.comp
      continuous_snd.norm)).continuousAt
  exact ((continuousAt_const.sub hq).smul continuousAt_snd).add (hq.smul
    ((continuousAt_const.sub (continuous_subtypeVal.continuousAt.comp hA)).smul
      (continuous_subtypeVal.continuousAt.comp hd)))

end Collar

end TopologyByExample.FixedPointIndex
