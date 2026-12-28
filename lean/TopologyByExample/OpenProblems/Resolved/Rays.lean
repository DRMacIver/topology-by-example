/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Topology.MetricSpace.ProperSpace.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Field

/-!
# Curves which approach their own beginning

For a function `a` on the line with values in a metric space `E` consider the curve
`t ↦ (a t, l t, t * l t)` in `E × ℝ × ℝ`, where `l t = t / (1 + t ^ 4)` for `t ≥ 0` and `l t = 0`
for `t ≤ 0`. The last two coordinates tend to zero at both ends of the line, and for `t > 0` they
determine `t`. If the values of `a` at positive numbers are repeated at negative ones, then the
range of the curve is compact. If `a` oscillates at infinity, then no path defined on a compact
interval runs through points of the curve with arbitrarily large parameters.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Metric

namespace TopologyByExample.LineCurve

/-- The height of the curve over its first coordinate. -/
@[expose] noncomputable def lev (t : ℝ) : ℝ := max t 0 / (1 + t ^ 4)

/-- The second height, whose quotient by the first one is the parameter. -/
@[expose] noncomputable def mid (t : ℝ) : ℝ := t * lev t

theorem lev_of_nonpos {t : ℝ} (h : t ≤ 0) : lev t = 0 := by rw [lev, max_eq_right h, zero_div]

theorem mid_of_nonpos {t : ℝ} (h : t ≤ 0) : mid t = 0 := by rw [mid, lev_of_nonpos h, mul_zero]

theorem lev_pos {t : ℝ} (h : 0 < t) : 0 < lev t := by
  rw [lev, max_eq_left h.le]
  positivity

theorem lev_nonneg (t : ℝ) : 0 ≤ lev t := by
  rcases le_or_gt t 0 with h | h
  exacts [(lev_of_nonpos h).ge, (lev_pos h).le]

theorem mid_nonneg (t : ℝ) : 0 ≤ mid t := by
  rcases le_or_gt t 0 with h | h
  exacts [(mid_of_nonpos h).ge, mul_nonneg h.le (lev_nonneg t)]

theorem lev_one : lev 1 = 1 / 2 := by norm_num [lev]

@[fun_prop]
theorem continuous_lev : Continuous lev := by
  unfold lev
  exact (continuous_id.max continuous_const).div (by fun_prop) fun t ↦ by positivity

@[fun_prop]
theorem continuous_mid : Continuous mid := by unfold mid; fun_prop

