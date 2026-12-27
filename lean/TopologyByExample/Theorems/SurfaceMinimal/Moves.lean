/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceMinimal.Shear
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Topology.Order.IntermediateValue

/-!
# Local compressions and stretches

We compress the height of a band, extend an initial horizontal segment
and lift a horizontal segment to a sloped one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.SurfaceMinimal

noncomputable section

/-!
## Vertical compression in a prescribed band

Two shears move the two boundary lines of an inner band close
to its middle, leaving the exterior of the larger band fixed.
-/

section

theorem squeeze {a b ε : ℝ} (ha : 0 < a) (hb : a < b) (hε : 0 < ε) (y : ℝ) :
    ∃ f : Motion, Vertical f ∧ Supported f (box (-2) 2 (y - b) (y + b)) ∧
      ∀ p : Plane, |p.1| ≤ 1 → |p.2 - y| ≤ a → |(f p).2 - y| < ε := by
  obtain ⟨c, hc, h⟩ := exists_between (lt_min ha hε)
  obtain ⟨hca, hce⟩ := lt_min_iff.mp h
  let d := fun x ↦ (a-c) * plateau 0 1 2 x
  have hd : ∀ x, 0 ≤ d x := fun x ↦ mul_nonneg (sub_nonneg.mpr hca.le)
    (plateau_mem _ _ _ _).1
  have hd' : ∀ x, d x < a := fun x ↦
    (mul_le_of_le_one_right (sub_nonneg.mpr hca.le) (plateau_mem _ _ _ _).2).trans_lt
      (sub_lt_self _ hc)
  have hdc : Continuous d := continuous_const.mul (plateau_cont _ _ _)
  let L : Shear := ⟨y - a, b - a, a, d, hdc, sub_pos.mpr hb, ha,
    fun x ↦ add_pos_of_pos_of_nonneg (sub_pos.mpr hb) (hd x), fun x ↦ sub_pos.mpr (hd' x)⟩
  let R : Shear := ⟨y + a, a, b - a, fun x ↦ -d x, hdc.neg, ha, sub_pos.mpr hb,
    fun x ↦ by linarith [hd' x], fun x ↦ by linarith [hd x]⟩
  have hdx : ∀ x, d x ≠ 0 → x ∈ Ioo (-2 : ℝ) 2 := by
    intro x hx
    simpa [abs_lt] using plateau_ne (show (1 : ℝ) < 2 by norm_num) (right_ne_zero_of_mul hx)
  have hl : Supported L.map (box (-2) 2 (y-b) y) := by
    intro p hp
    by_contra he
    obtain ⟨h₁, h₂, h₃⟩ := L.moved he
    simp only [L] at h₂ h₃
    exact hp ⟨hdx _ h₁, by linarith, by linarith⟩
  have hr : Supported R.map (box (-2) 2 y (y+b)) := by
    intro p hp
    by_contra he
    obtain ⟨h₁, h₂, h₃⟩ := R.moved he
    simp only [R, neg_ne_zero] at h₁ h₂ h₃
    exact hp ⟨hdx _ h₁, by linarith, by linarith⟩
  have hs : Supported (L.map * R.map) (box (-2) 2 (y-b) (y+b)) :=
    (hl.mono (prod_mono Subset.rfl (Ioo_subset_Ioo le_rfl (by linarith)))).mul
      (hr.mono (prod_mono Subset.rfl (Ioo_subset_Ioo (by linarith) le_rfl)))
  have hv : Vertical (L.map * R.map) := fun _ ↦ rfl
  refine ⟨_, hv, hs, ?_⟩
  rintro ⟨x, z⟩ hx hz
  dsimp only at hx hz
  have ed : d x = a-c := by
    unfold d
    rw [plateau_one (by norm_num) (by simpa using hx), mul_one]
  have el : (L.map * R.map) (x, y-a) = (x, y-c) := by
    rw [Homeomorph.mul_apply, hr _ (fun he ↦ (sub_lt_self y ha).not_gt he.2.1), L.axis]
    simp only [L, ed, Prod.mk.injEq, true_and]
    linarith
  have er : (L.map * R.map) (x, y+a) = (x, y+c) := by
    rw [Homeomorph.mul_apply, R.axis]
    simp only [R, ed, show y+a + -(a-c) = y+c by ring]
    exact hl _ (fun he ↦ (lt_add_of_pos_right y hc).not_gt he.2.2)
  have hz' := hv.range hs (by linarith) x
    (show z ∈ Icc (y-a) (y+a) from ⟨by linarith [(abs_le.mp hz).1],
      by linarith [(abs_le.mp hz).2]⟩)
  rw [el, er] at hz'
  exact abs_lt.mpr ⟨by linarith [hz'.1], by linarith [hz'.2]⟩

end

/-!
## Stretching a horizontal segment

A motion supported in a neighbourhood of the next segment stretches
a short initial portion across the whole segment. It fixes every
point on the preceding part of the line.
-/

section

theorem stretch {a s t y : ℝ} {D O : Set Plane} (has : a ≤ s) (hst : s < t)
    (hD : IsOpen D) (hO : IsOpen O) (hd : axis a s y ⊆ D) (ho : axis s t y ⊆ O) :
    ∃ f : Motion, Supported f O ∧ axis a t y ⊆ f '' D := by
  obtain ⟨ε, hε, hl, _⟩ := axis_box has hD hd
  obtain ⟨δ, hδ, hr, _⟩ := axis_box hst.le hO ho
  obtain ⟨r, h₀, h₁⟩ := exists_between (lt_min hst (lt_add_of_pos_right s hε))
  obtain ⟨hrt, hrs⟩ := lt_min_iff.mp h₁
  let e := slide s r (t + δ) y 0 δ (t - r) h₀ (sub_nonneg.mpr hrt.le) (by linarith)
  have he : Supported e.horizontal (box s (t + δ) (y - δ) (y + δ)) :=
    slide_supported _ _ _ hδ
  have hs {x : ℝ} (hx : x ≤ s) : e.horizontal (x, y) = (x, y) :=
    he _ (fun h ↦ hx.not_gt h.1.1)
  have ht : e.horizontal (r, y) = (t, y) := by
    have he' : e.horizontal (r, y) = (r + (t-r), y) :=
      slide_center _ _ _ hδ (by simp)
    simpa using he'
  refine ⟨_, he.mono hr, axis_subset ?_⟩
  rintro x ⟨hax, hxt⟩
  rcases le_or_gt x s with hx | hx
  · exact ⟨_, hd (mem_axis ⟨hax, hx⟩), hs hx⟩
  have hc : Continuous (fun z : ℝ ↦ (e.horizontal (z, y)).1) :=
    (e.horizontal.continuous.comp (continuous_id.prodMk continuous_const)).fst
  obtain ⟨w, hw, hw'⟩ := intermediate_value_Icc h₀.le hc.continuousOn
    (show x ∈ _ from ⟨by simpa only [hs le_rfl] using hx.le, by simpa only [ht] using hxt⟩)
  refine ⟨(w, y), ?_, Prod.ext hw' rfl⟩
  rcases hw.1.eq_or_lt with hh | hh
  · exact hd (mem_axis ⟨has.trans hh.le, hh.ge⟩)
  exact hl ⟨⟨has.trans_lt hh, hw.2.trans_lt hrs⟩, sub_lt_self _ hε, lt_add_of_pos_right _ hε⟩

end

/-!
## Lifting the ends of a horizontal segment

A small vertical shear takes a fixed segment to a sloped one, with
the heights of the two ends prescribed independently.
-/

section

variable {s t y z η : ℝ}

theorem tilt (hs : 0 ≤ s) (hst : s < t) (ht : t ≤ 1)
    (hy : y ∈ Ioo (-η) η) (hz : z ∈ Ioo (-η) η) (he : η ≤ 1) :
    ∃ f : Motion, Vertical f ∧ Supported f canvas ∧ Short f η ∧
      MapsTo f (axis s t 0) (stroke (s, y) (t, z)) := by
  let r := fun x ↦ max 0 (min 1 ((x - s) / (t - s)))
  have hr : ∀ x, r x ∈ Icc (0 : ℝ) 1 := fun x ↦
    ⟨le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩
  let d := fun x ↦ ((1 - r x) * y + r x * z) * plateau 0 1 2 x
  have hd : Continuous d := by
    have hm : Continuous r := by unfold r; fun_prop
    exact ((continuous_const.sub hm |>.mul continuous_const).add
      (hm.mul continuous_const)).mul (plateau_cont _ _ _)
  have he' : ∀ x, |d x| < η := by
    intro x
    unfold d
    rw [abs_mul, abs_of_nonneg (plateau_mem _ _ _ _).1]
    exact (mul_le_of_le_one_right (abs_nonneg _) (plateau_mem _ _ _ _).2).trans_lt
      (abs_lt.mpr (mix_ioo hy hz (hr x)))
  let e : Shear := ⟨0, 1, 1, d, hd, zero_lt_one, zero_lt_one,
    fun x ↦ by linarith [(abs_lt.mp (he' x)).1],
    fun x ↦ by linarith [(abs_lt.mp (he' x)).2]⟩
  refine ⟨e.map, (fun _ ↦ rfl), ?_, e.short he', ?_⟩
  · intro p hp
    by_contra h
    obtain ⟨h₁, h₂, h₃⟩ := e.moved h
    simp only [e, d] at h₁ h₂ h₃
    have hh := plateau_ne (show (1 : ℝ) < 2 by norm_num) (right_ne_zero_of_mul h₁)
    rw [sub_zero, abs_lt] at hh
    exact hp ⟨⟨by linarith [hh.1], by linarith [hh.2]⟩, by linarith, by linarith⟩
  rintro ⟨x, _⟩ ⟨hx, rfl⟩
  change x ∈ Icc s t at hx
  have hx' : |x - 0| ≤ 1 := by rw [sub_zero, abs_of_nonneg (hs.trans hx.1)]; exact hx.2.trans ht
  have hxr : r x = (x - s) / (t - s) := by
    have hp := sub_pos.mpr hst
    unfold r
    rw [min_eq_right ((div_le_one hp).mpr (sub_le_sub_right hx.2 _)),
      max_eq_right (div_nonneg (sub_nonneg.mpr hx.1) hp.le)]
  refine ⟨r x, hr x, ?_⟩
  rw [e.axis]
  simp only [e, d, mix, plateau_one (show (1 : ℝ) < 2 by norm_num) hx',
    mul_one, zero_add, Prod.mk.injEq, and_true, hxr]
  have hp := sub_pos.mpr hst
  field_simp
  ring

theorem lift_axis (hs : 0 ≤ s) (hst : s < t) (ht : t ≤ 1) (hy : |y| < 1) :
    ∃ f : Motion, Supported f canvas ∧ axis s t y ⊆ f '' axis s t 0 := by
  obtain ⟨f, hv, hf, _, hm⟩ := tilt hs hst ht (abs_lt.mp hy) (abs_lt.mp hy) le_rfl
  refine ⟨f, hf, axis_subset ?_⟩
  intro x hx
  refine ⟨(x, 0), mem_axis hx, Prod.ext (hv _) ?_⟩
  obtain ⟨r, _, e⟩ := hm (mem_axis hx)
  rw [← e]
  simp only [mix]
  ring

end

end
end TopologyByExample.SurfaceMinimal
