/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Cusps
public import MLC.NoTwins

@[expose] public section

/-! # CriticalOrbit, Limits

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real Polynomial

namespace MLC.Crit

/-! ## 1. Limits along an ultrafilter -/

variable {𝒰 : Ultrafilter ℕ}

/-- Continuous convergence of `g n` at `z` with limit `w`: `g n z' → w` as `n → 𝒰`, `z' → z`. -/
def CC (𝒰 : Ultrafilter ℕ) (g : ℕ → ℂ → ℂ) (z w : ℂ) : Prop :=
  Tendsto (fun x : ℕ × ℂ => g x.1 x.2) ((𝒰 : Filter ℕ) ×ˢ 𝓝 z) (𝓝 w)

lemma exists_ulim {x : ℕ → ℂ} {C : ℝ} (h : ∀ᶠ n in (𝒰 : Filter ℕ), ‖x n‖ ≤ C) :
    ∃ y, ‖y‖ ≤ C ∧ Tendsto x 𝒰 (𝓝 y) := by
  obtain ⟨y, hy, h1⟩ := (isCompact_closedBall (0 : ℂ) C).ultrafilter_le_nhds (𝒰.map x)
    (by rw [Ultrafilter.coe_map, le_principal_iff, mem_map]
        filter_upwards [h] with n hn
        simpa using hn)
  exact ⟨y, by simpa using hy, h1⟩

lemma CC.pt {g : ℕ → ℂ → ℂ} {z w : ℂ} (h : CC 𝒰 g z w) {x : ℕ → ℂ} (hx : Tendsto x 𝒰 (𝓝 z)) :
    Tendsto (fun n => g n (x n)) 𝒰 (𝓝 w) :=
  Tendsto.comp h (tendsto_id.prodMk hx)

