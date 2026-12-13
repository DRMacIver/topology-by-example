/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0928.Hyp

/-!
# Subcontinua meeting the ray

A connected height projection is an interval. Whenever its lowest
height is positive the whole subcontinuum is a graph interval.
Three sufficiently large tip coordinates force that interval to
contain an integer.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric Filter
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

open scoped Fin.CommRing

theorem los_nn (a : A) (i : L) : 0 ≤ loss a i := by
  obtain ⟨x, _, hx⟩ := (tip_max a i).1
  apply sub_nonneg.mpr
  rw [← hx]
  obtain ⟨j, t, ht, he⟩ := mem_iUnion.mp x.property.1.2
  change pos x i ≤ 1
  rw [show pos x = arm j t from he.symm, arm, Pi.single_apply]
  split
  · exact ht.2
  · norm_num

theorem hi_nn (a : A) : 0 ≤ hi a := by
  obtain ⟨x, _, hx⟩ := (hi_max a).1
  rw [← hx]
  exact x.property.1.1.1

theorem lo_nn (a : A) : 0 ≤ lo a := by
  obtain ⟨x, _, hx⟩ := (lo_min a).1
  rw [← hx]
  exact x.property.1.1.1

theorem lo_hi (a : A) : lo a ≤ hi a := (lo_min a).2 (hi_max a).1

