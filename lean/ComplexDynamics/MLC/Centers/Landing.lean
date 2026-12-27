/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Centers.RootData

@[expose] public section

/-! # Centers, Landing

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

namespace Pre
variable {Y : ℂ → ℂ → ℂ} {c : ℝ → ℂ} {n : ℕ} {ϑ d q₁ M : ℝ} {Ψ : ℝ → ℂ → ℂ} {Φ₀ : ℂ → ℂ} {w e u x : ℝ → ℂ}

/-- the first point `L₀` lies in the region -/
lemma L_Reg (P : Pre Y c n ϑ d q₁ M Ψ Φ₀ w e u x) {ε : ℝ} (h1 : ε ≤ 1) {q : ℝ} (hq : q ∈ Icc 0 q₁) : log (w q) ∈ Reg ε := by
  obtain ⟨-, h2, h3⟩ := P.log_w hq
  have h4 := abs_le.1 h3
  have := Real.pi_gt_three
  have := Real.pi_lt_four
  exact ⟨by linarith, by linarith, by linarith⟩

lemma ell_Reg {L₀ : ℂ} {ε θ t : ℝ} (hL : L₀ ∈ Reg ε) (h1 : ε ≤ 1) (h2 : ε ≤ θ) (h3 : ε ≤ 2 * π - θ) (ht : t ∈ Icc (0 : ℝ) 1) : ell L₀ θ t ∈ Reg ε := by
  have hpi := Real.pi_gt_three
  have hπ : (π * Complex.I : ℂ) ∈ Reg ε := ⟨by simp, by simp; linarith, by simp; linarith⟩
  have hθ : (θ * Complex.I : ℂ) ∈ Reg ε := ⟨by simp, by simpa using h2, by simpa using h3⟩
  rcases le_total t (1 / 2) with h | h
  · have := convex_Reg ε hL hπ (a := 1 - 2 * t) (b := 2 * t) (by linarith) (by linarith [ht.1]) (by ring)
    convert this using 1
    rw [ell_first h, real_smul, real_smul]; push_cast; ring
  · have := convex_Reg ε hπ hθ (a := 2 - 2 * t) (b := 2 * t - 1) (by linarith [ht.2]) (by linarith) (by ring)
    convert this using 1
    rw [ell_second h, real_smul, real_smul]; push_cast; ring

