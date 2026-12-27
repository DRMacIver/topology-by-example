/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Topology.Algebra.Order.Floor
public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Two channels in a box

Construct a compact separator in three-space by removing two tubes
approaching the same horizontal segment, one inside the box and the
other leading out through its top.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Minc

/-! ## A periodic motion of two disjoint squares

One cycle has a turn of the two channels and a passage along their
common limiting segment. The horizontal separation stays large when
the two ordinates meet.
-/

section

open Set Function Filter Topology

namespace Motion

/-- First abscissa during the turn. -/
def first (t : ℝ) := min (1 / 4 : ℝ) (3 / 2 - 5 / 4 * |t - 2|)

/-- Clamp to the interval from minus one to one. -/
def clip (t : ℝ) := max (-1 : ℝ) (min 1 t)

/-- Abscissa of the inner channel. -/
def left (t : ℝ) := if t ≤ 4 then first t else max (-1 : ℝ) (1 - 2 * |t - 6|)

/-- Abscissa of the outer channel. -/
def right (t : ℝ) := if t ≤ 4 then -first t else min (1 : ℝ) (-1 + 2 * |t - 5|)

/-- Relative ordinate of the inner channel. The other has the opposite ordinate. -/
def gap (t : ℝ) := if t ≤ 4 then clip (2 - t) else clip (2 * t - 15)

theorem left_cont : Continuous left := by
  unfold left first
  apply Continuous.if_le (by fun_prop) (by fun_prop) continuous_id continuous_const
  intro t ht
  change t = 4 at ht
  subst t
  norm_num

theorem right_cont : Continuous right := by
  unfold right first
  apply Continuous.if_le (by fun_prop) (by fun_prop) continuous_id continuous_const
  intro t ht
  change t = 4 at ht
  subst t
  norm_num

theorem gap_cont : Continuous gap := by
  unfold gap clip
  apply Continuous.if_le (by fun_prop) (by fun_prop) continuous_id continuous_const
  intro t ht
  change t = 4 at ht
  subst t
  norm_num

theorem left_loop : left 0 = left 8 := by norm_num [left, first]

theorem right_loop : right 0 = right 8 := by norm_num [right, first]

theorem gap_loop : gap 0 = gap 8 := by norm_num [gap, clip]

theorem first_bounds {t : ℝ} (hl : 0 ≤ t) (hr : t ≤ 4) : -1 ≤ first t ∧ first t ≤ 1 / 4 := by
  refine ⟨le_min (by norm_num) ?_, min_le_left _ _⟩
  have e : |t - 2| ≤ 2 := abs_le.mpr ⟨by linarith, by linarith⟩
  linarith

theorem bounds {t : ℝ} (hl : 0 ≤ t) :
    |left t| ≤ 1 ∧ |right t| ≤ 1 ∧ |gap t| ≤ 1 := by
  have e (x : ℝ) : |clip x| ≤ 1 := abs_le.mpr ⟨le_max_left _ _,
    max_le (by norm_num) (min_le_left _ _)⟩
  by_cases hr : t ≤ 4
  · rw [left, right, gap, ite_eq_left hr, ite_eq_left hr, ite_eq_left hr, abs_neg]
    obtain ⟨h, k⟩ := first_bounds hl hr
    have a := abs_le.mpr (show -1 ≤ first t ∧ first t ≤ 1 from ⟨h, by linarith⟩)
    exact ⟨a, a, e _⟩
  rw [left, right, gap, ite_eq_right hr, ite_eq_right hr, ite_eq_right hr]
  exact ⟨abs_le.mpr ⟨le_max_left _ _, max_le (by norm_num) (by linarith [abs_nonneg (t - 6)])⟩,
    abs_le.mpr ⟨le_min (by norm_num) (by linarith [abs_nonneg (t - 5)]), min_le_left _ _⟩, e _⟩

theorem middle {t : ℝ} (hl : 1 ≤ t) (hr : t ≤ 3) :
    left t = 1 / 4 ∧ right t = -(1 / 4) ∧ gap t = 2 - t := by
  have ht : t ≤ 4 := by linarith
  have e : |t - 2| ≤ 1 := abs_le.mpr ⟨by linarith, by linarith⟩
  have f : first t = 1 / 4 := min_eq_left (by linarith)
  rw [left, right, gap, ite_eq_left ht, ite_eq_left ht, ite_eq_left ht, f, clip,
    min_eq_right (by linarith), max_eq_right (by linarith)]
  exact ⟨rfl, rfl, rfl⟩

