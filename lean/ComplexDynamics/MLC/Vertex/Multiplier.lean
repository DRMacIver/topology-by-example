/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Vertex.Speed

@[expose] public section

/-! # Vertex, Multiplier

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex Function
open scoped Real

namespace MLC.Vertex

/-! ## 4. The lower bound for the multipliers -/

/-- The coordinate of the immediate basin that contains the critical point, for an attracting cycle of period `n` and
multiplier `u`: `φ` is conformal from the disk onto the basin, `φ(0)` is the point of the cycle, and the return is the
Blaschke product `B(b) = κ b (b - a) / (1 - ā b)`, `κ a = -u` of Lemma 5.1(a). The other basins of the cycle are disjoint
from this one. -/
structure Basin (c : ℂ) (n : ℕ) (u : ℂ) (φ : ℂ → ℂ) : Prop where
  diff : DifferentiableOn ℂ φ (ball 0 1)
  inj : InjOn φ (ball 0 1)
  zero : ∃ p ∈ ball (0 : ℂ) 1, φ p = 0
  conj : ∃ κ a : ℂ, ‖κ‖ = 1 ∧ ‖a‖ < 1 ∧ κ * a = -u ∧ ∀ b ∈ ball (0 : ℂ) 1,
    (f c)^[n] (φ b) = φ (κ * b * (b - a) / (1 - starRingEnd ℂ a * b))
  disj : ∀ j, 0 < j → j < n → ∀ b ∈ ball (0 : ℂ) 1, (f c)^[j] (φ b) ∉ φ '' ball 0 1

/-- PROVED (`CoverFacts.basinFact`; Fatou, Riemann mapping theorem): the immediate basin of an attracting cycle that contains the critical point
is simply connected and its first return has degree two, so it is a Blaschke product in the Riemann map. This is the
textbook part of [Jas26b, Lemma 5.1(a)]. -/
def BasinFact : Prop := ∀ (c z : ℂ) (n : ℕ), 0 < n → minimalPeriod (f c) z = n → 0 < ‖m n c z‖ → ‖m n c z‖ < 1 →
  ∃ φ, Basin c n (m n c z) φ

lemma deriv_f (c z : ℂ) : HasDerivAt (f c) (2 * z) z := by
  have h : HasDerivAt (fun z : ℂ => z ^ 2 + c) (2 * z) z := by simpa using (hasDerivAt_pow 2 z).add_const c
  exact h

lemma m_zero {n : ℕ} (hn : 0 < n) (c : ℂ) : HasDerivAt (f c)^[n] 0 0 := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  rw [iterate_succ]
  have := (hasDerivAt_iter k c (f c 0)).comp (0 : ℂ) (deriv_f c 0)
  simpa using this

