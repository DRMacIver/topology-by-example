/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Stages
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.ContinuousMap.Basic

/-!
# A weakly chainable uniquely arcwise connected continuum: local behaviour of paths

For the concrete model, inside `ℝ⁴`, of the continuum of M. Sobolewski
(*A weakly chainable uniquely arcwise connected continuum without the fixed point property*,
Fund. Math. 228 (2015), 81–86; read in full), three facts about paths in the
continuum:

* the sine lemma: a path through a point of a limit segment stays, nearby, in the plane of that
  segment (the pages oscillate between heights `1` and `-1` near the segments);
* the line lemma: a path through a point of the page `1` (resp. `-1`) stays nearby in that page
  together with the arm of the 5-od ending at `A` (resp. `C`), because the page index `c / ψ(a)`
  is continuous near such a point and takes values in the countable set `W`;
* the finite-stage lemma: the range of every path lies in one of the finite stages.

The model and the arguments are the agents' own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Real
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

namespace Uac

/-! ### Preliminaries -/

theorem exists_preconnected_nhds {t : I} {U : Set I} (hU : U ∈ 𝓝 t) :
    ∃ J ∈ 𝓝 t, IsPreconnected J ∧ J ⊆ U := by
  obtain ⟨a, b, -, hm, hs⟩ := exists_Icc_mem_subset_of_mem_nhds hU
  exact ⟨_, hm, isPreconnected_Icc, hs⟩