lemma CC.comp {g k : ℕ → ℂ → ℂ} {z w u : ℂ} (h : CC 𝒰 g z w) (h' : CC 𝒰 k w u) :
    CC 𝒰 (fun n x => k n (g n x)) z u :=
  Tendsto.comp h' (tendsto_fst.prodMk h)

lemma CC.iter {g : ℕ → ℂ → ℂ} {z : ℕ → ℂ} (h : ∀ m, CC 𝒰 g (z m) (z (m + 1))) (m : ℕ) :
    CC 𝒰 (fun n => (g n)^[m]) (z 0) (z m) := by
  induction m with
  | zero => exact tendsto_snd
  | succ m ih =>
    have := ih.comp (h m)
    simp only [← Function.iterate_succ_apply'] at this
    exact this

lemma CC.eventually {g : ℕ → ℂ → ℂ} {z w : ℂ} (h : CC 𝒰 g z w) {s : Set ℂ} (hs : s ∈ 𝓝 w) :
    ∃ δ > 0, ∀ᶠ n in (𝒰 : Filter ℕ), ∀ x ∈ ball z δ, g n x ∈ s := by
  have h1 := h.eventually_mem hs
  rw [((𝒰 : Filter ℕ).basis_sets.prod nhds_basis_ball).eventually_iff] at h1
  obtain ⟨⟨A, δ⟩, ⟨hA, hδ⟩, h2⟩ := h1
  refine ⟨δ, hδ, ?_⟩
  filter_upwards [hA] with n hn x hx
  exact h2 (mk_mem_prod hn hx)

/-- A property that holds near every point of a compact set holds eventually on it. -/
lemma compact_eventually {K : Set ℂ} (hK : IsCompact K) {P : ℕ → ℂ → Prop}
    (h : ∀ z ∈ K, ∃ δ > 0, ∀ᶠ n in (𝒰 : Filter ℕ), ∀ x ∈ ball z δ, P n x) :
    ∀ᶠ n in (𝒰 : Filter ℕ), ∀ x ∈ K, P n x := by
  refine hK.induction_on (p := fun s => ∀ᶠ n in (𝒰 : Filter ℕ), ∀ x ∈ s, P n x) (by simp)
    (fun s t hst ht => ht.mono fun n hn x hx => hn x (hst hx))
    (fun s t hs ht => (hs.and ht).mono fun n hn x hx => hx.elim (hn.1 x) (hn.2 x)) fun z hz => ?_
  obtain ⟨δ, hδ, h1⟩ := h z hz
  exact ⟨_, mem_nhdsWithin_of_mem_nhds (ball_mem_nhds z hδ), h1⟩

lemma cc_of_tluo {g : ℕ → ℂ → ℂ} {G : ℂ → ℂ} {U : Set ℂ} (hU : IsOpen U)
    (h : TendstoLocallyUniformlyOn g G 𝒰 U) (hG : ContinuousOn G U) {z : ℂ} (hz : z ∈ U) :
    CC 𝒰 g z (G z) := by
  rw [CC, Metric.tendsto_nhds]
  intro ε hε
  obtain ⟨t, ht, h1⟩ := Metric.tendstoLocallyUniformlyOn_iff.1 h (ε / 2) (by linarith) z hz
  rw [hU.nhdsWithin_eq hz] at ht
  have h2 : ∀ᶠ x in 𝓝 z, dist (G x) (G z) < ε / 2 :=
    Metric.tendsto_nhds.1 (hG.continuousAt (hU.mem_nhds hz)) (ε / 2) (by linarith)
  filter_upwards [h1.prod_mk (h2.and ht)] with x hx
  have := hx.1 x.2 hx.2.2
  rw [dist_comm] at this
  linarith [dist_triangle (g x.1 x.2) (G x.2) (G z), hx.2.1]

/-- **Montel along an ultrafilter.** -/
theorem exists_limit {g : ℕ → ℂ → ℂ} {U : Set ℂ} (hU : IsOpen U) (hd : ∀ n, DifferentiableOn ℂ (g n) U)
    (hb : ∀ z ∈ U, ∃ ρ > 0, ∃ C : ℝ, ∀ᶠ n in (𝒰 : Filter ℕ), ∀ w ∈ ball z ρ, ‖g n w‖ ≤ C) :
    ∃ G : ℂ → ℂ, DifferentiableOn ℂ G U ∧ (∀ z ∈ U, CC 𝒰 g z (G z)) ∧
      ∀ z ∈ U, CC 𝒰 (fun n => deriv (g n)) z (deriv G z) := by
  have h1 : ∀ z ∈ U, ∃ y, Tendsto (fun n => g n z) 𝒰 (𝓝 y) := fun z hz => by
    obtain ⟨ρ, hρ, C, h⟩ := hb z hz
    obtain ⟨y, -, hy⟩ := exists_ulim (h.mono fun n hn => hn z (mem_ball_self hρ))
    exact ⟨y, hy⟩
  choose! G hG using h1
  have h2 : TendstoLocallyUniformlyOn g G 𝒰 U := by
    rw [Metric.tendstoLocallyUniformlyOn_iff]
    intro ε hε z hz
    obtain ⟨ρ₁, hρ₁, C, h⟩ := hb z hz
    obtain ⟨ρ₂, hρ₂, hU'⟩ := Metric.isOpen_iff.1 hU z hz
    set ρ := min ρ₁ ρ₂
    have hρ : 0 < ρ := lt_min hρ₁ hρ₂
    have hC : 0 ≤ |C| + 1 := by positivity
    have hosc : ∀ᶠ n in (𝒰 : Filter ℕ), ∀ w ∈ ball z ρ, ‖g n w - g n z‖ ≤ 2 * (|C| + 1) / ρ * ‖w - z‖ := by
      filter_upwards [h] with n hn w hw
      exact Near.osc ((hd n).mono ((ball_subset_ball (min_le_right _ _)).trans hU'))
        (fun x hx => (hn x (ball_subset_ball (min_le_left _ _) hx)).trans (by linarith [le_abs_self C])) hw
    have hoscG : ∀ w ∈ ball z ρ, ‖G w - G z‖ ≤ 2 * (|C| + 1) / ρ * ‖w - z‖ := fun w hw => by
      have hwU := hU' (ball_subset_ball (min_le_right _ _) hw)
      exact le_of_tendsto ((hG w hwU).sub (hG z hz)).norm (hosc.mono fun n hn => hn w hw)
    set δ := min ρ (ε / 3 / (2 * (|C| + 1) / ρ + 1))
    have hL : 0 ≤ 2 * (|C| + 1) / ρ := by positivity
    have hδ : 0 < δ := lt_min hρ (by positivity)
    refine ⟨ball z δ, mem_nhdsWithin_of_mem_nhds (ball_mem_nhds z hδ), ?_⟩
    filter_upwards [hosc, Metric.tendsto_nhds.1 (hG z hz) (ε / 3) (by linarith)] with n hn hn' w hw
    have hw' := ball_subset_ball (min_le_left _ _) hw
    have h3 := hn w hw'
    have h4 := hoscG w hw'
    have h5 : 2 * (|C| + 1) / ρ * ‖w - z‖ < ε / 3 := by
      have : ‖w - z‖ < ε / 3 / (2 * (|C| + 1) / ρ + 1) := (mem_ball_iff_norm.1 hw).trans_le (min_le_right _ _)
      rw [lt_div_iff₀ (by linarith)] at this
      nlinarith [norm_nonneg (w - z)]
    rw [dist_eq_norm_sub] at hn' ⊢
    calc ‖G w - g n w‖ = ‖(G w - G z) - (g n z - G z) - (g n w - g n z)‖ := by ring_nf
      _ ≤ ‖G w - G z‖ + ‖g n z - G z‖ + ‖g n w - g n z‖ := (norm_sub_le _ _).trans (by gcongr; exact norm_sub_le _ _)
      _ < ε := by linarith
  have hev : ∀ᶠ n in (𝒰 : Filter ℕ), DifferentiableOn ℂ (g n) U := Eventually.of_forall hd
  have hGd := h2.differentiableOn hev hU
  exact ⟨G, hGd, fun z hz => cc_of_tluo hU h2 hGd.continuousOn hz,
    fun z hz => cc_of_tluo hU (h2.deriv hev hU) (hGd.deriv hU).continuousOn hz⟩

/-- **Hurwitz.** Near a point where the limit is not locally constant, `g n` takes all values near `G t₀`. -/
theorem hit {g : ℕ → ℂ → ℂ} {G : ℂ → ℂ} {t₀ : ℂ} {r : ℝ} (hr : 0 < r)
    (hd : ∀ n, DifferentiableOn ℂ (g n) (ball t₀ r)) (hG : DifferentiableOn ℂ G (ball t₀ r))
    (hc : ∀ z ∈ ball t₀ r, CC 𝒰 g z (G z)) (hne : ¬ ∀ᶠ z in 𝓝 t₀, G z = G t₀) :
    ∃ δ > 0, ∀ᶠ n in (𝒰 : Filter ℕ), ball (G t₀) δ ⊆ g n '' ball t₀ r := by
  have ha : AnalyticAt ℂ G t₀ := hG.analyticAt (ball_mem_nhds t₀ hr)
  have h1 : ∀ᶠ z in 𝓝[≠] t₀, G z ≠ G t₀ :=
    ((ha.eventually_eq_or_eventually_ne analyticAt_const).resolve_left hne)
  rw [eventually_nhdsWithin_iff, Metric.eventually_nhds_iff] at h1
  obtain ⟨ε, hε, h1⟩ := h1
  set s := min (r / 2) (ε / 2)
  have hs : 0 < s := lt_min (by linarith) (by linarith)
  have hsr : s < r := (min_le_left _ _).trans_lt (by linarith)
  have hsε : s < ε := (min_le_right _ _).trans_lt (by linarith)
  have hcb : closedBall t₀ s ⊆ ball t₀ r := closedBall_subset_ball hsr
  obtain ⟨w, hw, hmin⟩ := (isCompact_sphere t₀ s).exists_isMinOn (NormedSpace.sphere_nonempty.2 hs.le)
    (((hG.continuousOn.mono (sphere_subset_closedBall.trans hcb)).sub continuousOn_const).norm :
      ContinuousOn (fun z => ‖G z - G t₀‖) _)
  set m := ‖G w - G t₀‖
  have hm : 0 < m := norm_pos_iff.2 (sub_ne_zero.2 (h1 (by rw [mem_sphere.1 hw]; exact hsε)
    (by rintro rfl; simp at hw; linarith)))
  have h2 : ∀ᶠ n in (𝒰 : Filter ℕ), ∀ z ∈ closedBall t₀ s, ‖g n z - G z‖ < m / 8 := by
    refine compact_eventually (isCompact_closedBall t₀ s) fun z hz => ?_
    obtain ⟨δ, hδ, h3⟩ := (hc z (hcb hz)).eventually (ball_mem_nhds _ (by linarith : (0 : ℝ) < m / 16))
    have h4 := (hG.continuousOn.continuousAt (isOpen_ball.mem_nhds (hcb hz))).eventually_mem
      (ball_mem_nhds _ (by linarith : (0 : ℝ) < m / 16))
    obtain ⟨δ', hδ', h4⟩ := Metric.eventually_nhds_iff.1 h4
    refine ⟨min δ δ', lt_min hδ hδ', h3.mono fun n hn x hx => ?_⟩
    have h5 := hn x (ball_subset_ball (min_le_left _ _) hx)
    have h6 := h4 (mem_ball.1 (ball_subset_ball (min_le_right _ _) hx))
    rw [mem_ball_iff_norm] at h5 h6
    calc ‖g n x - G x‖ = ‖(g n x - G z) - (G x - G z)‖ := by ring_nf
      _ ≤ _ := norm_sub_le _ _
      _ < m / 8 := by linarith
  refine ⟨m / 8, by linarith, h2.mono fun n hn => ?_⟩
  have h0 := hn t₀ (mem_closedBall_self hs.le)
  have h3 := (((hd n).mono hcb).diffContOnCl_ball (c := t₀) (R := s) subset_rfl).ball_subset_image_closedBall
    hs (ε := m / 2) (fun z hz => by
      have h4 := hn z (sphere_subset_closedBall hz)
      have h5 : m ≤ ‖G z - G t₀‖ := hmin hz
      have h6 : G z - G t₀ = (g n z - g n t₀) - (g n z - G z) + (g n t₀ - G t₀) := by ring
      have h7 := norm_add_le ((g n z - g n t₀) - (g n z - G z)) (g n t₀ - G t₀)
      rw [← h6] at h7
      have h8 := norm_sub_le (g n z - g n t₀) (g n z - G z)
      linarith) (by
      intro hcon
      have h4 := hn w (sphere_subset_closedBall hw)
      have h7 : g n w = g n t₀ := by
        have h8 : g n =ᶠ[𝓝 t₀] fun _ => g n t₀ := hcon.mono fun z hz => not_not.1 hz
        exact ((hd n).analyticOnNhd isOpen_ball).eqOn_of_preconnected_of_eventuallyEq analyticOnNhd_const
          (convex_ball t₀ r).isPreconnected (mem_ball_self hr) h8 (hcb (sphere_subset_closedBall hw))
      have h9 : m ≤ ‖g n t₀ - G t₀‖ + ‖g n w - G w‖ := by
        have : G w - G t₀ = (g n t₀ - G t₀) - (g n w - G w) := by rw [h7]; ring
        simp only [m]; rw [this]; exact norm_sub_le _ _
      linarith)
  intro y hy
  have : y ∈ ball (g n t₀) (m / 2 / 2) := by
    rw [mem_ball_iff_norm] at hy ⊢
    calc ‖y - g n t₀‖ = ‖(y - G t₀) - (g n t₀ - G t₀)‖ := by ring_nf
      _ ≤ _ := norm_sub_le _ _
      _ < _ := by linarith
  exact image_mono hcb (h3 this)

end MLC.Crit

end
