/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.CriticalOrbit.Hulls

@[expose] public section

/-! # CriticalOrbit, Domains

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real Polynomial

namespace MLC.Crit
variable {𝒰 : Ultrafilter ℕ}

/-! ## 3. The limit domain -/

/-- What the area argument uses of a cusp chart `ψ` at `e` of the plane punctured at `E`: it lifts disks, is a local
isometry from the punctured disk to the metric `lam`, and satisfies the bounds of [Jas26d, Lemmas 2.1(a), 2.3]. -/
structure Chart (E : Set ℂ) (lam : ℂ → ℝ) (Cu cl : ℝ → ℝ) (e : ℂ) (ψ : ℂ → ℂ) : Prop where
  diff : DifferentiableOn ℂ ψ (ball 0 1)
  zero : ψ 0 = e
  avoid : ∀ t ∈ ball (0 : ℂ) 1, t ≠ 0 → ψ t ∉ E
  lift : ∀ (z : ℂ) (r : ℝ), ball z r ⊆ Eᶜ → ∀ t ∈ ball (0 : ℂ) 1, t ≠ 0 → ψ t ∈ ball z r →
    ∃ g : ℂ → ℂ, DifferentiableOn ℂ g (ball z r) ∧ g (ψ t) = t ∧ ∀ w ∈ ball z r, g w ∈ ball (0 : ℂ) 1 ∧ ψ (g w) = w
  metric : ∀ t ∈ ball (0 : ℂ) 1, t ≠ 0 → lam (ψ t) * (‖t‖ * Real.log (1 / ‖t‖) * ‖deriv ψ t‖) = 1
  upper : ∀ a < 1, ∀ t : ℂ, ‖t‖ ≤ a → ∀ e' ∈ E, e' ≠ e → ‖ψ t - e‖ ≤ Cu a * ‖e' - e‖
  lower : ∀ a < 1, ∀ t : ℂ, ‖t‖ ≤ a → ∀ e' ∈ E, e' ≠ e → cl a * ‖e - e'‖ ≤ ‖ψ t - e'‖
  der : ∀ s : ℝ, (∀ e' ∈ E, e' ≠ e → s ≤ ‖e' - e‖) → s ≤ ‖deriv ψ 0‖

/-- A sequence of counterexamples to Proposition 4.1 after Steps 1 and 2 of its proof, in the units in which a closest
pair of the cycle is `0, 1`: `Q n` is the polynomial, `b n l` the point `P^l` of the cycle counted from the one at `0`. -/
structure Seq (𝒰 : Ultrafilter ℕ) (ξ : ℂ) (η : ℝ) (Cu cl : ℝ → ℝ) (p : ℕ → ℕ) (E : ℕ → Set ℂ) (b : ℕ → ℕ → ℂ)
    (Q : ℕ → ℂ → ℂ) (ψ : ℕ → ℕ → ℂ → ℂ) (lam : ℕ → ℂ → ℝ) : Prop where
  xi_norm : ‖ξ‖ = 1
  xi_ne : ξ ≠ 1
  eta_pos : 0 < η
  cl_pos : ∀ a < 1, 0 < cl a
  p_pos : ∀ n, 0 < p n
  fin : ∀ n, (E n).Finite
  poly : ∀ n, ∃ P : ℂ[X], ∀ z, (Q n)^[p n] z = P.eval z
  Qd : ∀ n, Differentiable ℂ (Q n)
  b_zero : ∀ n, b n 0 = 0
  b_one : ∀ n, ∃ k, b n k = 1
  b_mem : ∀ n i, b n i ∈ E n
  fix : ∀ n i, (Q n)^[p n] (b n i) = b n i
  sep : ∀ n i, ∀ e ∈ E n, e ≠ b n i → η ≤ ‖e - b n i‖
  ne : ∀ n i, 0 < i → i < p n → b n i ≠ 0
  psi_per : ∀ n, ψ n (p n) = ψ n 0
  chart : ∀ n i, Chart (E n) (lam n) Cu cl (b n i) (ψ n i)
  rot : ∀ a < (1 : ℝ), ∀ ε > (0 : ℝ), ∀ᶠ n in (𝒰 : Filter ℕ), ∀ l ≤ p n, ∃ (Φ : ℂ → ℂ) (ζ : ℂ),
    DifferentiableOn ℂ Φ (ball 0 a) ∧ ‖ζ‖ = 1 ∧ (l = p n → ‖ζ - ξ‖ ≤ ε) ∧ ∀ t ∈ ball (0 : ℂ) a,
      ‖Φ t‖ < 1 ∧ (t ≠ 0 → Φ t ≠ 0) ∧ (Q n)^[l] (ψ n 0 t) = ψ n l (Φ t) ∧ ‖Φ t - ζ * t‖ ≤ ε ∧ ‖deriv Φ t - ζ‖ ≤ ε
  area : ∀ n, ∫⁻ z in (E n)ᶜ, ENNReal.ofReal (lam n z ^ 2) ≤ ENNReal.ofReal (4 * π * p n)

/-- The punctured unit disk. -/
noncomputable def Dst : Set ℂ := ball 0 1 \ {0}

lemma isOpen_Dst : IsOpen Dst := isOpen_ball.sdiff isClosed_singleton

lemma punctured_preconnected (c : ℂ) {r : ℝ} (hr : 0 < r) : IsPreconnected (ball c r \ {c}) := by
  have h1 : ball c r \ {c} = (fun s => c + exp s) '' {s | s.re < Real.log r} := by
    ext z
    constructor
    · rintro ⟨hz, hz'⟩
      have h2 : z - c ≠ 0 := sub_ne_zero.2 hz'
      refine ⟨log (z - c), ?_, by simp only [exp_log h2]; ring⟩
      rw [mem_ball_iff_norm] at hz
      change (log (z - c)).re < _
      rw [log_re]; exact Real.log_lt_log (norm_pos_iff.2 h2) hz
    · rintro ⟨s, hs, rfl⟩
      refine ⟨?_, fun h => exp_ne_zero s (by simpa only [Set.mem_singleton_iff, add_eq_left] using h)⟩
      rw [mem_ball_iff_norm, add_sub_cancel_left, norm_exp]
      exact (Real.lt_log_iff_exp_lt hr).1 hs
  rw [h1]
  exact ((convex_halfSpace_re_lt _).isPreconnected).image _ (by fun_prop)

lemma cc_of {g : ℕ → ℂ → ℂ} {z w : ℂ} (h : ∀ ε > 0, ∃ δ > 0, ∀ᶠ n in (𝒰 : Filter ℕ), ∀ x ∈ ball z δ, g n x ∈ ball w ε) :
    CC 𝒰 g z w := by
  rw [CC, Metric.tendsto_nhds]
  intro ε hε
  obtain ⟨δ, hδ, h1⟩ := h ε hε
  filter_upwards [h1.prod_mk (ball_mem_nhds z hδ)] with x hx using hx.1 _ hx.2

lemma not_const {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f (ball 0 1)) (hd : deriv f 0 ≠ 0) {t : ℂ} (ht : t ∈ ball (0 : ℂ) 1) :
    ¬ ∀ᶠ z in 𝓝 t, f z = f t := fun h => by
  have h1 := (hf.analyticOnNhd isOpen_ball).eqOn_of_preconnected_of_eventuallyEq
    (analyticOnNhd_const (v := f t)) (convex_ball 0 1).isPreconnected ht h
  have h2 : f =ᶠ[𝓝 0] fun _ => f t := h1.eventuallyEq_of_mem (ball_mem_nhds 0 one_pos)
  exact hd (by rw [h2.deriv_eq, deriv_const])

lemma image_open {f : ℂ → ℂ} (hf : DifferentiableOn ℂ f (ball 0 1)) (hd : deriv f 0 ≠ 0) {s : Set ℂ} (hs : IsOpen s)
    (h : s ⊆ ball 0 1) : IsOpen (f '' s) := by
  rcases (hf.analyticOnNhd isOpen_ball).is_constant_or_isOpen (convex_ball 0 1).isPreconnected with ⟨w, hw⟩ | h'
  · exfalso
    refine not_const hf hd (mem_ball_self one_pos) ?_
    filter_upwards [ball_mem_nhds (0 : ℂ) one_pos] with z hz
    rw [hw z hz, hw 0 (mem_ball_self one_pos)]
  · exact h' s h hs

section
variable {ξ : ℂ} {η : ℝ} {Cu cl : ℝ → ℝ} {p : ℕ → ℕ} {E : ℕ → Set ℂ} {b : ℕ → ℕ → ℂ}
  {Q : ℕ → ℂ → ℂ} {ψ : ℕ → ℕ → ℂ → ℂ} {lam : ℕ → ℂ → ℝ}

/-- Limits of the charts at points of the cycle that stay bounded. -/
lemma Seq.chart_limit (H : Seq 𝒰 ξ η Cu cl p E b Q ψ lam) (i : ℕ → ℕ) {B : ℝ}
    (hB : ∀ᶠ n in (𝒰 : Filter ℕ), ‖b n (i n)‖ ≤ B) : ∃ f : ℂ → ℂ, DifferentiableOn ℂ f (ball 0 1) ∧
      (∀ t ∈ ball (0 : ℂ) 1, CC 𝒰 (fun n => ψ n (i n)) t (f t)) ∧
      (∀ t ∈ ball (0 : ℂ) 1, CC 𝒰 (fun n => deriv (ψ n (i n))) t (deriv f t)) ∧
      Tendsto (fun n => b n (i n)) 𝒰 (𝓝 (f 0)) ∧ deriv f 0 ≠ 0 ∧ ∀ t ∈ ball (0 : ℂ) 1, t ≠ 0 → f t ≠ f 0 := by
  have h0 : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos
  have hsp : ∀ n, ∃ e ∈ E n, e ≠ b n (i n) ∧ ‖e - b n (i n)‖ ≤ max 1 ‖b n (i n)‖ := fun n => by
    obtain ⟨k, hk⟩ := H.b_one n
    by_cases h : b n (i n) = 0
    · exact ⟨1, hk ▸ H.b_mem n k, by rw [h]; exact one_ne_zero, by simp [h]⟩
    · exact ⟨0, H.b_zero n ▸ H.b_mem n 0, Ne.symm h, by simp⟩
  obtain ⟨f, hf, h1, h2⟩ := exists_limit (𝒰 := 𝒰) (g := fun n => ψ n (i n)) isOpen_ball (fun n => (H.chart n _).diff)
    fun z hz => by
      rw [mem_ball_zero_iff] at hz
      refine ⟨(1 - ‖z‖) / 2, by linarith, B + |Cu ((1 + ‖z‖) / 2)| * max 1 B, hB.mono fun n hn w hw => ?_⟩
      obtain ⟨e, he, hne, hle⟩ := hsp n
      have h3 : ‖w‖ ≤ (1 + ‖z‖) / 2 := by
        rw [mem_ball_iff_norm] at hw
        have := norm_add_le (w - z) z
        rw [sub_add_cancel] at this; linarith
      have h4 := (H.chart n (i n)).upper _ (by linarith) w h3 e he hne
      have h5 : Cu ((1 + ‖z‖) / 2) * ‖e - b n (i n)‖ ≤ |Cu ((1 + ‖z‖) / 2)| * max 1 B := by
        gcongr
        · exact le_abs_self _
        · exact hle.trans (max_le_max le_rfl hn)
      have h6 := norm_add_le (ψ n (i n) w - b n (i n)) (b n (i n))
      rw [sub_add_cancel] at h6; linarith
  have h3 : Tendsto (fun n => b n (i n)) 𝒰 (𝓝 (f 0)) :=
    ((h1 0 h0).pt tendsto_const_nhds).congr fun n => (H.chart n _).zero
  have h4 : η ≤ ‖deriv f 0‖ := ge_of_tendsto ((h2 0 h0).pt tendsto_const_nhds).norm
    (Eventually.of_forall fun n => (H.chart n _).der η (H.sep n (i n)))
  have h5 : deriv f 0 ≠ 0 := norm_pos_iff.1 (H.eta_pos.trans_le h4)
  refine ⟨f, hf, h1, h2, h3, h5, fun t ht ht0 he => ?_⟩
  have h6 : 0 < ‖t‖ := norm_pos_iff.2 ht0
  rw [mem_ball_zero_iff] at ht
  have hr : 0 < min ‖t‖ (1 - ‖t‖) := lt_min h6 (by linarith)
  have hs : ball t (min ‖t‖ (1 - ‖t‖)) ⊆ ball 0 1 := fun x hx => by
    rw [mem_ball_iff_norm] at hx
    have := norm_add_le (x - t) t
    rw [sub_add_cancel] at this
    rw [mem_ball_zero_iff]; linarith [min_le_right ‖t‖ (1 - ‖t‖)]
  obtain ⟨δ, hδ, h7⟩ := hit hr (fun n => (H.chart n (i n)).diff.mono hs) (hf.mono hs) (fun z hz => h1 z (hs hz))
    (not_const hf h5 (by rwa [mem_ball_zero_iff]))
  obtain ⟨n, h8, h9⟩ := (h7.and (h3.eventually_mem (ball_mem_nhds _ hδ))).exists
  rw [← he] at h9
  obtain ⟨x, hx, hx'⟩ := h8 h9
  refine (H.chart n (i n)).avoid x (hs hx) ?_ (hx' ▸ H.b_mem n _)
  rintro rfl
  rw [mem_ball_iff_norm, zero_sub, norm_neg] at hx
  exact absurd (min_le_left ‖t‖ (1 - ‖t‖)) (not_le.2 hx)

/-- The limit chart at `0` and its properties; `f '' Dst` is the domain `Ω` of the paper. -/
structure Lim (𝒰 : Ultrafilter ℕ) (ψ : ℕ → ℕ → ℂ → ℂ) (f : ℂ → ℂ) : Prop where
  diff : DifferentiableOn ℂ f (ball 0 1)
  cc : ∀ t ∈ ball (0 : ℂ) 1, CC 𝒰 (fun n => ψ n 0) t (f t)
  cc' : ∀ t ∈ ball (0 : ℂ) 1, CC 𝒰 (fun n => deriv (ψ n 0)) t (deriv f t)
  zero : f 0 = 0
  der : deriv f 0 ≠ 0
  ne : ∀ t ∈ ball (0 : ℂ) 1, t ≠ 0 → f t ≠ 0

lemma Seq.exists_lim (H : Seq 𝒰 ξ η Cu cl p E b Q ψ lam) : ∃ f, Lim 𝒰 ψ f := by
  obtain ⟨f, h1, h2, h3, h4, h5, h6⟩ := H.chart_limit (fun _ => 0) (B := 0) (Eventually.of_forall fun n => by simp [H.b_zero])
  have h7 : f 0 = 0 := tendsto_nhds_unique h4 (by simp only [H.b_zero]; exact tendsto_const_nhds)
  exact ⟨f, h1, h2, h3, h7, h5, fun t ht h0 => h7 ▸ h6 t ht h0⟩

variable {f : ℂ → ℂ}

/-- Points near `f t₀` are `ψ n 0 t` with `t` near `t₀`. -/
lemma Seq.near (H : Seq 𝒰 ξ η Cu cl p E b Q ψ lam) (L : Lim 𝒰 ψ f) {t₀ : ℂ} (ht : t₀ ∈ ball (0 : ℂ) 1) {r : ℝ}
    (hr : 0 < r) : ∃ δ > 0, ∀ᶠ n in (𝒰 : Filter ℕ), ∀ x ∈ ball (f t₀) δ, ∃ t ∈ ball t₀ r ∩ ball 0 1, ψ n 0 t = x := by
  rw [mem_ball_zero_iff] at ht
  have hr' : 0 < min r (1 - ‖t₀‖) := lt_min hr (by linarith)
  have hs : ball t₀ (min r (1 - ‖t₀‖)) ⊆ ball 0 1 := fun x hx => by
    rw [mem_ball_iff_norm] at hx
    have := norm_add_le (x - t₀) t₀
    rw [sub_add_cancel] at this
    rw [mem_ball_zero_iff]; linarith [min_le_right r (1 - ‖t₀‖)]
  obtain ⟨δ, hδ, h⟩ := hit hr' (fun n => (H.chart n 0).diff.mono hs) (L.diff.mono hs) (fun z hz => L.cc z (hs hz))
    (not_const L.diff L.der (by rwa [mem_ball_zero_iff]))
  refine ⟨δ, hδ, h.mono fun n hn x hx => ?_⟩
  obtain ⟨t, h1, h2⟩ := hn hx
  exact ⟨t, ⟨ball_subset_ball (min_le_left _ _) h1, hs h1⟩, h2⟩

/-- The limit of the return: `G (f t) = f (ξ t)`. -/
lemma Seq.ret (H : Seq 𝒰 ξ η Cu cl p E b Q ψ lam) (L : Lim 𝒰 ψ f) {t₀ : ℂ} (ht : t₀ ∈ ball (0 : ℂ) 1) :
    CC 𝒰 (fun n => (Q n)^[p n]) (f t₀) (f (ξ * t₀)) := by
  have hx : ξ * t₀ ∈ ball (0 : ℂ) 1 := by
    rw [mem_ball_zero_iff] at ht ⊢; rwa [norm_mul, H.xi_norm, one_mul]
  refine cc_of fun ε hε => ?_
  obtain ⟨r, hr, h1⟩ := (L.cc _ hx).eventually (ball_mem_nhds _ hε)
  have ht' := mem_ball_zero_iff.1 ht
  obtain ⟨δ, hδ, h2⟩ := H.near L ht (r := min (r / 4) ((1 - ‖t₀‖) / 2)) (lt_min (by linarith) (by linarith))
  refine ⟨δ, hδ, ?_⟩
  filter_upwards [h1, h2, H.rot ((1 + ‖t₀‖) / 2) (by linarith) (r / 4) (by linarith)] with n hn1 hn2 hn3 x hx
  obtain ⟨t, ⟨h3, -⟩, rfl⟩ := hn2 x hx
  obtain ⟨Φ, ζ, -, hζ, hζ', h4⟩ := hn3 (p n) le_rfl
  rw [mem_ball_iff_norm] at h3
  have h3a := h3.trans_le (min_le_left _ _)
  have h3b := h3.trans_le (min_le_right _ _)
  have h5 : ‖t‖ < (1 + ‖t₀‖) / 2 := by
    have := norm_add_le (t - t₀) t₀
    rw [sub_add_cancel] at this; linarith
  obtain ⟨-, -, h6, h7, -⟩ := h4 t (mem_ball_zero_iff.2 h5)
  simp only [h6, H.psi_per]
  refine hn1 _ (mem_ball_iff_norm.2 ?_)
  have h8 : Φ t - ξ * t₀ = (Φ t - ζ * t) + (ζ - ξ) * t + ξ * (t - t₀) := by ring
  rw [h8]
  refine (norm_add₃_le).trans_lt ?_
  rw [norm_mul, norm_mul, H.xi_norm, one_mul]
  have h9 := hζ' rfl
  have h10 : ‖ζ - ξ‖ * ‖t‖ ≤ r / 4 * 1 := by gcongr; linarith
  linarith

lemma Seq.deriv_ret (H : Seq 𝒰 ξ η Cu cl p E b Q ψ lam) :
    Tendsto (fun n => deriv ((Q n)^[p n]) 0) 𝒰 (𝓝 ξ) := by
  rw [Metric.tendsto_nhds]
  intro ε hε
  filter_upwards [H.rot (1 / 2) (by norm_num) (ε / 3) (by linarith)] with n hn
  obtain ⟨Φ, ζ, hΦ, hζ, hζ', h4⟩ := hn (p n) le_rfl
  have h0 : (0 : ℂ) ∈ ball (0 : ℂ) (1 / 2) := mem_ball_self (by norm_num)
  have hψ0 := (H.chart n 0).zero
  rw [H.b_zero] at hψ0
  have h1 := h4 0 h0
  have hF0 : (Q n)^[p n] 0 = 0 := by simpa [H.b_zero] using H.fix n 0
  have hΦ0 : Φ 0 = 0 := by
    by_contra hne
    have h2 := (H.chart n 0).avoid (Φ 0) (mem_ball_zero_iff.2 h1.1) hne
    rw [← H.psi_per, ← h1.2.2.1, hψ0, hF0] at h2
    exact h2 (H.b_zero n ▸ H.b_mem n 0)
  have hψd : HasDerivAt (ψ n 0) (deriv (ψ n 0) 0) 0 :=
    ((H.chart n 0).diff.differentiableAt (ball_mem_nhds 0 one_pos)).hasDerivAt
  have hΦd : HasDerivAt Φ (deriv Φ 0) 0 := (hΦ.differentiableAt (ball_mem_nhds 0 (by norm_num))).hasDerivAt
  have hFd : HasDerivAt (Q n)^[p n] (deriv ((Q n)^[p n]) 0) (ψ n 0 0) := by
    rw [hψ0]; exact ((H.Qd n).iterate (p n)).differentiableAt.hasDerivAt
  have h5 := hFd.comp 0 hψd
  have h6 : HasDerivAt (ψ n 0 ∘ Φ) (deriv (ψ n 0) 0 * deriv Φ 0) 0 := by
    have : HasDerivAt (ψ n 0) (deriv (ψ n 0) 0) (Φ 0) := by rwa [hΦ0]
    exact this.comp 0 hΦd
  have h7 : (Q n)^[p n] ∘ ψ n 0 =ᶠ[𝓝 0] ψ n 0 ∘ Φ := by
    filter_upwards [ball_mem_nhds (0 : ℂ) (by norm_num : (0 : ℝ) < 1 / 2)] with t ht
    have := (h4 t ht).2.2.1
    rwa [H.psi_per] at this
  have h8 := h5.unique (h6.congr_of_eventuallyEq h7)
  have h9 : deriv (ψ n 0) 0 ≠ 0 := norm_pos_iff.1 (H.eta_pos.trans_le ((H.chart n 0).der η (H.sep n 0)))
  have h10 : deriv ((Q n)^[p n]) 0 = deriv Φ 0 := mul_right_cancel₀ h9 (by rw [h8, mul_comm])
  rw [h10, dist_eq_norm_sub]
  calc ‖deriv Φ 0 - ξ‖ = ‖(deriv Φ 0 - ζ) + (ζ - ξ)‖ := by ring_nf
    _ ≤ _ := norm_add_le _ _
    _ < ε := by linarith [h1.2.2.2.2, hζ' rfl]

/-- No fixed point of the return other than `0` in the filled domain. -/
lemma Seq.no_circle (H : Seq 𝒰 ξ η Cu cl p E b Q ψ lam) (L : Lim 𝒰 ψ f) {i : ℕ → ℕ} {q : ℂ} (hq : q ≠ 0)
    (hx : Tendsto (fun n => b n (i n)) 𝒰 (𝓝 q)) {ρ : ℝ} (hρ : 0 < ρ) (hs : sphere q ρ ⊆ f '' Dst) : False :=
  no_second_fixed H.poly (fun n => by simpa [H.b_zero] using H.fix n 0) H.deriv_ret H.xi_norm H.xi_ne L.diff L.zero L.ne
    (fun _ ht => H.ret L ht) hq hρ (hs.trans (image_mono sdiff_subset)) hx fun n => H.fix n _

/-- Values of the limit chart are not limits of points of `E n`. -/
lemma Seq.away (H : Seq 𝒰 ξ η Cu cl p E b Q ψ lam) (L : Lim 𝒰 ψ f) {z : ℂ} (hz : z ∈ f '' Dst) :
    ∃ r > 0, ∀ᶠ n in (𝒰 : Filter ℕ), ball z r ⊆ (E n)ᶜ := by
  obtain ⟨t, ⟨ht, ht0⟩, rfl⟩ := hz
  obtain ⟨δ, hδ, h⟩ := H.near L ht (norm_pos_iff.2 ht0)
  refine ⟨δ, hδ, h.mono fun n hn x hx => ?_⟩
  obtain ⟨s, ⟨h1, h2⟩, rfl⟩ := hn x hx
  refine (H.chart n 0).avoid s h2 ?_
  rintro rfl
  simp at h1

/-- The domain is relatively closed in the set of points away from `E n`: lifting of disks. -/
lemma Seq.closed (H : Seq 𝒰 ξ η Cu cl p E b Q ψ lam) (L : Lim 𝒰 ψ f) {z₀ z₁ : ℂ} {r : ℝ}
    (hE : ∀ᶠ n in (𝒰 : Filter ℕ), ball z₀ r ⊆ (E n)ᶜ) (hz : z₁ ∈ ball z₀ r) (h1 : z₁ ∈ f '' Dst) : z₀ ∈ f '' Dst := by
  have hr : 0 < r := nonempty_ball.1 ⟨_, hz⟩
  obtain ⟨t₁, ⟨ht, ht0⟩, rfl⟩ := h1
  have ht' := mem_ball_zero_iff.1 ht
  have ht0' : 0 < ‖t₁‖ := norm_pos_iff.2 ht0
  set a := (1 + ‖t₁‖) / 2
  obtain ⟨δ, hδ, h2⟩ := H.near L ht (r := min ‖t₁‖ ((1 - ‖t₁‖) / 2)) (lt_min ht0' (by linarith))
  have h3 : ∀ᶠ n in (𝒰 : Filter ℕ), ∃ g : ℂ → ℂ, DifferentiableOn ℂ g (ball z₀ r) ∧ ‖g (f t₁)‖ ≤ a ∧
      ∀ w ∈ ball z₀ r, g w ∈ ball (0 : ℂ) 1 ∧ ψ n 0 (g w) = w := by
    filter_upwards [hE, h2] with n hn hn2
    obtain ⟨t, ⟨h4, h5⟩, h6⟩ := hn2 _ (mem_ball_self hδ)
    rw [mem_ball_iff_norm] at h4
    have h4a := h4.trans_le (min_le_left _ _)
    have h4b := h4.trans_le (min_le_right _ _)
    obtain ⟨g, hg, hg1, hg2⟩ := (H.chart n 0).lift z₀ r hn t h5 (by
      rintro rfl; rw [zero_sub, norm_neg] at h4a; exact lt_irrefl _ h4a) (by rwa [h6])
    refine ⟨g, hg, ?_, hg2⟩
    rw [← h6, hg1]
    have := norm_add_le (t - t₁) t₁
    rw [sub_add_cancel] at this
    simp only [a]; linarith
  classical
  let g : ℕ → ℂ → ℂ := fun n => if h : ∃ g : ℂ → ℂ, DifferentiableOn ℂ g (ball z₀ r) ∧ ‖g (f t₁)‖ ≤ a ∧
      ∀ w ∈ ball z₀ r, g w ∈ ball (0 : ℂ) 1 ∧ ψ n 0 (g w) = w then h.choose else 0
  have hg : ∀ᶠ n in (𝒰 : Filter ℕ), DifferentiableOn ℂ (g n) (ball z₀ r) ∧ ‖g n (f t₁)‖ ≤ a ∧
      ∀ w ∈ ball z₀ r, g n w ∈ ball (0 : ℂ) 1 ∧ ψ n 0 (g n w) = w := h3.mono fun n hn => by
    simp only [g, dite_eq_left hn]; exact hn.choose_spec
  have hgd : ∀ n, DifferentiableOn ℂ (g n) (ball z₀ r) := fun n => by
    by_cases h : ∃ g : ℂ → ℂ, DifferentiableOn ℂ g (ball z₀ r) ∧ ‖g (f t₁)‖ ≤ a ∧
      ∀ w ∈ ball z₀ r, g w ∈ ball (0 : ℂ) 1 ∧ ψ n 0 (g w) = w
    · simp only [g, dite_eq_left h]; exact h.choose_spec.1
    · simp only [g, dite_eq_right h]; exact differentiableOn_const 0
  obtain ⟨G, hG, hc, -⟩ := exists_limit (𝒰 := 𝒰) isOpen_ball hgd fun z hz => by
    obtain ⟨ε, hε, hb⟩ := Metric.isOpen_iff.1 isOpen_ball z hz
    exact ⟨ε, hε, 1, hg.mono fun n hn w hw => (mem_ball_zero_iff.1 (hn.2.2 w (hb hw)).1).le⟩
  have hG1 : ∀ w ∈ ball z₀ r, ‖G w‖ ≤ 1 := fun w hw => le_of_tendsto ((hc w hw).pt tendsto_const_nhds).norm
    (hg.mono fun n hn => (mem_ball_zero_iff.1 (hn.2.2 w hw).1).le)
  have hz0 : z₀ ∈ ball z₀ r := mem_ball_self hr
  have hG2 : ‖G z₀‖ < 1 := by
    refine lt_of_le_of_ne (hG1 _ hz0) fun he => ?_
    have h5 := norm_eqOn_of_isPreconnected_of_isMaxOn (convex_ball z₀ r).isPreconnected isOpen_ball hG hz0
      (fun w hw => by simpa [he] using hG1 w hw) hz
    have h6 : ‖G (f t₁)‖ ≤ a := le_of_tendsto ((hc _ hz).pt tendsto_const_nhds).norm (hg.mono fun n hn => hn.2.1)
    simp only [Function.comp_apply, Function.const_apply, he] at h5
    rw [h5] at h6; simp only [a] at h6; linarith
  have h7 : f (G z₀) = z₀ := by
    refine tendsto_nhds_unique ((L.cc _ (mem_ball_zero_iff.2 hG2)).pt ((hc _ hz0).pt tendsto_const_nhds)) ?_
    exact tendsto_const_nhds.congr' (hg.mono fun n hn => (hn.2.2 _ hz0).2.symm)
  refine ⟨G z₀, ⟨mem_ball_zero_iff.2 hG2, fun h0 => ?_⟩, h7⟩
  rw [mem_singleton_iff] at h0
  rw [h0, L.zero] at h7
  obtain ⟨n, hn⟩ := hE.exists
  exact hn hz0 (h7 ▸ H.b_zero n ▸ H.b_mem n 0)

lemma Lim.isOpen (L : Lim 𝒰 ψ f) : IsOpen (f '' Dst) := image_open L.diff L.der isOpen_Dst sdiff_subset

lemma Seq.subset (H : Seq 𝒰 ξ η Cu cl p E b Q ψ lam) (L : Lim 𝒰 ψ f) {V : Set ℂ} (hV : IsPreconnected V)
    (hE : ∀ z ∈ V, ∃ r > 0, ∀ᶠ n in (𝒰 : Filter ℕ), ball z r ⊆ (E n)ᶜ) (h : (V ∩ f '' Dst).Nonempty) : V ⊆ f '' Dst := by
  refine hV.subset_of_closure_inter_subset L.isOpen h fun z hz => ?_
  obtain ⟨r, hr, h1⟩ := hE z hz.2
  obtain ⟨y, hy, hy'⟩ := Metric.mem_closure_iff.1 hz.1 r hr
  exact H.closed L h1 (by rwa [mem_ball, dist_comm]) hy

/-- **Disjointness**, [Jas26d, proof of Prop 4.1, Step 4]: a cusp at another point of the cycle does not reach `Ω`. -/
lemma Seq.no_other (H : Seq 𝒰 ξ η Cu cl p E b Q ψ lam) (L : Lim 𝒰 ψ f) {i : ℕ → ℕ} {w : ℕ → ℂ} {s y : ℂ}
    (hi : ∀ᶠ n in (𝒰 : Filter ℕ), 0 < i n ∧ i n < p n) (hs : s ∈ Dst) (hw : Tendsto w 𝒰 (𝓝 s))
    (hy : Tendsto (fun n => ψ n (i n) (w n)) 𝒰 (𝓝 y)) (hyΩ : y ∈ f '' Dst) : False := by
  obtain ⟨hs1, hs0⟩ := hs
  have hs1' := mem_ball_zero_iff.1 hs1
  have hcl := H.cl_pos ((1 + ‖s‖) / 2) (by linarith)
  have hB : ∀ᶠ n in (𝒰 : Filter ℕ), ‖b n (i n)‖ ≤ (‖y‖ + 1) / cl ((1 + ‖s‖) / 2) := by
    filter_upwards [hi, hw.norm.eventually_lt_const (by linarith : ‖s‖ < (1 + ‖s‖) / 2),
      hy.norm.eventually_lt_const (by linarith : ‖y‖ < ‖y‖ + 1)] with n h1 h2 h3
    have h4 := (H.chart n (i n)).lower _ (by linarith) (w n) h2.le 0 (H.b_zero n ▸ H.b_mem n 0)
      (H.ne n _ h1.1 h1.2).symm
    rw [sub_zero, sub_zero] at h4
    rw [le_div_iff₀ hcl]; linarith
  obtain ⟨g, hg, hc, -, hb, hd, hne⟩ := H.chart_limit i hB
  have hgy : g s = y := tendsto_nhds_unique ((hc s hs1).pt hw) hy
  have hq : g 0 ≠ 0 := by
    have : η ≤ ‖g 0‖ := ge_of_tendsto hb.norm (hi.mono fun n hn => by
      have := H.sep n 0 _ (H.b_mem n (i n)) (by rw [H.b_zero]; exact H.ne n _ hn.1 hn.2)
      rwa [H.b_zero, sub_zero] at this)
    exact norm_pos_iff.1 (H.eta_pos.trans_le this)
  have hV : g '' Dst ⊆ f '' Dst := by
    refine H.subset L ((punctured_preconnected 0 one_pos).image g (hg.continuousOn.mono sdiff_subset)) ?_
      ⟨y, ⟨s, ⟨hs1, hs0⟩, hgy⟩, hyΩ⟩
    rintro _ ⟨t, ⟨ht, ht0⟩, rfl⟩
    have ht' := mem_ball_zero_iff.1 ht
    have hcl' := H.cl_pos ‖t‖ ht'
    have hη := H.eta_pos
    have hpos : 0 < ‖g t - g 0‖ := norm_pos_iff.2 (sub_ne_zero.2 (hne t ht ht0))
    refine ⟨min (cl ‖t‖ * η / 2) (‖g t - g 0‖ / 2), lt_min (by positivity) (by positivity), ?_⟩
    filter_upwards [Metric.tendsto_nhds.1 ((hc t ht).pt tendsto_const_nhds) (cl ‖t‖ * η / 2) (by positivity),
      Metric.tendsto_nhds.1 hb (‖g t - g 0‖ / 2) (by positivity)] with n h1 h2 x hx hxE
    rw [dist_eq_norm_sub] at h1 h2
    rw [mem_ball_iff_norm'] at hx
    by_cases hxb : x = b n (i n)
    · have h3 := norm_add_le (g t - x) (x - g 0)
      rw [sub_add_sub_cancel] at h3
      rw [← hxb] at h2
      linarith [min_le_right (cl ‖t‖ * η / 2) (‖g t - g 0‖ / 2)]
    · have h3 := (H.chart n (i n)).lower _ ht' t le_rfl x hxE hxb
      have h4 := H.sep n (i n) x hxE hxb
      rw [norm_sub_rev] at h4
      have h5 := norm_add_le (ψ n (i n) t - g t) (g t - x)
      rw [sub_add_sub_cancel] at h5
      have h6 : cl ‖t‖ * η ≤ cl ‖t‖ * ‖b n (i n) - x‖ := by gcongr
      linarith [min_le_left (cl ‖t‖ * η / 2) (‖g t - g 0‖ / 2)]
  obtain ⟨δ, hδ, h1⟩ := Metric.isOpen_iff.1 (image_open hg hd isOpen_ball subset_rfl) (g 0)
    ⟨0, mem_ball_self one_pos, rfl⟩
  refine H.no_circle L hq hb (ρ := δ / 2) (by linarith) fun x hx => ?_
  obtain ⟨t, ht, rfl⟩ := h1 (by rw [mem_ball, mem_sphere.1 hx]; linarith)
  refine hV ⟨t, ⟨ht, ?_⟩, rfl⟩
  rintro rfl
  simp at hx; linarith

/-- The point `1` is outside the filled domain: a disk about it misses `Ω`. -/
lemma Seq.at_one (H : Seq 𝒰 ξ η Cu cl p E b Q ψ lam) (L : Lim 𝒰 ψ f) : Disjoint (ball 1 η) (f '' Dst) := by
  choose k hk using H.b_one
  have h1E : ∀ n, (1 : ℂ) ∈ E n := fun n => hk n ▸ H.b_mem n (k n)
  have hη := H.eta_pos
  rw [Set.disjoint_left]
  intro z hz hzΩ
  have hz1 : z ≠ 1 := by
    rintro rfl
    obtain ⟨r, hr, h⟩ := H.away L hzΩ
    obtain ⟨n, hn⟩ := h.exists
    exact hn (mem_ball_self hr) (h1E n)
  have hV := H.subset L (V := ball 1 η \ {1}) (punctured_preconnected 1 hη) (fun x hx => by
    have hx1 : 0 < ‖x - 1‖ := norm_pos_iff.2 (sub_ne_zero.2 hx.2)
    have hx2 := mem_ball_iff_norm.1 hx.1
    refine ⟨min ‖x - 1‖ (η - ‖x - 1‖), lt_min hx1 (by linarith), Eventually.of_forall fun n y hy hyE => ?_⟩
    rw [mem_ball_iff_norm'] at hy
    by_cases hy1 : y = 1
    · rw [hy1] at hy; exact absurd (min_le_left _ _) (not_le.2 hy)
    · have h2 := H.sep n (k n) y hyE (by rwa [hk])
      rw [hk] at h2
      have h3 := norm_sub_le (x - 1) (x - y)
      rw [sub_sub_sub_cancel_left] at h3
      linarith [min_le_right ‖x - 1‖ (η - ‖x - 1‖)]) ⟨z, ⟨hz, hz1⟩, hzΩ⟩
  refine H.no_circle L (i := k) one_ne_zero (by simp only [hk]; exact tendsto_const_nhds) (ρ := η / 2) (by linarith)
    fun x hx => hV ⟨?_, ?_⟩
  · rw [mem_ball, mem_sphere.1 hx]; linarith
  · rintro rfl; simp at hx; linarith

/-- A punctured disk about `0` lies in `Ω`. -/
lemma Seq.at_zero (H : Seq 𝒰 ξ η Cu cl p E b Q ψ lam) (L : Lim 𝒰 ψ f) : ball 0 η \ {0} ⊆ f '' Dst := by
  have hη := H.eta_pos
  refine H.subset L (punctured_preconnected 0 hη) (fun x hx => ?_) ?_
  · have hx1 : 0 < ‖x‖ := norm_pos_iff.2 hx.2
    have hx2 := mem_ball_zero_iff.1 hx.1
    refine ⟨min ‖x‖ (η - ‖x‖), lt_min hx1 (by linarith), Eventually.of_forall fun n y hy hyE => ?_⟩
    rw [mem_ball_iff_norm'] at hy
    by_cases hy1 : y = 0
    · rw [hy1, sub_zero] at hy; exact absurd (min_le_left _ _) (not_le.2 hy)
    · have h2 := H.sep n 0 y hyE (by rwa [H.b_zero])
      rw [H.b_zero, sub_zero] at h2
      have h3 := norm_sub_le x (x - y)
      rw [sub_sub_cancel] at h3
      linarith [min_le_right ‖x‖ (η - ‖x‖)]
  · obtain ⟨δ, hδ, h1⟩ := Metric.isOpen_iff.1 (image_open L.diff L.der isOpen_ball subset_rfl) (f 0)
      ⟨0, mem_ball_self one_pos, rfl⟩
    rw [L.zero] at h1
    have h2 : 0 < min δ η / 2 := by have := lt_min hδ hη; linarith
    have h3 : ‖((min δ η / 2 : ℝ) : ℂ)‖ = min δ η / 2 := by rw [norm_real, Real.norm_of_nonneg h2.le]
    have h4 : ((min δ η / 2 : ℝ) : ℂ) ≠ 0 := by exact_mod_cast h2.ne'
    obtain ⟨t, ht, ht'⟩ := h1 (mem_ball_zero_iff.2 (by rw [h3]; linarith [min_le_left δ η]))
    refine ⟨_, ⟨mem_ball_zero_iff.2 (by rw [h3]; linarith [min_le_right δ η]), h4⟩, t, ⟨ht, ?_⟩, ht'⟩
    rintro rfl
    exact h4 (ht'.symm.trans L.zero)

end
end MLC.Crit

end
