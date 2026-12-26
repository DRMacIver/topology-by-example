/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceMinimal.Plane
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Topology.Order.IntermediateValue

/-!
# Interval motions in a rectangle

A vertical interval motion can vary continuously with the horizontal
coordinate. We also prepare uniform subdivisions of a rectangle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.SurfaceMinimal

noncomputable section

/-!
## Piecewise affine shears

Move a point of a vertical interval by an amount that varies continuously
with the horizontal coordinate, keeping the endpoints fixed. The tent
identity supplies continuity of the inverse as the parameter changes.
-/

section

/-- Parameters of a vertical shear. -/
structure Shear where
  /-- Height of the moving point. -/
  b : ℝ
  /-- Distance to the lower endpoint. -/
  l : ℝ
  /-- Distance to the upper endpoint. -/
  r : ℝ
  /-- Displacement of the moving point. -/
  d : ℝ → ℝ
  /-- Continuity across the intervals. -/
  cont : Continuous d
  /-- The moving point is above the lower endpoint. -/
  left : 0 < l
  /-- The moving point is below the upper endpoint. -/
  right : 0 < r
  /-- Its image is above the lower endpoint. -/
  low : ∀ x, 0 < l + d x
  /-- Its image is below the upper endpoint. -/
  high : ∀ x, 0 < r - d x

namespace Shear

variable (e : Shear)

/-- The homeomorphism defined by a shear. -/
def map : Motion where
  toFun p := (p.1, p.2 + e.d p.1 * tent e.l e.r 1 (p.2 - e.b))
  invFun p := (p.1, p.2 - e.d p.1 * tent (e.l + e.d p.1) (e.r - e.d p.1)
    1 (p.2 - e.b - e.d p.1 * 1))
  left_inv := by
    rintro ⟨x, y⟩
    dsimp
    rw [add_sub_right_comm y _ e.b,
      tent_slide e.left e.right (e.low x) (e.high x), add_sub_cancel_right]
  right_inv := by
    rintro ⟨x, y⟩
    dsimp
    rw [sub_right_comm y (_ * tent _ _ _ _) e.b,
      tent_unSlide e.left e.right (e.low x) (e.high x), sub_add_cancel]
  continuous_toFun := by
    have hd := e.cont
    unfold tent
    fun_prop
  continuous_invFun := by
    have hd := e.cont
    have h₁ : ∀ x, e.l + e.d x ≠ 0 := fun x ↦ (e.low x).ne'
    have h₂ : ∀ x, e.r - e.d x ≠ 0 := fun x ↦ (e.high x).ne'
    unfold tent
    fun_prop (disch := intro x; first | apply h₁ | apply h₂)

theorem apply (p : Plane) :
    e.map p = (p.1, p.2 + e.d p.1 * tent e.l e.r 1 (p.2 - e.b)) := rfl

theorem axis (x : ℝ) : e.map (x, e.b) = (x, e.b + e.d x) := by
  simp [apply, tent]

theorem fixed {p : Plane} (h : e.d p.1 = 0) : e.map p = p := by simp [apply, h]

theorem moved {p : Plane} (h : e.map p ≠ p) :
    e.d p.1 ≠ 0 ∧ p.2 ∈ Ioo (e.b - e.l) (e.b + e.r) := by
  have ht : 0 < tent e.l e.r 1 (p.2 - e.b) :=
    (tent_nonneg _ _ _ _).lt_of_ne (fun he ↦ h (by simp [apply, ← he]))
  obtain ⟨hl, hr⟩ := tent_pos.mp ht
  rw [add_comm, ← neg_lt_iff_pos_add, lt_div_iff₀ e.left] at hl
  rw [sub_pos, div_lt_iff₀ e.right] at hr
  exact ⟨fun he ↦ h (e.fixed he), by linarith, by linarith⟩

theorem short {ε : ℝ} (hd : ∀ x, |e.d x| < ε) : Short e.map ε := by
  intro p
  rw [Prod.dist_eq, apply, Real.dist_eq, Real.dist_eq]
  dsimp
  rw [sub_self, abs_zero, add_sub_cancel_left, abs_mul, abs_of_nonneg (tent_nonneg _ _ _ _)]
  exact max_lt (lt_of_le_of_lt (abs_nonneg _) (hd p.1))
    (lt_of_le_of_lt (mul_le_of_le_one_right (abs_nonneg _)
      (tent_top e.left e.right zero_le_one)) (hd p.1))

