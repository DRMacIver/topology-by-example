/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.OpenProblems.Resolved.WindingNumbers
import Mathlib.Tactic
import Mathlib.Analysis.Complex.Circle

/-!
# Continuous injections of the exterior of a disc

Lelek asked (Houston Problem Book, Problem 40) for a locally compact nonseparating subset `X` of
the plane, neither compact nor open, such that all continuous bijections of `X` onto subsets of the
plane are homeomorphisms. We show that `X = {z | 1 ≤ |z|}` has this property.

Let `f` be a continuous injection of `X` into the plane, and suppose that there are points `x` with
arbitrarily large `|x|` such that `f x` is near `f p`. Let `S` be the unit circle and `T` a circle
of radius `R > |p|`. The winding number of `f | T` around `f y` is a constant `a` for all points
`y` inside `T`, and a constant `b` for all points `y` outside. By the assumption `a = b`. The
winding number of `f | S` around `f y` is constant for all points `y` of `X` which are not in `S`,
and for points `y` outside `T` it is `b` by a homotopy. So `f | S` and `f | T` have the same winding
number around `f y` if `y` is between the circles. But the difference is the winding number of `f`
along a small loop around `y`, and by Borsuk's argument this is odd.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology Complex

namespace TopologyByExample.OpenProblems.Resolved.PlaneExterior

/-! ### Polar coordinates -/

/-- The point with angle `2 π x` and modulus `max 1 y`. -/
private noncomputable def polar (p : ℝ × ℝ) : ℂ := (max 1 p.2 : ℝ) * exp (2 * Real.pi * p.1 * I)

private theorem continuous_polar : Continuous polar := by unfold polar; fun_prop

private theorem norm_polar (p : ℝ × ℝ) : ‖polar p‖ = max 1 p.2 := by
  unfold polar
  rw [norm_mul, norm_real, Real.norm_of_nonneg (zero_le_one.trans (le_max_left _ _))]
  have := norm_exp_ofReal_mul_I (2 * Real.pi * p.1)
  push_cast at this
  rw [this, mul_one]

private theorem polar_add_one (x y : ℝ) : polar (x + 1, y) = polar (x, y) := by
  unfold polar
  push_cast
  rw [show (2 * Real.pi * (x + 1) * I : ℂ) = 2 * Real.pi * x * I + 2 * Real.pi * I by ring,
    exp_add, exp_two_pi_mul_I, mul_one]