/-- **Lemma 10.4(b)** of [Jas26b], one side of the root: for paths `ϖ_s` near enough to `v_*` the family is continuous up to the root, avoids
`E`, and coincides with `Γ_s` away from the root. -/
theorem side (P : Pre Y c n ϑ d q₁ M Ψ Φ₀ w e u x) (vs : ℝ) : ∃ ε : ℝ, 0 < ε ∧ ∀ (δ₀ : ℝ) (ϖ : ℝ → ℝ → ℂ), 0 < δ₀ → Tail Ψ Φ₀ x vs ε δ₀ ϖ →
    ∃ δ : ℝ, Side Y c n ϑ d q₁ δ Ψ (Phq Ψ Φ₀) (fun q => log (w q)) (thq e u) ϖ u x := by
  have hpi := Real.pi_gt_three
  -- the argument at `v_*`
  have hvs : (0 : ℝ) ≤ ((vs : ℂ)).im := by simp
  have hcn : ‖cay vs‖ = 1 := by
    have h := normSq_cay hvs
    rw [ofReal_im, mul_zero, mul_eq_zero] at h
    have h2 := (h.resolve_left (by have := norm_pos_iff.2 (add_I_ne hvs); positivity))
    exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 (by linarith)
  have hc1 : cay vs ≠ 1 := fun h => by
    rw [cay, div_eq_one_iff_eq (add_I_ne hvs)] at h
    have : (2 : ℂ) * Complex.I = 0 := by linear_combination -h
    simp at this
  have hslit : -cay vs ∈ slitPlane := by
    rw [mem_slitPlane_iff_arg]
    refine ⟨fun h => hc1 ?_, norm_pos_iff.1 (by rw [norm_neg, hcn]; exact one_pos)⟩
    have h2 := norm_mul_exp_arg_mul_I (-cay vs)
    rw [norm_neg, hcn, h, ofReal_one, one_mul, exp_pi_mul_I] at h2
    linear_combination h2
  set A := arg (-cay vs) with hA
  have hA1 : |A| < π := lt_of_le_of_ne (abs_arg_le_pi _) fun h => by
    have h1 := (mem_slitPlane_iff_arg.1 hslit).1
    have h2 := neg_pi_lt_arg (-cay vs)
    rcases abs_cases A with ⟨h3, -⟩ | ⟨h3, -⟩
    · exact h1 (by rw [← hA, ← h3, h])
    · rw [← hA] at h2; linarith
  set ε' := (π - |A|) / 2 with hε'
  have hε0 : 0 < ε' := by linarith
  have hcc : ContinuousAt (fun v => -cay v) (vs : ℂ) :=
    ((continuousAt_id.sub continuousAt_const).div (continuousAt_id.add continuousAt_const) (add_I_ne hvs)).neg
  have hca : ContinuousAt (fun v => arg (-cay v)) (vs : ℂ) := ContinuousAt.comp (g := arg) (f := fun v => -cay v) (continuousAt_arg hslit) hcc
  obtain ⟨ε, hε, hball⟩ := Metric.eventually_nhds_iff.1 ((hcc.eventually (isOpen_slitPlane.mem_nhds hslit)).and
    (hca.eventually (ball_mem_nhds _ hε0)))
  refine ⟨ε, hε, fun δ₀ ϖ hδ₀ T => ?_⟩
  set ε₁ := min ε' 1 with hε₁
  have hε₁0 : 0 < ε₁ := lt_min hε0 one_pos
  have hε₁1 : ε₁ ≤ 1 := min_le_right _ _
  have hε₁' : ε₁ ≤ ε' := min_le_left _ _
  -- the argument of the cut
  obtain ⟨η, hη, hηa⟩ := Metric.eventually_nhds_iff.1 ((continuousAt_arg (x := 1) (Or.inl one_pos)).eventually (ball_mem_nhds _ hε0))
  have hM := P.M_pos
  obtain ⟨δ, hδ, hδ1, hδ2, hδ3, hδ4⟩ : ∃ δ : ℝ, 0 < δ ∧ δ ≤ q₁ ∧ δ ≤ δ₀ ∧ M * δ ≤ ε₁ / 100 ∧ M * δ < η := by
    refine ⟨min (min q₁ δ₀) (min (ε₁ / (100 * M)) (η / (2 * M))), ?_, ?_, ?_, ?_, ?_⟩
    · have := P.q₁_pos; positivity
    · exact (min_le_left _ _).trans (min_le_left _ _)
    · exact (min_le_left _ _).trans (min_le_right _ _)
    · have h1 : min (min q₁ δ₀) (min (ε₁ / (100 * M)) (η / (2 * M))) ≤ ε₁ / (100 * M) := (min_le_right _ _).trans (min_le_left _ _)
      calc _ ≤ M * (ε₁ / (100 * M)) := by gcongr
        _ = _ := by field_simp
    · have h1 : min (min q₁ δ₀) (min (ε₁ / (100 * M)) (η / (2 * M))) ≤ η / (2 * M) := (min_le_right _ _).trans (min_le_right _ _)
      calc _ ≤ M * (η / (2 * M)) := by gcongr
        _ = η / 2 := by field_simp
        _ < η := by linarith
  have hI : Ico 0 δ ⊆ Ico 0 δ₀ := Ico_subset_Ico_right hδ2
  have hsubI : Ico 0 δ ×ˢ Icc (0 : ℝ) 1 ⊆ Ico 0 δ₀ ×ˢ Icc 0 1 := prod_mono hI subset_rfl
  have hnear : ∀ q ∈ Ico 0 δ, ∀ t ∈ Icc (0 : ℝ) 1, -cay (ϖ q t) ∈ slitPlane ∧ |arg (-cay (ϖ q t)) - A| < ε' := fun q hq t ht => by
    have := hball (y := ϖ q t) (by rw [dist_eq_norm]; exact T.near q (hI hq) t ht)
    refine ⟨this.1, ?_⟩
    have h2 := this.2
    exact h2
  have him : ∀ q ∈ Ico 0 δ, ∀ t ∈ Icc (0 : ℝ) 1, 0 ≤ (ϖ q t).im := fun q hq t ht => by
    rcases ht.2.eq_or_lt with rfl | h
    · exact (T.im1 q (hI hq)).ge
    · exact (T.im q (hI hq) t ⟨ht.1, h⟩).le
  have hA2 := abs_lt.1 hA1
  have hA3 := le_abs_self A
  have hA4 := neg_abs_le A
  have hLgR : ∀ q ∈ Ico 0 δ, ∀ t ∈ Icc (0 : ℝ) 1, Lg (ϖ q t) ∈ Reg ε₁ := fun q hq t ht => by
    have h1 := abs_lt.1 (hnear q hq t ht).2
    have h2 : (Lg (ϖ q t)).re ≤ 0 := by rw [Lg_re]; exact Real.log_nonpos (norm_nonneg _) (norm_cay_le (him q hq t ht))
    refine ⟨h2, ?_, ?_⟩ <;> rw [Lg_im] <;> linarith
  have hLθ : ∀ q ∈ Ioo 0 δ, Lg (ϖ q 1) = thq e u q * Complex.I := fun q hq => by
    have hq' : q ∈ Ioc 0 q₁ := ⟨hq.1, hq.2.le.trans hδ1⟩
    have hqI : q ∈ Ico 0 δ := ⟨hq.1.le, hq.2⟩
    have h1I : (1 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨zero_le_one, le_rfl⟩
    have h0 := him q hqI 1 h1I
    have h1 : chi q (cay (ϖ q 1)) = u q := by
      refine (P.chart q hq').inj (mem_closedBall_zero_iff.2 (norm_chi_le hq.1 (P.le_one hq') (norm_cay_le h0)))
        (mem_closedBall_zero_iff.2 (P.u_norm q hq').le) ?_
      rw [T.stop q ⟨hq.1, hq.2.trans_le hδ2⟩, P.xu q hq']
    have h2 : cay (ϖ q 1) = chi q (u q) := by rw [← h1, chi_chi hq.1 (P.le_one hq') (norm_cay_le h0)]
    have h3 : exp (Lg (ϖ q 1)) = exp (thq e u q * Complex.I) := by
      rw [P.exp_thq hq', exp_Lg, h2]
      rw [h2]; exact norm_pos_iff.1 (by rw [P.chi_u hq']; exact one_pos)
    obtain ⟨m, hm⟩ := exp_eq_exp_iff_exists_int.1 h3
    have h4 : (Lg (ϖ q 1)).im = thq e u q + m * (2 * π) := by rw [hm]; simp
    have h5 : |arg (e q)| < ε' := by
      have := hηa (y := e q) (by
        rw [dist_eq_norm]; exact (P.e_M q hq').trans_lt (lt_of_le_of_lt (by gcongr; exact hq.2.le) hδ4))
      rwa [arg_one, Real.dist_eq, sub_zero] at this
    have h6 := abs_lt.1 (hnear q hqI 1 h1I).2
    have h7 := abs_lt.1 h5
    have h8 := abs_le.1 (abs_arg_le_pi (-(chi q (u q)) / e q))
    rw [Lg_im, thq] at h4
    have h9 : m = 0 := by
      have h10 : (m : ℝ) * (2 * π) < 1 * (2 * π) := by linarith
      have h11 : (-1 : ℝ) * (2 * π) < m * (2 * π) := by linarith
      have h12 : (m : ℝ) < 1 := lt_of_mul_lt_mul_right h10 (by linarith)
      have h13 : (-1 : ℝ) < m := lt_of_mul_lt_mul_right h11 (by linarith)
      have h14 : m < 1 := by exact_mod_cast h12
      have h15 : -1 < m := by exact_mod_cast h13
      omega
    rw [hm, h9]; simp
  refine ⟨δ, ⟨P.q₁_lt, hδ, hδ1, P.Ψ_cont, P.ray_cont, P.u_norm, P.xu, ?_, fun q hq => ?_, fun q hq => ?_, ?_, P.thq_cont, fun q hq => P.exp_thq hq,
    T.cont.mono hsubI, fun q hq => T.im q (hI hq), fun q hq => (T.im1 q (hI hq)).ge, fun q hq t ht => (hnear q hq t ht).1, hLθ,
    P.Phq_cont.mono (prod_mono (fun q hq => ⟨hq.1, hq.2.le.trans hδ1⟩) subset_rfl), fun q hq v _ => ite_eq_right (not_le.2 hq.1),
    T.img_cont.mono hsubI, P.ray_avoid, ?_, ?_⟩⟩
  · exact P.w_cont.clog fun q hq => Or.inl (P.w_re q hq)
  · have := (P.log_w hq).2.1; linarith
  · rw [(P.log_w ⟨hq.1.le, hq.2⟩).1]; exact P.start q hq
  · simp only [Phq, le_refl, ite_true]
    rw [(P.log_w ⟨le_rfl, P.q₁_pos.le⟩).1]; exact P.start0
  · intro v hv hv'; simp only [Phq, le_refl, ite_true]; exact P.avoid0 v hv hv'
  · -- the paths avoid `E`
    intro q hq t ht hE
    have hq' : q ∈ Icc 0 q₁ := ⟨hq.1.le, hq.2⟩
    obtain ⟨hw1, hw2, hw3⟩ := P.log_w hq'
    set L := (1 - (lam' δ q : ℂ)) * ell (log (w q)) (thq e u q) t + (lam' δ q : ℂ) * lhat (log (w q)) (ϖ q) t with hL
    have hell := ell_re (θ := thq e u q) (t := t) (show (log (w q)).re ≤ 0 by linarith) ht.1
    have hcase : (L = ell (log (w q)) (thq e u q) t) ∨ (q < δ ∧ L ∈ Reg ε₁) := by
      rcases lt_or_ge q δ with h | h
      · right
        refine ⟨h, ?_⟩
        have hqI : q ∈ Ico 0 δ := ⟨hq.1.le, h⟩
        have hR := P.L_Reg hε₁1 hq'
        have hR1 := hLgR q hqI 1 ⟨zero_le_one, le_rfl⟩
        rw [hLθ q ⟨hq.1, h⟩] at hR1
        have h1 := ell_Reg hR hε₁1 (by simpa using hR1.2.1) (by simpa using hR1.2.2) ht
        have h2 : lhat (log (w q)) (ϖ q) t ∈ Reg ε₁ := by
          rcases le_total t (1 / 2) with h3 | h3
          · have := convex_Reg ε₁ hR (hLgR q hqI 0 ⟨le_rfl, zero_le_one⟩) (a := 1 - 2 * t) (b := 2 * t) (by linarith) (by linarith [ht.1]) (by ring)
            rw [lhat_first h3]; convert this using 1
            rw [real_smul, real_smul]; push_cast; ring
          · rw [lhat_second h3]; exact hLgR q hqI _ ⟨by linarith, by linarith [ht.2]⟩
        obtain ⟨h3, h4⟩ := lam'_mem δ q
        have := convex_Reg ε₁ h1 h2 (a := 1 - lam' δ q) (b := lam' δ q) (by linarith) h3 (by ring)
        convert this using 1
        rw [real_smul, real_smul, hL]; push_cast; ring
      · left; rw [hL, lam'_zero hδ h]; push_cast; ring
    have hLre : L.re ≤ 0 := by
      rcases hcase with h | h
      · rw [h]; exact hell.2
      · exact h.2.1
    have hLn := norm_exp_le hLre
    obtain ⟨h1, h2⟩ := P.marks q hq _ (mem_closedBall_zero_iff.2 (norm_chi_le hq.1 (P.le_one hq) hLn)) hE
    rw [chi_chi hq.1 (P.le_one hq) hLn] at h2
    rcases h2 with h2 | ⟨h2, h3⟩
    · exact exp_ne_zero _ h2
    · rcases hcase with h | ⟨h, h'⟩
      · rcases le_total t (1 / 2) with h4 | h4
        · have := leg_far' (θ := thq e u q) (show (log (w q)).re ≤ 0 by linarith) (by rw [hw1]; exact P.w_le q hq') hw3 h4
          rw [← h] at this; linarith
        · have h5 : ‖exp L‖ = 1 := by rw [h, ell_second h4, norm_exp_ofReal_mul_I]
          rw [norm_chi_eq hq.1 (P.le_one hq) h5] at h1
          exact lt_irrefl _ h1
      · exact Reg_far hε₁0 hε₁1 (hη := le_rfl) h' (h2.trans (le_trans (by gcongr) hδ3))

end Pre

end MLC.Centers
end

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

/-! ## Lemma 10.2(b) and Lemma 10.3 as a hypothesis -/

/-- the parameter `c(s)`: `ψ_{H⁻}(r ξ)` for `s ≤ 0` and `ψ_H(r)` for `s ≥ 0`, `r = (1-s²)/(1+s²)` -/
noncomputable def cc (ψp ψ : ℂ → ℂ) (ξ : ℂ) (s : ℝ) : ℂ := if s ≤ 0 then ψp (rs s * ξ) else ψ (rs s)

/-- the inverse of the disk coordinate `b` of `D_s`, `0 < |s| < 1` -/
noncomputable def Chs (Bp B : ℂ → ℕ → ℂ → ℂ) (ξ : ℂ) (s : ℝ) : ℂ → ℂ := if s < 0 then Bp (rs s * ξ) 0 else B (rs s) 0

/-- `Φ_s : ℍ → D_s`, the inverse of the coordinate `v`, `0 < |s| < 1`; `chi` is an involution and `χ = (v-i)/(v+i)` -/
noncomputable def Phs (Bp B : ℂ → ℕ → ℂ → ℂ) (ξ : ℂ) (s : ℝ) (v : ℂ) : ℂ := Chs Bp B ξ s (chi |s| (cay v))

/-- **[Jas26b, Section 10.2, Lemma 10.2(b), Lemma 10.3]** for one external angle `ϑ`: the landing point `x s` of the ray at `c(s)`, `-1 ≤ s ≤ 1`, the
conformal map `Φ₀` of the half-plane onto the parabolic basin `D_0` at the root, and `v_*`. -/
structure Follow (Y : ℂ → ℂ → ℂ) (ψp ψ : ℂ → ℂ) (nm k : ℕ) (ξ : ℂ) (Bp B : ℂ → ℕ → ℂ → ℂ) (ϑ : ℝ) (x : ℝ → ℂ) (Φ₀ : ℂ → ℂ) (vs : ℝ) : Prop where
  /-- the ray lands at `x_s` -/
  land : ∀ s ∈ Icc (-1 : ℝ) 1, Lands Y (cc ψp ψ ξ s) ϑ (x s)
  /-- "The ray, with its landing point, depends continuously on `s`" -/
  cont : ∀ d : ℝ, ContinuousOn (fun p : ℝ × ℝ => rfun Y (cc ψp ψ ξ p.1) ϑ d (x p.1) p.2) (Icc (-1) 1 ×ˢ Icc 0 1)
  /-- "the landing point keeps the exact period `l n`", `l ≥ 2` -/
  per : ∀ s ∈ Icc (-1 : ℝ) 1, (f (cc ψp ψ ξ s))^[k * nm] (x s) ≠ x s ∧ ∃ l : ℕ, 0 < l ∧ (f (cc ψp ψ ξ s))^[l * (k * nm)] (x s) = x s
  /-- Lemma 10.3: `x_s ∈ ∂D_s` for every `s` -/
  bdry : ∀ s ∈ Icc (-1 : ℝ) 1, x s ∈ frontier (basin (cc ψp ψ ξ s) 0)
  /-- Lemma 10.2(b): `Φ₀ : ℍ → D₀` is conformal, `Φ₀(i) = 0`, `fⁿ ∘ Φ₀ = Φ₀ ∘ g`, `g(v) = v - 1/v`, and `Φ_s → Φ₀` locally uniformly -/
  Φ_diff : DifferentiableOn ℂ Φ₀ {v | 0 < v.im}
  Φ_inj : InjOn Φ₀ {v | 0 < v.im}
  Φ_img : Φ₀ '' {v | 0 < v.im} = basin (cc ψp ψ ξ 0) 0
  Φ_I : Φ₀ Complex.I = 0
  Φ_conj : ∀ v : ℂ, 0 < v.im → (f (cc ψp ψ ξ 0))^[k * nm] (Φ₀ v) = Φ₀ (v - 1 / v)
  Φ_lim : TendstoLocallyUniformlyOn (Phs Bp B ξ) Φ₀ (𝓝[≠] 0) {v | 0 < v.im}
  /-- proof of Lemma 10.2(b): "At `c(0)` the parabolic basin has period `n`" -/
  phases : ∀ j : ℕ, 0 < j → j < k * nm → (f (cc ψp ψ ξ 0))^[j] 0 ∉ basin (cc ψp ψ ξ 0) 0
  /-- Lemma 10.3(a), (b) -/
  paths : ∀ ε : ℝ, 0 < ε → ∃ (δ : ℝ) (ϖ : ℝ → ℝ → ℂ), 0 < δ ∧ ContinuousOn (fun p : ℝ × ℝ => ϖ p.1 p.2) (Ioo (-δ) δ ×ˢ Icc 0 1) ∧
    (∀ s ∈ Ioo (-δ) δ, (∀ t ∈ Icc (0 : ℝ) 1, ‖ϖ s t - vs‖ < ε) ∧ (∀ t ∈ Ico (0 : ℝ) 1, 0 < (ϖ s t).im) ∧ (ϖ s 1).im = 0) ∧ ϖ 0 1 = vs ∧
    (∀ s ∈ Ioo (-δ) δ, s ≠ 0 → Phs Bp B ξ s (ϖ s 1) = x s) ∧
    ContinuousOn (fun p : ℝ × ℝ => if p.2 < 1 then (if p.1 = 0 then Φ₀ else Phs Bp B ξ p.1) (ϖ p.1 p.2) else x p.1) (Ioo (-δ) δ ×ˢ Icc 0 1)

/-! ## Marks and rays at one parameter -/

lemma isOpen_intK (c : ℂ) : IsOpen (intK c) := isOpen_interior

lemma f_intK {c z : ℂ} (h : z ∈ intK c) : f c z ∈ intK c := by
  have hop : IsOpenMap (f c) := by
    have ha : AnalyticOnNhd ℂ (f c) univ := fun z _ => by unfold f; fun_prop
    rcases ha.is_constant_or_isOpen isPreconnected_univ with ⟨w, hw⟩ | h
    · exfalso
      have h0 := hw 0 (mem_univ _); have h1 := hw 1 (mem_univ _)
      rw [← h0] at h1; simp [f] at h1
    · exact fun s hs => h s (subset_univ _) hs
  suffices hsub : f c '' intK c ⊆ {z | Gr c z = 0} by
    exact interior_maximal hsub (hop _ (isOpen_intK c)) (mem_image_of_mem _ h)
  rintro _ ⟨w, hw, rfl⟩
  have : Gr c w = 0 := interior_subset hw
  show Gr c (f c w) = 0
  rw [Gr_f, this, mul_zero]

lemma iter_intK {c z : ℂ} (h : z ∈ intK c) (j : ℕ) : (f c)^[j] z ∈ intK c := by
  induction j with
  | zero => exact h
  | succ j ih => rw [Function.iterate_succ_apply']; exact f_intK ih

lemma Es_intK {c : ℂ} (h : (0 : ℂ) ∈ intK c) (N : ℕ) : Es c N ⊆ intK c := by
  rintro _ ⟨j, rfl⟩; exact iter_intK h j

lemma isOpen_basin (c : ℂ) (i : ℕ) : IsOpen (basin c i) := (isOpen_intK c).connectedComponentIn

/-- boundary points of a basin lie in the Julia set -/
lemma bdry_notMem {c x : ℂ} {i : ℕ} (h : x ∈ frontier (basin c i)) : x ∉ intK c := fun hx => by
  have h1 : IsOpen (connectedComponentIn (intK c) x) := (isOpen_intK c).connectedComponentIn
  obtain ⟨y, hy1, hy2⟩ := mem_closure_iff.1 (frontier_subset_closure h) _ h1 (mem_connectedComponentIn hx)
  have h2 := connectedComponentIn_eq hy1
  have h3 : basin c i = connectedComponentIn (intK c) y := connectedComponentIn_eq hy2
  have h4 : x ∈ basin c i := by rw [h3, ← h2]; exact mem_connectedComponentIn hx
  exact h.2 (by rwa [(isOpen_basin c i).interior_eq])

/-- the ray, with its landing point on `∂D`, avoids the interior of the filled Julia set -/
lemma ray_notMem_intK {Y : ℂ → ℂ → ℂ} (hY : Ext Y) {c x : ℂ} {ϑ d : ℝ} {i : ℕ} (h0 : Gr c 0 = 0) (hx : x ∈ frontier (basin c i)) (t : ℝ) :
    rfun Y c ϑ d x t ∉ intK c := by
  unfold rfun
  split_ifs with h
  · exact bdry_notMem hx
  · intro h1
    have h2 : Gr c (ray Y c ϑ (d + (1 / t - 1))) = 0 := interior_subset h1
    have h3 := Real.log_pos (one_lt_wd ϑ (d + (1 / t - 1)))
    rw [ray, hY.gr _ _ (one_lt_wd _ _) (by rw [h0]; exact h3)] at h2
    linarith

/-- a boundary point of a basin has a coordinate on the circle -/
lemma bdry_coord {c x : ℂ} {i : ℕ} {Ψ : ℂ → ℂ} (hΨ : JordanChart Ψ) (himg : Ψ '' ball 0 1 = basin c i) (hx : x ∈ frontier (basin c i)) :
    ∃ u : ℂ, ‖u‖ = 1 ∧ x = Ψ u := by
  have h1 : closure (Ψ '' ball 0 1) ⊆ Ψ '' closedBall 0 1 := closure_minimal (image_mono ball_subset_closedBall)
    ((isCompact_closedBall _ _).image_of_continuousOn hΨ.cont).isClosed
  rw [himg] at h1
  obtain ⟨u, hu, rfl⟩ := h1 (frontier_subset_closure hx)
  refine ⟨u, le_antisymm (mem_closedBall_zero_iff.1 hu) (not_lt.1 fun h => ?_), rfl⟩
  exact hx.2 (by rw [(isOpen_basin c i).interior_eq, ← himg]; exact mem_image_of_mem _ (mem_ball_zero_iff.2 h))

/-- the return in the chart of the critical basin -/
lemma ret {ψ : ℂ → ℂ} {m : ℕ} {a : ℂ → ℂ} {B : ℂ → ℕ → ℂ → ℂ} (hB : Charts ψ m a B) (hm : 0 < m) {μ : ℂ} (h0 : 0 < ‖μ‖) (h1 : ‖μ‖ < 1) {b : ℂ}
    (hb : ‖b‖ ≤ 1) (hQ : ‖μ / ‖μ‖ * Qr ‖μ‖ b‖ ≤ 1) : (f (ψ μ))^[m] (B μ 0 b) = B μ 0 (μ / ‖μ‖ * Qr ‖μ‖ b) := by
  have key : ∀ i < m, (f (ψ μ))^[i + 1] (B μ 0 b) = B μ ((i + 1) % m) (μ / ‖μ‖ * Qr ‖μ‖ b) := by
    intro i
    induction i with
    | zero => intro _; simpa using hB.dyn μ h0 h1 0 hm b (mem_closedBall_zero_iff.2 hb)
    | succ i ih =>
      intro hi
      rw [Function.iterate_succ_apply', ih (by omega), Nat.mod_eq_of_lt hi, hB.dyn μ h0 h1 (i + 1) hi _ (mem_closedBall_zero_iff.2 hQ)]
      simp
  have := key (m - 1) (by omega)
  rwa [Nat.sub_add_cancel hm, Nat.mod_self] at this

lemma norm_Qr_one {r : ℝ} (h1 : r < 1) (h0 : 0 ≤ r) {b : ℂ} (hb : ‖b‖ = 1) : ‖Qr r b‖ = 1 := by
  have h2 : 0 < ‖1 - r * b‖ := by
    have h3 := norm_sub_norm_le (1 : ℂ) (r * b)
    rw [norm_one, norm_mul, norm_real, Real.norm_of_nonneg h0, hb] at h3
    linarith
  have h3 : ‖(r : ℂ) - b‖ ^ 2 = ‖1 - r * b‖ ^ 2 := by
    have : ‖1 - r * b‖ ^ 2 - ‖(r : ℂ) - b‖ ^ 2 = (1 - r ^ 2) * (1 - ‖b‖ ^ 2) := by
      rw [← normSq_eq_norm_sq, ← normSq_eq_norm_sq, ← normSq_eq_norm_sq, normSq_apply, normSq_apply, normSq_apply]
      simp; ring
    rw [hb] at this; linarith
  have h5 : ‖(r : ℂ) - b‖ = ‖1 - r * b‖ := (pow_left_inj₀ (norm_nonneg _) h2.le two_ne_zero).1 h3
  rw [Qr, norm_div, norm_mul, hb, one_mul, h5, div_self h2.ne']

lemma rs_neg (s : ℝ) : rs (-s) = rs s := by simp [rs]
lemma rs_zero : rs 0 = 1 := by simp [rs]
lemma continuous_rs : Continuous rs := by
  unfold rs; exact (by fun_prop : Continuous fun q : ℝ => 1 - q ^ 2).div (by fun_prop) fun q => by positivity

lemma cinv_third : cinv (1 / 3) = 2 * Complex.I := by unfold cinv; norm_num; ring

end MLC.Centers
end