end Shear

end

/-!
## Localizing an interval motion

A plateau function selects the full interval motion on a closed
central band and fades it linearly to the identity.
-/

section

/-- Plateau with inner radius a and outer radius b, centred at y. -/
def plateau (y a b x : ℝ) : ℝ := min 1 (max 0 ((b - |x - y|) / (b - a)))

theorem plateau_cont (y a b : ℝ) : Continuous (plateau y a b) := by
  unfold plateau
  fun_prop

variable {a b y x : ℝ}

theorem plateau_mem (y a b x : ℝ) : plateau y a b x ∈ Icc (0 : ℝ) 1 :=
  ⟨le_min zero_le_one (le_max_left _ _), min_le_left _ _⟩

theorem plateau_one (h : a < b) (hx : |x - y| ≤ a) : plateau y a b x = 1 := by
  unfold plateau
  exact min_eq_left (le_max_of_le_right ((one_le_div (sub_pos.mpr h)).mpr (by linarith)))

theorem plateau_ne (h : a < b) (hx : plateau y a b x ≠ 0) : |x - y| < b := by
  by_contra! he
  apply hx
  have hn := div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr he) (sub_nonneg.mpr h.le)
  simp [plateau, max_eq_left hn]

/-- A horizontal motion that moves the line x = t towards the right. -/
def slide (s t u y a b d : ℝ) (h : s < t) (hd : 0 ≤ d) (hu : t + d < u) : Shear where
  b := t
  l := t - s
  r := u - t
  d z := d * plateau y a b z
  cont := continuous_const.mul (plateau_cont _ _ _)
  left := sub_pos.mpr h
  right := by linarith
  low z := add_pos_of_pos_of_nonneg (sub_pos.mpr h)
    (mul_nonneg hd (plateau_mem _ _ _ _).1)
  high z := sub_pos.mpr ((mul_le_of_le_one_right hd (plateau_mem y a b z).2).trans_lt
    (by linarith))

/-- Interchange the roles of the coordinates. -/
def Shear.horizontal (e : Shear) : Motion :=
  (Homeomorph.prodComm ℝ ℝ).trans (e.map.trans (Homeomorph.prodComm ℝ ℝ))

theorem Shear.horizontal_apply (e : Shear) (p : Plane) :
    e.horizontal p = (p.1 + e.d p.2 * tent e.l e.r 1 (p.1 - e.b), p.2) := rfl

variable {s t u d : ℝ} (h : s < t) (hd : 0 ≤ d) (hu : t + d < u) (hab : a < b)
include hab in
theorem slide_supported :
    Supported (slide s t u y a b d h hd hu).horizontal (box s u (y - b) (y + b)) := by
  intro p hp
  by_contra hn
  have he : (slide s t u y a b d h hd hu).map p.swap ≠ p.swap :=
    fun e ↦ hn (congrArg Prod.swap e)
  obtain ⟨hy, hx, hx'⟩ := (slide s t u y a b d h hd hu).moved he
  simp only [slide, Prod.fst_swap, Prod.snd_swap] at hy hx hx'
  have hy' := abs_lt.mp (plateau_ne hab (right_ne_zero_of_mul hy))
  exact hp ⟨⟨by linarith, by linarith⟩, by linarith [hy'.1], by linarith [hy'.2]⟩

theorem slide_advance (p : Plane) :
    p.1 ≤ ((slide s t u y a b d h hd hu).horizontal p).1 := by
  rw [Shear.horizontal_apply]
  exact le_add_of_nonneg_right (mul_nonneg (mul_nonneg hd (plateau_mem _ _ _ _).1)
    (tent_nonneg _ _ _ _))

include hab in
theorem slide_center (hx : |x - y| ≤ a) :
    (slide s t u y a b d h hd hu).horizontal (t, x) = (t + d, x) := by
  simp [Shear.horizontal_apply, slide, plateau_one hab hx, tent]

end

