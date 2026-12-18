/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Complex.Tietze
public import Mathlib.LinearAlgebra.Complex.FiniteDimensional
public import Mathlib.Topology.InductiveDimension.Functions
public import Mathlib.Topology.TietzeExtension

public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Separation.GDelta
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Topology.Algebra.Module.PerfectSpace
import Mathlib.Topology.Algebra.UniformField
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Topology.UniformSpace.Uniformizable

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242Part02`

Consolidated from 10 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp1242/ThmOne/Remarks.lean
section _Consolidated_001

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
    · exact Or.inl ⟨w, ⟨⟨hwK, hwS⟩, by simpa only [one_mul, mem_ofPred_eq] using h⟩, hw⟩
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

end
end _Consolidated_001

-- Source: TbeOp1242/ThmOne/Function.lean
section _Consolidated_002

/-!
# The function `g` of Charalambous's Theorem 1

For a tree of discs `T : DiscTree K C a` (see `ThmOne/Scheme.lean`) we build the function
`g : ℂ → [0, 1]` whose graph topology is the paper's `σ(K, A)` (M. G. Charalambous, *Resolving a
question of Arkhangel'skiĭ's*, Fund. Math. 192 (2006) 67–76, Lemmas 2–4 on pp. 69–70 and the
proof of Theorem 1 on p. 73). The closed set `Fstar ⊆ ℂ × [0, 1]` has at most one point over
each point outside the countable set `D = range d`; we let `f` pick a point of each fibre
(the midpoint `mid t` over `d t`), and

* Lemma 3 (`continuousWithinAt_of_isClosed_graph`): `f` restricted to the projection `Π` of
  `Fstar` is continuous at every point with a one-point fibre;
* Tietze's extension theorem extends `f` from the closed set `Π ∖ D` of the normal space
  `ℂ ∖ D` to a continuous map `ℂ ∖ D → [0, 1]`;
* Lemma 2: the resulting `g` (equal to `f` on `Π`) is continuous at each point outside `D`.

Departures from the paper: Lemma 4's metric `ρ` and Čech-completeness are not needed; we
produce `g` directly, and the identification of `E` with the graph of `g` is used in
`ThmOne/Essential.lean` through the topology generated by the plane and `g`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

/-- Lemma 3 of the paper: a function whose graph over `S` lies in a closed set `A ⊆ X × [0, 1]`
is continuous within `S` at every point over which `A` has a single point. -/
theorem continuousWithinAt_of_isClosed_graph {X : Type*} [TopologicalSpace X]
    {A : Set (X × ℝ)} (hA : IsClosed A) (hA01 : A ⊆ univ ×ˢ Icc 0 1) {φ : X → ℝ} {S : Set X}
    (hS : ∀ x ∈ S, (x, φ x) ∈ A) {x₀ : X} (huniq : ∀ s, (x₀, s) ∈ A → s = φ x₀) :
    ContinuousWithinAt φ S x₀ := by
  intro V hV
  obtain ⟨V', hV'V, hV'o, hφV'⟩ := _root_.mem_nhds_iff.1 hV
  set A' : Set (X × ℝ) := A ∩ (univ ×ˢ V'ᶜ) with hA'
  have hA'c : IsClosed A' := hA.inter (isClosed_univ.prod hV'o.isClosed_compl)
  have hπ : IsClosed (Prod.fst '' A') :=
    isClosed_image_fst_of_subset_prod isCompact_Icc hA'c (inter_subset_left.trans hA01)
  have hx₀ : x₀ ∉ Prod.fst '' A' := by
    rintro ⟨⟨x, s⟩, ⟨hsA, -, hsV⟩, rfl⟩
    exact hsV (huniq s hsA ▸ hφV')
  have hN : (Prod.fst '' A')ᶜ ∈ 𝓝[S] x₀ :=
    mem_nhdsWithin_of_mem_nhds (hπ.isOpen_compl.mem_nhds hx₀)
  rw [Filter.mem_map]
  filter_upwards [hN, self_mem_nhdsWithin] with x hx hxS
  by_contra hxV
  exact hx ⟨(x, φ x), ⟨hS x hxS, mem_univ _, fun h => hxV (hV'V h)⟩, rfl⟩

namespace DiscTree

variable {K C : Set ℂ} {a : ℕ → ℕ} (T : DiscTree K C a)

/-- The projection `Π` of `Fstar`. -/
def Pi : Set ℂ := Prod.fst '' T.Fstar

/-- The projection of `Fstar` is closed. -/
theorem isClosed_Pi : IsClosed T.Pi :=
  isClosed_image_fst_of_subset_prod isCompact_Icc T.isClosed_Fstar T.Fstar_subset

/-- The points of the tree lie in the projection of `Fstar`. -/
theorem range_d_subset_Pi : range T.d ⊆ T.Pi := by
  rintro _ ⟨t, rfl⟩
  exact ⟨_, T.d_mem_Fstar t, rfl⟩

open Classical in
/-- The index of a point of the tree. -/
def idx (z : ℂ) : List ℕ := if h : ∃ t, T.d t = z then h.choose else []

/-- The index of the point `d t` is `t`. -/
theorem idx_d (t : List ℕ) : T.idx (T.d t) = t := by
  have h : ∃ u, T.d u = T.d t := ⟨t, rfl⟩
  rw [idx]
  simp only [h, dite_true]
  exact T.d_injective h.choose_spec

open Classical in
/-- The function `f` on `Π`: `mid t` over `d t`, and the unique point of the fibre elsewhere. -/
def f0 (z : ℂ) : ℝ :=
  if z ∈ range T.d then mid (T.idx z) else if h : ∃ s, (z, s) ∈ T.Fstar then h.choose else 0

/-- At the point `d t`, `f` takes the value `mid t`. -/
theorem f0_d (t : List ℕ) : T.f0 (T.d t) = mid t := by
  simp only [f0, mem_range, exists_apply_eq_apply, ite_true, idx_d]

/-- The graph of `f` over the projection of `Fstar` lies in `Fstar`. -/
theorem mem_Fstar_f0 {z : ℂ} (hz : z ∈ T.Pi) : (z, T.f0 z) ∈ T.Fstar := by
  by_cases hd : z ∈ range T.d
  · obtain ⟨t, rfl⟩ := hd
    rw [f0_d]
    exact T.d_mem_Fstar t
  · have h : ∃ s, (z, s) ∈ T.Fstar := by
      obtain ⟨⟨z', s⟩, hs, rfl⟩ := hz
      exact ⟨s, hs⟩
    simp only [f0, hd, h, ite_false, dite_true]
    exact h.choose_spec

/-- Over a point outside the tree, the only point of `Fstar` is the value of `f`. -/
theorem eq_f0_of_mem_Fstar {z : ℂ} (hz : z ∉ range T.d) {s : ℝ} (hs : (z, s) ∈ T.Fstar) :
    s = T.f0 z :=
  T.Fstar_fibre_unique hz hs (T.mem_Fstar_f0 ⟨_, hs, rfl⟩)

/-- `f` is continuous within the projection of `Fstar` at points outside the tree. -/
theorem f0_continuousWithinAt {z : ℂ} (hz : z ∉ range T.d) :
    ContinuousWithinAt T.f0 T.Pi z :=
  continuousWithinAt_of_isClosed_graph T.isClosed_Fstar T.Fstar_subset
    (fun _ hx => T.mem_Fstar_f0 hx) (fun _ hs => T.eq_f0_of_mem_Fstar hz hs)

/-- The function `g` of the paper (the Tietze extension of `f`), with the properties used in
Theorem 1: values in `[0, 1]`, continuity off `D = range d`, the value `mid t` on `F t`, and
agreement with the segments' closure `Tseg` over points outside `D`. -/
theorem exists_g : ∃ g : ℂ → ℝ, (∀ z, g z ∈ Icc (0 : ℝ) 1) ∧
    (∀ z ∉ range T.d, ContinuousAt g z) ∧ (∀ t, ∀ z ∈ T.F t, g z = mid t) ∧
    (∀ p ∈ T.Tseg, p.1 ∉ range T.d → p.2 = g p.1) := by
  classical
  set D := range T.d with hD
  set s : Set (Dᶜ : Set ℂ) := {x | x.val ∈ T.Pi} with hs
  have hsc : IsClosed s := T.isClosed_Pi.preimage continuous_subtypeVal
  have hcont : ContinuousOn T.f0 (T.Pi ∩ Dᶜ) := fun z hz =>
    (T.f0_continuousWithinAt hz.2).mono inter_subset_left
  let φ : C(s, ℝ) := ⟨fun x => T.f0 x.val.val, by
    exact hcont.comp_continuous (continuous_subtypeVal.comp continuous_subtypeVal)
      (fun x => ⟨x.property, x.val.property⟩)⟩
  have hφ01 : ∀ x, φ x ∈ Icc (0 : ℝ) 1 := fun x => (T.Fstar_subset (T.mem_Fstar_f0 x.property)).2
  obtain ⟨G, hG01, hG⟩ := ContinuousMap.exists_forall_mem_restrict_eq hsc φ hφ01
  let g : ℂ → ℝ := fun z => if h : z ∈ D then T.f0 z else G ⟨z, h⟩
  have hgf : ∀ z ∈ T.Pi, g z = T.f0 z := by
    intro z hz
    by_cases h : z ∈ D
    · simp only [g, h, dite_true]
    · simp only [g, h, dite_false]
      exact DFunLike.congr_fun hG ⟨⟨z, h⟩, hz⟩
  refine ⟨g, ?_, ?_, ?_, ?_⟩
  · intro z
    by_cases h : z ∈ D
    · obtain ⟨t, rfl⟩ := h
      rw [hgf _ (T.range_d_subset_Pi ⟨t, rfl⟩)]
      exact (T.Fstar_subset (T.mem_Fstar_f0 (T.range_d_subset_Pi ⟨t, rfl⟩))).2
    · simp only [g, h, dite_false]
      exact hG01 _
  · intro z hz
    have h1 : ContinuousWithinAt g T.Pi z := by
      by_cases hzP : z ∈ T.Pi
      · exact (T.f0_continuousWithinAt hz).congr (fun y hy => hgf y hy) (hgf z hzP)
      · exact continuousWithinAt_of_notMem_closure (by rwa [T.isClosed_Pi.closure_eq])
    have h2 : ContinuousWithinAt g Dᶜ z := by
      have hon : ContinuousOn g Dᶜ := by
        rw [continuousOn_iff_continuous_domRestrict]
        have : Dᶜ.domRestrict g = fun x => (G x : ℝ) := by
          funext x
          simp only [Set.domRestrict_apply, g]
          split_ifs with h
          · exact absurd h x.property
          · rfl
        rw [this]
        exact G.continuous
      exact hon z hz
    have h3 := h2.union h1
    have hU : Dᶜ ∪ T.Pi = univ := eq_univ_of_forall fun y => by
      by_cases hy : y ∈ D
      · exact Or.inr (T.range_d_subset_Pi hy)
      · exact Or.inl hy
    rwa [hU, continuousWithinAt_univ] at h3
  · intro t z hz
    by_cases h : z ∈ D
    · obtain ⟨w, rfl⟩ := h
      rw [T.eq_of_d_mem_F hz, hgf _ (T.range_d_subset_Pi ⟨t, rfl⟩), f0_d]
    · rw [hgf z ⟨_, T.mem_Fstar_of_mem_F hz, rfl⟩]
      exact (T.eq_f0_of_mem_Fstar h (T.mem_Fstar_of_mem_F hz)).symm
  · rintro ⟨z, x⟩ hp hz
    have hF := T.Tseg_subset_Fstar hp
    rw [hgf z ⟨_, hF, rfl⟩]
    exact T.eq_f0_of_mem_Fstar hz hF

end DiscTree

end TopologyByExample.OpenProblems.Solutions.TbeOp1242

end
end _Consolidated_002

-- Source: TbeOp1242/DimTools/Covering.lean
section _Consolidated_003

/-!
# A criterion for covering dimension at most one

Let `X` be a completely normal Lindelöf space and `Z ⊆ X` a Lindelöf zero-dimensional subspace
such that every closed set of `X` disjoint from `Z` is zero-dimensional. Then `dim X ≤ 1`
(`coveringDimLe_one_of_closed_disjoint`).

In the formalization of M. G. Charalambous, *Resolving a question of Arkhangel'skiĭ's*,
Fund. Math. 192 (2006) 67–76, this criterion replaces the appeal (in the paper's Lemma 6) to the
Urysohn inequality and the countable sum theorem for `dim`. The proof written here is our own
reconstruction of a standard argument: shrink a finite open cover `U` to closed sets, enlarge
them to open sets `W i` with `closure (W i) ⊆ U i` whose frontiers miss `Z` (the separation lemma of
`DimTools.Separation`); the union `F` of the frontiers is closed and misses `Z`, hence is
zero-dimensional and Lindelöf, so it has a disjoint clopen refinement `K` of `U`; enlarge the
`K i` to pairwise disjoint open sets `O i ⊆ U i`. The sets `W i \ ⋃_{j < i} closure (W j)` are
pairwise disjoint and cover `X \ F`, and together with the `O i` they form an open refinement of
order at most two.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

universe u w

variable {X : Type u} [TopologicalSpace X]

/-- Finite shrinking lemma in normal spaces: every finite open cover `(U i)` shrinks to an open
cover `(W i)` with `closure (W i) ⊆ U i`. (Restated from the private lemma of the same content
in `TopologyByExample.Theorems.PolishSpacesDimDecomp`.) -/
theorem normal_finite_shrinking' [NormalSpace X] {m : ℕ} (U : Fin m → Set X)
    (hUo : ∀ i, IsOpen (U i)) (hUcov : (⋃ i, U i) = univ) :
    ∃ W : Fin m → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, closure (W i) ⊆ U i) ∧
      (⋃ i, W i) = univ := by
  have hstep : ∀ k ≤ m, ∃ W : Fin m → Set X,
      (∀ i, IsOpen (W i)) ∧ (⋃ i, W i) = univ ∧
      (∀ i : Fin m, i.val < k → closure (W i) ⊆ U i) ∧
      (∀ i : Fin m, k ≤ i.val → W i = U i) := by
    intro k
    induction k with
    | zero =>
      intro _
      exact ⟨U, hUo, hUcov, fun _ h ↦ (Nat.not_lt_zero _ h).elim, fun _ _ ↦ rfl⟩
    | succ k ih =>
      intro hkm
      have hklt : k < m := Nat.lt_of_succ_le hkm
      obtain ⟨W, hWo, hWcov, hWlt, hWge⟩ := ih (Nat.le_of_succ_le hkm)
      let i₀ : Fin m := ⟨k, hklt⟩
      let F : Set X := (⋃ (j : Fin m) (_ : j ≠ i₀), W j)ᶜ
      have hFc : IsClosed F :=
        (isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ hWo j).isClosed_compl
      have hFW : F ⊆ W i₀ := by
        intro x hxF
        have hx : x ∈ ⋃ j, W j := hWcov ▸ trivial
        obtain ⟨j, hj⟩ := mem_iUnion.1 hx
        by_cases hji : j = i₀
        · exact hji ▸ hj
        · exact (hxF (mem_iUnion₂.2 ⟨j, hji, hj⟩)).elim
      obtain ⟨V₀, hV₀o, hFV₀, hclV₀⟩ := normal_exists_closure_subset hFc (hWo i₀) hFW
      classical
      let W' : Fin m → Set X := fun j ↦ if j = i₀ then V₀ else W j
      refine ⟨W', fun j ↦ ?_, ?_, ?_, ?_⟩
      · by_cases hji : j = i₀ <;> simp [W', hji, hV₀o, hWo j]
      · refine eq_univ_of_forall fun x ↦ ?_
        by_cases hxF : x ∈ F
        · exact mem_iUnion.2 ⟨i₀, by simp only [↓reduceIte, hFV₀ hxF, W']⟩
        · simp only [F, mem_compl_iff, not_not] at hxF
          obtain ⟨j, hji, hj⟩ := mem_iUnion₂.1 hxF
          exact mem_iUnion.2 ⟨j, by simp only [hji, ↓reduceIte, hj, W']⟩
      · intro j hjlt
        by_cases hji : j = i₀
        · subst hji
          simpa [W', hWge i₀ le_rfl] using hclV₀
        · have hjlt' : j.val < k := by
            have hne : j.val ≠ k := fun h ↦ hji (Fin.ext h)
            omega
          simpa [W', hji] using hWlt j hjlt'
      · intro j hjge
        have hji : j ≠ i₀ := fun h ↦ by
          have : j.val = k := congrArg Fin.val h
          omega
        simp only [hji, ↓reduceIte, hWge j (Nat.le_of_succ_le hjge), W']
  obtain ⟨W, hWo, hWcov, hWlt, _⟩ := hstep m le_rfl
  exact ⟨W, hWo, fun i ↦ hWlt i i.isLt, hWcov⟩

/-- In a normal space, finitely many pairwise disjoint closed sets have pairwise disjoint open
neighbourhoods. -/
theorem exists_pairwise_disjoint_open_nhds [NormalSpace X] {ι : Type w} [Finite ι]
    (K : ι → Set X) (hK : ∀ i, IsClosed (K i)) (hdisj : Pairwise (Disjoint on K)) :
    ∃ O : ι → Set X, (∀ i, IsOpen (O i)) ∧ (∀ i, K i ⊆ O i) ∧ Pairwise (Disjoint on O) := by
  choose P Q hP hQ hKP hKQ hPQ using
    fun (i j : ι) (hij : i ≠ j) ↦ normal_separation (hK i) (hK j) (hdisj hij)
  refine ⟨fun i ↦ ⋂ (j : ι) (hij : i ≠ j), P i j hij ∩ Q j i hij.symm,
    fun i ↦ isOpen_iInter_of_finite fun j ↦ isOpen_iInter_of_finite fun hij ↦
      (hP i j hij).inter (hQ j i hij.symm),
    fun i ↦ subset_iInter₂ fun j hij ↦ subset_inter (hKP i j hij) (hKQ j i hij.symm),
    fun i j hij ↦ ?_⟩
  refine ((hPQ i j hij).mono ?_ ?_)
  · exact (iInter₂_subset j hij).trans inter_subset_left
  · exact (iInter₂_subset i hij.symm).trans inter_subset_right

omit [TopologicalSpace X] in
/-- A pairwise disjoint family has subsingleton point-fibres. -/
theorem ncard_le_one_of_pairwise_disjoint {ι : Type w} [Finite ι] {V : ι → Set X}
    (h : Pairwise (Disjoint on V)) (x : X) : {i | x ∈ V i}.ncard ≤ 1 := by
  rw [Set.ncard_le_one_iff]
  intro a b ha hb
  by_contra hab
  exact disjoint_left.1 (h hab) ha hb

/-- **A criterion for `dim ≤ 1`.** Let `X` be completely normal and Lindelöf, and `Z ⊆ X` a
Lindelöf zero-dimensional subspace such that every closed subset of `X` disjoint from `Z` is
zero-dimensional. Then `dim X ≤ 1`. -/
theorem coveringDimLe_one_of_closed_disjoint [CompletelyNormalSpace X] [LindelofSpace X]
    (Z : Set X) [ZeroDimensionalSpace Z] [LindelofSpace Z]
    (h : ∀ F : Set X, IsClosed F → Disjoint F Z → ZeroDimensionalSpace F) :
    OpenProblems.CoveringDimLe 1 X := by
  classical
  refine coveringDimLe_of_finite_refinement fun k U hU hc ↦ ?_
  obtain ⟨S, -, hSU, hSc⟩ := normal_finite_shrinking' U hU hc
  choose W hWo hSW hWB hWZ using fun i ↦ exists_open_frontier_disjoint (Z := Z)
    (isClosed_closure (s := S i)) (hU i).isClosed_compl
    (subset_compl_iff_disjoint_right.1 (by rw [compl_compl]; exact hSU i))
  have hWU : ∀ i, closure (W i) ⊆ U i := fun i x hx ↦ by
    by_contra hxU
    exact disjoint_left.1 (hWB i) hx hxU
  -- the union of the frontiers
  set F : Set X := ⋃ i, frontier (W i) with hFdef
  have hFc : IsClosed F := isClosed_iUnion_of_finite fun i ↦ isClosed_frontier
  have hFZ : Disjoint F Z := disjoint_iUnion_left.2 hWZ
  have := h F hFc hFZ
  have : LindelofSpace F := isLindelof_iff_lindelofSpace.1 hFc.isLindelof
  obtain ⟨C, hCo, hCU, hCc, hCord⟩ :=
    PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero (X := F) k
      (fun i ↦ Subtype.val ⁻¹' U i) (fun i ↦ (hU i).preimage continuous_subtypeVal)
      (by rw [← preimage_iUnion, hc, preimage_univ])
  have hCdisj : Pairwise (Disjoint on C) := fun i j hij ↦
    disjoint_of_ncard_le_one (fun x ↦ hCord x) hij
  have hCcl : ∀ i, IsClosed (C i) := by
    intro i
    have : C i = (⋃ (j : Fin k) (_ : j ≠ i), C j)ᶜ := by
      ext x
      simp only [mem_compl_iff, mem_iUnion, not_exists]
      refine ⟨fun hx j hji hxj ↦ disjoint_left.1 (hCdisj hji) hxj hx, fun hx ↦ ?_⟩
      have : x ∈ ⋃ j, C j := hCc ▸ mem_univ x
      obtain ⟨j, hj⟩ := mem_iUnion.1 this
      by_cases hji : j = i
      · exact hji ▸ hj
      · exact absurd hj (hx j hji)
    rw [this]
    exact (isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ hCo j).isClosed_compl
  set K : Fin k → Set X := fun i ↦ Subtype.val '' C i with hK
  have hKc : ∀ i, IsClosed (K i) := fun i ↦
    hFc.isClosedEmbedding_subtypeVal.isClosedMap _ (hCcl i)
  have hKdisj : Pairwise (Disjoint on K) := fun i j hij ↦
    disjoint_image_of_injective Subtype.val_injective (hCdisj hij)
  have hKU : ∀ i, K i ⊆ U i := by
    rintro i _ ⟨y, hy, rfl⟩
    exact hCU i hy
  have hFK : F ⊆ ⋃ i, K i := by
    intro x hx
    have : (⟨x, hx⟩ : F) ∈ ⋃ i, C i := hCc ▸ mem_univ _
    obtain ⟨i, hi⟩ := mem_iUnion.1 this
    exact mem_iUnion.2 ⟨i, ⟨_, hi, rfl⟩⟩
  obtain ⟨O, hOo, hKO, hOdisj⟩ := exists_pairwise_disjoint_open_nhds K hKc hKdisj
  -- the open pieces covering the complement of `F`
  let H : Fin k → Set X := fun i ↦ W i \ ⋃ (j : Fin k) (_ : j < i), closure (W j)
  have hHo : ∀ i, IsOpen (H i) := fun i ↦ (hWo i).sdiff
    (isClosed_iUnion_of_finite fun j ↦ isClosed_iUnion_of_finite fun _ ↦ isClosed_closure)
  have hHU : ∀ i, H i ⊆ U i := fun i x hx ↦ hWU i (subset_closure hx.1)
  have hHdisj : Pairwise (Disjoint on H) := by
    have key : ∀ i j : Fin k, i < j → Disjoint (H i) (H j) := by
      intro i j hij
      refine disjoint_left.2 fun x hxi hxj ↦ hxj.2 ?_
      exact mem_iUnion₂.2 ⟨i, hij, subset_closure hxi.1⟩
    intro i j hij
    rcases lt_or_gt_of_ne hij with h | h
    · exact key i j h
    · exact (key j i h).symm
  have hHcov : ∀ x, x ∉ F → ∃ i, x ∈ H i := by
    intro x hxF
    have hx : x ∈ ⋃ i, S i := hSc ▸ mem_univ x
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 hx
    set T := Finset.univ.filter fun i ↦ x ∈ closure (W i)
    have hT : T.Nonempty := ⟨i₀, by
      simp [T, subset_closure (hSW i₀ (subset_closure hi₀))]⟩
    obtain ⟨i, hiT, hmin⟩ := T.exists_min_image id hT
    have hxi : x ∈ closure (W i) := by simpa [T] using hiT
    refine ⟨i, ?_, ?_⟩
    · by_contra hxW
      exact hxF (mem_iUnion.2 ⟨i, by rw [(hWo i).frontier_eq]; exact ⟨hxi, hxW⟩⟩)
    · simp only [mem_iUnion, not_exists]
      intro j hji hxj
      have := hmin j (by simp only [Finset.mem_filter, Finset.mem_univ, hxj, and_self, T])
      exact absurd hji (not_lt.2 this)
  refine ⟨Fin k ⊕ Fin k, inferInstance, Sum.elim H fun i ↦ O i ∩ U i, ?_, ?_, ?_⟩
  · rintro (i | i)
    · exact ⟨hHo i, i, hHU i⟩
    · exact ⟨(hOo i).inter (hU i), i, inter_subset_right⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases hxF : x ∈ F
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (hFK hxF)
      exact mem_iUnion.2 ⟨Sum.inr i, hKO i hi, hKU i hi⟩
    · obtain ⟨i, hi⟩ := hHcov x hxF
      exact mem_iUnion.2 ⟨Sum.inl i, hi⟩
  · intro x
    have hsplit : {a : Fin k ⊕ Fin k | x ∈ Sum.elim H (fun i ↦ O i ∩ U i) a} =
        Sum.inl '' {i | x ∈ H i} ∪ Sum.inr '' {i | x ∈ O i ∩ U i} := by
      ext (a | a) <;> simp
    rw [hsplit]
    have h1 : (Sum.inl '' {i | x ∈ H i} : Set (Fin k ⊕ Fin k)).ncard ≤ 1 := by
      rw [ncard_image_of_injective _ Sum.inl_injective]
      exact ncard_le_one_of_pairwise_disjoint hHdisj x
    have h2 : (Sum.inr '' {i | x ∈ O i ∩ U i} : Set (Fin k ⊕ Fin k)).ncard ≤ 1 := by
      rw [ncard_image_of_injective _ Sum.inr_injective]
      exact ncard_le_one_of_pairwise_disjoint
        (fun i j hij ↦ (hOdisj hij).mono inter_subset_left inter_subset_left) x
    exact (ncard_union_le _ _).trans (by omega)

end TopologyByExample.OpenProblems.Solutions.TbeOp1242

end
end _Consolidated_003

-- Source: TbeOp1242/InvLimitFamily.lean
section _Consolidated_004

/-!
# Covering dimension of the supremum of a family of topologies

Let `σ i` (`i : ι`, `ι` nonempty) be topologies on a set `X`, and write `σ_S = ⨅ i ∈ S, σ i`
for the supremum (in the usual sense) of the subfamily indexed by `S`. Suppose that every
`σ_s` with `s` finite and nonempty is metrizable of covering dimension at most `n`, that every
`σ_S` with `S` countable and nonempty is normal, and that the supremum `τ = ⨅ i, σ i` of the
whole family is hereditarily Lindelöf. Then `τ` has covering dimension at most `n`
(`coveringDimLe_iInf_family`; the case `n = 1` is `coveringDimLe_one_iInf_family`).

Proof: each member `U` of a finite `τ`-open cover is, around each of its points, a
neighbourhood for some `σ_s` with `s` finite; hereditary Lindelöfness gives countably many
such `s` whose union `S` (enlarged by a fixed index) makes every member of the cover
`σ_S`-open. Enumerating `S` by an increasing sequence of finite sets and applying
`coveringDimLe_iInf_of_antitone` shows that `σ_S` has covering dimension at most `n`, and a
`σ_S`-open refinement is `τ`-open since `τ` is finer than `σ_S`.

This replaces Charalambous's use of his inverse-limit theorem (Proc. Amer. Math. Soc. 58
(1976), Prop. 1) in *Resolving a question of Arkhangel'skiĭ's*, Fund. Math. 192 (2006)
67–76; the argument is our own, not taken from the source.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

universe u v

variable {X : Type u}

/-- A neighbourhood of a point in the supremum of a family of topologies is a neighbourhood
of that point for the supremum of a finite subfamily. -/
theorem exists_finset_mem_interior_of_isOpen_iInf {ι : Type v} (σ : ι → TopologicalSpace X)
    {U : Set X} (hU : IsOpen[⨅ i, σ i] U) {x : X} (hx : x ∈ U) :
    ∃ s : Finset ι, x ∈ @interior X (⨅ i ∈ s, σ i) U := by
  have h : U ∈ @nhds X (⨅ i, σ i) x := @IsOpen.mem_nhds X (⨅ i, σ i) _ _ hU hx
  rw [nhds_iInf, Filter.mem_iInf] at h
  obtain ⟨I, hI, V, hV, rfl⟩ := h
  refine ⟨hI.toFinset, (@mem_interior_iff_mem_nhds X (⨅ i ∈ hI.toFinset, σ i) _ _).2 ?_⟩
  have : Finite I := hI
  rw [nhds_iInf, Filter.iInter_mem]
  intro j
  refine Filter.mem_iInf_of_mem j.val ?_
  rw [nhds_iInf]
  exact Filter.mem_iInf_of_mem (hI.mem_toFinset.2 j.property) (hV j)

/-- **Covering dimension of the supremum of a family of topologies.** If every finite
nonempty subfamily has a metrizable supremum of covering dimension at most `n`, every countable
nonempty subfamily has a normal supremum, and the supremum of the whole family is hereditarily
Lindelöf, then the latter has covering dimension at most `n`. -/
theorem coveringDimLe_iInf_family {n : ℕ} {ι : Type v} [Nonempty ι]
    (σ : ι → TopologicalSpace X)
    (hfin : ∀ s : Finset ι, s.Nonempty → @MetrizableSpace X (⨅ i ∈ s, σ i) ∧
      @OpenProblems.CoveringDimLe n X (⨅ i ∈ s, σ i))
    (hcount : ∀ S : Set ι, S.Countable → S.Nonempty → @NormalSpace X (⨅ i ∈ S, σ i))
    (hL : @HereditarilyLindelofSpace X (⨅ i, σ i)) :
    @OpenProblems.CoveringDimLe n X (⨅ i, σ i) := by
  classical
  intro k U hUo hUcov
  have hloc := fun (i : Fin k) (x : X) (hx : x ∈ U i) ↦
    exists_finset_mem_interior_of_isOpen_iInf σ (hUo i) hx
  choose! s hs using hloc
  -- the local neighbourhoods
  let N : Fin k → X → Set X := fun i x ↦ @interior X (⨅ j ∈ s i x, σ j) (U i)
  have hτs : ∀ s' : Set ι, (⨅ i, σ i) ≤ ⨅ j ∈ s', σ j := fun s' ↦
    le_iInf₂ fun j _ ↦ iInf_le σ j
  have hNo : ∀ i x, IsOpen[⨅ i, σ i] (N i x) := fun i x ↦
    isOpen_of_le (hτs (s i x : Set ι)) (by
      simpa only [Finset.mem_coe] using @isOpen_interior X (⨅ j ∈ s i x, σ j) (U i))
  have hNU : ∀ i x, N i x ⊆ U i := fun i x ↦ @interior_subset X (⨅ j ∈ s i x, σ j) (U i)
  have hlind : ∀ i, ∃ r : Set X, r.Countable ∧ U i ⊆ ⋃ x ∈ r, N i x := by
    intro i
    have hUL := @HereditarilyLindelofSpace.isLindelof X (⨅ i, σ i) hL (U i)
    exact @IsLindelof.elim_countable_subcover X (⨅ i, σ i) (U i) X hUL (N i) (hNo i)
      fun x hx ↦ mem_iUnion.2 ⟨x, hs i x hx⟩
  choose r hrc hrU using hlind
  obtain ⟨i₀⟩ := ‹Nonempty ι›
  let S : Set ι := {i₀} ∪ ⋃ (i : Fin k) (x ∈ r i), (s i x : Set ι)
  have hSc : S.Countable :=
    (countable_singleton i₀).union (countable_iUnion fun i ↦
      (hrc i).biUnion fun x _ ↦ (s i x).finite_toSet.countable)
  have hSne : S.Nonempty := ⟨i₀, Or.inl rfl⟩
  let σS : TopologicalSpace X := ⨅ j ∈ S, σ j
  -- every member of the cover is `σS`-open
  have hUS : ∀ i, IsOpen[σS] (U i) := by
    intro i
    have heq : U i = ⋃ x ∈ r i, N i x :=
      Subset.antisymm (hrU i) (iUnion₂_subset fun x _ ↦ hNU i x)
    rw [heq]
    refine @isOpen_biUnion X X σS (r i) (N i) fun x hx ↦ ?_
    have hle : σS ≤ ⨅ j ∈ s i x, σ j := le_iInf₂ fun j hj ↦
      iInf₂_le j (Or.inr (mem_iUnion.2 ⟨i, mem_iUnion₂.2 ⟨x, hx, Finset.mem_coe.2 hj⟩⟩))
    exact isOpen_of_le hle (@isOpen_interior X (⨅ j ∈ s i x, σ j) (U i))
  -- enumerate `S` by an increasing sequence of nonempty finite sets
  obtain ⟨e, he⟩ := hSc.exists_eq_range hSne
  let sm : ℕ → Finset ι := fun m ↦ (Finset.range (m + 1)).image e
  have hsm_ne : ∀ m, (sm m).Nonempty := fun m ↦ ⟨e 0, Finset.mem_image.2
    ⟨0, Finset.mem_range.2 (Nat.succ_pos m), rfl⟩⟩
  have hsmS : ∀ m j, j ∈ sm m → j ∈ S := fun m j hj ↦ by
    obtain ⟨a, -, rfl⟩ := Finset.mem_image.1 hj
    rw [he]
    exact mem_range_self a
  let t : ℕ → TopologicalSpace X := fun m ↦ ⨅ j ∈ sm m, σ j
  have hmono : ∀ m, t (m + 1) ≤ t m := fun m ↦ le_iInf₂ fun j hj ↦ iInf₂_le j (by
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.1 hj
    exact Finset.mem_image.2 ⟨a, Finset.mem_range.2 (by
      have := Finset.mem_range.1 ha; omega), rfl⟩)
  have heqS : (⨅ m, t m) = σS := by
    refine le_antisymm (le_iInf₂ fun j hj ↦ ?_) (le_iInf fun m ↦ le_iInf₂ fun j hj ↦
      iInf₂_le j (hsmS m j hj))
    rw [he] at hj
    obtain ⟨a, rfl⟩ := hj
    exact (iInf_le t a).trans (iInf₂_le (e a) (Finset.mem_image.2
      ⟨a, Finset.mem_range.2 (Nat.lt_succ_self a), rfl⟩))
  have hnormS : @NormalSpace X (⨅ m, t m) := by
    rw [heqS]
    exact hcount S hSc hSne
  have hdimS : @OpenProblems.CoveringDimLe n X σS := by
    rw [← heqS]
    exact coveringDimLe_iInf_of_antitone t hmono (fun m ↦ (hfin (sm m) (hsm_ne m)).1)
      (fun m ↦ (hfin (sm m) (hsm_ne m)).2) hnormS
  obtain ⟨m, V, hV, hVcov, hord⟩ := hdimS k U hUS hUcov
  exact ⟨m, V, fun j ↦ ⟨isOpen_of_le (hτs S) (hV j).1, (hV j).2⟩, hVcov, hord⟩

/-- **B2.** The case `n = 1` of `coveringDimLe_iInf_family`. -/
theorem coveringDimLe_one_iInf_family {ι : Type v} [Nonempty ι] (σ : ι → TopologicalSpace X)
    (hfin : ∀ s : Finset ι, s.Nonempty → @MetrizableSpace X (⨅ i ∈ s, σ i) ∧
      @OpenProblems.CoveringDimLe 1 X (⨅ i ∈ s, σ i))
    (hcount : ∀ S : Set ι, S.Countable → S.Nonempty → @NormalSpace X (⨅ i ∈ S, σ i))
    (hL : @HereditarilyLindelofSpace X (⨅ i, σ i)) :
    @OpenProblems.CoveringDimLe 1 X (⨅ i, σ i) :=
  coveringDimLe_iInf_family σ hfin hcount hL

end TopologyByExample.OpenProblems.Solutions.TbeOp1242

end
end _Consolidated_004

-- Source: TbeOp1242/LowerPolish.lean
section _Consolidated_005

/-!
# Countable sups are Polish; isolated points; Lemma 5

This file continues the lower-bound part of the formalization of M. G. Charalambous,
*Resolving a question of Arkhangel'skiĭ's*, Fund. Math. 192 (2006) 67–76.

* `isGδ_range_graph`: the graph of a function between metrizable spaces that is continuous
  off a countable set is a `G_δ` (the paper's Lemma 1);
* `polishSpace_tauJ`: for a countable index set `S`, the plane with `tauJ data S` is Polish,
  since `z ↦ (z, (g α z)_{α ∈ S})` embeds it onto such a graph in `ℂ × (S → ℝ)`;
* `exists_isolated_tauJ` (property (β) of Theorem 1 (v)): every countable nonempty
  `tauJ data J`-closed set has an isolated point. It is closed for some `tauJ data S` with `S`
  countable (by the countable reduction), and a countable closed subset of a Polish space is a
  Baire space covered by its singletons;
* `not_largeInductiveDimLe_zero_E` (the paper's Lemma 5): `E α` with the topology of
  `tauJ data univ` does not have `Ind ≤ 0`, by item (v) of Theorem 1 applied to
  `τ' = tauJ data {α}ᶜ`.

