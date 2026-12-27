/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.CriticalOrbit.Separation

@[expose] public section

/-! # CriticalOrbit, Costs

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section

namespace MLC.Crit

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real Polynomial ENNReal
open MLC.Cusp (CuspChart Uniformization Cycle Moduli Added orb spacing rad cost pre)

lemma union_new (E : Set ℂ) (v : ℂ) : E ∪ ({v} \ E) = insert v E := by
  rw [union_sdiff_self, union_comm, singleton_union]

/-- If `v` is not seen in one chart at each point of the cycle, then in no chart. -/
lemma unseen_orb {E : Set ℂ} {p : ℕ} {b : ℕ → ℂ} {v : ℂ} {a : ℝ} {pr : ℂ → ℂ → ℂ} (ha : a < 1) (hb : ∀ i, b i ∈ E)
    (hpr : ∀ i, CuspChart E (b i) (pr (b i))) (hv : ∀ i, ∀ t : ℂ, ‖t‖ ≤ a → pr (b i) t ≠ v) :
    Cusp.UnseenAt E (orb p b) v a := by
  intro x hx q hq t ht hqt
  obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hx
  obtain ⟨F, -, -, -, h4, -, h6, -⟩ := (hpr i).compare (hb i) hq.diff hq.zero fun z hz hz0 => hq.maps z hz hz0
  have ht1 : t ∈ ball (0 : ℂ) 1 := ball_subset_ball ha.le ht
  exact hv i (F t) ((h6 t ht1).trans (mem_ball_zero_iff.1 ht).le) ((h4 t ht1).trans hqt)