theorem separated (t : ℝ) : |gap t| = 1 ∨ 1 / 2 ≤ |left t - right t| := by
  by_cases hr : t ≤ 4
  · by_cases h : t < 1
    · left
      rw [gap, ite_eq_left hr, clip, min_eq_left (by linarith)]
      norm_num
    by_cases k : t ≤ 3
    · right
      obtain ⟨a, b, -⟩ := middle (not_lt.mp h) k
      rw [a, b]
      norm_num
    left
    rw [gap, ite_eq_left hr, clip, min_eq_right (by linarith), max_eq_left (by linarith)]
    norm_num
  by_cases h : t ≤ 7
  · left
    rw [gap, ite_eq_right hr, clip, min_eq_right (by linarith), max_eq_left (by linarith)]
    norm_num
  right
  rw [left, right, ite_eq_right hr, ite_eq_right hr, abs_of_pos (show 0 < t - 6 by linarith),
    abs_of_pos (show 0 < t - 5 by linarith), max_eq_left (by linarith), min_eq_left (by linarith)]
  norm_num

theorem gap_zero {t : ℝ} (h : t ≤ 4) (hg : gap t = 0) : t = 2 := by
  rw [gap, ite_eq_left h, clip] at hg
  rcases le_total (-1 : ℝ) (min 1 (2 - t)) with a | a
  · rw [max_eq_right a] at hg
    rcases le_total (1 : ℝ) (2 - t) with b | b
    · rw [min_eq_left b] at hg
      norm_num at hg
    rw [min_eq_right b] at hg
    linarith
  rw [max_eq_left a] at hg
  norm_num at hg

theorem passage {x : ℝ} (ha : |x| ≤ 1) :
    let t := (x + 11) / 2
    5 ≤ t ∧ t ≤ 6 ∧ left t = x ∧ right t = x := by
  obtain ⟨a, b⟩ := abs_le.mp ha
  let t := (x + 11) / 2
  have ht : 5 ≤ t := by dsimp [t]; linarith
  have ht' : t ≤ 6 := by dsimp [t]; linarith
  refine ⟨ht, ht', ?_, ?_⟩
  · change left t = x
    rw [left, ite_eq_right (by linarith : ¬ t ≤ 4), abs_of_nonpos (by linarith),
      max_eq_right (by dsimp [t] at *; linarith)]
    dsimp [t]
    ring
  change right t = x
  rw [right, ite_eq_right (by linarith : ¬ t ≤ 4), abs_of_nonneg (by linarith),
    min_eq_right (by dsimp [t] at *; linarith)]
  dsimp [t]
  ring

end Motion

end

/-! ## Two moving square channels

Use the periodic motion on the plane at height z with time increasing
as z tends to zero. The second coordinates and radii are scaled by
the height. Thus the channels share the same limiting segment.
-/

section

open Set Function Filter Topology

/-- Cartesian three-space. -/
abbrev Point := ℝ × ℝ × ℝ

/-- The horizontal plane. -/
abbrev Plane := ℝ × ℝ

/-- Join horizontal and vertical coordinates. -/
def xyz (w : Plane) (z : ℝ) : Point := (w.1, w.2, z)

/-- Horizontal projection. -/
def xy (p : Point) : Plane := (p.1, p.2.1)

/-- Vertical projection. -/
def ht (p : Point) : ℝ := p.2.2

theorem xyz_xy (p : Point) : xyz (xy p) (ht p) = p := rfl

theorem norm_xyz (w : Plane) (z : ℝ) : ‖xyz w z‖ = max ‖w‖ |z| := by
  rw [xyz, Prod.norm_mk, Prod.norm_mk, Prod.norm_def, Real.norm_eq_abs z, max_assoc]

theorem xy_cont : Continuous xy := continuous_fst.prodMk continuous_snd.fst

theorem ht_cont : Continuous ht := continuous_snd.snd

theorem xyz_cont {X : Type*} [TopologicalSpace X] {w : X → Plane} {z : X → ℝ}
    (hw : Continuous w) (hz : Continuous z) : Continuous (fun t ↦ xyz (w t) (z t)) :=
  hw.fst.prodMk (hw.snd.prodMk hz)

