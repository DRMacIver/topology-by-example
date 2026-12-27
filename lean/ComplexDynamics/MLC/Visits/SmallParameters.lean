/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Visits.Proximity

@[expose] public section

/-! # Visits, Small Parameters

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

/-- for `a = e^σ` with `|a| < 2π` and large `J` the parameter is close to the root -/
lemma small_param (r : ℝ) : ∃ J₀ : ℕ, 1 ≤ J₀ ∧ ∀ J : ℕ, J₀ ≤ J → ∀ s : ℂ, s + Real.log J ∈ cover →
    ‖exp s‖ ≤ 1 ∧ (br s).re < r := by
  obtain ⟨J₀, hJ₀⟩ := exists_nat_gt (max (2 * π) (4 * π / Real.exp r))
  refine ⟨J₀ + 1, by omega, fun J hJ s hs => ?_⟩
  have h1 : (J₀ : ℝ) < J := by exact_mod_cast hJ
  have h2 := (le_max_left _ _).trans_lt (hJ₀.trans h1)
  have h3 := (le_max_right _ _).trans_lt (hJ₀.trans h1)
  have hJ0 : (0 : ℝ) < J := by linarith [Real.pi_pos]
  have h4 := Passage.norm_exp_lt hs
  rw [exp_add, ← ofReal_exp, Real.exp_log hJ0, norm_mul, norm_real, Real.norm_of_nonneg hJ0.le] at h4
  have h5 : ‖exp s‖ ≤ 1 := by
    by_contra! h; nlinarith
  refine ⟨h5, ?_⟩
  have h6 := br_re h5
  rw [div_lt_iff₀ (Real.exp_pos r)] at h3
  have h7 : ‖exp s‖ * 2 < Real.exp r := by
    by_contra! h; nlinarith
  rw [norm_exp] at h7
  refine h6.trans_lt ?_
  rw [← Real.exp_lt_exp, Real.exp_add, Real.exp_log two_pos]; exact h7

lemma deriv_V (x : ℂ) : HasDerivAt V (exp (2 * π * I * x)) x := MLC.Near.hasDerivAt_Vinf x

lemma add_log_div {j J : ℕ} (hj : 0 < j) (hJ : 0 < J) (s : ℂ) :
    s + Real.log J + Real.log ((j : ℝ) / J) = s + Real.log j := by
  have h1 : (j : ℝ) ≠ 0 := by exact_mod_cast hj.ne'
  have h2 : (J : ℝ) ≠ 0 := by exact_mod_cast hJ.ne'
  rw [Real.log_div h1 h2]; push_cast; ring