private theorem polar_inj {x x' y y' : ℝ} (hy : 1 ≤ y) (hy' : 1 ≤ y')
    (h : polar (x, y) = polar (x', y')) : y = y' ∧ ∃ n : ℤ, x = x' + n := by
  have h1 := congrArg norm h
  rw [norm_polar, norm_polar, max_eq_right hy, max_eq_right hy'] at h1
  subst h1
  unfold polar at h
  have h2 : ((max 1 y : ℝ) : ℂ) ≠ 0 := ofReal_ne_zero.2 (by positivity)
  obtain ⟨n, hn⟩ := exp_eq_exp_iff_exists_int.1 (mul_left_cancel₀ h2 h)
  refine ⟨rfl, n, ?_⟩
  have h3 : (x : ℂ) * (2 * Real.pi * I) = (x' + n : ℝ) * (2 * Real.pi * I) := by
    push_cast
    dsimp only at hn
    linear_combination hn
  exact_mod_cast mul_right_cancel₀ two_pi_I_ne_zero h3

private theorem exists_polar {z : ℂ} (hz : 1 ≤ ‖z‖) : ∃ x : ℝ, polar (x, ‖z‖) = z := by
  refine ⟨z.arg / (2 * Real.pi), ?_⟩
  unfold polar
  dsimp only
  rw [max_eq_right hz]
  push_cast
  rw [show (2 * Real.pi * (z.arg / (2 * Real.pi)) * I : ℂ) = z.arg * I by
    have : (Real.pi : ℂ) ≠ 0 := ofReal_ne_zero.2 Real.pi_ne_zero
    field_simp]
  exact norm_mul_exp_arg_mul_I z

/-! ### Winding numbers of circles -/

section Injection

variable {f : ℂ → ℂ} (hf : ContinuousOn f {z | 1 ≤ ‖z‖}) (hinj : InjOn f {z | 1 ≤ ‖z‖})

/-- The map `f` in polar coordinates. -/
private noncomputable def G (f : ℂ → ℂ) (p : ℝ × ℝ) : ℂ := f (polar p)

include hf in
private theorem continuous_G : Continuous (G f) :=
  hf.comp_continuous continuous_polar fun p ↦ by
    change 1 ≤ ‖polar p‖
    rw [norm_polar]
    exact le_max_left _ _

private theorem G_add_one (x y : ℝ) : G f (x + 1, y) = G f (x, y) := by
  unfold G; rw [polar_add_one]

include hinj in
private theorem G_inj {x x' y y' : ℝ} (hy : 1 ≤ y) (hy' : 1 ≤ y')
    (h : G f (x, y) = G f (x', y')) : y = y' ∧ ∃ n : ℤ, x = x' + n := by
  refine polar_inj hy hy' (hinj ?_ ?_ h)
  all_goals
    change 1 ≤ ‖polar _‖
    rw [norm_polar]
    exact le_max_left _ _

/-- The winding number of the circle of radius `r` around the image of the point `(x, y)`. -/
private def Turns (f : ℂ → ℂ) (r x y : ℝ) (n : ℤ) : Prop :=
  Winds (fun t ↦ G f (t, r) - G f (x, y)) n

/-- The convex combination of two numbers with a coefficient which is forced into the unit
interval. -/
private noncomputable def mix (a b t : ℝ) : ℝ := a + max 0 (min 1 t) * (b - a)

private theorem continuous_mix (a b : ℝ) : Continuous (mix a b) := by unfold mix; fun_prop

private theorem mix_zero (a b : ℝ) : mix a b 0 = a := by unfold mix; simp

private theorem mix_one (a b : ℝ) : mix a b 1 = b := by unfold mix; simp

private theorem mix_mem {s : Set ℝ} (hs : Convex ℝ s) {a b : ℝ} (ha : a ∈ s) (hb : b ∈ s)
    (t : ℝ) : mix a b t ∈ s := by
  have h0 : 0 ≤ max 0 (min 1 t) := le_max_left _ _
  have h1 : max 0 (min 1 t) ≤ 1 := max_le zero_le_one (min_le_left _ _)
  have := hs ha hb (sub_nonneg.2 h1) h0 (sub_add_cancel _ _)
  simp only [smul_eq_mul] at this
  unfold mix
  convert! this using 1
  ring

include hf hinj in
/-- The winding number does not change if the circle and the point move without meeting. -/
private theorem exists_turns {r r' x x' y y' : ℝ} (hr : 1 ≤ r) (hr' : 1 ≤ r') (hy : 1 ≤ y)
    (hy' : 1 ≤ y') (h : (r < y ∧ r' < y') ∨ (y < r ∧ y' < r')) :
    ∃ n, Turns f r x y n ∧ Turns f r' x' y' n := by
  have hG := continuous_G hf
  have m1 := continuous_mix r r'
  have m2 := continuous_mix x x'
  have m3 := continuous_mix y y'
  have h0 (q : ℝ × ℝ) : G f (q.1, mix r r' q.2) - G f (mix x x' q.2, mix y y' q.2) ≠ 0 := by
    obtain ⟨s, t⟩ := q
    intro h0
    have h1 := (G_inj hinj (mix_mem (convex_Ici 1) hr hr' t) (mix_mem (convex_Ici 1) hy hy' t)
      (sub_eq_zero.1 h0)).1
    have h2 : mix r r' t - mix y y' t = mix (r - y) (r' - y') t := by unfold mix; ring
    rcases h with ⟨h, h'⟩ | ⟨h, h'⟩
    · have h3 := mix_mem (convex_Iio (0 : ℝ)) (a := r - y) (b := r' - y') (sub_neg.2 h)
        (sub_neg.2 h') t
      rw [← h2, h1, sub_self] at h3
      exact lt_irrefl _ h3
    · have h3 := mix_mem (convex_Ioi (0 : ℝ)) (a := r - y) (b := r' - y') (sub_pos.2 h)
        (sub_pos.2 h') t
      rw [← h2, h1, sub_self] at h3
      exact lt_irrefl _ h3
  obtain ⟨n, hn⟩ := exists_winds
    (H := fun p ↦ G f (p.1, mix r r' p.2) - G f (mix x x' p.2, mix y y' p.2)) (by fun_prop) h0
    (fun s t ↦ by dsimp only; rw [G_add_one])
  refine ⟨n, ?_, ?_⟩
  · have := hn 0
    simp only [mix_zero] at this
    exact this
  · have := hn 1
    simp only [mix_one] at this
    exact this

include hf hinj in
/-- The winding numbers of an inner and an outer circle around a point in between are different. -/
private theorem turns_ne {R : ℝ} (hR : 1 < R) {a m : ℤ}
    (ha : Turns f R (1 / 2) ((1 + R) / 2) a) (hm : Turns f 1 (1 / 2) ((1 + R) / 2) m) :
    a ≠ m := by
  have hG := continuous_G hf
  have hs := continuous_side
  have hμ := continuous_mix (1 / 2) 1
  have hν := continuous_mix 0 1
  let c : ℝ × ℝ := (1 / 2, (1 + R) / 2)
  -- the loop of the relative size `t`
  let B (t x : ℝ) : ℝ × ℝ :=
    (1 / 2 + t * (1 / 2 * side x), (1 + R) / 2 + t * ((R - 1) / 2 * side (x - 1 / 4)))
  have hB (x) {t : ℝ} (ht : |t| ≤ 1) : (B t x).1 ∈ Icc (1 / 2 - |t| / 2) (1 / 2 + |t| / 2) ∧
      1 ≤ (B t x).2 := by
    have h1 : |t * side x| ≤ |t| := by
      rw [abs_mul]; exact mul_le_of_le_one_right (abs_nonneg _) (abs_side_le _)
    have h2 : |t * side (x - 1 / 4)| ≤ 1 := by
      rw [abs_mul]; exact (mul_le_of_le_one_right (abs_nonneg _) (abs_side_le _)).trans ht
    rw [abs_le] at h1 h2
    simp only [B]
    refine ⟨⟨by linarith, by linarith⟩, ?_⟩
    nlinarith
  -- points of the loops with the same image are equal
  have hBinj {x x' s t : ℝ} (hs1 : |s| ≤ 1) (ht1 : |t| ≤ 1) (hst : |s| + |t| < 2)
      (h : G f (B s x) = G f (B t x')) : s * side x = t * side x' ∧
        s * side (x - 1 / 4) = t * side (x' - 1 / 4) := by
    obtain ⟨h1, h2⟩ := hB x hs1
    obtain ⟨h3, h4⟩ := hB x' ht1
    obtain ⟨h5, n, hn⟩ := G_inj hinj h2 h4 h
    have hn' : (B s x).1 = (B t x').1 + n := hn
    have h6 : (n : ℝ) < 1 := by linarith [h1.2, h3.1]
    have h7 : (-1 : ℝ) < n := by linarith [h1.1, h3.2]
    have h8 : n = 0 := by
      have h6' : n < 1 := by exact_mod_cast h6
      have h7' : -1 < n := by exact_mod_cast h7
      omega
    rw [h8] at hn
    simp only [B] at hn h5
    refine ⟨by push_cast at hn; linarith, ?_⟩
    have h9 : (R - 1) / 2 ≠ 0 := by linarith
    refine mul_left_cancel₀ h9 ?_
    linarith
  have hzero {x s : ℝ} (hs0 : s * side x = 0 ∧ s * side (x - 1 / 4) = 0) : s = 0 := by
    by_contra h
    exact side_ne_zero x ⟨(mul_eq_zero.1 hs0.1).resolve_left h,
      (mul_eq_zero.1 hs0.2).resolve_left h⟩
  -- the loop shrinks to half its size
  obtain ⟨n, hn⟩ := exists_winds (H := fun p ↦ G f (B (mix (1 / 2) 1 p.2) p.1) - G f c)
    (by simp only [B]; fun_prop) (by
      rintro ⟨x, t⟩ h0
      have ht := mix_mem (convex_Icc (1 / 2 : ℝ) 1) (a := 1 / 2) (b := 1) (by norm_num)
        (by norm_num) t
      have ht' : |mix (1 / 2) 1 t| ≤ 1 := by rw [abs_of_nonneg (by linarith [ht.1])]; exact ht.2
      have h1 := hBinj (x' := 0) (t := 0) ht' (by simp) (by rw [abs_zero]; linarith) (by
        have hc : B 0 0 = c := by simp [B, c]
        rw [hc]
        exact sub_eq_zero.1 h0)
      rw [zero_mul, zero_mul] at h1
      linarith [hzero h1, ht.1]) (by
      intro x t
      simp only [B]
      rw [side_add_one, show x + 1 - 1 / 4 = x - 1 / 4 + 1 by ring, side_add_one])
  -- Borsuk's homotopy to an odd function
  obtain ⟨k, hk⟩ := exists_winds (H := fun p ↦ G f (B (1 / 2) p.1) - G f (B (-(1 / 2 * mix 0 1 p.2))
    p.1)) (by simp only [B]; fun_prop) (by
      rintro ⟨x, t⟩ h0
      have ht := mix_mem (convex_Icc (0 : ℝ) 1) (a := 0) (b := 1) (by norm_num) (by norm_num) t
      have ht' : |-(1 / 2 * mix 0 1 t)| = 1 / 2 * mix 0 1 t := by
        rw [abs_neg, abs_of_nonneg (by linarith [ht.1])]
      have h2 : |(1 / 2 : ℝ)| = 1 / 2 := abs_of_pos (by norm_num)
      have h1 := hBinj (by rw [h2]; norm_num) (by rw [ht']; linarith [ht.2])
        (by rw [ht', h2]; linarith [ht.2]) (sub_eq_zero.1 h0)
      have h3 := hzero (x := x) (s := 1 / 2 + 1 / 2 * mix 0 1 t) ⟨by linarith [h1.1],
        by linarith [h1.2]⟩
      linarith [ht.1]) (by
      intro x t
      simp only [B]
      rw [side_add_one, show x + 1 - 1 / 4 = x - 1 / 4 + 1 by ring, side_add_one])
  have hnk : n = k := by
    refine (hn 0).unique ?_
    have h1 := hk 0
    simp only [mix_zero] at h1 ⊢
    convert! h1 using 4
    simp [B, c]
  have hk0 : k ≠ 0 := (hk 1).odd fun x ↦ by
    simp only [mix_one, B]
    rw [side_add_half, show x + 1 / 2 - 1 / 4 = x - 1 / 4 + 1 / 2 by ring, side_add_half]
    ring_nf
  have hrect : n = m - a := by
    refine Winds.rectangle (F := fun p ↦ G f p - G f c) (r := 1) (R := R) (by fun_prop)
      (fun y ↦ ?_) (fun y h0 ↦ ?_) ha hm ?_
    · have := G_add_one (f := f) 0 y
      rw [zero_add] at this
      rw [this]
    · have h1 : G f (1, max 1 y) = G f (1 / 2, (1 + R) / 2) := by
        have : G f (1, max 1 y) = G f (1, y) := by unfold G polar; simp
        rw [this]
        exact sub_eq_zero.1 h0
      obtain ⟨-, j, hj⟩ := G_inj hinj (le_max_left _ _) (by linarith) h1
      have h2 : (2 : ℝ) * j = 1 := by linarith
      have h3 : 2 * j = 1 := by exact_mod_cast h2
      omega
    · have h1 := hn 1
      simp only [mix_one, one_mul, B] at h1
      exact h1
  rintro rfl
  rw [hrect, sub_self] at hnk
  exact hk0 hnk.symm

include hf hinj in
/-- The values of `f` at points far away from the origin are not near a given value. -/
private theorem exists_far {p : ℂ} (hp : 1 ≤ ‖p‖) :
    ∃ ε > 0, ∀ x : ℂ, ‖p‖ + 1 < ‖x‖ → ε ≤ dist (f x) (f p) := by
  have hG := continuous_G hf
  set R := ‖p‖ + 1 with hRdef
  have hR : 1 < R := by linarith
  obtain ⟨xp, hxp⟩ := exists_polar hp
  have hGp : G f (xp, ‖p‖) = f p := by unfold G; rw [hxp]
  -- the distance of the image of the outer circle from `f p`
  obtain ⟨t₀, -, ht₀⟩ := isCompact_Icc.exists_isMinOn (s := Icc (0 : ℝ) 1) ⟨0, by simp⟩
    (f := fun t ↦ ‖G f (t, R) - f p‖) (by fun_prop)
  have hpos : 0 < ‖G f (t₀, R) - f p‖ := by
    refine norm_pos_iff.2 fun h ↦ ?_
    rw [← hGp] at h
    have := (G_inj hinj hR.le hp (sub_eq_zero.1 h)).1
    linarith
  have hmin (t : ℝ) : ‖G f (t₀, R) - f p‖ ≤ ‖G f (t, R) - f p‖ := by
    have h1 : G f (t, R) = G f (Int.fract t, R) := by
      have h2 (n : ℤ) (x : ℝ) : G f (x + n, R) = G f (x, R) := by
        have := (show Function.Periodic (fun x ↦ G f (x, R)) 1 from
          fun x ↦ G_add_one x R).int_mul n x
        simpa using this
      rw [← h2 ⌊t⌋ (Int.fract t), Int.fract_add_floor]
    rw [h1]
    exact ht₀ ⟨Int.fract_nonneg t, (Int.fract_lt_one t).le⟩
  refine ⟨_, hpos, fun x hx ↦ ?_⟩
  by_contra! hlt
  have hx1 : 1 ≤ ‖x‖ := by linarith
  obtain ⟨xx, hxx⟩ := exists_polar hx1
  have hGx : G f (xx, ‖x‖) = f x := by unfold G; rw [hxx]
  -- the winding numbers of the outer circle around `f x` and `f p` are equal
  obtain ⟨n, hn⟩ := exists_winds
    (H := fun q ↦ G f (q.1, R) - (f p + (max 0 (min 1 q.2) : ℝ) * (f x - f p))) (by fun_prop) (by
      rintro ⟨s, t⟩ h0
      have h1 : G f (s, R) - f p = (max 0 (min 1 t) : ℝ) * (f x - f p) := by
        linear_combination h0
      have h2 := hmin s
      rw [h1, norm_mul, norm_real, Real.norm_of_nonneg (le_max_left _ _)] at h2
      have h3 : max 0 (min 1 t) ≤ 1 := max_le zero_le_one (min_le_left _ _)
      rw [dist_eq_norm] at hlt
      have := mul_le_of_le_one_left (norm_nonneg (f x - f p)) h3
      linarith) (by
      intro s t
      dsimp only
      rw [G_add_one])
  have hnp : Turns f R xp ‖p‖ n := by
    have := hn 0
    unfold Turns
    simpa [hGp] using this
  have hnx : Turns f R xx ‖x‖ n := by
    have := hn 1
    unfold Turns
    simpa [hGx] using this
  -- the winding numbers around a point between the circles
  obtain ⟨a, ha, ha'⟩ := exists_turns hf hinj (x := xp) (x' := 1 / 2) hR.le hR.le hp
    (show 1 ≤ (1 + R) / 2 by linarith) (Or.inr ⟨by linarith, by linarith⟩)
  obtain ⟨b, hb, hb'⟩ := exists_turns hf hinj (x := xx) (x' := xx) hR.le le_rfl hx1 hx1
    (Or.inl ⟨hx, by linarith⟩)
  obtain ⟨m, hm, hm'⟩ := exists_turns hf hinj (x := xx) (x' := 1 / 2) le_rfl le_rfl hx1
    (show 1 ≤ (1 + R) / 2 by linarith) (Or.inl ⟨by linarith, by linarith⟩)
  refine turns_ne hf hinj hR ha' hm' ?_
  rw [ha.unique hnp, hm.unique hb', hb.unique hnx]

include hf hinj in
/-- A continuous injection of the exterior of a disc into the plane has a continuous inverse. -/
private theorem tendsto_of_tendsto {x : ℕ → ℂ} (hx : ∀ n, 1 ≤ ‖x n‖) {p : ℂ} (hp : 1 ≤ ‖p‖)
    (h : Filter.Tendsto (fun n ↦ f (x n)) Filter.atTop (𝓝 (f p))) :
    Filter.Tendsto x Filter.atTop (𝓝 p) := by
  obtain ⟨ε, hε, H⟩ := exists_far hf hinj hp
  have hK : IsCompact {z : ℂ | 1 ≤ ‖z‖ ∧ ‖z‖ ≤ ‖p‖ + 1} := by
    refine (isCompact_closedBall (0 : ℂ) (‖p‖ + 1)).of_isClosed_subset
      ((isClosed_le continuous_const continuous_norm).inter
        (isClosed_le continuous_norm continuous_const)) fun z hz ↦ ?_
    rw [mem_closedBall_zero_iff]
    exact hz.2
  refine hK.tendsto_nhds_of_unique_mapClusterPt ?_ fun q hq hqx ↦ ?_
  · filter_upwards [Metric.tendsto_nhds.1 h ε hε] with n hn
    exact ⟨hx n, not_lt.1 fun h' ↦ (H _ h').not_gt hn⟩
  · obtain ⟨φ, hφ, hφq⟩ := hqx.tendsto_subseq
    have h1 : Filter.Tendsto (fun n ↦ f (x (φ n))) Filter.atTop (𝓝 (f q)) := by
      refine (hf q hq.1).tendsto.comp ?_
      exact tendsto_nhdsWithin_iff.2 ⟨hφq, Filter.Eventually.of_forall fun n ↦ hx _⟩
    exact hinj hq.1 hp (tendsto_nhds_unique h1 (h.comp hφ.tendsto_atTop))

end Injection

/-! ### The theorem -/

/-- The exterior of the open unit disc is a locally compact, non-compact and non-open subset of the
plane with connected complement, and every continuous bijection from it onto a subset of the plane
is a homeomorphism. -/
public theorem op3998 :
    HoustonAndNadlerContinua.LelekLocallyCompactNonseparatingPlanarContinuousBijectionHomeo := by
  let e : (ℝ × ℝ) ≃ₜ ℂ := equivRealProdCLM.symm.toHomeomorph
  let X : Set (ℝ × ℝ) := {p | 1 ≤ ‖e p‖}
  have hX : IsClosed X := isClosed_le continuous_const (continuous_norm.comp e.continuous)
  have hXc : Xᶜ = e.symm '' Metric.ball 0 1 := by
    rw [e.symm.image_eq_preimage_symm]
    ext p
    simp [X]
  refine ⟨X, hX.isClosedEmbedding_subtypeVal.locallyCompactSpace, ?_, fun h ↦ ?_, fun h ↦ ?_, ?_⟩
  · rw [hXc]
    exact ((convex_ball (0 : ℂ) 1).isConnected ⟨0, by simp⟩).image _
      e.symm.continuous.continuousOn
  · obtain ⟨C, hC⟩ := (h.image (continuous_norm.comp e.continuous)).bddAbove
    have h1 : (max 1 (C + 1) : ℝ) ∈ (norm ∘ e) '' X := by
      have h2 : ‖((max 1 (C + 1) : ℝ) : ℂ)‖ = max 1 (C + 1) := by
        rw [norm_real, Real.norm_of_nonneg (zero_le_one.trans (le_max_left _ _))]
      refine ⟨e.symm (max 1 (C + 1) : ℝ), ?_, ?_⟩
      · change 1 ≤ ‖e (e.symm _)‖
        rw [e.apply_symm_apply, h2]
        exact le_max_left _ _
      · rw [comp_apply, e.apply_symm_apply, h2]
    linarith [hC h1, le_max_right 1 (C + 1)]
  · have h1 : IsOpen (Xᶜ) := hX.isOpen_compl
    have h2 : X = univ := (isClopen_iff.1 ⟨hX, h⟩).resolve_left fun h' ↦ by
      have : e.symm 1 ∈ X := by change 1 ≤ ‖e (e.symm 1)‖; simp
      rw [h'] at this
      exact this
    have h3 : e.symm 0 ∈ X := h2 ▸ mem_univ _
    have h4 : 1 ≤ ‖e (e.symm 0)‖ := h3
    rw [e.apply_symm_apply, norm_zero] at h4
    linarith
  · intro Y f hf hbij
    -- the map in complex coordinates
    classical
    let g (z : ℂ) : ℂ := if hz : 1 ≤ ‖z‖ then
      (e (f ⟨e.symm z, (by rwa [e.apply_symm_apply] : 1 ≤ ‖e (e.symm z)‖)⟩).val) else 0
    have hg (x : X) : g (e x) = e (f x).val := by
      have h1 : 1 ≤ ‖e x‖ := x.property
      simp only [g, dite_eq_left h1, e.symm_apply_apply]
    have hgc : ContinuousOn g {z | 1 ≤ ‖z‖} := by
      rw [continuousOn_iff_continuous_domRestrict]
      let k (z : {z : ℂ | 1 ≤ ‖z‖}) : X :=
        ⟨e.symm z, by change 1 ≤ ‖e (e.symm z)‖; rw [e.apply_symm_apply]; exact z.property⟩
      have hk : Continuous k := (e.symm.continuous.comp continuous_subtypeVal).subtype_mk _
      convert! e.continuous.comp (continuous_subtypeVal.comp (hf.comp hk)) using 1
      ext1 z
      have := hg (k z)
      simp only [k, e.apply_symm_apply] at this
      exact this
    have hgi : InjOn g {z | 1 ≤ ‖z‖} := by
      intro z hz w hw hzw
      have h1 (z : ℂ) (hz : 1 ≤ ‖z‖) : e.symm z ∈ X := by
        change 1 ≤ ‖e (e.symm z)‖; rwa [e.apply_symm_apply]
      have h2 := hg ⟨_, h1 z hz⟩
      have h3 := hg ⟨_, h1 w hw⟩
      simp only [e.apply_symm_apply] at h2 h3
      have h4 := hbij.injective (Subtype.ext (e.injective (h2.symm.trans (hzw.trans h3))))
      exact e.symm.injective (congrArg Subtype.val h4)
    let F : X ≃ Y := Equiv.ofBijective f hbij
    refine ⟨⟨F, hf, ?_⟩, fun x ↦ rfl⟩
    refine continuous_iff_seqContinuous.2 fun y q hy ↦ ?_
    have h1 : Filter.Tendsto (fun n ↦ e (F.symm (y n)).val) Filter.atTop
        (𝓝 (e (F.symm q).val)) := by
      refine tendsto_of_tendsto hgc hgi (fun n ↦ (F.symm (y n)).property) (F.symm q).property ?_
      have h2 (y : Y) : g (e (F.symm y).val) = e y.val := by
        rw [hg]
        congr 2
        exact F.apply_symm_apply y
      simp only [h2]
      exact (e.continuous.tendsto _).comp ((continuous_subtypeVal.tendsto _).comp hy)
    refine tendsto_subtype_rng.2 ?_
    have h2 := (e.symm.continuous.tendsto _).comp h1
    simp only [comp_def, e.symm_apply_apply] at h2
    exact h2

end TopologyByExample.OpenProblems.Resolved.PlaneExterior
