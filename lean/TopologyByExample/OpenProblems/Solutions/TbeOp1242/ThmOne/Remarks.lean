/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.Defs
public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.PlaneCircles

/-!
# Remarks 1 and 2 of Charalambous's Theorem 1

Let `K ⊆ ℂ` be a compact connected set with more than one point and let `a` be an annulus
system (a strictly increasing sequence of positive integers). We produce a nonempty set of
"good" points of `K ∩ P` such that every good point `x` has, for each `ε > 0`, an index `m`
with `1 / a m < ε` and, for every `n`, a good point in the annulus `ann a x (m + n)`; when
`x ∉ Q`, that point avoids the unique rational circle through `x` (`exists_good`). This is the
input to the inductive construction of the countable set `D` in Theorem 1 of
M. G. Charalambous, *Resolving a question of Arkhangel'skiĭ's*, Fund. Math. 192 (2006) 67–76,
Remarks 1–2 on p. 71.

There are two cases.

* `K` contains an open arc of some rational circle `S` (`S ∩ U ⊆ K`, `U` open, `S ∩ U ≠ ∅`):
  the good points are the points of `Q` on that arc. Every annulus around a point of the arc
  small enough meets the arc, and points of `Q` are dense in `S` (`exists_child_of_arc`).
* `K` contains no such arc: the good points are all of `K ∩ P`. Points of `K ∩ P` are dense in
  `K` (`exists_mem_K_P_near`, by the intermediate value theorem on rational circles), and a
  small annulus around `x ∈ S` always contains a point of `K` off `S`
  (`exists_mem_K_annulus_not_mem_circle`).

The last statement (the arc lemma) is argued here in our own way: if every point of `K` in the
annulus lay on `S`, then the distances to `x` of the points of `K ∩ S` on either side of the
diameter through `x` form two closed sets `C⁺`, `C⁻` covering an interval of radii; one of them
contains a subinterval, and the corresponding open arc of `S` lies in `K`. This replaces the
paper's step "`B ∩ S_x ⊂ S_x ∖ K`".

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Complex

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

/-! ### Small rational circles and density statements -/

/-- Around every point there are arbitrarily small rational circles enclosing it. -/
theorem exists_ratCircle_ball (z : ℂ) {ε : ℝ} (hε : 0 < ε) :
    ∃ c : RatCircleIdx, dist z c.centre < c.radius ∧
      closedBall c.centre c.radius ⊆ ball z ε ∧ c.radius < ε := by
  obtain ⟨c, hz, hsub, hr⟩ := exists_ratCircleIdx_ball z hε
  exact ⟨c, mem_ball.1 hz, hsub, hr⟩

/-- Remark 1, density: in a preconnected set `K`, every point `y` with a point of `K` at
distance at least `η` from it is within `η` of a point of `K ∩ P`. -/
theorem exists_mem_K_P_near {K : Set ℂ} (hK : IsPreconnected K) {y p : ℂ} (hy : y ∈ K)
    (hp : p ∈ K) {η : ℝ} (hη : 0 < η) (hηp : η ≤ dist p y) :
    ∃ w ∈ K ∩ P, dist w y < η := by
  obtain ⟨c, hyc, hsub, -⟩ := exists_ratCircle_ball y (half_pos hη)
  have hpc : c.radius ≤ dist p c.centre := by
    by_contra h
    have := hsub (mem_closedBall.2 (not_le.1 h).le)
    rw [mem_ball] at this
    linarith
  obtain ⟨w, hwK, hw⟩ := hK.intermediate_value hy hp
    (f := fun z => dist z c.centre) (by fun_prop) ⟨hyc.le, hpc⟩
  have hwy : w ∈ ball y (η / 2) := hsub (mem_closedBall.2 hw.le)
  rw [mem_ball] at hwy
  exact ⟨w, ⟨hwK, ratCircle_subset_P c hw⟩, by linarith⟩

