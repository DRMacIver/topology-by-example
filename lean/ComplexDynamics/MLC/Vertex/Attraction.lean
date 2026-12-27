/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Vertex.Speed

@[expose] public section

/-! # Vertex, Attraction

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex Function
open scoped Real

namespace MLC.Vertex

/-! ## 7. At most one attracting cycle -/

/-- Inverse branches of `f_c^j` on a disk without the critical values. -/
lemma inverse_branch (c : ℂ) {a : ℂ} {R : ℝ} (hR : 0 < R) (j : ℕ) :
    ∀ w : ℂ, (∀ i, 1 ≤ i → i ≤ j → (f c)^[i] 0 ∉ ball a R) → (f c)^[j] w ∈ ball a R →
    ∃ G : ℂ → ℂ, DifferentiableOn ℂ G (ball a R) ∧ (∀ z ∈ ball a R, (f c)^[j] (G z) = z) ∧ G ((f c)^[j] w) = w := by
  have hfe : ∀ z, f c z = z ^ 2 + c := fun _ => rfl
  induction j with
  | zero => exact fun w _ _ => ⟨id, differentiableOn_id, fun z _ => rfl, rfl⟩
  | succ j ih =>
    intro w hj hw
    rw [iterate_succ_apply] at hw
    obtain ⟨G, hG, hGr, hGw⟩ := ih (f c w) (fun i h1 h2 => hj i h1 (by omega)) hw
    have h0 : ∀ z ∈ ball a R, G z - c ≠ 0 := fun z hz h => by
      apply hj (j + 1) (by omega) le_rfl
      have e : f c 0 = G z := by rw [hfe]; linear_combination -h
      rw [iterate_succ_apply, e, hGr z hz]; exact hz
    obtain ⟨l, hl, hl2⟩ := Lin.exists_log isOpen_ball (convex_ball a R) ⟨a, mem_ball_self hR⟩ (hG.sub_const c) h0
    set s : ℂ → ℂ := fun z => exp (l z / 2)
    have hs : DifferentiableOn ℂ s (ball a R) := (hl.div_const 2).cexp
    have hs2 : ∀ z ∈ ball a R, s z ^ 2 = G z - c := fun z hz => by
      simp only [s]; rw [← exp_natCast_mul, ← hl2 z hz]; congr 1; push_cast; ring
    have hsw : s ((f c)^[j] (f c w)) ^ 2 = w ^ 2 := by rw [hs2 _ hw, hGw, hfe]; ring
    have hstep : ∀ z ∈ ball a R, ∀ y, y ^ 2 = s z ^ 2 → (f c)^[j + 1] y = z := fun z hz y hy => by
      rw [iterate_succ_apply, hfe, hy, hs2 z hz, sub_add_cancel, hGr z hz]
    rw [iterate_succ_apply]
    rcases sq_eq_sq_iff_eq_or_eq_neg.1 hsw with h | h
    · exact ⟨s, hs, fun z hz => hstep z hz _ rfl, h⟩
    · exact ⟨fun z => -s z, hs.neg, fun z hz => hstep z hz _ (neg_sq _), by simp only [h, neg_neg]⟩

