/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinManifoldBooking

/-!
# Rudin’s manifold and interpolation between vertical strips

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RudinManifold


/-- A vertical parametrisation at each abscissa. True indicates a lower fibre. -/
abbrev Panel := I → Bool × (I → I)

namespace Panel

/-- Height after collapsing lower fibres to the axis. -/
def level (p : Panel) (x y : I) : ℝ := if (p x).1 then 0 else ((p x).2 y).val

/-- The lower support. -/
def supp (p : Panel) : Set I := {x | (p x).1 = true}

/-- Regularity required of all intermediate parametrisations. -/
structure Good (p : Panel) : Prop where
  /-- No vertical folding. -/
  mono : ∀ x, StrictMono (p x).2
  /-- Only countably many fibres are lower. -/
  small : (supp p).Countable
  /-- The collapsed height is jointly continuous. -/
  cont : Continuous (fun d : D ↦ level p d.1 d.2)
  /-- Entire fibres shrink towards every lower abscissa. -/
  thin : ∀ x ∈ supp p, ∀ ε : ℝ, 0 < ε → ∀ᶠ t in 𝓝 x, ∀ y, level p t y < ε

/-- Collapsed heights are nonnegative. -/
theorem level_nonneg (p : Panel) (x y : I) : 0 ≤ level p x y := by
  unfold level
  split
  · exact le_rfl
  · exact ((p x).2 y).property.1.le

/-- Collapsed heights are strictly below one. -/
theorem level_lt (p : Panel) (x y : I) : level p x y < 1 := by
  unfold level
  split
  · exact zero_lt_one
  · exact ((p x).2 y).property.2

/-- Upper fibres have strictly positive height. -/
theorem level_pos {p : Panel} {x : I} (h : (p x).1 = false) (y : I) :
    0 < level p x y := by
  simpa [level, h] using ((p x).2 y).property.1

variable {p q : Panel} {a b : I}

/-- Affine interpolation of two heights. -/
def mix (a b x : I) (u v : ℝ) : ℝ :=
  ((b.val - x.val) * u + (x.val - a.val) * v) / (b.val - a.val)

/-- Interpolation preserves strict bounds. -/
theorem mix_between {x : I} {u v l r : ℝ} (hx : a < x) (hy : x < b)
    (hu : l < u ∧ u < r) (hv : l < v ∧ v < r) :
    l < mix a b x u v ∧ mix a b x u v < r := by
  have h₁ : 0 < b.val - x.val := sub_pos.mpr hy
  have h₂ : 0 < x.val - a.val := sub_pos.mpr hx
  have h₃ : 0 < b.val - a.val := sub_pos.mpr (hx.trans hy)
  unfold mix
  constructor
  · rw [lt_div_iff₀ h₃]
    nlinarith [mul_lt_mul_of_pos_left hu.1 h₁, mul_lt_mul_of_pos_left hv.1 h₂]
  · rw [div_lt_iff₀ h₃]
    nlinarith [mul_lt_mul_of_pos_left hu.2 h₁, mul_lt_mul_of_pos_left hv.2 h₂]

/-- Keep the left parametrisation through the first cut and the right one
from the second cut, filling the intervening gap by linear interpolation. -/
def splice (p q : Panel) (a b : I) : Panel := fun x ↦
  if hx : x ≤ a then p x else if hy : b ≤ x then q x else
    (false, fun y ↦ ⟨mix a b x ((p a).2 y).val ((q b).2 y).val,
      mix_between (lt_of_not_ge hx) (lt_of_not_ge hy) ((p a).2 y).property
        ((q b).2 y).property⟩)

/-- The left panel remains unchanged up to the first cut. -/
theorem splice_left {x : I} (h : x ≤ a) : splice p q a b x = p x := by
  simp [splice, h]

/-- The right panel remains unchanged from the second cut onwards. -/
theorem splice_right (hab : a < b) {x : I} (h : b ≤ x) : splice p q a b x = q x := by
  simp [splice, (hab.trans_le h).not_ge, h]

/-- The only lower points after splicing occur strictly inside the retained parts. -/
theorem splice_lower (ha : (p a).1 = false) (hb : (q b).1 = false)
    {x : I} (hx : x ∈ supp (splice p q a b)) :
    x < a ∧ x ∈ supp p ∨ b < x ∧ x ∈ supp q := by
  change (splice p q a b x).1 = true at hx
  unfold splice at hx
  split at hx
  · rename_i h
    exact .inl ⟨h.lt_of_ne (by rintro rfl; simp [ha] at hx), hx⟩
  split at hx
  · rename_i h
    exact .inr ⟨h.lt_of_ne (by rintro rfl; simp [hb] at hx), hx⟩
  · contradiction

private theorem splice_formula (ha : (p a).1 = false) (hb : (q b).1 = false) (x y : I) :
    level (splice p q a b) x y =
      if x ≤ a then level p x y else if b ≤ x then level q x y else
        mix a b x (level p a y) (level q b y) := by
  unfold level splice
  split
  · rfl
  split
  · rfl
  · simp [ha, hb]

