/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Centers.Rays

@[expose] public section

/-! # Centers, Marks

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

variable {x y z x' : ℂ}

/-! ## The marks at the parameter `-s₀` -/

/-- the coordinates of the points `z_{j n₋}` in the critical basin of `H⁻` -/
noncomputable def bs (ξ : ℂ) (q : ℝ) : ℕ → ℂ
  | 0 => b0 q
  | j + 1 => ξ * Qr (rs q) (bs ξ q j)

/-- the marks `E = {z_0, …, z_{N-1}}` -/
def Es (c : ℂ) (N : ℕ) : Set ℂ := range fun j : Fin N => (f c)^[j] 0

lemma Es_finite (c : ℂ) (N : ℕ) : (Es c N).Finite := finite_range _

lemma norm_Qr_lt {r : ℝ} (h0 : 0 ≤ r) (h1 : r < 1) {b : ℂ} (hb : ‖b‖ < 1) : ‖Qr r b‖ < 1 := by
  have h2 : 0 < ‖1 - r * b‖ := by
    have h3 := norm_sub_norm_le (1 : ℂ) (r * b)
    rw [norm_one, norm_mul, norm_real, Real.norm_of_nonneg h0] at h3
    nlinarith [norm_nonneg b]
  have h3 : ‖(r : ℂ) - b‖ ^ 2 ≤ ‖1 - r * b‖ ^ 2 := by
    have : ‖1 - r * b‖ ^ 2 - ‖(r : ℂ) - b‖ ^ 2 = (1 - r ^ 2) * (1 - ‖b‖ ^ 2) := by
      rw [← normSq_eq_norm_sq, ← normSq_eq_norm_sq, ← normSq_eq_norm_sq, normSq_apply, normSq_apply, normSq_apply]
      simp; ring
    have h4 : 0 ≤ (1 - r ^ 2) * (1 - ‖b‖ ^ 2) := mul_nonneg (by nlinarith) (by nlinarith [norm_nonneg b])
    linarith
  have h5 : ‖(r : ℂ) - b‖ ≤ ‖1 - r * b‖ := le_of_pow_le_pow_left₀ two_ne_zero h2.le h3
  rw [Qr, norm_div, norm_mul, div_lt_one h2]
  nlinarith [norm_nonneg ((r : ℂ) - b), norm_nonneg b]

lemma rs_mem {q : ℝ} (h0 : 0 < q) (h1 : q < 1) : 0 < rs q ∧ rs q < 1 := by
  unfold rs
  constructor
  · apply div_pos <;> nlinarith
  · rw [div_lt_one (by positivity)]; nlinarith [sq_nonneg q, pow_pos h0 2]

lemma b0_mem {q : ℝ} (h0 : 0 < q) (h1 : q < 1) : 0 < b0 q ∧ b0 q ≤ 1 - q := by
  unfold b0
  constructor
  · apply div_pos <;> linarith
  · rw [div_le_iff₀ (by linarith)]; nlinarith

lemma bs_lt {ξ : ℂ} (hξ : ‖ξ‖ = 1) {q : ℝ} (h0 : 0 < q) (h1 : q < 1) (j : ℕ) : ‖bs ξ q j‖ < 1 := by
  induction j with
  | zero =>
    obtain ⟨h2, h3⟩ := b0_mem h0 h1
    rw [bs, norm_real, Real.norm_of_nonneg h2.le]; linarith
  | succ j ih => rw [bs, norm_mul, hξ, one_mul]; exact norm_Qr_lt (rs_mem h0 h1).1.le (rs_mem h0 h1).2 ih

section
variable {ψ : ℂ → ℂ} {m : ℕ} {a : ℂ → ℂ} {B : ℂ → ℕ → ℂ → ℂ}

/-- the orbit of the critical point in the charts of `H⁻` -/
lemma orbit_pos (hB : Charts ψ m a B) {ξ : ℂ} (hξ : ‖ξ‖ = 1) {q : ℝ} (h0 : 0 < q) (h1 : q < 1) (hm : 0 < m) (l : ℕ) :
    ∀ i < m, (f (ψ (rs q * ξ)))^[i + l * m] 0 = B (rs q * ξ) i (if i = 0 then bs ξ q l else bs ξ q (l + 1)) := by
  obtain ⟨hr0, hr1⟩ := rs_mem h0 h1
  set μ : ℂ := rs q * ξ with hμ
  have hn : ‖μ‖ = rs q := by rw [hμ, norm_mul, hξ, mul_one, norm_real, Real.norm_of_nonneg hr0.le]
  have hμ0 : 0 < ‖μ‖ := by rw [hn]; exact hr0
  have hμ1 : ‖μ‖ < 1 := by rw [hn]; exact hr1
  have hunit : μ / ‖μ‖ = ξ := by
    have : (rs q : ℂ) ≠ 0 := by exact_mod_cast hr0.ne'
    rw [hn, hμ]; field_simp
  have hc : ∀ j, bs ξ q j ∈ closedBall (0 : ℂ) 1 := fun j => mem_closedBall_zero_iff.2 (bs_lt hξ h0 h1 j).le
  -- one step of `f`
  have hstep : ∀ l i, i < m → (f (ψ μ))^[i + l * m] 0 = B μ i (if i = 0 then bs ξ q l else bs ξ q (l + 1)) →
      (f (ψ μ))^[i + 1 + l * m] 0 = B μ ((i + 1) % m) (bs ξ q (l + 1)) := fun l i hi h => by
    rw [show i + 1 + l * m = (i + l * m) + 1 by ring, Function.iterate_succ_apply', h, hB.dyn μ hμ0 hμ1 i hi _ (by split_ifs <;> exact hc _)]
    congr 1
    by_cases h2 : i = 0
    · simp only [h2, ite_true]; rw [hunit, hn]; rfl
    · simp only [h2, ite_false]
  have hrow : ∀ l, (f (ψ μ))^[0 + l * m] 0 = B μ 0 (bs ξ q l) → ∀ i < m,
      (f (ψ μ))^[i + l * m] 0 = B μ i (if i = 0 then bs ξ q l else bs ξ q (l + 1)) := fun l h i => by
    induction i with
    | zero => intro _; simpa using h
    | succ i ih =>
      intro hi
      rw [hstep l i (by omega) (ih (by omega)), Nat.mod_eq_of_lt hi]; simp
  refine hrow l ?_
  induction l with
  | zero => simp only [zero_mul, add_zero, Function.iterate_zero, id]; exact (hB.crit μ q h0 h1 hn).symm
  | succ l ih =>
    have h2 := hstep l (m - 1) (by omega) (hrow l ih (m - 1) (by omega))
    rw [Nat.sub_add_cancel hm, Nat.mod_self] at h2
    rw [← h2]; congr 1; ring

/-- a point of the closed basin in the interior of the filled Julia set lies in the basin -/
lemma mem_ball_of_intK {c : ℂ} {Ψ : ℂ → ℂ} {i : ℕ} (hΨ : JordanChart Ψ) (himg : Ψ '' ball 0 1 = basin c i) {b : ℂ}
    (hb : b ∈ closedBall (0 : ℂ) 1) (h : Ψ b ∈ intK c) : b ∈ ball (0 : ℂ) 1 := by
  have h00 : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos
  have hpb : Ψ 0 ∈ basin c i := by rw [← himg]; exact mem_image_of_mem _ h00
  have h0 : basin c i = connectedComponentIn (intK c) (Ψ 0) := connectedComponentIn_eq hpb
  have hcl : Ψ b ∈ closure (Ψ '' ball 0 1) := by
    have : ContinuousOn Ψ (closure (ball 0 1)) := by rw [closure_ball (0 : ℂ) one_ne_zero]; exact hΨ.cont
    refine this.image_closure ?_
    rw [closure_ball (0 : ℂ) one_ne_zero]; exact mem_image_of_mem _ hb
  have h1 : IsPreconnected (insert (Ψ b) (Ψ '' ball 0 1)) :=
    ((convex_ball (0 : ℂ) 1).isPreconnected.image _ hΨ.diff.continuousOn).subset_closure (subset_insert _ _) (insert_subset hcl subset_closure)
  have h2 : insert (Ψ b) (Ψ '' ball 0 1) ⊆ connectedComponentIn (intK c) (Ψ 0) :=
    h1.subset_connectedComponentIn (mem_insert_of_mem _ (mem_image_of_mem _ h00))
      (insert_subset h (by rw [himg, h0]; exact connectedComponentIn_subset _ _))
  have h3 := h2 (mem_insert _ _)
  rw [← h0, ← himg] at h3
  obtain ⟨b', hb', h4⟩ := h3
  rwa [← hΨ.inj (ball_subset_closedBall hb') hb h4]

/-- the only marks in the closed critical basin of `H⁻` are the points `z_{j n₋}`, `0 ≤ j < k` -/
lemma marks_neg (hB : Charts ψ m a B) {ξ : ℂ} (hξ : ‖ξ‖ = 1) {q : ℝ} (h0 : 0 < q) (h1 : q < 1) (hm : 0 < m) {k : ℕ} :
    (∀ e ∈ Es (ψ (rs q * ξ)) (k * m), ∃ i < m, ∃ l ≤ k, B (rs q * ξ) i (bs ξ q l) = e) ∧
    ∀ b ∈ closedBall (0 : ℂ) 1, b ∉ {p | ∃ j < k, p = bs ξ q j} → B (rs q * ξ) 0 b ∉ Es (ψ (rs q * ξ)) (k * m) := by
  obtain ⟨hr0, hr1⟩ := rs_mem h0 h1
  have hn : ‖(rs q : ℂ) * ξ‖ = rs q := by rw [norm_mul, hξ, mul_one, norm_real, Real.norm_of_nonneg hr0.le]
  have hμ0 : 0 < ‖(rs q : ℂ) * ξ‖ := by rw [hn]; exact hr0
  have hμ1 : ‖(rs q : ℂ) * ξ‖ < 1 := by rw [hn]; exact hr1
  have hdec : ∀ j : Fin (k * m), ∃ i < m, ∃ l < k, (j : ℕ) = i + l * m := fun j =>
    ⟨j % m, Nat.mod_lt _ hm, j / m, (Nat.div_lt_iff_lt_mul hm).2 j.2, (Nat.mod_add_div' (j : ℕ) m).symm⟩
  constructor
  · rintro _ ⟨j, rfl⟩
    obtain ⟨i, hi, l, hl, hj⟩ := hdec j
    simp only [hj]
    rw [orbit_pos hB hξ h0 h1 hm l i hi]
    split_ifs
    · exact ⟨i, hi, l, hl.le, rfl⟩
    · exact ⟨i, hi, l + 1, hl, rfl⟩
  · rintro b hb hbP ⟨j, hj⟩
    obtain ⟨i, hi, l, hl, hj'⟩ := hdec j
    simp only [hj'] at hj
    rw [orbit_pos hB hξ h0 h1 hm l i hi] at hj
    set b' := (if i = 0 then bs ξ q l else bs ξ q (l + 1)) with hb'
    have hb1 : b' ∈ ball (0 : ℂ) 1 := by rw [mem_ball_zero_iff, hb']; split_ifs <;> exact bs_lt hξ h0 h1 _
    have h2 : B (rs q * ξ) i b' ∈ intK (ψ (rs q * ξ)) := by
      have : B (rs q * ξ) i b' ∈ basin (ψ (rs q * ξ)) i := by rw [← hB.img _ hμ0 hμ1 i hi]; exact mem_image_of_mem _ hb1
      exact connectedComponentIn_subset _ _ this
    have h3 := mem_ball_of_intK (hB.chart _ hμ0 hμ1 0 hm) (hB.img _ hμ0 hμ1 0 hm) hb (hj ▸ h2)
    obtain ⟨rfl, h4⟩ := (hB.sys hμ0 hμ1).eq_of_eq hi hm (mem_ball_zero_iff.1 hb1) (mem_ball_zero_iff.1 h3) hj
    exact hbP ⟨l, hl, by rw [← h4, hb']; simp⟩
end

/-! ## Distances from the marks -/

/-- `L₀` is the logarithm of `χ(z_n)`, close to `log (1/3)` -/
lemma log_facts {L₀ : ℂ} (h1 : ‖exp L₀ - 1 / 3‖ ≤ 1 / 50) (h2 : |L₀.im| ≤ π / 2) :
    L₀.re ≤ 0 ∧ 31 / 100 ≤ ‖exp L₀‖ ∧ ‖exp L₀‖ ≤ 36 / 100 ∧ ‖π * Complex.I - L₀‖ ≤ 8 := by
  have h3 := norm_sub_norm_le (1 / 3 : ℂ) (exp L₀)
  have h4 := norm_sub_norm_le (exp L₀) (1 / 3 : ℂ)
  rw [norm_sub_rev] at h3
  have h5 : ‖(1 / 3 : ℂ)‖ = 1 / 3 := by norm_num
  rw [h5] at h3 h4
  have h6 : 31 / 100 ≤ ‖exp L₀‖ := by linarith
  have h7 : ‖exp L₀‖ ≤ 36 / 100 := by linarith
  have h8 : L₀.re ≤ 0 := by rw [← Real.exp_le_one_iff, ← norm_exp]; linarith
  refine ⟨h8, h6, h7, ?_⟩
  have h9 : -2 ≤ L₀.re := by
    rw [norm_exp] at h6
    by_contra! h10
    have h11 : Real.exp L₀.re ≤ Real.exp (-2) := Real.exp_le_exp.2 h10.le
    have h12 : Real.exp (-2) ≤ 1 / 4 := by
      rw [Real.exp_neg, show (2 : ℝ) = 1 + 1 by norm_num, Real.exp_add, one_div, inv_le_inv₀ (by positivity) (by norm_num)]
      nlinarith [Real.exp_one_gt_d9]
    linarith
  have h10 := norm_le_abs_re_add_abs_im (π * Complex.I - L₀)
  have h11 : (π * Complex.I - L₀).re = -L₀.re := by simp
  have h12 : (π * Complex.I - L₀).im = π - L₀.im := by simp
  rw [h11, h12, abs_neg] at h10
  have h13 := abs_le.1 h2
  have := Real.pi_lt_four
  have := Real.pi_pos
  have h14 : |π - L₀.im| ≤ 6 := by rw [abs_le]; constructor <;> linarith
  have h15 : |L₀.re| ≤ 2 := by rw [abs_le]; constructor <;> linarith
  linarith

/-- the first leg stays away from `χ = 1` -/
lemma leg_far {L₀ : ℂ} (h1 : ‖exp L₀ - 1 / 3‖ ≤ 1 / 50) (h2 : |L₀.im| ≤ π / 2) {θ t : ℝ} (ht : t ≤ 1 / 2) :
    28 / 100 ≤ ‖exp (ell L₀ θ t) - 1‖ := by
  obtain ⟨h3, h4, h5, -⟩ := log_facts h1 h2
  have hre : (ell L₀ θ t).re = L₀.re * (1 - 2 * t) := by rw [ell_first ht]; simp; ring
  have him : (ell L₀ θ t).im = (1 - 2 * t) * L₀.im + 2 * t * π := by rw [ell_first ht]; simp; ring
  have hpi := Real.pi_pos
  rcases le_total (2 * t) (2 / 3) with h | h
  · have h6 : ‖exp (ell L₀ θ t)‖ ^ 3 ≤ (72 / 100) ^ 3 := by
      rw [norm_exp, ← Real.exp_natCast_mul, hre]
      have : Real.exp (((3 : ℕ) : ℝ) * (L₀.re * (1 - 2 * t))) ≤ Real.exp L₀.re := Real.exp_le_exp.2 (by push_cast; nlinarith)
      rw [← norm_exp] at this
      refine this.trans (h5.trans (by norm_num))
    have h7 := le_of_pow_le_pow_left₀ three_ne_zero (by norm_num) h6
    have h8 := norm_sub_norm_le (1 : ℂ) (exp (ell L₀ θ t))
    rw [norm_one, norm_sub_rev] at h8; linarith
  · have h6 := abs_le.1 h2
    have h7 : Real.cos (ell L₀ θ t).im ≤ 0 := by
      refine Real.cos_nonpos_of_pi_div_two_le_of_le ?_ ?_ <;> rw [him] <;> nlinarith only [h, h6, ht]
    have h8 : (exp (ell L₀ θ t) - 1).re ≤ -1 := by
      rw [sub_re, exp_re, one_re]; nlinarith [Real.exp_pos (ell L₀ θ t).re]
    have h9 := abs_re_le_norm (exp (ell L₀ θ t) - 1)
    have h10 := neg_abs_le (exp (ell L₀ θ t) - 1).re
    linarith

/-- distance in the disk coordinate from distance in `χ` -/
lemma chi_dist {q : ℝ} (h0 : 0 < q) (h1 : q ≤ 1) {b p : ℂ} (hb : ‖b‖ ≤ 1) (hp : ‖p‖ ≤ 1) : q * ‖chi q b - chi q p‖ ≤ ‖b - p‖ := by
  have := chi_sub h0 h1 hb hp
  rwa [le_div_iff₀ h0, mul_comm] at this

lemma chi_b0 {q : ℝ} (h0 : 0 < q) : chi q (b0 q) = 0 := by
  have h1 : (1 + q : ℂ) ≠ 0 := by exact_mod_cast (show (1 + q : ℝ) ≠ 0 by positivity)
  have : (1 - (b0 q : ℂ)) - q * (1 + b0 q) = 0 := by unfold b0; push_cast; field_simp; ring
  rw [chi, this, zero_div]

/-- the path stays away from the critical point -/
lemma kap_far_zero {q : ℝ} (h0 : 0 < q) (h1 : q < 1) {L₀ : ℂ} (hL : L₀.re ≤ 0) {δ : ℝ} (hδ : δ ≤ ‖exp L₀‖) {θ t : ℝ} (ht : 0 ≤ t) :
    q * δ ≤ ‖kap q L₀ θ t - b0 q‖ := by
  have h2 := ell_re (θ := θ) hL ht
  have hb := b0_mem h0 h1
  have h3 := chi_dist h0 h1.le (kap_norm h0 h1.le (θ := θ) hL ht) (p := b0 q) (by rw [norm_real, Real.norm_of_nonneg hb.1.le]; linarith)
  refine le_trans ?_ h3
  rw [chi_b0 h0, sub_zero, kap, chi_chi h0 h1.le (norm_exp_le h2.2), norm_exp]
  rw [norm_exp] at hδ
  gcongr
  exact hδ.trans (Real.exp_le_exp.2 h2.1)

end MLC.Centers
end

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

variable {x y z x' : ℂ}

/-- the class of `Γ_s` as a function: the path `kap` in the critical basin, then the external ray to depth `d` -/
noncomputable def gf (Y : ℂ → ℂ → ℂ) (c : ℂ) (ϑ d : ℝ) (Ψ : ℂ → ℂ) (q : ℝ) (L₀ : ℂ) (θ : ℝ) (u : ℂ) (t : I) : ℂ :=
  if (t : ℝ) ≤ 1 / 2 then Ψ (kap q L₀ θ (2 * t)) else rfun Y c ϑ d (Ψ u) (2 * t - 1)

/-- `kap` as a path -/
noncomputable def kapP {q : ℝ} (h0 : 0 < q) (h1 : q ≤ 1) {L₀ : ℂ} (hL : L₀.re ≤ 0) {θ : ℝ} {b u : ℂ} (hb : ‖b‖ ≤ 1) (hu : ‖u‖ ≤ 1)
    (hbL : exp L₀ = chi q b) (hθ : exp (θ * Complex.I) = chi q u) : Path b u :=
  ⟨⟨fun t => kap q L₀ θ t, by
    have hk : ∀ s t : I, dist (kap q L₀ θ s) (kap q L₀ θ t) ≤ ((2 * ‖π * Complex.I - L₀‖ + 2 * |θ - π|) / q).toNNReal * dist s t := fun s t => by
      rw [dist_eq_norm, Real.coe_toNNReal _ (by positivity)]
      exact kap_sub h0 h1 hL s.2.1 t.2.1
    exact (LipschitzWith.of_dist_le_mul hk).continuous⟩,
    by simp [kap, ell_zero, hbL, chi_chi h0 h1 hb], by simp [kap, ell_one, hθ, chi_chi h0 h1 hu]⟩

lemma cout_rd {ρ : ℝ} {u : ℂ} (hu : ‖u‖ = 1) {t : ℝ} (ht : 0 ≤ t) :
    cout ρ (rd (1 / 2) u t) = ((max ρ (1 / 2 + t / 2) : ℝ) : ℂ) * u := by
  have hn : ‖rd (1 / 2) u t‖ = 1 / 2 + t / 2 := by
    rw [rd, norm_mul, hu, mul_one, norm_real, Real.norm_of_nonneg (by linarith)]; ring
  have hp : (0 : ℝ) < 1 / 2 + t / 2 := by linarith
  unfold cout
  rw [hn]
  split_ifs with h
  · rw [max_eq_left h.le, rad', hn, rd, ← mul_assoc, ← ofReal_mul]; congr 2
    rw [show 1 / 2 + (1 - 1 / 2) * t = 1 / 2 + t / 2 by ring, div_mul_cancel₀ _ hp.ne']
  · rw [max_eq_right (not_lt.1 h), rd]; congr 2; ring

/-- the radius of argument `u` from modulus `ρ`, which waits at modulus `ρ` -/
noncomputable def radP {ρ : ℝ} (h1 : ρ ≤ 1) (h2 : 1 / 2 ≤ ρ) (u : ℂ) : Path ((ρ : ℂ) * u) u :=
  ⟨⟨fun t => ((max ρ (1 / 2 + t / 2) : ℝ) : ℂ) * u,
    (continuous_ofReal.comp (continuous_const.max (by fun_prop))).mul continuous_const⟩,
    by simp only [Icc.coe_zero, zero_div, add_zero]; rw [max_eq_left h2],
    by simp only [Icc.coe_one]; rw [show (1:ℝ) / 2 + 1 / 2 = 1 by norm_num, max_eq_right h1]; simp⟩

lemma radP_apply {ρ : ℝ} (h1 : ρ ≤ 1) (h2 : 1 / 2 ≤ ρ) (u : ℂ) (t : I) : radP h1 h2 u t = ((max ρ (1 / 2 + (t : ℝ) / 2) : ℝ) : ℂ) * u := rfl

lemma radP_norm {ρ : ℝ} (h1 : ρ ≤ 1) (h2 : 1 / 2 ≤ ρ) {u : ℂ} (hu : ‖u‖ = 1) (t : I) : ρ ≤ ‖radP h1 h2 u t‖ ∧ ‖radP h1 h2 u t‖ ≤ 1 := by
  have h3 : ρ ≤ max ρ (1 / 2 + (t : ℝ) / 2) := le_max_left _ _
  rw [radP_apply, norm_mul, hu, mul_one, norm_real, Real.norm_of_nonneg (by linarith)]
  exact ⟨h3, max_le h1 (by linarith [t.2.2])⟩

lemma radP_sub {ρ : ℝ} (h1 : ρ ≤ 1) (h2 : 1 / 2 ≤ ρ) {u : ℂ} (hu : ‖u‖ = 1) (s t : I) :
    ‖radP h1 h2 u s - radP h1 h2 u t‖ ≤ |(s : ℝ) - t| := by
  rw [radP_apply, radP_apply, ← sub_mul, norm_mul, hu, mul_one, ← ofReal_sub, norm_real, Real.norm_eq_abs, max_def, max_def]
  split_ifs <;> rw [abs_le] <;> constructor <;> cases abs_cases ((s : ℝ) - t) <;> linarith

section
variable {ψ : ℂ → ℂ} {m : ℕ} {a : ℂ → ℂ} {B : ℂ → ℕ → ℂ → ℂ} {Y : ℂ → ℂ → ℂ}

/-- the marks have internal modulus at most `1 - s₀` (Section 10.5) -/
lemma bs_le {k : ℕ} (hk : 2 ≤ k) {ξ : ℂ} (hξ : IsPrimitiveRoot ξ k) {q : ℝ} (h0 : 0 < q) (hq : q ≤ 1 / (100 * k ^ 2)) {j : ℕ} (hj : j ≤ k) :
    ‖bs ξ q j‖ ≤ 1 - q := by
  have hk0 : (2 : ℝ) ≤ k := by exact_mod_cast hk
  have hqk : q * (100 * k ^ 2) ≤ 1 := by rwa [le_div_iff₀ (by positivity)] at hq
  have hk4 : (4 : ℝ) ≤ (k : ℝ) ^ 2 := by nlinarith
  have hq1 : q ≤ 1 / 400 := by nlinarith [mul_le_mul_of_nonneg_left hk4 h0.le]
  obtain ⟨hb0, hb1⟩ := b0_mem h0 (by linarith : q < 1)
  rcases Nat.eq_zero_or_pos j with rfl | hj0
  · rw [bs, norm_real, Real.norm_of_nonneg hb0.le]; exact hb1
  · have h1 := (lemma_10_4_a_neg hk hξ h0 hq (b := bs ξ q) rfl fun j => rfl).1 j hj0 hj
    have hξ1 : ‖(ξ ^ j)⁻¹‖ = 1 := by
      rw [norm_inv, norm_pow, hξ.norm'_eq_one (by omega), one_pow, inv_one]
    have h2 : ‖bs ξ q j‖ = ‖(ξ ^ j)⁻¹ * bs ξ q j‖ := by rw [norm_mul, hξ1, one_mul]
    have h3 := norm_sub_norm_le ((ξ ^ j)⁻¹ * bs ξ q j) ((b0 q ^ 2 : ℝ) : ℂ)
    have h4 : ‖((b0 q ^ 2 : ℝ) : ℂ)‖ = b0 q ^ 2 := by rw [norm_real, Real.norm_of_nonneg (by positivity)]
    have h5 : 2 * (k : ℝ) * (j - 1) * q ^ 2 ≤ q / 50 := by
      have hj' : (j : ℝ) ≤ k := by exact_mod_cast hj
      have : 2 * (k : ℝ) * (j - 1) * q ^ 2 ≤ 2 * k * k * q ^ 2 := by gcongr; linarith
      nlinarith only [h0, hqk, this]
    rw [h2]
    rw [h4] at h3
    have h6 : b0 q ^ 2 ≤ (1 - q) ^ 2 := by gcongr
    nlinarith only [h0, hq1, hb0, hb1, h1, h3, h5]

lemma continuousOn_of_local {W : Set ℂ} {R : ℂ → ℂ} (h : ∀ z ∉ W, ∃ M : ℝ≥0, ∃ s ∈ 𝓝 z, LipschitzOnWith M R s) : ContinuousOn R Wᶜ := fun z hz => by
  obtain ⟨M, s, hs, hM⟩ := h z hz
  exact (hM.continuousOn.continuousAt hs).continuousWithinAt

/-- **At `s = -s₀`** (Section 10.5): from the marks `W⁻` and the path `β` to the marks `E = {z_0, …, z_{n-1}}`, `n = k n₋`, and the path `Γ_{-s₀}`.
The cost is polynomial in `1/s₀ = 100 k²`. -/
theorem stage_C : ∃ C : ℝ, 1 ≤ C ∧ ∀ (Y : ℂ → ℂ → ℂ), Ext Y → ∀ (ψ : ℂ → ℂ) (m : ℕ) (a B), 0 < m → Charts ψ m a B →
    ∀ (k : ℕ) (ξ : ℂ) (q : ℝ), 2 ≤ k → IsPrimitiveRoot ξ k → 0 < q → q ≤ 1 / (100 * k ^ 2) → Gr (ψ (rs q * ξ)) 0 = 0 →
    ∀ (ϑ d : ℝ) (u L₀ : ℂ) (θ : ℝ), ‖u‖ = 1 → Lands Y (ψ (rs q * ξ)) ϑ (B (rs q * ξ) 0 u) →
    exp L₀ = chi q (bs ξ q k) → |L₀.im| ≤ π / 2 → exp (θ * Complex.I) = chi q u → |θ| ≤ 10 → ∀ ℓ : ℝ, 0 ≤ ℓ →
      Cls (pts (cy ψ a m) (rs q * ξ))ᶜ (ed (pts (cy ψ a m) (rs q * ξ))) (bf Y (ψ (rs q * ξ)) ϑ d (B (rs q * ξ) 0) u) ℓ →
      Cls (Es (ψ (rs q * ξ)) (k * m))ᶜ (ed (Es (ψ (rs q * ξ)) (k * m))) (gf Y (ψ (rs q * ξ)) ϑ d (B (rs q * ξ) 0) q L₀ θ u) (C / q ^ 4 * (1 + ℓ)) := by
  refine ⟨800000, by norm_num, ?_⟩
  intro Y hY ψ m a B hm hB k ξ q hk hξ h0 hq hG ϑ d u L₀ θ hu hl hL₀ hLim hθ hθ' ℓ hℓ hS
  have hk0 : (2 : ℝ) ≤ k := by exact_mod_cast hk
  have hqk : q * (100 * k ^ 2) ≤ 1 := by rwa [le_div_iff₀ (by positivity)] at hq
  have hq1 : q ≤ 1 / 400 := by nlinarith [mul_le_mul_of_nonneg_left (show (4 : ℝ) ≤ (k : ℝ) ^ 2 by nlinarith) h0.le]
  have h1 : q < 1 := by linarith
  have hξ1 : ‖ξ‖ = 1 := hξ.norm'_eq_one (by omega)
  obtain ⟨hr0, hr1⟩ := rs_mem h0 h1
  obtain ⟨-, hchik, hchij, -, hkq⟩ := lemma_10_4_a_neg hk hξ h0 hq (b := bs ξ q) rfl fun j => rfl
  obtain ⟨hEpos, hEdisk⟩ := marks_neg hB hξ1 h0 h1 hm (k := k)
  have hbk : ‖bs ξ q k‖ ≤ 1 - q := bs_le hk hξ h0 hq le_rfl
  have hn : ‖(rs q : ℂ) * ξ‖ = rs q := by rw [norm_mul, hξ1, mul_one, norm_real, Real.norm_of_nonneg hr0.le]
  set μ : ℂ := rs q * ξ with hμ
  have hμ0 : 0 < ‖μ‖ := by rw [hn]; exact hr0
  have hμ1 : ‖μ‖ < 1 := by rw [hn]; exact hr1
  set c := ψ μ with hc
  set E := Es c (k * m) with hE
  set P : Set ℂ := {p | ∃ j < k, p = bs ξ q j} with hP
  have hS' := hB.sys hμ0 hμ1
  have hΨ := hB.chart μ hμ0 hμ1 0 hm
  have hW : pts (cy ψ a m) μ = Sys.marks m (B μ) := by
    ext e; constructor
    · rintro ⟨i, rfl⟩; exact ⟨i, i.2, (hB.zero μ hμ0 hμ1 i i.2).symm⟩
    · rintro ⟨i, hi, rfl⟩; exact ⟨⟨i, hi⟩, (hB.zero μ hμ0 hμ1 i hi).symm⟩
  rw [hW] at hS
  have hEn : E.Nonempty := ⟨_, ⟨0, by positivity⟩, rfl⟩
  have hEf : E.Finite := Es_finite _ _
  have hPn : ∀ p ∈ P, ‖p‖ ≤ 1 - q := by rintro _ ⟨j, hj, rfl⟩; exact bs_le hk hξ h0 hq hj.le
  -- the retraction
  have hη0 : 0 < q / 2 := by linarith
  have hloc : ∀ z ∉ Sys.marks m (B μ), _ := fun z hz => hS'.R_local (η := q / 2) hη0 (by linarith) hEn (fun e he => by
    obtain ⟨i, hi, l, hl, h2⟩ := hEpos e he
    exact ⟨i, hi, _, (bs_le hk hξ h0 hq hl).trans (by linarith), h2⟩) hEf hz
  set Rr := Sys.R m (B μ) (1 - q / 2) with hRr
  have hRc : ContinuousOn Rr (Sys.marks m (B μ))ᶜ := continuousOn_of_local fun z hz => by
    obtain ⟨⟨M, h2, -⟩, -⟩ := hloc z hz; exact ⟨M, h2⟩
  have hRE : MapsTo Rr (Sys.marks m (B μ))ᶜ Eᶜ := fun z hz he => by
    obtain ⟨i, hi, l, hl, h2⟩ := hEpos _ he
    exact (hloc z hz).2 i hi _ (by have := bs_le hk hξ h0 hq hl; linarith) h2
  obtain ⟨β, hβ, γ, g1, g2, g3⟩ := hS
  have hret := retract (W := Sys.marks m (B μ)) (E := E) (A := univ) (A' := univ) (R := Rr) (K := 512 / (q / 2) ^ 4) (ρ := ed (Sys.marks m (B μ)))
    (ρ' := ed E) (by positivity) (ed_nonneg E) (fun z hz => (hloc z hz).1) hRE (fun _ _ _ => mem_univ _) hRc (γ := β) (fun t => g2.left t)
    ⟨γ, g1, g2, fun _ => mem_univ _, g3⟩
  have hret' : Short Eᶜ (ed E) (mapOn β hRc fun t => g2.left t) (512 / (q / 2) ^ 4 * ℓ) := by
    obtain ⟨δ, e1, e2, -, e3⟩ := hret; exact ⟨δ, e1, e2, e3⟩
  -- the ray lies outside the basins
  have hK : ∀ i < m, ∀ b : ℂ, ‖b‖ < 1 → B μ i b ∈ intK c := fun i hi b hb => by
    have : B μ i b ∈ basin c i := by rw [← hB.img μ hμ0 hμ1 i hi]; exact mem_image_of_mem _ (mem_ball_zero_iff.2 hb)
    exact connectedComponentIn_subset _ _ this
  have hray : ∀ t : I, ∀ i < m, ∀ b : ℂ, ‖b‖ < 1 → B μ i b ≠ rpath hY hG hl d t := by
    intro t i hi b hb h2
    rcases eq_or_ne t 0 with rfl | ht
    · rw [Path.source] at h2
      have h3 := mem_ball_of_intK hΨ (hB.img μ hμ0 hμ1 0 hm) (b := u) (mem_closedBall_zero_iff.2 hu.le) (h2 ▸ hK i hi b hb)
      rw [mem_ball_zero_iff, hu] at h3; exact lt_irrefl _ h3
    · have ht' : 0 < t := lt_of_le_of_ne unitInterval.nonneg' ht.symm
      have h3 : Gr c (B μ i b) = 0 := interior_subset (hK i hi b hb)
      have h4 := Real.log_pos (one_lt_wd ϑ (d + (1 / (t : ℝ) - 1)))
      rw [h2, rpath_ray hY hG hl d t ht', wt, hY.gr _ _ (one_lt_wd _ _) (by rw [hG]; exact h4)] at h3
      linarith
  have hrE : ∀ t, rpath hY hG hl d t ∉ E := fun t he => by
    obtain ⟨i, hi, l, hl', h2⟩ := hEpos _ he
    exact hray t i hi _ (bs_lt hξ1 h0 h1 l) h2
  -- the two initial parts
  obtain ⟨hLre, hL1, hL2, hL3⟩ := log_facts (by rw [hL₀]; exact hchik) hLim
  have hq2 : 1 / 2 ≤ 1 - q / 2 := by linarith
  have hq3 : 1 - q / 2 ≤ 1 := by linarith
  have hpi := Real.pi_lt_four
  have hpi0 := Real.pi_pos
  have hΛ : (2 * ‖π * Complex.I - L₀‖ + 2 * |θ - π|) / q ≤ 44 / q := by
    have h2 := abs_le.1 hθ'
    have : |θ - π| ≤ 14 := by rw [abs_le]; constructor <;> linarith
    gcongr; linarith
  have hκn : ∀ t : I, ‖kap q L₀ θ t‖ ≤ 1 := fun t => kap_norm h0 h1.le hLre t.2.1
  have key := swap hΨ hEn (P := P) hEdisk (kapP h0 h1.le hLre (by linarith) hu.le hL₀ hθ) (radP hq3 hq2 u) (η := q / 4) (Λ := 44 / q) (by positivity)
    (by linarith) (by positivity) (fun t => mem_closedBall_zero_iff.2 (hκn t)) (fun t => mem_closedBall_zero_iff.2 (radP_norm hq3 hq2 hu t).2)
    (by
      rintro t _ ⟨j, hj, rfl⟩
      change q / 4 ≤ ‖kap q L₀ θ t - _‖
      rcases Nat.eq_zero_or_pos j with rfl | hj0
      · have := kap_far_zero h0 h1 hLre hL1 (θ := θ) t.2.1
        rw [bs]; linarith
      · rcases le_total (t : ℝ) (1 / 2) with ht | ht
        · have h2 := leg_far (θ := θ) (by rw [hL₀]; exact hchik) hLim ht
          have h3 := hchij j hj0 hj
          have h4 := chi_dist h0 h1.le (hκn t) (bs_lt hξ1 h0 h1 j).le
          rw [kap, chi_chi h0 h1.le (norm_exp_le (ell_re hLre t.2.1).2), ← kap] at h4
          have h5 := norm_sub_le_norm_sub_add_norm_sub (exp (ell L₀ θ t)) (chi q (bs ξ q j)) 1
          have h6 : 1 / 4 ≤ ‖exp (ell L₀ θ t) - chi q (bs ξ q j)‖ := by linarith
          nlinarith only [hq3, h4, h6]
        · have h2 : ‖kap q L₀ θ t‖ = 1 := by
            rw [kap]; refine norm_chi_eq h0 h1.le ?_
            rw [ell_second ht, norm_exp_ofReal_mul_I]
          have h3 := norm_sub_norm_le (kap q L₀ θ t) (bs ξ q j)
          have h4 := bs_le hk hξ h0 hq hj.le
          linarith)
    (by
      intro t p hp
      have h2 := norm_sub_norm_le (radP hq3 hq2 u t) p
      have h3 := (radP_norm hq3 hq2 hu t).1
      have h4 := hPn p hp
      linarith)
    (by linarith) (by rw [norm_mul, hu, norm_real, Real.norm_of_nonneg (by linarith)]; linarith)
    (fun s t => (kap_sub h0 h1.le hLre s.2.1 t.2.1).trans (by gcongr))
    (fun s t => (radP_sub hq3 hq2 hu s t).trans (le_mul_of_one_le_left (abs_nonneg _) (by rw [le_div_iff₀ h0]; linarith)))
    (R := rpath hY hG hl d) hrE (ℓ := 512 / (q / 2) ^ 4 * ℓ) (by positivity) (by
      refine short_of_eq (fun t => ?_) hret'
      change Rr (β t) = _
      rw [hβ, bf, Path.trans_apply]
      split_ifs with ht
      · rcases ht.eq_or_lt with ht' | ht'
        · have e : rd (1 / 2) u (2 * (t : ℝ)) = u := by rw [ht', show 2 * (1 / 2 : ℝ) = 1 by norm_num, rd_one]
          have e' : (⟨2 * (t : ℝ), (unitInterval.mul_pos_mem_iff two_pos).2 ⟨t.2.1, ht⟩⟩ : I) = 1 := by
            ext; simp only [ht']; norm_num
          rw [e, e', Path.target, hRr, Sys.R_out]
          intro i hi b hb
          have := hray 0 i hi b (by linarith)
          rwa [Path.source] at this
        · rw [hRr, hS'.R_chart hq3 hm ?_, cout_rd hu (by linarith [t.2.1])]
          · rfl
          · rw [rd, norm_mul, hu, mul_one, norm_real, Real.norm_of_nonneg (by linarith [t.2.1])]; linarith
      · rw [hRr, Sys.R_out]
        · rfl
        · intro i hi b hb
          exact hray ⟨2 * (t : ℝ) - 1, by constructor <;> linarith [t.2.2, not_le.1 ht]⟩ i hi b (by linarith))
  refine (cls_iff (g := gf Y c ϑ d (B μ 0) q L₀ θ u) _ fun t => ?_).2 (key.mono ?_)
  · rw [Path.trans_apply, gf]
    split_ifs <;> rfl
  · have e1 : 512 / (q / 2) ^ 4 * ℓ = 8192 / q ^ 4 * ℓ := by field_simp; norm_num; ring
    have e2 : 256 * (44 / q) / (q / 4) = 45056 / q ^ 2 := by field_simp; norm_num
    rw [e1, e2]
    have e3 : 45056 / q ^ 2 ≤ 45056 / q ^ 4 :=
      div_le_div_of_nonneg_left (by norm_num) (by positivity) (pow_le_pow_of_le_one h0.le h1.le (by norm_num))
    have e4 : (2 : ℝ) ≤ 2 / q ^ 4 := by rw [le_div_iff₀ (by positivity)]; have := pow_le_one₀ (n := 4) h0.le h1.le; linarith
    have e5 : 0 ≤ ℓ / q ^ 4 := by positivity
    have e6 : (800000 : ℝ) / q ^ 4 * (1 + ℓ) = 800000 / q ^ 4 + 800000 * (ℓ / q ^ 4) := by ring
    have e7 : 8192 / q ^ 4 * ℓ = 8192 * (ℓ / q ^ 4) := by ring
    rw [e6, e7]
    have e8 : 16 * (45056 / q ^ 4 + 2 / q ^ 4) ≤ 800000 / q ^ 4 := by rw [← add_div, mul_div_assoc']; gcongr; norm_num
    linarith
end

end MLC.Centers
end
