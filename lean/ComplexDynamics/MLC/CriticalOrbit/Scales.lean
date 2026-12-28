/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.CriticalOrbit.Transport

@[expose] public section

/-! # CriticalOrbit, Scales

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section

namespace MLC.Crit

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real Polynomial ENNReal
open MLC.Cusp (CuspChart Uniformization Cycle Moduli Added orb spacing rad cost pre)

/-! ## 9. Scales along the critical orbit: Proposition 4.4 -/

lemma iter_deriv (c : ℂ) (l : ℕ) (x : ℂ) :
    HasDerivAt (fun z => z ^ 2 + c)^[l] (∏ m ∈ Finset.range l, 2 * (fun z => z ^ 2 + c)^[m] x) x := by
  induction l with
  | zero => simpa using hasDerivAt_id x
  | succ l ih =>
    have h1 := (ih.fun_pow 2).add_const c
    rw [Finset.prod_range_succ]
    have h2 : (fun z => z ^ 2 + c)^[l + 1] = fun z => (fun z => z ^ 2 + c)^[l] z ^ 2 + c := by
      funext z; rw [Function.iterate_succ_apply']
    rw [h2]
    convert h1 using 1
    push_cast; ring

/-- `Π_j = ∏_{1 ≤ l < j} P'(z_l) = (P^{j-1})'(c)`. -/
noncomputable def Pj (c : ℂ) (j : ℕ) : ℂ := ∏ l ∈ Finset.Ico 1 j, 2 * zz c l

lemma zz_iter (c : ℂ) (l m : ℕ) : (fun z => z ^ 2 + c)^[m] (zz c l) = zz c (l + m) := by
  rw [zz, zz, ← Function.iterate_add_apply, add_comm]

lemma Pj_deriv (c : ℂ) (j : ℕ) : HasDerivAt (fun z => z ^ 2 + c)^[j - 1] (Pj c j) c := by
  convert iter_deriv c (j - 1) c using 1
  rw [Pj, Finset.prod_Ico_eq_prod_range]
  refine Finset.prod_congr rfl fun m _ => ?_
  rw [← zz_iter, zz_one]

/-- **The image of a disk by a polynomial** without critical values in `D(P a, R)`: the points near `a` are mapped
into `D(P a, R)`. (Koebe's quarter theorem for the inverse branch.) -/
lemma branch_subset (P : ℂ[X]) {a : ℂ} {R : ℝ} (hR : 0 < R)
    (hcv : ∀ x, P.derivative.eval x = 0 → P.eval x ∉ ball (P.eval a) R) :
    ∀ x ∈ ball a (R / (4 * ‖P.derivative.eval a‖)), P.eval x ∈ ball (P.eval a) R := by
  set S : Set ℂ := (P.eval '' {k | P.derivative.eval k = 0})ᶜ
  have hcov : Cusp.Cov P.eval univ S :=
    ⟨isOpen_univ, P.differentiable.differentiableOn, P.isCoveringMapOn_eval.comp_homeomorph (Homeomorph.Set.univ ℂ)⟩
  obtain ⟨F, h1, -, h3, h4⟩ := hcov.lift isOpen_ball (convex_ball (P.eval a) R) (f := id) differentiableOn_id
    (fun y hy => by rintro ⟨x, hx, rfl⟩; exact hcv x hx hy) (mem_ball_self hR) (mem_univ a) rfl
  have hinj : InjOn F (ball (P.eval a) R) := fun x hx y hy hxy => by
    have := h3 x hx; rw [hxy, h3 y hy] at this; exact this.symm
  have h5 := Cusp.quarter' hR h1 hinj
  have h6 : P.derivative.eval a * deriv F (P.eval a) = 1 := by
    have g1 : HasDerivAt P.eval (P.derivative.eval a) (F (P.eval a)) := by rw [h4]; exact P.hasDerivAt a
    have g2 := g1.comp _ (h1.differentiableAt (ball_mem_nhds _ hR)).hasDerivAt
    refine (g2.congr_of_eventuallyEq ?_).unique (hasDerivAt_id _)
    filter_upwards [ball_mem_nhds _ hR] with y hy using (h3 y hy).symm
  have h7 : R / (4 * ‖P.derivative.eval a‖) = R * ‖deriv F (P.eval a)‖ / 4 := by
    have h8 := congrArg norm h6
    rw [norm_mul, norm_one] at h8
    have h9 : ‖P.derivative.eval a‖ ≠ 0 := left_ne_zero_of_mul_eq_one h8
    field_simp
    linear_combination -h8
  intro x hx
  rw [h7] at hx
  rw [h4] at h5
  obtain ⟨y, hy, rfl⟩ := h5 hx
  rw [h3 y hy]; exact hy

/-- A map of the disk of radius `ϱ` that omits two points, normalized. -/
lemma normalize_omit {H : ℂ → ℂ} (hH : Differentiable ℂ H) {A B : ℂ} (hAB : A ≠ B) {ϱ : ℝ} (hϱ : 0 < ϱ)
    (h : ∀ u : ℂ, ‖u‖ < ϱ → H u ≠ A ∧ H u ≠ B) : ∃ g : ℂ → ℂ, DifferentiableOn ℂ g (ball 0 1) ∧
      (∀ z ∈ ball (0 : ℂ) 1, g z ≠ 0 ∧ g z ≠ 1) ∧ ‖g 0‖ * ‖A - B‖ = ‖A - H 0‖ ∧
      ‖deriv g 0‖ * ‖A - B‖ = ϱ * ‖deriv H 0‖ := by
  have hd : A - B ≠ 0 := sub_ne_zero.2 hAB
  have hd' : ‖A - B‖ ≠ 0 := norm_ne_zero_iff.2 hd
  refine ⟨fun w => (A - H (ϱ * w)) / (A - B), by fun_prop, fun z hz => ?_, ?_, ?_⟩
  · have h1 := h (ϱ * z) (by
      rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg hϱ.le]
      have := mem_ball_zero_iff.1 hz; nlinarith)
    refine ⟨div_ne_zero (sub_ne_zero.2 h1.1.symm) hd, fun h2 => h1.2 ?_⟩
    rw [div_eq_one_iff_eq hd] at h2
    exact sub_right_injective h2
  · simp only [mul_zero, norm_div]; field_simp
  · have h1 : HasDerivAt (fun w : ℂ => (A - H (ϱ * w)) / (A - B)) (-(deriv H 0 * ϱ) / (A - B)) 0 := by
      have h2 : HasDerivAt H (deriv H 0) ((ϱ : ℂ) * 0) := by rw [mul_zero]; exact (hH 0).hasDerivAt
      have h3 : HasDerivAt (fun w : ℂ => (ϱ : ℂ) * w) ϱ 0 := by simpa using (hasDerivAt_id' (0 : ℂ)).const_mul (ϱ : ℂ)
      exact ((h2.comp 0 h3).const_sub A).div_const _
    rw [h1.deriv, norm_div, norm_neg, norm_mul, Complex.norm_real, Real.norm_of_nonneg hϱ.le]
    field_simp

lemma omit_bound (hS : Near.Schottky) (M : ℝ) : ∃ C > 0, ∀ (H : ℂ → ℂ) (A B : ℂ) (ϱ : ℝ), Differentiable ℂ H → A ≠ B →
    0 < ϱ → (∀ u : ℂ, ‖u‖ < ϱ → H u ≠ A ∧ H u ≠ B) → ‖A - H 0‖ ≤ M * ‖A - B‖ → ϱ * ‖deriv H 0‖ ≤ C * ‖A - B‖ := by
  obtain ⟨S, h⟩ := hS M
  refine ⟨2 * |S| + 1, by positivity, fun H A B ϱ hH hAB hϱ h1 h2 => ?_⟩
  obtain ⟨g, g1, g2, g3, g4⟩ := normalize_omit hH hAB hϱ h1
  have hd : 0 < ‖A - B‖ := norm_pos_iff.2 (sub_ne_zero.2 hAB)
  have h3 := h g g1 g2 (le_of_mul_le_mul_right (g3.le.trans h2) hd)
  have h4 := Complex.norm_deriv_le_of_forall_mem_sphere_norm_le (f := g) (c := 0) (R := 1 / 2) (C := S) (by norm_num)
    ((g1.mono (closedBall_subset_ball (by norm_num))).diffContOnCl_ball subset_rfl)
    (fun z hz => h3 z (by simpa using (mem_sphere_zero_iff_norm.1 hz).le))
  rw [← g4]
  gcongr
  have := le_abs_self S
  linarith [show S / (1 / 2) = 2 * S by ring]

lemma omit_small (hS : Near.Schottky) : ∃ C > 0, ∀ (H : ℂ → ℂ) (A B : ℂ) (ϱ t : ℝ), Differentiable ℂ H → A ≠ B →
    0 < ϱ → (∀ u : ℂ, ‖u‖ < ϱ → H u ≠ A ∧ H u ≠ B) → t ≤ 1 → ‖A - H 0‖ ≤ t * ‖A - B‖ →
    ϱ * ‖deriv H 0‖ ≤ C * √t * ‖A - B‖ := by
  obtain ⟨C, hC, h⟩ := landau hS
  refine ⟨C, hC, fun H A B ϱ t hH hAB hϱ h1 ht h2 => ?_⟩
  obtain ⟨g, g1, g2, g3, g4⟩ := normalize_omit hH hAB hϱ h1
  have hd : 0 < ‖A - B‖ := norm_pos_iff.2 (sub_ne_zero.2 hAB)
  have h3 : ‖g 0‖ ≤ t := le_of_mul_le_mul_right (g3.le.trans h2) hd
  rw [← g4]
  gcongr
  exact (h g g1 g2 (h3.trans ht)).trans (by gcongr)

section
variable {c : ℂ} {p : ℕ} {b : ℕ → ℂ} {δ K ε : ℝ}

/-- `H(u) = P^{j-1}(c + u)`; with `u = x²` it is `P^j(x)`. -/
lemma sq_param {α r : ℝ} (hα : 0 < α) (hr : 0 < r) {u : ℂ} (hu : ‖u‖ < α ^ 2 * r ^ 2) (j : ℕ) (hj : 1 ≤ j) :
    ∃ x : ℂ, ‖x‖ < α * r ∧ (fun z => z ^ 2 + c)^[j - 1] (c + u) = (fun z => z ^ 2 + c)^[j] x := by
  obtain ⟨x, hx⟩ := IsAlgClosed.exists_pow_nat_eq u two_pos
  refine ⟨x, ?_, ?_⟩
  · rw [← hx, norm_pow, ← mul_pow] at hu
    exact lt_of_pow_lt_pow_left₀ 2 (by positivity) hu
  · obtain ⟨j, rfl⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
    rw [Function.iterate_succ_apply, ← hx, Nat.add_sub_cancel, add_comm]

lemma H_diff (c : ℂ) (j : ℕ) : Differentiable ℂ fun u => (fun z => z ^ 2 + c)^[j - 1] (c + u) := fun u =>
  ((iter_deriv c (j - 1) (c + u)).differentiableAt).comp u (by fun_prop)

lemma H_deriv (c : ℂ) (j : ℕ) : deriv (fun u => (fun z => z ^ 2 + c)^[j - 1] (c + u)) 0 = Pj c j := by
  have h1 : HasDerivAt (fun z => z ^ 2 + c)^[j - 1] (Pj c j) (c + 0) := by rw [add_zero]; exact Pj_deriv c j
  have h2 := h1.comp 0 ((hasDerivAt_id' (0 : ℂ)).const_add c)
  rw [mul_one] at h2; exact h2.deriv

lemma H_zero (c : ℂ) {j : ℕ} (hj : 1 ≤ j) : (fun z => z ^ 2 + c)^[j - 1] (c + 0) = zz c j := by
  have h1 := zz_iter c 1 (j - 1)
  rw [zz_one, show 1 + (j - 1) = j by omega] at h1
  rw [add_zero]; exact h1

/-- `σ_j = dist(z_j, B)`. -/
noncomputable def sig (c : ℂ) (p : ℕ) (b : ℕ → ℂ) (j : ℕ) : ℝ := infDist (zz c j) (orb p b)

lemma sig_le (hC : Cycle c p b) (j i : ℕ) : sig c p b j ≤ ‖zz c j - b i‖ := by
  rw [← dist_eq_norm]; exact infDist_le_dist_of_mem (Cusp.mem_orb hC)

lemma le_sig (hC : Cycle c p b) {j : ℕ} {m : ℝ} (h : ∀ i, m ≤ ‖zz c j - b i‖) : m ≤ sig c p b j := by
  refine (le_infDist ⟨b 0, Cusp.mem_orb hC⟩).2 fun y hy => ?_
  obtain ⟨i, rfl⟩ := (mem_orb_iff hC).1 hy
  rw [dist_eq_norm]; exact h i

end

/-- The conclusions (a), (c), (d) of Proposition 4.4 at the time `j`, with constant `C`. -/
structure Scales (c : ℂ) (p : ℕ) (b : ℕ → ℂ) (C : ℝ) (j : ℕ) : Prop where
  a_low : C⁻¹ * sig c p b j ≤ ‖Pj c j‖ * ‖b 0‖ ^ 2
  a_up : ‖Pj c j‖ * ‖b 0‖ ^ 2 ≤ C * sig c p b j
  near : ∃ i, ‖zz c j - b i‖ ≤ C * spacing (orb p b) (b i) ∧ C⁻¹ * spacing (orb p b) (b i) ≤ sig c p b j ∧
    sig c p b j ≤ C * spacing (orb p b) (b i)
  d : ∀ l < j, C⁻¹ * max (sig c p b l) (sig c p b j) ≤ ‖zz c l - zz c j‖

set_option maxHeartbeats 800000 in
/-- **Step 1** of the proof of Proposition 4.4: separation gives the scales. -/
theorem scales_of_sep (hU : Uniformization) (hS : Near.Schottky) {δ : ℝ} (hδ : 0 < δ) (K : ℝ) {h₁ : ℝ}
    (hh₁ : 0 < h₁) : ∃ ε > 0, ∃ C ≥ 1, ∀ (c : ℂ) (p : ℕ) (b : ℕ → ℂ), Hyp δ K ε c p b → ∀ j, 1 ≤ j → j ≤ p →
      (∀ i, h₁ * spacing (orb p b) (b i) ≤ ‖zz c j - b i‖) → Scales c p b C j := by
  obtain ⟨ρ₀, C, hρ0, hρ1, hC1, hT⟩ := transport hU K
  obtain ⟨Cu, cl, hc1, hc2⟩ := exists_const hU
  obtain ⟨ε₁, hε₁, α, hα, H₁⟩ := lemma_4_3 hU hS hδ K
  set h₂ := min ρ₀ (h₁ / C) with hh₂
  have hh₂0 : 0 < h₂ := lt_min hρ0 (by positivity)
  obtain ⟨ε, hε, θ, hθ, H⟩ := prop_4_1 hU hS hδ K hh₂0
  have hθ1 : 1 - θ < 1 := by linarith
  set D := max 1 (Cu (1 - θ)) with hD
  have hD1 : 1 ≤ D := le_max_left _ _
  set k := min 1 (cl (1 - θ)) / D with hk
  have hk0 : 0 < k := div_pos (lt_min one_pos (hc1 _ hθ1).2) (by linarith)
  have hk1 : k ≤ 1 := by rw [hk, div_le_one (by linarith)]; exact (min_le_left _ _).trans hD1
  obtain ⟨M, hM, HM⟩ := omit_bound hS D
  set C₁ := D + 4 / k + M / (α ^ 2 * (k * h₁)) + 1 / (k * h₁) + (1 / k + 1) with hC₁
  have t1 : 0 < 4 / k := by positivity
  have t2 : 0 < M / (α ^ 2 * (k * h₁)) := by positivity
  have t3 : 0 < 1 / (k * h₁) := by positivity
  have t4 : 0 < 1 / k := by positivity
  have hC₁1 : 1 ≤ C₁ := by linarith
  have hC₁0 : 0 < C₁ := by linarith
  refine ⟨min (1 / 2) (min ε ε₁), lt_min (by norm_num) (lt_min hε hε₁), C₁, hC₁1, fun c p b hyp j hj1 hj hsj => ?_⟩
  have hC := hyp.cyc
  have hp := hyp.two
  have hTr := hT δ _ c p b (min_le_left _ _) hyp
  obtain ⟨h43, hzinj⟩ := H₁ c p b (hyp.mono ((min_le_right _ _).trans (min_le_right _ _)))
  have hr := hyp.r_pos
  have hs := spos hC hp
  have hzB : ∀ l ≤ p, zz c l ∉ orb p b := fun l hl => h43 0 (by simpa using mul_pos hα hr) l hl
  have hdisj : Disjoint (orb p b) (head c j) := by
    rw [Finset.disjoint_right]
    intro y hy
    obtain ⟨m, hm, rfl⟩ := mem_head.1 hy
    exact hzB m (by omega)
  have hsep : ∀ y ∈ head c j, h₂ * spacing (orb p b) (b 0) ≤ ‖y - b 0‖ := by
    intro y hy
    by_contra hlt
    push Not at hlt
    obtain ⟨l, hl, rfl⟩ := mem_head.1 hy
    have h1 := hTr.fwd 0 (j - l) (by omega) h₂ (min_le_left _ _) _ hlt
    rw [zz_iter, show l + (j - l) = j by omega] at h1
    have h2 := hsj (0 + (j - l))
    have h3 : C * h₂ ≤ h₁ := by
      calc _ ≤ C * (h₁ / C) := by gcongr; exact min_le_right _ _
        _ = h₁ := by field_simp
    have := hs (0 + (j - l))
    nlinarith only [h1, h2, h3, this]
  obtain ⟨-, e, he, h1⟩ := H c p b (hyp.mono ((min_le_right _ _).trans (min_le_left _ _))) (head c j) hdisj
    (Finset.card_image_le.trans (by simpa using hj)) ⟨0, hsep⟩ (zz c j) (head_image hC) (head_crit hj1)
  obtain ⟨i, rfl⟩ := (mem_orb_iff hC).1 he
  have hBE : (orb p b : Set ℂ) ⊆ (orb p b ∪ head c j : Finset ℂ) := by exact_mod_cast Finset.subset_union_left
  have hE' := (Cusp.orb_nontrivial hC hp).mono hBE
  have hE := (orb p b ∪ head c j).finite_toSet
  have hi : b i ∈ ((orb p b ∪ head c j : Finset ℂ) : Set ℂ) := hBE he
  obtain ⟨g, hg⟩ := hU.chart _ hE hE' _ hi
  obtain ⟨t, ht, hgt⟩ := h1 g hg
  obtain ⟨h2, h3⟩ := hc2 _ hθ1 _ hE hE' _ hi g hg t ht
  rw [hgt] at h2 h3
  -- the basic estimates
  have hspE := Cusp.spacing_pos hE hE' (b i)
  have hle : spacing ((orb p b ∪ head c j : Finset ℂ) : Set ℂ) (b i) ≤ spacing (orb p b) (b i) := by
    obtain ⟨x, hx, hne, h4⟩ := Cusp.exists_nearest (orb p b).finite_toSet (Cusp.orb_nontrivial hC hp) (b i)
    rw [h4]; exact Cusp.spacing_le (hBE hx) hne
  have hup' : ‖zz c j - b i‖ ≤ D * spacing ((orb p b ∪ head c j : Finset ℂ) : Set ℂ) (b i) :=
    h2.trans (by gcongr; exact le_max_right _ _)
  have hup : ‖zz c j - b i‖ ≤ D * spacing (orb p b) (b i) := hup'.trans (by gcongr)
  have hlow : ∀ e' ∈ ((orb p b ∪ head c j : Finset ℂ) : Set ℂ), k * ‖zz c j - b i‖ ≤ ‖zz c j - e'‖ := by
    intro e' he'
    by_cases hne : e' = b i
    · rw [hne]; exact mul_le_of_le_one_left (norm_nonneg _) hk1
    · have h4 := h3 e' he' hne
      have h5 := Cusp.spacing_le he' hne
      rw [norm_sub_rev] at h5
      have h6 := (lt_min one_pos (hc1 _ hθ1).2)
      calc k * ‖zz c j - b i‖ ≤ k * (D * ‖b i - e'‖) := by gcongr; exact hup'.trans (by gcongr)
        _ = min 1 (cl (1 - θ)) * ‖b i - e'‖ := by rw [hk]; field_simp
        _ ≤ cl (1 - θ) * ‖b i - e'‖ := by gcongr; exact min_le_right _ _
        _ ≤ _ := h4
  have hσ1 : sig c p b j ≤ ‖zz c j - b i‖ := sig_le hC j i
  have hσ2 : k * ‖zz c j - b i‖ ≤ sig c p b j := le_sig hC fun m => hlow _ (hBE (Cusp.mem_orb hC))
  have hzl : ∀ l < j, k * ‖zz c j - b i‖ ≤ ‖zz c l - zz c j‖ := fun l hl => by
    rw [norm_sub_rev (zz c l)]; exact hlow _ (Finset.mem_union_right _ (mem_head.2 ⟨l, hl, rfl⟩))
  have hsi := hs i
  have hsj' := hsj i
  have hσs : spacing (orb p b) (b i) ≤ 1 / (k * h₁) * sig c p b j := by
    rw [one_div, ← div_eq_inv_mul, le_div_iff₀ (by positivity)]
    calc _ = k * (h₁ * spacing (orb p b) (b i)) := by ring
      _ ≤ _ := (by gcongr : _ ≤ k * ‖zz c j - b i‖).trans hσ2
  have hσ0 : 0 < sig c p b j := pos_of_mul_pos_right (hsi.trans_le hσs) t3.le
  -- (a), lower bound
  have hP0 : Pj c j ≠ 0 := by
    rw [Pj, Finset.prod_ne_zero_iff]
    intro l hl h0
    rw [Finset.mem_Ico] at hl
    have h4 : zz c l = zz c 0 := by
      rw [show zz c 0 = 0 from rfl]; exact (mul_eq_zero.1 h0).resolve_left two_ne_zero
    have h5 := hzinj (show l ≤ p by omega) (show (0 : ℕ) ≤ p by omega) h4
    omega
  have hP : 0 < ‖Pj c j‖ := norm_pos_iff.2 hP0
  have hlowa : sig c p b j ≤ 4 / k * (‖Pj c j‖ * ‖b 0‖ ^ 2) := by
    obtain ⟨P, hP'⟩ := iter_poly c (j - 1)
    have hfun : (fun z => z ^ 2 + c)^[j - 1] = P.eval := funext hP'
    have hder : ∀ x, P.derivative.eval x = ∏ m ∈ Finset.range (j - 1), 2 * (fun z => z ^ 2 + c)^[m] x := fun x => by
      have h4 := iter_deriv c (j - 1) x
      rw [hfun] at h4
      exact (P.hasDerivAt x).unique h4
    have hPc : P.eval c = zz c j := by rw [← hP', ← H_zero c hj1, add_zero]
    have hdc : P.derivative.eval c = Pj c j := by
      have h4 := Pj_deriv c j
      rw [hfun] at h4; exact (P.hasDerivAt c).unique h4
    have h5 := branch_subset P (a := c) (R := k * sig c p b j) (by positivity) (fun x hx => by
      rw [hder, Finset.prod_eq_zero_iff] at hx
      obtain ⟨m, hm, hm0⟩ := hx
      rw [Finset.mem_range] at hm
      have h6 : (fun z => z ^ 2 + c)^[m] x = zz c 0 := (mul_eq_zero.1 hm0).resolve_left two_ne_zero
      have h7 : P.eval x = zz c (j - 1 - m) := by
        rw [← hP', show j - 1 = (j - 1 - m) + m by omega, Function.iterate_add_apply, h6, zz_iter, zero_add]
        congr 1; omega
      rw [h7, hPc, mem_ball, dist_eq_norm, not_lt]
      exact (by gcongr : k * sig c p b j ≤ k * ‖zz c j - b i‖).trans (hzl _ (by omega)))
    have h8 : b 1 ∉ ball c (k * sig c p b j / (4 * ‖P.derivative.eval c‖)) := fun h9 => by
      have h10 := h5 _ h9
      rw [hPc, ← hP', iter hC, mem_ball, dist_eq_norm, norm_sub_rev] at h10
      have h11 := sig_le hC j (1 + (j - 1))
      nlinarith only [hσ1, hσ2, hσ0, h10, h11]
    rw [mem_ball, dist_eq_norm, not_lt, hdc] at h8
    have h9 : ‖b 1 - c‖ = ‖b 0‖ ^ 2 := by rw [show (1 : ℕ) = 0 + 1 from rfl, hC.step, add_sub_cancel_right, norm_pow]
    rw [h9, div_le_iff₀ (by positivity)] at h8
    rw [div_mul_eq_mul_div, le_div_iff₀ hk0]
    linarith
  -- (a), upper bound
  have hupa : ‖Pj c j‖ * ‖b 0‖ ^ 2 ≤ M / (α ^ 2 * (k * h₁)) * sig c p b j := by
    obtain ⟨x, hx, hne, h4⟩ := Cusp.exists_nearest (orb p b).finite_toSet (Cusp.orb_nontrivial hC hp) (b i)
    have h5 := HM (fun u => (fun z => z ^ 2 + c)^[j - 1] (c + u)) (b i) x (α ^ 2 * ‖b 0‖ ^ 2) (H_diff c j) hne.symm
      (by positivity) (fun u hu => by
        obtain ⟨y, hy, hy'⟩ := sq_param (c := c) hα hr hu j hj1
        have h6 := h43 y hy j hj
        rw [hy']
        exact ⟨fun h => h6 (h ▸ he), fun h => h6 (h ▸ hx)⟩)
      (by simp only [H_zero c hj1]; rw [norm_sub_rev, norm_sub_rev (b i) x, ← h4]; exact hup)
    rw [H_deriv, norm_sub_rev (b i) x, ← h4] at h5
    rw [div_mul_eq_mul_div, le_div_iff₀ (by positivity)]
    calc _ = α ^ 2 * ‖b 0‖ ^ 2 * ‖Pj c j‖ * (k * h₁) := by ring
      _ ≤ M * spacing (orb p b) (b i) * (k * h₁) := by gcongr
      _ ≤ M * (1 / (k * h₁) * sig c p b j) * (k * h₁) := by gcongr
      _ = _ := by field_simp
  have w1 : 4 / k ≤ C₁ := by linarith
  have w2 : M / (α ^ 2 * (k * h₁)) ≤ C₁ := by linarith
  have w3 : 1 / (k * h₁) ≤ C₁ := by linarith
  have w4 : D ≤ C₁ := by linarith
  have w5 : 1 / k + 1 ≤ C₁ := by linarith
  have w6 : D * spacing (orb p b) (b i) ≤ C₁ * spacing (orb p b) (b i) := mul_le_mul_of_nonneg_right w4 hsi.le
  have w7 : 0 ≤ ‖Pj c j‖ * ‖b 0‖ ^ 2 := by positivity
  clear_value C₁
  refine ⟨?_, hupa.trans (mul_le_mul_of_nonneg_right w2 hσ0.le), ⟨i, hup.trans w6, ?_, hσ1.trans (hup.trans w6)⟩, fun l hl => ?_⟩
  · rw [inv_mul_le_iff₀ hC₁0]; exact hlowa.trans (mul_le_mul_of_nonneg_right w1 w7)
  · rw [inv_mul_le_iff₀ hC₁0]; exact hσs.trans (mul_le_mul_of_nonneg_right w3 hσ0.le)
  · rw [inv_mul_le_iff₀ hC₁0]
    have h4 : sig c p b j ≤ 1 / k * ‖zz c l - zz c j‖ := by
      rw [one_div, ← div_eq_inv_mul, le_div_iff₀ hk0, mul_comm]
      exact (by gcongr : k * sig c p b j ≤ k * ‖zz c j - b i‖).trans (hzl l hl)
    have h5 : sig c p b l ≤ sig c p b j + ‖zz c l - zz c j‖ := by
      rw [← dist_eq_norm]; exact infDist_le_infDist_add_dist
    have h6 : (1 / k + 1) * ‖zz c l - zz c j‖ ≤ C₁ * ‖zz c l - zz c j‖ := mul_le_mul_of_nonneg_right w5 (norm_nonneg _)
    refine max_le ?_ ?_ <;> linarith only [h4, h5, h6, norm_nonneg (zz c l - zz c j)]

/-- **(4.5)** for `d = 2`: `-B` keeps its distance from `B`. -/
lemma neg_sep {c : ℂ} {p : ℕ} {b : ℕ → ℂ} {δ K ε ρ₀ C : ℝ} (hyp : Hyp δ K ε c p b) (hT : Tr c p b ρ₀ C) (n m : ℕ) :
    min ρ₀ (1 / (1 + K)) * spacing (orb p b) (b n) ≤ ‖b n + b m‖ := by
  have hC := hyp.cyc
  have hs := spos hC hyp.two
  have hK := hyp.one_le
  by_contra hlt
  push Not at hlt
  have h1 : ‖-b m - b n‖ < ρ₀ * spacing (orb p b) (b n) := by
    rw [← norm_neg]
    calc _ = ‖b n + b m‖ := by congr 1; ring
      _ < _ := hlt
      _ ≤ _ := by have := hs n; gcongr; exact min_le_left _ _
  have h2 := hT.third n 1 le_rfl (by have := hyp.two; omega) _ h1
  have h3 : (-b m) ^ 2 + c = b (m + 1) := by rw [hC.step]; ring
  rw [Function.iterate_one, h3] at h2
  have h4 := eq_of_near hC (h2.trans (by linarith [hs (n + 1)]))
  have h5 : b m = b n := by
    have h6 := congrArg (fun z => z ^ 2 + c)^[p - 1] h4
    have := hyp.two
    rwa [iter hC, iter hC, show m + 1 + (p - 1) = m + p by omega, show n + 1 + (p - 1) = n + p by omega,
      hC.per, hC.per] at h6
  rw [h5, ← two_mul, norm_mul, Complex.norm_ofNat] at hlt
  have h7 := hyp.spacing_le n
  have h8 : min ρ₀ (1 / (1 + K)) * spacing (orb p b) (b n) ≤ 1 / (1 + K) * ((1 + K) * ‖b n‖) := by
    have := hs n; gcongr; exact min_le_right _ _
  have h9 : 1 / (1 + K) * ((1 + K) * ‖b n‖) = ‖b n‖ := by field_simp
  rw [h9] at h8
  linarith [norm_nonneg (b n)]

/-- **Step 2** of the proof of Proposition 4.4: statement (b). -/
theorem prop_4_4_b (hU : Uniformization) (hS : Near.Schottky) {δ : ℝ} (hδ : 0 < δ) (K : ℝ) :
    ∃ ε > 0, ∃ h > 0, ∀ (c : ℂ) (p : ℕ) (b : ℕ → ℂ), Hyp δ K ε c p b → ∀ j, 1 ≤ j → j ≤ p →
      ∀ i, h * spacing (orb p b) (b i) ≤ ‖zz c j - b i‖ := by
  obtain ⟨ρ₀, C, hρ0, hρ1, hC1, hT⟩ := transport hU K
  obtain ⟨ε₁, hε₁, α, hα, H₁⟩ := lemma_4_3 hU hS hδ K
  by_cases hK : 1 ≤ K
  swap
  · exact ⟨1, one_pos, 1, one_pos, fun c p b hyp => absurd hyp.one_le hK⟩
  set c₄ := min ρ₀ (1 / (1 + K)) with hc₄
  have hc₄0 : 0 < c₄ := lt_min hρ0 (by positivity)
  obtain ⟨ε₂, hε₂, C₁, hC₁, H₂⟩ := scales_of_sep hU hS hδ K (half_pos hc₄0)
  obtain ⟨M, hM, HM⟩ := omit_small hS
  have hC₁0 : 0 < C₁ := by linarith
  set β := c₄ * α ^ 2 / (4 * C₁ * M) with hβ
  have hβ0 : 0 < β := by positivity
  set t := min (c₄ / 2) (min 1 (β ^ 2)) with ht
  have ht0 : 0 < t := lt_min (by positivity) (lt_min one_pos (by positivity))
  have htc : t ≤ c₄ / 2 := min_le_left _ _
  have ht1 : t ≤ 1 := (min_le_right _ _).trans (min_le_left _ _)
  have htβ : √t ≤ β := by
    rw [Real.sqrt_le_left hβ0.le]; exact (min_le_right _ _).trans (min_le_right _ _)
  have htρ : t ≤ ρ₀ := htc.trans (by linarith [min_le_left ρ₀ (1 / (1 + K))])
  have htK : t ≤ 1 / (1 + K) := htc.trans (by linarith [min_le_right ρ₀ (1 / (1 + K))])
  have hC0 : 0 < C := by linarith
  have hCh : C * (t / C ^ 2) = t / C := by field_simp
  have hCh2 : C * (t / C) = t := by field_simp
  have h1C : t / C ≤ t := div_le_self ht0.le hC1
  have h2C : t / C ^ 2 ≤ t := div_le_self ht0.le (one_le_pow₀ hC1)
  refine ⟨min (1 / 2) (min ε₁ ε₂), lt_min (by norm_num) (lt_min hε₁ hε₂), t / C ^ 2, by positivity,
    fun c p b hyp j hj1 hj i => ?_⟩
  by_contra hlt
  push Not at hlt
  have hC := hyp.cyc
  have hp := hyp.two
  have hTr := hT δ _ c p b (min_le_left _ _) hyp
  obtain ⟨h43, -⟩ := H₁ c p b (hyp.mono ((min_le_right _ _).trans (min_le_left _ _)))
  have hr := hyp.r_pos
  have hs := spos hC hp
  -- the index `i - j`
  obtain ⟨n, hn⟩ : ∃ n, b (n + j) = b i := by
    refine ⟨i + (p - 1) * j, ?_⟩
    have h1 : i + (p - 1) * j + j = i + j * p := by
      obtain ⟨q, rfl⟩ : ∃ q, p = q + 1 := ⟨p - 1, by omega⟩
      rw [Nat.add_sub_cancel]; ring
    rw [h1]; exact (periodic hC).nat_mul j i
  rw [← hn] at hlt
  -- the points `y_l`
  obtain ⟨y, hy1, hy2⟩ := hTr.bwd n j hj1 hj _ (h2C.trans htρ) _ hlt
  rw [hCh] at hy2
  have hyl : ∀ l ≤ p, ‖(fun z => z ^ 2 + c)^[l] y - b (n + l)‖ < t * spacing (orb p b) (b (n + l)) := fun l hl => by
    have := hTr.fwd n l hl _ (h1C.trans htρ) y hy2; rwa [hCh2] at this
  have hy0 : y ≠ 0 := by
    rintro rfl
    have h1 := hyl 0 (Nat.zero_le _)
    rw [Function.iterate_zero_apply, zero_sub, norm_neg, add_zero] at h1
    have h2 : t * spacing (orb p b) (b n) ≤ 1 / (1 + K) * ((1 + K) * ‖b n‖) := by
      have := hs n; gcongr; exact hyp.spacing_le n
    rw [one_div, inv_mul_cancel_left₀ (by positivity)] at h2
    linarith
  -- the largest `l` with `z_l ≠ y_l`
  obtain ⟨l, hl, hne, heq⟩ : ∃ l < j, zz c l ≠ (fun z => z ^ 2 + c)^[l] y ∧ zz c (l + 1) = (fun z => z ^ 2 + c)^[l + 1] y := by
    by_contra hcon
    push Not at hcon
    have h1 : ∀ l ≤ j, zz c l ≠ (fun z => z ^ 2 + c)^[l] y := fun l => by
      induction l with
      | zero => exact fun _ h => hy0 h.symm
      | succ l ih => exact fun hl => hcon l (by omega) (ih (by omega))
    exact h1 j le_rfl hy1.symm
  have hneg : zz c l = -(fun z => z ^ 2 + c)^[l] y := by
    rw [zz_succ, Function.iterate_succ_apply'] at heq
    exact (sq_eq_sq_iff_eq_or_eq_neg.1 (add_right_cancel heq)).resolve_left hne
  have hl1 : 1 ≤ l := by
    rcases Nat.eq_zero_or_pos l with rfl | h
    · rw [Function.iterate_zero_apply, show zz c 0 = 0 from rfl, zero_eq_neg] at hneg; exact absurd hneg hy0
    · exact h
  have hzl : ‖zz c l + b (n + l)‖ < t * spacing (orb p b) (b (n + l)) := by
    have h1 := hyl l (by omega)
    rw [hneg, ← norm_neg]; convert h1 using 2; ring
  have hsn := hs (n + l)
  -- `z_l` satisfies (b) with `c₄ / 2`
  have hsepl : ∀ m, c₄ / 2 * max (spacing (orb p b) (b (n + l))) (spacing (orb p b) (b m)) ≤ ‖zz c l - b m‖ := fun m => by
    have h1 := neg_sep hyp hTr (n + l) m
    have h2 := neg_sep hyp hTr m (n + l)
    rw [add_comm (b m)] at h2
    have h3 : c₄ * max (spacing (orb p b) (b (n + l))) (spacing (orb p b) (b m)) ≤ ‖b (n + l) + b m‖ := by
      rw [mul_max_of_nonneg _ _ hc₄0.le]; exact max_le h1 h2
    have h4 : ‖b (n + l) + b m‖ ≤ ‖zz c l + b (n + l)‖ + ‖zz c l - b m‖ := by
      have := norm_sub_le (zz c l + b (n + l)) (zz c l - b m)
      rwa [show zz c l + b (n + l) - (zz c l - b m) = b (n + l) + b m by ring] at this
    have h5 : t * spacing (orb p b) (b (n + l)) ≤ c₄ / 2 * max (spacing (orb p b) (b (n + l))) (spacing (orb p b) (b m)) := by
      gcongr; exact le_max_left _ _
    linarith
  have hsc := (H₂ c p b (hyp.mono ((min_le_right _ _).trans (min_le_right _ _))) l hl1 (by omega) (fun m =>
    le_trans (by gcongr; exact le_max_right _ _) (hsepl m))).a_low
  have hσ : c₄ / 2 * spacing (orb p b) (b (n + l)) ≤ sig c p b l := le_sig hC fun m =>
    le_trans (by gcongr; exact le_max_left _ _) (hsepl m)
  -- the maps omit `-B`
  obtain ⟨x, hx, hxne, h4⟩ := Cusp.exists_nearest (orb p b).finite_toSet (Cusp.orb_nontrivial hC hp) (b (n + l))
  have homit : ∀ u : ℂ, ‖u‖ < α ^ 2 * ‖b 0‖ ^ 2 → ∀ m, (fun z => z ^ 2 + c)^[l - 1] (c + u) ≠ -b m := fun u hu m h => by
    obtain ⟨w, hw, hw'⟩ := sq_param (c := c) hα hr hu l hl1
    refine h43 w hw (l + 1) (by omega) ?_
    rw [Function.iterate_succ_apply', ← hw', h, neg_sq, ← hC.step]
    exact Cusp.mem_orb hC
  obtain ⟨m, rfl⟩ := (mem_orb_iff hC).1 hx
  have hnn : ‖-b (n + l) - -b m‖ = spacing (orb p b) (b (n + l)) := by rw [h4]; congr 1; ring
  have h5 := HM (fun u => (fun z => z ^ 2 + c)^[l - 1] (c + u)) (-b (n + l)) (-b m) (α ^ 2 * ‖b 0‖ ^ 2) t (H_diff c l)
    (fun h => hxne (neg_injective h).symm) (by positivity) (fun u hu => ⟨homit u hu _, homit u hu _⟩) ht1 (by
      simp only [H_zero c hl1]
      rw [hnn, ← norm_neg]
      convert hzl.le using 2; ring)
  rw [H_deriv, hnn] at h5
  rw [inv_mul_le_iff₀ hC₁0] at hsc
  have h6 : α ^ 2 * (c₄ / 2 * spacing (orb p b) (b (n + l))) ≤ C₁ * (M * β * spacing (orb p b) (b (n + l))) := by
    calc _ ≤ α ^ 2 * (C₁ * (‖Pj c l‖ * ‖b 0‖ ^ 2)) := mul_le_mul_of_nonneg_left (hσ.trans hsc) (by positivity)
      _ = C₁ * (α ^ 2 * ‖b 0‖ ^ 2 * ‖Pj c l‖) := by ring
      _ ≤ C₁ * (M * √t * spacing (orb p b) (b (n + l))) := by gcongr
      _ ≤ _ := by gcongr
  have h7 : C₁ * (M * β * spacing (orb p b) (b (n + l))) = α ^ 2 * (c₄ / 4 * spacing (orb p b) (b (n + l))) := by
    rw [hβ]; field_simp
  rw [h7] at h6
  have h8 : 0 < α ^ 2 * (c₄ * spacing (orb p b) (b (n + l))) := by positivity
  linarith only [h6, h8]

/-- **Proposition 4.4** (`d = 2`): scales along the critical orbit. The constants `ε, h, C` depend on `δ, K` only. -/
theorem prop_4_4 (hU : Uniformization) (hS : Near.Schottky) {δ : ℝ} (hδ : 0 < δ) (K : ℝ) :
    ∃ ε > 0, ∃ h > 0, ∃ C ≥ 1, ∀ (c : ℂ) (p : ℕ) (b : ℕ → ℂ), Hyp δ K ε c p b → ∀ j, 1 ≤ j → j ≤ p →
      (C⁻¹ * sig c p b j ≤ ‖Pj c j‖ * ‖b 0‖ ^ 2 ∧ ‖Pj c j‖ * ‖b 0‖ ^ 2 ≤ C * sig c p b j) ∧
      (∀ i, h * spacing (orb p b) (b i) ≤ ‖zz c j - b i‖) ∧
      (∃ i, ‖zz c j - b i‖ ≤ C * spacing (orb p b) (b i) ∧ C⁻¹ * spacing (orb p b) (b i) ≤ sig c p b j ∧
        sig c p b j ≤ C * spacing (orb p b) (b i)) ∧
      ∀ l < j, h * max (sig c p b l) (sig c p b j) ≤ ‖zz c l - zz c j‖ := by
  obtain ⟨ε₁, hε₁, h, hh, H₁⟩ := prop_4_4_b hU hS hδ K
  obtain ⟨ε₂, hε₂, C, hC, H₂⟩ := scales_of_sep hU hS hδ K hh
  have hC0 : 0 < C := by linarith
  refine ⟨min ε₁ ε₂, lt_min hε₁ hε₂, min h C⁻¹, lt_min hh (by positivity), C, hC, fun c p b hyp j hj1 hj => ?_⟩
  have hb := H₁ c p b (hyp.mono (min_le_left _ _)) j hj1 hj
  have hs := H₂ c p b (hyp.mono (min_le_right _ _)) j hj1 hj hb
  have h0 := spos hyp.cyc hyp.two
  refine ⟨⟨hs.a_low, hs.a_up⟩, fun i => le_trans (by have := h0 i; gcongr; exact min_le_left _ _) (hb i), hs.near, fun l hl =>
    le_trans ?_ (hs.d l hl)⟩
  have h1 : 0 ≤ max (sig c p b l) (sig c p b j) := le_max_of_le_left infDist_nonneg
  gcongr; exact min_le_right _ _

end MLC.Crit

end