/-!
## Motions in a bounded vertical interval

A motion preserving each vertical line and fixing two horizontal
levels is increasing on every line.
-/

section

/-- Every vertical line is mapped to itself. -/
def Vertical (f : Motion) : Prop := ∀ p, (f p).1 = p.1

namespace Vertical

variable {f g : Motion} {s t d u : ℝ}

theorem mul (h : Vertical f) (k : Vertical g) : Vertical (f * g) := fun p ↦
  (h (g p)).trans (k p)

theorem inv (h : Vertical f) : Vertical f⁻¹ := by
  intro p
  simpa only [Homeomorph.apply_symm_apply, Homeomorph.inv_apply] using (h (f.symm p)).symm

theorem increasing (h : Vertical f) (he : Supported f (box s t d u)) (hdu : d < u)
    (x : ℝ) : Monotone (fun z ↦ (f (x, z)).2) := by
  have hc : Continuous (fun z ↦ (f (x, z)).2) :=
    (f.continuous.comp (continuous_const.prodMk continuous_id)).snd
  have hi : Function.Injective (fun z ↦ (f (x, z)).2) := by
    intro a b he'
    exact congrArg Prod.snd (f.injective (Prod.ext ((h (x, a)).trans (h (x, b)).symm) he'))
  rcases hc.strictMono_of_inj hi with h₁ | h₁
  · exact h₁.monotone
  have h₂ := h₁ hdu
  dsimp only at h₂
  rw [he (x, u) (fun hm ↦ lt_irrefl u hm.2.2),
    he (x, d) (fun hm ↦ lt_irrefl d hm.2.1)] at h₂
  exact (hdu.not_gt h₂).elim

theorem short {ε : ℝ} (h : Vertical f) (he : Supported f (box s t d u))
    (hε : 0 < ε) (he' : u - d ≤ ε) : Short f ε := by
  intro p
  by_cases hp : p ∈ box s t d u
  · rw [Prod.dist_eq, h p, dist_self, Real.dist_eq]
    have hm := he.mapsTo hp
    exact max_lt hε (abs_lt.mpr
      ⟨by linarith [hp.2.2, hm.2.1], by linarith [hp.2.1, hm.2.2]⟩)
  simpa [he _ hp] using hε

theorem range {y : ℝ} (h : Vertical f) (he : Supported f (box s t d u))
    (hdu : d < u) (x : ℝ) {a b : ℝ} (hy : y ∈ Icc a b) :
    (f (x, y)).2 ∈ Icc (f (x, a)).2 (f (x, b)).2 :=
  ⟨h.increasing he hdu x hy.1, h.increasing he hdu x hy.2⟩

end Vertical

end

/-!
## Horizontal segments and their neighbourhoods

Compactness gives room to continue a horizontal segment a little
further inside any prescribed open neighbourhood.
-/

section

/-- Closed horizontal segment at height y. -/
def axis (s t y : ℝ) : Set Plane := Icc s t ×ˢ {y}

theorem mem_axis {s t x y : ℝ} (hx : x ∈ Icc s t) : (x, y) ∈ axis s t y := ⟨hx, rfl⟩

theorem axis_subset {s t y : ℝ} {U : Set Plane} (h : ∀ x ∈ Icc s t, (x, y) ∈ U) :
    axis s t y ⊆ U := by
  rintro ⟨x, _⟩ ⟨hx, rfl⟩
  exact h x hx

theorem axis_box {s t y : ℝ} {O : Set Plane} (hst : s ≤ t) (hO : IsOpen O) (he : axis s t y ⊆ O) :
    ∃ ε : ℝ, 0 < ε ∧ box s (t + ε) (y - ε) (y + ε) ⊆ O ∧
      slab s t (y - ε) (y + ε) ⊆ O := by
  let W : Set (Plane × ℝ) := {p | (p.2 + p.1.1, y + p.1.2) ∈ O}
  have hw : IsOpen W := hO.preimage
    (show Continuous (fun p : Plane × ℝ ↦ (p.2 + p.1.1, y + p.1.2)) by fun_prop)
  have h₀ : ∀ x ∈ Icc s t, ((0 : Plane), x) ∈ W := by
    intro x hx
    simpa [W] using he (mem_axis hx)
  obtain ⟨ε, hε, hh⟩ := Metric.mem_nhds_iff.mp (compact_tube isCompact_Icc hw h₀)
  have hm {x z w : ℝ} (hx : x ∈ Icc s t) (hz : |z - x| < ε)
      (hw' : w ∈ Ioo (y - ε) (y + ε)) : (z, w) ∈ O := by
    have hb : (z - x, w - y) ∈ Metric.ball (0 : Plane) ε := by
      rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
      simp only [Prod.fst_zero, Prod.snd_zero, sub_zero]
      exact max_lt hz (abs_lt.mpr ⟨by linarith [hw'.1], by linarith [hw'.2]⟩)
    simpa [W] using hh hb x hx
  refine ⟨ε, hε, ?_, ?_⟩
  · rintro ⟨z, w⟩ ⟨⟨hz, hz'⟩, hw'⟩
    dsimp only at hz hz'
    exact hm ⟨le_min hz.le hst, min_le_right _ _⟩ (by
        rcases le_total z t with e | e
        · simpa [min_eq_left e] using hε
        rw [min_eq_right e]
        exact abs_lt.mpr ⟨by linarith, by linarith⟩) hw'
  rintro ⟨z, w⟩ ⟨hz, hw'⟩
  exact hm hz (by simpa using hε) hw'

end

/-!
## Subdividing an interval

A uniform mesh with arbitrarily small positive step will be used
both horizontally and vertically.
-/

section

/-- A mesh of step strictly smaller than the given bound. -/
structure Grid (a b ε : ℝ) where
  /-- Number of cells. -/
  n : ℕ
  /-- Common cell width. -/
  step : ℝ
  /-- Locations of dividing lines. -/
  x : ℕ → ℝ
  /-- Left endpoint. -/
  start : x 0 = a
  /-- Right endpoint. -/
  finish : x n = b
  /-- The step is positive. -/
  pos : 0 < step
  /-- The step is small. -/
  small : step < ε
  /-- Recurrence for dividing lines. -/
  next : ∀ i, x (i + 1) = x i + step

namespace Grid

variable {a b ε : ℝ}

theorem exists_grid (hab : a < b) (hε : 0 < ε) : Nonempty (Grid a b ε) := by
  obtain ⟨n, hn⟩ := exists_nat_gt ((b - a) / ε)
  have hp := sub_pos.mpr hab
  have h₀ : (0 : ℝ) < n := (div_pos hp hε).trans hn
  let r := (b - a) / n
  refine ⟨⟨n, r, fun i ↦ a + i * r, by simp, ?_, div_pos hp h₀, ?_, ?_⟩⟩
  · simp [r, mul_div_cancel₀ _ h₀.ne']
  · rw [div_lt_iff₀ hε, mul_comm] at hn
    exact (div_lt_iff₀ h₀).mpr hn
  intro i
  push_cast
  ring

variable (g : Grid a b ε)

theorem mono : StrictMono g.x :=
  strictMono_nat_of_lt_succ fun i ↦ by rw [g.next i]; exact lt_add_of_pos_right _ g.pos

theorem left (i : ℕ) : a ≤ g.x i := g.start.ge.trans (g.mono.monotone (Nat.zero_le i))

theorem right (i : ℕ) (hi : i ≤ g.n) : g.x i ≤ b := (g.mono.monotone hi).trans g.finish.le

end Grid

theorem short_box {s t d u ε : ℝ} {f : Motion} (h : Supported f (box s t d u))
    (hε : 0 < ε) (hx : t - s ≤ ε) (hy : u - d ≤ ε) : Short f ε := by
  intro p
  by_cases hp : p ∈ box s t d u
  · have hm := h.mapsTo hp
    rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
    exact max_lt (abs_lt.mpr ⟨by linarith [hp.1.2, hm.1.1], by linarith [hp.1.1, hm.1.2]⟩)
      (abs_lt.mpr ⟨by linarith [hp.2.2, hm.2.1], by linarith [hp.2.1, hm.2.2]⟩)
  simpa [h _ hp] using hε

end

end
end TopologyByExample.SurfaceMinimal
