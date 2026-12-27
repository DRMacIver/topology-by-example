/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Visits.Convergence

@[expose] public section

/-! # Visits, Proximity

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.Visits

open MLC.Near (Cyc Schottky)
open MLC.Near.Cyc (lim lim_k lim_s)
open MLC.Passage (V E X cover ell hq g)

section
variable {C Λ : ℝ}

lemma L_cont {q : ℝ} (hq : q < 1) : ContinuousAt L q := by
  unfold L
  have h1 : ContinuousAt (fun q : ℝ => Real.log (1 - q)) q :=
    ContinuousAt.log (by fun_prop) (by linarith)
  exact continuousAt_const.mul (continuous_ofReal.continuousAt.comp h1)

/-- **Lemma 16.2** of [Jas26b]: at `μ = ρ = 1 - e^t`, uniformly for `ρ^m` in a compact subset of `(0,1)`. -/
theorem lemma_16_2 (hC : 0 < C) (hS : Schottky) {a b : ℝ} (ha : 0 < a) (hb : b < 1) {δ : ℝ} (hδ : 0 < δ) :
    ∃ (k₀ : ℕ) (t₀ : ℝ), ∀ Z : Sat C Λ, k₀ ≤ Z.k → ∀ t : ℝ, t < t₀ → ∀ m : ℕ, (1 - Real.exp t) ^ m ∈ Icc a b →
      ‖vis Z.toCyc m 0 (t + π * I) - L ((1 - Real.exp t) ^ m)‖ ≤ δ := by
  by_contra hcon
  push Not at hcon
  choose Z hk t ht m hm hlt using fun ν : ℕ => hcon ν (-(ν : ℝ))
  set U : Ultrafilter ℕ := hyperfilter ℕ
  have hU : (U : Filter ℕ) ≤ atTop := Nat.hyperfilter_le_atTop
  have hk' : Tendsto (fun ν => (Z ν).k) U atTop := (tendsto_atTop_mono hk tendsto_id).mono_left hU
  have ht' : Tendsto t U atBot :=
    (tendsto_atBot_mono (fun ν => (ht ν).le) (tendsto_neg_atTop_atBot.comp tendsto_natCast_atTop_atTop)).mono_left hU
  have hex : ∀ ν, ∃ Φ : ℂ → ℂ, t ν < Λ → t ν < 0 → PhiData (Z ν) (t ν) Φ := fun ν => by
    by_cases h : t ν < Λ ∧ t ν < 0
    · obtain ⟨Φ, hΦ⟩ := exists_Phi (Z ν) h.1 h.2
      exact ⟨Φ, fun _ _ => hΦ⟩
    · exact ⟨0, fun h1 h2 => absurd ⟨h1, h2⟩ h⟩
  choose Φ hΦ using hex
  have hev : ∀ᶠ ν in U, t ν < Λ ∧ t ν < 0 := (ht'.eventually_lt_atBot Λ).and (ht'.eventually_lt_atBot 0)
  have hΦ' : ∀ᶠ ν in U, PhiData (Z ν) (t ν) (Φ ν) := hev.mono fun ν h => hΦ ν h.1 h.2
  obtain ⟨q, hq, hql⟩ := exists_ulim_mem U isCompact_Icc (Eventually.of_forall hm)
  have hexp : Tendsto (fun ν => Real.exp (t ν)) U (𝓝 0) := Real.tendsto_exp_atBot.comp ht'
  -- `Q(B^m(y_*)) - ρ^m → 0`
  set K := Real.log (1 / a)
  have h1 : Tendsto (fun ν => (1 - Real.exp (t ν)) ^ m ν - Qf (orb (1 - Real.exp (t ν)) (m ν))) U (𝓝 0) := by
    have h2 : Tendsto (fun ν => 2 * Real.exp (t ν) + (1 + K) * √K * √(Real.exp (t ν))) U (𝓝 0) := by
      have h3 := (hexp.const_mul 2).add (((Real.continuous_sqrt.tendsto 0).comp hexp).const_mul ((1 + K) * √K))
      simpa using h3
    refine squeeze_zero' ?_ ?_ h2
    · filter_upwards [hev] with ν hν
      have he := Real.exp_pos (t ν)
      have he1 := Real.exp_lt_one_iff.2 hν.2
      linarith [Qorb_le (ρ := 1 - Real.exp (t ν)) (by linarith) (by linarith) (m ν)]
    · filter_upwards [hev] with ν hν
      have he := Real.exp_pos (t ν)
      have he1 := Real.exp_lt_one_iff.2 hν.2
      have h4 : Real.exp (t ν) * m ν ≤ K := by
        have h5 : a ≤ Real.exp (-(m ν * Real.exp (t ν))) := by
          refine (hm ν).1.trans ?_
          calc (1 - Real.exp (t ν)) ^ m ν ≤ (Real.exp (-Real.exp (t ν))) ^ m ν := by
                gcongr
                linarith [Real.add_one_le_exp (-Real.exp (t ν))]
            _ = _ := by rw [← Real.exp_natCast_mul]; ring_nf
        have h6 := (Real.log_le_iff_le_exp ha).2 h5
        have h7 : K = -Real.log a := by simp [K]
        rw [h7]; linarith
      have hK : 0 ≤ K := le_trans (by positivity) h4
      have h5 := Qorb_ge (ρ := 1 - Real.exp (t ν)) (K := K) (by linarith) (by linarith) (m ν)
        (by rw [sub_sub_cancel]; exact h4)
      rw [sub_sub_cancel] at h5
      refine h5.trans (add_le_add_right ?_ _)
      have h6 : Real.exp (t ν) * √(m ν) ≤ √K * √(Real.exp (t ν)) := by
        rw [← Real.sqrt_mul hK]
        apply Real.le_sqrt_of_sq_le
        rw [mul_pow, Real.sq_sqrt (by positivity)]; nlinarith
      calc _ = (1 + K) * (Real.exp (t ν) * √(m ν)) := by ring
        _ ≤ (1 + K) * (√K * √(Real.exp (t ν))) := by gcongr
        _ = _ := by ring
  have h3 : Tendsto (fun ν => Qf (orb (1 - Real.exp (t ν)) (m ν))) U (𝓝 q) := by
    have := hql.sub h1
    simpa using this
  have hq0 : 0 ≤ q := ha.le.trans hq.1
  have hq1 : q < 1 := hq.2.trans_lt hb
  have h4 : Tendsto (fun ν => orb (1 - Real.exp (t ν)) (m ν)) U (𝓝 (Yf q)) := by
    refine ((Yf_cont.tendsto q).comp h3).congr' ?_
    filter_upwards [hev] with ν hν
    have he := Real.exp_pos (t ν)
    have he1 := Real.exp_lt_one_iff.2 hν.2
    exact Yf_Qf (orb_mem (by linarith) (by linarith) _).1 (orb_lt (by linarith) (by linarith) _)
  have h5 := limit_Phi hC hS U hk' ht' hΦ' _ _ (Yf_mem hq0 hq1) h4
  rw [Qf_Yf hq1.le] at h5
  have h6 := (h5.sub ((L_cont hq1).tendsto.comp hql)).norm
  rw [sub_self, norm_zero] at h6
  obtain ⟨ν, h7, h8⟩ := ((h6.eventually_lt_const hδ).and hev).exists
  have h9 := hlt ν
  rw [← (hΦ ν h8.1 h8.2).orbit h8.1 h8.2] at h9
  exact absurd h7 (not_lt.2 h9.le)