theorem lev_le_inv {t : ℝ} (h : 1 ≤ t) : lev t ≤ t⁻¹ ∧ mid t ≤ t⁻¹ := by
  have h0 : 0 < t := by linarith
  have h1 : lev t * t ^ 3 ≤ 1 := by
    rw [lev, max_eq_left h0.le, div_mul_eq_mul_div, div_le_one (by positivity)]
    nlinarith [sq_nonneg t]
  have h2 := lev_nonneg t
  have hm : mid t ≤ t⁻¹ := by
    rw [mid, ← mul_le_mul_iff_left₀ h0, inv_mul_cancel₀ h0.ne']
    nlinarith [mul_nonneg h2 (mul_nonneg h0.le (mul_nonneg h0.le (sub_nonneg.mpr h)))]
  refine ⟨le_trans ?_ hm, hm⟩
  rw [mid]
  nlinarith

theorem lev_le_one (t : ℝ) : lev t ≤ 1 ∧ mid t ≤ 1 := by
  rcases le_or_gt t 0 with h | h
  · rw [lev_of_nonpos h, mid_of_nonpos h]
    norm_num
  rcases le_or_gt 1 t with h1 | h1
  · have := inv_le_one_of_one_le₀ h1
    exact ⟨(lev_le_inv h1).1.trans this, (lev_le_inv h1).2.trans this⟩
  · have h2 : lev t ≤ 1 := by
      rw [lev, max_eq_left h.le, div_le_one (by positivity)]
      nlinarith [sq_nonneg (t ^ 2)]
    exact ⟨h2, by rw [mid]; nlinarith [lev_nonneg t]⟩

variable {E : Type*}

/-- The curve over the function `a`. -/
@[expose] noncomputable def curve (a : ℝ → E) (t : ℝ) : E × ℝ × ℝ := (a t, lev t, mid t)

theorem curve_inj {a : ℝ → E} {s t : ℝ} (hs : 0 < s) (h : curve a s = curve a t) : s = t := by
  have h1 : lev s = lev t := congrArg (fun z ↦ z.2.1) h
  have h2 : mid s = mid t := congrArg (fun z ↦ z.2.2) h
  have h3 := lev_pos hs
  rw [mid, mid, ← h1] at h2
  exact mul_right_cancel₀ h3.ne' h2

/-- The curve is injective where `a` is injective at the parameters which are not positive. -/
theorem injOn_curve {a : ℝ → E} {S : Set ℝ} (h : InjOn a (S ∩ Iic 0)) : InjOn (curve a) S := by
  intro s hs t ht he
  rcases lt_or_ge 0 s with h0 | h0
  · exact curve_inj h0 he
  rcases lt_or_ge 0 t with h1 | h1
  · exact (curve_inj h1 he.symm).symm
  · exact h ⟨hs, h0⟩ ⟨ht, h1⟩ (congrArg Prod.fst he)

section Topology

variable [PseudoMetricSpace E] {a : ℝ → E}

theorem continuous_curve (ha : Continuous a) : Continuous (curve a) := by
  unfold curve
  fun_prop

/-- If the values of `a` form a compact set and are all taken at parameters which are not positive,
then the curve is compact. -/
theorem isCompact_range_curve [T2Space E] (ha : Continuous a) (hc : IsCompact (range a))
    (hr : ∀ t, ∃ s ≤ 0, a s = a t) : IsCompact (range (curve a)) := by
  have hK : IsCompact (range a ×ˢ (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1)) :=
    hc.prod (isCompact_Icc.prod isCompact_Icc)
  refine hK.of_isClosed_subset ?_ ?_
  · refine isClosed_of_closure_subset fun z hz ↦ ?_
    obtain ⟨v, hv, hvz⟩ := mem_closure_iff_seq_limit.mp hz
    choose t ht using hv
    have hza : z.1 ∈ range a := by
      refine hc.isClosed.mem_of_tendsto ((continuous_fst.tendsto z).comp hvz)
        (Eventually.of_forall fun n ↦ ⟨t n, ?_⟩)
      rw [Function.comp_apply, ← ht]
      rfl
    by_cases hb : ∃ N : ℝ, ∃ᶠ n in atTop, t n ∈ Icc (-N) N
    · obtain ⟨N, hN⟩ := hb
      obtain ⟨r, -, k, hk, hkr⟩ := isCompact_Icc.tendsto_subseq' hN
      refine ⟨r, tendsto_nhds_unique (((continuous_curve ha).tendsto r).comp hkr) ?_⟩
      have := hvz.comp hk.tendsto_atTop
      exact this.congr fun n ↦ (ht (k n)).symm
    · push Not at hb
      have hsmall (ε : ℝ) (hε : 0 < ε) : ∀ᶠ n in atTop, lev (t n) ≤ ε ∧ mid (t n) ≤ ε := by
        filter_upwards [hb (max 1 ε⁻¹)] with n hn
        rcases le_or_gt (t n) 0 with h | h
        · rw [lev_of_nonpos h, mid_of_nonpos h]
          exact ⟨hε.le, hε.le⟩
        have h1 : max 1 ε⁻¹ ≤ t n := by
          by_contra hlt
          push Not at hlt
          exact hn ⟨by have := le_max_left 1 ε⁻¹; linarith, hlt.le⟩
        have h2 := lev_le_inv ((le_max_left _ _).trans h1)
        have h3 : (t n)⁻¹ ≤ ε := inv_le_of_inv_le₀ hε ((le_max_right _ _).trans h1)
        exact ⟨h2.1.trans h3, h2.2.trans h3⟩
      have hz1 : z.2.1 ≤ 0 := le_of_forall_pos_le_add fun ε hε ↦ by
        rw [zero_add]
        refine le_of_tendsto ((continuous_snd.fst.tendsto z).comp hvz) ?_
        filter_upwards [hsmall ε hε] with n hn
        rw [Function.comp_apply, ← ht]
        exact hn.1
      have hz2 : z.2.2 ≤ 0 := le_of_forall_pos_le_add fun ε hε ↦ by
        rw [zero_add]
        refine le_of_tendsto ((continuous_snd.snd.tendsto z).comp hvz) ?_
        filter_upwards [hsmall ε hε] with n hn
        rw [Function.comp_apply, ← ht]
        exact hn.2
      have hz3 : 0 ≤ z.2.1 := ge_of_tendsto' ((continuous_snd.fst.tendsto z).comp hvz) fun n ↦ by
        rw [Function.comp_apply, ← ht]
        exact lev_nonneg _
      have hz4 : 0 ≤ z.2.2 := ge_of_tendsto' ((continuous_snd.snd.tendsto z).comp hvz) fun n ↦ by
        rw [Function.comp_apply, ← ht]
        exact mid_nonneg _
      obtain ⟨t₀, ht₀⟩ := hza
      obtain ⟨s, hs, hst⟩ := hr t₀
      refine ⟨s, Prod.ext (hst.trans ht₀) (Prod.ext ?_ ?_)⟩
      · exact (lev_of_nonpos hs).trans (le_antisymm hz3 hz1)
      · exact (mid_of_nonpos hs).trans (le_antisymm hz4 hz2)
  · rintro _ ⟨t, rfl⟩
    exact ⟨mem_range_self t, ⟨lev_nonneg t, (lev_le_one t).1⟩, mid_nonneg t, (lev_le_one t).2⟩

/-- A connected part of the curve which contains the point with parameter `s` and a point outside
the ray starting at `S < s` contains one of the two parts of this ray. -/
theorem ray_subset {K : Set (E × ℝ × ℝ)} (hK : IsPreconnected K) (hKc : K ⊆ range (curve a))
    {S s : ℝ} (hS : 0 ≤ S) (hs : curve a s ∈ K) {w : E × ℝ × ℝ} (hw : w ∈ K)
    (hwn : ∀ t, S < t → w ≠ curve a t) :
    (∀ t, S < t → t ≤ s → curve a t ∈ K) ∨ ∀ t, s ≤ t → curve a t ∈ K := by
  by_contra! hno
  obtain ⟨⟨s₁, h1, h1s, hs₁⟩, s₂, h2s, hs₂⟩ := hno
  have h1s : s₁ < s := lt_of_le_of_ne h1s fun h ↦ hs₁ (h ▸ hs)
  have h2s : s < s₂ := lt_of_le_of_ne h2s fun h ↦ hs₂ (h ▸ hs)
  have h10 : 0 < s₁ := hS.trans_lt h1
  obtain ⟨r, hr, hrm⟩ := isCompact_Icc.exists_isMinOn (nonempty_Icc.mpr (h1s.trans h2s).le)
    continuous_lev.continuousOn
  have hc : 0 < lev r := lev_pos (h10.trans_le hr.1)
  let V : Set (E × ℝ × ℝ) := {z | s₁ * z.2.1 < z.2.2 ∧ z.2.2 < s₂ * z.2.1}
  let V' : Set (E × ℝ × ℝ) := {z | z.2.2 < s₁ * z.2.1 ∨ s₂ * z.2.1 < z.2.2 ∨ z.2.1 < lev r}
  have hm1 (c : ℝ) : Continuous fun z : E × ℝ × ℝ ↦ c * z.2.1 := by fun_prop
  have hm2 : Continuous fun z : E × ℝ × ℝ ↦ z.2.2 := by fun_prop
  have hm3 : Continuous fun z : E × ℝ × ℝ ↦ z.2.1 := by fun_prop
  have hV : IsOpen V := (isOpen_lt (hm1 s₁) hm2).inter (isOpen_lt hm2 (hm1 s₂))
  have hV' : IsOpen V' := (isOpen_lt hm2 (hm1 s₁)).union
    ((isOpen_lt (hm1 s₂) hm2).union (isOpen_lt hm3 continuous_const))
  have key (t : ℝ) (h : curve a t ∈ V) : s₁ < t ∧ t < s₂ := by
    obtain ⟨h3, h4⟩ := h
    change s₁ * lev t < t * lev t at h3
    change t * lev t < s₂ * lev t at h4
    have h5 : 0 < lev t := by
      refine lt_of_le_of_ne (lev_nonneg t) fun h ↦ ?_
      rw [← h] at h3
      simp at h3
    exact ⟨lt_of_mul_lt_mul_right h3 h5.le, lt_of_mul_lt_mul_right h4 h5.le⟩
  have hcov : K ⊆ V ∪ V' := fun z hz ↦ by
    obtain ⟨t, rfl⟩ := hKc hz
    rcases le_or_gt t 0 with h0 | h0
    · exact .inr (.inr (.inr (by change lev t < _; rwa [lev_of_nonpos h0])))
    have h5 := lev_pos h0
    rcases lt_trichotomy t s₁ with h | h | h
    · exact .inr (.inl (mul_lt_mul_of_pos_right h h5))
    · exact (hs₁ (h ▸ hz)).elim
    rcases lt_trichotomy t s₂ with h' | h' | h'
    · exact .inl ⟨mul_lt_mul_of_pos_right h h5, mul_lt_mul_of_pos_right h' h5⟩
    · exact (hs₂ (h' ▸ hz)).elim
    · exact .inr (.inr (.inl (mul_lt_mul_of_pos_right h' h5)))
  have hdis : ∀ z ∈ K, z ∈ V → z ∉ V' := fun z hz hzV hzV' ↦ by
    obtain ⟨t, rfl⟩ := hKc hz
    obtain ⟨h3, h4⟩ := key t hzV
    rcases hzV' with h | h | h
    · exact h.not_gt hzV.1
    · exact h.not_gt hzV.2
    · exact h.not_ge (hrm ⟨h3.le, h4.le⟩)
  have hsV : curve a s ∈ V := by
    have h5 := lev_pos (h10.trans h1s)
    exact ⟨mul_lt_mul_of_pos_right h1s h5, mul_lt_mul_of_pos_right h2s h5⟩
  have hwV : w ∈ V' := (hcov hw).resolve_left fun h ↦ by
    obtain ⟨t, rfl⟩ := hKc hw
    exact hwn t (h1.trans (key t h).1) rfl
  obtain ⟨z, hz, h3, h4⟩ := hK V V' hV hV' hcov ⟨_, hs, hsV⟩ ⟨_, hw, hwV⟩
  exact hdis z hz h3 h4

/-- The function `a` oscillates at infinity. -/
@[expose] def Oscillates (a : ℝ → E) : Prop :=
  ∃ c > 0, ∀ U : ℝ, ∃ t ≥ U, ∃ t' ≥ U, c ≤ dist (a t) (a t')

/-- A path on a compact interval does not run through points of an oscillating curve with
arbitrarily large parameters. -/
theorem exists_bound (hosc : Oscillates a) {φ : ℝ → E × ℝ × ℝ} (hφ : Continuous φ)
    (hr : ∀ t, φ t ∈ range (curve a)) (N : ℝ) :
    ∃ U, ∀ u ≥ U, ∀ t ∈ Icc (-N) N, φ t ≠ curve a u := by
  by_contra! hno
  obtain ⟨c, hc, hosc⟩ := hosc
  choose u hu t ht he using fun n : ℕ ↦ hno (n + 1)
  obtain ⟨r, -, k, hk, hkr⟩ := isCompact_Icc.tendsto_subseq ht
  have hlim := (hφ.tendsto r).comp hkr
  have hu' : Tendsto (fun n ↦ u (k n)) atTop atTop :=
    tendsto_atTop_mono (fun n ↦ (by linarith [hu (k n)] : ((k n : ℕ) : ℝ) ≤ u (k n)))
      (tendsto_natCast_atTop_atTop.comp hk.tendsto_atTop)
  have hz : (φ r).2.1 = 0 := by
    refine tendsto_nhds_unique ((continuous_snd.fst.tendsto _).comp hlim) ?_
    refine squeeze_zero (g := fun n ↦ (u (k n))⁻¹) (fun n ↦ ?_) (fun n ↦ ?_)
      (tendsto_inv_atTop_zero.comp hu')
    · rw [Function.comp_apply, Function.comp_apply, Function.comp_apply, he]
      exact lev_nonneg _
    · rw [Function.comp_apply, Function.comp_apply, Function.comp_apply, he]
      have h0 : (0 : ℝ) ≤ k n := Nat.cast_nonneg _
      exact (lev_le_inv (by linarith [hu (k n)])).1
  obtain ⟨δ, hδ, hball⟩ := Metric.continuousAt_iff.mp (hφ.continuousAt (x := r))
    (min (c / 2) (1 / 2)) (by positivity)
  obtain ⟨n, hn⟩ := ((Metric.tendsto_nhds.mp hkr δ hδ)).exists
  have hn : t (k n) ∈ ball r δ := hn
  have hun : (1 : ℝ) ≤ u (k n) := by
    have := hu (k n)
    have : (0 : ℝ) ≤ k n := Nat.cast_nonneg _
    linarith
  have hK : IsPreconnected (φ '' ball r δ) :=
    (Real.ball_eq_Ioo r δ ▸ isPreconnected_Ioo).image _ hφ.continuousOn
  have hKd {z : E × ℝ × ℝ} (h : z ∈ φ '' ball r δ) : dist z (φ r) < min (c / 2) (1 / 2) := by
    obtain ⟨t, ht, rfl⟩ := h
    exact hball ht
  rcases ray_subset hK (by rintro _ ⟨t, -, rfl⟩; exact hr t) le_rfl
    (s := u (k n)) ⟨_, hn, he _⟩ ⟨r, mem_ball_self hδ, rfl⟩ (fun t ht h ↦ by
      have h1 := lev_pos ht
      rw [h] at hz
      exact h1.ne' hz) with h | h
  · have h1 := (hKd (h 1 one_pos hun)).trans_le (min_le_right _ _)
    have h2 : dist (lev 1) (φ r).2.1 ≤ dist (curve a 1) (φ r) :=
      (le_max_left _ _).trans (le_max_right _ _)
    rw [hz, lev_one, Real.dist_eq, sub_zero, abs_of_pos (by norm_num)] at h2
    linarith
  · obtain ⟨s, hs, s', hs', hd⟩ := hosc (u (k n))
    have h1 := (hKd (h s hs)).trans_le (min_le_left _ _)
    have h2 := (hKd (h s' hs')).trans_le (min_le_left _ _)
    have h3 : dist (a s) (φ r).1 ≤ dist (curve a s) (φ r) := le_max_left _ _
    have h4 : dist (a s') (φ r).1 ≤ dist (curve a s') (φ r) := le_max_left _ _
    have h5 := dist_triangle_right (a s) (a s') (φ r).1
    linarith

end Topology

end TopologyByExample.LineCurve