/-- Height truncated at one. -/
def scale (z : ℝ) := min z 1

/-- Radius of either square at this height. -/
def rad (z : ℝ) := scale z / 16

/-- Time in the moving pattern, reduced to a single period. -/
def phase (z : ℝ) := 8 * Int.fract ((1 / scale z - 1) / 8)

theorem scale_cont : Continuous scale := continuous_id.min continuous_const

theorem rad_cont : Continuous rad := scale_cont.div_const _

theorem scale_pos {z : ℝ} (hz : 0 < z) : 0 < scale z := lt_min hz one_pos

theorem scale_le (z : ℝ) : scale z ≤ 1 := min_le_right _ _

theorem rad_pos {z : ℝ} (hz : 0 < z) : 0 < rad z := div_pos (scale_pos hz) (by norm_num)

theorem rad_le (z : ℝ) : rad z ≤ 1 / 16 :=
  div_le_div_of_nonneg_right (scale_le _) (by norm_num)

theorem phase_nonneg (z : ℝ) : 0 ≤ phase z := mul_nonneg (by norm_num) (Int.fract_nonneg _)

theorem periodic_cont {f : ℝ → ℝ} (hf : Continuous f) (he : f 0 = f 8) {z : ℝ} (hz : 0 < z) :
    ContinuousAt (fun w ↦ f (phase w)) z := by
  have hc : Continuous ((fun s ↦ f (8 * s)) ∘ Int.fract) :=
    ContinuousOn.comp_fract'' (f := fun s : ℝ ↦ f (8 * s))
      (hf.comp (continuous_const.mul continuous_id)).continuousOn (by simpa using he)
  have hd : ContinuousAt (fun z ↦ (1 / scale z - 1) / 8) z :=
    ((continuousAt_const.div scale_cont.continuousAt (scale_pos hz).ne').sub
      continuousAt_const).div_const _
  exact hc.continuousAt.comp hd

/-- The inner channel is capped inside the box. The outer one leaves it. -/
inductive Channel
  | inner
  | outer

namespace Channel

/-- Abscissa in the periodic motion. -/
def X : Channel → ℝ → ℝ
  | inner => Motion.left
  | outer => Motion.right

/-- Relative ordinate in the periodic motion. -/
def Y : Channel → ℝ → ℝ
  | inner => Motion.gap
  | outer => fun t ↦ -Motion.gap t

/-- Height of the top of the channel. -/
def top : Channel → ℝ
  | inner => 1
  | outer => 6

theorem top_ge (c : Channel) : 1 ≤ c.top := by cases c <;> norm_num [top]

/-- Centre at height z. -/
def center (c : Channel) (z : ℝ) : Plane := (c.X (phase z), scale z * c.Y (phase z))

/-- A point of the centre line. -/
def axis (c : Channel) (z : ℝ) := xyz (c.center z) z

theorem center_cont (c : Channel) {z : ℝ} (hz : 0 < z) : ContinuousAt c.center z := by
  cases c
  · exact (periodic_cont Motion.left_cont Motion.left_loop hz).prodMk_nhds
      (scale_cont.continuousAt.mul (periodic_cont Motion.gap_cont Motion.gap_loop hz))
  exact (periodic_cont Motion.right_cont Motion.right_loop hz).prodMk_nhds
    (scale_cont.continuousAt.mul (periodic_cont Motion.gap_cont Motion.gap_loop hz).neg)

theorem axis_cont (c : Channel) {z : ℝ} (hz : 0 < z) : ContinuousAt c.axis z :=
  (c.center_cont hz).fst.prodMk_nhds ((c.center_cont hz).snd.prodMk_nhds continuousAt_id)

theorem x_le (c : Channel) (z : ℝ) : |(c.center z).1| ≤ 1 := by
  obtain ⟨a, b, -⟩ := Motion.bounds (phase_nonneg z)
  cases c
  · exact a
  exact b

theorem y_le (c : Channel) {z : ℝ} (hz : 0 < z) : |(c.center z).2| ≤ scale z := by
  have h : |c.Y (phase z)| ≤ 1 := by
    have e := (Motion.bounds (phase_nonneg z)).2.2
    cases c
    · exact e
    exact (abs_neg _).le.trans e
  rw [center, abs_mul, abs_of_pos (scale_pos hz)]
  exact mul_le_of_le_one_right (scale_pos hz).le h

theorem center_le (c : Channel) {z : ℝ} (hz : 0 < z) : ‖c.center z‖ ≤ 1 :=
  max_le (c.x_le z) ((c.y_le hz).trans (scale_le _))

theorem apart {z : ℝ} (hz : 0 < z) :
    rad z + rad z < ‖inner.center z - outer.center z‖ := by
  rcases Motion.separated (phase z) with h | h
  · apply lt_of_lt_of_le _ (le_max_right ‖(inner.center z - outer.center z).1‖ _)
    change rad z + rad z < |scale z * Motion.gap (phase z) - scale z * -Motion.gap (phase z)|
    rw [mul_neg, sub_neg_eq_add, ← two_mul (scale z * Motion.gap _), abs_mul, abs_mul, h,
      abs_of_pos (scale_pos hz), abs_of_pos (by norm_num : (0 : ℝ) < 2)]
    unfold rad
    linarith [scale_pos hz]
  exact lt_of_lt_of_le (by linarith [rad_le z] : rad z + rad z < 1 / 2)
    (h.trans (le_max_left _ _))

theorem diff {c d : Channel} (h : c ≠ d) {z : ℝ} (hz : 0 < z) :
    rad z + rad z < ‖c.center z - d.center z‖ := by
  cases c <;> cases d
  · exact (h rfl).elim
  · exact apart hz
  · rw [norm_sub_rev]
    exact apart hz
  exact (h rfl).elim

end Channel

end

/-! ## A compact separator in three-space

The channels are open and disjoint. The inner one is contained in
the box while the outer one opens through the top face.
-/

section

open Set Function Filter Topology

/-- Ambient box. -/
def box : Set Point := {p | ‖p‖ ≤ 3}

theorem box_compact : IsCompact box := by
  simpa only [box, Metric.closedBall, dist_zero_right] using
    isCompact_closedBall (0 : Point) 3

theorem box_iff {p : Point} : p ∈ box ↔ ‖xy p‖ ≤ 3 ∧ |ht p| ≤ 3 := by
  change ‖xyz (xy p) (ht p)‖ ≤ 3 ↔ _
  rw [norm_xyz, max_le_iff]

theorem box_coords {p : Point} : p ∈ box ↔ |p.1| ≤ 3 ∧ |p.2.1| ≤ 3 ∧ |ht p| ≤ 3 := by
  change max |p.1| (max |p.2.1| |ht p|) ≤ 3 ↔ _
  rw [max_le_iff, max_le_iff]

namespace Channel

/-- Distance from the axis in the plane at this height. -/
def offset (c : Channel) (p : Point) := ‖xy p - c.center (ht p)‖

theorem offset_cont (c : Channel) {p : Point} (hp : 0 < ht p) : ContinuousAt c.offset p :=
  (xy_cont.continuousAt.sub ((c.center_cont hp).comp ht_cont.continuousAt)).norm

/-- The open channel. -/
def hole (c : Channel) : Set Point :=
  {p | 0 < ht p ∧ ht p < c.top ∧ c.offset p < rad (ht p)}

theorem hole_open (c : Channel) : IsOpen c.hole := by
  apply isOpen_iff_mem_nhds.mpr
  intro p hp
  filter_upwards [ht_cont.continuousAt.eventually (lt_mem_nhds hp.1),
    ht_cont.continuousAt.eventually (gt_mem_nhds hp.2.1),
    (c.offset_cont hp.1).eventually_lt (rad_cont.comp ht_cont).continuousAt hp.2.2] with q a b d
  exact ⟨a, b, d⟩

theorem axis_mem {z : ℝ} (c : Channel) (hz : 0 < z) (h : z < c.top) : c.axis z ∈ c.hole := by
  refine ⟨hz, h, ?_⟩
  change ‖c.center z - c.center z‖ < rad z
  rw [sub_self, norm_zero]
  exact rad_pos hz

theorem near_le {c : Channel} {p : Point} (hz : 0 < ht p) (hp : c.offset p ≤ rad (ht p)) :
    ‖xy p‖ ≤ 2 := by
  have e := (norm_le_norm_sub_add (xy p) (c.center (ht p))).trans
    (add_le_add hp (c.center_le hz))
  exact e.trans (by linarith [rad_le (ht p)])

theorem far_of_near {c d : Channel} {p : Point} (hne : c ≠ d) (hz : 0 < ht p)
    (hp : c.offset p ≤ rad (ht p)) : rad (ht p) < d.offset p := by
  by_contra! h
  have e := norm_add_le (c.center (ht p) - xy p) (xy p - d.center (ht p))
  rw [sub_add_sub_cancel] at e
  rw [norm_sub_rev (c.center _) (xy p)] at e
  exact (diff hne hz).not_ge (e.trans (add_le_add hp h))

theorem not_in_other {c d : Channel} {p : Point} (hne : c ≠ d) (hz : 0 < ht p)
    (hp : c.offset p ≤ rad (ht p)) : p ∉ d.hole :=
  fun h ↦ (far_of_near hne hz hp).not_ge h.2.2.le

theorem inner_box : inner.hole ⊆ box := by
  intro p hp
  have e : ht p < 1 := hp.2.1
  refine box_iff.mpr ⟨(near_le hp.1 hp.2.2.le).trans (by norm_num), ?_⟩
  rw [abs_of_pos hp.1]
  linarith

end Channel

open Channel

/-- Remove both channels from the box. -/
def K : Set Point := {p | p ∈ box ∧ ∀ c : Channel, p ∉ c.hole}

theorem space_compact : IsCompact K := by
  have h : K = box \ (inner.hole ∪ outer.hole) := by
    ext p
    constructor
    · exact fun hp ↦ ⟨hp.1, fun e ↦ e.elim (hp.2 inner) (hp.2 outer)⟩
    intro hp
    refine ⟨hp.1, fun c h ↦ hp.2 ?_⟩
    cases c
    · exact Or.inl h
    exact Or.inr h
  rw [h]
  exact box_compact.diff (inner.hole_open.union outer.hole_open)

theorem space_separates : ¬ IsConnected Kᶜ := by
  intro h
  have cover : Kᶜ ⊆ inner.hole ∪ (outer.hole ∪ boxᶜ) := by
    intro p hp
    by_contra hn
    apply hp
    exact ⟨Classical.byContradiction fun e ↦ hn (Or.inr (Or.inr e)), fun c e ↦ hn (by
      cases c
      · exact Or.inl e
      exact Or.inr (Or.inl e))⟩
  have ha := inner.axis_mem (z := 1 / 2) (by norm_num) (by norm_num [top])
  have hb := outer.axis_mem (z := 1 / 2) (by norm_num) (by norm_num [top])
  obtain ⟨_, _, hu, hv⟩ := h.2 inner.hole (outer.hole ∪ boxᶜ) inner.hole_open
    (outer.hole_open.union box_compact.isClosed.isOpen_compl) cover
    ⟨_, fun e ↦ e.2 inner ha, ha⟩ ⟨_, fun e ↦ e.2 outer hb, Or.inl hb⟩
  exact hv.elim (not_in_other (c := inner) (d := outer) (fun h ↦ nomatch h) hu.1 hu.2.2.le)
    (fun e ↦ e (inner_box hu))

theorem outside_axes {c : Channel} {z : ℝ} {p : Point} (hz : 0 < z) (h : z < c.top)
    (hp : p ∈ K) : c.axis z ≠ p :=
  fun e ↦ hp.2 c (e ▸ c.axis_mem hz h)

/-- On the wall, belonging to the box and missing the channel suffice. -/
theorem in_space {p : Point} {c : Channel} (hb : p ∈ box) (hz : 0 < ht p)
    (hs : c.offset p ≤ rad (ht p)) (hn : p ∉ c.hole) : p ∈ K :=
  ⟨hb, fun d ↦ by
    by_cases h : c = d
    · exact h ▸ hn
    exact not_in_other h hz hs⟩

theorem below {p : Point} (hb : p ∈ box) (hz : ht p ≤ 0) : p ∈ K :=
  ⟨hb, fun _ e ↦ hz.not_gt e.1⟩

/-- The common limiting interval. -/
def J : Set Point := {p | |p.1| ≤ 1 ∧ p.2.1 = 0 ∧ ht p = 0}

theorem segment_sub : J ⊆ K := by
  intro p hp
  apply below _ (le_of_eq hp.2.2)
  rw [box_coords, hp.2.1, hp.2.2]
  exact ⟨hp.1.trans (by norm_num), by norm_num, by norm_num⟩

end

/-! ## The successive crossings

At one height in each slab the channel centres are level with each
other, in the opposite horizontal order to that at the ends. In the
middle part of the slab both centres run along straight lines.
-/

section

open Set Function Filter Topology

/-- Reciprocal height of a crossing. -/
def speed (n : ℕ) : ℝ := 8 * (n.succ : ℝ) + 3

theorem speed_ge (n : ℕ) : 11 ≤ speed n := by
  rw [speed, Nat.cast_succ]
  linarith [(Nat.cast_nonneg n : 0 ≤ (n : ℝ))]

theorem speed_pos (n : ℕ) : 0 < speed n := by linarith [speed_ge n]

/-- Height at a given time in the nth complete cycle after the initial cycle. -/
def level (n : ℕ) (t : ℝ) : ℝ := 1 / (speed n - 2 + t)

theorem level_pos (n : ℕ) {t : ℝ} (h : 0 ≤ t) : 0 < level n t :=
  one_div_pos.mpr (by linarith [speed_ge n])

theorem level_lt_one (n : ℕ) {t : ℝ} (h : 0 ≤ t) : level n t < 1 :=
  (div_lt_one (by linarith [speed_ge n] : 0 < speed n - 2 + t)).mpr (by linarith [speed_ge n])

theorem level_anti (n : ℕ) {t t' : ℝ} (h : 0 ≤ t) (he : t < t') : level n t' < level n t :=
  one_div_lt_one_div_of_lt (by linarith [speed_ge n]) (by linarith)

theorem phase_of_time {n : ℕ} {z t : ℝ} (hz : z < 1) (ha : 0 ≤ t) (hb : t < 8)
    (he : 1 / z = speed n - 2 + t) : phase z = t := by
  have ht : (1 / z - 1) / 8 = t / 8 + (n.succ : ℝ) := by rw [he, speed]; ring
  rw [phase, scale, min_eq_left hz.le, ht, Int.fract_add_natCast,
    Int.fract_eq_self.mpr ⟨by positivity, (div_lt_one (by norm_num)).mpr hb⟩]
  ring

theorem phase_level (n : ℕ) {t : ℝ} (ha : 0 ≤ t) (hb : t < 8) : phase (level n t) = t :=
  phase_of_time (n := n) (level_lt_one n ha) ha hb (by rw [level, one_div_one_div])

/-- The turn in the nth complete cycle after the initial cycle. -/
def slab (n : ℕ) : Set ℝ := Icc (level n 4) (level n 0)

theorem slab_pos {n : ℕ} {z : ℝ} (h : z ∈ slab n) : 0 < z :=
  (level_pos _ (by norm_num : (0 : ℝ) ≤ 4)).trans_le h.1

theorem slab_lt_one {n : ℕ} {z : ℝ} (h : z ∈ slab n) : z < 1 :=
  h.2.trans_lt (level_lt_one _ le_rfl)

theorem slabs_ordered {n m : ℕ} (h : n < m) : level m 0 < level n 4 := by
  apply one_div_lt_one_div_of_lt (by linarith [speed_ge n])
  have e : (n.succ : ℝ) + 1 ≤ (m.succ : ℝ) := by exact_mod_cast Nat.succ_le_succ h
  unfold speed
  linarith

theorem slab_unique {n m : ℕ} {z : ℝ} (hn : z ∈ slab n) (hm : z ∈ slab m) : n = m := by
  rcases lt_trichotomy n m with h | h | h
  · exact ((slabs_ordered h).not_ge (hn.1.trans hm.2)).elim
  · exact h
  exact ((slabs_ordered h).not_ge (hm.1.trans hn.2)).elim

theorem slab_formula {n : ℕ} {z : ℝ} (h : z ∈ slab n) :
    phase z ≤ 4 ∧ 1 / z = speed n - 2 + phase z := by
  have a := (le_one_div (slab_pos h) (by linarith [speed_ge n] : 0 < speed n - 2 + 0)).mp h.2
  have b := one_div_le_one_div_of_le (level_pos _ (by norm_num : (0 : ℝ) ≤ 4)) h.1
  rw [level, one_div_one_div] at b
  rw [phase_of_time (n := n) (t := 1 / z - speed n + 2) (slab_lt_one h)
    (by linarith) (by linarith) (by ring)]
  exact ⟨by linarith, by ring⟩

theorem slab_ends {n : ℕ} {z : ℝ} (h : z = level n 4 ∨ z = level n 0) :
    (Channel.inner.center z).1 = -1 ∧ (Channel.outer.center z).1 = 1 := by
  change Motion.left (phase z) = -1 ∧ Motion.right (phase z) = 1
  rcases h with rfl | rfl
  · rw [phase_level _ (by norm_num) (by norm_num)]
    norm_num [Motion.left, Motion.right, Motion.first]
  rw [phase_level _ le_rfl (by norm_num)]
  norm_num [Motion.left, Motion.right, Motion.first]

theorem slab_bounds {n : ℕ} {z : ℝ} (h : z ∈ slab n) :
    (Channel.inner.center z).1 ≤ 1 / 4 ∧ -(1 / 4) ≤ (Channel.outer.center z).1 := by
  have hz := (slab_formula h).1
  change Motion.left (phase z) ≤ 1 / 4 ∧ -(1 / 4) ≤ Motion.right (phase z)
  rw [Motion.left, Motion.right, ite_eq_left hz, ite_eq_left hz]
  have he := (Motion.first_bounds (phase_nonneg _) hz).2
  exact ⟨he, neg_le_neg he⟩

/-- The height where the two cuts meet. -/
def cross (n : ℕ) := level n 2

theorem cross_mem (n : ℕ) : cross n ∈ slab n :=
  ⟨(level_anti n (by norm_num : (0 : ℝ) ≤ 2) (by norm_num : (2 : ℝ) < 4)).le,
    (level_anti n le_rfl (by norm_num : (0 : ℝ) < 2)).le⟩

theorem central_near (n : ℕ) : ∀ᶠ z in 𝓝 (cross n),
    z ∈ slab n ∧ Channel.inner.center z = (1 / 4, speed n * (z - cross n)) ∧
      Channel.outer.center z = (-(1 / 4), - (speed n * (z - cross n))) := by
  have a : level n 3 < cross n := level_anti _ (by norm_num) (by norm_num)
  have b : cross n < level n 1 := level_anti _ (by norm_num) (by norm_num)
  filter_upwards [Ioo_mem_nhds a b] with z hz
  have hs : z ∈ slab n :=
    ⟨((level_anti n (by norm_num) (by norm_num : (3 : ℝ) < 4)).trans hz.1).le,
      (hz.2.trans (level_anti n le_rfl (by norm_num))).le⟩
  have h := (slab_formula hs).2
  have hl := (le_one_div (slab_pos hs) (by linarith [speed_ge n] : 0 < speed n - 2 + 1)).mp hz.2.le
  have hr := one_div_le_one_div_of_le (level_pos _ (by norm_num : (0 : ℝ) ≤ 3)) hz.1.le
  rw [level, one_div_one_div] at hr
  obtain ⟨hu, hv, hg⟩ := Motion.middle (t := phase z) (by linarith) (by linarith)
  have e : scale z * Motion.gap (phase z) = speed n * (z - cross n) := by
    rw [scale, min_eq_left (slab_lt_one hs).le, hg, cross, level, sub_add_cancel]
    have he := (div_eq_iff (slab_pos hs).ne').mp h
    rw [mul_sub (speed n), mul_one_div_cancel (speed_pos n).ne']
    linarith
  exact ⟨hs, Prod.ext hu e, Prod.ext hv ((mul_neg _ _).trans (congrArg Neg.neg e))⟩

theorem at_cross (n : ℕ) : Channel.inner.center (cross n) = (1 / 4, 0) ∧
    Channel.outer.center (cross n) = (-(1 / 4), 0) := by
  simpa using (central_near n).self_of_nhds.2

theorem only_cross {n : ℕ} {z : ℝ} (h : z ∈ slab n)
    (he : (Channel.inner.center z).2 = (Channel.outer.center z).2) : z = cross n := by
  have u := mul_left_cancel₀ (scale_pos (slab_pos h)).ne' he
  change Motion.gap (phase z) = -Motion.gap (phase z) at u
  obtain ⟨h₁, h₂⟩ := slab_formula h
  have hp := Motion.gap_zero h₁ (by linarith)
  rw [hp] at h₂
  rw [cross, level, ← h₂, one_div_one_div]

end

end TopologyByExample.Minc