/-! ## Proposition 16.3 -/

/-- the holomorphic function of `σ = log a` in the proof of 16.3 -/
noncomputable def vs (Z : Cyc C Λ) (j : ℕ) (σ : ℂ) : ℂ := vis Z j 0 (br (σ - Real.log j))

lemma exp_sub_log {j : ℕ} (hj : 0 < j) (σ : ℂ) : exp (σ - Real.log j) = exp σ / j := by
  have : (0 : ℝ) < j := by exact_mod_cast hj
  rw [exp_sub, ← ofReal_exp, Real.exp_log this, ofReal_natCast]

lemma vis_diff {Z : Cyc C Λ} {s : ℂ} (hs : s.re < Λ) (j i : ℕ) : DifferentiableAt ℂ (vis Z j i) s := by
  have h1 : DifferentiableAt ℂ (fun s => (f (Z.c s))^[j * Z.n + i] 0) s := Cyc.iter_crit_diff hs
  have h2 := (h1.sub (Z.w_diff i s hs)).div (Cyc.δ_diff (Z := Z) hs i) (Cyc.δ_ne (Z := Z) hs i)
  exact h2

/-- By Corollary 4.2(b) the function omits `0` and `1`. -/
lemma vs_spec (Z : Cyc C Λ) {j : ℕ} (hj : 1 ≤ j) {σ : ℂ} (hσ : σ.re < Λ - Real.log 6) (hσj : Real.exp σ.re ≤ j) :
    DifferentiableAt ℂ (vs Z j) σ ∧ vs Z j σ ≠ 0 ∧ vs Z j σ ≠ 1 := by
  have hj' : (1 : ℝ) ≤ j := by exact_mod_cast hj
  have h1 : ‖exp (σ - Real.log j)‖ ≤ 1 := by
    rw [exp_sub_log hj, norm_div, norm_exp, norm_natCast]; exact div_le_one_of_le₀ hσj (by positivity)
  have h2 := br_re h1
  rw [sub_re, ofReal_re] at h2
  have h3 : Real.log (((j - 1 : ℕ) : ℝ) + 3) ≤ Real.log j + Real.log 3 := by
    rw [← Real.log_mul (by positivity) (by norm_num)]
    refine Real.log_le_log (by positivity) ?_
    rw [Nat.cast_sub hj, Nat.cast_one]; linarith
  have h6 : Real.log 6 = Real.log 2 + Real.log 3 := by rw [← Real.log_mul (by norm_num) (by norm_num)]; norm_num
  have h4 : (br (σ - Real.log j)).re < Λ - Real.log (((j - 1 : ℕ) : ℝ) + 3) := by linarith
  have h5 : (br (σ - Real.log j)).re < Λ := by
    have : 0 ≤ Real.log (((j - 1 : ℕ) : ℝ) + 3) := Real.log_nonneg (by
      have : (0 : ℝ) ≤ ((j - 1 : ℕ) : ℝ) := Nat.cast_nonneg _
      linarith)
    linarith
  have hδ := Cyc.δ_ne (Z := Z) h5 ((0 : ℕ) : ℤ)
  have hfree := Z.free (j - 1) _ h4 (j * Z.n + 0) (by rw [Nat.sub_add_cancel hj]; rfl)
  refine ⟨?_, ?_, ?_⟩
  · have h7 := vis_diff (Z := Z) h5 j 0
    have h8 : DifferentiableAt ℂ (fun σ : ℂ => br (σ - Real.log j)) σ :=
      DifferentiableAt.comp (g := br) (f := fun σ : ℂ => σ - Real.log j) σ (br_diff (h1.trans_lt one_lt_two_pi))
        (by fun_prop)
    exact DifferentiableAt.comp (g := vis Z j 0) (f := fun σ : ℂ => br (σ - Real.log j)) σ h7 h8
  · exact div_ne_zero (sub_ne_zero.2 (hfree 0)) hδ
  · intro h7
    rw [vs, vis, div_eq_one_iff_eq hδ] at h7
    simp only [Cyc.δ, sub_left_inj] at h7
    exact hfree _ h7