/-- **Step 1** of the proof of Proposition 4.1: if `v ∈ E` or `v` is unseen from the cycle, the costs are small and the
iterates are close to rotations in the cusp charts. Quantitative, with constants independent of the period. -/
lemma step1 (hU : Uniformization) {a η : ℝ} (ha0 : 0 < a) (ha : a < 1) (hη : 0 < η) :
    ∃ ε₁ > 0, ∃ θ₁ > 0, ∀ (c : ℂ) (p : ℕ) (b : ℕ → ℂ) (E : Finset ℂ) (v : ℂ) (pr : ℂ → ℂ → ℂ), Cycle c p b →
      (∀ i, b i ≠ 0) → |‖Cusp.mult p b‖ - 1| < ε₁ → Added c b (E : Set ℂ) ({v} \ (E : Set ℂ)) →
      (∀ i, CuspChart (E : Set ℂ) (b i) (pr (b i))) → (v ∉ E → ∀ i, ∀ t : ℂ, ‖t‖ ≤ 1 - θ₁ → pr (b i) t ≠ v) →
      ∑ i ∈ Finset.range p, cost (E : Set ℂ) (E ∪ ({v} \ (E : Set ℂ))) (b i) ≤ η ∧
      ∑ i ∈ Finset.range p, cost (E : Set ℂ) (pre c (E ∪ ({v} \ (E : Set ℂ)))) (b i) ≤ η ∧
      ∀ i, ∀ l ≤ p, ∃ (Φ : ℂ → ℂ) (ζ : ℂ), DifferentiableOn ℂ Φ (ball 0 a) ∧ ‖ζ‖ = 1 ∧
        (l = p → ζ = Cusp.mult p b / ‖Cusp.mult p b‖) ∧ ∀ t ∈ ball (0 : ℂ) a,
          ‖Φ t‖ < 1 ∧ (t ≠ 0 → Φ t ≠ 0) ∧ (fun z => z ^ 2 + c)^[l] (pr (b i) t) = pr (b (i + l)) (Φ t) ∧
          ‖Φ t - ζ * t‖ ≤ η ∧ ‖deriv Φ t - ζ‖ ≤ η := by
  obtain ⟨δ₁, hδ₁, H⟩ := Cusp.prop_3_4_quant hU ha0 ha hη
  obtain ⟨a₁, ha₁, ha₁', H32⟩ := Cusp.prop_3_2_quant hU (lt_min hδ₁ hη)
  obtain ⟨ε₁, hε₁, hlog⟩ := Metric.continuousAt_iff.1 (Real.continuousAt_log (one_ne_zero)) δ₁ hδ₁
  refine ⟨ε₁, hε₁, 1 - a₁, by linarith, fun c p b E v pr hC hb hμ hA hpr hv => ?_⟩
  have hsum : ∑ i ∈ Finset.range p, cost (E : Set ℂ) (E ∪ ({v} \ (E : Set ℂ))) (b i) ≤ min δ₁ η := by
    rw [union_new]
    by_cases hvE : v ∈ E
    · have h1 : insert v (E : Set ℂ) = E := insert_eq_of_mem hvE
      rw [h1, Finset.sum_eq_zero fun i _ => ?_]
      · exact (lt_min hδ₁ hη).le
      · rw [cost, div_self (rad_pos hU hA i).ne', Real.log_one]
    · have h1 := H32 E (orb p b) hA.nontriv (fun x hx => by
        obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hx; exact hA.cycle i) v hvE (unseen_orb ha₁' hA.cycle hpr
        fun i t ht => hv hvE i t (by linarith))
      rwa [orb, Finset.sum_image (fun x hx y hy hxy => hC.inj (by simpa using hx) (by simpa using hy) hxy)] at h1
  obtain ⟨h1, h2⟩ := H c p b E _ pr hC hb hA hpr (hsum.trans (min_le_left _ _)) (by
    have := hlog (x := ‖Cusp.mult p b‖) (by rwa [Real.dist_eq])
    rw [Real.log_one, Real.dist_eq, sub_zero] at this; exact this.le)
  refine ⟨hsum.trans (min_le_right _ _), h1, fun i l hl => ?_⟩
  rcases Nat.eq_zero_or_pos l with rfl | hl0
  · refine ⟨id, 1, differentiableOn_id, by simp, fun h => absurd h hC.pos.ne, fun t ht => ⟨?_, fun h => h, rfl, ?_, ?_⟩⟩
    · exact (mem_ball_zero_iff.1 ht).trans ha
    · simpa using hη.le
    · simpa using hη.le
  · obtain ⟨Φ, ζ, h3, h4, h5, h6, h7, h8, h9⟩ := h2 i l hl0 hl
    have h0 : (0 : ℂ) ∈ ball (0 : ℂ) a := mem_ball_self ha0
    have hΦ0 : Φ 0 = 0 := by
      by_contra hne
      have h10 := h7 0 h0
      rw [(hpr i).zero, iter hC] at h10
      exact (hpr (i + l)).maps _ (h6 h0) hne (h10 ▸ hA.cycle (i + l))
    refine ⟨Φ, ζ, h4, h3, h9, fun t ht => ⟨mem_ball_zero_iff.1 (h6 ht), fun hne h => hne (h5 ht h0 (h.trans hΦ0.symm)),
      h7 t ht, ?_, ?_⟩⟩
    · linarith [h8 t ht, norm_nonneg (deriv Φ t - ζ)]
    · linarith [h8 t ht, norm_nonneg (Φ t - ζ * t)]

/-- **Proposition 4.1** (for `d = 2`): the extra point is new and seen from the cycle. For every `h > 0` there are
`ε, θ > 0`, depending on `δ, K, h` only and not on the period. (`B` is `orb p b`, and the last statement holds for each
cusp chart `q` at `e = b_j`, which is unique up to a rotation.) -/
theorem prop_4_1 (hU : Uniformization) (hS : Near.Schottky) {δ : ℝ} (hδ : 0 < δ) (K : ℝ) {h : ℝ}
    (hh : 0 < h) : ∃ ε > 0, ∃ θ > 0, ∀ (c : ℂ) (p : ℕ) (b : ℕ → ℂ), Hyp δ K ε c p b → ∀ T : Finset ℂ,
      Disjoint (orb p b) T → T.card ≤ p → (∃ i, ∀ x ∈ T, h * spacing (orb p b) (b i) ≤ ‖x - b i‖) →
      ∀ v : ℂ, (∀ x ∈ orb p b ∪ T, x ^ 2 + c ∈ insert v ((orb p b ∪ T : Finset ℂ) : Set ℂ)) →
        c ∈ insert v ((orb p b ∪ T : Finset ℂ) : Set ℂ) →
        v ∉ orb p b ∪ T ∧ ∃ e ∈ orb p b, ∀ q, CuspChart ((orb p b ∪ T : Finset ℂ) : Set ℂ) e q →
          ∃ t : ℂ, ‖t‖ ≤ 1 - θ ∧ q t = v := by
  by_contra hcon
  push Not at hcon
  obtain ⟨S, hS0, hcost⟩ := transport_cost hU K
  obtain ⟨ε₀, hε₀, θ₀, hθ₀, H₀⟩ := step1 hU (a := 1 / 2) (η := 1) (by norm_num) (by norm_num) one_pos
  let s : ℕ → ℝ := fun n => 1 / ((n : ℝ) + 2)
  have hs0 : ∀ n, 0 < s n := fun n => by positivity
  have hs1 : ∀ n, s n ≤ 1 / 2 := fun n => by
    simp only [s]; gcongr; linarith [n.cast_nonneg (α := ℝ)]
  have hslim : Tendsto s atTop (𝓝 0) := tendsto_const_nhds.div_atTop
    (tendsto_atTop_add_const_right _ _ tendsto_natCast_atTop_atTop)
  choose c p b hyp T hdisj hcard hsep v himg hcv hbad using fun n : ℕ =>
    hcon (min (s n) ε₀) (lt_min (hs0 n) hε₀) (min (s n) θ₀) (lt_min (hs0 n) hθ₀)
  set E : ℕ → Finset ℂ := fun n => orb (p n) (b n) ∪ T n with hE
  have hC := fun n => (hyp n).cyc
  have hp := fun n => (hyp n).two
  have hBE : ∀ n, orb (p n) (b n) ⊆ E n := fun n => Finset.subset_union_left
  have hb : ∀ n i, b n i ≠ 0 := fun n i => by obtain ⟨r', hr, -⟩ := (hyp n).mod; exact hr.ne i
  have hA := fun n => added_of (hC n) (hp n) (hBE n) (himg n) (hcv n)
  have hbE : ∀ n i, b n i ∈ (E n : Set ℂ) := fun n i => hBE n (Cusp.mem_orb (hC n))
  -- the charts
  have hpr : ∀ n, ∃ pr : ℂ → ℂ → ℂ, (∀ i, CuspChart (E n : Set ℂ) (b n i) (pr (b n i))) ∧
      (v n ∉ E n → ∀ i, ∀ t : ℂ, ‖t‖ ≤ 1 - min (s n) θ₀ → pr (b n i) t ≠ v n) := fun n => by
    have h1 : ∀ e, ∃ q, e ∈ orb (p n) (b n) → CuspChart (E n : Set ℂ) e q ∧
        (v n ∉ E n → ∀ t : ℂ, ‖t‖ ≤ 1 - min (s n) θ₀ → q t ≠ v n) := fun e => by
      by_cases he : e ∈ orb (p n) (b n)
      · by_cases hv : v n ∈ E n
        · obtain ⟨q, hq⟩ := hU.chart _ (hA n).fin (hA n).nontriv e (hBE n he)
          exact ⟨q, fun _ => ⟨hq, fun h => absurd hv h⟩⟩
        · obtain ⟨q, hq, hq'⟩ := hbad n hv e he
          exact ⟨q, fun _ => ⟨hq, fun _ => hq'⟩⟩
      · exact ⟨id, fun h => absurd h he⟩
    choose pr h2 using h1
    exact ⟨pr, fun i => (h2 _ (Cusp.mem_orb (hC n))).1, fun hv i => (h2 _ (Cusp.mem_orb (hC n))).2 hv⟩
  choose pr hpr hunseen using hpr
  -- Step 2
  have hC0 : 0 < Cusp.C₀ := one_pos.trans_le (Cusp.one_le_C₀ hU)
  set η : ℝ := Real.exp (-(S + 2)) * min 1 h / Cusp.C₀ ^ 2 with hη
  have hη0 : 0 < η := by have := lt_min one_pos hh; positivity
  have hsepE : ∀ n i, η * spacing (orb (p n) (b n)) (b n i) ≤ spacing (E n) (b n i) := fun n i => by
    obtain ⟨r', hr, -⟩ := (hyp n).mod
    obtain ⟨j, hj⟩ := hsep n
    obtain ⟨h1, h2, -⟩ := H₀ (c n) (p n) (b n) (E n) (v n) (pr n) (hC n) (hb n)
      ((hyp n).near.trans_le (min_le_right _ _)) (hA n) (hpr n)
      (fun hv i t ht => hunseen n hv i t (ht.trans (by linarith [min_le_right (s n) θ₀])))
    refine separation hU (hC n) (hb n) (added_c (hC n) (hp n) hr) (hA n) (hcost δ _ (c n) (p n) (b n)
      ((min_le_left _ _).trans (hs1 n)) (hyp n)) (S' := 2) (by rw [Finset.sum_add_distrib]; linarith)
      (lt_min one_pos hh) (j := j) ?_ i
    obtain ⟨x, hx, hne, h3⟩ := Cusp.exists_nearest (hA n).fin (hA n).nontriv (b n j)
    have h4 := Cusp.spacing_nonneg (orb (p n) (b n) : Set ℂ) (b n j)
    rw [h3]
    rcases Finset.mem_union.1 (show x ∈ orb (p n) (b n) ∪ T n from hx) with h5 | h5
    · calc _ ≤ 1 * spacing (orb (p n) (b n) : Set ℂ) (b n j) := by gcongr; exact min_le_left _ _
        _ ≤ _ := by rw [one_mul]; exact Cusp.spacing_le h5 hne
    · calc _ ≤ h * spacing (orb (p n) (b n) : Set ℂ) (b n j) := by gcongr; exact min_le_right _ _
        _ ≤ _ := hj x h5
  -- the limit multiplier
  let 𝒰 : Ultrafilter ℕ := hyperfilter ℕ
  have h𝒰 : (𝒰 : Filter ℕ) ≤ atTop := Nat.hyperfilter_le_atTop
  have hμ1 : ∀ n, |‖Cusp.mult (p n) (b n)‖ - 1| ≤ s n := fun n => ((hyp n).near.trans_le (min_le_left _ _)).le
  obtain ⟨ξ, -, hξ⟩ := exists_ulim (𝒰 := 𝒰) (x := fun n => Cusp.mult (p n) (b n)) (C := 2)
    (Eventually.of_forall fun n => by have := (abs_le.1 (hμ1 n)).2; have := hs1 n; linarith)
  have hnorm : Tendsto (fun n => ‖Cusp.mult (p n) (b n)‖) 𝒰 (𝓝 1) := by
    refine Tendsto.mono_left ?_ h𝒰
    rw [tendsto_iff_norm_sub_tendsto_zero]
    exact squeeze_zero (fun _ => norm_nonneg _) (fun n => by rw [Real.norm_eq_abs]; exact hμ1 n) hslim
  have hξ1 : ‖ξ‖ = 1 := tendsto_nhds_unique hξ.norm hnorm
  have hξne : ξ ≠ 1 := by
    rintro rfl
    have h1 := (hξ.sub_const 1).norm
    rw [sub_self, norm_zero] at h1
    have := ge_of_tendsto' h1 fun n => (hyp n).away
    linarith
  have hζ : Tendsto (fun n => Cusp.mult (p n) (b n) / (‖Cusp.mult (p n) (b n)‖ : ℂ)) 𝒰 (𝓝 ξ) := by
    have h1 := hξ.div ((continuous_ofReal.tendsto _).comp hnorm) (by simp)
    rw [ofReal_one, div_one] at h1; exact h1
  -- normalization
  choose k k' hkk hmin using fun n => closest (hC n) (hp n)
  set d : ℕ → ℂ := fun n => b n (k' n) - b n (k n) with hd
  have hd0 : ∀ n, d n ≠ 0 := fun n => sub_ne_zero.2 (hkk n).symm
  obtain ⟨Cu, cl, hc1, hc2⟩ := exists_const hU
  have hinv : ∀ n z, b n (k n) + d n * ((z - b n (k n)) / d n) = z := fun n z => by
    have := hd0 n; field_simp; ring
  have hsub : ∀ n z w, ‖(z - b n (k n)) / d n - w‖ = ‖z - (b n (k n) + d n * w)‖ / ‖d n‖ := fun n z w => by
    have := hd0 n
    rw [← norm_div]; congr 1; field_simp; ring
  refine Seq.false (𝒰 := 𝒰) (ξ := ξ) (η := η) (Cu := Cu) (cl := cl) (p := p)
    (E := fun n => (fun w => b n (k n) + d n * w) ⁻¹' (E n : Set ℂ))
    (b := fun n l => (b n (k n + l) - b n (k n)) / d n)
    (Q := fun n => conjP (c n) (b n (k n)) (d n))
    (ψ := fun n l t => (pr n (b n (k n + l)) t - b n (k n)) / d n)
    (lam := fun n w => ‖d n‖ * Cusp.lam (E n : Set ℂ)ᶜ (b n (k n) + d n * w)) hS ?_
  refine
    { xi_norm := hξ1
      xi_ne := hξne
      eta_pos := hη0
      cl_pos := fun a ha => (hc1 a ha).2
      p_pos := fun n => (hC n).pos
      fin := fun n => ?_
      poly := fun n => conjP_poly _ _ (hd0 n) _
      Qd := fun n => ?_
      b_zero := fun n => by simp
      b_one := fun n => ?_
      b_mem := fun n i => ?_
      fix := fun n i => ?_
      sep := fun n i e he hne => ?_
      ne := fun n i h0 hi => ?_
      psi_per := fun n => ?_
      chart := fun n i => chart_normalize hU hc1 hc2 (hA n).fin (hA n).nontriv (hbE n _) (hpr n _) (hd0 n)
      rot := fun a ha ε hε => ?_
      area := fun n => ?_ }
  · refine (hA n).fin.preimage fun x _ y _ hxy => ?_
    exact mul_left_cancel₀ (hd0 n) (add_left_cancel hxy)
  · unfold conjP; fun_prop
  · obtain ⟨l, -, hl⟩ := reach (hC n) (k n) (k' n)
    exact ⟨l, by rw [hl]; exact div_self (hd0 n)⟩
  · rw [mem_preimage, hinv]; exact hbE n _
  · rw [conjP_iter _ _ (hd0 n), hinv, iter (hC n), (hC n).per]
  · have h1 : b n (k n) + d n * e ≠ b n (k n + i) := fun h => hne (by
      rw [← h]; have := hd0 n; field_simp; ring)
    have h2 := Cusp.spacing_le (show b n (k n) + d n * e ∈ (E n : Set ℂ) from he) h1
    rw [norm_sub_rev, hsub, norm_sub_rev, le_div_iff₀ (norm_pos_iff.2 (hd0 n))]
    refine le_trans ?_ ((hsepE n (k n + i)).trans h2)
    gcongr; exact hmin n _
  · exact div_ne_zero (sub_ne_zero.2 (ne_of_lt (hC n) (k n) h0 hi)) (hd0 n)
  · simp only [(hC n).per, add_zero]
  · obtain ⟨ε₁, hε₁, θ₁, hθ₁, H₁⟩ := step1 hU (a := max a (1 / 2)) (η := ε) (lt_max_of_lt_right (by norm_num))
      (max_lt ha (by norm_num)) hε
    have hsub' : ball (0 : ℂ) a ⊆ ball 0 (max a (1 / 2)) := ball_subset_ball (le_max_left _ _)
    filter_upwards [h𝒰 (hslim.eventually_lt_const hε₁), h𝒰 (hslim.eventually_lt_const hθ₁),
      (tendsto_iff_norm_sub_tendsto_zero.1 hζ).eventually_lt_const hε] with n h1 h2 h3 l hl
    obtain ⟨-, -, h4⟩ := H₁ (c n) (p n) (b n) (E n) (v n) (pr n) (hC n) (hb n)
      ((hyp n).near.trans_le ((min_le_left _ _).trans h1.le)) (hA n) (hpr n)
      (fun hv i t ht => hunseen n hv i t (ht.trans (by linarith [min_le_left (s n) θ₀])))
    obtain ⟨Φ, ζ, h5, h6, h7, h8⟩ := h4 (k n) l hl
    refine ⟨Φ, ζ, h5.mono hsub', h6, fun hlp => by rw [h7 hlp]; exact h3.le, fun t ht => ?_⟩
    obtain ⟨g1, g2, g3, g4, g5⟩ := h8 t (hsub' ht)
    refine ⟨g1, g2, ?_, g4, g5⟩
    rw [conjP_iter _ _ (hd0 n), hinv, add_zero, g3]
  · rw [area_normalize hU (E n) (hA n).nontriv (hd0 n)]
    refine ENNReal.ofReal_le_ofReal ?_
    have h1 : (E n).card ≤ p n + p n := (Finset.card_union_le _ _).trans
      (Nat.add_le_add (Finset.card_image_le.trans (by simp)) (hcard n))
    have h2 : ((E n).card : ℝ) ≤ p n + p n := by exact_mod_cast h1
    nlinarith [Real.pi_pos]

end MLC.Crit

end