/-- A common strict upper bound at the cuts holds throughout the gap. -/
theorem splice_bound (ha : (p a).1 = false) (hb : (q b).1 = false)
    {x y : I} {ε : ℝ} (hx : a ≤ x) (hy : x ≤ b)
    (hu : level p a y < ε) (hv : level q b y < ε) :
    level (splice p q a b) x y < ε := by
  rw [splice_formula ha hb]
  split
  · rename_i h
    rwa [h.antisymm hx]
  split
  · rename_i h
    rwa [hy.antisymm h]
  · rename_i h₁ h₂
    exact (mix_between (lt_of_not_ge h₁) (lt_of_not_ge h₂)
      ⟨level_pos ha _, hu⟩ ⟨level_pos hb _, hv⟩).2

/-- Splicing at upper fibres preserves regularity. -/
theorem Good.splice_good (hp : Good p) (hq : Good q) (hab : a < b)
    (ha : (p a).1 = false) (hb : (q b).1 = false) : Good (splice p q a b) where
  mono x := by
    unfold splice
    split
    · exact hp.mono x
    split
    · exact hq.mono x
    rename_i h₁ h₂
    intro y z hy
    have h₃ : 0 < b.val - a.val := sub_pos.mpr hab
    exact div_lt_div_of_pos_right (add_lt_add
      (mul_lt_mul_of_pos_left (show ((p a).2 y).val < ((p a).2 z).val from hp.mono _ hy)
        (sub_pos.mpr (lt_of_not_ge h₂)))
      (mul_lt_mul_of_pos_left (show ((q b).2 y).val < ((q b).2 z).val from hq.mono _ hy)
        (sub_pos.mpr (lt_of_not_ge h₁)))) h₃
  small := (hp.small.union hq.small).mono fun _ hx ↦
    (splice_lower ha hb hx).imp And.right And.right
  cont := by
    have hn : b.val - a.val ≠ 0 := (sub_pos.mpr (show a.val < b.val from hab)).ne'
    have hc : Continuous (fun d : D ↦ mix a b d.1 (level p a d.2) (level q b d.2)) := by
      have hl : Continuous (fun d : D ↦ level p a d.2) :=
        hp.cont.comp (continuous_const.prodMk continuous_snd)
      have hr : Continuous (fun d : D ↦ level q b d.2) :=
        hq.cont.comp (continuous_const.prodMk continuous_snd)
      unfold mix
      fun_prop
    simp_rw [splice_formula ha hb]
    refine hp.cont.if_le (hq.cont.if_le hc continuous_const continuous_fst ?_)
      continuous_fst continuous_const ?_
    · intro d hd
      simp [mix, ← hd, hn, mul_div_cancel_left₀]
    · intro d hd
      simp [hd, hab.not_ge, mix, hn, mul_div_cancel_left₀]
  thin x hx ε hε := by
    rcases splice_lower ha hb hx with ⟨hl, hh⟩ | ⟨hr, hh⟩
    · filter_upwards [gt_mem_nhds hl, hp.thin x hh ε hε] with t ht hh'
      simpa only [level, splice_left (le_of_lt ht)] using hh'
    · filter_upwards [lt_mem_nhds hr, hq.thin x hh ε hε] with t ht hh'
      simpa only [level, splice_right hab (le_of_lt ht)] using hh'

/-- Every nonempty horizontal interval admits an upper fibre. -/
theorem Good.gap (hp : Good p) (hab : a < b) :
    ∃ x ∈ Ioo a b, (p x).1 = false := by
  by_contra! h
  have hc : (Ioo a.val b.val).Countable := by
    refine (hp.small.image Subtype.val).mono ?_
    intro t ht
    let x : I := ⟨t, a.property.1.trans ht.1, ht.2.trans b.property.2⟩
    exact ⟨x, Bool.eq_true_of_not_eq_false (h x ⟨ht.1, ht.2⟩), rfl⟩
  rw [← Cardinal.le_aleph0_iff_set_countable, Cardinal.mk_Ioo_real hab] at hc
  exact Cardinal.aleph0_lt_continuum.not_ge hc

/-- The default chart, also used to the right of every new abscissa. -/
def basic (a : I) : Panel := fun x ↦
  if h : x = a then (true, id) else
    (false, fun y ↦ ⟨|x.val - a.val| * ((y.val + 1) / 2), by
      have hn : 0 < |x.val - a.val| := abs_pos.mpr (sub_ne_zero.mpr
        (fun he ↦ h (Subtype.ext he)))
      have hl : |x.val - a.val| < 1 := abs_lt.mpr (by
        constructor <;> linarith [x.property.1, x.property.2, a.property.1, a.property.2])
      have h₀ := y.property.1
      constructor
      · positivity
      · exact (mul_lt_of_lt_one_right hn (by linarith [y.property.2])).trans hl⟩)

