/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import TopologyByExample.OpenProblems.Resolved.CantorComb
import Mathlib.Tactic
import Mathlib.Topology.Connected.PathConnected

/-!
# The Cantor comb is connected and locally connected

Every point of an attached segment is joined to the axis by a part of the segment whose diameter
is at most the height of the point. So near the axis points are joined to each other by small
connected sets, and near the other points the comb is an arc.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.FiniteToOneHomogeneous

/-- Points of an attached segment are joined to the axis. -/
private theorem Off.exists_axis {x y : ℝ} (h : Off x y) : ∃ S ⊆ comb, IsPreconnected S ∧
    (x, y) ∈ S ∧ S ⊆ Icc (x - y) x ×ˢ Icc 0 y ∧ ∃ u : ℝ, ((u, 0) : ℝ × ℝ) ∈ S := by
  induction h with
  | @base x y h =>
    obtain ⟨h1, h2, n, hn, h3⟩ := id h
    have h4 : (1 : ℝ) ≤ n := by exact_mod_cast hn
    have hy := h.bounds
    refine ⟨(fun s : ℝ ↦ ((1 / 3 + s, n * s) : ℝ × ℝ)) '' Icc 0 (x - 1 / 3), ?_,
      isPreconnected_Icc.image _ (by fun_prop), ⟨x - 1 / 3, ⟨by linarith, le_rfl⟩, ?_⟩, ?_,
      1 / 3, 0, ⟨le_rfl, by linarith⟩, by simp⟩
    · rintro _ ⟨s, hs, rfl⟩
      rcases hs.1.eq_or_lt with rfl | hs0
      · exact Or.inl ⟨by simp, by norm_num⟩
      · refine Or.inr (.base ⟨by dsimp only; linarith, ?_, n, hn, by dsimp only; ring⟩)
        dsimp only
        rw [h3] at h2
        have h5 : 4 * (n : ℝ) ^ 2 * (x - 1 / 3) * (x - 1 / 3) ≤ 1 * (x - 1 / 3) := by linarith
        have h6 := le_of_mul_le_mul_right h5 (by linarith)
        have h7 : 4 * (n : ℝ) ^ 2 * s ≤ 1 :=
          (mul_le_mul_of_nonneg_left hs.2 (by positivity)).trans h6
        nlinarith
    · exact Prod.ext (by dsimp only; ring) h3.symm
    · rintro _ ⟨s, hs, rfl⟩
      have h5 : x - 1 / 3 ≤ y := by nlinarith
      refine ⟨⟨by dsimp only; linarith [hs.1], by dsimp only; linarith [hs.2]⟩, ?_, ?_⟩
      · exact mul_nonneg (by linarith) hs.1
      · rw [h3]; exact mul_le_mul_of_nonneg_left hs.2 (by linarith)
  | @left x y h ih =>
    obtain ⟨S, hS, hSp, hSx, hSb, u, hu⟩ := ih
    refine ⟨(fun p : ℝ × ℝ ↦ ((p.1 / 3, p.2 / 3) : ℝ × ℝ)) '' S, ?_,
      hSp.image _ (by fun_prop), ⟨_, hSx, rfl⟩, ?_, u / 3, _, hu, by simp⟩
    · rintro _ ⟨p, hp, rfl⟩
      exact left_mem (hS hp)
    · rintro _ ⟨p, hp, rfl⟩
      obtain ⟨⟨h1, h2⟩, h3, h4⟩ := hSb hp
      exact ⟨⟨by dsimp only; linarith, by dsimp only; linarith⟩, by dsimp only; linarith,
        by dsimp only; linarith⟩
  | @right x y h ih =>
    obtain ⟨S, hS, hSp, hSx, hSb, u, hu⟩ := ih
    refine ⟨(fun p : ℝ × ℝ ↦ (((p.1 + 2) / 3, p.2 / 3) : ℝ × ℝ)) '' S, ?_,
      hSp.image _ (by fun_prop), ⟨_, hSx, rfl⟩, ?_, (u + 2) / 3, _, hu, by simp⟩
    · rintro _ ⟨p, hp, rfl⟩
      exact right_mem (hS hp)
    · rintro _ ⟨p, hp, rfl⟩
      obtain ⟨⟨h1, h2⟩, h3, h4⟩ := hSb hp
      exact ⟨⟨by dsimp only; linarith, by dsimp only; linarith⟩, by dsimp only; linarith,
        by dsimp only; linarith⟩

private theorem dist_lt {p q : ℝ × ℝ} {r : ℝ} :
    dist p q < r ↔ |p.1 - q.1| < r ∧ |p.2 - q.2| < r := by
  rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq]

/-- Points of the comb near a point of the axis are joined to it. -/
private theorem axis_near {x r : ℝ} (hx : x ∈ Icc (0 : ℝ) 1) {q : ℝ × ℝ} (hq : q ∈ comb)
    (hr : dist q (x, 0) < r) : ∃ S ⊆ comb, IsPreconnected S ∧ (x, 0) ∈ S ∧ q ∈ S ∧
      ∀ s ∈ S, dist s (x, 0) < 2 * r := by
  obtain ⟨S, hS, hSp, hSq, hSb, u, hu⟩ : ∃ S ⊆ comb, IsPreconnected S ∧ q ∈ S ∧
      S ⊆ Icc (q.1 - q.2) q.1 ×ˢ Icc 0 q.2 ∧ ∃ u : ℝ, ((u, 0) : ℝ × ℝ) ∈ S := by
    rcases id hq with ⟨h1, h2⟩ | h
    · refine ⟨{q}, singleton_subset_iff.2 hq, isPreconnected_singleton, rfl, ?_, q.1, ?_⟩
      · rw [singleton_subset_iff, h1, mem_prod, h1]
        simp
      · exact Prod.ext rfl h1.symm
    · exact h.exists_axis
  have hA : IsPreconnected ((fun s : ℝ ↦ ((s, 0) : ℝ × ℝ)) '' uIcc u x) :=
    isPreconnected_uIcc.image _ (by fun_prop)
  obtain ⟨h1, h2⟩ := dist_lt.1 hr
  dsimp only at h1 h2
  rw [abs_lt] at h1 h2
  have h3 := (hSb hu).1
  dsimp only at h3
  have h4 := (comb_bounds (hS hu)).1
  dsimp only at h4
  refine ⟨S ∪ (fun s : ℝ ↦ ((s, 0) : ℝ × ℝ)) '' uIcc u x, union_subset hS ?_,
    hSp.union (u, 0) hu ⟨u, left_mem_uIcc, rfl⟩ hA, Or.inr ⟨x, right_mem_uIcc, rfl⟩,
    Or.inl hSq, ?_⟩
  · rintro _ ⟨s, hs, rfl⟩
    exact axis_mem (uIcc_subset_Icc h4 hx hs)
  · rintro s (hs | ⟨s, hs, rfl⟩)
    · obtain ⟨⟨h5, h6⟩, h7, h8⟩ := hSb hs
      rw [dist_lt, abs_lt, abs_lt]
      dsimp only
      exact ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩
    · have h9 : s ∈ Icc (x - 2 * r + (q.1 - x + r) / 2) (x + 2 * r - (x - q.1 + r) / 2) :=
        uIcc_subset_Icc ⟨by linarith [h3.1], by linarith [h3.2]⟩
          ⟨by linarith, by linarith⟩ hs
      rw [dist_lt, abs_lt, abs_lt]
      dsimp only
      exact ⟨⟨by linarith [h9.1], by linarith [h9.2]⟩, by linarith, by linarith⟩