The paper derives the Baire property from its Propositions 1 and 2 (the class `GT`); here we
use the graph embedding directly. The arguments are written in our own words.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

/-! ### Lemma 1: graphs of almost continuous functions -/

/-- **Lemma 1.** The graph of a function that is continuous at every point outside a countable
set is a `G_δ`, provided the product is perfectly normal, `X` is `T₁` and `Y` is Hausdorff. -/
theorem isGδ_range_graph {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T1Space X]
    [T2Space Y] [PerfectlyNormalSpace (X × Y)] (f : X → Y) {A : Set X} (hA : A.Countable)
    (hf : ∀ x ∉ A, ContinuousAt f x) : IsGδ (range fun x ↦ (x, f x)) := by
  have heq : range (fun x ↦ (x, f x)) =
      closure (range fun x ↦ (x, f x)) ∩ ⋂ a ∈ A, ({a} ×ˢ {f a}ᶜ)ᶜ := by
    refine Subset.antisymm (fun p hp ↦ ⟨subset_closure hp, ?_⟩) ?_
    · obtain ⟨x, rfl⟩ := hp
      refine mem_iInter₂.2 fun a _ ↦ ?_
      rintro ⟨hxa, hfa⟩
      exact hfa (by simp only [mem_singleton_iff] at hxa ⊢; rw [hxa])
    · rintro ⟨x, y⟩ ⟨hcl, hA'⟩
      refine ⟨x, ?_⟩
      simp only [Prod.mk.injEq, true_and]
      by_cases hxA : x ∈ A
      · by_contra hne
        exact mem_iInter₂.1 hA' x hxA ⟨rfl, fun h ↦ hne h.symm⟩
      · by_contra hne
        obtain ⟨u, v, hu, hv, hfu, hyv, huv⟩ := t2_separation hne
        have hnhds : (f ⁻¹' u) ×ˢ v ∈ 𝓝 (x, y) :=
          prod_mem_nhds ((hf x hxA).preimage_mem_nhds (hu.mem_nhds hfu)) (hv.mem_nhds hyv)
        obtain ⟨_, ⟨h1, h2⟩, ⟨z, rfl⟩⟩ := mem_closure_iff_nhds.1 hcl _ hnhds
        exact disjoint_left.1 huv h1 h2
  rw [heq]
  refine isClosed_closure.isGδ.inter (IsGδ.biInter hA fun a _ ↦ ?_)
  have : ({a} ×ˢ {f a}ᶜ : Set (X × Y))ᶜ = ({a}ᶜ ×ˢ univ) ∪ (univ ×ˢ {f a}) := by
    ext ⟨x, y⟩
    simp only [mem_compl_iff, mem_prod, mem_singleton_iff, mem_union, mem_univ, and_true,
      true_and, not_and, not_not]
    tauto
  rw [this]
  exact (isClosed_singleton.isOpen_compl.prod isOpen_univ).isGδ.union
    (isClosed_univ.prod isClosed_singleton).isGδ

variable {ι : Type} {K : ι → Set ℂ} {C : Set ℂ} {a : ι → ℕ → ℕ}
variable (data : ∀ α, ThmOneData (K α) C (a α))

/-! ### Countable sups are Polish -/

/-- The graph map of the functions `g α`, `α ∈ S`. -/
def graphMap (S : Set ι) (z : ℂ) : ℂ × (S → ℝ) := (z, fun α ↦ (data α.val).g z)

/-- The topology `tauJ data S` is induced by the graph map. -/
theorem tauJ_eq_induced_graphMap (S : Set ι) :
    tauJ data S = TopologicalSpace.induced (graphMap data S) inferInstance := by
  have hR : TopologicalSpace.induced (graphMap data S) inferInstance =
      (inferInstance : TopologicalSpace ℂ) ⊓
        ⨅ α : S, TopologicalSpace.induced (data α.val).g inferInstance := by
    change TopologicalSpace.induced (graphMap data S)
      (TopologicalSpace.induced Prod.fst inferInstance ⊓
        TopologicalSpace.induced Prod.snd (⨅ α : S,
          TopologicalSpace.induced (fun h : S → ℝ ↦ h α) inferInstance)) = _
    rw [induced_inf, induced_compose, induced_compose, induced_iInf]
    simp_rw [induced_compose]
    rw [show Prod.fst ∘ graphMap data S = id from rfl, induced_id]
    rfl
  rw [hR]
  refine le_antisymm (le_inf (tauJ_le data S) (le_iInf fun α ↦ ?_)) (le_inf inf_le_left
    (le_iInf₂ fun α hα ↦ le_inf inf_le_left (inf_le_right.trans
      (iInf_le (fun β : S ↦ TopologicalSpace.induced (data β.val).g inferInstance) ⟨α, hα⟩))))
  exact (tauJ_le_sigma data α.property).trans inf_le_right

/-- **Countable sups are Polish.** For countable `S`, the plane with `tauJ data S` is a Polish
space. -/
theorem polishSpace_tauJ {S : Set ι} (hS : S.Countable) : PolishSpace (TauSp data S) := by
  have : Countable S := hS.to_subtype
  let e : TauSp data S → ℂ × (S → ℝ) := graphMap data S
  have he : IsEmbedding e := by
    refine ⟨⟨tauJ_eq_induced_graphMap data S⟩, fun z w h ↦ ?_⟩
    exact congrArg Prod.fst h
  have hG : IsGδ (range e) := by
    refine isGδ_range_graph (fun z (α : S) ↦ (data α.val).g z)
      (hS.biUnion fun α _ ↦ (data α).D_countable) fun z hz ↦ ?_
    refine continuousAt_pi.2 fun α ↦ (data α.val).g_contAt z fun h ↦ hz ?_
    exact mem_iUnion₂.2 ⟨α.val, α.property, h⟩
  have : PolishSpace (range e) := hG.polishSpace
  exact he.toHomeomorph.isClosedEmbedding.polishSpace

/-! ### Property (β) -/

/-- In a Polish space every countable nonempty closed set has an isolated point. -/
theorem exists_isolated_of_polish {X : Type*} [TopologicalSpace X] [PolishSpace X] {F : Set X}
    (hFc : F.Countable) (hne : F.Nonempty) (hcl : IsClosed F) :
    ∃ x ∈ F, ∃ U : Set X, IsOpen U ∧ U ∩ F = {x} := by
  have : PolishSpace F := hcl.polishSpace
  have : Countable F := hFc.to_subtype
  have : Nonempty F := hne.to_subtype
  obtain ⟨x, hx⟩ := nonempty_interior_of_iUnion_of_closed (f := fun x : F ↦ ({x} : Set F))
    (fun _ ↦ isClosed_singleton) (iUnion_of_singleton F)
  have hint : interior ({x} : Set F) = {x} :=
    Subset.antisymm interior_subset (singleton_subset_iff.2 (by
      obtain ⟨y, hy⟩ := hx
      rwa [mem_singleton_iff.1 (interior_subset hy)] at hy))
  have hopen : IsOpen ({x} : Set F) := hint ▸ isOpen_interior
  obtain ⟨U, hU, hUx⟩ := isOpen_induced_iff.1 hopen
  refine ⟨x.val, x.property, U, hU, Subset.antisymm ?_ ?_⟩
  · rintro z ⟨hzU, hzF⟩
    have : (⟨z, hzF⟩ : F) ∈ ({x} : Set F) := hUx ▸ hzU
    rw [mem_singleton_iff] at this ⊢
    exact congrArg Subtype.val this
  · rintro z rfl
    have : x ∈ Subtype.val ⁻¹' U := hUx ▸ mem_singleton x
    exact ⟨this, x.property⟩

/-- **L3 (β).** Every countable nonempty `tauJ data J`-closed set has an isolated point. -/
theorem exists_isolated_tauJ {J : Set ι} {F : Set ℂ} (hFc : F.Countable) (hne : F.Nonempty)
    (hcl : IsClosed[tauJ data J] F) :
    ∃ x ∈ F, ∃ U : Set ℂ, IsOpen[tauJ data J] U ∧ U ∩ F = {x} := by
  obtain ⟨S, hSJ, hSc, hSo⟩ := exists_countable_isOpen_tauJ data
    (@IsClosed.isOpen_compl ℂ (tauJ data J) _ hcl)
  have := polishSpace_tauJ data hSc
  have hclS : IsClosed (X := TauSp data S) F := ⟨hSo⟩
  obtain ⟨x, hxF, U, hU, hUF⟩ := exists_isolated_of_polish (X := TauSp data S) hFc hne hclS
  exact ⟨x, hxF, U, isOpen_tauJ_mono data hSJ hU, hUF⟩

/-! ### Lemma 5 -/

/-- **L6 (Lemma 5).** `E α`, with the subspace topology of `tauJ data univ`, does not have
large inductive dimension `0`. -/
theorem not_largeInductiveDimLe_zero_E (hF : FamilyHyp K a) (α : ι) :
    ¬ @LargeInductiveDimLe 0 (data α).E
      (@instTopologicalSpaceSubtype ℂ (· ∈ (data α).E) (tauJ data univ)) := by
  have h := (data α).essential (tauJ data {α}ᶜ)
    (tauJ_le data _)
    (completelyNormalSpace_tauJ_prod data _) (fun x hx ↦ tendsto_seq_tauJ_compl data hF hx)
    (fun S hSc hne hcl ↦ exists_isolated_tauJ data hSc hne hcl)
  rwa [← tauJ_univ_eq] at h

end TopologyByExample.OpenProblems.Solutions.TbeOp1242

end
end _Consolidated_005

-- Source: TbeOp1242/UpperLocal.lean
section _Consolidated_006

/-!
# Local structure of the topologies `tauJ data J` (for the upper bounds)

For the topology `tauJ data J` of Charalambous's construction (M. G. Charalambous, *Resolving a
question of Arkhangel'skiĭ's*, Fund. Math. 192 (2006) 67–76, Section 4) we record:

