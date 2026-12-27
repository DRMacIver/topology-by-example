/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Smulian
public import Mathlib.Analysis.Convex.Uniform
import Mathlib.Topology.Order.IsLUB
import Mathlib.Topology.Order.MonotoneConvergence

/-!
# Reflexivity of uniformly convex Banach spaces

Uniform convexity makes every norm-minimizing sequence in a nonempty closed
convex set Cauchy. For a decreasing sequence of bounded such sets, the norms
of their minimizers increase to a finite limit. The same argument applied to
these minimizers yields a common point. The intersection characterization of
reflexivity gives the Milman–Pettis theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Metric

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E]

/-- A Clarkson bound on the unit sphere gives uniform convexity. -/
theorem uniformConvexSpace_of_clarkson (n : ℕ)
    (h : ∀ x : E, ‖x‖ = 1 → ∀ y : E, ‖y‖ = 1 → ‖x + y‖ ^ n + ‖x - y‖ ^ n ≤ 2 ^ n) :
    UniformConvexSpace E := by
  constructor
  intro ε hε
  have ht : Tendsto (fun t : ℝ ↦ t ^ n) (𝓝[<] 2) (𝓝 (2 ^ n)) :=
    (continuous_pow n).continuousWithinAt
  have hp : ∀ᶠ t : ℝ in 𝓝[<] 2, 0 < t :=
    (eventually_gt_nhds zero_lt_two).filter_mono nhdsWithin_le_nhds
  have hl := ht.eventually (eventually_gt_nhds (sub_lt_self (2 ^ n) (pow_pos hε n)))
  obtain ⟨t, htt, htp, ht'⟩ := (eventually_mem_nhdsWithin.and (hp.and hl)).exists
  refine ⟨2 - t, sub_pos.mpr htt, fun x hx y hy hxy ↦ ?_⟩
  rw [sub_sub_cancel]
  by_contra! hn
  have hle := (add_le_add (pow_le_pow_left₀ htp.le hn.le n)
    (pow_le_pow_left₀ hε.le hxy n)).trans (h x hx y hy)
  change 2 ^ n - ε ^ n < t ^ n at ht'
  linarith

/-- The fourth-power Clarkson inequality implies uniform convexity. -/
theorem uniformConvexSpace_of_clarkson_four
    (h : ∀ x y : E, ‖x + y‖ ^ 4 + ‖x - y‖ ^ 4 ≤ 8 * (‖x‖ ^ 4 + ‖y‖ ^ 4)) :
    UniformConvexSpace E := by
  refine uniformConvexSpace_of_clarkson 4 fun x hx y hy ↦ (h x y).trans ?_
  norm_num [hx, hy]

variable [NormedSpace ℝ E] [UniformConvexSpace E]

/-- Two vectors near a ball of radius r whose midpoint nearly attains radius r
are close. The same tolerance works above and below r. -/
theorem norm_sub_lt_of_norm_add_near (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [UniformConvexSpace E] {r ε : ℝ} (hr : 0 ≤ r) (hε : 0 < ε) :
    ∃ η : ℝ, 0 < η ∧ ∀ x y : E, ‖x‖ ≤ r + η → ‖y‖ ≤ r + η →
      2 * (r - η) ≤ ‖x + y‖ → ‖x - y‖ < ε := by
  rcases hr.eq_or_lt with he | hr
  · refine ⟨ε / 4, by positivity, fun x y hx hy _ ↦ ?_⟩
    linarith [norm_sub_le x y]
  obtain ⟨δ, hδ, h⟩ := exists_forall_closed_ball_dist_add_le_two_sub E
    (div_pos hε (add_pos hr zero_lt_one))
  let η := min 1 (δ * r / 8)
  have hη : 0 < η := lt_min zero_lt_one (by positivity)
  have hR : 0 < r + η := add_pos hr hη
  refine ⟨η, hη, fun x y hx hy hsum ↦ ?_⟩
  by_contra! hxy
  have hb (z : E) (hz : ‖z‖ ≤ r + η) : ‖(r + η)⁻¹ • z‖ ≤ 1 := by
    rwa [norm_smul_of_nonneg (inv_nonneg.mpr hR.le), ← div_eq_inv_mul, div_le_one hR]
  have hd : ε / (r + 1) ≤ ‖(r + η)⁻¹ • x - (r + η)⁻¹ • y‖ := by
    rw [← smul_sub, norm_smul_of_nonneg (inv_nonneg.mpr hR.le), ← div_eq_inv_mul]
    exact (div_le_div_of_nonneg_left hε.le hR
      (add_le_add_right (min_le_left _ _) _)).trans (div_le_div_of_nonneg_right hxy hR.le)
  have h' := h (hb x hx) (hb y hy) hd
  rw [← smul_add, norm_smul_of_nonneg (inv_nonneg.mpr hR.le), ← div_eq_inv_mul,
    div_le_iff₀ hR] at h'
  linarith [show η ≤ δ * r / 8 from min_le_right _ _, mul_pos hδ hr, mul_pos hδ hη]

private theorem cauchySeq_of_midpoints {u : ℕ → E} {r : ℝ}
    (hu : Tendsto (fun n ↦ ‖u n‖) atTop (𝓝 r))
    (hm : ∀ η : ℝ, 0 < η → ∃ N, ∀ m ≥ N, ∀ n ≥ N, 2 * (r - η) ≤ ‖u m + u n‖) :
    CauchySeq u := by
  have hr : 0 ≤ r := ge_of_tendsto' hu fun _ ↦ norm_nonneg _
  refine Metric.cauchySeq_iff.mpr fun ε hε ↦ ?_
  obtain ⟨η, hη, h⟩ := norm_sub_lt_of_norm_add_near E hr hε
  obtain ⟨N, hN⟩ := hm η hη
  obtain ⟨M, hM⟩ := eventually_atTop.mp (hu.eventually (eventually_le_nhds
    (lt_add_of_pos_right r hη)))
  refine ⟨max N M, fun m hm n hn ↦ ?_⟩
  rw [dist_eq_norm]
  exact h _ _ (hM m (le_max_right _ _ |>.trans hm)) (hM n (le_max_right _ _ |>.trans hn))
    (hN m (le_max_left _ _ |>.trans hm) n (le_max_left _ _ |>.trans hn))

omit [UniformConvexSpace E] in
private theorem le_norm_add {s : Set E} (hc : Convex ℝ s) {r : ℝ} (h : ∀ x ∈ s, r ≤ ‖x‖)
    {x y : E} (hx : x ∈ s) (hy : y ∈ s) : 2 * r ≤ ‖x + y‖ := by
  have hm := h _ (hc hx hy one_half_pos.le one_half_pos.le (by norm_num))
  rw [← smul_add, norm_smul_of_nonneg one_half_pos.le] at hm
  linarith

variable [CompleteSpace E]

/-- Every nonempty closed convex subset of a uniformly convex Banach space
contains a unique element of smallest norm. -/
theorem existsUnique_min_norm {s : Set E} (hn : s.Nonempty) (hs : IsClosed s) (hc : Convex ℝ s) :
    ∃! x, x ∈ s ∧ ∀ y ∈ s, ‖x‖ ≤ ‖y‖ := by
  let S : Set ℝ := (‖·‖) '' s
  have hb : BddBelow S := ⟨0, forall_mem_image.mpr fun _ _ ↦ norm_nonneg _⟩
  have hl : ∀ x ∈ s, sInf S ≤ ‖x‖ := fun _ hx ↦ csInf_le hb (mem_image_of_mem _ hx)
  obtain ⟨v, _, hv, hv'⟩ := exists_seq_tendsto_sInf (hn.image (‖·‖)) hb
  choose u hu he using hv'
  have ht : Tendsto (fun n ↦ ‖u n‖) atTop (𝓝 (sInf S)) := (funext he).symm ▸ hv
  have hcu : CauchySeq u := by
    refine cauchySeq_of_midpoints ht fun η hη ↦ ⟨0, fun m _ n _ ↦ ?_⟩
    exact le_norm_add hc (fun x hx ↦ (sub_le_self _ hη.le).trans (hl x hx)) (hu m) (hu n)
  obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete hcu
  have hxs := hs.mem_of_tendsto hx (Eventually.of_forall hu)
  have hmin : ∀ y ∈ s, ‖x‖ ≤ ‖y‖ :=
    fun y hy ↦ (tendsto_nhds_unique hx.norm ht).trans_le (hl y hy)
  refine ⟨x, ⟨hxs, hmin⟩, fun y hy ↦ ?_⟩
  by_contra h
  have hlt := (norm_midpoint_lt_iff (le_antisymm (hy.2 _ hxs) (hmin _ hy.1))).mpr h
  rw [norm_smul_of_nonneg one_half_pos.le] at hlt
  linarith [le_norm_add hc hy.2 hy.1 hxs]

/-- **Milman–Pettis theorem**. Every uniformly convex real Banach space is reflexive. -/
theorem isReflexive_of_uniformConvexSpace (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [UniformConvexSpace E] [CompleteSpace E] : IsReflexive E := by
  apply HasNestedIntersection.isReflexive
  intro F hF hs
  choose x hx hmin using fun n ↦
    (existsUnique_min_norm (hs n).1 (hs n).2.1 (hs n).2.2.1).exists
  have hm : Monotone (fun n ↦ ‖x n‖) := fun m n h ↦ hmin m _ (hF h (hx n))
  obtain ⟨R, hR⟩ := isBounded_iff_forall_norm_le.mp (hs 0).2.2.2
  have ht := tendsto_atTop_ciSup hm ⟨R, forall_mem_range.mpr fun n ↦
    hR _ (hF (Nat.zero_le n) (hx n))⟩
  have hcx : CauchySeq x := by
    refine cauchySeq_of_midpoints ht fun η hη ↦ ?_
    obtain ⟨N, hN⟩ := (ht.eventually (eventually_ge_nhds (sub_lt_self _ hη))).exists
    refine ⟨N, fun m hm n hn ↦ ?_⟩
    exact le_norm_add (hs N).2.2.1 (fun y hy ↦ hN.trans (hmin N y hy))
      (hF hm (hx m)) (hF hn (hx n))
  obtain ⟨z, hz⟩ := cauchySeq_tendsto_of_complete hcx
  exact ⟨z, mem_iInter.mpr fun n ↦ (hs n).2.1.mem_of_tendsto hz
    ((eventually_ge_atTop n).mono fun m hm ↦ hF hm (hx m))⟩

end TopologyByExample.Banach
