/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Minc.Channels
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Local retractions off the channels

Straighten each truncated channel by an ambient homeomorphism.
Radial projection supplies local retractions near every point of the
separator except on the limiting segment.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Minc

/-! ## Coordinates straightening a truncated channel

Use the centre and radius in each horizontal plane to straighten
a tube above a positive cutoff height. Below the cutoff the same
formulas with the data at the cutoff give a global homeomorphism.
-/

section

open Set Function Filter Topology

/-- A choice of channel and a positive cutoff below one. -/
structure Tube where
  /-- The channel. -/
  c : Channel
  /-- The lower height. -/
  a : ℝ
  /-- The cutoff is positive. -/
  pos : 0 < a
  /-- The cutoff lies below the cap. -/
  small : a < 1

namespace Tube

variable (T : Tube)

/-- Midpoint of the height interval. -/
def mid := (T.a + T.c.top) / 2

/-- Half its length. -/
def span := (T.c.top - T.a) / 2

theorem span_pos : 0 < T.span := by unfold span; linarith [T.c.top_ge, T.small]

theorem mid_low : T.mid - T.span = T.a := by unfold mid span; ring

theorem mid_high : T.mid + T.span = T.c.top := by unfold mid span; ring

theorem mid_mem : T.mid ∈ Ioo T.a T.c.top := by
  constructor <;> linarith [T.span_pos, T.mid_low, T.mid_high]

/-- The height after straightening in the inverse direction. -/
def z (w : Point) := T.mid + T.span * ht w

theorem z_cont : Continuous T.z := continuous_const.add (continuous_const.mul ht_cont)

/-- Use data at the cutoff below it. -/
def levelAt (z : ℝ) := max T.a z

theorem level_pos (z : ℝ) : 0 < T.levelAt z := T.pos.trans_le (le_max_left _ _)

theorem level_cont : Continuous T.levelAt := continuous_const.max continuous_id

theorem rad_ne (z : ℝ) : rad (T.levelAt z) ≠ 0 := (rad_pos (T.level_pos z)).ne'

theorem center_cont : Continuous (T.c.center ∘ T.levelAt) :=
  continuous_iff_continuousAt.mpr fun z ↦
    (T.c.center_cont (T.level_pos z)).comp T.level_cont.continuousAt

/-- Send the open unit ball in the maximum norm to the truncated tube. -/
def send (w : Point) : Point :=
  xyz (T.c.center (T.levelAt (T.z w)) + rad (T.levelAt (T.z w)) • xy w) (T.z w)

/-- Read normalized coordinates. -/
def read (p : Point) : Point :=
  xyz ((rad (T.levelAt (ht p)))⁻¹ • (xy p - T.c.center (T.levelAt (ht p))))
    ((ht p - T.mid) / T.span)

theorem send_cont : Continuous T.send :=
  xyz_cont ((T.center_cont.comp T.z_cont).add
    (((rad_cont.comp T.level_cont).comp T.z_cont).smul xy_cont)) T.z_cont

theorem read_cont : Continuous T.read :=
  xyz_cont ((((rad_cont.comp T.level_cont).comp ht_cont).inv₀ (fun p ↦ T.rad_ne (ht p))).smul
    (xy_cont.sub (T.center_cont.comp ht_cont))) ((ht_cont.sub continuous_const).div_const _)

