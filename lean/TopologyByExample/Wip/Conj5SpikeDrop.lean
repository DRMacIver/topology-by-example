/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5SpikeStages

/-!
# Recovering a boundary of prescribed height

Fix a neighborhood of a point where the limiting coordinate exceeds a
positive threshold q from the schedule. Every sufficiently near unmarked
point below q is trapped in a ball in this neighborhood. On the sphere
of radius (2 + q) times the stage radius the coordinate stays at q.
Throughout the ball the limiting coordinate at unmarked points is at most q.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Metric Filter

namespace TopologyByExample.Conj5Spikes

namespace Schedule

variable {X ι : Type*} [MetricSpace X] {e : ι → X} (s : Schedule e)

omit s in
private theorem near_small_balls {u : ℕ → ℝ} (hu : Tendsto u atTop (𝓝 0))
    {x : X} {U : Set X} (hU : U ∈ 𝓝 x) :
    ∃ N : ℕ, ∀ᶠ y in 𝓝 x, ∀ n ≥ N, ∀ z : X, dist y z < u n → closedBall z (u n) ⊆ U := by
  obtain ⟨δ, hd, hs⟩ := Metric.mem_nhds_iff.mp hU
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    (hu.eventually (gt_mem_nhds (show 0 < δ / 3 by positivity)))
  refine ⟨N, ?_⟩
  filter_upwards [ball_mem_nhds x (show 0 < δ / 3 by positivity)] with y hy n hn z hz w hw
  apply hs
  rw [mem_ball]
  have h := dist_triangle_right w y z
  rw [mem_closedBall] at hw
  rw [mem_ball] at hy
  linarith [hN n hn, dist_triangle w y x]

variable [DecidableEq ι]

private theorem crossing {i : ι} {y : X} {k N : ℕ}
    (hy : y ≠ e i) (hq : s.q k ≤ s.stage N i y) (hl : s.value i y < s.q k) :
    ∃ n ≥ N, s.q k ≤ s.stage n i y ∧ s.stage (n + 1) i y < s.q k := by
  obtain ⟨m, hm, hlt⟩ := ((eventually_ge_atTop N).and
    ((s.tends hy).eventually (gt_mem_nhds hl))).exists
  induction m, hm using Nat.le_induction with
  | base => exact (not_lt.mpr hq hlt).elim
  | succ m hm ih =>
    rcases lt_or_ge (s.stage m i y) (s.q k) with h | h
    · exact ih h
    · exact ⟨m, hm, h, hlt⟩