/-- The default chart has the required central fibre. -/
theorem basic_at (a : I) : basic a a = (true, id) := by simp [basic]

/-- The same formula for collapsed height works across the central fibre. -/
theorem basic_level (a x y : I) : level (basic a) x y = |x.val - a.val| * ((y.val + 1) / 2) := by
  by_cases h : x = a
  · simp [h, level, basic_at]
  · simp [level, basic, h]

/-- The default chart is regular. -/
theorem basic_good (a : I) : Good (basic a) where
  mono x := by
    unfold basic
    split
    · exact strictMono_id
    rename_i h
    intro y z hy
    have hn : 0 < |x.val - a.val| := abs_pos.mpr (sub_ne_zero.mpr
      (fun he ↦ h (Subtype.ext he)))
    exact mul_lt_mul_of_pos_left (div_lt_div_of_pos_right
      (add_lt_add_left (show y.val < z.val from hy) _) (by norm_num)) hn
  small := (countable_singleton a).mono fun x hx ↦ by
    by_contra hn
    simp [supp, basic, show x ≠ a from hn] at hx
  cont := by
    simp_rw [basic_level]
    fun_prop
  thin x hx ε hε := by
    have he : x = a := by
      by_contra hn
      simp [supp, basic, hn] at hx
    subst x
    filter_upwards [Metric.ball_mem_nhds a hε] with t ht
    intro y
    rw [basic_level]
    exact (mul_le_of_le_one_right (abs_nonneg _) (by linarith [y.property.2])).trans_lt
      (by simpa [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq] using ht)

/-- Linear rescaling on each half of the interval. -/
def tilt (v y : I) : I :=
  if h : y.val ≤ 1 / 2 then ⟨2 * y.val * v.val, by
    have H := v.property.1
    have K := y.property.1
    exact ⟨by positivity, by nlinarith [v.property.2]⟩⟩
  else ⟨1 - 2 * (1 - y.val) * (1 - v.val), by
    have H := v.property.1
    have K := v.property.2
    have L := y.property.2
    constructor <;> nlinarith⟩

/-- Both linear pieces increase strictly and meet at the midpoint. -/
theorem tilt_strict (v : I) : StrictMono (tilt v) := by
  intro y z h
  change y.val < z.val at h
  change (tilt v y).val < (tilt v z).val
  have H := v.property.1
  have K := v.property.2
  unfold tilt
  split_ifs <;> dsimp <;> nlinarith

/-- The two linear pieces cover the entire interval. -/
theorem tilt_surj (v : I) : Function.Surjective (tilt v) := by
  intro z
  have H := v.property.1
  have K := v.property.2
  have H' := z.property.1
  have K' := z.property.2
  by_cases h : z.val ≤ v.val
  · have hp : 0 < 2 * v.val := by positivity
    have hl : z.val / (2 * v.val) ≤ 1 / 2 := (div_le_iff₀ hp).mpr (by linarith)
    refine ⟨⟨_, div_pos H' hp, hl.trans_lt (by norm_num)⟩, Subtype.ext ?_⟩
    simp only [tilt, dite_eq_left hl]
    field_simp
  · have hp : 0 < 2 * (1 - v.val) := by linarith
    have hl : (1 - z.val) / (2 * (1 - v.val)) < 1 / 2 :=
      (div_lt_iff₀ hp).mpr (by linarith)
    have h₁ : 0 < (1 - z.val) / (2 * (1 - v.val)) := div_pos (by linarith) hp
    have h₂ : ¬ 1 - (1 - z.val) / (2 * (1 - v.val)) ≤ 1 / 2 := by linarith
    refine ⟨⟨1 - (1 - z.val) / (2 * (1 - v.val)), by constructor <;> linarith⟩,
      Subtype.ext ?_⟩
    simp only [tilt, dite_eq_right h₂]
    have hh : 0 < 1 - v.val := by linarith
    field_simp
    ring

/-- A piecewise linear change of parameter sending the midpoint to a given height. -/
def changeHeight (v : I) : I ≃o I :=
  StrictMono.orderIsoOfSurjective _ (tilt_strict v) (tilt_surj v)

/-- The indicated height is attained at the midpoint. -/
theorem changeHeight_mid (v : I) : changeHeight v mid = v := by
  change tilt v mid = v
  exact Subtype.ext (by simp [tilt, mid])

/-- Reparametrisation along the fibres. -/
def reparam (p : Panel) (e : I ≃o I) : Panel := fun x ↦ ((p x).1, (p x).2 ∘ e)

/-- A fixed vertical coordinate change preserves regularity. -/
theorem Good.reparam_good (hp : Good p) (e : I ≃o I) : Good (reparam p e) where
  mono x := (hp.mono x).comp e.strictMono
  small := hp.small
  cont := hp.cont.comp (continuous_fst.prodMk (e.continuous.comp continuous_snd))
  thin x hx ε he := (hp.thin x hx ε he).mono fun _ h y ↦ h (e y)

end Panel

end TopologyByExample.RudinManifold