/-- On the line `Im σ = π` the visits converge to `X`, by Lemma 16.2. -/
lemma vs_line (hC : 0 < C) (hS : Schottky) {U : Filter ℕ} {Z : ℕ → Sat C Λ} {j : ℕ → ℕ}
    (hk : Tendsto (fun ν => (Z ν).k) U atTop) (hj : Tendsto j U atTop) {x : ℝ} (hx : x < Real.log (2 * π)) :
    Tendsto (fun ν => vs (Z ν).toCyc (j ν) (x + π * I)) U (𝓝 (X (x + π * I))) := by
  rw [X_line hx, Metric.tendsto_nhds]
  intro ε hε
  set q := Real.exp (-Real.exp x) with hq
  have hq1 : q < 1 := Real.exp_lt_one_iff.2 (by linarith [Real.exp_pos x])
  obtain ⟨k₀, t₀, h⟩ := lemma_16_2 (C := C) (Λ := Λ) hC hS (Real.exp_pos (-Real.exp x)) hq1 (half_pos hε)
  have hjr : Tendsto (fun ν => (j ν : ℝ)) U atTop := tendsto_natCast_atTop_atTop.comp hj
  have h1 : Tendsto (fun ν => Real.exp x / j ν) U (𝓝 0) := hjr.const_div_atTop _
  have h2 : Tendsto (fun ν => 1 - Real.exp (-(Real.exp x / j ν))) U (𝓝 0) := by
    have := ((Real.continuous_exp.tendsto _).comp h1.neg).const_sub 1
    simpa using this
  filter_upwards [hk.eventually_ge_atTop k₀, hj.eventually_ge_atTop 1,
    h2.eventually_lt_const (Real.exp_pos t₀)] with ν h3 h4 h5
  have hj0 : (0 : ℝ) < j ν := by exact_mod_cast h4
  have hj1 : (1 : ℝ) ≤ j ν := by exact_mod_cast h4
  have hy : x - Real.log (j ν) < Real.log (2 * π) := by linarith [Real.log_nonneg hj1]
  have hexp : Real.exp (x - Real.log (j ν)) = Real.exp x / j ν := by rw [Real.exp_sub, Real.exp_log hj0]
  have h6 : br ((x : ℂ) + π * I - Real.log (j ν)) = (Real.log (1 - Real.exp (-(Real.exp x / j ν))) : ℝ) + π * I := by
    rw [← hexp, ← br_real hy]; congr 1; push_cast; ring
  have hpos : 0 < 1 - Real.exp (-(Real.exp x / j ν)) := by
    have : Real.exp (-(Real.exp x / j ν)) < 1 := Real.exp_lt_one_iff.2 (by
      have : 0 < Real.exp x / j ν := by positivity
      linarith)
    linarith
  have h7 : (1 - Real.exp (Real.log (1 - Real.exp (-(Real.exp x / j ν))))) ^ j ν = q := by
    rw [Real.exp_log hpos, sub_sub_cancel, ← Real.exp_natCast_mul, hq]; congr 1; field_simp
  have h8 := h (Z ν) h3 _ ((Real.log_lt_iff_lt_exp hpos).2 h5) (j ν) (by rw [h7]; exact ⟨le_rfl, le_rfl⟩)
  rw [h7, ← h6] at h8
  rw [dist_eq_norm]
  exact h8.trans_lt (by linarith)