/-- Points of large modulus do not come back. -/
lemma escape {c w : ℂ} (h : 2 + ‖c‖ ≤ ‖w‖) (n : ℕ) : ‖w‖ ≤ ‖(f c)^[n] w‖ := by
  induction n with
  | zero => exact le_rfl
  | succ n ih =>
    rw [iterate_succ_apply']
    set u := (f c)^[n] w
    change _ ≤ ‖u ^ 2 + c‖
    have h1 : ‖u‖ ^ 2 - ‖c‖ ≤ ‖u ^ 2 + c‖ := by
      rw [← norm_pow]
      have := norm_sub_norm_le (u ^ 2) (-c)
      rwa [norm_neg, sub_neg_eq_add] at this
    nlinarith [norm_nonneg c, norm_nonneg u]

/-- **Fatou**: an attracting periodic point attracts an orbit point of the critical point. -/
theorem attracts {c b : ℂ} {p : ℕ} (hFb : (f c)^[p] b = b) (h : ‖m p c b‖ < 1) :
    ∃ j : ℕ, Tendsto (fun n => (f c)^[p * n + j] 0) atTop (𝓝 b) := by
  set F := (f c)^[p]
  have hFn : ∀ n, F^[n] b = b := fun n => iterate_fixed hFb n
  have hFd : HasDerivAt F (m p c b) b := (hasDerivAt_iter p c b).differentiableAt.hasDerivAt
  obtain ⟨κ, hκ1, hκ2⟩ := exists_between h
  have hκ0 : 0 ≤ κ := (norm_nonneg _).trans hκ1.le
  have h1 : ∀ᶠ z in 𝓝 b, ‖F z - b‖ ≤ κ * ‖z - b‖ := by
    have := hFd.isLittleO.def (sub_pos.2 hκ1)
    filter_upwards [this] with z hz
    have e : F z - b = (F z - F b - (z - b) • m p c b) + (z - b) • m p c b := by rw [hFb]; ring
    rw [e]
    exact (norm_add_le _ _).trans ((add_le_add hz (norm_smul_le _ _)).trans (le_of_eq (by ring)))
  obtain ⟨r, hr, hrs⟩ := Metric.eventually_nhds_iff_ball.1 h1
  have hit : ∀ z ∈ ball b r, ∀ n, ‖F^[n] z - b‖ ≤ κ ^ n * ‖z - b‖ := by
    intro z hz n
    induction n with
    | zero => simp
    | succ n ih =>
      rw [iterate_succ_apply']
      have h2 : F^[n] z ∈ ball b r := by
        rw [mem_ball_iff_norm] at hz ⊢
        exact ih.trans_lt ((mul_le_of_le_one_left (norm_nonneg _) (pow_le_one₀ hκ0 hκ2.le)).trans_lt hz)
      calc _ ≤ κ * ‖F^[n] z - b‖ := hrs _ h2
        _ ≤ κ * (κ ^ n * ‖z - b‖) := by gcongr
        _ = _ := by ring
  have hconv : ∀ z ∈ ball b r, Tendsto (fun n => F^[n] z) atTop (𝓝 b) := fun z hz => by
    rw [tendsto_iff_norm_sub_tendsto_zero]
    refine squeeze_zero (fun n => norm_nonneg _) (hit z hz) ?_
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one hκ0 hκ2).mul_const ‖z - b‖
  by_cases hex : ∃ j, (f c)^[j] 0 ∈ ball b r
  · obtain ⟨j, hj⟩ := hex
    refine ⟨j, (hconv _ hj).congr fun n => ?_⟩
    rw [← iterate_mul, ← iterate_add_apply]
  · exfalso
    push Not at hex
    have hb := mem_ball_self (x := b) hr
    set T := 2 + ‖c‖ + ‖b‖ + r + 1
    have hT : 0 < T := by positivity
    obtain ⟨n, hn⟩ := (((tendsto_pow_atTop_nhds_zero_of_lt_one (norm_nonneg (m p c b)) h).mul_const
      (T + ‖b‖ + 1)).eventually_lt_const (show 0 * (T + ‖b‖ + 1) < r / 4 by rw [zero_mul]; positivity)).exists
    have e : (f c)^[p * n] b = b := by rw [iterate_mul]; exact hFn n
    obtain ⟨G, g1, g2, g3⟩ := inverse_branch c hr (p * n) b (fun j _ _ => hex j) (by rw [e]; exact hb)
    rw [e] at g3
    have hd : m p c b ^ n * deriv G b = 1 := by
      have d1 := (g1.differentiableAt (isOpen_ball.mem_nhds hb)).hasDerivAt
      have d2 : HasDerivAt (f c)^[p * n] (m p c b ^ n) (G b) := by
        rw [g3, iterate_mul]; exact HasDerivAt.iterate b hFd hFb n
      have d3 : HasDerivAt (fun z => (f c)^[p * n] (G z)) (m p c b ^ n * deriv G b) b :=
        HasDerivAt.comp (h₂ := (f c)^[p * n]) (h := G) b d2 d1
      exact d3.unique ((hasDerivAt_id' b).congr_of_eventuallyEq (by
        filter_upwards [isOpen_ball.mem_nhds hb] with z hz using g2 z hz))
    have hi : InjOn G (ball b r) := fun u hu v hv e => by rw [← g2 u hu, e, g2 v hv]
    have hq := koebe.quarter hr g1 hi
    rw [g3] at hq
    have hd' : ‖m p c b‖ ^ n * ‖deriv G b‖ = 1 := by rw [← norm_pow, ← norm_mul, hd, norm_one]
    have hdn : 0 < ‖deriv G b‖ := by
      rcases (norm_nonneg (deriv G b)).lt_or_eq with h | h
      · exact h
      · rw [← h, mul_zero] at hd'; exact absurd hd' zero_ne_one
    have hbig : T + ‖b‖ + 1 < r * ‖deriv G b‖ / 4 := by
      have h3 := mul_lt_mul_of_pos_right hn hdn
      have h4 : ‖m p c b‖ ^ n * (T + ‖b‖ + 1) * ‖deriv G b‖ = T + ‖b‖ + 1 := by rw [mul_right_comm, hd', one_mul]
      linarith
    have hTn : ‖(T : ℂ)‖ = T := by rw [Complex.norm_real, Real.norm_of_nonneg hT.le]
    obtain ⟨z, hz, hzT⟩ := hq (show (T : ℂ) ∈ _ by
      rw [mem_ball_iff_norm]
      refine (norm_sub_le _ _).trans_lt ?_
      rw [hTn]; linarith)
    have h3 := g2 z hz
    rw [hzT] at h3
    have h4 := escape (c := c) (w := T) (by rw [hTn]; simp only [T]; linarith [norm_nonneg b]) (p * n)
    rw [h3, hTn] at h4
    rw [mem_ball_iff_norm] at hz
    have h5 : ‖z‖ ≤ ‖z - b‖ + ‖b‖ := by simpa using norm_add_le (z - b) b
    simp only [T] at h4
    linarith [norm_nonneg c]

/-- **Fatou**: two attracting cycles of `z² + c` have the same period (they are the same cycle). -/
theorem attracting_period {c z w : ℂ} {p q : ℕ} (hp : 0 < p) (hq : 0 < q) (hz : minimalPeriod (f c) z = p)
    (hw : minimalPeriod (f c) w = q) (h1 : ‖m p c z‖ < 1) (h2 : ‖m q c w‖ < 1) : p = q := by
  have hzf : (f c)^[p] z = z := hz ▸ iterate_minimalPeriod
  have hwf : (f c)^[q] w = w := hw ▸ iterate_minimalPeriod
  obtain ⟨j, hj⟩ := attracts hzf h1
  obtain ⟨k, hk⟩ := attracts hwf h2
  have hc : Continuous (f c) := by unfold f; fun_prop
  have h1 : Tendsto (fun n => (f c)^[p * (q * n) + j] 0) atTop (𝓝 z) := hj.comp (tendsto_id.const_mul_atTop' hq)
  have h2 : Tendsto (fun n => (f c)^[q * (p * n) + k] 0) atTop (𝓝 w) := hk.comp (tendsto_id.const_mul_atTop' hp)
  have h3 := ((hc.iterate k).tendsto _).comp h1
  have h4 := ((hc.iterate j).tendsto _).comp h2
  have h5 : (f c)^[k] z = (f c)^[j] w := by
    refine tendsto_nhds_unique h3 (h4.congr fun n => ?_)
    simp only [comp_apply]
    rw [← iterate_add_apply, ← iterate_add_apply]
    congr 1; ring_nf
  have h6 := minimalPeriod_apply_iterate (mk_mem_periodicPts hp hzf) k
  have h7 := minimalPeriod_apply_iterate (mk_mem_periodicPts hq hwf) j
  rw [h5, h7, hw, hz] at h6
  exact h6.symm

end MLC.Vertex