/-- Witnesses to a limiting drop through the threshold can be surrounded by
a small ball whose boundary is fixed exactly at the threshold. -/
theorem drop_ball {i : ι} {x : X} (hx : x ≠ e i) {k : ℕ}
    (hq : s.q k < s.value i x) {U : Set X} (hU : U ∈ 𝓝 x) :
    ∀ᶠ y in 𝓝 x, y ∉ range e → s.value i y < s.q k →
      ∃ (z : X) (r : ℝ), y ∈ ball z r ∧ closedBall z r ⊆ U ∧
        (∀ w ∈ closedBall z r, w ∉ range e → s.value i w ≤ s.q k) ∧
        (∀ w ∈ sphere z r, w ∉ range e ∧ s.value i w = s.q k) := by
  have hp := s.qpos k
  have hl := s.qlt k
  obtain ⟨a, ha⟩ := s.decreases hx
  have lim : Tendsto (fun n ↦ 3 * s.r n) atTop (𝓝 0) := by simpa using s.lim.const_mul 3
  obtain ⟨b, hb⟩ := near_small_balls lim (inter_mem hU (inter_mem (isOpen_ne.mem_nhds hx) ha))
  obtain ⟨N, hN, hn⟩ := ((eventually_ge_atTop (max k (max a b))).and
    ((s.tends hx).eventually (lt_mem_nhds hq))).exists
  filter_upwards [hb, (s.continuous_stage N i).continuousAt (lt_mem_nhds hn)] with y hy hy'
  intro hyu hyq
  obtain ⟨n, hnN, hhi, hlo⟩ := s.crossing (fun he ↦ hyu ⟨i, he.symm⟩) (le_of_lt hy') hyq
  have hrad : s.rad n y < 2 + s.q k := by
    by_contra! h
    exact hlo.not_ge ((s.threshold n k i y).mpr (.inl ⟨hhi, h⟩))
  have hr := s.rpos n
  have hyb : dist y (s.center n) < 3 * s.r n :=
    s.radial_lt.mp (hrad.trans (by linarith))
  have hk : k ≤ n := by omega
  have hbig := hy n (by omega) (s.center n) hyb
  let r := (2 + s.q k) * s.r n
  have hsub : closedBall (s.center n) r ⊆ closedBall (s.center n) (3 * s.r n) :=
    closedBall_subset_closedBall (mul_le_mul_of_nonneg_right (by linarith) hr.le)
  refine ⟨s.center n, r, s.radial_lt.mp hrad, hsub.trans (hbig.trans inter_subset_left), ?_, ?_⟩
  · intro w hw hw'
    have hanti := (hbig (hsub hw)).2.2
    have hwq : s.rad n w ≤ 2 + s.q k := (div_le_iff₀ hr).mpr hw
    have hstage : s.stage (n + 1) i w ≤ s.q k := by
      by_cases h : i = s.idx n
      · have hcen : s.center n ≠ e i := (hbig (mem_closedBall_self (by positivity))).2.1
        exact (hcen (by rw [center, h])).elim
      · simp only [stage, ite_eq_right h]
        exact max_le (min_le_of_right_le (max_le hp.le (by linarith))) hp.le
    exact le_of_tendsto (s.tends (fun he ↦ hw' ⟨i, he.symm⟩))
      (eventually_atTop.mpr ⟨n + 1, fun m hm ↦ (hanti (n+1) (by omega) m hm).trans hstage⟩)
  · intro w hw
    have he : s.rad n w = 2 + s.q k := s.radial_eq.mpr hw
    have hg := (s.constant_on_ball hk i hyb.le (mem_closedBall.mp
      (hsub (sphere_subset_closedBall hw)))).mp hhi
    refine ⟨?_, ?_⟩
    · rintro ⟨j, rfl⟩
      exact s.miss j n k _ (.inr (.inr (.inl rfl))) hw
    · rw [s.value_stable hk (.inr (.inr (.inl rfl))) he i,
        s.outer i (by linarith), he, add_sub_cancel_left, min_eq_right hg]

private theorem origin (n : ℕ) {y : X} {i : ι} (h : 0 < s.stage n i y) :
    ∃ j, s.idx j = i ∧ s.rad j y < 2 := by
  induction n with
  | zero => simp [stage] at h
  | succ n ih =>
    rcases lt_or_ge (s.rad n y) 2 with hr | hr
    · rw [s.inner i hr.le] at h
      split at h
      · exact ⟨n, by symm; assumption, hr⟩
      · exact (lt_irrefl _ h).elim
    · rw [s.outer i hr, lt_min_iff] at h
      exact ih h.1

/-- Near a point of height zero, a point of substantial height must lie
in a small ball whose boundary has height zero. -/
theorem rise_ball {x : X} (hx : x ∉ range e) (hz : ∀ i, s.value i x = 0)
    {ε : ℝ} (hε : 0 < ε) {U : Set X} (hU : U ∈ 𝓝 x) :
    ∀ᶠ y in 𝓝 x, y ∉ range e → ∀ i, ε ≤ s.value i y →
      ∃ (z : X) (r : ℝ), y ∈ ball z r ∧ closedBall z r ⊆ U ∧
        ∀ w ∈ sphere z r, w ∉ range e ∧ ∀ j, s.value j w = 0 := by
  have lim : Tendsto (fun n ↦ 2 * s.r n) atTop (𝓝 0) := by simpa using s.lim.const_mul 2
  obtain ⟨N, hN⟩ := near_small_balls lim hU
  have hsmall : ∀ᶠ y in 𝓝 x, ∀ n ∈ Finset.range N, s.value (s.idx n) y < ε := by
    rw [eventually_all_finset]
    exact fun n _ ↦ s.upper (fun he ↦ hx ⟨_, he.symm⟩) (by rwa [hz])
  filter_upwards [hN, hsmall] with y hy hy'
  intro hyu i hi
  obtain ⟨m, hm⟩ := ((s.tends (fun he ↦ hyu ⟨i, he.symm⟩)).eventually
    (lt_mem_nhds (hε.trans_le hi))).exists
  obtain ⟨n, hni, hrad⟩ := s.origin m hm
  have hn : N ≤ n := by
    by_contra! ha
    exact (hy' n (Finset.mem_range.mpr ha)).not_ge (hni.symm ▸ hi)
  have hb := s.radial_lt.mp hrad
  refine ⟨_, _, hb, hy n hn _ hb, fun w hw ↦ ⟨?_, fun j ↦ ?_⟩⟩
  · rintro ⟨i, rfl⟩
    exact s.miss i n 0 _ (.inr (.inl rfl)) hw
  · have he : s.rad n w = 2 := s.radial_eq.mpr hw
    rw [s.value_stable (Nat.zero_le n) (.inr (.inl rfl)) he j, s.inner j he.le, he]
    simp

/-- Arbitrarily small spheres around a marked point have exactly its value. -/
theorem marked_sphere (i : ι) {δ : ℝ} (hδ : 0 < δ) :
    ∃ r : ℝ, 0 < r ∧ r < δ ∧ ∀ x : X, dist x (e i) = r →
      x ∉ range e ∧ ∀ j, s.value j x = if j = i then 1 else 0 := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp (s.lim.eventually (gt_mem_nhds hδ))
  obtain ⟨n, hn, he⟩ := s.often i N
  refine ⟨s.r n, s.rpos n, hN n hn, fun x hx ↦ ?_⟩
  have h : dist x (s.center n) = 1 * s.r n := by simpa [center, he] using hx
  have hrad := s.radial_eq.mpr h
  refine ⟨?_, fun j ↦ ?_⟩
  · rintro ⟨a, rfl⟩
    exact s.miss a n 0 _ (.inl rfl) h
  · rw [s.value_stable (Nat.zero_le n) (.inl rfl) hrad j,
      s.inner j (by linarith), he, hrad]
    norm_num

end Schedule

end TopologyByExample.Conj5Spikes