/-- Points of the comb near a point of an attached segment are joined to it. -/
private theorem Off.near {x y : ℝ} (h : Off x y) {ε : ℝ} (hε : 0 < ε) : ∃ δ > 0, ∀ q ∈ comb,
    dist q (x, y) < δ → ∃ S ⊆ comb, IsPreconnected S ∧ (x, y) ∈ S ∧ q ∈ S ∧
      ∀ s ∈ S, dist s (x, y) < ε := by
  induction h generalizing ε with
  | @base x y h =>
    obtain ⟨h1, h2, n, hn, h3⟩ := id h
    have h4 : (1 : ℝ) ≤ n := by exact_mod_cast hn
    have hy := h.bounds
    have ht : 0 < x - 1 / 3 := by linarith
    have hyt : x - 1 / 3 ≤ y := by nlinarith
    have ht' : x - 1 / 3 ≤ 1 / 4 := by nlinarith
    refine ⟨min ((x - 1 / 3) / (2 * (n + 1))) (ε / (n + 1)), by positivity, fun q hq hqd ↦ ?_⟩
    obtain ⟨hd1, hd2⟩ := lt_min_iff.1 hqd
    set δ := dist q (x, y) with hδ
    rw [lt_div_iff₀ (by positivity)] at hd1 hd2
    have hδ0 : 0 ≤ δ := dist_nonneg
    have e1 : |q.1 - x| ≤ δ := by rw [hδ, Prod.dist_eq]; exact le_max_left _ _
    have e2 : |q.2 - y| ≤ δ := by rw [hδ, Prod.dist_eq]; exact le_max_right _ _
    rw [abs_le] at e1 e2
    have hd3 : δ * 4 ≤ x - 1 / 3 := by nlinarith
    have hqB : Base q.1 q.2 := by
      rcases hq with ⟨h5, -⟩ | h
      · rw [h5] at e2; linarith
      · rcases h.cases with h | h | h
        · linarith [h.1]
        · exact h
        · linarith [h.1]
    obtain ⟨g1, g2, m, hm, g3⟩ := id hqB
    have hmn : m = n := by
      have k1 : (m - n : ℝ) * (q.1 - 1 / 3) = (q.2 - y) - n * (q.1 - x) := by rw [g3, h3]; ring
      have k2 : (x - 1 / 3) / 2 < q.1 - 1 / 3 := by linarith
      have k3 : (n + 1) * δ < (x - 1 / 3) / 2 := by linarith
      have k4 : n * (q.1 - x) ≤ n * δ := mul_le_mul_of_nonneg_left e1.2 (by linarith)
      have k5 : n * (-δ) ≤ n * (q.1 - x) := mul_le_mul_of_nonneg_left e1.1 (by linarith)
      have k6 : (m - n : ℝ) < 1 := by
        by_contra! hc
        nlinarith
      have k7 : (-1 : ℝ) < m - n := by
        by_contra! hc
        nlinarith
      have k8 : (m : ℝ) < n + 1 := by linarith
      have k9 : (n : ℝ) < m + 1 := by linarith
      norm_cast at k8 k9
      omega
    subst hmn
    refine ⟨(fun s : ℝ ↦ ((s, m * (s - 1 / 3)) : ℝ × ℝ)) '' uIcc x q.1, ?_,
      isPreconnected_uIcc.image _ (by fun_prop), ⟨x, left_mem_uIcc, Prod.ext rfl h3.symm⟩,
      ⟨q.1, right_mem_uIcc, Prod.ext rfl g3.symm⟩, ?_⟩
    · rintro _ ⟨s, hs, rfl⟩
      have hs1 : 1 / 3 < s := lt_of_lt_of_le (lt_min h1 g1) hs.1
      refine Or.inr (.base ⟨hs1, ?_, m, hm, rfl⟩)
      dsimp only
      have key {z w : ℝ} (hz : 1 / 3 < z) (hw : 4 * w ^ 2 ≤ z - 1 / 3)
          (hzw : w = m * (z - 1 / 3)) : 4 * (m : ℝ) ^ 2 * (z - 1 / 3) ≤ 1 := by
        rw [hzw] at hw
        exact le_of_mul_le_mul_right (by linarith : 4 * (m : ℝ) ^ 2 * (z - 1 / 3) * (z - 1 / 3) ≤
          1 * (z - 1 / 3)) (by linarith)
      have h7 : 4 * (m : ℝ) ^ 2 * (s - 1 / 3) ≤ 1 := by
        rcases le_max_iff.1 hs.2 with h | h
        · exact (mul_le_mul_of_nonneg_left (by linarith) (by positivity)).trans (key h1 h2 h3)
        · exact (mul_le_mul_of_nonneg_left (by linarith) (by positivity)).trans (key g1 g2 g3)
      nlinarith
    · rintro _ ⟨s, hs, rfl⟩
      have hs' : |s - x| ≤ δ := by
        have : s ∈ Icc (x - δ) (x + δ) :=
          uIcc_subset_Icc ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩ hs
        rw [abs_le]
        exact ⟨by linarith [this.1], by linarith [this.2]⟩
      have hm0 : (0 : ℝ) ≤ m := by linarith
      rw [dist_lt]
      dsimp only
      refine ⟨by nlinarith, ?_⟩
      rw [h3, show (m : ℝ) * (s - 1 / 3) - m * (x - 1 / 3) = m * (s - x) by ring, abs_mul,
        abs_of_nonneg hm0]
      have := mul_le_mul_of_nonneg_left hs' hm0
      linarith
  | @left x y h ih =>
    obtain ⟨δ, hδ, H⟩ := ih (ε := 3 * ε) (by linarith)
    have hx := h.bounds
    refine ⟨min (δ / 3) ((1 - x) / 3), lt_min (by linarith) (by linarith), fun q hq hqd ↦ ?_⟩
    obtain ⟨hd1, hd2⟩ := lt_min_iff.1 hqd
    rw [dist_lt, abs_lt, abs_lt] at hd1 hd2
    dsimp only at hd1 hd2
    obtain ⟨S, hS, hSp, hSx, hSq, hSd⟩ := H (3 * q.1, 3 * q.2)
      (mem_of_left hq (by linarith [hd2.1.2])) (by
        rw [dist_lt, abs_lt, abs_lt]
        dsimp only
        exact ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩)
    refine ⟨(fun p : ℝ × ℝ ↦ ((p.1 / 3, p.2 / 3) : ℝ × ℝ)) '' S, ?_,
      hSp.image _ (by fun_prop), ⟨_, hSx, rfl⟩, ⟨_, hSq, Prod.ext (by dsimp only; ring)
        (by dsimp only; ring)⟩, ?_⟩
    · rintro _ ⟨p, hp, rfl⟩
      exact left_mem (hS hp)
    · rintro _ ⟨p, hp, rfl⟩
      have := hSd p hp
      rw [dist_lt, abs_lt, abs_lt] at this ⊢
      dsimp only at this ⊢
      exact ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩
  | @right x y h ih =>
    obtain ⟨δ, hδ, H⟩ := ih (ε := 3 * ε) (by linarith)
    have hx := h.bounds
    refine ⟨min (δ / 3) (x / 3), lt_min (by linarith) (by linarith), fun q hq hqd ↦ ?_⟩
    obtain ⟨hd1, hd2⟩ := lt_min_iff.1 hqd
    rw [dist_lt, abs_lt, abs_lt] at hd1 hd2
    dsimp only at hd1 hd2
    obtain ⟨S, hS, hSp, hSx, hSq, hSd⟩ := H (3 * q.1 - 2, 3 * q.2)
      (mem_of_right hq (by linarith [hd2.1.1])) (by
        rw [dist_lt, abs_lt, abs_lt]
        dsimp only
        exact ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩)
    refine ⟨(fun p : ℝ × ℝ ↦ (((p.1 + 2) / 3, p.2 / 3) : ℝ × ℝ)) '' S, ?_,
      hSp.image _ (by fun_prop), ⟨_, hSx, rfl⟩, ⟨_, hSq, Prod.ext (by dsimp only; ring)
        (by dsimp only; ring)⟩, ?_⟩
    · rintro _ ⟨p, hp, rfl⟩
      exact right_mem (hS hp)
    · rintro _ ⟨p, hp, rfl⟩
      have := hSd p hp
      rw [dist_lt, abs_lt, abs_lt] at this ⊢
      dsimp only at this ⊢
      exact ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩

public instance connectedSpace_comb : ConnectedSpace comb := by
  refine isConnected_iff_connectedSpace.1 ⟨⟨(0, 0), axis_mem (by simp)⟩, ?_⟩
  refine isPreconnected_of_forall ((0, 0) : ℝ × ℝ) fun q hq ↦ ?_
  obtain ⟨S, hS, hSp, h0, hSq, -⟩ := axis_near (x := 0) (by simp) hq
    (lt_add_one (dist q ((0 : ℝ), (0 : ℝ))))
  exact ⟨S, hS, h0, hSq, hSp⟩

public instance locallyConnectedSpace_comb : LocallyConnectedSpace comb := by
  refine locallyConnectedSpace_iff_connected_subsets.2 ?_
  rintro ⟨⟨x, y⟩, hp⟩ U hU
  obtain ⟨ε, hε, hεU⟩ := Metric.mem_nhds_iff.1 hU
  obtain ⟨δ, hδ, H⟩ : ∃ δ > 0, ∀ q ∈ comb, dist q (x, y) < δ → ∃ S ⊆ comb, IsPreconnected S ∧
      (x, y) ∈ S ∧ q ∈ S ∧ ∀ s ∈ S, dist s (x, y) < ε := by
    rcases id hp with ⟨h1, h2⟩ | h
    · dsimp only at h1 h2
      subst h1
      refine ⟨ε / 2, by linarith, fun q hq hqd ↦ ?_⟩
      have := axis_near h2 hq hqd
      rwa [show 2 * (ε / 2) = ε by ring] at this
    · exact h.near hε
  have hx : (x, y) ∈ comb ∩ Metric.ball (x, y) ε := ⟨hp, Metric.mem_ball_self hε⟩
  refine ⟨Subtype.val ⁻¹' connectedComponentIn (comb ∩ Metric.ball (x, y) ε) (x, y), ?_, ?_, ?_⟩
  · filter_upwards [Metric.ball_mem_nhds _ hδ] with q hq
    obtain ⟨S, hS, hSp, h1, h2, h3⟩ := H q.val q.property hq
    have h4 : S ⊆ comb ∩ Metric.ball (x, y) ε := fun s hs ↦ ⟨hS hs, h3 s hs⟩
    exact hSp.subset_connectedComponentIn h1 h4 h2
  · rw [← IsInducing.subtypeVal.isPreconnected_image, Subtype.image_preimage_coe,
      inter_eq_right.2 ((connectedComponentIn_subset _ _).trans inter_subset_left)]
    exact isPreconnected_connectedComponentIn
  · exact fun q hq ↦ hεU (connectedComponentIn_subset _ _ hq).2

end TopologyByExample.OpenProblems.Resolved.FiniteToOneHomogeneous