theorem run_mem {a : A} {t : ℝ} (ht : 0 ≤ t)
    (hl : lo a ≤ z t) (hu : z t ≤ hi a) : run t ∈ pts a := by
  have hm := (a.property.image TbeOp0928.ht ht_c.continuousOn).isPreconnected.ordConnected
  obtain ⟨x, hx, he⟩ := hm.out (lo_min a).1 (hi_max a).1 ⟨hl, hu⟩
  rcases cases_X x with h | ⟨s, hs, rfl⟩
  · exact ((z_pos ht).ne' (he.symm.trans h)).elim
  · rw [run_ht hs] at he
    rwa [← z_anti.injOn hs ht he]

theorem tip_hit {a : A} {n : ℕ} (h : run n ∈ pts a) : loss a n = 0 := by
  have he := (tip_max a n).2 ⟨_, h, rfl⟩
  change pos (run n) n ≤ tip a n at he
  rw [run_pos (by positivity), walk_nat, arm, Pi.single_eq_same] at he
  exact le_antisymm (sub_nonpos.mpr he) (los_nn ..)

theorem lo_pos {a : A} (ha : 0 < hi a) (hn : ∃ i, 0 < loss a i) : 0 < lo a := by
  obtain ⟨i, h⟩ := hn
  obtain ⟨k, hk⟩ := exists_nat_gt (hi a)⁻¹
  let n := 3 * k + i.val
  have he : (n : L) = i := by
    apply Fin.ext
    rw [Fin.val_natCast]
    unfold n
    omega
  by_contra! hh
  have hp : z n ≤ hi a := (inv_le_comm₀ (by positivity) ha).mpr (by unfold n; push_cast; linarith)
  exact h.ne' (he ▸ tip_hit (run_mem (by positivity) (hh.trans (z_pos (by positivity)).le) hp))

/-- An interval specified by its two extremal heights. -/
structure Segment (a : A) (s t : ℝ) : Prop where
  start : 0 ≤ s
  order : s ≤ t
  first : hi a = z s
  last : lo a = z t

theorem segment_exists {a : A} (h : 0 < lo a) : ∃ s t, Segment a s t := by
  obtain ⟨x, _, hx⟩ := (hi_max a).1
  obtain ⟨y, _, hy⟩ := (lo_min a).1
  rcases cases_X x with e | ⟨s, hs, rfl⟩
  · linarith [lo_hi a]
  rcases cases_X y with e | ⟨t, ht, rfl⟩
  · linarith
  rw [run_ht hs] at hx
  rw [run_ht ht] at hy
  refine ⟨s, t, hs, ?_, hx.symm, hy.symm⟩
  by_contra! hh
  linarith [z_anti ht hs hh, lo_hi a]

theorem Segment.mem {a : A} {s t y : ℝ} (h : Segment a s t) (hy : y ∈ Icc s t) :
    run y ∈ pts a := by
  have hn := h.start.trans hy.1
  apply run_mem hn
  · rw [h.last]
    exact z_anti.antitoneOn hn (h.start.trans h.order) hy.2
  · rw [h.first]
    exact z_anti.antitoneOn h.start hn hy.1

theorem Segment.eq_image {a : A} {s t : ℝ} (h : Segment a s t) :
    pts a = run '' Icc s t := by
  refine Subset.antisymm ?_ (image_subset_iff.mpr fun _ => h.mem)
  intro x hx
  have hl := (lo_min a).2 ⟨x, hx, rfl⟩
  have hu := (hi_max a).2 ⟨x, hx, rfl⟩
  rw [h.first] at hu
  rw [h.last] at hl
  have ht := h.start.trans h.order
  rcases cases_X x with he | ⟨u, hu', rfl⟩
  · linarith [z_pos ht]
  rw [run_ht hu'] at hl hu
  refine ⟨u, ⟨?_, ?_⟩, rfl⟩
  · by_contra! he
    exact (z_anti hu' h.start he).not_ge hu
  · by_contra! he
    exact (z_anti ht hu' he).not_ge hl

theorem segment_of_bounds {s t : ℝ} (hs : 0 ≤ s) (hst : s ≤ t) :
    ∃ a, Segment a s t := by
  have hc := (isConnected_Icc hst).image run run_c.continuousOn
  let a : A := ⟨⟨⟨_, isCompact_Icc.image run_c⟩, hc.1⟩, hc⟩
  have ht := hs.trans hst
  refine ⟨a, hs, hst, ?_, ?_⟩
  · refine le_antisymm ?_ ((hi_max a).2 ⟨_, ⟨s, left_mem_Icc.mpr hst, rfl⟩, run_ht hs⟩)
    obtain ⟨x, hx, he⟩ := (hi_max a).1
    obtain ⟨u, hu, rfl⟩ := (show x ∈ run '' Icc s t from hx)
    rw [← he, run_ht (hs.trans hu.1)]
    exact z_anti.antitoneOn hs (hs.trans hu.1) hu.1
  · refine le_antisymm ((lo_min a).2 ⟨_, ⟨t, right_mem_Icc.mpr hst, rfl⟩, run_ht ht⟩) ?_
    obtain ⟨x, hx, he⟩ := (lo_min a).1
    obtain ⟨u, hu, rfl⟩ := (show x ∈ run '' Icc s t from hx)
    rw [← he, run_ht (hs.trans hu.1)]
    exact z_anti.antitoneOn (hs.trans hu.1) ht hu.2

theorem near_tip {a : A} {s t : ℝ} (h : Segment a s t) {i : L} (hp : loss a i < 1) :
    ∃ (y : ℝ) (n : ℕ), y ∈ Icc s t ∧ (n : L) = i ∧ loss a i = 2 * |y - n| := by
  obtain ⟨x, hx, he⟩ := (tip_max a i).1
  rw [h.eq_image] at hx
  obtain ⟨y, hy, rfl⟩ := hx
  change pos (run y) i = tip a i at he
  rw [run_pos (h.start.trans hy.1), walk, arm, Pi.single_apply] at he
  unfold loss at hp
  split at he
  · next hh =>
      refine ⟨y, ⌊y + 1 / 2⌋₊, hy, hh.symm, ?_⟩
      unfold loss
      linarith
  · linarith

theorem len {a : A} {s t : ℝ} (h : Segment a s t)
    (hp : ∀ i, loss a i < 1 / 2) : 1 ≤ t - s := by
  have hl (i : L) : ∃ n : ℕ, (n : L) = i ∧ s - 1 / 4 < n ∧ n < t + 1 / 4 := by
    obtain ⟨y, n, hy, hn, he⟩ := near_tip h (show loss a i < 1 by linarith [hp i])
    exact ⟨n, hn, by linarith [hy.1, hp i, le_abs_self (y - n)],
      by linarith [hy.2, hp i, neg_le_abs (y - n)]⟩
  obtain ⟨n, hn, n₁, n₂⟩ := hl 0
  obtain ⟨m, hm, m₁, m₂⟩ := hl 1
  obtain ⟨k, hk, k₁, k₂⟩ := hl 2
  by_contra! he
  have hd {u v : ℕ} (hu : (u : ℝ) < t + 1 / 4) (hv : s - 1 / 4 < v) : u < v + 2 := by
    exact_mod_cast (by linarith : (u : ℝ) < v + 2)
  have hn' := congrArg Fin.val hn
  have hm' := congrArg Fin.val hm
  have hk' := congrArg Fin.val hk
  simp only [Fin.val_natCast] at hn' hm' hk'
  have := hd n₂ m₁
  have := hd m₂ n₁
  have := hd k₂ m₁
  have := hd m₂ k₁
  have := hd k₂ n₁
  have := hd n₂ k₁
  omega

end TopologyByExample.OpenProblems.Solutions.TbeOp0928
