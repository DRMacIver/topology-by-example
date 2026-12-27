/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ConvexPieces
public import TopologyByExample.OpenProblems.Resolved.CircleLogs
import TopologyByExample.OpenProblems.Resolved.CircleRoots
import TopologyByExample.OpenProblems.Resolved.CircleTowers
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Tactic

/-!
# Maps of finite unions of convex sets to the circle

Let `g` be a continuous map of a finite union of closed convex sets to the circle. If `g` has a
continuous `m`-th root for arbitrarily large `m`, then `g` has a continuous logarithm: the set can
be divided into finitely many connected sets on which `g` varies little, and an `m`-th root varies
by at most `2 / m` on each of them; so it is not onto the circle if `m` is large.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Resolved.ConvexPieces

open CircleLogs

/-- Each point has small convex neighbourhoods. -/
theorem exists_convex_nhds {x : Q} {U : Set Q} (hU : U ∈ 𝓝 x) :
    ∃ W ⊆ U, IsOpen W ∧ x ∈ W ∧ IsConvex W := by
  rw [nhds_pi, Filter.mem_pi] at hU
  obtain ⟨I, hI, t, ht, htU⟩ := hU
  choose ε hε hεt using fun i ↦ Metric.mem_nhds_iff.1 (ht i)
  refine ⟨I.pi fun i ↦ Metric.ball (x i) (ε i), (pi_mono fun i _ ↦ hεt i).trans htU,
    isOpen_set_pi hI fun i _ ↦ Metric.isOpen_ball, fun i _ ↦ Metric.mem_ball_self (hε i),
    fun y hy z hz s i hi ↦ ?_⟩
  have h1 : |(y i : ℝ) - x i| < ε i := hy i hi
  have h2 : |(z i : ℝ) - x i| < ε i := hz i hi
  change |(mix y z s i : ℝ) - x i| < ε i
  rw [mix_apply, abs_lt] at *
  obtain ⟨h3, h4⟩ := s.property
  constructor <;> rcases h3.eq_or_lt with h | h
  · rw [← h]; linarith
  · nlinarith [mul_nonneg (sub_nonneg.2 h4) (sub_nonneg.2 h1.1.le), mul_pos h (sub_pos.2 h2.1)]
  · rw [← h]; linarith
  · nlinarith [mul_nonneg (sub_nonneg.2 h4) (sub_nonneg.2 h1.2.le), mul_pos h (sub_pos.2 h2.2)]