theorem continuousAt_sigma {a : ℝ} (ha : a ∈ Ioo (0 : ℝ) 2) : ContinuousAt sigma a := by
  have hm : 0 < min a (2 - a) := lt_min ha.1 (by linarith [ha.2])
  have hmin : Continuous fun x : ℝ ↦ min x (2 - x) := continuous_id.min (continuous_const.sub
    continuous_id)
  exact Real.continuous_cos.continuousAt.comp
    (continuousAt_const.div hmin.continuousAt hm.ne')

theorem continuousAt_omega {p : E4} (hp : p.1 ∈ Ioo (0 : ℝ) 2) : ContinuousAt omega p := by
  have hc : Continuous fun q : E4 ↦ psi q.1 := by unfold psi; fun_prop
  change ContinuousAt (fun q : E4 ↦ q.2.2.1 / psi q.1) p
  exact ContinuousAt.div (by fun_prop) hc.continuousAt (psi_pos hp).ne'

theorem continuousOn_omega : ContinuousOn omega {q : E4 | q.1 ∈ Ioo (0 : ℝ) 2} :=
  fun _ hp ↦ (continuousAt_omega hp).continuousWithinAt

theorem fst_mem_Icc_of_mem_Xset {q : E4} (h : q ∈ Xset) : q.1 ∈ Icc (0 : ℝ) 2 := by
  rcases mem_Xset.1 h with h | h | ⟨w, -, h⟩ | ⟨k, h⟩ | h
  · rw [(of_mem_segI h).1]; norm_num
  · rw [(of_mem_segI' h).1]; norm_num
  · exact Ioo_subset_Icc_self (fst_mem_Ioo_of_mem_line h)
  · rw [fst_of_mem_bridge h]; exact Ioo_subset_Icc_self (alpha_mem_Ioo _)
  · exact fst_mem_Icc_of_mem_fiveOd h

/-- Points of the continuum over `(0, 2)` off the 5-od satisfy `b = σ(a)`; on the 5-od
`b = -3` unless `a ∈ {0, 1, 2}`. -/
theorem b_of_mem_Xset {q : E4} (h : q ∈ Xset) (h0 : 0 < q.1) (h2 : q.1 < 2) (h1 : q.1 ≠ 1) :
    q.2.1 = sigma q.1 ∨ q.2.1 = -3 := by
  rcases mem_Xset.1 h with h | h | ⟨w, -, h⟩ | ⟨k, h⟩ | h
  · rw [(of_mem_segI h).1] at h0; exact (lt_irrefl _ h0).elim
  · rw [(of_mem_segI' h).1] at h2; exact (lt_irrefl _ h2).elim
  · exact Or.inl (b_eq_sigma_of_mem_line h)
  · exact Or.inl (b_eq_sigma_of_mem_bridge h)
  · right
    rcases mem_fiveOd.1 h with h | h | h | h | h
    · exact (h1 h.1).elim
    · rcases h.2.2 with h | h
      · rw [h.1] at h2; exact (lt_irrefl _ h2).elim
      · exact h.1
    · exact (h1 h.1).elim
    · rcases h.2.2 with h | h
      · rw [h.1] at h0; exact (lt_irrefl _ h0).elim
      · exact h.1
    · exact (h1 h.1).elim

/-! ### The sine lemma -/

theorem cos_pi_div_inv_even (n : ℕ) : Real.cos (π / (1 / (2 * (n : ℝ) + 2))) = 1 := by
  rw [div_div_eq_mul_div, div_one,
    show π * (2 * (n : ℝ) + 2) = ((2 * n + 2 : ℕ) : ℝ) * π by push_cast; ring,
    Real.cos_nat_mul_pi, Even.neg_one_pow ⟨n + 1, by ring⟩]

theorem cos_pi_div_inv_odd (n : ℕ) : Real.cos (π / (1 / (2 * (n : ℝ) + 3))) = -1 := by
  rw [div_div_eq_mul_div, div_one,
    show π * (2 * (n : ℝ) + 3) = ((2 * n + 3 : ℕ) : ℝ) * π by push_cast; ring,
    Real.cos_nat_mul_pi, Odd.neg_one_pow ⟨n + 1, by ring⟩]

/-- The core of the sine lemma: a coordinate `u ≥ 0` such that the points with `0 < u < 1` have
height `cos (π / u)` or `-3` cannot leave `0` along a path at a height above `-3`. -/
theorem eventually_eq_zero_of_sine {u : E4 → ℝ} (hu : Continuous u)
    (h0 : ∀ q ∈ Xset, 0 ≤ u q)
    (hX : ∀ q ∈ Xset, 0 < u q → u q < 1 → q.2.1 = Real.cos (π / u q) ∨ q.2.1 = -3)
    (γ : C(I, E4)) (hγ : range γ ⊆ Xset) {t : I} (ht : u (γ t) = 0) (hb : -3 < (γ t).2.1) :
    ∀ᶠ t' in 𝓝 t, u (γ t') = 0 := by
  set b0 := (γ t).2.1
  set η := min (1 / 2 : ℝ) ((b0 + 3) / 2) with hη
  have hη0 : 0 < η := lt_min (by norm_num) (by linarith)
  have hcb : Continuous fun t' ↦ (γ t').2.1 := by fun_prop
  have hcu : Continuous fun t' ↦ u (γ t') := hu.comp γ.continuous
  have hU : {t' | |(γ t').2.1 - b0| < η} ∩ {t' | u (γ t') < 1} ∈ 𝓝 t := by
    refine inter_mem ?_ ?_
    · exact (hcb.sub continuous_const).abs.continuousAt.preimage_mem_nhds
        (isOpen_Iio.mem_nhds (by simp [hη0]))
    · exact hcu.continuousAt.preimage_mem_nhds (isOpen_Iio.mem_nhds (by simp [ht]))
  obtain ⟨J, hJ, hJc, hJU⟩ := exists_preconnected_nhds hU
  filter_upwards [hJ] with t1 ht1
  by_contra hne
  have hpos : 0 < u (γ t1) := (h0 _ (hγ (mem_range_self t1))).lt_of_ne' hne
  have himg : IsPreconnected ((fun t' ↦ u (γ t')) '' J) := hJc.image _ hcu.continuousOn
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
  have hv1 : 1 / (2 * (n : ℝ) + 2) ∈ Icc 0 (u (γ t1)) := by
    refine ⟨by positivity, le_of_lt (lt_of_le_of_lt ?_ hn)⟩
    exact one_div_le_one_div_of_le (by positivity) (by linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)])
  have hv2 : 1 / (2 * (n : ℝ) + 3) ∈ Icc 0 (u (γ t1)) := by
    refine ⟨by positivity, le_of_lt (lt_of_le_of_lt ?_ hn)⟩
    exact one_div_le_one_div_of_le (by positivity) (by linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)])
  have hsub := himg.Icc_subset (mem_image_of_mem _ (mem_of_mem_nhds hJ))
    (mem_image_of_mem _ ht1)
  rw [ht] at hsub
  obtain ⟨t2, ht2J, ht2⟩ := hsub hv1
  obtain ⟨t3, ht3J, ht3⟩ := hsub hv2
  have key : ∀ t' ∈ J, ∀ v : ℝ, u (γ t') = v → 0 < v → (γ t').2.1 = Real.cos (π / v) := by
    intro t' ht' v hv hv0
    obtain ⟨(hb' : |(γ t').2.1 - b0| < η), (hu' : u (γ t') < 1)⟩ := hJU ht'
    rcases hX _ (hγ (mem_range_self t')) (hv ▸ hv0) hu' with h | h
    · rw [h, hv]
    · rw [h] at hb'
      have : η ≤ (b0 + 3) / 2 := min_le_right _ _
      rw [abs_lt] at hb'
      linarith [hb'.1]
  have e2 := key t2 ht2J _ ht2 (by positivity)
  have e3 := key t3 ht3J _ ht3 (by positivity)
  rw [cos_pi_div_inv_even] at e2
  rw [cos_pi_div_inv_odd] at e3
  have a2 : |(γ t2).2.1 - b0| < η := (hJU ht2J).1
  have a3 : |(γ t3).2.1 - b0| < η := (hJU ht3J).1
  rw [e2, abs_lt] at a2
  rw [e3, abs_lt] at a3
  have : η ≤ 1 / 2 := min_le_left _ _
  linarith [a2.1, a3.2]

theorem sine_left {q : E4} (h : q ∈ Xset) (h0 : 0 < q.1) (h1 : q.1 < 1) :
    q.2.1 = Real.cos (π / q.1) ∨ q.2.1 = -3 := by
  rcases b_of_mem_Xset h h0 (by linarith) (by linarith) with h | h
  · left; rw [h, sigma, min_eq_left (by linarith)]
  · exact Or.inr h

theorem sine_right {q : E4} (h : q ∈ Xset) (h0 : 0 < 2 - q.1) (h1 : 2 - q.1 < 1) :
    q.2.1 = Real.cos (π / (2 - q.1)) ∨ q.2.1 = -3 := by
  rcases b_of_mem_Xset h (by linarith) (by linarith) (by linarith) with h | h
  · left; rw [h, sigma, min_eq_right (by linarith)]
  · exact Or.inr h

/-! ### Neighbourhoods meeting few pieces -/

theorem bridges_nhds {p : E4} (hp : p.1 ∈ Ioo (0 : ℝ) 2) :
    ∃ K, ∀ᶠ q in 𝓝 p, q.1 ∈ Ioo (0 : ℝ) 2 ∧ ∀ k, q ∈ bridge k → k < K := by
  set δ := min p.1 (2 - p.1) / 2 with hδ
  have hm : 0 < min p.1 (2 - p.1) := lt_min hp.1 (by linarith [hp.2])
  have hδ0 : 0 < δ := by positivity
  have hle1 : min p.1 (2 - p.1) ≤ p.1 := min_le_left _ _
  have hle2 : min p.1 (2 - p.1) ≤ 2 - p.1 := min_le_right _ _
  obtain ⟨K, hK⟩ := eventually_alpha_sk hδ0
  refine ⟨K, ?_⟩
  have hN : ∀ᶠ q in 𝓝 p, q.1 ∈ Ioo δ (2 - δ) :=
    continuous_fst.continuousAt.preimage_mem_nhds
      (isOpen_Ioo.mem_nhds ⟨by linarith, by linarith⟩)
  filter_upwards [hN] with q hq
  refine ⟨⟨by linarith [hq.1], by linarith [hq.2]⟩, fun k hk ↦ ?_⟩
  by_contra hlt
  rw [fst_of_mem_bridge hk] at hq
  rcases hK k (not_lt.1 hlt) with h | h
  · linarith [hq.1]
  · linarith [hq.2]

theorem avoid_bridges {p : E4} (hp : p.1 ∈ Ioo (0 : ℝ) 2) (hb : ∀ k, p ∉ bridge k) :
    ∀ᶠ q in 𝓝 p, q.1 ∈ Ioo (0 : ℝ) 2 ∧ ∀ k, q ∉ bridge k := by
  obtain ⟨K, hK⟩ := bridges_nhds hp
  have hc : IsClosed (⋃ k ∈ Iio K, bridge k) :=
    ((finite_Iio K).isCompact_biUnion fun k _ ↦ isCompact_bridge k).isClosed
  have hp' : p ∈ (⋃ k ∈ Iio K, bridge k)ᶜ := by
    simp only [mem_compl_iff, mem_iUnion, not_exists]
    exact fun k _ ↦ hb k
  filter_upwards [hK, hc.isOpen_compl.mem_nhds hp'] with q hq hq'
  refine ⟨hq.1, fun k hk ↦ hq' ?_⟩
  exact mem_iUnion₂.2 ⟨k, hq.2 k hk, hk⟩

theorem not_mem_bridge_of_line {w0 : ℝ} (hw0 : w0 = 1 ∨ w0 = -1) {p : E4} (hp : p ∈ line w0)
    (k : ℕ) : p ∉ bridge k := by
  intro h
  obtain ⟨-, h2 | h2⟩ := mem_bridge_line h hp <;> rcases hw0 with rfl | rfl
  · exact acc_ne_one _ h2.symm
  · exact acc_ne_neg_one _ h2.symm
  · exact acc_ne_one _ h2.symm
  · exact acc_ne_neg_one _ h2.symm

theorem psi_one : psi 1 = 1 := by norm_num [psi]

theorem fiveOd_nhds_line {w0 : ℝ} (hw0 : w0 = 1 ∨ w0 = -1) {p : E4} (hp : p ∈ line w0) :
    ∀ᶠ q in 𝓝 p, q ∈ fiveOd → ArmP w0 q ∧ omega q = w0 := by
  by_cases hpf : p ∈ fiveOd
  · obtain ⟨s0, rfl⟩ := hp
    obtain ⟨rfl, -⟩ := pt_mem_fiveOd hpf
    beta_reduce
    rw [pt_zero]
    have e1 : ∀ᶠ q in 𝓝 (((1 : ℝ), (-1 : ℝ), w0, (0 : ℝ)) : E4), |q.1 - 1| < 1 / 2 :=
      ContinuousAt.eventually_lt (by fun_prop) continuousAt_const (by norm_num)
    have e2 : ∀ᶠ q in 𝓝 (((1 : ℝ), (-1 : ℝ), w0, (0 : ℝ)) : E4), |q.2.1 + 1| < 1 / 2 :=
      ContinuousAt.eventually_lt (by fun_prop) continuousAt_const (by norm_num)
    have e3 : ∀ᶠ q in 𝓝 (((1 : ℝ), (-1 : ℝ), w0, (0 : ℝ)) : E4), |q.2.2.1 - w0| < 1 / 2 :=
      ContinuousAt.eventually_lt (by fun_prop) continuousAt_const (by norm_num)
    filter_upwards [e1, e2, e3] with q h1 h2 h3 hq
    rw [abs_lt] at h1 h2 h3
    have key : ∀ m : ℝ, (m = 1 ∨ m = -1 ∨ m = 2) → ArmP m q → ArmP w0 q ∧ omega q = w0 := by
      intro m hm hA
      obtain ⟨ha, hb, hc, hd⟩ := hA
      rw [gA_of_le (by linarith [h2.1]), mul_one] at hc
      have hmw : m = w0 := by
        rw [hc] at h3
        rcases hm with rfl | rfl | rfl <;> rcases hw0 with rfl | rfl <;>
          first | rfl | norm_num at h3
      subst hmw
      refine ⟨⟨ha, hb, by rw [gA_of_le (by linarith [h2.1]), mul_one, hc], hd⟩, ?_⟩
      simp only [omega, ha, hc, psi_one, div_one]
    rcases mem_fiveOd.1 hq with h | h | h | h | h
    · exact key 1 (Or.inl rfl) h
    · rcases h.2.2 with h | h
      · rw [h.1] at h1; norm_num at h1
      · rw [h.1] at h2; norm_num at h2
    · exact key (-1) (Or.inr (Or.inl rfl)) h
    · rcases h.2.2 with h | h
      · rw [h.1] at h1; norm_num at h1
      · rw [h.1] at h2; norm_num at h2
    · exact key 2 (Or.inr (Or.inr rfl)) h
  · filter_upwards [isCompact_fiveOd.isClosed.isOpen_compl.mem_nhds hpf] with q hq hq'
    exact (hq hq').elim

/-! ### The line lemma -/

/-- **Line lemma.** A path in the continuum through a point of the page `w0 = ±1` stays, near
that time, in the page together with the arm of the 5-od ending on it. -/
theorem eventually_line_pm {w0 : ℝ} (hw0 : w0 = 1 ∨ w0 = -1) (γ : C(I, E4))
    (hγ : range γ ⊆ Xset) {t : I} (ht : γ t ∈ line w0) :
    ∀ᶠ t' in 𝓝 t, γ t' ∈ line w0 ∪ {q | ArmP w0 q} := by
  have hpI := fst_mem_Ioo_of_mem_line ht
  have hN := (avoid_bridges hpI (not_mem_bridge_of_line hw0 ht)).and (fiveOd_nhds_line hw0 ht)
  have hw0W : w0 ∈ W := by rcases hw0 with rfl | rfl; exacts [one_mem_W, neg_one_mem_W]
  set N := {q : E4 | (q.1 ∈ Ioo (0 : ℝ) 2 ∧ ∀ k, q ∉ bridge k) ∧
    (q ∈ fiveOd → ArmP w0 q ∧ omega q = w0)} with hNdef
  have claim : ∀ q ∈ N, q ∈ Xset →
      omega q ∈ W ∧ (omega q = w0 → q ∈ line w0 ∪ {q | ArmP w0 q}) := by
    rintro q ⟨⟨hq1, hqb⟩, hqf⟩ hqX
    rcases mem_Xset.1 hqX with h | h | ⟨w, hw, h⟩ | ⟨k, h⟩ | h
    · rw [(of_mem_segI h).1] at hq1; exact (lt_irrefl _ hq1.1).elim
    · rw [(of_mem_segI' h).1] at hq1; exact (lt_irrefl _ hq1.2).elim
    · rw [omega_of_mem_line h]
      exact ⟨hw, fun e ↦ Or.inl (e ▸ h)⟩
    · exact (hqb k h).elim
    · obtain ⟨hA, ho⟩ := hqf h
      rw [ho]; exact ⟨hw0W, fun _ ↦ Or.inr hA⟩
  have hpre : γ ⁻¹' N ∈ 𝓝 t := γ.continuous.continuousAt.preimage_mem_nhds hN
  obtain ⟨J, hJ, hJc, hJN⟩ := exists_preconnected_nhds hpre
  have hcont : ContinuousOn (fun t' ↦ omega (γ t')) J :=
    continuousOn_omega.comp γ.continuous.continuousOn fun t' ht' ↦ (hJN ht').1.1
  have hsub : (fun t' ↦ omega (γ t')) '' J ⊆ W := by
    rintro _ ⟨t', ht', rfl⟩
    exact (claim _ (hJN ht') (hγ (mem_range_self t'))).1
  have hss := countable_W.isTotallyDisconnected _ hsub (hJc.image _ hcont)
  filter_upwards [hJ] with t' ht'
  have he : omega (γ t') = w0 := by
    have := hss (mem_image_of_mem _ ht') (mem_image_of_mem _ (mem_of_mem_nhds hJ))
    rw [this, omega_of_mem_line ht]
  exact (claim _ (hJN ht') (hγ (mem_range_self t'))).2 he

/-! ### The finite-stage lemma -/

theorem mem_stage_of_fst_eq_zero {q : E4} (h : q ∈ Xset) (h0 : q.1 = 0) (n : ℕ) :
    q ∈ stage n := by
  rcases mem_Xset.1 h with h | h | ⟨w, -, h⟩ | ⟨k, h⟩ | h
  · exact segI_subset_stage n (Or.inl h)
  · rw [(of_mem_segI' h).1] at h0; norm_num at h0
  · have := fst_mem_Ioo_of_mem_line h; rw [h0] at this; exact (lt_irrefl _ this.1).elim
  · have := alpha_mem_Ioo (sk k); rw [← fst_of_mem_bridge h, h0] at this
    exact (lt_irrefl _ this.1).elim
  · exact fiveOd_subset_stage n h

theorem mem_stage_of_fst_eq_two {q : E4} (h : q ∈ Xset) (h2 : q.1 = 2) (n : ℕ) :
    q ∈ stage n := by
  rcases mem_Xset.1 h with h | h | ⟨w, -, h⟩ | ⟨k, h⟩ | h
  · rw [(of_mem_segI h).1] at h2; norm_num at h2
  · exact segI_subset_stage n (Or.inr h)
  · have := fst_mem_Ioo_of_mem_line h; rw [h2] at this; exact (lt_irrefl _ this.2).elim
  · have := alpha_mem_Ioo (sk k); rw [← fst_of_mem_bridge h, h2] at this
    exact (lt_irrefl _ this.2).elim
  · exact fiveOd_subset_stage n h

theorem fst_mem_Ioo_of_far {p : E4} (hp : p ∈ Xset) (h1 : p ∉ line 1) (h2 : p ∉ line (-1))
    (h3 : p ∉ segI) (h4 : p ∉ segI') (hb : -1 ≤ p.2.1) : p.1 ∈ Ioo (0 : ℝ) 2 := by
  rcases mem_Xset.1 hp with h | h | ⟨w, -, h⟩ | ⟨k, h⟩ | h
  · exact (h3 h).elim
  · exact (h4 h).elim
  · exact fst_mem_Ioo_of_mem_line h
  · rw [fst_of_mem_bridge h]; exact alpha_mem_Ioo _
  · have hb' : p.2.1 = -1 := le_antisymm (b_le_of_mem_fiveOd h) hb
    rcases eq_of_mem_fiveOd_b h hb' with rfl | rfl | rfl | rfl | rfl
    · exact (h1 (by rw [← pt_zero]; exact pt_mem_line 0 1)).elim
    · exact (h4 ⟨-1, ⟨le_rfl, by norm_num⟩, rfl⟩).elim
    · exact (h2 (by rw [← pt_zero]; exact pt_mem_line 0 (-1))).elim
    · exact (h3 ⟨-1, ⟨le_rfl, by norm_num⟩, rfl⟩).elim
    · norm_num

theorem abs_gap {x y ε : ℝ} (hε : ε = |x - 1| / 2) (hy1 : 1 < y) (hy2 : y < 1 + ε) :
    ¬|y - x| < ε := by
  intro h
  rw [abs_lt] at h
  rcases le_total 1 x with hx | hx
  · rw [abs_of_nonneg (by linarith)] at hε; linarith [h.1]
  · rw [abs_of_nonpos (by linarith)] at hε; linarith [h.2]

/-- Away from the pages `±1` and the limit segments, a neighbourhood of a point of the continuum
meets it only inside some stage. -/
theorem local_stage {p : E4} (hp : p ∈ Xset) (h1 : p ∉ line 1) (h2 : p ∉ line (-1))
    (h3 : p ∉ segI) (h4 : p ∉ segI') : ∃ n, ∀ᶠ q in 𝓝 p, q ∈ Xset → q ∈ stage n := by
  by_cases hb : p.2.1 < -1
  · refine ⟨0, ?_⟩
    have e : ∀ᶠ q in 𝓝 p, q.2.1 < -1 :=
      ContinuousAt.eventually_lt (by fun_prop) continuousAt_const hb
    filter_upwards [e] with q hq hqX
    rcases mem_Xset.1 hqX with h | h | ⟨w, -, h⟩ | ⟨k, h⟩ | h
    · linarith [(of_mem_segI h).2.1.1]
    · linarith [(of_mem_segI' h).2.1.1]
    · linarith [neg_one_le_b_of_mem_line h]
    · rw [b_of_mem_bridge h] at hq; norm_num at hq
    · exact fiveOd_subset_stage 0 h
  have ha := fst_mem_Ioo_of_far hp h1 h2 h3 h4 (not_lt.1 hb)
  obtain ⟨K, hK⟩ := bridges_nhds ha
  by_cases hw : |omega p| = 1
  · have hnl : ¬(p.2.2.2 = 0 ∧ p.2.1 = sigma p.1) := by
      rintro ⟨hd, hs⟩
      have hl := mem_line_omega ha hs hd
      rcases abs_eq (zero_le_one) |>.1 hw with e | e
      · exact h1 (e ▸ hl)
      · exact h2 (e ▸ hl)
    have e : ∀ᶠ q in 𝓝 p, ¬(q.2.2.2 = 0 ∧ q.2.1 = sigma q.1) := by
      by_cases hd : p.2.2.2 = 0
      · have hs : p.2.1 - sigma p.1 ≠ 0 := sub_ne_zero.2 fun h ↦ hnl ⟨hd, h⟩
        have hc : ContinuousAt (fun q : E4 ↦ q.2.1 - sigma q.1) p :=
          continuousAt_snd.fst.sub ((continuousAt_sigma ha).comp continuousAt_fst)
        filter_upwards [hc.eventually_ne hs] with q hq
        exact fun h ↦ hq (sub_eq_zero.2 h.2)
      · have hc : ContinuousAt (fun q : E4 ↦ q.2.2.2) p := by fun_prop
        filter_upwards [hc.eventually_ne hd] with q hq
        exact fun h ↦ hq h.1
    refine ⟨K, ?_⟩
    filter_upwards [hK, e] with q hq he hqX
    rcases mem_Xset.1 hqX with h | h | ⟨w, -, h⟩ | ⟨k, h⟩ | h
    · exact segI_subset_stage K (Or.inl h)
    · exact segI_subset_stage K (Or.inr h)
    · exact (he ⟨d_eq_zero_of_mem_line h, b_eq_sigma_of_mem_line h⟩).elim
    · exact bridge_subset_stage (hq.2 k h) h
    · exact fiveOd_subset_stage K h
  · set ε := |(|omega p|) - 1| / 2 with hε
    have hε0 : 0 < ε := by
      have : |omega p| - 1 ≠ 0 := sub_ne_zero.2 hw
      positivity
    obtain ⟨K', hK'⟩ := eventually_abs_acc_lt hε0
    have e : ∀ᶠ q in 𝓝 p, |(|omega q|) - (|omega p|)| < ε := by
      have hc : ContinuousAt (fun q ↦ |(|omega q|) - (|omega p|)|) p :=
        ((continuousAt_omega ha).abs.sub continuousAt_const).abs
      exact hc.eventually_lt continuousAt_const (by simp [hε0])
    refine ⟨K + K', ?_⟩
    filter_upwards [hK, e] with q hq he hqX
    rcases mem_Xset.1 hqX with h | h | ⟨w, hw', h⟩ | ⟨k, h⟩ | h
    · exact segI_subset_stage _ (Or.inl h)
    · exact segI_subset_stage _ (Or.inr h)
    · rw [omega_of_mem_line h] at he
      rcases hw' with rfl | rfl | ⟨k, rfl⟩
      · exact line_one_subset_stage _ (Or.inl h)
      · exact line_one_subset_stage _ (Or.inr h)
      · by_cases hk : k < K'
        · exact line_acc_subset_stage (by omega) h
        · exact (abs_gap hε (one_lt_abs_acc k) (hK' k (not_lt.1 hk)) he).elim
    · exact bridge_subset_stage (by have := hq.2 k h; omega) h
    · exact fiveOd_subset_stage _ h

end Uac

open Uac

/-- **Sine lemma at `a = 0`.** A path in the continuum through a point with `a = 0` and `b > -3`
stays in the hyperplane `a = 0` near that time. -/
theorem eventually_fst_eq_zero (γ : C(I, E4)) (hγ : range γ ⊆ Xset) {t : I}
    (h0 : (γ t).1 = 0) (hb : -3 < (γ t).2.1) : ∀ᶠ t' in 𝓝 t, (γ t').1 = 0 :=
  eventually_eq_zero_of_sine continuous_fst (fun _ h ↦ (fst_mem_Icc_of_mem_Xset h).1)
    (fun _ h h0 h1 ↦ sine_left h h0 h1) γ hγ h0 hb

/-- **Sine lemma at `a = 2`.** A path in the continuum through a point with `a = 2` and `b > -3`
stays in the hyperplane `a = 2` near that time. -/
theorem eventually_fst_eq_two (γ : C(I, E4)) (hγ : range γ ⊆ Xset) {t : I}
    (h2 : (γ t).1 = 2) (hb : -3 < (γ t).2.1) : ∀ᶠ t' in 𝓝 t, (γ t').1 = 2 := by
  have := eventually_eq_zero_of_sine (u := fun q ↦ 2 - q.1) (by fun_prop)
    (fun _ h ↦ by linarith [(fst_mem_Icc_of_mem_Xset h).2])
    (fun _ h h0 h1 ↦ sine_right h h0 h1) γ hγ (by simp [h2]) hb
  filter_upwards [this] with t' ht'
  linarith

/-- **Finite-stage lemma.** The range of a path in the continuum lies in a finite stage. -/
theorem exists_stage (γ : C(I, E4)) (hγ : range γ ⊆ Xset) : ∃ n, range γ ⊆ stage n := by
  have hloc : ∀ t, ∃ n, ∀ᶠ t' in 𝓝 t, γ t' ∈ stage n := by
    intro t
    have hX : ∀ t', γ t' ∈ Xset := fun t' ↦ hγ (mem_range_self t')
    by_cases hI : γ t ∈ segI
    · obtain ⟨h0, hb, -⟩ := of_mem_segI hI
      refine ⟨0, ?_⟩
      filter_upwards [eventually_fst_eq_zero γ hγ h0 (by linarith [hb.1])] with t' ht'
      exact mem_stage_of_fst_eq_zero (hX t') ht' 0
    by_cases hI' : γ t ∈ segI'
    · obtain ⟨h2, hb, -⟩ := of_mem_segI' hI'
      refine ⟨0, ?_⟩
      filter_upwards [eventually_fst_eq_two γ hγ h2 (by linarith [hb.1])] with t' ht'
      exact mem_stage_of_fst_eq_two (hX t') ht' 0
    by_cases hl : γ t ∈ line 1
    · refine ⟨0, ?_⟩
      filter_upwards [eventually_line_pm (Or.inl rfl) γ hγ hl] with t' ht'
      rcases ht' with h | h
      · exact line_one_subset_stage 0 (Or.inl h)
      · exact fiveOd_subset_stage 0 (Or.inl (Or.inl (Or.inl (Or.inl (armA_eq ▸ h)))))
    by_cases hl' : γ t ∈ line (-1)
    · refine ⟨0, ?_⟩
      filter_upwards [eventually_line_pm (Or.inr rfl) γ hγ hl'] with t' ht'
      rcases ht' with h | h
      · exact line_one_subset_stage 0 (Or.inr h)
      · exact fiveOd_subset_stage 0 (Or.inl (Or.inl (Or.inr (armC_eq ▸ h))))
    obtain ⟨n, hn⟩ := local_stage (hX t) hl hl' hI hI'
    exact ⟨n, (γ.continuous.tendsto t).eventually hn |>.mono fun t' h ↦ h (hX t')⟩
  choose n hn using hloc
  obtain ⟨s, -, hs⟩ := isCompact_univ.elim_nhds_subcover (fun t ↦ {t' | γ t' ∈ stage (n t)})
    fun t _ ↦ hn t
  refine ⟨s.sup n, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨t, ht, hx⟩ := mem_iUnion₂.1 (hs (mem_univ x))
  exact stage_mono (Finset.le_sup ht) hx

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum
