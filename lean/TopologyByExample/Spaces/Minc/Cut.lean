/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Minc.Degree
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Crossings detect the difference of two parities

A map of the double square to the separator cannot have odd parity
about a point on the inner axis. Otherwise the two systems of cuts
in successive slabs yield too many independent crossing cochains.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Minc

/-! ## The two outward cuts

On a short edge record the change of side of the horizontal half-line
drawn from a moving centre. Truncate each cut to a slab. A failure of
local closedness can occur only at the far ends of the cut.
-/

section

open Set Function Filter Topology

/-- A property of a square holds for every four points in some neighborhood. -/
def CellNear (p : Point) (Q : Point → Point → Point → Point → Prop) :=
  ∃ U ∈ 𝓝 p, ∀ a ∈ U, ∀ b ∈ U, ∀ c ∈ U, ∀ d ∈ U, Q a b c d

/-- All the edges inside a neighborhood vanish. -/
def Silent (A : Grid.Edge Point) (p : Point) :=
  ∃ U ∈ 𝓝 p, ∀ a ∈ U, ∀ b ∈ U, A a b = 0

theorem Silent.closed {A : Grid.Edge Point} {p : Point} (h : Silent A p) :
    CellNear p (fun a b c d ↦ Grid.curl A a b c d = 0) := by
  obtain ⟨U, hu, e⟩ := h
  refine ⟨U, hu, fun a ha b hb c hc d hd ↦ ?_⟩
  simp only [Grid.curl, e a ha b hb, e a ha c hc, e b hb d hd, e c hc d hd, add_zero]

theorem Silent.left {A : Grid.Edge Point} {p : Point} (h : Silent A p) (B : Grid.Edge Point) :
    CellNear p (fun a b c d ↦ Grid.cup A B a b c d = 0) := by
  obtain ⟨U, hu, e⟩ := h
  refine ⟨U, hu, fun a ha b hb c hc _ _ ↦ ?_⟩
  simp only [Grid.cup, e a ha b hb, e a ha c hc, zero_mul, add_zero]

theorem Silent.right {B : Grid.Edge Point} {p : Point} (h : Silent B p) (A : Grid.Edge Point) :
    CellNear p (fun a b c d ↦ Grid.cup A B a b c d = 0) := by
  obtain ⟨U, hu, e⟩ := h
  refine ⟨U, hu, fun _ _ b hb c hc d hd ↦ ?_⟩
  simp only [Grid.cup, e b hb d hd, e c hc d hd, mul_zero, add_zero]

theorem CellNear.and {p : Point} {P Q : Point → Point → Point → Point → Prop}
    (h : CellNear p P) (k : CellNear p Q) :
    CellNear p (fun a b c d ↦ P a b c d ∧ Q a b c d) := by
  obtain ⟨U, hu, h⟩ := h
  obtain ⟨V, hv, k⟩ := k
  exact ⟨U ∩ V, inter_mem hu hv, fun a ha b hb c hc d hd ↦
    ⟨h a ha.1 b hb.1 c hc.1 d hd.1, k a ha.2 b hb.2 c hc.2 d hd.2⟩⟩

theorem CellNear.mono {p : Point} {P Q : Point → Point → Point → Point → Prop}
    (h : CellNear p P) (k : ∀ a b c d, P a b c d → Q a b c d) : CellNear p Q := by
  obtain ⟨U, hu, h⟩ := h
  exact ⟨U, hu, fun a ha b hb c hc d hd ↦ k a b c d (h a ha b hb c hc d hd)⟩

namespace Channel

/-- Orient the abscissa outwards, with the negative side chosen on either cut. -/
def side : Channel → ℝ → ℝ
  | inner => id
  | outer => Neg.neg

theorem side_cont (c : Channel) : Continuous c.side := by
  cases c
  · exact continuous_id
  exact continuous_id.neg

theorem side_inj (c : Channel) : Injective c.side := by
  cases c
  · exact injective_id
  exact neg_injective

/-- The abscissa condition for counting a crossing of this cut. -/
def mask (c : Channel) (n : ℕ) (p : Point) :=
  ht p ∈ slab n ∧ c.side p.1 ≤ c.side (c.center (ht p)).1

/-- Signed vertical displacement from the horizontal cut in the current plane. -/
def vertical (c : Channel) (p : Point) := (c.center (ht p)).2 - p.2.1

/-- Points on the cut. -/
def Active (c : Channel) (n : ℕ) (p : Point) := c.mask n p ∧ c.vertical p = 0

open Classical in
/-- The change of vertical sign counted on the chosen side. -/
def cut (c : Channel) (n : ℕ) : Grid.Edge Point :=
  fun a b ↦ if c.mask n a then Grid.diff (bit ∘ c.vertical) a b else 0

variable {c : Channel} {n : ℕ} {p : Point}

theorem cut_of_mask {q : Point} (h : c.mask n p) :
    c.cut n p q = Grid.diff (bit ∘ c.vertical) p q := ite_eq_left h

theorem cut_off {q : Point} (h : ¬ c.mask n p) : c.cut n p q = 0 := ite_eq_right h

theorem mask_bound (h : c.mask n p) : c.side p.1 ≤ 1 / 4 := by
  apply h.2.trans
  obtain ⟨a, b⟩ := slab_bounds h.1
  cases c
  · exact a
  exact neg_le.mp b

theorem cut_far {q : Point} (h : 1 / 4 < c.side p.1) : c.cut n p q = 0 :=
  cut_off (fun hm ↦ h.not_ge (mask_bound hm))

theorem vertical_cont (c : Channel) (h : 0 < ht p) : ContinuousAt c.vertical p :=
  ((c.center_cont h).comp ht_cont.continuousAt).snd.sub continuousAt_snd.fst