set_option maxHeartbeats 800000 in
/-- **Proposition 16.3** of [Jas26b], formula (16.1). Here `s = log v` with `v = log μ`, the point `a = Jv` of the
covering `𝒜` is `s + log J`, and `br s = log (μ - 1)`. -/
theorem prop_16_3 (hC : 0 < C) (hS : Schottky) {K : Set ℂ} (hK : IsCompact K) (hKc : K ⊆ cover) {r : ℝ} (hr : 0 < r)
    (hr1 : r ≤ 1) {δ : ℝ} (hδ : 0 < δ) : ∃ k₀ J₀ : ℕ, ∀ Z : Sat C Λ, k₀ ≤ Z.k → ∀ J : ℕ, J₀ ≤ J → ∀ s : ℂ,
      s + Real.log J ∈ K → ∀ j : ℕ, r * J ≤ j → j ≤ J → ∀ i ≤ Z.n,
        ‖vis Z.toCyc j i (br s) - X (s + Real.log j)‖ ≤ δ := by
  have hpi := Real.pi_pos
  obtain ⟨W, hW⟩ := hK.isBounded.exists_norm_le
  have hl2 : 0 < Real.log 2 := Real.log_pos one_lt_two
  -- the small region
  set ρ := 2 * (|W| + Real.log 2 + π + 1) with hρ
  have hρ0 : 0 < ρ := by positivity
  set θ := min r (Real.exp (min (Λ - Real.log 6) 0 - ρ)) with hθ
  have hθ0 : 0 < θ := by positivity
  have hθr : θ ≤ r := min_le_left _ _
  have hθ1 : θ ≤ 1 := hθr.trans hr1
  set x₀ := Real.log θ with hx₀
  have hx₀1 : x₀ ≤ min (Λ - Real.log 6) 0 - ρ := (Real.log_le_iff_le_exp hθ0).2 (min_le_right _ _)
  have hx₀2 : x₀ ≤ Λ - Real.log 6 - ρ := hx₀1.trans (by linarith [min_le_left (Λ - Real.log 6) 0])
  have hx₀3 : x₀ ≤ -ρ := hx₀1.trans (by linarith [min_le_right (Λ - Real.log 6) 0])
  have hl2pi : 0 < Real.log (2 * π) := Real.log_pos one_lt_two_pi
  set K₀ : Set ℂ := (fun p : ℂ × ℝ => p.1 + p.2) '' (K ×ˢ Icc x₀ (x₀ + Real.log 2)) with hK₀
  have hK₀c : IsCompact K₀ := (hK.prod isCompact_Icc).image (by fun_prop)
  have hK₀s : K₀ ⊆ ball ((x₀ : ℂ) + π * I) (ρ / 2) := by
    rintro _ ⟨⟨σ, t⟩, ⟨h1, h2⟩, rfl⟩
    rw [mem_ball_iff_norm]
    have h3 : ‖((t - x₀ : ℝ) : ℂ)‖ ≤ Real.log 2 := by
      rw [norm_real, Real.norm_of_nonneg (by linarith [h2.1])]; linarith [h2.2]
    have h4 : ‖(π * I : ℂ)‖ = π := by simp [abs_of_pos hpi]
    calc ‖σ + (t : ℂ) - (x₀ + π * I)‖ = ‖σ + ((t - x₀ : ℝ) : ℂ) - π * I‖ := by congr 1; push_cast; ring
      _ ≤ ‖σ‖ + ‖((t - x₀ : ℝ) : ℂ)‖ + ‖(π * I : ℂ)‖ := (norm_sub_le _ _).trans (add_le_add_left (norm_add_le _ _) _)
      _ < ρ / 2 := by rw [h4]; linarith [hW σ h1, le_abs_self W]
  -- the region of the flow
  set K₁ : Set ℂ := (fun p : ℂ × ℝ => p.1 + p.2) '' (K ×ˢ Icc x₀ 0) with hK₁
  have hK₁c : IsCompact K₁ := (hK.prod isCompact_Icc).image (by fun_prop)
  have hK₁s : K₁ ⊆ cover := by
    rintro _ ⟨⟨σ, t⟩, ⟨h1, h2⟩, rfl⟩
    have h3 : σ.re < Real.log (2 * π) := hKc h1
    show (σ + (t : ℂ)).re < Real.log (2 * π)
    rw [add_re, ofReal_re]; linarith [h2.2]
  obtain ⟨A', hA'⟩ := (hK₁c.image_of_continuousOn (Passage.X_contOn.mono hK₁s)).isBounded.exists_norm_le
  set A := |A'| with hA
  have hA0 : 0 ≤ A := abs_nonneg _
  have hAb : ∀ σ ∈ K₁, ‖X σ‖ ≤ A := fun σ h => (hA' _ (mem_image_of_mem X h)).trans (le_abs_self _)
  obtain ⟨B', hB'⟩ := ((isCompact_closedBall (0 : ℂ) (A + 1)).image (f := fun x => (V x, exp (2 * π * I * x)))
    (Passage.V_cont.prodMk (by fun_prop))).isBounded.exists_norm_le
  set B := |B'| with hB
  have hB0 : 0 ≤ B := abs_nonneg _
  have hBb : ∀ x : ℂ, ‖x‖ ≤ A + 1 → ‖V x‖ ≤ B ∧ ‖exp (2 * π * I * x)‖ ≤ B := fun x hx => by
    have h1 := (hB' _ (mem_image_of_mem _ (show x ∈ closedBall (0 : ℂ) (A + 1) by simpa using hx))).trans (le_abs_self _)
    exact ⟨(norm_fst_le _).trans h1, (norm_snd_le _).trans h1⟩
  set Cg := 2 * π * B + 1 with hCg
  have hCg1 : 1 ≤ Cg := by have : 0 ≤ 2 * π * B := by positivity
                           linarith
  set δ₃ := min (δ / 2) (1 / 4) with hδ₃
  have hδ₃0 : 0 < δ₃ := by positivity
  set η := Real.exp (-Cg) * δ₃ / 4 with hη
  have hη0 : 0 < η := by positivity
  set ε₁ := min 1 (η / (4 * π)) with hε₁
  have hε₁0 : 0 < ε₁ := by positivity
  -- the cutoffs
  obtain ⟨k₁, J₁, h1⟩ := vs_small (C := C) (Λ := Λ) hC hS (x₀ := x₀) (by linarith) hρ0 (by linarith) (by linarith) hK₀c hK₀s hη0
  obtain ⟨k₂, r₂, h2⟩ := Cyc.eventually_lim.1 (Cyc.prop_15_6_a (C := C) (Λ := Λ) hC hS (A := A + 1) (by linarith) hε₁0)
  obtain ⟨k₃, r₃, h3⟩ := Cyc.eventually_lim.1 (Cyc.prop_15_5_a (C := C) (Λ := Λ) hC hS (A := A + 1) (by linarith) (half_pos hδ))
  obtain ⟨J₂, hJ₂, h4⟩ := small_param (min Λ (min r₂ r₃))
  obtain ⟨J₃, hJ₃⟩ := exists_nat_gt (max (1 / θ) (max (J₁ / θ) (max (Cg ^ 2 / η) (8 * π ^ 2 * (B + 1) / η))))
  refine ⟨max k₁ (max k₂ k₃), max J₂ J₃, fun Z hk J hJ s hs j hj hjJ i hi => ?_⟩
  simp only [max_le_iff] at hk hJ
  have hJ1 : 1 ≤ J := hJ₂.trans hJ.1
  have hJ0 : (0 : ℝ) < J := by exact_mod_cast hJ1
  have hJ' := hJ₃.trans_le (show (J₃ : ℝ) ≤ J by exact_mod_cast hJ.2)
  simp only [max_lt_iff] at hJ'
  obtain ⟨c1, c2, c3, c4⟩ := hJ'
  rw [div_lt_iff₀ hθ0] at c1 c2
  rw [div_lt_iff₀ hη0] at c3 c4
  obtain ⟨hs1, hs2⟩ := h4 J hJ.1 s (hKc hs)
  simp only [lt_min_iff] at hs2
  obtain ⟨hsΛ, hs3, hs4⟩ := hs2
  have h2 := h2 Z.toCyc (br s) 0 hk.2.1 hs3
  have h3 := h3 Z.toCyc (br s) 0 hk.2.2 hs4 i hi
  simp only at h2 h3
  set σ := s + Real.log J with hσ
  set a := exp σ with ha
  have ha2 : ‖a‖ ≤ 2 * π := (Passage.norm_exp_lt (hKc hs)).le
  have haJ : a = J * exp s := by
    rw [ha, hσ, exp_add, ← ofReal_exp, Real.exp_log hJ0, mul_comm, ofReal_natCast]
  -- the start
  set j₀ := ⌈θ * J⌉₊ with hj₀
  have hj₀1 : θ * J ≤ j₀ := Nat.le_ceil _
  have hj₀2 : (j₀ : ℝ) ≤ 2 * θ * J := by
    have := (Nat.ceil_lt_add_one (show 0 ≤ θ * J by positivity)).le
    linarith
  have hj₀j : j₀ ≤ j := Nat.ceil_le.2 ((mul_le_mul_of_nonneg_right hθr hJ0.le).trans hj)
  have hj₀0 : 0 < j₀ := by
    have : (0 : ℝ) < j₀ := lt_of_lt_of_le (by positivity) hj₀1
    exact_mod_cast this
  have hj₀r : (0 : ℝ) < j₀ := by exact_mod_cast hj₀0
  have hθj : θ ≤ j₀ / J := by rw [le_div_iff₀ hJ0]; exact hj₀1
  have hstart : ‖vis Z.toCyc j₀ 0 (br s) - X (s + Real.log j₀)‖ ≤ η := by
    have := h1 Z hk.1 j₀ (by
      have : (J₁ : ℝ) ≤ j₀ := by linarith
      exact_mod_cast this) (s + Real.log j₀) (by
        refine ⟨(σ, Real.log ((j₀ : ℝ) / J)), ⟨hs, ?_, ?_⟩, add_log_div hj₀0 hJ1 s⟩
        · exact Real.log_le_log hθ0 hθj
        · rw [← Real.log_mul hθ0.ne' two_ne_zero]
          refine Real.log_le_log (by positivity) ?_
          rw [div_le_iff₀ hJ0]; linarith)
    rwa [vs, add_sub_cancel_right] at this
  -- the flow
  set s₁ : ℝ := 1 - j₀ / J with hs₁
  set x : ℝ → ℂ := fun τ => X (σ + Real.log (j₀ / J + τ)) with hx
  have hτ : ∀ τ ∈ Icc (0 : ℝ) s₁, 0 < j₀ / J + τ ∧ σ + Real.log (j₀ / J + τ) ∈ K₁ := fun τ hτ => by
    have h5 : 0 < j₀ / J + τ := by have := hτ.1; positivity
    refine ⟨h5, (σ, Real.log (j₀ / J + τ)), ⟨hs, Real.log_le_log hθ0 (by linarith [hτ.1]), ?_⟩, rfl⟩
    exact Real.log_nonpos h5.le (by linarith [hτ.2])
  have hxd : ∀ τ ∈ Icc (0 : ℝ) s₁, HasDerivWithinAt x (a * V (x τ)) (Icc 0 s₁) τ := fun τ h => by
    obtain ⟨h5, h6⟩ := hτ τ h
    have h7 : HasDerivAt (fun τ : ℝ => ((Real.log (j₀ / J + τ) : ℝ) : ℂ)) (((j₀ / J + τ)⁻¹ : ℝ) : ℂ) τ := by
      have := ((hasDerivAt_id' τ).const_add ((j₀ : ℝ) / J)).log h5.ne'
      simpa using this.ofReal_comp
    have h8 := (X_deriv (hK₁s h6)).comp τ (h7.const_add σ)
    refine (h8.congr_deriv ?_).hasDerivWithinAt
    have h9 : ((j₀ / J + τ : ℝ) : ℂ) ≠ 0 := by exact_mod_cast h5.ne'
    rw [exp_add, ← ofReal_exp, Real.exp_log h5, ofReal_inv]
    rw [mul_right_comm, mul_inv_cancel_right₀ h9]
  have hnb : Passage.pathNhd x s₁ (2 * (1 / 2)) ⊆ closedBall (0 : ℂ) (A + 1) := by
    rintro y ⟨τ, h5, h6⟩
    have h7 := hAb _ (hτ τ h5).2
    have h8 := norm_add_le (y - x τ) (x τ)
    rw [sub_add_cancel] at h8
    rw [mem_closedBall_zero_iff]; linarith
  have hN : ∀ y ∈ Passage.pathNhd x s₁ (2 * (1 / 2)), ‖y‖ ≤ A + 1 := fun y hy => by simpa using hnb hy
  have ht : ‖J * (exp (exp s) - 1) - a‖ ≤ 4 * π ^ 2 / J := by
    have h5 := Passage.mul_exp_sub hJ1 hs1
    rw [← haJ] at h5
    refine h5.trans ?_
    gcongr; nlinarith [norm_nonneg a]
  have hstep : ∀ y ∈ Passage.pathNhd x s₁ (2 * (1 / 2)),
      ‖Z.ret 0 Z.n (br s) y - y - a * V y / (J : ℝ)‖ ≤ η / J := fun y hy => by
    have h5 : ‖Z.V 0 (br s) y - V y‖ ≤ ε₁ := (h2 y (hN y hy)).1
    have h6 := (hBb y (hN y hy)).1
    have h7 : ‖Z.V 0 (br s) y‖ ≤ B + 1 := by
      have := norm_add_le (Z.V 0 (br s) y - V y) (V y)
      rw [sub_add_cancel] at this; linarith [min_le_left 1 (η / (4 * π))]
    have h8 : Z.ret 0 Z.n (br s) y - y = (exp (exp s) - 1) * Z.V 0 (br s) y := by
      rw [← exp_br (hs1.trans_lt one_lt_two_pi), Cyc.V, mul_div_cancel₀ _ (exp_ne_zero _)]
    have hJc : (J : ℂ) ≠ 0 := by exact_mod_cast hJ0.ne'
    have h9 : Z.ret 0 Z.n (br s) y - y - a * V y / (J : ℝ)
        = (a * (Z.V 0 (br s) y - V y) + (J * (exp (exp s) - 1) - a) * Z.V 0 (br s) y) / J := by
      rw [h8]; push_cast; field_simp; ring
    rw [h9, norm_div, Complex.norm_natCast]
    gcongr
    refine (norm_add_le _ _).trans ?_
    rw [norm_mul, norm_mul]
    have h10 : ‖a‖ * ‖Z.V 0 (br s) y - V y‖ ≤ 2 * π * (η / (4 * π)) :=
      mul_le_mul ha2 (h5.trans (min_le_right _ _)) (norm_nonneg _) (by positivity)
    have h11 : ‖J * (exp (exp s) - 1) - a‖ * ‖Z.V 0 (br s) y‖ ≤ 4 * π ^ 2 / J * (B + 1) :=
      mul_le_mul ht h7 (norm_nonneg _) (by positivity)
    have h12 : 2 * π * (η / (4 * π)) = η / 2 := by field_simp; ring
    have h13 : 4 * π ^ 2 / J * (B + 1) ≤ η / 2 := by
      rw [div_mul_eq_mul_div, div_le_iff₀ hJ0]; linarith
    linarith
  have hsum : Real.exp Cg * (η + η + Cg ^ 2 / J) < δ₃ := by
    have h5 : Cg ^ 2 / J ≤ η := by rw [div_le_iff₀ hJ0]; linarith
    have h6 : Real.exp Cg * η = δ₃ / 4 := by
      rw [hη, ← mul_div_assoc, ← mul_assoc, ← Real.exp_add]; simp
    calc _ ≤ Real.exp Cg * (η + η + η) := by gcongr
      _ = 3 * (δ₃ / 4) := by rw [← h6]; ring
      _ < _ := by linarith
  have hx0 : x 0 = X (s + Real.log j₀) := by
    simp only [hx]; rw [add_zero, add_log_div hj₀0 hJ1]
  have hjj : ((j - j₀ : ℕ) : ℝ) = j - j₀ := Nat.cast_sub hj₀j
  have hmain := Passage.lemma_16_1a (x := x) (g := fun y => a * V y) (G := Z.ret 0 Z.n (br s)) (s₁ := s₁) (ϱ := 1 / 2)
    (Cg := Cg) (η := η) (d₀ := η) (N := J) isOpen_univ (by linarith [show 0 ≤ (j₀ : ℝ) / J by positivity])
    (by exact_mod_cast hJ1) hxd (subset_univ _)
    (fun y _ => ((deriv_V y).const_mul a).differentiableAt.differentiableWithinAt) hCg1
    (fun y hy => by
      rw [norm_mul]
      have := mul_le_mul ha2 (hBb y (hN y hy)).1 (norm_nonneg _) (by positivity)
      linarith)
    (fun y hy => by
      rw [((deriv_V y).const_mul a).deriv, norm_mul]
      have := mul_le_mul ha2 (hBb y (hN y hy)).2 (norm_nonneg _) (by positivity)
      linarith) hη0.le hstep (y₀ := vis Z.toCyc j₀ 0 (br s)) (by rw [hx0]; exact hstart)
    (hsum.trans_le ((min_le_right _ _).trans (by norm_num))) (j - j₀) (by
      rw [hjj, hs₁, mul_sub, mul_div_cancel₀ _ hJ0.ne', mul_one]
      have : (j : ℝ) ≤ J := by exact_mod_cast hjJ
      linarith)
  rw [← vis_iter hsΛ, Nat.add_sub_cancel' hj₀j] at hmain
  have hxj : x (((j - j₀ : ℕ) : ℝ) / J) = X (s + Real.log j) := by
    simp only [hx]
    rw [hjj, ← add_div, add_sub_cancel, add_log_div (hj₀0.trans_le hj₀j) hJ1]
  rw [hxj] at hmain
  have hmain' := hmain.trans hsum.le
  -- all phases
  have hXj : ‖X (s + Real.log j)‖ ≤ A := by
    have h5 : ((j - j₀ : ℕ) : ℝ) / J ∈ Icc (0 : ℝ) s₁ := by
      refine ⟨by positivity, ?_⟩
      rw [hjj, hs₁, div_le_iff₀ hJ0, sub_mul, div_mul_cancel₀ _ hJ0.ne', one_mul]
      have : (j : ℝ) ≤ J := by exact_mod_cast hjJ
      linarith
    rw [← hxj]; exact hAb _ (hτ _ h5).2
  have hv : ‖vis Z.toCyc j 0 (br s)‖ ≤ A + 1 := by
    have h5 := norm_add_le (vis Z.toCyc j 0 (br s) - X (s + Real.log j)) (X (s + Real.log j))
    rw [sub_add_cancel] at h5
    linarith [min_le_right (δ / 2) (1 / 4 : ℝ)]
  have h5 := h3.2.2 _ hv
  rw [vis_phase hsΛ]
  have h6 := norm_add_le (Z.ret 0 i (br s) (vis Z.toCyc j 0 (br s)) - vis Z.toCyc j 0 (br s))
    (vis Z.toCyc j 0 (br s) - X (s + Real.log j))
  rw [sub_add_sub_cancel] at h6
  linarith [min_le_left (δ / 2) (1 / 4 : ℝ)]

end

end MLC.Visits