/-- A multiplier `0` means that the critical point is on the cycle. -/
lemma zero_of_m_zero {n : ℕ} {c z : ℂ} (h : m n c z = 0) (hz : (f c)^[n] z = z) : (f c)^[n] 0 = 0 := by
  have key : ∀ k : ℕ, m k c z = 0 → ∃ i, (f c)^[i] z = 0 := by
    intro k
    induction k with
    | zero => intro h; rw [m, iterate_zero, deriv_id] at h; exact absurd h one_ne_zero
    | succ k ih =>
      intro h
      have h1 := (deriv_f c ((f c)^[k] z)).comp z (hasDerivAt_iter k c z)
      rw [← m_eq, ← iterate_succ'] at h1
      have h2 : m (k + 1) c z = _ := h1.deriv
      rw [h2] at h
      rcases mul_eq_zero.1 h with h3 | h3
      · exact ⟨k, by simpa using h3⟩
      · exact ih h3
  obtain ⟨i, hi⟩ := key n h
  rw [← hi, ← iterate_add_apply, add_comm, iterate_add_apply, hz]

/-- **Lemma 5.1(a), (5.2)**: the critical point has internal modulus `x` with `2x ≤ |u| (1 + x²)`, and the points
`z_{jn}`, `j ≥ 1`, have moduli at most `x²`. -/
lemma Basin.crit {c u : ℂ} {n : ℕ} (hn : 0 < n) {φ : ℂ → ℂ} (h : Basin c n u φ) : ∃ p : ℂ, ‖p‖ < 1 ∧ φ p = 0 ∧
    2 * ‖p‖ ≤ ‖u‖ * (1 + ‖p‖ ^ 2) ∧ (p = 0 → u = 0) ∧
      ∀ j : ℕ, 0 < j → ∃ q : ℂ, ‖q‖ ≤ ‖p‖ ^ 2 ∧ (f c)^[j * n] 0 = φ q := by
  obtain ⟨p, hp, hp0⟩ := h.zero
  obtain ⟨κ, a, hκ, ha, hκa, hconj⟩ := h.conj
  have hp1 : ‖p‖ < 1 := by simpa using hp
  have hκ0 : κ ≠ 0 := norm_pos_iff.1 (by rw [hκ]; exact one_pos)
  have hdn : ∀ b : ℂ, ‖b‖ < 1 → 1 - starRingEnd ℂ a * b ≠ 0 := fun b hb h0 => by
    have h1 : ‖starRingEnd ℂ a * b‖ < 1 := by
      rw [norm_mul, RCLike.norm_conj]; nlinarith [norm_nonneg a, norm_nonneg b]
    rw [← sub_eq_zero.1 h0, norm_one] at h1; exact lt_irrefl _ h1
  set B : ℂ → ℂ := fun b => κ * b * (b - a) / (1 - starRingEnd ℂ a * b)
  have hBle : ∀ b : ℂ, ‖b‖ < 1 → ‖B b‖ ≤ ‖b‖ := fun b hb => by
    have h1 : ‖b - a‖ ≤ ‖1 - starRingEnd ℂ a * b‖ := by
      rw [← sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)]
      have e : ‖1 - starRingEnd ℂ a * b‖ ^ 2 - ‖b - a‖ ^ 2 = (1 - ‖a‖ ^ 2) * (1 - ‖b‖ ^ 2) := by
        simp only [Complex.sq_norm, normSq_apply]; simp; ring
      have h2 : 0 ≤ (1 - ‖a‖ ^ 2) * (1 - ‖b‖ ^ 2) :=
        mul_nonneg (by nlinarith [norm_nonneg a]) (by nlinarith [norm_nonneg b])
      linarith
    simp only [B, norm_div, norm_mul, hκ, one_mul]
    rw [mul_div_assoc]
    exact mul_le_of_le_one_right (norm_nonneg _) (div_le_one_of_le₀ h1 (norm_nonneg _))
  have hBp : ‖B p‖ < 1 := (hBle p hp1).trans_lt hp1
  -- the derivative of `B` vanishes at `p`
  have hBd : HasDerivAt B (κ * (2 * p - starRingEnd ℂ a * p ^ 2 - a) / (1 - starRingEnd ℂ a * p) ^ 2) p := by
    have h1 := (((hasDerivAt_id' p).const_mul κ).fun_mul ((hasDerivAt_id' p).sub_const a)).fun_div
      (((hasDerivAt_id' p).const_mul (starRingEnd ℂ a)).const_sub 1) (hdn p hp1)
    refine h1.congr_deriv ?_
    congr 1; ring
  have hcrit : 2 * p - starRingEnd ℂ a * p ^ 2 - a = 0 := by
    have e1 : HasDerivAt (fun b => (f c)^[n] (φ b)) (0 * deriv φ p) p := by
      have h1 : HasDerivAt (f c)^[n] 0 (φ p) := by rw [hp0]; exact m_zero hn c
      exact h1.comp p (h.diff.differentiableAt (isOpen_ball.mem_nhds hp)).hasDerivAt
    have hBp' : B p ∈ ball (0 : ℂ) 1 := by simpa using hBp
    have e2 := ((h.diff.differentiableAt (isOpen_ball.mem_nhds hBp')).hasDerivAt).comp p hBd
    have e3 := e2.congr_of_eventuallyEq (f₁ := fun b => (f c)^[n] (φ b))
      (Filter.eventually_of_mem (isOpen_ball.mem_nhds hp) fun b hb => hconj b hb)
    have e4 := e1.unique e3
    rw [zero_mul] at e4
    have h2 := Koebe.deriv_ne_zero_of_injOn isOpen_ball h.diff h.inj hBp'
    rcases mul_eq_zero.1 e4.symm with h3 | h3
    · exact absurd h3 h2
    · rcases div_eq_zero_iff.1 h3 with h4 | h4
      · exact (mul_eq_zero.1 h4).resolve_left hκ0
      · exact absurd h4 (pow_ne_zero 2 (hdn p hp1))
  have hau : ‖a‖ = ‖u‖ := by
    have := congrArg norm hκa
    rwa [norm_mul, hκ, one_mul, norm_neg] at this
  have hBpe : B p = -κ * p ^ 2 := by
    have h3 := hdn p hp1
    have h4 : p - a = -p * (1 - starRingEnd ℂ a * p) := by linear_combination hcrit
    simp only [B]; rw [h4, div_eq_iff h3]; ring
  have hBpn : ‖B p‖ = ‖p‖ ^ 2 := by rw [hBpe, norm_mul, norm_neg, hκ, one_mul, norm_pow]
  refine ⟨p, hp1, hp0, ?_, ?_, ?_⟩
  · have h3 : 2 * p = a + starRingEnd ℂ a * p ^ 2 := by linear_combination hcrit
    have h4 := norm_add_le a (starRingEnd ℂ a * p ^ 2)
    rw [← h3, norm_mul, norm_mul, RCLike.norm_conj, norm_pow, hau, Complex.norm_ofNat] at h4
    linarith
  · intro h0
    rw [h0] at hcrit
    have : a = 0 := by linear_combination -hcrit
    rw [this, mul_zero] at hκa
    exact neg_eq_zero.1 hκa.symm
  · intro j hj
    induction j with
    | zero => omega
    | succ j ih =>
      rcases Nat.eq_zero_or_pos j with h0 | h0
      · subst h0
        exact ⟨B p, hBpn.le, by rw [zero_add, one_mul]; nth_rw 1 [← hp0]; exact hconj p hp⟩
      · obtain ⟨q, hq, hqe⟩ := ih h0
        have hq1 : ‖q‖ < 1 := hq.trans_lt (pow_lt_one₀ (norm_nonneg _) hp1 two_ne_zero)
        refine ⟨B q, (hBle q hq1).trans hq, ?_⟩
        rw [add_mul, one_mul, add_comm, iterate_add_apply, hqe]
        exact hconj q (by simpa using hq1)

lemma ball_sub_unit {p : ℂ} {r : ℝ} (h : ‖p‖ + r ≤ 1) : ball p r ⊆ ball (0 : ℂ) 1 := fun w hw => by
  rw [mem_ball_iff_norm] at hw
  rw [mem_ball_zero_iff]
  have := norm_add_le (w - p) p
  rw [sub_add_cancel] at this; linarith

/-- A point outside the image of `D(p, r)` is at distance at least `r |φ'(p)| / 4` from `φ(p)`. -/
lemma quarter_dist {φ : ℂ → ℂ} (hd : DifferentiableOn ℂ φ (ball 0 1)) (hi : InjOn φ (ball 0 1)) {p : ℂ} {r : ℝ}
    (hr : 0 < r) (hp : ‖p‖ + r ≤ 1) {w : ℂ} (hw : w ∉ φ '' ball p r) : r * ‖deriv φ p‖ / 4 ≤ ‖w - φ p‖ := by
  by_contra h
  push Not at h
  have hs := ball_sub_unit hp
  exact hw (koebe.quarter hr (hd.mono hs) (hi.mono hs) (by rwa [mem_ball_iff_norm]))

lemma koebe_dist {φ : ℂ → ℂ} (hd : DifferentiableOn ℂ φ (ball 0 1)) (hi : InjOn φ (ball 0 1)) {ρ : ℝ} (hρ : ρ < 1)
    {w : ℂ} (hw : ‖w‖ ≤ ρ) : ‖deriv φ w‖ ≤ 8 / (1 - ρ) ^ 3 * ‖deriv φ 0‖ ∧
      ‖deriv φ 0‖ ≤ 8 / (1 - ρ) ^ 3 * ‖deriv φ w‖ :=
  koebe.dist one_pos hd hi hρ (by simpa using hw)

lemma koebe_lip {φ : ℂ → ℂ} (hd : DifferentiableOn ℂ φ (ball 0 1)) (hi : InjOn φ (ball 0 1)) {ρ : ℝ} (hρ : ρ < 1)
    {x y : ℂ} (hx : ‖x‖ ≤ ρ) (hy : ‖y‖ ≤ ρ) : ‖φ y - φ x‖ ≤ 8 / (1 - ρ) ^ 3 * ‖deriv φ 0‖ * ‖y - x‖ := by
  refine (convex_closedBall (0 : ℂ) ρ).norm_image_sub_le_of_norm_deriv_le (fun w hw => ?_) (fun w hw => ?_)
    (by simpa using hx) (by simpa using hy)
  · exact hd.differentiableAt (isOpen_ball.mem_nhds (closedBall_subset_ball hρ hw))
  · exact (koebe_dist hd hi hρ (by simpa using hw)).1

/-- **A cycle with a small multiplier holds `z_{jn}` and `z_{(j+1)n}` close together** compared with `|z_{jn}|`. -/
lemma Basin.small {c u : ℂ} {n : ℕ} (hn : 0 < n) {φ : ℂ → ℂ} (h : Basin c n u φ) (hu0 : u ≠ 0) (hu : ‖u‖ ≤ 1 / 2)
    {j : ℕ} (hj : 0 < j) : ‖(f c)^[j * n] 0 - (f c)^[(j + 1) * n] 0‖ ≤ 2 ^ 17 * ‖u‖ * ‖(f c)^[j * n] 0‖ := by
  obtain ⟨p, hp1, hp0, hpu, hpz, hq⟩ := h.crit hn
  obtain ⟨q, hq1, hqe⟩ := hq j hj
  obtain ⟨q', hq1', hqe'⟩ := hq (j + 1) (by omega)
  set x := ‖p‖
  have hx0 : 0 < x := norm_pos_iff.2 fun h0 => hu0 (hpz h0)
  have hxu : x ≤ ‖u‖ := by nlinarith [norm_nonneg u, pow_le_one₀ (n := 2) hx0.le hp1.le]
  have hx2 : x ≤ 1 / 2 := hxu.trans hu
  have hxx : x ^ 2 ≤ x / 2 := by nlinarith
  rw [hqe, hqe']
  have hd0 : 0 ≤ ‖deriv φ 0‖ := norm_nonneg _
  have hd1 := norm_nonneg (deriv φ p)
  -- upper bound
  have h1 := koebe_lip h.diff h.inj (ρ := 1 / 2) (by norm_num) (x := q') (y := q) (by linarith) (by linarith)
  have h2 : ‖q - q'‖ ≤ 2 * x ^ 2 := (norm_sub_le _ _).trans (by linarith)
  have h3 := (koebe_dist h.diff h.inj (ρ := 1 / 2) (by norm_num) (w := p) hx2).2
  norm_num at h1 h3
  -- lower bound
  have h4 : x / 2 ≤ ‖q - p‖ := by
    have := norm_sub_norm_le p q
    rw [norm_sub_rev] at this; linarith
  have h5 : x / 4 * ‖deriv φ p‖ / 4 ≤ ‖φ q - φ p‖ := by
    refine quarter_dist h.diff h.inj (by positivity) (by change x + _ ≤ 1; linarith) ?_
    rintro ⟨w, hw, hwe⟩
    have hq1b : q ∈ ball (0 : ℂ) 1 := by rw [mem_ball_zero_iff]; linarith
    have := h.inj (ball_sub_unit (by change x + _ ≤ 1; linarith) hw) hq1b hwe
    rw [this, mem_ball_iff_norm] at hw
    linarith
  rw [hp0, sub_zero] at h5
  calc ‖φ q - φ q'‖ ≤ 64 * ‖deriv φ 0‖ * (2 * x ^ 2) := h1.trans (by gcongr)
    _ ≤ 64 * (64 * ‖deriv φ p‖) * (2 * x ^ 2) := by gcongr
    _ = 2 ^ 17 * x * (x / 4 * ‖deriv φ p‖ / 4) := by ring
    _ ≤ 2 ^ 17 * ‖u‖ * ‖φ q‖ := by gcongr

/-- **Inside the disk**: `|z_n|` is at most a constant times the distance of `z_n` to any point outside the basin. -/
lemma Basin.inner {c u : ℂ} {n : ℕ} (hn : 0 < n) {φ : ℂ → ℂ} (h : Basin c n u φ) {d : ℝ} (hd : 0 < d)
    (hu : ‖u‖ ≤ 1 - d) {w : ℂ} (hw : w ∉ φ '' ball 0 1) :
    ‖(f c)^[n] 0‖ ≤ 512 / d ^ 7 * ‖(f c)^[n] 0 - w‖ := by
  obtain ⟨p, hp1, hp0, hpu, -, hq⟩ := h.crit hn
  obtain ⟨q, hq1, hqe⟩ := hq 1 one_pos
  rw [one_mul] at hqe
  set x := ‖p‖
  have hx0 : 0 ≤ x := norm_nonneg p
  have hd1 : d ≤ 1 := by linarith [norm_nonneg u]
  have hxd : x ≤ 1 - d := by
    have h1 : 2 * x ≤ (1 - d) * (1 + x ^ 2) := hpu.trans (by gcongr)
    have h2 : d ^ 2 ≤ (1 - x) ^ 2 := by nlinarith [mul_nonneg hd.le (sq_nonneg x)]
    have := (sq_le_sq₀ hd.le (by linarith)).1 h2
    linarith
  have hqd : ‖q‖ ≤ 1 - d := by nlinarith
  rw [hqe]
  have h1 := koebe_lip h.diff h.inj (ρ := 1 - d) (by linarith) (x := p) (y := q) hxd hqd
  have h2 := (koebe_dist h.diff h.inj (ρ := 1 - d) (by linarith) hqd).2
  rw [hp0, sub_zero] at h1
  rw [sub_sub_cancel] at h1 h2
  have h3 : ‖q - p‖ ≤ 2 := (norm_sub_le _ _).trans (by change ‖q‖ + x ≤ 2; linarith)
  have h4 := quarter_dist h.diff h.inj hd (p := q) (by linarith) (w := w) fun h' =>
    hw (image_mono (ball_sub_unit (by linarith)) h')
  rw [norm_sub_rev] at h4
  calc ‖φ q‖ ≤ 8 / d ^ 3 * (8 / d ^ 3 * ‖deriv φ q‖) * 2 := h1.trans (by gcongr)
    _ = 512 / d ^ 7 * (d * ‖deriv φ q‖ / 4) := by field_simp; ring
    _ ≤ _ := by gcongr

lemma differentiableOn_orbit {ψ : ℂ → ℂ} {U : Set ℂ} (hψ : DifferentiableOn ℂ ψ U) (l : ℕ) :
    DifferentiableOn ℂ (fun μ => (f (ψ μ))^[l] 0) U := fun μ hμ =>
  (differentiable_J l (ψ μ, 0)).comp_differentiableWithinAt (f := fun μ => (ψ μ, (0 : ℂ))) (s := U) μ
    ((hψ μ hμ).prodMk (differentiableWithinAt_const _))

/-- **`|u| ≥ ε_V`**: near the unit circle every cycle of exact period `n₋` has a multiplier of modulus at least `ε_V`.
The function `g = 1 - z_{n+n₋} / z_n` of the paper is `1 / G`. Inputs: Schottky's theorem ((2.8) of the paper),
`BasinFact`, and [Jas26b, Lemma 4.1(b)] (NEW) for `j = 2`, the hypothesis `hdist`. -/
theorem mult_lower (hS : Near.Schottky) (hB : BasinFact) {εF : ℝ} (hF : 0 < εF) (hF1 : εF ≤ 1) :
    ∃ ε ρ : ℝ, 0 < ε ∧ ε < 1 ∧ 0 < ρ ∧ ρ ≤ εF / 8 ∧ ∀ (ψ : ℂ → ℂ) (nm k : ℕ), 0 < nm → 2 ≤ k →
      DifferentiableOn ℂ ψ (ball 0 (1 + εF)) →
      (∀ μ : ℂ, ‖μ‖ < 1 → ∃ z, minimalPeriod (f (ψ μ)) z = k * nm ∧ m (k * nm) (ψ μ) z = μ) →
      (∀ μ : ℂ, ‖μ‖ < 1 + εF → μ ≠ 0 → ∀ i j : ℕ, i < j → j ≤ 2 * (k * nm) → (f (ψ μ))^[i] 0 ≠ (f (ψ μ))^[j] 0) →
      ∀ ζ : ℂ, ‖ζ‖ = 1 → ∀ μ ∈ ball ζ ρ, ∀ z, minimalPeriod (f (ψ μ)) z = nm → ε ≤ ‖m nm (ψ μ) z‖ := by
  set d := εF / 8
  have hd : 0 < d := by positivity
  have hd8 : d ≤ 1 / 8 := by simp only [d]; linarith
  obtain ⟨S₀, hS₀⟩ := hS.disk (512 / d ^ 7)
  set S := max S₀ 1
  have hS1 : 1 ≤ S := le_max_right _ _
  refine ⟨min (1 / (2 ^ 18 * S)) (1 / 2), d, by positivity, (min_le_right _ _).trans_lt (by norm_num), hd, le_rfl,
    fun ψ nm k hnm hk hψ hcyc hdist ζ hζ μ hμ z hz => ?_⟩
  set n := k * nm
  have hn : 0 < n := by positivity
  have hnmn : 2 * nm ≤ n := Nat.mul_le_mul_right _ hk
  set b : ℂ := ((1 - d : ℝ) : ℂ) * ζ
  have hbn : ‖b‖ = 1 - d := by
    rw [norm_mul, hζ, mul_one, Complex.norm_real, Real.norm_of_nonneg (by linarith)]
  have hbζ : ‖ζ - b‖ = d := by
    have : ζ - b = ((d : ℝ) : ℂ) * ζ := by simp only [b]; push_cast; ring
    rw [this, norm_mul, hζ, mul_one, Complex.norm_real, Real.norm_of_nonneg hd.le]
  have hball : ∀ w ∈ ball b (4 * d), ‖w‖ < 1 + εF ∧ w ≠ 0 := fun w hw => by
    rw [mem_ball_iff_norm] at hw
    constructor
    · have := norm_add_le (w - b) b
      rw [sub_add_cancel, hbn] at this
      have e : εF = 8 * d := by simp only [d]; ring
      linarith
    · rintro rfl
      rw [zero_sub, norm_neg, hbn] at hw; linarith
  have hsub : ball b (4 * d) ⊆ ball 0 (1 + εF) := fun w hw => by simpa using (hball w hw).1
  have hz0 : ∀ w ∈ ball b (4 * d), (f (ψ w))^[n] 0 ≠ 0 ∧ (f (ψ w))^[n + nm] 0 ≠ 0 ∧
      (f (ψ w))^[n] 0 - (f (ψ w))^[n + nm] 0 ≠ 0 := fun w hw => by
    obtain ⟨h1, h2⟩ := hball w hw
    refine ⟨(hdist w h1 h2 0 n hn (by omega)).symm, (hdist w h1 h2 0 (n + nm) (by omega) (by omega)).symm,
      sub_ne_zero.2 (hdist w h1 h2 n (n + nm) (by omega) (by omega))⟩
  set G : ℂ → ℂ := fun w => (f (ψ w))^[n] 0 / ((f (ψ w))^[n] 0 - (f (ψ w))^[n + nm] 0)
  have hGd : DifferentiableOn ℂ G (ball b (4 * d)) := by
    have h1 := differentiableOn_orbit (hψ.mono hsub) n
    have h2 := differentiableOn_orbit (hψ.mono hsub) (n + nm)
    exact h1.div (h1.sub h2) fun w hw => (hz0 w hw).2.2
  have hG01 : ∀ w ∈ ball b (4 * d), G w ≠ 0 ∧ G w ≠ 1 := fun w hw => by
    obtain ⟨h1, h2, h3⟩ := hz0 w hw
    refine ⟨div_ne_zero h1 h3, fun h => h2 ?_⟩
    rw [div_eq_one_iff_eq h3] at h
    linear_combination h
  -- at the center of the disk
  have hGb : ‖G b‖ ≤ 512 / d ^ 7 := by
    have hbb : b ∈ ball b (4 * d) := mem_ball_self (by positivity)
    obtain ⟨z', hz', hm'⟩ := hcyc b (by rw [hbn]; linarith)
    obtain ⟨φ, hφ⟩ := hB (ψ b) z' n hn hz' (by rw [hm', hbn]; linarith) (by rw [hm', hbn]; linarith)
    rw [hm'] at hφ
    obtain ⟨p, hp1, hp0, -, -, hq⟩ := hφ.crit hn
    obtain ⟨q, hq1, hqe⟩ := hq 1 one_pos
    rw [one_mul] at hqe
    have h1 := hφ.inner hn hd hbn.le (w := (f (ψ b))^[n + nm] 0) (by
      rw [add_comm, iterate_add_apply, hqe]
      refine hφ.disj nm hnm (by omega) q ?_
      rw [mem_ball_zero_iff]
      exact hq1.trans_lt (pow_lt_one₀ (norm_nonneg _) hp1 two_ne_zero))
    simp only [G]
    rwa [norm_div, div_le_iff₀ (norm_pos_iff.2 (hz0 b hbb).2.2)]
  have hμb : μ ∈ ball b (4 * d / 2) := by
    rw [mem_ball_iff_norm] at hμ ⊢
    have := norm_add_le (μ - ζ) (ζ - b)
    rw [sub_add_sub_cancel, hbζ] at this; linarith
  have hμ4 : μ ∈ ball b (4 * d) := ball_subset_ball (by linarith) hμb
  have hGμ : ‖G μ‖ ≤ S := (hS₀ G b (4 * d) (by positivity) hGd hG01 hGb μ hμb).trans (le_max_left _ _)
  obtain ⟨h1, h2, h3⟩ := hz0 μ hμ4
  -- the cycle
  set u := m nm (ψ μ) z
  by_cases hu : ‖u‖ ≤ 1 / 2
  · have hu0 : u ≠ 0 := fun h0 => by
      have h4 := zero_of_m_zero h0 (fix_of_period hz)
      obtain ⟨h5, h6⟩ := hball μ hμ4
      exact hdist μ h5 h6 0 nm hnm (by omega) h4.symm
    obtain ⟨φ, hφ⟩ := hB (ψ μ) z nm hnm hz (norm_pos_iff.2 hu0) (hu.trans_lt (by norm_num))
    have h4 := hφ.small hnm hu0 hu (j := k) (by omega)
    have e : (k + 1) * nm = n + nm := by simp only [n]; ring
    rw [e] at h4
    change ‖(f (ψ μ))^[n] 0 - (f (ψ μ))^[n + nm] 0‖ ≤ 2 ^ 17 * ‖u‖ * ‖(f (ψ μ))^[n] 0‖ at h4
    have h5 : ‖(f (ψ μ))^[n] 0‖ ≤ S * ‖(f (ψ μ))^[n] 0 - (f (ψ μ))^[n + nm] 0‖ := by
      simp only [G] at hGμ
      rwa [norm_div, div_le_iff₀ (norm_pos_iff.2 h3)] at hGμ
    have h6 : 0 < ‖(f (ψ μ))^[n] 0‖ := norm_pos_iff.2 h1
    refine (min_le_left _ _).trans ?_
    rw [div_le_iff₀ (by positivity)]
    have h7 : 1 * ‖(f (ψ μ))^[n] 0‖ ≤ (S * (2 ^ 17 * ‖u‖)) * ‖(f (ψ μ))^[n] 0‖ := by
      rw [one_mul]
      calc _ ≤ S * (2 ^ 17 * ‖u‖ * ‖(f (ψ μ))^[n] 0‖) := h5.trans (by gcongr)
        _ = _ := by ring
    have h8 := le_of_mul_le_mul_right h7 h6
    have : 0 ≤ S * ‖u‖ := by positivity
    nlinarith
  · push Not at hu
    exact (min_le_right _ _).trans hu.le

end MLC.Vertex