* the neighbourhood filter of `tauJ data J` at a point;
* at a point where every `g α` (`α ∈ J`) is continuous within a set `S`, the trace of the
  neighbourhood filter on `S` is the euclidean one; in particular the topology is euclidean
  near points outside `⋃ α ∈ J, D α`, and along rational circles at points of `P \ Q`;
* a subset on which these traces agree carries the euclidean subspace topology, and a space
  embedded in such a subset of a zero-dimensional set is zero-dimensional;
* `tauJ data J` is regular and `T₁`, and `(ℂ, tauJ data J)` and its subspace `A` are cosmic
  (cosmicity is taken from `LowerLocal`).

These are the special cases of the local structure needed for the upper bounds. They were
written independently of the lower-bound file `LowerLocal`, which proves the neighbourhood
formula and the regularity of `tauJ data J` again in its own form; only the cosmicity proof is
shared.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242.Upper

variable {ι : Type} {K : ι → Set ℂ} {C : Set ℂ} {a : ι → ℕ → ℕ}

/-- The euclidean topology of `ℂ`, named so that it can be referred to when another topology on
`ℂ` is in the local context. -/
abbrev euclid : TopologicalSpace ℂ := inferInstance

/-- `tauJ data J` is finer than the euclidean topology. -/
theorem tauJ_le (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι) :
    tauJ data J ≤ (inferInstance : TopologicalSpace ℂ) :=
  inf_le_left