/-- On a connected set on which `g` varies little, a root of high order varies very little. -/
theorem dist_root_le {E : Set Q} (hE : IsPreconnected E) {g r : Q → Circle} (hg : ContinuousOn g E)
    (hr : ContinuousOn r E) {a : Circle} (ha : ∀ x ∈ E, dist (g x) a ≤ 1 / 2) {m : ℕ} (hm : m ≠ 0)
    (h : ∀ x ∈ E, r x ^ m = g x) {x y : Q} (hx : x ∈ E) (hy : y ∈ E) :
    dist (r x) (r y) ≤ 2 / m := by
  let s : Q → ℝ := fun x ↦ Complex.arg (g x / a : Circle)
  have hm' : (0 : ℝ) < m := by positivity
  have hs : ContinuousOn s E := CircleRoots.continuousOn_arg_div hg continuousOn_const
    fun x hx ↦ (ha x hx).trans_lt (by norm_num)
  have hs1 : ∀ x ∈ E, |s x / m| ≤ 1 / m := fun x hx ↦ by
    rw [abs_div, abs_of_pos hm']
    refine div_le_div_of_nonneg_right ((abs_arg_le _).trans ?_) hm'.le
    rw [dist_div_one]
    linarith [ha x hx]
  let ρ : Q → Circle := fun x ↦ r x * Circle.exp (-(s x / m))
  have hρ : ContinuousOn ρ E :=
    hr.mul (Circle.exp.continuous.comp_continuousOn (hs.div_const _).neg)
  have hρa : ∀ x ∈ E, ρ x ^ m = a := fun x hx ↦ by
    have h1 : (m : ℝ) * -(s x / m) = -s x := by field_simp
    rw [mul_pow, ← Circle.exp_nsmul, nsmul_eq_mul, h1, h x hx, Circle.exp_neg, Circle.exp_arg,
      inv_div, mul_div_cancel]
  have h2 : ρ x = ρ y := (CircleRoots.finite_roots hm a).countable.isTotallyDisconnected _
    (image_subset_iff.2 hρa) (hE.image ρ hρ) (mem_image_of_mem ρ hx) (mem_image_of_mem ρ hy)
  have h3 : ∀ z, r z = ρ z * Circle.exp (s z / m) := fun z ↦ by
    rw [mul_assoc, ← Circle.exp_add, neg_add_cancel, Circle.exp_zero, mul_one]
  have h4 : ∀ z ∈ E, dist (r z) (ρ z) ≤ 1 / m := fun z hz ↦ by
    rw [h3 z]
    exact (dist_exp_mul _ _).trans (hs1 z hz)
  calc dist (r x) (r y) ≤ dist (r x) (ρ x) + dist (ρ x) (r y) := dist_triangle _ _ _
    _ ≤ 1 / m + 1 / m := add_le_add (h4 x hx) (by rw [h2, dist_comm]; exact h4 y hy)
    _ = 2 / m := by ring

/-- For each number `n` there are `n` points of the circle with a positive smallest distance. -/
theorem exists_points (n : ℕ) : ∃ (S : Finset Circle) (δ : ℝ), S.card = n ∧ 0 < δ ∧
    ∀ z ∈ S, ∀ w ∈ S, z ≠ w → δ ≤ dist z w := by
  classical
  have : Infinite Circle := by
    refine Set.infinite_univ_iff.1 fun hfin ↦ ?_
    have h1 : (Circle.exp '' Icc 0 1).Subsingleton := (hfin.subset (subset_univ _)).countable
      |>.isTotallyDisconnected _ subset_rfl (isPreconnected_Icc.image _ (by fun_prop))
    have h2 := h1 (mem_image_of_mem _ (left_mem_Icc.2 zero_le_one))
      (mem_image_of_mem _ (right_mem_Icc.2 zero_le_one))
    obtain ⟨k, hk⟩ := Circle.exp_eq_one.1 (h2.symm.trans Circle.exp_zero)
    have h3 := Real.pi_gt_three
    have hk0 : (0 : ℝ) < k := by
      by_contra! h
      nlinarith
    have hk1 : (1 : ℝ) ≤ k := by
      have : (0 : ℤ) < k := by exact_mod_cast hk0
      exact_mod_cast this
    nlinarith
  obtain ⟨S, hS⟩ := Infinite.exists_subset_card_eq Circle n
  rcases S.offDiag.eq_empty_or_nonempty with h | h
  · refine ⟨S, 1, hS, one_pos, fun z hz w hw hzw ↦ ?_⟩
    have : (z, w) ∈ S.offDiag := Finset.mem_offDiag.2 ⟨hz, hw, hzw⟩
    simp [h] at this
  · obtain ⟨p, hp, hp'⟩ := S.offDiag.exists_min_image (fun p ↦ dist p.1 p.2) h
    exact ⟨S, dist p.1 p.2, hS, dist_pos.2 (Finset.mem_offDiag.1 hp).2.2, fun z hz w hw hzw ↦
      hp' (z, w) (Finset.mem_offDiag.2 ⟨hz, hw, hzw⟩)⟩

/-- A map with roots of arbitrarily large order has a logarithm. -/
theorem IsPolyhedral.inessential_of_roots {N : ℕ} {K : Set Q} (hK : IsPolyhedral N K)
    {g : Q → Circle} (hg : ContinuousOn g K)
    (h : ∀ M : ℕ, ∃ m ≥ M, ∃ r : Q → Circle, ContinuousOn r K ∧ ∀ x ∈ K, r x ^ m = g x) :
    Inessential fun x : K ↦ g x := by
  classical
  have hKc : IsCompact K := hK.isClosed.isCompact
  obtain ⟨𝒞, h1, rfl, h2⟩ := hK
  have h3 : ∀ x ∈ ⋃₀ 𝒞, ∃ W : Set Q, IsOpen W ∧ x ∈ W ∧ IsConvex W ∧
      ∀ y ∈ ⋃₀ 𝒞 ∩ W, dist (g y) (g x) ≤ 1 / 2 := fun x hx ↦ by
    have h4 := hg x hx (Metric.closedBall_mem_nhds (g x) (by norm_num : (0 : ℝ) < 1 / 2))
    obtain ⟨U, hU, hUW⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.1 h4
    obtain ⟨W, hWU, hW, hxW, hWc⟩ := exists_convex_nhds hU
    exact ⟨W, hW, hxW, hWc, fun y hy ↦ hUW ⟨hWU hy.2, hy.1⟩⟩
  choose! W hW hxW hWc hWg using h3
  obtain ⟨t, htK, ht⟩ := hKc.elim_nhds_subcover W fun x hx ↦ (hW x hx).mem_nhds (hxW x hx)
  let P : Finset (Set Q × Q) := h1.toFinset ×ˢ t
  obtain ⟨S, δ, hS, hδ, hSδ⟩ := exists_points (P.card + 1)
  obtain ⟨M, hM⟩ := exists_nat_gt (2 / δ)
  obtain ⟨m, hmM, r, hr, hrg⟩ := h (M + 1)
  have hm : m ≠ 0 := by omega
  have hm' : (0 : ℝ) < m := by positivity
  have hmδ : 2 / (m : ℝ) < δ := by
    have h4 : 2 / δ < m := hM.trans_le (by exact_mod_cast (Nat.le_succ M).trans hmM)
    rw [div_lt_iff₀ hδ] at h4
    rw [div_lt_iff₀ hm']
    linarith
  obtain ⟨z, -, hz⟩ : ∃ z ∈ S, z ∉ r '' ⋃₀ 𝒞 := by
    by_contra! hcon
    choose! x hx hxz using hcon
    have h5 : ∀ z ∈ S, ∃ p ∈ P, x z ∈ p.1 ∩ W p.2 := fun z hz ↦ by
      obtain ⟨C, hC, hxC⟩ := hx z hz
      obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (ht (hx z hz))
      exact ⟨(C, y), Finset.mem_product.2 ⟨h1.mem_toFinset.2 hC, hy⟩, hxC, hxy⟩
    choose! p hp hxp using h5
    obtain ⟨a, ha, b, hb, hab, hpab⟩ := Finset.exists_ne_map_eq_of_card_lt_of_maps_to
      (by rw [hS]; exact Nat.lt_succ_self _) hp
    obtain ⟨hC, hy⟩ := Finset.mem_product.1 (hp a ha)
    have hC' := h1.mem_toFinset.1 hC
    have hsub : (p a).1 ∩ W (p a).2 ⊆ ⋃₀ 𝒞 := fun y hy ↦ ⟨_, hC', hy.1⟩
    have h6 := dist_root_le ((h2 _ hC').2.1.inter (hWc _ (htK _ hy))).isPreconnected
      (hg.mono hsub) (hr.mono hsub) (fun y hy' ↦ hWg _ (htK _ hy) y ⟨hsub hy', hy'.2⟩) hm
      (fun y hy' ↦ hrg y (hsub hy')) (hxp a ha) (hpab ▸ hxp b hb)
    rw [hxz a ha, hxz b hb] at h6
    exact absurd (hSδ a ha b hb hab) (not_le.2 (h6.trans_lt hmδ))
  obtain ⟨θ, hθ, hθr⟩ := CircleTowers.inessential_of_notMem
    (f := fun x : ↥(⋃₀ 𝒞) ↦ r x) (continuousOn_iff_continuous_domRestrict.1 hr) (z := z) (by
      rintro ⟨x, hx⟩
      exact hz ⟨x, x.property, hx⟩)
  refine ⟨fun x ↦ m * θ x, by fun_prop, fun x ↦ ?_⟩
  beta_reduce at hθr ⊢
  rw [← hrg x x.property, hθr, ← Circle.exp_nsmul, nsmul_eq_mul]

end TopologyByExample.OpenProblems.Resolved.ConvexPieces