theorem inactive (h : ¬ c.Active n p) : Silent (c.cut n) p := by
  by_cases hz : ht p ∈ slab n
  · by_cases hm : c.mask n p
    · have e := bit_stable (c.vertical_cont (slab_pos hz)) (fun k ↦ h ⟨hm, k⟩)
      refine ⟨{q | bit (c.vertical q) = bit (c.vertical p)}, e, fun a ha b hb ↦ ?_⟩
      by_cases ha' : c.mask n a
      · rw [cut_of_mask ha']
        exact Grid.diff_eq_zero ((show bit (c.vertical a) = _ from ha).trans
          (show bit (c.vertical b) = _ from hb).symm)
      exact cut_off ha'
    have he : c.side (c.center (ht p)).1 < c.side p.1 :=
      lt_of_not_ge fun hu ↦ hm ⟨hz, hu⟩
    have hl : ∀ᶠ q in 𝓝 p, c.side (c.center (ht q)).1 < c.side q.1 :=
      ((c.side_cont.continuousAt.comp
        ((c.center_cont (slab_pos hz)).comp ht_cont.continuousAt).fst)).eventually_lt
      (c.side_cont.comp continuous_fst).continuousAt he
    exact ⟨_, hl, fun _ h _ _ ↦ cut_off (fun hc ↦ not_le_of_gt h hc.2)⟩
  have he := ht_cont.continuousAt.eventually ((isClosed_Icc.isOpen_compl).mem_nhds
    (show ht p ∈ (slab n)ᶜ from hz))
  exact ⟨_, he, fun _ h _ _ ↦ cut_off (fun hc ↦ h hc.1)⟩

theorem Active.strict (h : c.Active n p) (hp : p ∈ K) :
    c.side p.1 < c.side (c.center (ht p)).1 := by
  apply lt_of_le_of_ne h.1.2
  intro e
  have hz := slab_pos h.1.1
  have e' : c.axis (ht p) = p :=
    Prod.ext ((side_inj c e).symm) (Prod.ext (sub_eq_zero.mp h.2) rfl)
  exact outside_axes hz ((slab_lt_one h.1.1).trans_le (c.top_ge)) hp e'

theorem Active.near (h : c.Active n p) (hp : p ∈ K) (hx : -1 < c.side p.1) :
    ∀ᶠ q in 𝓝 p, c.mask n q := by
  have hn : ¬ (ht p = level n 4 ∨ ht p = level n 0) := by
    intro he
    have e : c.side (c.center (ht p)).1 = -1 := by
      obtain ⟨a, b⟩ := slab_ends he
      cases c
      · exact a
      exact congrArg Neg.neg b
    exact hx.not_ge (h.1.2.trans e.le)
  have hl : level n 4 < ht p := lt_of_le_of_ne h.1.1.1 fun e ↦ hn (Or.inl e.symm)
  have hr : ht p < level n 0 := lt_of_le_of_ne h.1.1.2 fun e ↦ hn (Or.inr e)
  have hs : ∀ᶠ q in 𝓝 p, c.side q.1 < c.side (c.center (ht q)).1 :=
    (c.side_cont.comp continuous_fst).continuousAt.eventually_lt
      (c.side_cont.continuousAt.comp
        ((c.center_cont (slab_pos h.1.1)).comp ht_cont.continuousAt).fst) (h.strict hp)
  filter_upwards [ht_cont.continuousAt.eventually (Ioo_mem_nhds hl hr), hs] with q hq hu
  exact ⟨Ioo_subset_Icc_self hq, hu.le⟩

theorem closed_near (c : Channel) (n : ℕ) (hp : p ∈ K) :
    CellNear p (fun a b d e ↦ -(3 / 4) < c.side a.1 → Grid.curl (c.cut n) a b d e = 0) := by
  by_cases hx : -1 < c.side p.1
  · by_cases ha : c.Active n p
    · refine ⟨_, ha.near hp hx, fun a a' b b' d d' e _ _ ↦ ?_⟩
      rw [Grid.curl, cut_of_mask a', cut_of_mask d', cut_of_mask a', cut_of_mask b']
      exact Grid.curl_diff _ _ _ _ _
    exact (inactive ha).closed.mono (fun _ _ _ _ e _ ↦ e)
  have e : c.side p.1 < -(3 / 4) := by linarith
  have hu := (c.side_cont.comp (continuous_fst (X := ℝ) (Y := ℝ × ℝ))).continuousAt.eventually
    (gt_mem_nhds e)
  exact ⟨_, hu, fun a ha _ _ _ _ _ _ he ↦ (not_lt_of_ge (le_of_lt ha) he).elim⟩

end Channel

end

/-! ## One crossing measures a difference of degrees

The other two signs in a degree summand can be taken along the two
sloping cut surfaces. Their product is supported on the common line,
between the centres.
-/

section

open Set Function Filter Topology

open Channel

/-- The first sloping vertical displacement. -/
def rise (n : ℕ) (p : Point) := speed n * (ht p - cross n) - p.2.1

/-- The second sloping vertical displacement. -/
def fall (n : ℕ) (p : Point) := -(speed n * (ht p - cross n)) - p.2.1

theorem rise_cont (n : ℕ) : Continuous (rise n) := by unfold rise ht; fun_prop

theorem fall_cont (n : ℕ) : Continuous (fall n) := by unfold fall ht; fun_prop

/-- Coordinates for testing at the end of a crossing segment. -/
def probe (c : Channel) (n : ℕ) (p : Point) : Point :=
  ((c.center (cross n)).1 - p.1, rise n p, fall n p)

theorem sum_test (n : ℕ) (a b c d : Point) :
    (test (probe inner n) + test (probe outer n)) a b c d =
      (bit (1 / 4 - a.1) + bit (-(1 / 4) - a.1)) *
      Grid.cup (Grid.diff (bit ∘ rise n)) (Grid.diff (bit ∘ fall n)) a b c d := by
  simp only [Pi.add_apply, test, Grid.index, probe, (at_cross n).1, (at_cross n).2, add_mul]
  rfl

theorem simultaneous {p : Point} {n : ℕ} (hr : rise n p = 0) (hf : fall n p = 0)
    (hx : -(1 / 4) ≤ p.1) (hx' : p.1 ≤ 1 / 4) : inner.Active n p ∧ outer.Active n p := by
  unfold rise at hr
  unfold fall at hf
  have he : speed n * (ht p - cross n) = 0 := by linarith
  have hz := sub_eq_zero.mp ((mul_eq_zero.mp he).resolve_left (speed_pos n).ne')
  have hy : p.2.1 = 0 := by linarith
  rw [Active, Active, mask, mask, vertical, vertical, hz, hy, (at_cross n).1, (at_cross n).2]
  exact ⟨⟨⟨cross_mem n, hx'⟩, sub_self _⟩, ⟨cross_mem n, neg_le_neg hx⟩, sub_self _⟩

theorem sign_silent {p : Point} {f : Point → ℝ} (h : Continuous f) (ne : f p ≠ 0) :
    Silent (Grid.diff (bit ∘ f)) p :=
  ⟨_, bit_stable h.continuousAt ne,
    fun _ ha _ hb ↦ Grid.diff_eq_zero (Eq.trans ha (Eq.symm hb))⟩

theorem sum_near_zero {p : Point} {n : ℕ} (h : ¬ (inner.Active n p ∧ outer.Active n p)) :
    CellNear p (fun a b c d ↦ (test (probe inner n) + test (probe outer n)) a b c d = 0) := by
  by_cases hr : rise n p = 0
  · by_cases hf : fall n p = 0
    · obtain hlt | hlt : p.1 < -(1 / 4) ∨ 1 / 4 < p.1 := by
        by_contra! he
        exact h (simultaneous hr hf he.1 he.2)
      · have he : ∀ᶠ q in 𝓝 p, q.1 < -(1 / 4) := continuousAt_fst.eventually (gt_mem_nhds hlt)
        refine ⟨_, he, fun a (ha : a.1 < -(1 / 4)) _ _ _ _ _ _ ↦ ?_⟩
        dsimp only
        rw [sum_test, bit_of_nonneg (by linarith : 0 ≤ 1 / 4 - a.1),
          bit_of_nonneg (sub_nonneg.mpr ha.le), twice, zero_mul]
      have he : ∀ᶠ q in 𝓝 p, 1 / 4 < q.1 := continuousAt_fst.eventually (lt_mem_nhds hlt)
      refine ⟨_, he, fun a (ha : 1 / 4 < a.1) _ _ _ _ _ _ ↦ ?_⟩
      dsimp only
      rw [sum_test, bit_of_neg (sub_neg.mpr ha),
        bit_of_neg (by linarith : -(1 / 4) - a.1 < 0), add_zero, zero_mul]
    apply ((sign_silent (fall_cont n) hf).right (Grid.diff (bit ∘ rise n))).mono
    intro a b c d e
    rw [sum_test, e, mul_zero]
  apply ((sign_silent (rise_cont n) hr).left (Grid.diff (bit ∘ fall n))).mono
  intro a b c d e
  rw [sum_test, e, mul_zero]

theorem two_active {p : Point} {n : ℕ} (h : inner.Active n p ∧ outer.Active n p) (hp : p ∈ K) :
    CellNear p (fun a b c d ↦ Grid.cup (inner.cut n) (outer.cut n) a b c d =
      (test (probe inner n) + test (probe outer n)) a b c d) := by
  have hz := only_cross h.1.1.1 ((sub_eq_zero.mp h.1.2).trans (sub_eq_zero.mp h.2.2).symm)
  have ha : - (1 / 4) < p.1 := by
    have e := h.2.strict hp
    rw [hz, (at_cross n).2] at e
    exact lt_of_neg_lt_neg e
  have hb : p.1 < 1 / 4 := by
    have e := h.1.strict hp
    rw [hz, (at_cross n).1] at e
    exact e
  have hv : ∀ᶠ q in 𝓝 p, inner.mask n q ∧ outer.mask n q ∧
      inner.vertical q = rise n q ∧ outer.vertical q = fall n q ∧
      -(1 / 4) < q.1 ∧ q.1 < 1 / 4 := by
    have he := central_near n
    rw [← hz] at he
    filter_upwards [ht_cont.continuousAt.eventually he,
      continuousAt_fst.eventually (Ioo_mem_nhds ha hb)] with q hq hx
    rw [hz] at hq
    refine ⟨⟨hq.1, ?_⟩, ⟨hq.1, ?_⟩, ?_, ?_, hx⟩
    · rw [hq.2.1]
      exact hx.2.le
    · rw [hq.2.2]
      exact neg_le_neg hx.1.le
    · rw [vertical, hq.2.1]
      rfl
    rw [vertical, hq.2.2]
    rfl
  refine ⟨_, hv, fun a ha b hb c hc d hd ↦ ?_⟩
  dsimp only
  rw [sum_test, bit_of_nonneg (sub_nonneg.mpr ha.2.2.2.2.2.le),
    bit_of_neg (sub_neg.mpr ha.2.2.2.2.1), add_zero, one_mul]
  simp only [Grid.cup, cut_of_mask ha.1, cut_of_mask hb.2.1, cut_of_mask hc.2.1, Grid.diff,
    comp_apply, ha.2.2.1, hb.2.2.1, hc.2.2.1, hd.2.2.2.1, hb.2.2.2.1, hc.2.2.2.1]

/-- The two edge cochains pick out the difference of the two degree summands. -/
theorem diagonal {p : Point} (hp : p ∈ K) (n : ℕ) :
    CellNear p (fun a b c d ↦ Grid.cup (inner.cut n) (outer.cut n) a b c d =
      (test (probe inner n) + test (probe outer n)) a b c d) := by
  by_cases h : inner.Active n p ∧ outer.Active n p
  · exact two_active h hp
  have e : CellNear p (fun a b c d ↦ Grid.cup (inner.cut n) (outer.cut n) a b c d = 0) := by
    by_cases hi : inner.Active n p
    · exact (inactive (fun he ↦ h ⟨hi, he⟩)).right _
    exact (inactive hi).left _
  exact (e.and (sum_near_zero h)).mono (fun _ _ _ _ h ↦ h.1.trans h.2.symm)

theorem off_diagonal (p : Point) {n m : ℕ} (h : n ≠ m) :
    CellNear p (fun a b c d ↦ Grid.cup (inner.cut n) (outer.cut m) a b c d = 0) := by
  by_cases hi : inner.Active n p
  · exact (inactive (fun he ↦ h (slab_unique hi.1.1 he.1.1))).right _
  exact (inactive hi).left _

end

/-! ## Degree tests along the axes

Move the test point along a centre line, then change the last two
linear coordinates so their zero sets coincide locally with the cuts.
The outer centre line reaches above the entire box.
-/

section

open Set Function Filter Topology

open Channel

/-- A surface with values in the complement of the open channels. -/
def Carried (S : Surface Point) := ∀ b x, S.val b x ∈ K

/-- A line segment parameter in a vector space. -/
def mix {X : Type*} [AddCommGroup X] [Module ℝ X] (t : unitInterval) (x y : X) :=
  (1 - (t : ℝ)) • x + (t : ℝ) • y

theorem mix_zero {X : Type*} [AddCommGroup X] [Module ℝ X] (x y : X) : mix 0 x y = x := by
  simp [mix]

theorem mix_one {X : Type*} [AddCommGroup X] [Module ℝ X] (x y : X) : mix 1 x y = y := by
  simp [mix]

theorem mix_mem {a b u v : ℝ} (ha : a ∈ Ioo u v) (hb : b ∈ Ioo u v) (t : unitInterval) :
    mix t a b ∈ Ioo u v := by
  by_cases h : (t : ℝ) = 0
  · simpa [mix, h] using ha
  have ht := lt_of_le_of_ne t.property.1 (Ne.symm h)
  have hs := sub_nonneg.mpr t.property.2
  simp only [mix, smul_eq_mul, mem_Ioo]
  constructor
  · linarith [mul_le_mul_of_nonneg_left ha.1.le hs, mul_lt_mul_of_pos_left hb.1 ht]
  linarith [mul_le_mul_of_nonneg_left ha.2.le hs, mul_lt_mul_of_pos_left hb.2 ht]

variable {S : Surface Point} {e : F} {c : Channel}

theorem Carried.avoid (h : Carried S) {z : ℝ} (hz : z ∈ Ioo 0 c.top) (b x) :
    c.axis z ≠ S.val b x :=
  outside_axes hz.1 hz.2 (h b x)

theorem AtPoint.axis {z z' : ℝ} (h : AtPoint S (c.axis z) e) (hs : Carried S)
    (hz : z ∈ Ioo 0 c.top) (hz' : z' ∈ Ioo 0 c.top) : AtPoint S (c.axis z') e := by
  have hcont : Continuous (fun t ↦ mix t z z') := by unfold mix; fun_prop
  refine h.path (fun t ↦ c.axis (mix t z z')) ?_ (by rw [mix_zero]) (by rw [mix_one])
    (fun t ↦ hs.avoid (mix_mem hz hz' t))
  exact continuous_iff_continuousAt.mpr fun t ↦
    (c.axis_cont (mix_mem hz hz' t).1).comp (f := fun u ↦ mix u z z') hcont.continuousAt

theorem axis_cross (c : Channel) (n : ℕ) : cross n ∈ Ioo 0 c.top :=
  ⟨slab_pos (cross_mem n), (slab_lt_one (cross_mem n)).trans_le c.top_ge⟩

theorem outer_zero (h : Carried S) (n : ℕ) : AtPoint S (outer.axis (cross n)) 0 := by
  have e : AtPoint S (outer.axis 4) 0 := by
    apply Parity.third 1
    intro b p
    have hz := (abs_le.mp (box_iff.mp (h b p).1).2).2
    apply bit_of_nonneg
    change 0 ≤ 4 - ht (S.val b p)
    linarith
  exact e.axis h (by norm_num [top]) (axis_cross _ _)

/-- Change the two vertical coordinates to the two sloping tests. -/
def tilt (n : ℕ) (t : unitInterval) (p : Point) : Point :=
  (p.1, p.2.1 - (t : ℝ) * speed n * p.2.2, mix t p.2.2 (p.2.1 + speed n * p.2.2))

theorem tilt_ne (n : ℕ) (t : unitInterval) {p : Point} (hp : p ≠ 0) : tilt n t p ≠ 0 := by
  intro e
  have hx : p.1 = 0 := congrArg Prod.fst e
  have hy : p.2.1 - (t : ℝ) * speed n * p.2.2 = 0 := congrArg (fun p ↦ p.2.1) e
  have hz : mix t p.2.2 (p.2.1 + speed n * p.2.2) = 0 := congrArg (fun p ↦ p.2.2) e
  have h : 0 < 1 - (t : ℝ) + (t : ℝ) * ((t : ℝ) * speed n + speed n) := by
    have ht : 0 ≤ (t : ℝ) := t.property.1
    have h1 := mul_nonneg ht (mul_nonneg ht (speed_pos n).le)
    linarith [mul_le_mul_of_nonneg_left (speed_ge n) ht]
  have hz' : p.2.2 = 0 := by
    apply (mul_eq_zero.mp (show (1 - (t : ℝ) + (t : ℝ) *
        ((t : ℝ) * speed n + speed n)) * p.2.2 = 0 from ?_)).resolve_left h.ne'
    simp only [mix, smul_eq_mul] at hz
    rw [sub_eq_zero.mp hy] at hz
    linarith
  rw [hz', mul_zero, sub_zero] at hy
  exact hp (Prod.ext hx (Prod.ext hy hz'))

theorem probe_eq (c : Channel) (n : ℕ) (p : Point) :
    tilt n 1 (c.axis (cross n) - p) = probe c n p := by
  simp only [tilt, probe, rise, fall, axis, xyz, ht, mix_one, Prod.fst_sub,
    Prod.snd_sub, show ((1 : unitInterval) : ℝ) = 1 from rfl, one_mul]
  have e : (c.center (cross n)).2 = 0 := by
    cases c
    · rw [(at_cross n).1]
    rw [(at_cross n).2]
  rw [e]
  congr 2 <;> ring

theorem AtPoint.probe (n : ℕ) (h : AtPoint S (c.axis (cross n)) e) (hs : Carried S) :
    Parity (fun b p ↦ Minc.probe c n (S.val b p)) e := by
  apply Parity.homotopy h
    (fun b x ↦ tilt n x.1 (c.axis (cross n) - S.val b x.2))
  · intro b
    have hc := S.cont b
    unfold tilt mix
    fun_prop
  · intro t p hp
    rw [S.glue p hp]
  · exact fun b x ↦ tilt_ne n x.1 (sub_ne_zero.mpr (hs.avoid (axis_cross c n) b x.2))
  · intro b p
    simp [tilt, mix_zero]
    rfl
  exact fun b p ↦ probe_eq c n (S.val b p)

end

/-! ## Passing from local cochain identities to grid sums

Use compactness of the parameter squares twice. First choose a single
coarse grid on which the abscissa changes little. Then arbitrarily
refine the grid to enforce finitely many local cut calculations.
-/

section

open Set Function Filter Topology

open Channel Grid

variable {S : Surface Point} {n m : ℕ}

theorem Carried.fine (h : Carried S) {P : Point → Point → Point → Point → Prop}
    (hl : ∀ p ∈ K, CellNear p P) :
    ∀ᶠ k : ℕ in atTop, ∀ b, ∀ i < k, ∀ j < k, P (S.grid k b i j) (S.grid k b (i + 1) j)
      (S.grid k b i (j + 1)) (S.grid k b (i + 1) (j + 1)) := by
  have hs := S.small (fun U ↦ ∀ a ∈ U, ∀ b ∈ U, ∀ c ∈ U, ∀ d ∈ U, P a b c d)
    (fun s t ↦ hl _ (h s t))
  filter_upwards [hs] with k hk
  intro b i hi j hj
  obtain ⟨_, hp, a, b, c, d⟩ := hk b i hi j hj
  exact hp _ a _ b _ c _ d

theorem Carried.diag (h : Carried S) (n : ℕ) (hp : AtPoint S (inner.axis (cross n)) 1) :
    ∀ᶠ k : ℕ in atTop, both k (S.grid k) (cup (inner.cut n) (outer.cut n)) = 1 := by
  filter_upwards [h.fine (fun _ hz ↦ diagonal hz n), hp.probe n h, (outer_zero h n).probe n h]
    with k hk h₁ h₂
  rw [both_congr (g := S.grid k) (P := cup (inner.cut n) (outer.cut n))
      (Q := test (probe inner n) + test (probe outer n))
      (fun b i hi j hj ↦ hk b i hi j hj), both_add, degree_test, degree_test, h₁, h₂, add_zero]

theorem Carried.off (h : Carried S) (hne : n ≠ m) :
    ∀ᶠ k : ℕ in atTop, both k (S.grid k) (cup (inner.cut n) (outer.cut m)) = 0 := by
  filter_upwards [h.fine (fun p _ ↦ off_diagonal p hne)] with k hk
  rw [← both_zero k (S.grid k)]
  exact both_congr hk

/-- Closedness of a cut away from the edge of its slab. -/
def GoodAt (k : ℕ) (c : Channel) (n : ℕ) (g : Net Point) :=
  ∀ i < k, ∀ j < k, -(3 / 4) < c.side (g i j).1 → cell (curl (c.cut n)) g i j = 0

theorem Carried.good (h : Carried S) (c : Channel) (n : ℕ) :
    ∀ᶠ k : ℕ in atTop, ∀ b, GoodAt k c n (S.grid k b) :=
  h.fine fun _ hp ↦ c.closed_near n hp

/-- Range of abscissae in one block. -/
def Narrow (m : ℕ) (g : Net Point) :=
  ∀ i ≤ m, ∀ j ≤ m, |(g i j).1 - (g 0 0).1| < 1 / 8

theorem narrow_exists (S : Surface Point) :
    ∃ n : ℕ, 0 < n ∧ ∀ b, ∀ m : ℕ, 0 < m → ∀ i < n, ∀ j < n,
      Narrow m (block m i j (S.grid (n * m) b)) := by
  have h (b) : ∀ᶠ n : ℕ in atTop, ∀ m : ℕ, 0 < m → ∀ i < n, ∀ j < n,
      Narrow m (block m i j (S.grid (n * m) b)) := by
    obtain ⟨δ, hδ, he⟩ := Metric.uniformContinuous_iff.mp
      (CompactSpace.uniformContinuous_of_continuous (S.cont b).fst) (1 / 8) (by norm_num)
    filter_upwards [eventually_gt_atTop 0,
      tendsto_one_div_atTop_nhds_zero_nat.eventually (gt_mem_nhds hδ)] with n hn hd
    intro m hm i hi j hj a ha d hd'
    have hc : dist (atVertex (n * m) (i * m + a) (j * m + d))
        (atVertex (n * m) (i * m) (j * m)) < δ := by
      rw [Prod.dist_eq]
      exact max_lt ((mark_block hn hm hi ha).trans_lt hd) ((mark_block hn hm hj hd').trans_lt hd)
    have e := he hc
    rw [Real.dist_eq] at e
    exact e
  exact ((eventually_gt_atTop 0).and (eventually_all.mpr h)).exists

theorem block_lt {i a : ℕ} (hi : i < n) (ha : a < m) : i * m + a < n * m :=
  block_le hi (show a + 1 ≤ m from ha)

theorem GoodAt.block_closed {u : ℕ} {c : Channel} {g : Net Point}
    (h : GoodAt (n * m) c u g) {i j : ℕ} (hi : i < n) (hj : j < n)
    (ha : ∀ a ≤ m, ∀ b ≤ m, -(3 / 4) < c.side (block m i j g a b).1) :
    Grid.Closed m (c.cut u) (block m i j g) :=
  fun a h₁ b h₂ ↦ h _ (block_lt hi h₁) _ (block_lt hj h₂) (ha a h₁.le b h₂.le)

theorem far_vanishes {g : Net Point} {c : Channel} (u : ℕ)
    (ha : ∀ a ≤ m, ∀ b ≤ m, 1 / 4 < c.side (g a b).1) :
    Vanishes m (c.cut u) g := by
  intro j hj i hi
  exact ⟨cut_far (ha i hi.le j hj), cut_far (ha j hj i hi.le)⟩

theorem compatible_of_narrow {g : Net Point} {i j u v w : ℕ} (hi : i < n) (hj : j < n)
    (h : Narrow m (block m i j g))
    (hu : GoodAt (n * m) inner u g) (hv : GoodAt (n * m) inner v g)
    (hw : GoodAt (n * m) outer w g) :
    Compatible m (inner.cut u + inner.cut v) (outer.cut w) (block m i j g) := by
  by_cases hl : (block m i j g 0 0).1 < -(1 / 2)
  · right; left
    apply far_vanishes
    intro a ha b hb
    change 1 / 4 < -(block m i j g a b).1
    linarith [(abs_lt.mp (h a ha b hb)).2]
  by_cases hr : 1 / 2 < (block m i j g 0 0).1
  · left
    have hfar : ∀ a ≤ m, ∀ b ≤ m, 1 / 4 < inner.side (block m i j g a b).1 := by
      intro a ha b hb
      change 1 / 4 < (block m i j g a b).1
      linarith [(abs_lt.mp (h a ha b hb)).1]
    exact (far_vanishes u hfar).add (far_vanishes v hfar)
  right; right
  have ha : ∀ a ≤ m, ∀ b ≤ m, -(3 / 4) < inner.side (block m i j g a b).1 := by
    intro a ha b hb
    change -(3 / 4) < (block m i j g a b).1
    linarith [(abs_lt.mp (h a ha b hb)).1]
  refine ⟨(hu.block_closed hi hj ha).add (hv.block_closed hi hj ha), hw.block_closed hi hj ?_⟩
  intro a ha b hb
  change -(3 / 4) < -(block m i j g a b).1
  linarith [(abs_lt.mp (h a ha b hb)).2]

/-- A surface mapping into the compactum cannot have odd parity inside the inner hole. -/
theorem Carried.no_odd (h : Carried S) {z : ℝ} (hz : z ∈ Ioo 0 inner.top) :
    ¬ AtPoint S (inner.axis z) 1 := by
  intro he
  obtain ⟨n, hn, hs⟩ := narrow_exists S
  have hdiag : ∀ᶠ k : ℕ in atTop, ∀ u : Indices n,
      both k (S.grid k) (cup (inner.cut u) (outer.cut u)) = 1 :=
    eventually_all.mpr fun u ↦ h.diag u (he.axis h hz (axis_cross inner u))
  have hoff : ∀ᶠ k : ℕ in atTop, ∀ u v : Indices n, u ≠ v →
      both k (S.grid k) (cup (inner.cut u) (outer.cut v)) = 0 := by
    refine eventually_all.mpr fun u ↦ eventually_all.mpr fun v ↦ ?_
    by_cases huv : u = v
    · exact Eventually.of_forall fun _ he ↦ (he huv).elim
    exact (h.off (fun e ↦ huv (Fin.ext e))).mono fun _ e _ ↦ e
  have hg (c : Channel) : ∀ᶠ k : ℕ in atTop, ∀ u : Indices n, ∀ b,
      GoodAt k c u (S.grid k b) := eventually_all.mpr fun u ↦ h.good c u
  have ht : Tendsto (fun m ↦ n * m) atTop atTop :=
    tendsto_atTop_mono (fun _ ↦ Nat.le_mul_of_pos_left _ hn) tendsto_id
  obtain ⟨m, hm, hd, ho, hu, hv⟩ := ((eventually_gt_atTop 0).and
    (ht.eventually (hdiag.and (hoff.and ((hg inner).and (hg outer)))))).exists
  refine Grid.bound (S.matched (Nat.mul_pos hn hm)) (fun u ↦ inner.cut u)
    (fun v ↦ outer.cut v) ?_ hd ho
  intro u v w b i hi j hj
  exact compatible_of_narrow hi hj (hs b m hm i hi j hj) (hu u b) (hu v b) (hv w b)

end

end TopologyByExample.Minc