/-- **Proposition 16.3, small `|a|`**. Schottky's theorem on one large disk centered on the line `Im σ = π` and the
identity theorem replace Montel's theorem. -/
lemma vs_small (hC : 0 < C) (hS : Schottky) {x₀ : ℝ} (hx₀ : x₀ < Real.log (2 * π)) {ρ : ℝ} (hρ : 0 < ρ)
    (hρ1 : x₀ + ρ ≤ Λ - Real.log 6) (hρ2 : x₀ + ρ / 2 ≤ Real.log (2 * π)) {K : Set ℂ} (hK : IsCompact K)
    (hKs : K ⊆ ball ((x₀ : ℂ) + π * I) (ρ / 2)) {δ : ℝ} (hδ : 0 < δ) :
    ∃ k₀ J₀ : ℕ, ∀ Z : Sat C Λ, k₀ ≤ Z.k → ∀ j : ℕ, J₀ ≤ j → ∀ σ ∈ K, ‖vs Z.toCyc j σ - X σ‖ ≤ δ := by
  by_contra hcon
  push Not at hcon
  choose Z hk j hj σ hσ hlt using fun ν : ℕ => hcon ν ν
  set U : Ultrafilter ℕ := hyperfilter ℕ
  have hU : (U : Filter ℕ) ≤ atTop := Nat.hyperfilter_le_atTop
  have hk' : Tendsto (fun ν => (Z ν).k) U atTop := (tendsto_atTop_mono hk tendsto_id).mono_left hU
  have hj' : Tendsto j U atTop := (tendsto_atTop_mono hj tendsto_id).mono_left hU
  set a : ℂ := x₀ + π * I with ha
  have hare : a.re = x₀ := by simp [ha]
  have hre : ∀ {r : ℝ} {z : ℂ}, z ∈ ball a r → z.re < x₀ + r := fun {r z} hz => by
    rw [mem_ball_iff_norm] at hz
    have := (Complex.re_le_norm (z - a)).trans_lt hz
    rw [sub_re, hare] at this; linarith
  have hgood : ∀ᶠ ν in U, ∀ z ∈ ball a ρ, DifferentiableAt ℂ (vs (Z ν).toCyc (j ν)) z ∧
      vs (Z ν).toCyc (j ν) z ≠ 0 ∧ vs (Z ν).toCyc (j ν) z ≠ 1 := by
    filter_upwards [hj'.eventually_ge_atTop 1, hj'.eventually_ge_atTop ⌈Real.exp (x₀ + ρ)⌉₊] with ν h1 h2 z hz
    refine vs_spec _ h1 ((hre hz).trans_le hρ1) ?_
    exact (Real.exp_le_exp.2 (hre hz).le).trans ((Nat.le_ceil _).trans (by exact_mod_cast h2))
  have hline := vs_line hC hS hk' hj' hx₀
  obtain ⟨S, hSc⟩ := hS.disk (‖X a‖ + 1)
  have hsub : ball a (ρ / 2) ⊆ ball a ρ := ball_subset_ball (by linarith)
  have hb : ∀ᶠ ν in U, ∀ z ∈ ball a (ρ / 2), ‖vs (Z ν).toCyc (j ν) z‖ ≤ S := by
    filter_upwards [hgood, ev_le hline] with ν h1 h2
    exact hSc _ a ρ hρ (fun z hz => (h1 z hz).1.differentiableWithinAt) (fun z hz => (h1 z hz).2) h2
  obtain ⟨G, hG, hG1, hG2⟩ := holo_limit U
    (hgood.mono fun ν h z hz => (h z (hsub hz)).1.differentiableWithinAt) hb
  have hcov : ball a (ρ / 2) ⊆ cover := fun z hz => (hre hz).trans_le hρ2
  -- the identity theorem
  have heq : EqOn G X (ball a (ρ / 2)) := by
    have hXd : DifferentiableOn ℂ X (ball a (ρ / 2)) := fun z hz =>
      (X_deriv (hcov hz)).differentiableAt.differentiableWithinAt
    have ha' : a ∈ ball a (ρ / 2) := mem_ball_self (by linarith)
    refine (hG.analyticOnNhd isOpen_ball).eqOn_of_preconnected_of_frequently_eq (hXd.analyticOnNhd isOpen_ball)
      (convex_ball a (ρ / 2)).isPreconnected ha' ?_
    have h1 : Tendsto (fun x : ℝ => (x : ℂ) + π * I) (𝓝[≠] x₀) (𝓝[≠] a) := by
      refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
      · exact ((by fun_prop : Continuous fun x : ℝ => (x : ℂ) + π * I).tendsto x₀).mono_left nhdsWithin_le_nhds
      · filter_upwards [self_mem_nhdsWithin] with x hx h
        exact hx (by have := congrArg re h; simpa [ha] using this)
    refine h1.frequently (Eventually.frequently ?_)
    have h2 : ∀ᶠ x : ℝ in 𝓝[≠] x₀, (x : ℂ) + π * I ∈ ball a (ρ / 2) :=
      (h1.mono_right nhdsWithin_le_nhds).eventually (isOpen_ball.mem_nhds ha')
    filter_upwards [h2] with x hx
    refine tendsto_nhds_unique (hG1 _ hx) (vs_line hC hS hk' hj' ?_)
    have := hcov hx
    simpa [cover] using this
  obtain ⟨σ₀, hσ₀, hσl⟩ := exists_ulim_mem U hK (Eventually.of_forall hσ)
  have h1 := hG2 σ σ₀ (hKs hσ₀) hσl
  rw [heq (hKs hσ₀)] at h1
  have h2 : Tendsto (fun ν => X (σ ν)) U (𝓝 (X σ₀)) :=
    (X_deriv (hcov (hKs hσ₀))).continuousAt.tendsto.comp hσl
  have h3 := (h1.sub h2).norm
  rw [sub_self, norm_zero] at h3
  obtain ⟨ν, h4⟩ := (h3.eventually_lt_const hδ).exists
  exact absurd h4 (not_lt.2 (hlt ν).le)

end

end MLC.Visits