/-- The neighbourhood filter of `tauJ data J`. -/
theorem nhds_tauJ (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι) (x : ℂ) :
    @nhds ℂ (tauJ data J) x =
      𝓝 x ⊓ ⨅ α ∈ J, (𝓝 x ⊓ comap (data α).g (𝓝 ((data α).g x))) := by
  simp only [nhds_inf, nhds_iInf, nhds_induced]

/-- If every `g α`, `α ∈ J`, is continuous at `x` within `S`, the traces on `S` of the
neighbourhood filters of `tauJ data J` and of the euclidean topology at `x` agree. -/
theorem nhds_tauJ_inf_principal (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι) {x : ℂ}
    {S : Set ℂ} (h : ∀ α ∈ J, ContinuousWithinAt (data α).g S x) :
    @nhds ℂ (tauJ data J) x ⊓ 𝓟 S = 𝓝 x ⊓ 𝓟 S := by
  refine le_antisymm (inf_le_inf_right _ (nhds_mono (tauJ_le data J))) (le_inf ?_ inf_le_right)
  rw [nhds_tauJ]
  refine le_inf inf_le_left (le_iInf₂ fun α hα ↦ le_inf inf_le_left ?_)
  exact tendsto_iff_comap.1 (h α hα)

/-- At a point outside `⋃ α ∈ J, D α`, `tauJ data J` has the euclidean neighbourhoods. -/
theorem nhds_tauJ_of_notMem (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι) {x : ℂ}
    (hx : ∀ α ∈ J, x ∉ (data α).D) : @nhds ℂ (tauJ data J) x = 𝓝 x := by
  have := nhds_tauJ_inf_principal data J (S := univ) fun α hα ↦
    ((data α).g_contAt x (hx α hα)).continuousWithinAt
  simpa only [principal_univ, inf_top_eq] using this

/-- At a point of `P \ Q` on the rational circle `c`, `tauJ data J` and the euclidean topology
have the same trace on that circle. -/
theorem nhds_tauJ_inf_ratCircle (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι) {x : ℂ}
    (hx : x ∈ P \ Q) {c : RatCircleIdx} (hc : x ∈ ratCircle c) :
    @nhds ℂ (tauJ data J) x ⊓ 𝓟 (ratCircle c) = 𝓝 x ⊓ 𝓟 (ratCircle c) :=
  nhds_tauJ_inf_principal data J fun α _ ↦ (data α).g_circle x hx c hc

/-- If two topologies on `ℂ` have the same traces on `W` at every point of `W`, they induce the
same topology on `W`. -/
theorem induced_val_eq_of_nhds {t : TopologicalSpace ℂ} {W : Set ℂ}
    (h : ∀ w ∈ W, @nhds ℂ t w ⊓ 𝓟 W = @nhds ℂ euclid w ⊓ 𝓟 W) :
    TopologicalSpace.induced ((↑) : W → ℂ) t = @instTopologicalSpaceSubtype ℂ (· ∈ W) euclid := by
  have key : ∀ F : Filter ℂ, comap ((↑) : W → ℂ) (F ⊓ 𝓟 W) = comap (↑) F := fun F ↦ by
    simpa only [Subtype.range_coe] using comap_inf_principal_range (m := ((↑) : W → ℂ)) (g := F)
  refine TopologicalSpace.ext_nhds fun w ↦ ?_
  rw [nhds_induced, nhds_induced (T := euclid), ← key, h _ w.property, key]

/-- If the traces agree on `W'` at `w`, they agree on any `W ⊆ W'` at `w`. -/
theorem nhds_inf_principal_of_subset {t : TopologicalSpace ℂ} {W W' : Set ℂ} (hW : W ⊆ W')
    {w : ℂ} (h : @nhds ℂ t w ⊓ 𝓟 W' = @nhds ℂ euclid w ⊓ 𝓟 W') :
    @nhds ℂ t w ⊓ 𝓟 W = @nhds ℂ euclid w ⊓ 𝓟 W := by
  rw [← inf_eq_right.2 (principal_mono.2 hW), ← inf_assoc, ← inf_assoc, h]