theorem read_send (w : Point) : T.read (T.send w) = w := by
  change xyz ((rad (T.levelAt (T.z w)))⁻¹ •
    ((T.c.center (T.levelAt (T.z w)) + rad (T.levelAt (T.z w)) • xy w) -
      T.c.center (T.levelAt (T.z w)))) ((T.z w - T.mid) / T.span) = w
  rw [add_sub_cancel_left, inv_smul_smul₀ (T.rad_ne _), z, add_sub_cancel_left,
    mul_div_cancel_left₀ _ T.span_pos.ne', xyz_xy]

theorem send_read (p : Point) : T.send (T.read p) = p := by
  have e : T.z (T.read p) = ht p := by
    change T.mid + T.span * ((ht p - T.mid) / T.span) = ht p
    rw [mul_div_cancel₀ _ T.span_pos.ne', add_sub_cancel]
  rw [send, e]
  change xyz (T.c.center (T.levelAt (ht p)) + rad (T.levelAt (ht p)) •
    ((rad (T.levelAt (ht p)))⁻¹ • (xy p - T.c.center (T.levelAt (ht p))))) (ht p) = p
  rw [smul_inv_smul₀ (T.rad_ne _), add_sub_cancel, xyz_xy]

/-- The global coordinate homeomorphism. -/
def chart : Point ≃ₜ Point where
  toFun := T.send
  invFun := T.read
  left_inv := T.read_send
  right_inv := T.send_read
  continuous_toFun := T.send_cont
  continuous_invFun := T.read_cont

theorem ht_send (w : Point) : ht (T.send w) = T.z w := rfl

theorem offset_send {w : Point} (h : T.a ≤ ht (T.send w)) :
    T.c.offset (T.send w) = rad (ht (T.send w)) * ‖xy w‖ := by
  rw [ht_send] at h
  change ‖T.c.center (T.levelAt (T.z w)) + rad (T.levelAt (T.z w)) • xy w -
    T.c.center (T.z w)‖ = rad (T.z w) * ‖xy w‖
  rw [levelAt, max_eq_right h, add_sub_cancel_left, norm_smul, Real.norm_eq_abs,
    abs_of_pos (rad_pos (T.pos.trans_le h))]

theorem z_mem_iff (w : Point) :
    |ht w| < 1 ↔ T.a < ht (T.send w) ∧ ht (T.send w) < T.c.top := by
  rw [abs_lt, ht_send, z, ← mul_lt_mul_iff_right₀ T.span_pos,
    ← show T.span * ht w < T.span * 1 ↔ ht w < 1 from mul_lt_mul_iff_right₀ T.span_pos]
  constructor
  · rintro ⟨hl, hr⟩
    constructor <;> linarith [T.mid_low, T.mid_high]
  rintro ⟨hl, hr⟩
  constructor <;> linarith [T.mid_low, T.mid_high]

theorem z_mem {w : Point} (h : ‖w‖ ≤ 1) :
    T.a ≤ ht (T.send w) ∧ ht (T.send w) ≤ T.c.top := by
  have hv : |ht w| ≤ 1 := (le_max_right ‖xy w‖ _).trans ((norm_xyz _ _).ge.trans h)
  obtain ⟨hl, hr⟩ := abs_le.mp hv
  rw [ht_send, z]
  constructor
  · linarith [T.mid_low, mul_le_mul_of_nonneg_left hl T.span_pos.le]
  linarith [T.mid_high, mul_le_mul_of_nonneg_left hr T.span_pos.le]

theorem send_near {w : Point} (h : ‖w‖ ≤ 1) :
    T.c.offset (T.send w) ≤ rad (ht (T.send w)) := by
  have e := (T.z_mem h).1
  have hv : ‖xy w‖ ≤ 1 := (le_max_left _ |ht w|).trans ((norm_xyz _ _).ge.trans h)
  rw [T.offset_send e]
  exact mul_le_of_le_one_right (rad_pos (T.pos.trans_le e)).le hv

theorem send_inside (w : Point) :
    ‖w‖ < 1 ↔ T.a < ht (T.send w) ∧ T.send w ∈ T.c.hole := by
  have e : ‖w‖ = max ‖xy w‖ |ht w| := norm_xyz (xy w) (ht w)
  rw [e, max_lt_iff, T.z_mem_iff]
  constructor
  · rintro ⟨hx, ha, hb⟩
    have h := T.pos.trans ha
    refine ⟨ha, h, hb, ?_⟩
    rw [T.offset_send ha.le]
    exact mul_lt_of_lt_one_right (rad_pos h) hx
  rintro ⟨ha, hz, hb, hu⟩
  refine ⟨?_, ha, hb⟩
  rw [T.offset_send ha.le] at hu
  exact lt_of_mul_lt_mul_left (by rwa [mul_one]) (rad_pos hz).le

theorem send_zero : T.send 0 = T.c.axis T.mid := by
  have ez : T.z 0 = T.mid := by change T.mid + T.span * 0 = _; ring
  rw [send, ez, levelAt, max_eq_right T.mid_mem.1.le, show xy 0 = 0 from rfl, smul_zero, add_zero]
  rfl

end Tube

end

/-! ## Projection onto the sides or the bottom

In normalized coordinates project radially from the centre of the
cube onto its boundary. The centre of the outer cube lies above the
box, so that entire channel can be projected at once.
-/

section

open Set Function Filter Topology

namespace Tube

open Channel

variable (T : Tube) {p w : Point}

/-- The lower closed cap at the cutoff height. -/
def cap : Set Point := {p | ht p = T.a ∧ T.c.offset p ≤ rad (ht p)}

theorem wall_box (hw : ‖w‖ ≤ 1) (hz : ht (T.send w) ≤ 3) : T.send w ∈ box := by
  have h := T.pos.trans_le (T.z_mem hw).1
  exact box_iff.mpr ⟨(near_le h (T.send_near hw)).trans (by norm_num),
    (abs_of_pos h).le.trans hz⟩

theorem wall (hw : ‖w‖ = 1) (hz : ht (T.send w) ≤ 3) :
    T.send w ∈ K ∨ T.send w ∈ T.cap := by
  rcases (T.z_mem hw.le).1.eq_or_lt with he | he
  · exact Or.inr ⟨he.symm, T.send_near hw.le⟩
  exact Or.inl (in_space (T.wall_box hw.le hz) (T.pos.trans he) (T.send_near hw.le)
    (fun h ↦ hw.ge.not_gt ((T.send_inside w).mpr ⟨he, h⟩)))

/-- Project out from the centre, keeping the exterior fixed. -/
def expand (w : Point) := (min 1 ‖w‖)⁻¹ • w

theorem expand_cont (hw : w ≠ 0) : ContinuousAt expand w :=
  ((continuousAt_const.min continuousAt_id.norm).inv₀
    (lt_min one_pos (norm_pos_iff.mpr hw)).ne').smul continuousAt_id

theorem expand_norm (hw : w ≠ 0) (hl : ‖w‖ < 1) : ‖expand w‖ = 1 := by
  rw [expand, min_eq_right hl.le, norm_smul, Real.norm_eq_abs,
    abs_of_pos (inv_pos.mpr (norm_pos_iff.mpr hw)), inv_mul_cancel₀ (norm_ne_zero_iff.mpr hw)]

/-- Push a point off the truncated channel along a normalized radius. -/
def push (p : Point) := T.send (expand (T.read p))

theorem push_cont (h : T.read p ≠ 0) : ContinuousAt T.push p :=
  T.send_cont.continuousAt.comp ((expand_cont h).comp T.read_cont.continuousAt)

theorem push_norm (p : Point) (h : 1 ≤ ‖T.read p‖) : T.push p = p := by
  rw [push, expand, min_eq_left h, inv_one, one_smul, T.send_read]

theorem open_iff (p : Point) : ‖T.read p‖ < 1 ↔ T.a < ht p ∧ p ∈ T.c.hole := by
  rw [T.send_inside, T.send_read]

theorem eq_outside (p : Point) (h : p ∉ T.c.hole) : T.push p = p :=
  T.push_norm p (le_of_not_gt fun e ↦ h ((T.open_iff p).mp e).2)

theorem outer_mid (h : T.c = outer) : 3 < T.mid := by
  rw [mid, h, top]
  linarith [T.pos]

theorem outer_read (h : T.c = outer) (hp : p ∈ box) : T.read p ≠ 0 := by
  intro he
  have e := T.send_read p
  rw [he, T.send_zero] at e
  rw [← e] at hp
  exact (T.outer_mid h).not_ge (abs_le.mp (box_iff.mp hp).2).2

theorem new_height (hp : p ∈ box) (he : T.read p ≠ 0) (hl : ‖T.read p‖ < 1) :
    ht (T.push p) ≤ 3 := by
  have hb : ht p ≤ 3 := (abs_le.mp (box_iff.mp hp).2).2
  cases h : T.c with
  | inner =>
    have e := (T.z_mem (expand_norm he hl).le).2
    rw [h] at e
    exact e.trans (by norm_num [top])
  | outer =>
    have hmid := T.outer_mid h
    have hh : ht (T.read p) < 0 :=
      div_neg_of_neg_of_pos (sub_neg.mpr (hb.trans_lt hmid)) T.span_pos
    have hg : ht (expand (T.read p)) ≤ ht (T.read p) := by
      change (min 1 ‖T.read p‖)⁻¹ * ht (T.read p) ≤ _
      have e : 1 ≤ (min 1 ‖T.read p‖)⁻¹ :=
        one_le_inv₀ (lt_min one_pos (norm_pos_iff.mpr he)) |>.mpr (min_le_left _ _)
      simpa only [one_mul] using mul_le_mul_of_nonpos_right e hh.le
    have e : T.z (T.read p) ≤ 3 := by rw [← T.ht_send, T.send_read]; exact hb
    exact le_trans (add_le_add_right (mul_le_mul_of_nonneg_left hg T.span_pos.le) _) e

theorem push_mem (hp : p ∈ box) (he : T.read p ≠ 0) : T.push p ∈ box := by
  by_cases hl : ‖T.read p‖ < 1
  · exact T.wall_box (expand_norm he hl).le (T.new_height hp he hl)
  rwa [T.push_norm p (le_of_not_gt hl)]

theorem hits_wall (hp : p ∈ box) (he : T.read p ≠ 0) (hl : ‖T.read p‖ < 1) :
    T.push p ∈ K ∨ T.push p ∈ T.cap :=
  T.wall (expand_norm he hl) (T.new_height hp he hl)

end Tube

end

/-! ## Neighborhood retracts off the limiting interval

At positive height a neighborhood meets at most one open channel.
Push it off that channel using a cutoff strictly below the point.
At height zero outside the limiting interval there is no channel nearby.
-/

section

open Set Function Filter Topology

open Channel

theorem offset_x {c : Channel} {p : Point} : |p.1 - (c.center (ht p)).1| ≤ c.offset p :=
  le_max_left _ _

theorem offset_y {c : Channel} {p : Point} : |p.2.1 - (c.center (ht p)).2| ≤ c.offset p :=
  le_max_right _ _

/-- A closed region containing both channels, meeting height zero just in J. -/
def envelope : Set Point :=
  {p | 0 ≤ ht p ∧ |p.1| ≤ 1 + ht p ∧ |p.2.1| ≤ 2 * ht p}

theorem envelope_closed : IsClosed envelope := by
  simp only [envelope, ofPred_and]
  exact (isClosed_le continuous_const ht_cont).inter
    ((isClosed_le continuous_fst.abs (continuous_const.add ht_cont)).inter
      (isClosed_le continuous_snd.fst.abs (ht_cont.const_mul _)))

theorem inside_envelope {c : Channel} {p : Point} (h : p ∈ c.hole) : p ∈ envelope := by
  have hx := (abs_sub_abs_le_abs_sub p.1 (c.center (ht p)).1).trans (offset_x.trans h.2.2.le)
  have hy := (abs_sub_abs_le_abs_sub p.2.1 (c.center (ht p)).2).trans (offset_y.trans h.2.2.le)
  unfold rad at hx hy
  have e : scale (ht p) ≤ ht p := min_le_left _ _
  refine ⟨h.1.le, ?_, ?_⟩
  · linarith [h.1, c.x_le (ht p)]
  linarith [h.1, c.y_le h.1]

/-- A continuous relative retraction of some ambient neighborhood. -/
def RetractsAt (q : Point) :=
  ∃ (r : Point → Point) (U : Set Point), U ∈ 𝓝 q ∧
    ContinuousOn r U ∧ MapsTo r (box ∩ U) K ∧ EqOn r id (K ∩ U)

theorem retract_off {q : Point} (h : q ∉ envelope) : RetractsAt q := by
  refine ⟨id, envelopeᶜ, envelope_closed.isOpen_compl.mem_nhds h, continuousOn_id, ?_,
    fun _ _ ↦ rfl⟩
  exact fun _ hp ↦ ⟨hp.1, fun _ he ↦ hp.2 (inside_envelope he)⟩

theorem retract_one {q : Point} {d : Channel} (hq : q ∈ K) (hz : 0 < ht q)
    (he : rad (ht q) < d.offset q) (T : Tube) (hc : T.c ≠ d) (ha : T.a < ht q) :
    RetractsAt q := by
  have hn : T.read q ≠ 0 := by
    intro he
    have h : ‖T.read q‖ < 1 := by rw [he, norm_zero]; exact one_pos
    exact hq.2 _ ((T.open_iff q).mp h).2
  have hv : ∀ᶠ p in 𝓝 q, T.read p ≠ 0 ∧ T.a < ht p ∧ T.a < ht (T.push p) ∧
      rad (ht p) < d.offset p := by
    have hw : T.a < ht (T.push q) := by rw [T.eq_outside q (hq.2 _)]; exact ha
    exact (T.read_cont.continuousAt.eventually (eventually_ne_nhds hn)).and
      ((ht_cont.continuousAt.eventually (lt_mem_nhds ha)).and
      (((ht_cont.continuousAt.comp (T.push_cont hn)).eventually (lt_mem_nhds hw)).and
       ((rad_cont.comp ht_cont).continuousAt.eventually_lt (d.offset_cont hz) he)))
  refine ⟨T.push, _, hv, fun _ h ↦ (T.push_cont h.1).continuousWithinAt, ?_,
    fun p h ↦ T.eq_outside p (h.1.2 _)⟩
  rintro p ⟨hp, h⟩
  by_cases hl : ‖T.read p‖ < 1
  · exact (T.hits_wall hp h.1 hl).resolve_right (fun e ↦ h.2.2.1.ne e.1.symm)
  rw [T.push_norm _ (le_of_not_gt hl)]
  refine ⟨hp, fun c ec ↦ ?_⟩
  have hcd : c = T.c ∨ c = d := by
    generalize T.c = b at *
    cases b <;> cases c <;> cases d <;> first | exact (hc rfl).elim | exact Or.inl rfl |
      exact Or.inr rfl
  rcases hcd with rfl | rfl
  · exact hl ((T.open_iff p).mpr ⟨h.2.1, ec⟩)
  exact h.2.2.2.not_ge ec.2.2.le

/-- The compactum is a neighborhood retract relative to the box off J. -/
theorem retract_exists {q : Point} (hq : q ∈ K) (hj : q ∉ J) : RetractsAt q := by
  by_cases he : q ∈ envelope
  · have hz : 0 < ht q := lt_of_le_of_ne he.1 (by
      intro e
      refine hj ⟨by linarith [he.2.1], ?_, e.symm⟩
      exact abs_nonpos_iff.mp (by linarith [he.2.2]))
    let a := scale (ht q) / 2
    have h : 0 < a := half_pos (scale_pos hz)
    have h' : a < 1 := (half_lt_self (scale_pos hz)).trans_le (scale_le _)
    have h'' : a < ht q := (half_lt_self (scale_pos hz)).trans_le (min_le_left _ _)
    by_cases hv : rad (ht q) < outer.offset q
    · exact retract_one hq hz hv ⟨inner, a, h, h'⟩ (fun h ↦ nomatch h) h''
    have hf := far_of_near (c := outer) (d := inner) (fun h ↦ nomatch h) hz (le_of_not_gt hv)
    exact retract_one hq hz hf ⟨outer, a, h, h'⟩ (fun h ↦ nomatch h) h''
  exact retract_off he

end

end TopologyByExample.Minc