/-- Points of `Q` are dense in every rational circle. -/
theorem exists_mem_Q_near {c : RatCircleIdx} {z : ℂ} (hz : z ∈ ratCircle c) {ε : ℝ}
    (hε : 0 < ε) : ∃ w ∈ ratCircle c ∩ Q, dist w z < ε := by
  obtain ⟨w, hw, hd⟩ := Metric.mem_closure_iff.1 (ratCircle_subset_closure_inter_Q c hz) ε hε
  exact ⟨w, hw, by rwa [dist_comm]⟩

/-! ### Coordinates on a circle -/

/-- The point `z` in coordinates adapted to the circle through `x` centred at `v`: `x` goes to
`1`, and the circle to the unit circle. -/
def circleCoord (v x z : ℂ) : ℂ := (z - v) / (x - v)

/-- The adapted coordinate is continuous. -/
theorem continuous_circleCoord (v x : ℂ) : Continuous (circleCoord v x) := by
  unfold circleCoord
  fun_prop

/-- On a rational circle through `x`, the adapted coordinate has norm `1`. -/
theorem norm_circleCoord {c : RatCircleIdx} {x z : ℂ} (hx : x ∈ ratCircle c)
    (hz : z ∈ ratCircle c) : ‖circleCoord c.centre x z‖ = 1 := by
  rw [circleCoord, norm_div, ← dist_eq_norm, ← dist_eq_norm, mem_ratCircle.1 hx,
    mem_ratCircle.1 hz, div_self c.radius_pos.ne']

/-- The distance to `x` in terms of the adapted coordinate. -/
theorem dist_eq_radius_mul_circleCoord {c : RatCircleIdx} {x : ℂ} (hx : x ∈ ratCircle c)
    (z : ℂ) : dist z x = c.radius * ‖circleCoord c.centre x z - 1‖ := by
  have hne : x - c.centre ≠ 0 := by
    intro h
    have := mem_ratCircle.1 hx
    rw [dist_eq_norm, h, norm_zero] at this
    exact c.radius_pos.ne this
  have : circleCoord c.centre x z - 1 = (z - x) / (x - c.centre) := by
    rw [circleCoord]
    field_simp
    ring
  rw [this, norm_div, ← dist_eq_norm, ← dist_eq_norm, mem_ratCircle.1 hx,
    mul_div_cancel₀ _ c.radius_pos.ne']

/-- On a rational circle through `x`, the squared distance to `x` in terms of the real part of
the adapted coordinate. -/
theorem dist_sq_eq_of_mem_ratCircle {c : RatCircleIdx} {x z : ℂ} (hx : x ∈ ratCircle c)
    (hz : z ∈ ratCircle c) :
    dist z x ^ 2 = c.radius ^ 2 * (2 - 2 * (circleCoord c.centre x z).re) := by
  have h1 := norm_circleCoord hx hz
  have h1' : (circleCoord c.centre x z).re * (circleCoord c.centre x z).re +
      (circleCoord c.centre x z).im * (circleCoord c.centre x z).im = 1 := by
    rw [← normSq_apply, ← Complex.sq_norm, h1, one_pow]
  rw [dist_eq_radius_mul_circleCoord hx, mul_pow, Complex.sq_norm, normSq_apply]
  simp only [sub_re, one_re, sub_im, one_im, sub_zero]
  congr 1
  linear_combination h1'

/-- Two points of a rational circle through `x`, at the same distance from `x` and strictly on
the same side of the diameter through `x`, coincide. -/
theorem eq_of_dist_eq_of_mem_ratCircle {c : RatCircleIdx} {x z w : ℂ} (hx : x ∈ ratCircle c)
    (hz : z ∈ ratCircle c) (hw : w ∈ ratCircle c) (hd : dist z x = dist w x) {s : ℝ}
    (hzs : 0 < s * (circleCoord c.centre x z).im) (hws : 0 < s * (circleCoord c.centre x w).im) :
    z = w := by
  have hR := c.radius_pos
  have hre : (circleCoord c.centre x z).re = (circleCoord c.centre x w).re := by
    have h := dist_sq_eq_of_mem_ratCircle hx hz
    rw [hd, dist_sq_eq_of_mem_ratCircle hx hw] at h
    have := mul_left_cancel₀ (pow_ne_zero 2 hR.ne') h
    linarith
  have nz : ∀ u, u ∈ ratCircle c → (circleCoord c.centre x u).re ^ 2 +
      (circleCoord c.centre x u).im ^ 2 = 1 := by
    intro u hu
    rw [sq, sq, ← normSq_apply, ← Complex.sq_norm, norm_circleCoord hx hu, one_pow]
  have hz1 := nz z hz
  have hw1 := nz w hw
  have him : (circleCoord c.centre x z).im = (circleCoord c.centre x w).im := by
    rw [hre] at hz1
    have hsq : ((circleCoord c.centre x z).im - (circleCoord c.centre x w).im) *
        ((circleCoord c.centre x z).im + (circleCoord c.centre x w).im) = 0 := by
      linear_combination hz1 - hw1
    rcases mul_eq_zero.1 hsq with h | h
    · linarith
    · have : (circleCoord c.centre x w).im = -(circleCoord c.centre x z).im := by linarith
      rw [this] at hws
      linarith
  have hu : circleCoord c.centre x z = circleCoord c.centre x w := Complex.ext hre him
  have hne : x - c.centre ≠ 0 := by
    intro h
    have := mem_ratCircle.1 hx
    rw [dist_eq_norm, h, norm_zero] at this
    exact hR.ne this
  rw [circleCoord, circleCoord, div_left_inj₀ hne, sub_left_inj] at hu
  exact hu

/-- A point of a rational circle through `x` on the diameter through `x` is `x` itself or the
antipode of `x`. -/
theorem dist_eq_zero_or_of_im_eq_zero {c : RatCircleIdx} {x z : ℂ} (hx : x ∈ ratCircle c)
    (hz : z ∈ ratCircle c) (him : (circleCoord c.centre x z).im = 0) :
    dist z x = 0 ∨ dist z x = 2 * c.radius := by
  have h1 : (circleCoord c.centre x z).re ^ 2 = 1 := by
    have h := Complex.sq_norm (circleCoord c.centre x z)
    rw [norm_circleCoord hx hz, normSq_apply, him] at h
    linear_combination -h
  have h2 := dist_sq_eq_of_mem_ratCircle hx hz
  have h3 : ((circleCoord c.centre x z).re - 1) * ((circleCoord c.centre x z).re + 1) = 0 := by
    linear_combination h1
  rcases mul_eq_zero.1 h3 with h | h
  · left
    have : (circleCoord c.centre x z).re = 1 := by linarith
    rw [this] at h2
    exact pow_eq_zero_iff two_ne_zero |>.1 (by linarith)
  · right
    have : (circleCoord c.centre x z).re = -1 := by linarith
    rw [this] at h2
    exact (pow_left_inj₀ dist_nonneg (by linarith [c.radius_pos]) two_ne_zero).1
      (by linarith)

/-! ### The arc lemma -/

/-- If an open interval is covered by two sets, the second closed, then some open subinterval
lies in one of them. -/
theorem exists_Ioo_subset_of_subset_union {r R' : ℝ} (hrR : r < R') {C₁ C₂ : Set ℝ}
    (hC₂ : IsClosed C₂) (hcov : Ioo r R' ⊆ C₁ ∪ C₂) :
    ∃ ρ₁ ρ₂, ρ₁ < ρ₂ ∧ Ioo ρ₁ ρ₂ ⊆ Ioo r R' ∧ (Ioo ρ₁ ρ₂ ⊆ C₁ ∨ Ioo ρ₁ ρ₂ ⊆ C₂) := by
  by_cases h : Ioo r R' ⊆ C₂
  · exact ⟨r, R', hrR, subset_rfl, Or.inr h⟩
  obtain ⟨ρ, hρ, hρC⟩ := not_subset.1 h
  have hopen : IsOpen (Ioo r R' ∩ C₂ᶜ) := isOpen_Ioo.inter hC₂.isOpen_compl
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hopen ρ ⟨hρ, hρC⟩
  rw [Real.ball_eq_Ioo] at hball
  refine ⟨ρ - δ, ρ + δ, by linarith, fun t ht => (hball ht).1, Or.inl fun t ht => ?_⟩
  have h1 := hball ht
  exact (hcov h1.1).resolve_right h1.2

/-- The core of the arc lemma: if every radius in `(ρ₁, ρ₂)` is the distance to `x` of a point
of `K` on the circle on a given side of the diameter through `x`, then `K` contains an open arc
of the circle. -/
theorem exists_arc_of_Ioo_subset {c : RatCircleIdx} {x : ℂ} (hx : x ∈ ratCircle c)
    {K : Set ℂ} {s : ℝ} (hs : s ≠ 0) {ρ₁ ρ₂ : ℝ} (hρ : ρ₁ < ρ₂) (hρ₁ : 0 < ρ₁)
    (hρ₂ : ρ₂ ≤ 2 * c.radius)
    (hsub : Ioo ρ₁ ρ₂ ⊆
      (fun z => dist z x) '' (K ∩ ratCircle c ∩ {z | 0 ≤ s * (circleCoord c.centre x z).im})) :
    ∃ U : Set ℂ, IsOpen U ∧ (ratCircle c ∩ U).Nonempty ∧ ratCircle c ∩ U ⊆ K := by
  have key : ∀ ρ ∈ Ioo ρ₁ ρ₂, ∃ w ∈ K, w ∈ ratCircle c ∧
      0 < s * (circleCoord c.centre x w).im ∧ dist w x = ρ := by
    intro ρ hρ'
    obtain ⟨w, ⟨⟨hwK, hwS⟩, hws⟩, hwd⟩ := hsub hρ'
    have hwd : dist w x = ρ := hwd
    refine ⟨w, hwK, hwS, lt_of_le_of_ne hws fun h0 => ?_, hwd⟩
    have him : (circleCoord c.centre x w).im = 0 := by
      rcases mul_eq_zero.1 h0.symm with h | h
      · exact absurd h hs
      · exact h
    rcases dist_eq_zero_or_of_im_eq_zero hx hwS him with h | h
    · rw [hwd] at h
      linarith [hρ'.1]
    · rw [hwd] at h
      linarith [hρ'.2]
  set U : Set ℂ := {z | ρ₁ < dist z x ∧ dist z x < ρ₂ ∧ 0 < s * (circleCoord c.centre x z).im}
  have hcont := continuous_circleCoord c.centre x
  refine ⟨U, ?_, ?_, ?_⟩
  · have hd : Continuous fun z : ℂ => dist z x := continuous_id.dist continuous_const
    have hf : Continuous fun z => s * (circleCoord c.centre x z).im :=
      continuous_const.mul (continuous_im.comp hcont)
    exact (isOpen_lt continuous_const hd).inter
      ((isOpen_lt hd continuous_const).inter (isOpen_lt continuous_const hf))
  · obtain ⟨w, -, hwS, hws, hwd⟩ := key ((ρ₁ + ρ₂) / 2) ⟨by linarith, by linarith⟩
    exact ⟨w, hwS, by rw [hwd]; linarith, by rw [hwd]; linarith, hws⟩
  · rintro z ⟨hzS, hz1, hz2, hzs⟩
    obtain ⟨w, hwK, hwS, hws, hwd⟩ := key (dist z x) ⟨hz1, hz2⟩
    rw [eq_of_dist_eq_of_mem_ratCircle hx hzS hwS hwd.symm hzs hws]
    exact hwK

/-- Remark 1, the arc lemma: let `K` be closed and preconnected, `x ∈ K` a point of the
rational circle `S`, and suppose `K` contains no open arc of `S`. Then every annulus
`r < |z - x| < R'` with `R' ≤ 2 · radius S` and `R'` at most the distance from `x` to some point
of `K` contains a point of `K` off `S`. -/
theorem exists_mem_K_annulus_not_mem_circle {c : RatCircleIdx} {x p : ℂ} {K : Set ℂ}
    (hx : x ∈ ratCircle c) (hKc : IsClosed K) (hK : IsPreconnected K) (hxK : x ∈ K)
    (hpK : p ∈ K) {r R' : ℝ} (hr : 0 < r) (hrR : r < R') (hRp : R' ≤ dist p x)
    (hR2 : R' ≤ 2 * c.radius)
    (harc : ∀ U : Set ℂ, IsOpen U → ratCircle c ∩ U ⊆ K → ratCircle c ∩ U = ∅) :
    ∃ y ∈ K, r < dist y x ∧ dist y x < R' ∧ y ∉ ratCircle c := by
  by_contra hcon
  push Not at hcon
  set C : ℝ → Set ℝ := fun s =>
    (fun z => dist z x) '' (K ∩ ratCircle c ∩ {z | 0 ≤ s * (circleCoord c.centre x z).im})
  have hcont := continuous_circleCoord c.centre x
  have hclosed : ∀ s, IsClosed (C s) := by
    intro s
    refine (IsCompact.image ?_ (by fun_prop)).isClosed
    refine ((isCompact_sphere _ _).inter_left hKc).inter_right ?_
    exact isClosed_le continuous_const (continuous_const.mul (continuous_im.comp hcont))
  have hcov : Ioo r R' ⊆ C 1 ∪ C (-1) := by
    intro ρ hρ
    obtain ⟨w, hwK, hw⟩ := hK.intermediate_value hxK hpK (f := fun z => dist z x)
      (by fun_prop) (show ρ ∈ Icc (dist x x) (dist p x) from
        ⟨by rw [dist_self]; linarith [hρ.1], by linarith [hρ.2]⟩)
    have hw : dist w x = ρ := hw
    have hwS := hcon w hwK (by rw [hw]; exact hρ.1) (by rw [hw]; exact hρ.2)
    rcases le_total 0 (circleCoord c.centre x w).im with h | h
    · exact Or.inl ⟨w, ⟨⟨hwK, hwS⟩, by simpa using h⟩, hw⟩
    · exact Or.inr ⟨w, ⟨⟨hwK, hwS⟩, by simpa using h⟩, hw⟩
  obtain ⟨ρ₁, ρ₂, hρ, hsub, hC⟩ := exists_Ioo_subset_of_subset_union hrR (hclosed (-1)) hcov
  obtain ⟨hrρ, hρR⟩ := (Ioo_subset_Ioo_iff hρ).1 hsub
  rcases hC with h | h
  · obtain ⟨U, hU, hne, hUK⟩ := exists_arc_of_Ioo_subset hx one_ne_zero hρ (by linarith)
      (by linarith) h
    exact hne.ne_empty (harc U hU hUK)
  · obtain ⟨U, hU, hne, hUK⟩ := exists_arc_of_Ioo_subset hx (neg_ne_zero.2 one_ne_zero) hρ
      (by linarith) (by linarith) h
    exact hne.ne_empty (harc U hU hUK)

/-! ### Annulus systems -/

/-- The radii `1 / a m` of a strictly increasing sequence of naturals become arbitrarily
small. -/
theorem exists_one_div_lt {a : ℕ → ℕ} (ha : StrictMono a) {δ : ℝ} (hδ : 0 < δ) :
    ∃ m, 1 / (a m : ℝ) < δ := by
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / δ)
  have hle : (N : ℝ) ≤ a N := by exact_mod_cast ha.id_le N
  have hpos : (0 : ℝ) < a N := lt_of_lt_of_le (lt_trans (by positivity) hN) hle
  refine ⟨N, ?_⟩
  rw [div_lt_iff₀ hpos]
  rw [div_lt_iff₀ hδ] at hN
  have := mul_le_mul_of_nonneg_left hle hδ.le
  linarith

/-- The terms of an annulus system are positive. -/
theorem cast_pos_of_annulusSystem {a : ℕ → ℕ} (ha : StrictMono a) (ha0 : 1 ≤ a 0) (k : ℕ) :
    (0 : ℝ) < a k := by
  have : 1 ≤ a k := le_trans ha0 (ha.monotone (Nat.zero_le k))
  exact_mod_cast this

/-- The radii of an annulus system: `0 < 1 / (a k + 1) < 1 / a k ≤ 1 / a m` for `m ≤ k`. -/
theorem annulus_radii {a : ℕ → ℕ} (ha : StrictMono a) (ha0 : 1 ≤ a 0) {m k : ℕ} (hmk : m ≤ k) :
    0 < 1 / ((a k : ℝ) + 1) ∧ 1 / ((a k : ℝ) + 1) < 1 / (a k : ℝ) ∧
      1 / (a k : ℝ) ≤ 1 / (a m : ℝ) := by
  have hk := cast_pos_of_annulusSystem ha ha0 k
  have hm := cast_pos_of_annulusSystem ha ha0 m
  refine ⟨by positivity, one_div_lt_one_div_of_lt hk (by linarith),
    one_div_le_one_div_of_le hm ?_⟩
  exact_mod_cast ha.monotone hmk

/-! ### The two cases -/

/-- Remark 1, child step when `K` contains no open arc of a rational circle: around a point
`x ∈ K ∩ P`, all small enough annuli of the system contain points of `K ∩ P` off the rational
circles through `x` (off the unique one when `x ∉ Q`). -/
theorem exists_child_of_no_arc {K : Set ℂ} (hK : IsCompact K) (hKc : IsPreconnected K)
    (hKn : K.Nontrivial)
    (harc : ∀ (c : RatCircleIdx) (U : Set ℂ), IsOpen U → ratCircle c ∩ U ⊆ K →
      ratCircle c ∩ U = ∅)
    {x : ℂ} (hx : x ∈ K ∩ P) {a : ℕ → ℕ} (ha : StrictMono a) (ha0 : 1 ≤ a 0) :
    ∀ ε > 0, ∃ m : ℕ, 1 / (a m : ℝ) < ε ∧ ∀ n : ℕ, ∃ y ∈ K ∩ P, y ∈ ann a x (m + n) ∧
      (x ∉ Q → ∀ c, x ∈ ratCircle c → y ∉ ratCircle c) := by
  intro ε hε
  obtain ⟨hxK, hxP⟩ := hx
  obtain ⟨c₀, hc₀⟩ := mem_iUnion.1 hxP
  obtain ⟨p, hpK, hpx⟩ := hKn.exists_ne x
  have hpx' : 0 < dist p x := dist_pos.2 hpx
  have hR := c₀.radius_pos
  obtain ⟨m, hm⟩ := exists_one_div_lt ha
    (show 0 < min ε (min (dist p x) (2 * c₀.radius)) by positivity)
  refine ⟨m, lt_of_lt_of_le hm (min_le_left _ _), fun n => ?_⟩
  obtain ⟨hr, hrR, hRm⟩ := annulus_radii ha ha0 (Nat.le_add_right m n)
  set r := 1 / ((a (m + n) : ℝ) + 1)
  set R' := 1 / (a (m + n) : ℝ)
  have hRp : R' < dist p x := by
    have := min_le_left (dist p x) (2 * c₀.radius)
    have := min_le_right ε (min (dist p x) (2 * c₀.radius))
    linarith
  have hR2 : R' ≤ 2 * c₀.radius := by
    have := min_le_right (dist p x) (2 * c₀.radius)
    have := min_le_right ε (min (dist p x) (2 * c₀.radius))
    linarith
  obtain ⟨y', hy'K, hy'1, hy'2, hy'S⟩ := exists_mem_K_annulus_not_mem_circle hc₀ hK.isClosed
    hKc hxK hpK hr hrR hRp.le hR2 (harc c₀)
  set O : Set ℂ := {z | r < dist z x ∧ dist z x < R'} ∩ (ratCircle c₀)ᶜ
  have hO : IsOpen O := by
    have hd : Continuous fun z : ℂ => dist z x := continuous_id.dist continuous_const
    exact ((isOpen_lt continuous_const hd).inter (isOpen_lt hd continuous_const)).inter
      isClosed_sphere.isOpen_compl
  obtain ⟨η₀, hη₀, hball⟩ := Metric.isOpen_iff.1 hO y' ⟨⟨hy'1, hy'2⟩, hy'S⟩
  have hpy' : 0 < dist p y' := by
    have := dist_triangle p y' x
    linarith
  obtain ⟨w, hw, hwy⟩ := exists_mem_K_P_near hKc hy'K hpK
    (lt_min hη₀ hpy') (min_le_right η₀ (dist p y'))
  have hwO : w ∈ O := hball (mem_ball.2 (lt_of_lt_of_le hwy (min_le_left _ _)))
  refine ⟨w, hw, hwO.1, fun hxQ c hc => ?_⟩
  have hcc : c = c₀ := by
    by_contra hne
    exact hxQ ⟨c, c₀, hne, hc, hc₀⟩
  rw [hcc]
  exact hwO.2

/-- Remark 2, child step when `K` contains an open arc `S ∩ U` of a rational circle `S`: around
a point `x` of the arc, all small enough annuli of the system contain points of `Q` on the
arc. -/
theorem exists_child_of_arc {c : RatCircleIdx} {U : Set ℂ} (hU : IsOpen U) {x : ℂ}
    (hx : x ∈ ratCircle c ∩ U) {a : ℕ → ℕ} (ha : StrictMono a) (ha0 : 1 ≤ a 0) :
    ∀ ε > 0, ∃ m : ℕ, 1 / (a m : ℝ) < ε ∧ ∀ n : ℕ, ∃ y ∈ ratCircle c ∩ U ∩ Q,
      y ∈ ann a x (m + n) := by
  intro ε hε
  obtain ⟨hxS, hxU⟩ := hx
  obtain ⟨δ₀, hδ₀, hball⟩ := Metric.isOpen_iff.1 hU x hxU
  have hR := c.radius_pos
  obtain ⟨m, hm⟩ := exists_one_div_lt ha
    (show 0 < min ε (min δ₀ (2 * c.radius)) by positivity)
  refine ⟨m, lt_of_lt_of_le hm (min_le_left _ _), fun n => ?_⟩
  obtain ⟨hr, hrR, hRm⟩ := annulus_radii ha ha0 (Nat.le_add_right m n)
  set r := 1 / ((a (m + n) : ℝ) + 1)
  set R' := 1 / (a (m + n) : ℝ)
  have hRδ : R' < δ₀ := by
    have := min_le_left δ₀ (2 * c.radius)
    have := min_le_right ε (min δ₀ (2 * c.radius))
    linarith
  have hR2 : R' ≤ 2 * c.radius := by
    have := min_le_right δ₀ (2 * c.radius)
    have := min_le_right ε (min δ₀ (2 * c.radius))
    linarith
  -- the antipode of `x`
  have hvx : ‖c.centre - x‖ = c.radius := by
    rw [← dist_eq_norm, dist_comm]
    exact mem_ratCircle.1 hxS
  have hanti : 2 * c.centre - x ∈ ratCircle c := by
    rw [mem_ratCircle, dist_eq_norm, show 2 * c.centre - x - c.centre = c.centre - x by ring, hvx]
  have hantid : dist (2 * c.centre - x) x = 2 * c.radius := by
    rw [dist_eq_norm, show 2 * c.centre - x - x = (2 : ℂ) * (c.centre - x) by ring, norm_mul,
      hvx, Complex.norm_two]
  have hconn : IsPreconnected (ratCircle c) :=
    (isConnected_sphere (by rw [Complex.rank_real_complex]; exact Nat.one_lt_ofNat) _
      hR.le).isPreconnected
  obtain ⟨y'', hy''S, hy''⟩ := hconn.intermediate_value hxS hanti (f := fun z => dist z x)
    (by fun_prop) (show (r + R') / 2 ∈ Icc (dist x x) (dist (2 * c.centre - x) x) from
      ⟨by rw [dist_self]; linarith, by rw [hantid]; linarith⟩)
  have hy'' : dist y'' x = (r + R') / 2 := hy''
  obtain ⟨y, ⟨hyS, hyQ⟩, hyd⟩ := exists_mem_Q_near hy''S (show 0 < (R' - r) / 2 by linarith)
  have h1 := dist_triangle y y'' x
  have h2 := dist_triangle y'' y x
  rw [dist_comm y'' y] at h2
  refine ⟨y, ⟨⟨hyS, hball (mem_ball.2 (by linarith))⟩, hyQ⟩, by linarith, by linarith⟩

/-! ### Remarks 1 and 2 -/

/-- Remarks 1 and 2 of Charalambous's Theorem 1: for a nondegenerate continuum `K` in the plane
and an annulus system `a`, there is a nonempty set of good points of `K ∩ P` such that, for
every good point `x` and every `ε > 0`, some `m` with `1 / a m < ε` has a good point in each
annulus `ann a x (m + n)`, off the rational circle through `x` when `x ∉ Q`. -/
theorem exists_good (K : Set ℂ) (hK : IsCompact K) (hKc : IsConnected K) (hKn : K.Nontrivial)
    (a : ℕ → ℕ) (ha : StrictMono a) (ha0 : 1 ≤ a 0) :
    ∃ Good : ℂ → Prop, (∃ x, Good x) ∧ (∀ x, Good x → x ∈ K ∩ P) ∧
      ∀ x, Good x → ∀ ε > 0, ∃ m : ℕ, 1 / (a m : ℝ) < ε ∧ ∀ n : ℕ, ∃ y, Good y ∧
        y ∈ ann a x (m + n) ∧ (x ∉ Q → ∀ c, x ∈ ratCircle c → y ∉ ratCircle c) := by
  by_cases harc : ∃ (c : RatCircleIdx) (U : Set ℂ), IsOpen U ∧ (ratCircle c ∩ U).Nonempty ∧
      ratCircle c ∩ U ⊆ K
  · obtain ⟨c, U, hU, ⟨z, hzS, hzU⟩, hUK⟩ := harc
    refine ⟨fun x => x ∈ ratCircle c ∩ U ∩ Q, ?_, ?_, ?_⟩
    · obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hU z hzU
      obtain ⟨w, ⟨hwS, hwQ⟩, hwd⟩ := exists_mem_Q_near hzS hδ
      exact ⟨w, ⟨hwS, hball (mem_ball.2 hwd)⟩, hwQ⟩
    · rintro x ⟨hx, -⟩
      exact ⟨hUK hx, ratCircle_subset_P c hx.1⟩
    · rintro x ⟨hx, hxQ⟩ ε hε
      obtain ⟨m, hm, hn⟩ := exists_child_of_arc hU hx ha ha0 ε hε
      refine ⟨m, hm, fun n => ?_⟩
      obtain ⟨y, hy, hyann⟩ := hn n
      exact ⟨y, hy, hyann, fun h => absurd hxQ h⟩
  · have harc' : ∀ (c : RatCircleIdx) (U : Set ℂ), IsOpen U → ratCircle c ∩ U ⊆ K →
        ratCircle c ∩ U = ∅ := by
      intro c U hU hUK
      by_contra hne
      exact harc ⟨c, U, hU, ne_empty_iff_nonempty.1 hne, hUK⟩
    refine ⟨fun x => x ∈ K ∩ P, ?_, fun x hx => hx, ?_⟩
    · obtain ⟨x₁, hx₁, x₂, hx₂, hne⟩ := hKn
      obtain ⟨w, hw, -⟩ := exists_mem_K_P_near hKc.isPreconnected hx₁ hx₂
        (dist_pos.2 hne.symm) le_rfl
      exact ⟨w, hw⟩
    · intro x hx ε hε
      exact exists_child_of_no_arc hK hKc.isPreconnected hKn harc' hx ha ha0 ε hε

end TopologyByExample.OpenProblems.Solutions.TbeOp1242