/-- The traces agree on a subset of a set on which they agree. -/
theorem nhds_inf_principal_mono {t : TopologicalSpace ℂ} {W W' : Set ℂ} (hW : W ⊆ W')
    (h : ∀ w ∈ W', @nhds ℂ t w ⊓ 𝓟 W' = @nhds ℂ euclid w ⊓ 𝓟 W') :
    ∀ w ∈ W, @nhds ℂ t w ⊓ 𝓟 W = @nhds ℂ euclid w ⊓ 𝓟 W := fun w hw ↦
  nhds_inf_principal_of_subset hW (h w (hW hw))

/-- A subset of a zero-dimensional subspace is zero-dimensional. -/
theorem zeroDimensionalSpace_of_subset {X : Type*} [TopologicalSpace X] {W W' : Set X}
    (hW : W ⊆ W') [ZeroDimensionalSpace W'] : ZeroDimensionalSpace W :=
  (IsEmbedding.inclusion hW).isInducing.hasSmallInductiveDimensionLT ‹_›

/-- **Zero-dimensionality transfer.** Let `f : T → ℂ` be an inducing map for a topology `t` on
`ℂ`, with values in a zero-dimensional (euclidean) subspace `W` on which `t` and the euclidean
topology have the same traces. Then `T` is zero-dimensional. -/
theorem zeroDimensionalSpace_of_isInducing {t : TopologicalSpace ℂ} {T : Type*}
    [TopologicalSpace T] {f : T → ℂ} (hf : @IsInducing T ℂ _ t f) {W : Set ℂ}
    (hfW : ∀ y, f y ∈ W) (h : ∀ w ∈ W, @nhds ℂ t w ⊓ 𝓟 W = @nhds ℂ euclid w ⊓ 𝓟 W)
    (hW : @ZeroDimensionalSpace W (@instTopologicalSpaceSubtype ℂ (· ∈ W) euclid)) :
    ZeroDimensionalSpace T := by
  let _ : TopologicalSpace W := @instTopologicalSpaceSubtype ℂ (· ∈ W) euclid
  let f' : T → W := fun y ↦ ⟨f y, hfW y⟩
  have hf' : IsInducing f' := by
    refine (isInducing_iff _).2 ?_
    change _ = induced f' (induced ((↑) : W → ℂ) euclid)
    rw [hf.eq_induced, show induced ((↑) : W → ℂ) euclid = induced (↑) t from
      (induced_val_eq_of_nhds h).symm, induced_compose]
    rfl
  exact hf'.hasSmallInductiveDimensionLT hW

/-- Composition of an inducing map into `(ℂ, t)` with an inducing map. -/
theorem isInducing_comp_of {t : TopologicalSpace ℂ} {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {g : Y → ℂ} {f : X → Y} (hg : @IsInducing Y ℂ _ t g)
    (hf : IsInducing f) : @IsInducing X ℂ _ t (g ∘ f) :=
  hg.comp hf

/-- The preimage of a euclidean closed set under an inducing (hence continuous) map into
`(ℂ, t)`, for a topology `t` finer than the euclidean one, is closed. -/
theorem isClosed_preimage_of_le {t : TopologicalSpace ℂ} (ht : t ≤ euclid) {X : Type*}
    [TopologicalSpace X] {f : X → ℂ} (hf : @IsInducing X ℂ _ t f) {s : Set ℂ}
    (hs : @IsClosed ℂ euclid s) : IsClosed (f ⁻¹' s) :=
  (hs.mono ht).preimage hf.continuous

/-- The graph topology of a function is regular. -/
theorem regularSpace_graphTop (g : ℂ → ℝ) : @RegularSpace ℂ (graphTop g) :=
  RegularSpace.inf inferInstance (regularSpace_induced g)

/-- `tauJ data J` is regular. -/
theorem regularSpace_tauJ (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι) :
    @RegularSpace ℂ (tauJ data J) :=
  RegularSpace.inf inferInstance
    (regularSpace_iInf fun _ ↦ regularSpace_iInf fun _ ↦ regularSpace_graphTop _)

/-- `tauJ data J` is `T₁`. -/
theorem t1Space_tauJ (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι) :
    @T1Space ℂ (tauJ data J) :=
  t1Space_antitone (tauJ_le data J) inferInstance

/-- The traces of `tauJ data J` and of the euclidean topology agree on `Pᶜ`. -/
theorem nhds_tauJ_compl_P (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι) :
    ∀ w ∈ (Pᶜ : Set ℂ), @nhds ℂ (tauJ data J) w ⊓ 𝓟 Pᶜ = 𝓝 w ⊓ 𝓟 Pᶜ := fun w hw ↦ by
  rw [nhds_tauJ_of_notMem data J fun α _ hwD ↦ hw ((data α).D_subset hwD).2]

/-- The traces of `tauJ data J` and of the euclidean topology agree on `ratCircle c \ Q`. -/
theorem nhds_tauJ_ratCircle_diff_Q (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι)
    (c : RatCircleIdx) :
    ∀ w ∈ ratCircle c \ Q, @nhds ℂ (tauJ data J) w ⊓ 𝓟 (ratCircle c \ Q) =
      𝓝 w ⊓ 𝓟 (ratCircle c \ Q) := fun _ hw ↦
  nhds_inf_principal_of_subset sdiff_subset
    (nhds_tauJ_inf_ratCircle data J ⟨ratCircle_subset_P c hw.1, hw.2⟩ hw.1)

/-- The traces of `tauJ data J` and of the euclidean topology agree on any set missing every
`D α`, `α ∈ J`. -/
theorem nhds_tauJ_of_forall_notMem (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι)
    {W : Set ℂ} (hW : ∀ w ∈ W, ∀ α ∈ J, w ∉ (data α).D) :
    ∀ w ∈ W, @nhds ℂ (tauJ data J) w ⊓ 𝓟 W = @nhds ℂ euclid w ⊓ 𝓟 W := fun w hw ↦ by
  rw [nhds_tauJ_of_notMem data J (hW w hw)]

/-- `(ℂ, tauJ data J)` is cosmic (proved in `LowerLocal` as `isCosmicSpace_tauJ`; restated
here with the explicit topology). -/
theorem isCosmicSpace_tauJ (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι) :
    @IsCosmicSpace ℂ (tauJ data J) :=
  TbeOp1242.isCosmicSpace_tauJ data J

/-- The subspace `A` of `(ℂ, tauJ data J)` is cosmic. -/
theorem isCosmicSpace_A (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι) :
    @IsCosmicSpace {z : ℂ // z ∈ A} (@instTopologicalSpaceSubtype ℂ (· ∈ A) (tauJ data J)) :=
  @isCosmicSpace_subspace ℂ (tauJ data J) (isCosmicSpace_tauJ data J) A

end TopologyByExample.OpenProblems.Solutions.TbeOp1242.Upper

end
end _Consolidated_006

-- Source: TbeOp1242/ThmOne.lean
section _Consolidated_007

/-!
# Charalambous's Theorem 1

Theorem 1 of M. G. Charalambous, *Resolving a question of Arkhangel'skiĭ's*, Fund. Math. 192
(2006) 67–76 (pp. 71–74): for a proper continuum `K` in the plane, a countable set `C` disjoint
from the union `P` of the rational circles, and the annulus systems `ann a x` attached to a
strictly increasing sequence `a` of positive integers, there is the data `ThmOneData K C a`: a
countable set `D ⊆ K ∩ P` whose closure `E` is a compact zero-dimensional subset of `K` missing
`C`, and a function `g : ℂ → [0, 1]` continuous off `D`, continuous at points of `P ∖ Q` along
their rational circle, continuous at each `x ∈ D` outside the annuli around `x`, with attached
sequences in the annuli, such that `E` with the topology generated by `g` and any topology `τ'`
satisfying the hypotheses of item (v) is not of large inductive dimension `0` (`thmOne`).

The proof assembles the parts: Remarks 1–2 (`ThmOne/Remarks.lean`) give the admissible points
and the child step; `ThmOne/Construction.lean` builds the tree of discs; `ThmOne/Scheme.lean`
and `ThmOne/Function.lean` give `E` and `g`; `ThmOne/Essential.lean` proves item (v). The
paper's topology `σ(K, A)` is `graphTop g`, and its items (i)–(iv) appear here as the fields
`g_contAt`, `g_circle`, `seq_mem` and `g_outside`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

/-- **Charalambous's Theorem 1.** -/
theorem thmOne (K C : Set ℂ) (hK : IsCompact K) (hKc : IsConnected K) (hKn : K.Nontrivial)
    (hC : C.Countable) (hCP : Disjoint C P) (a : ℕ → ℕ) (ha : StrictMono a) (ha0 : 1 ≤ a 0) :
    Nonempty (ThmOneData K C a) := by
  obtain ⟨Good, ⟨x₀, hx₀⟩, hGmem, hGstep⟩ := exists_good K hK hKc hKn a ha ha0
  obtain ⟨e, he⟩ := countable_iff_exists_subset_range.1 hC
  let GS : GoodSystem K C a :=
    { Good := Good, root := x₀, root_good := hx₀, good_mem := hGmem, step := hGstep, e := e,
      C_subset := he, C_disjoint := hCP, a_mono := ha, a_pos := ha0 }
  let T := GS.toDiscTree
  obtain ⟨g, hg01, hgc, hgF, hgT⟩ := T.exists_g
  have hgd : ∀ t, g (T.d t) = mid t := fun t => hgF t _ (T.d_mem_F t)
  have hconst : ∀ t (S : Set ℂ), S ∩ ball (T.d t) (T.ρ t / 2) ⊆ T.F t →
      ContinuousWithinAt g S (T.d t) := by
    intro t S hS
    have hev : g =ᶠ[𝓝[S] T.d t] fun _ => mid t := by
      filter_upwards [self_mem_nhdsWithin,
        mem_nhdsWithin_of_mem_nhds (ball_mem_nhds (T.d t) (half_pos (T.ρ_pos t)))] with z h1 h2
      exact hgF t z (hS ⟨h1, h2⟩)
    exact (continuousWithinAt_const (b := mid t)).congr_of_eventuallyEq hev (hgd t)
  refine ⟨{
    D := range T.d
    E := T.E
    g := g
    seq := fun z n => T.d (n :: T.idx z)
    off := fun z => T.off (T.idx z)
    D_countable := countable_range _
    D_subset := range_subset_iff.2 T.d_mem
    D_subset_E := T.range_d_subset_E
    E_compact := T.isCompact_E
    E_subset := T.E_subset hK.isClosed
    E_disjoint := T.disjoint_E hCP
    E_zeroDim := T.zeroDimensionalSpace_E
    g_mem := hg01
    g_contAt := hgc
    g_circle := ?_
    seq_mem := ?_
    g_outside := ?_
    essential := ?_ }⟩
  · intro x hx c hxc
    by_cases hxd : x ∈ range T.d
    · obtain ⟨t, rfl⟩ := hxd
      exact hconst t _ (T.ratCircle_inter_ball_subset_F t hx.2 c hxc)
    · exact (hgc x hxd).continuousWithinAt
  · rintro _ ⟨t, rfl⟩ n
    simp only [T.idx_d]
    exact ⟨⟨_, rfl⟩, T.child_ann t n (mem_closedBall_self (T.ρ_pos _).le)⟩
  · rintro _ ⟨t, rfl⟩
    exact hconst t _ (by
      rw [inter_comm]
      exact T.ball_diff_ann_subset_F t)
  · intro τ' hτ hCN hα hβ
    have hle : @instTopologicalSpaceProd ℂ ℝ τ' _ ≤ @instTopologicalSpaceProd ℂ ℝ euclTop _ :=
      inf_le_inf (induced_mono hτ) le_rfl
    refine @not_largeInductiveDimLe_zero ℂ τ' hCN (range T.d) T.E g T.Tseg
      (fun z => lft (T.idx z)) (fun z => rgt (T.idx z)) (fun z n => T.d (n :: T.idx z))
      (countable_range _) T.range_d_subset_E (T.isClosed_Tseg.mono hle) T.Tseg_subset
      ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ hα hβ (T.d []) ⟨[], rfl⟩ ?_
    · intro p hp
      by_cases h : p.1 ∈ range T.d
      · exact Or.inl h
      · exact Or.inr ⟨T.fst_mem_E_of_mem_Tseg hp, hgT p hp h⟩
    · rintro _ ⟨t, rfl⟩
      simpa only [T.idx_d] using T.seg_subset_Tseg t
    · rintro _ ⟨t, rfl⟩
      simpa only [T.idx_d, hgd] using lft_le_mid t
    · rintro _ ⟨t, rfl⟩
      simpa only [hgd, T.idx_d] using mid_le_rgt t
    · rintro _ ⟨t, rfl⟩ n
      exact ⟨_, rfl⟩
    · rintro _ ⟨t, rfl⟩ n h
      have := congrArg List.length (T.d_injective (by simpa only [T.idx_d] using h))
      simp only [List.length_cons, Nat.add_eq_left, one_ne_zero] at this
    · rintro _ ⟨t, rfl⟩ n
      have hn : Even (2 * n) := even_two_mul n
      simp only [T.idx_d, hgd]
      exact ⟨lft_cons_even hn t, rgt_cons_even hn t⟩
    · rintro _ ⟨t, rfl⟩ n
      have hn : ¬ Even (2 * n + 1) := Nat.not_even_iff_odd.2 (odd_two_mul_add_one n)
      simp only [T.idx_d, hgd]
      exact ⟨lft_cons_odd hn t, rgt_cons_odd hn t⟩
    · simpa only [hgd, T.idx_d] using mid_lt_rgt []

end TopologyByExample.OpenProblems.Solutions.TbeOp1242

end
end _Consolidated_007

-- Source: TbeOp1242/LowerProp3.lean
section _Consolidated_008

/-!
# Charalambous's space and its lower bounds

We define `CSpace data`: the set `A = ℂ \ Cgrid` with the subspace topology of
`tauJ data univ`, the space of M. G. Charalambous, *Resolving a question of Arkhangel'skiĭ's*,
Fund. Math. 192 (2006) 67–76, Section 4, and prove its lower bounds:

* `false_of_partition` (general form of the paper's Proposition 3): there are no disjoint open
  sets `U₁ ⊇ A ∩ B(c, r₁)` and `U₂ ⊇ A \ B̄(c, r₂)` whose complement is zero-dimensional;
* `not_largeInductiveDimLe_one`, `not_smallInductiveDimLe_one`, `not_coveringDimLe_zero`;
* `isCosmicSpace_CSpace`.

Proof of `false_of_partition` (following the paper): let `V i` be the complement of the
`tauJ`-closure of `A \ U i`, a `tauJ`-open set with trace `U i` on `A`. The euclidean interiors of
`V 1` and `V 2` are disjoint, since their intersection is a euclidean open subset of the
countable set `Cgrid`. Their complement `M` is a compact partition between two concentric
circles, so it contains a proper continuum, which is some `K α`. Now `M ∩ A` lies in the union
of the complement of `U 1 ∪ U 2` and the countable set of points of `V i` outside its interior
(the countable reduction), which is zero-dimensional by the countable sum theorem; hence so is
`E α ⊆ M ∩ A`, and being Lindelöf it has `Ind ≤ 0`, contradicting Lemma 5. The step "`M`
contains a proper continuum" is proved in `PlanePartition` by our own argument, without
Janiszewski's theorem. For `ind`, we work at a point of `A \ P`, where the neighbourhoods are
euclidean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Metric
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

/-- A subspace of a zero-dimensional space is zero-dimensional. -/
theorem zeroDimensionalSpace_subtype {X : Type*} [TopologicalSpace X] [ZeroDimensionalSpace X]
    (s : Set X) : ZeroDimensionalSpace s := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis ?_
    (IsInducing.subtypeVal.isTopologicalBasis isTopologicalBasis_isClopen)
  rintro _ ⟨u, hu, rfl⟩
  exact hu.preimage continuous_subtypeVal

/-- A countable subset of the plane has empty interior. -/
theorem interior_eq_empty_of_countable {s : Set ℂ} (hs : s.Countable) : interior s = ∅ :=
  interior_eq_empty_iff_dense_compl.2 (hs.dense_compl ℂ)

/-- There is a point of `A` off all rational circles. -/
theorem exists_mem_A_notMem_P : ∃ x, x ∈ A ∧ x ∉ P := by
  let f : RatCircleIdx ⊕ (ℚ × ℚ) → Set ℂ := fun i ↦ match i with
    | .inl c => ratCircle c
    | .inr pq => {((x₀ + pq.1 : ℝ) : ℂ) + ((y₀ + pq.2 : ℝ) : ℂ) * Complex.I}
  have hcl : ∀ i, IsClosed (f i) := by
    rintro (c | pq)
    · exact isClosed_sphere
    · exact isClosed_singleton
  have hne : (⋃ i, f i) ≠ univ := by
    intro h
    obtain ⟨i, hi⟩ := nonempty_interior_of_iUnion_of_closed hcl h
    rcases i with c | pq
    · have : interior (ratCircle c) = ∅ := interior_sphere _ c.radius_pos.ne'
      exact hi.ne_empty this
    · exact hi.ne_empty (interior_singleton _)
  obtain ⟨z, hz⟩ := (ne_univ_iff_exists_notMem _).1 hne
  refine ⟨z, fun hzC ↦ ?_, fun hzP ↦ ?_⟩
  · obtain ⟨p, q, rfl⟩ := eq_gridPt_of_mem_Cgrid hzC
    exact hz (mem_iUnion.2 ⟨.inr (p, q), rfl⟩)
  · obtain ⟨c, hc⟩ := mem_iUnion.1 hzP
    exact hz (mem_iUnion.2 ⟨.inl c, hc⟩)

variable {ι : Type} {K : ι → Set ℂ} {a : ι → ℕ → ℕ}

/-- **Charalambous's space**: the set `A = ℂ \ Cgrid` with the subspace topology of
`tauJ data univ`. -/
abbrev CSpace (data : ∀ α, ThmOneData (K α) Cgrid (a α)) : Type :=
  {z : TauSp data univ // z ∈ A}

variable (data : ∀ α, ThmOneData (K α) Cgrid (a α))

/-- The point of the plane underlying a point of `CSpace data`. -/
def CSpace.toC (z : CSpace data) : ℂ := z.val

/-- The identity map from `TauSp data J` to the euclidean plane. -/
def TauSp.toC {J : Set ι} (z : TauSp data J) : ℂ := z

/-- The identity map from `TauSp data J` to the euclidean plane is continuous. -/
theorem continuous_TauSp_toC (J : Set ι) : Continuous (TauSp.toC data (J := J)) :=
  continuous_def.2 fun s hs ↦ TopologicalSpace.le_def.1 (tauJ_le data J) s hs

/-- The underlying point depends continuously (for the euclidean topology) on a point of
`CSpace data`. -/
theorem continuous_CSpace_toC : Continuous (CSpace.toC data) :=
  (continuous_TauSp_toC data univ).comp continuous_subtypeVal

/-- **`CSpace data` is cosmic.** -/
theorem isCosmicSpace_CSpace : IsCosmicSpace (CSpace data) :=
  isCosmicSpace_subspace (isCosmicSpace_tauJ data univ) _

/-- The largest `tauJ data univ`-open subset of the plane whose trace on `A` is `U` (for open
`U`): the complement of the closure of `A \ U`. -/
def Vset (U : Set (CSpace data)) : Set ℂ :=
  (@closure (TauSp data univ) _ (A \ Subtype.val '' U))ᶜ

/-- `Vset data U` is `tauJ data univ`-open. -/
theorem isOpen_Vset (U : Set (CSpace data)) : IsOpen[tauJ data univ] (Vset data U) :=
  (@isClosed_closure (TauSp data univ) _ _).isOpen_compl

/-- Points of an open `U` lie in `Vset data U`. -/
theorem mem_Vset_of_mem {U : Set (CSpace data)} (hU : IsOpen U) {z : CSpace data} (hz : z ∈ U) :
    CSpace.toC data z ∈ Vset data U := by
  intro hcl
  obtain ⟨O, hO, hOU⟩ := isOpen_induced_iff.1 hU
  have hzO : z.val ∈ O := by
    have : z ∈ Subtype.val ⁻¹' O := hOU ▸ hz
    exact this
  obtain ⟨w, hwO, hwA, hwU⟩ := (@mem_closure_iff (TauSp data univ) _ _ _).1 hcl O hO hzO
  apply hwU
  refine ⟨⟨w, hwA⟩, ?_, rfl⟩
  rw [← hOU]
  exact hwO

/-- Points of `A` in `Vset data U` lie in `U`. -/
theorem mem_of_mem_Vset {U : Set (CSpace data)} {z : CSpace data}
    (hz : CSpace.toC data z ∈ Vset data U) : z ∈ U := by
  by_contra hzU
  refine hz (@subset_closure (TauSp data univ) _ _ _ ⟨z.property, ?_⟩)
  rintro ⟨w, hw, hwz⟩
  exact hzU (Subtype.val_injective hwz ▸ hw)

/-- A euclidean open set whose trace on `A` lies in `U` lies in `Vset data U`. -/
theorem subset_Vset {U : Set (CSpace data)} {G : Set ℂ} (hG : IsOpen G)
    (hGU : ∀ z : CSpace data, CSpace.toC data z ∈ G → z ∈ U) : G ⊆ Vset data U := by
  intro z hzG hcl
  obtain ⟨w, hwG, hwA, hwU⟩ := (@mem_closure_iff (TauSp data univ) _ _ _).1 hcl G
    (isOpen_tauJ_of_isOpen data univ hG) hzG
  exact hwU ⟨⟨w, hwA⟩, hGU ⟨w, hwA⟩ hwG, rfl⟩

/-- **L7 (Proposition 3, general form).** There are no disjoint open sets `U₁ ⊇ A ∩ B(c, r₁)`
and `U₂ ⊇ A \ B̄(c, r₂)` of `CSpace data` whose complement is zero-dimensional. -/
theorem false_of_partition (hF : FamilyHyp K a) {c : ℂ} {r₁ r₂ : ℝ} (hr₁ : 0 < r₁)
    (hr : r₁ < r₂) {U₁ U₂ : Set (CSpace data)} (hU₁ : IsOpen U₁) (hU₂ : IsOpen U₂)
    (hdisj : Disjoint U₁ U₂) (h₁ : {z | CSpace.toC data z ∈ ball c r₁} ⊆ U₁)
    (h₂ : {z | CSpace.toC data z ∉ closedBall c r₂} ⊆ U₂)
    (hL : ZeroDimensionalSpace ((U₁ ∪ U₂)ᶜ : Set (CSpace data))) : False := by
  classical
  let Ast : Set (TauSp data univ) := A
  let V := Vset data
  have hVo := isOpen_Vset data
  have hVmem : ∀ U : Set (CSpace data), IsOpen U → ∀ z : CSpace data, z ∈ U →
      CSpace.toC data z ∈ V U := fun _ hU _ hz ↦ mem_Vset_of_mem data hU hz
  have hVA : ∀ U : Set (CSpace data), ∀ z : CSpace data, CSpace.toC data z ∈ V U → z ∈ U :=
    fun _ _ hz ↦ mem_of_mem_Vset data hz
  have hVsub : ∀ U : Set (CSpace data), ∀ G : Set ℂ, IsOpen G →
      (∀ z : CSpace data, CSpace.toC data z ∈ G → z ∈ U) → G ⊆ V U :=
    fun _ _ hG hGU ↦ subset_Vset data hG hGU
  let W₁ : Set ℂ := interior (V U₁)
  let W₂ : Set ℂ := interior (V U₂)
  have hW : Disjoint W₁ W₂ := by
    have hsub : W₁ ∩ W₂ ⊆ Cgrid := by
      intro z ⟨hz1, hz2⟩
      by_contra hzA
      have h1 := hVA U₁ ⟨z, hzA⟩ (interior_subset hz1)
      have h2 := hVA U₂ ⟨z, hzA⟩ (interior_subset hz2)
      exact disjoint_left.1 hdisj h1 h2
    have : W₁ ∩ W₂ ⊆ interior Cgrid :=
      interior_maximal hsub (isOpen_interior.inter isOpen_interior)
    rw [interior_eq_empty_of_countable Cgrid_countable] at this
    exact disjoint_iff_inter_eq_empty.2 (subset_empty_iff.1 this)
  have hW₁ : ball c r₁ ⊆ W₁ := interior_maximal (hVsub U₁ _ isOpen_ball fun z hz ↦ h₁ hz)
    isOpen_ball
  have hW₂ : (closedBall c r₂)ᶜ ⊆ W₂ :=
    interior_maximal (hVsub U₂ _ isClosed_closedBall.isOpen_compl fun z hz ↦ h₂ hz)
      isClosed_closedBall.isOpen_compl
  obtain ⟨K₀, hK₀M, hK₀c, hK₀conn, hK₀nt⟩ := exists_continuum_of_partition (M := (W₁ ∪ W₂)ᶜ)
    hr₁ hr isOpen_interior isOpen_interior hW hW₁ hW₂ (compl_compl _).symm
  obtain ⟨α, hα⟩ := hF.surj K₀ hK₀c hK₀conn hK₀nt
  -- the countable exceptional set
  let N : Set ℂ := (V U₁ \ W₁) ∪ (V U₂ \ W₂)
  have hNc : N.Countable :=
    (countable_diff_interior_tauJ data (hVo U₁)).union (countable_diff_interior_tauJ data (hVo U₂))
  -- the zero-dimensional subspace `Y` of `CSpace data`
  let L : Set (CSpace data) := (U₁ ∪ U₂)ᶜ
  let Nset : Set (CSpace data) := Subtype.val ⁻¹' N
  have hNsetc : Nset.Countable := hNc.preimage Subtype.val_injective
  let Y : Set (CSpace data) := L ∪ Nset
  have hcos : IsCosmicSpace Y := isCosmicSpace_subspace (isCosmicSpace_CSpace data) Y
  have : LindelofSpace Y := lindelofSpace_of_isCosmicSpace hcos
  have hLc : IsClosed L := (hU₁.union hU₂).isClosed_compl
  have : Countable Nset := hNsetc.to_subtype
  let F : Option Nset → Set Y := fun i ↦ match i with
    | none => Subtype.val ⁻¹' L
    | some n => {y | y.val = n.val}
  have hYzero : ZeroDimensionalSpace Y := by
    refine zeroDimensionalSpace_of_iUnion_closed_countable F ?_ ?_ ?_
    · rintro (_ | n)
      · exact hLc.preimage continuous_subtypeVal
      · exact isClosed_singleton.preimage continuous_subtypeVal
    · refine eq_univ_of_forall fun y ↦ ?_
      rcases y.property with hy | hy
      · exact mem_iUnion.2 ⟨none, hy⟩
      · exact mem_iUnion.2 ⟨some ⟨y.val, hy⟩, rfl⟩
    · rintro (_ | n)
      · rw [zeroDimensionalSpace_subspace_iff]
        have : (Subtype.val '' (Subtype.val ⁻¹' L : Set Y) : Set (CSpace data)) = L := by
          rw [Subtype.image_preimage_coe]
          exact inter_eq_right.2 subset_union_left
        change ZeroDimensionalSpace
          (Subtype.val '' (Subtype.val ⁻¹' L : Set Y) : Set (CSpace data))
        rw [this]
        exact hL
      · refine zeroDimensionalSpace_of_countable_set (Set.Subsingleton.countable ?_)
        intro y hy y' hy'
        exact Subtype.val_injective (hy.trans hy'.symm)
  -- `E α` lies in `Y`
  let Est : Set (TauSp data univ) := (data α).E
  let E' : Set (CSpace data) := Subtype.val ⁻¹' Est
  have hEA : ((data α).E : Set ℂ) ⊆ A := fun z hz hzC ↦
    disjoint_left.1 (data α).E_disjoint hz hzC
  have hE'Y : E' ⊆ Y := by
    intro z hz
    have hzM : z.val ∈ (W₁ ∪ W₂)ᶜ := hK₀M (hα ▸ (data α).E_subset hz)
    by_cases hzU : z ∈ U₁ ∪ U₂
    · right
      rcases hzU with hz1 | hz2
      · exact Or.inl ⟨hVmem U₁ hU₁ z hz1, fun h ↦ hzM (Or.inl h)⟩
      · exact Or.inr ⟨hVmem U₂ hU₂ z hz2, fun h ↦ hzM (Or.inr h)⟩
    · exact Or.inl hzU
  have hE'zero : ZeroDimensionalSpace E' := by
    have h := zeroDimensionalSpace_subtype (Subtype.val ⁻¹' E' : Set Y)
    rw [zeroDimensionalSpace_subspace_iff, Subtype.image_preimage_coe,
      inter_eq_right.2 hE'Y] at h
    exact h
  have hEzero : ZeroDimensionalSpace Est := by
    have h := (zeroDimensionalSpace_subspace_iff Ast E').1 hE'zero
    have heq : (Subtype.val '' E' : Set (TauSp data univ)) = Est := by
      ext z
      constructor
      · rintro ⟨w, hw, rfl⟩
        exact hw
      · intro hz
        exact ⟨⟨z, hEA hz⟩, hz, rfl⟩
    exact heq ▸ h
  have : LindelofSpace Est :=
    lindelofSpace_of_isCosmicSpace (isCosmicSpace_subspace (isCosmicSpace_tauJ data univ) Est)
  exact not_largeInductiveDimLe_zero_E data hF α (largeInductiveDimLe_zero_of_lindelof (X := Est))

/-- A form of Proposition 3 for a single open set: no open `V` with `A ∩ B(c, r₁) ⊆ V` and
closure inside `B̄(c, r₂)` has a zero-dimensional frontier. -/
theorem false_of_frontier (hF : FamilyHyp K a) {c : ℂ} {r₁ r₂ : ℝ} (hr₁ : 0 < r₁)
    (hr : r₁ < r₂) {V : Set (CSpace data)} (hV : IsOpen V)
    (h₁ : {z | CSpace.toC data z ∈ ball c r₁} ⊆ V)
    (h₂ : closure V ⊆ {z | CSpace.toC data z ∈ closedBall c r₂})
    (hfr : ZeroDimensionalSpace (frontier V)) : False := by
  have heq : (V ∪ (closure V)ᶜ)ᶜ = frontier V := by
    rw [compl_union, compl_compl, frontier, hV.interior_eq, sdiff_eq, inter_comm]
  refine false_of_partition data hF hr₁ hr hV isClosed_closure.isOpen_compl
    (disjoint_compl_right.mono_left subset_closure) h₁ (fun z hz hzc ↦ hz (h₂ hzc)) ?_
  rw [heq]
  exact hfr

/-- **`Ind (CSpace data) > 1`.** -/
theorem not_largeInductiveDimLe_one (hF : FamilyHyp K a) :
    ¬ LargeInductiveDimLe 1 (CSpace data) := by
  intro h
  have hct := continuous_CSpace_toC data
  obtain ⟨V, hV, hFV, hVU, hfr⟩ := h {z | CSpace.toC data z ∈ closedBall (0 : ℂ) 1}
    {z | CSpace.toC data z ∈ ball (0 : ℂ) 2} (isClosed_closedBall.preimage hct)
    (isOpen_ball.preimage hct) (fun z hz ↦ closedBall_subset_ball (by norm_num) hz)
  have hfr0 : ZeroDimensionalSpace (frontier V) :=
    zeroDimensionalSpace_of_largeInductiveDimLe_zero hfr
  refine false_of_frontier data hF (c := 0) one_pos (by norm_num : (1 : ℝ) < 2) hV
    (fun z hz ↦ hFV (ball_subset_closedBall hz)) ?_ hfr0
  exact closure_minimal (hVU.trans fun z hz ↦ ball_subset_closedBall hz)
    (isClosed_closedBall.preimage hct)

/-- **`ind (CSpace data) > 1`**, witnessed at a point of `A \ P`. -/
theorem not_smallInductiveDimLe_one (hF : FamilyHyp K a) :
    ¬ SmallInductiveDimLe 1 (CSpace data) := by
  intro h
  have hct := continuous_CSpace_toC data
  obtain ⟨x, hxA, hxP⟩ := exists_mem_A_notMem_P
  let p : CSpace data := ⟨x, hxA⟩
  obtain ⟨V, hV, hpV, hVU, hfr⟩ := h p {z | CSpace.toC data z ∈ ball x 1}
    (isOpen_ball.preimage hct) (mem_ball_self one_pos)
  obtain ⟨O, hO, hOV⟩ := isOpen_induced_iff.1 hV
  have hxO : x ∈ O := by
    have : p ∈ Subtype.val ⁻¹' O := hOV ▸ hpV
    exact this
  have hxD : x ∉ ⋃ α ∈ (univ : Set ι), (data α).D := fun hx ↦ by
    obtain ⟨α, -, hα⟩ := mem_iUnion₂.1 hx
    exact hxP ((data α).D_subset hα).2
  have hOn : O ∈ 𝓝 x := by
    rw [← nhds_tauJ_eq_of_notMem data hxD]
    exact @IsOpen.mem_nhds ℂ (tauJ data univ) _ _ hO hxO
  obtain ⟨r, hr, hrO⟩ := Metric.mem_nhds_iff.1 hOn
  have hfr0 : ZeroDimensionalSpace (frontier V) := smallInductiveDimLe_zero_iff.1 hfr
  refine false_of_frontier data hF (c := x) (r₁ := min r (1 / 2)) (r₂ := 1)
    (lt_min hr (by norm_num)) ((min_le_right _ _).trans_lt (by norm_num)) hV ?_ ?_ hfr0
  · intro z hz
    rw [← hOV]
    exact hrO (ball_subset_ball (min_le_left _ _) hz)
  · exact closure_minimal (hVU.trans fun z hz ↦ ball_subset_closedBall hz)
      (isClosed_closedBall.preimage hct)

/-- **`dim (CSpace data) > 0`.** -/
theorem not_coveringDimLe_zero (hF : FamilyHyp K a) :
    ¬ OpenProblems.CoveringDimLe 0 (CSpace data) := fun h ↦
  not_largeInductiveDimLe_one data hF
    (largeInductiveDimLe_mono (largeInductiveDimLe_zero_of_coveringDimLe_zero h) zero_le_one)

end TopologyByExample.OpenProblems.Solutions.TbeOp1242

end
end _Consolidated_008

-- Source: TbeOp1242/UpperDim.lean
section _Consolidated_009

/-!
# Upper bound for the covering dimension of Charalambous's space

We prove `dim A ≤ 1` for the subspace `A` of `(ℂ, tauJ data univ)` in Charalambous's
construction (M. G. Charalambous, *Resolving a question of Arkhangel'skiĭ's*, Fund. Math. 192
(2006) 67–76, Section 4).

* For a countable `J`, `tauJ data J` is the topology induced by
  `z ↦ (z, (g α z) α∈J)` into `ℂ × (J → ℝ)`, hence metrizable.
* For a finite `J`, the subspace `A` of `(ℂ, tauJ data J)` has `dim ≤ 1`: with `E` and `D` the
  unions of the `E α` and `D α`, `α ∈ J`, the set `Z = (Q0 ∪ E) \ D` carries the euclidean
  topology and is zero-dimensional, and every closed set `F` missing `Z` is zero-dimensional,
  being the union of its closed countable part `F ∩ E ⊆ D` and its open part `F \ E`, which
  carries the euclidean topology and lies in the zero-dimensional set `Q1`. We conclude with
  the criterion for `dim ≤ 1` of the dimension tools.
* The topology of `A` is the supremum (Mathlib's infimum) of the topologies induced by the
  `σ α`, and the theorem on suprema of families of topologies applies.

This replaces the paper's appeal to the author's earlier inverse-limit theorem by the
argument of `InvLimitFamily`; the decomposition used for finite subfamilies follows the paper.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace TopologyByExample.OpenProblems Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242.Upper

variable {ι : Type} {K : ι → Set ℂ} {C : Set ℂ} {a : ι → ℕ → ℕ}

/-! ### Generic lemmas -/

/-- In a perfectly normal space (e.g. a metrizable one) every open set is a countable union of
closed sets. -/
theorem exists_iUnion_isClosed_of_isOpen {X : Type*} [TopologicalSpace X]
    [PerfectlyNormalSpace X] {U : Set X} (hU : IsOpen U) :
    ∃ F : ℕ → Set X, (∀ n, IsClosed (F n)) ∧ ⋃ n, F n = U := by
  obtain ⟨f, hfo, hf⟩ := (PerfectlyNormalSpace.closed_gdelta hU.isClosed_compl).eq_iInter_nat
  refine ⟨fun n ↦ (f n)ᶜ, fun n ↦ (hfo n).isClosed_compl, ?_⟩
  rw [← compl_iInter, ← hf, compl_compl]

/-- A regular Lindelöf perfectly normal space which is the union of a closed zero-dimensional
subspace and an open zero-dimensional subspace is zero-dimensional. -/
theorem zeroDimensionalSpace_of_isClosed_union_isOpen {X : Type*} [TopologicalSpace X]
    [PerfectlyNormalSpace X] [RegularSpace X] [LindelofSpace X] {F U : Set X}
    (hF : IsClosed F) (hU : IsOpen U) (hcov : F ∪ U = univ) [ZeroDimensionalSpace F]
    [ZeroDimensionalSpace U] : ZeroDimensionalSpace X := by
  obtain ⟨G, hGc, hGU⟩ := exists_iUnion_isClosed_of_isOpen hU
  let H : Option ℕ → Set X := fun o ↦ o.elim F G
  refine zeroDimensionalSpace_of_iUnion_closed_countable H
    (fun o ↦ o.casesOn hF hGc) ?_ fun o ↦ ?_
  · refine eq_univ_of_forall fun x ↦ ?_
    rcases (hcov ▸ mem_univ x : x ∈ F ∪ U) with hx | hx
    · exact mem_iUnion.2 ⟨none, hx⟩
    · obtain ⟨n, hn⟩ := mem_iUnion.1 (hGU ▸ hx : x ∈ ⋃ n, G n)
      exact mem_iUnion.2 ⟨some n, hn⟩
  · cases o with
    | none => exact ‹ZeroDimensionalSpace F›
    | some n => exact zeroDimensionalSpace_of_subset (hGU ▸ subset_iUnion G n : G n ⊆ U)

/-- A topology on `ℂ` induced by an injective map into a metrizable space is metrizable. -/
theorem metrizableSpace_of_eq_induced {t : TopologicalSpace ℂ} {Z : Type*} [TopologicalSpace Z]
    [MetrizableSpace Z] {φ : ℂ → Z} (h : t = TopologicalSpace.induced φ ‹_›)
    (hinj : Injective φ) : @MetrizableSpace ℂ t :=
  (IsEmbedding.mk ⟨h⟩ hinj).metrizableSpace

/-- A subspace of a metrizable `(ℂ, t)` is metrizable. -/
theorem metrizableSpace_subtype_of {t : TopologicalSpace ℂ} (h : @MetrizableSpace ℂ t)
    (Y : Set ℂ) : @MetrizableSpace Y (@instTopologicalSpaceSubtype ℂ (· ∈ Y) t) :=
  inferInstance

/-! ### Metrizability of countable suprema -/

/-- `tauJ data J` is the topology induced by `z ↦ (z, (g α z) α∈J)`. -/
theorem tauJ_eq_induced (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι) :
    tauJ data J = TopologicalSpace.induced (fun z ↦ (z, fun α : J ↦ (data α.val).g z))
      (@instTopologicalSpaceProd ℂ (J → ℝ) euclid Pi.topologicalSpace) := by
  unfold instTopologicalSpaceProd Pi.topologicalSpace
  rw [induced_inf, induced_compose, induced_compose, induced_iInf]
  simp only [induced_compose]
  unfold tauJ sigmaTop graphTop
  change euclid ⊓ ⨅ α ∈ J, (euclid ⊓ TopologicalSpace.induced (data α).g _) =
    TopologicalSpace.induced id euclid ⊓
      ⨅ α : J, TopologicalSpace.induced (data α.val).g (inferInstance : TopologicalSpace ℝ)
  rw [induced_id]
  refine le_antisymm (le_inf inf_le_left (le_iInf fun α ↦ ?_))
    (le_inf inf_le_left (le_iInf₂ fun α hα ↦ le_inf inf_le_left ?_))
  · exact inf_le_right.trans ((iInf₂_le α.val α.property).trans inf_le_right)
  · exact inf_le_right.trans (iInf_le (fun β : J ↦ TopologicalSpace.induced (data β.val).g
      (inferInstance : TopologicalSpace ℝ)) ⟨α, hα⟩)

/-- For a countable `J`, `tauJ data J` is metrizable. -/
theorem metrizableSpace_tauJ (data : ∀ α, ThmOneData (K α) C (a α)) {J : Set ι}
    (hJ : J.Countable) : @MetrizableSpace ℂ (tauJ data J) := by
  have := hJ.to_subtype
  exact metrizableSpace_of_eq_induced (tauJ_eq_induced data J) fun z w h ↦ congrArg Prod.fst h

/-! ### Finite suprema -/

/-- **Finite subfamilies.** For a finite `J`, the subspace `A` of `(ℂ, tauJ data J)` has
covering dimension at most `1`. -/
theorem coveringDimLe_one_finite (data : ∀ α, ThmOneData (K α) C (a α)) {J : Set ι}
    (hJ : J.Finite) :
    @OpenProblems.CoveringDimLe 1 {z : ℂ // z ∈ A}
      (@instTopologicalSpaceSubtype ℂ (· ∈ A) (tauJ data J)) := by
  let _ : TopologicalSpace {z : ℂ // z ∈ A} :=
    @instTopologicalSpaceSubtype ℂ (· ∈ A) (tauJ data J)
  have hcos : IsCosmicSpace {z : ℂ // z ∈ A} := isCosmicSpace_A data J
  have := hcos.1
  have := hcos.2.1
  have := hereditarilyLindelofSpace_of_isCosmicSpace hcos
  have := perfectlyNormalSpace_of_isCosmicSpace hcos
  have hY : @IsInducing {z : ℂ // z ∈ A} ℂ _ (tauJ data J) Subtype.val :=
    @IsInducing.mk {z : ℂ // z ∈ A} ℂ _ (tauJ data J) Subtype.val rfl
  -- the sets `E` and `D`
  let E : Set ℂ := ⋃ α ∈ J, (data α).E
  let D : Set ℂ := ⋃ α ∈ J, (data α).D
  have hEc : IsClosed E := hJ.isClosed_biUnion fun α _ ↦ (data α).E_compact.isClosed
  have hDc : D.Countable := hJ.countable.biUnion fun α _ ↦ (data α).D_countable
  have hDE : D ⊆ E := biUnion_mono subset_rfl fun α _ ↦ (data α).D_subset_E
  have hnotD : ∀ w ∉ D, ∀ α ∈ J, w ∉ (data α).D := fun w hw α hα hwα ↦
    hw (mem_biUnion hα hwα)
  -- `E` is zero-dimensional
  have hE : ZeroDimensionalSpace E := by
    have := hJ.to_subtype
    refine zeroDimensionalSpace_of_iUnion_closed_countable
      (fun α : J ↦ ((↑) : E → ℂ) ⁻¹' (data α.val).E)
      (fun α ↦ (data α.val).E_compact.isClosed.preimage continuous_subtypeVal) ?_ fun α ↦ ?_
    · refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨α, hα, hx⟩ := mem_iUnion₂.1 x.property
      exact mem_iUnion.2 ⟨⟨α, hα⟩, hx⟩
    · have := (data α.val).E_zeroDim
      exact zeroDimensionalSpace_of_isInducing (t := euclid)
        (IsInducing.subtypeVal.comp IsInducing.subtypeVal) (W := (data α.val).E)
        (fun y ↦ y.property) (fun _ _ ↦ rfl) this
  -- the set `W = (Q0 ∪ E) \ D` is zero-dimensional
  let W : Set ℂ := (Q0 ∪ E) \ D
  have hW : ZeroDimensionalSpace W := by
    have hF1 : ZeroDimensionalSpace (((↑) : W → ℂ) ⁻¹' E) :=
      zeroDimensionalSpace_of_isInducing (t := euclid)
        (IsInducing.subtypeVal.comp IsInducing.subtypeVal) (W := E)
        (fun y ↦ y.property) (fun _ _ ↦ rfl) hE
    have hU1 : ZeroDimensionalSpace ((((↑) : W → ℂ) ⁻¹' E)ᶜ : Set W) := by
      have := zeroDimensionalSpace_Q0
      exact zeroDimensionalSpace_of_isInducing (t := euclid)
        (IsInducing.subtypeVal.comp IsInducing.subtypeVal) (W := Q0)
        (fun y ↦ (y.val.property.1.resolve_right y.property)) (fun _ _ ↦ rfl) this
    exact zeroDimensionalSpace_of_isClosed_union_isOpen
      (hEc.preimage continuous_subtypeVal) (hEc.preimage continuous_subtypeVal).isOpen_compl
      (union_compl_self _)
  let Z : Set {z : ℂ // z ∈ A} := {y | y.val ∈ W}
  have : ZeroDimensionalSpace Z :=
    zeroDimensionalSpace_of_isInducing (isInducing_comp_of hY IsInducing.subtypeVal)
      (W := W) (fun z ↦ z.property)
      (nhds_tauJ_of_forall_notMem data J fun w hw ↦ hnotD w hw.2) hW
  have := completelyNormalSpace_of_isCosmicSpace hcos
  refine coveringDimLe_one_of_closed_disjoint Z fun F hF hFZ ↦ ?_
  have hFZ' : ∀ y : F, y.val.val ∉ W := fun y h ↦ disjoint_left.1 hFZ y.property h
  let e : F → ℂ := fun y ↦ y.val.val
  have he : @IsInducing F ℂ _ (tauJ data J) e := isInducing_comp_of hY IsInducing.subtypeVal
  -- the part of `F` in `E` lies in `D`, hence is countable
  have hFE : ∀ y : F, e y ∈ E → e y ∈ D := fun y hy ↦ by
    by_contra h
    exact hFZ' y ⟨Or.inr hy, h⟩
  have hF1c : (e ⁻¹' E).Countable :=
    (hDc.preimage (Subtype.val_injective.comp Subtype.val_injective)).mono fun y hy ↦ hFE y hy
  have : ZeroDimensionalSpace (e ⁻¹' E) := zeroDimensionalSpace_of_countable_set hF1c
  -- the part of `F` off `E` lies in `Q1 \ D`
  have : ZeroDimensionalSpace ((e ⁻¹' E)ᶜ : Set F) := by
    have := zeroDimensionalSpace_Q1
    have hsub : ZeroDimensionalSpace (Q1 \ D : Set ℂ) := zeroDimensionalSpace_of_subset sdiff_subset
    refine zeroDimensionalSpace_of_isInducing (isInducing_comp_of he IsInducing.subtypeVal)
      (W := Q1 \ D) (fun y ↦ ?_) (nhds_tauJ_of_forall_notMem data J fun w hw ↦ hnotD w hw.2)
      hsub
    have hyE : e y.val ∉ E := y.property
    refine ⟨⟨y.val.val.property, fun hQ0 ↦ ?_⟩, fun hD ↦ hyE (hDE hD)⟩
    exact hFZ' y.val ⟨Or.inl hQ0, fun hD ↦ hyE (hDE hD)⟩
  have hF1 : IsClosed (e ⁻¹' E) := isClosed_preimage_of_le (tauJ_le data J) he hEc
  exact zeroDimensionalSpace_of_isClosed_union_isOpen hF1 hF1.isOpen_compl (union_compl_self _)

/-! ### The whole family -/

/-- The topologies induced on `A` by a subfamily of the `σ α` have the subspace topology of the
corresponding `tauJ` as their supremum. -/
theorem iInf_induced_sigmaTop (data : ∀ α, ThmOneData (K α) C (a α)) (p : ι → Prop)
    (hp : ∃ α, p α) :
    (⨅ α, ⨅ (_ : p α), TopologicalSpace.induced ((↑) : {z : ℂ // z ∈ A} → ℂ)
      (sigmaTop data α)) =
      TopologicalSpace.induced ((↑) : {z : ℂ // z ∈ A} → ℂ) (tauJ data {α | p α}) := by
  simp only [← induced_iInf]
  congr 1
  obtain ⟨α₀, hα₀⟩ := hp
  refine (inf_eq_right.2 ?_).symm
  exact (iInf₂_le α₀ hα₀).trans inf_le_left

/-- **U3.** Charalambous's space `A` (with the topology `tauJ data univ`) has covering
dimension at most `1`. -/
theorem coveringDimLe_one [Nonempty ι] (data : ∀ α, ThmOneData (K α) Cgrid (a α)) :
    @OpenProblems.CoveringDimLe 1 {z : ℂ // z ∈ A}
      (@instTopologicalSpaceSubtype ℂ (· ∈ A) (tauJ data univ)) := by
  let σ : ι → TopologicalSpace {z : ℂ // z ∈ A} := fun α ↦
    TopologicalSpace.induced ((↑) : {z : ℂ // z ∈ A} → ℂ) (sigmaTop data α)
  have huniv : (⨅ α, σ α) =
      TopologicalSpace.induced ((↑) : {z : ℂ // z ∈ A} → ℂ) (tauJ data univ) := by
    obtain ⟨α₀⟩ := ‹Nonempty ι›
    have h := iInf_induced_sigmaTop data (fun _ ↦ True) ⟨α₀, trivial⟩
    simp only [iInf_true, ofPred_true] at h
    exact h
  have h := coveringDimLe_one_iInf_family σ (fun s hs ↦ ?_) (fun S hS hSne ↦ ?_) ?_
  · rw [huniv] at h
    exact h
  · have heq : (⨅ α ∈ s, σ α) =
        TopologicalSpace.induced ((↑) : {z : ℂ // z ∈ A} → ℂ) (tauJ data (s : Set ι)) :=
      iInf_induced_sigmaTop data (· ∈ s) hs
    rw [heq]
    exact ⟨metrizableSpace_subtype_of (metrizableSpace_tauJ data s.countable_toSet) A,
      coveringDimLe_one_finite data s.finite_toSet⟩
  · have heq : (⨅ α ∈ S, σ α) =
        TopologicalSpace.induced ((↑) : {z : ℂ // z ∈ A} → ℂ) (tauJ data S) :=
      iInf_induced_sigmaTop data (· ∈ S) hSne
    rw [heq]
    exact @PerfectlyNormalSpace.toNormalSpace _ _ (@perfectlyNormalSpace_of_isCosmicSpace _
      (TopologicalSpace.induced ((↑) : {z : ℂ // z ∈ A} → ℂ) (tauJ data S))
      (isCosmicSpace_A data S))
  · rw [huniv]
    exact @hereditarilyLindelofSpace_of_isCosmicSpace _
      (TopologicalSpace.induced ((↑) : {z : ℂ // z ∈ A} → ℂ) (tauJ data univ))
      (isCosmicSpace_A data univ)

end TopologyByExample.OpenProblems.Solutions.TbeOp1242.Upper

end
end _Consolidated_009

-- Source: TbeOp1242/UpperInd.lean
section _Consolidated_010

/-!
# Upper bounds for the inductive dimensions of Charalambous's space

Let `Y` be any subset of `ℂ`, with the subspace topology of one of the topologies `tauJ data J`
of Charalambous's construction (M. G. Charalambous, *Resolving a question of Arkhangel'skiĭ's*,
Fund. Math. 192 (2006) 67–76). We prove `Ind Y ≤ 2` and `ind Y ≤ 2`; for `Y = A` and
`J = univ` this is the upper half of the paper's statement `ind X = Ind X = 2`.

The argument follows the outline of the paper's proof, organized through a separation lemma
instead of the Urysohn inequality: the space is cosmic, hence completely normal and
hereditarily Lindelöf. Its part off the union `P` of the rational circles carries the euclidean
topology and is zero-dimensional, so by the inductive step it suffices that every closed
`F ⊆ P` has `Ind F ≤ 1`. In such an `F` the countable set `F ∩ Q` is zero-dimensional, and every
closed `F' ⊆ F \ Q` is zero-dimensional by the countable sum theorem: its pieces on the rational
circles are closed, carry the euclidean topology, and lie in the zero-dimensional sets
`ratCircle c \ Q`. Lindelöf zero-dimensional spaces have `Ind ≤ 0`, and `ind ≤ Ind` in `T₁`
spaces.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242.Upper

variable {ι : Type} {K : ι → Set ℂ} {C : Set ℂ} {a : ι → ℕ → ℕ}

/-- **`Ind ≤ 2`.** Every subspace of `(ℂ, tauJ data J)` has large inductive dimension at most
`2`. -/
theorem largeInductiveDimLe_two_subspace (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι)
    (Y : Set ℂ) :
    @LargeInductiveDimLe 2 Y (@instTopologicalSpaceSubtype ℂ (· ∈ Y) (tauJ data J)) := by
  let _ : TopologicalSpace Y := @instTopologicalSpaceSubtype ℂ (· ∈ Y) (tauJ data J)
  have hcos : IsCosmicSpace Y := @isCosmicSpace_subspace ℂ (tauJ data J)
    (isCosmicSpace_tauJ data J) Y
  have := hcos.1
  have := hcos.2.1
  have := hereditarilyLindelofSpace_of_isCosmicSpace hcos
  have := completelyNormalSpace_of_isCosmicSpace hcos
  have hY : @IsInducing Y ℂ _ (tauJ data J) Subtype.val :=
    @IsInducing.mk Y ℂ _ (tauJ data J) Subtype.val rfl
  -- the part off `P`
  let Z : Set Y := {y | y.val ∉ P}
  have : ZeroDimensionalSpace Z := by
    have := zeroDimensionalSpace_compl_P
    exact zeroDimensionalSpace_of_isInducing (isInducing_comp_of hY IsInducing.subtypeVal)
      (W := Pᶜ) (fun z ↦ z.property) (nhds_tauJ_compl_P data J) this
  refine largeInductiveDimLe_succ_of_closed_disjoint (n := 1) Z fun F hF hFZ ↦ ?_
  have hFP : ∀ y : F, y.val.val ∈ P := fun y ↦ by
    by_contra h
    exact disjoint_left.1 hFZ y.property h
  have := completelyNormalSpace_of_isCosmicSpace (isCosmicSpace_subspace hcos F)
  -- the crossing points in `F`
  let Z' : Set F := {y | y.val.val ∈ Q}
  have hZ'c : Z'.Countable :=
    Q_countable.preimage (Subtype.val_injective.comp Subtype.val_injective)
  have : ZeroDimensionalSpace Z' := zeroDimensionalSpace_of_countable_set hZ'c
  refine largeInductiveDimLe_succ_of_closed_disjoint (n := 0) Z' fun F' hF' hF'Z' ↦ ?_
  refine @largeInductiveDimLe_zero_of_lindelof F' _ _ ?_
  -- the closed pieces of `F'` on the rational circles
  let e : F' → ℂ := fun y ↦ y.val.val.val
  have he : @IsInducing F' ℂ _ (tauJ data J) e :=
    isInducing_comp_of hY (IsInducing.subtypeVal.comp IsInducing.subtypeVal)
  let G : RatCircleIdx → Set F' := fun c ↦ e ⁻¹' ratCircle c
  have hGc : ∀ c, IsClosed (G c) := fun c ↦
    isClosed_preimage_of_le (tauJ_le data J) he Metric.isClosed_sphere
  have hGcov : (⋃ c, G c) = univ := eq_univ_of_forall fun y ↦ by
    obtain ⟨c, hc⟩ := mem_iUnion.1 (hFP y.val)
    exact mem_iUnion.2 ⟨c, hc⟩
  refine zeroDimensionalSpace_of_iUnion_closed_countable G hGc hGcov fun c ↦ ?_
  have := zeroDimensionalSpace_ratCircle_diff_Q c
  refine zeroDimensionalSpace_of_isInducing (isInducing_comp_of he IsInducing.subtypeVal)
    (W := ratCircle c \ Q) (fun y ↦ ⟨y.property, fun hQ ↦ ?_⟩)
    (nhds_tauJ_ratCircle_diff_Q data J c) this
  exact disjoint_left.1 hF'Z' y.val.property hQ

/-- **`ind ≤ 2`.** Every subspace of `(ℂ, tauJ data J)` has small inductive dimension at most
`2`. -/
theorem smallInductiveDimLe_two_subspace (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι)
    (Y : Set ℂ) :
    @SmallInductiveDimLe 2 Y (@instTopologicalSpaceSubtype ℂ (· ∈ Y) (tauJ data J)) := by
  let _ : TopologicalSpace Y := @instTopologicalSpaceSubtype ℂ (· ∈ Y) (tauJ data J)
  have : T1Space Y := (@isCosmicSpace_subspace ℂ (tauJ data J) (isCosmicSpace_tauJ data J) Y).2.1
  exact smallInductiveDimLe_of_largeInductiveDimLe (largeInductiveDimLe_two_subspace data J Y)

/-- **U1.** Charalambous's space `A` (with the topology `tauJ data univ`) has `Ind ≤ 2`. -/
theorem largeInductiveDimLe_two (data : ∀ α, ThmOneData (K α) Cgrid (a α)) :
    @LargeInductiveDimLe 2 {z : ℂ // z ∈ A}
      (@instTopologicalSpaceSubtype ℂ (· ∈ A) (tauJ data univ)) :=
  largeInductiveDimLe_two_subspace data univ A

/-- **U2.** Charalambous's space `A` (with the topology `tauJ data univ`) has `ind ≤ 2`. -/
theorem smallInductiveDimLe_two (data : ∀ α, ThmOneData (K α) Cgrid (a α)) :
    @SmallInductiveDimLe 2 {z : ℂ // z ∈ A}
      (@instTopologicalSpaceSubtype ℂ (· ∈ A) (tauJ data univ)) :=
  smallInductiveDimLe_two_subspace data univ A

end TopologyByExample.OpenProblems.Solutions.TbeOp1242.Upper

end
end _Consolidated_010
