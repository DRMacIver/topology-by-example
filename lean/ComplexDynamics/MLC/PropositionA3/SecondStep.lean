/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.PropositionA3.FirstStep

@[expose] public section

/-! # PropositionA3, Second Step

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

section stepB

lemma le_deriv_of_expand {F : ℂ → ℂ} {a z₀ : ℂ} (h : HasDerivAt F a z₀) {k : ℝ}
    (hk : ∀ᶠ z in 𝓝 z₀, k * ‖z - z₀‖ ≤ ‖F z - F z₀‖) : k ≤ ‖a‖ := by
  have h1 := h.tendsto_slope.norm
  refine ge_of_tendsto h1 ?_
  filter_upwards [hk.filter_mono nhdsWithin_le_nhds, self_mem_nhdsWithin] with z h2 h3
  have h3 : 0 < ‖z - z₀‖ := norm_pos_iff.2 (sub_ne_zero.2 h3)
  rw [slope_def_field, norm_div, le_div_iff₀ h3]; exact h2

variable {c : ℂ} {p : ℕ} [NeZero p] {B : Cycle c p} {j : ℕ}

lemma Closest.le_sp (hcl : Closest B j) (hp : 2 ≤ p) (m : ℕ) : ‖ell B j‖ ≤ sp B m := by
  have hne : (pts B \ {pt B m}).Nonempty := by
    refine ⟨pt B (m + 1), pt_mem B _, fun h => ?_⟩
    have := (pt_eq_iff B).1 h
    have h2 : (m + 1) % p = (m + 0) % p := by simpa using this
    have := Nat.ModEq.add_left_cancel' m (show m + 1 ≡ m + 0 [MOD p] from h2)
    rw [Nat.ModEq, Nat.zero_mod, Nat.mod_eq_of_lt (by omega)] at this
    exact one_ne_zero this
  refine (le_infDist hne).2 fun z hz => ?_
  rw [dist_eq_norm]
  exact hcl.sep (pt_mem B m) hz.1 fun h => hz.2 h.symm

lemma Closest.sp_zero (hcl : Closest B j) (hp : 2 ≤ p) (hj : ell B j ≠ 0) : sp B 0 = ‖ell B j‖ := by
  refine le_antisymm ?_ (hcl.le_sp hp 0)
  have h1 : pt B j ∈ pts B \ {pt B 0} := ⟨pt_mem B _, fun h => hj (by rw [ell, h, sub_self])⟩
  refine (infDist_le_dist_of_mem h1).trans (le_of_eq ?_)
  rw [dist_comm, dist_eq_norm, ell]

/-- **(A.12)**: `ℓ_m`-free form `(f^m)'(b_0) a_m + (f^m)''(b_0) / (f^m)'(b_0) = a_0`. -/
lemma coef_transport (h0 : B.mult ≠ 0) (h1 : B.mult ≠ 1) (m : ℕ) :
    Dm B m * B.a (m : ZMod p) + deriv (deriv (f c)^[m]) (pt B 0) / Dm B m = B.a 0 := by
  induction m with
  | zero =>
    have : deriv (deriv (f c)^[0]) (pt B 0) = 0 := by
      rw [Function.iterate_zero, show deriv (id : ℂ → ℂ) = fun _ => 1 from funext fun x => deriv_id x]; simp
    rw [this]; simp [Dm_zero]
  | succ m ih =>
    have dF := diff_iter (c := c) m
    have dF' : Differentiable ℂ (deriv (f c)^[m]) := (dF.contDiff (n := 2)).differentiable_deriv_two
    have hb : pt B m ≠ 0 := B.b_ne h0 _
    have hD := Dm_ne B h0 m
    have e1 : deriv (f c)^[m + 1] = fun z => 2 * (f c)^[m] z * deriv (f c)^[m] z := by
      funext z
      rw [Function.iterate_succ']
      exact ((Quad.hasDerivAt_f c _).comp z (dF z).hasDerivAt).deriv
    have e2 : deriv (deriv (f c)^[m + 1]) (pt B 0) =
        2 * Dm B m * Dm B m + 2 * pt B m * deriv (deriv (f c)^[m]) (pt B 0) := by
      rw [e1]
      have h2 := (((dF (pt B 0)).hasDerivAt.const_mul 2).fun_mul (dF' (pt B 0)).hasDerivAt).deriv
      rw [h2, iter_pt, zero_add]; rfl
    have e3 : Dm B (m + 1) = 2 * pt B m * Dm B m := by
      rw [Dm, e1]; simp only []; rw [iter_pt, zero_add]; rfl
    have e4 := B.a_eq h0 h1 (m : ZMod p)
    have e5 : B.b (m : ZMod p) = pt B m := rfl
    rw [e5] at e4
    rw [← ih, e2, e3, e4]
    push_cast
    field_simp
    ring

/-- the simple coefficients in the unit `ℓ`: `|ℓ a_k| ≤ C (1 + |ℓ a_0|)` -/
lemma coef_bound (h0 : B.mult ≠ 0) (h1 : B.mult ≠ 1) (hp : 2 ≤ p) (hcl : Closest B j) (hj : ell B j ≠ 0) {ρ C : ℝ}
    (hρ : 0 < ρ) (hC : 1 ≤ C) (hT : Transport B ρ C) (i : ZMod p) :
    ‖ell B j * B.a i‖ ≤ C * (1 + 8 * C ^ 2 / ρ) * (1 + ‖ell B j * B.a 0‖) := by
  obtain ⟨m, hm, rfl⟩ : ∃ m < p, (m : ZMod p) = i := ⟨i.val, ZMod.val_lt i, by simp⟩
  have hs0 := hcl.sp_zero hp hj
  have hs : 0 < sp B 0 := by rw [hs0]; exact norm_pos_iff.2 hj
  have hC0 : 0 < C := by linarith
  have hE : 0 ≤ 8 * C ^ 2 / ρ := by positivity
  rcases Nat.eq_zero_or_pos m with rfl | hm1
  · rw [Nat.cast_zero]
    have : 1 ≤ C * (1 + 8 * C ^ 2 / ρ) := by nlinarith
    calc _ ≤ 1 * (1 + ‖ell B j * B.a 0‖) := by linarith
      _ ≤ _ := by gcongr
  have hsm : sp B 0 ≤ sp B m := by rw [hs0]; exact hcl.le_sp hp m
  have hsm0 : 0 < sp B m := hs.trans_le hsm
  have hb := fun z hz => hT.bound 0 m hm1 hm.le z hz
  simp only [zero_add] at hb
  -- lower bound for the derivative
  have hD : C⁻¹ * (sp B m / sp B 0) ≤ ‖Dm B m‖ := by
    refine le_deriv_of_expand (diff_iter (c := c) m (pt B 0)).hasDerivAt ?_
    filter_upwards [ball_mem_nhds (pt B 0) (by positivity : 0 < ρ * sp B 0)] with z hz
    have h2 := (hb z hz).2.1
    rw [iter_pt, zero_add]
    rw [le_div_iff₀ hsm0] at h2
    refine le_trans (le_of_eq ?_) h2
    field_simp
  have hD1 : C⁻¹ ≤ ‖Dm B m‖ := by
    refine le_trans ?_ hD
    have : 1 ≤ sp B m / sp B 0 := (one_le_div hs).2 hsm
    exact le_mul_of_one_le_right (by positivity) this
  -- upper bound for the second derivative
  have h2 := Quad.NT.second_deriv_le (F := (f c)^[m]) (b := pt B 0) (b' := pt B m) (by positivity : 0 < ρ * sp B 0)
    (diff_iter m).differentiableOn (M := C * ρ * sp B m) fun z hz => by
      have h3 := (hb z hz).2.2
      rw [div_le_iff₀ hsm0] at h3
      refine h3.trans ?_
      rw [mem_ball, dist_eq_norm] at hz
      have : ‖z - pt B 0‖ / sp B 0 ≤ ρ := (div_le_iff₀ hs).2 hz.le
      gcongr
  have hDpos : 0 < ‖Dm B m‖ := lt_of_lt_of_le (by positivity) hD1
  have h3 : ‖ell B j * (deriv (deriv (f c)^[m]) (pt B 0) / Dm B m)‖ ≤ 8 * C ^ 2 / ρ := by
    rw [norm_mul, norm_div, ← hs0]
    calc sp B 0 * (‖deriv (deriv (f c)^[m]) (pt B 0)‖ / ‖Dm B m‖)
        ≤ sp B 0 * (8 * (C * ρ * sp B m) / (ρ * sp B 0) ^ 2 / (C⁻¹ * (sp B m / sp B 0))) := by gcongr
      _ = _ := by field_simp
  have h4 : ell B j * B.a (m : ZMod p) = (ell B j * B.a 0 - ell B j * (deriv (deriv (f c)^[m]) (pt B 0) / Dm B m)) / Dm B m := by
    rw [← coef_transport h0 h1 m]; have := Dm_ne B h0 m; field_simp; ring
  rw [h4, norm_div, div_le_iff₀ hDpos]
  have h5 : ‖ell B j * B.a 0 - ell B j * (deriv (deriv (f c)^[m]) (pt B 0) / Dm B m)‖ ≤ ‖ell B j * B.a 0‖ + 8 * C ^ 2 / ρ :=
    (norm_sub_le _ _).trans (by linarith)
  refine h5.trans ?_
  have h6 : 1 ≤ C * ‖Dm B m‖ := by
    calc 1 = C * C⁻¹ := by field_simp
      _ ≤ _ := by gcongr
  have h7 : ‖ell B j * B.a 0‖ + 8 * C ^ 2 / ρ ≤ (1 + 8 * C ^ 2 / ρ) * (1 + ‖ell B j * B.a 0‖) := by
    have := mul_nonneg hE (norm_nonneg (ell B j * B.a 0)); nlinarith
  calc _ ≤ 1 * ((1 + 8 * C ^ 2 / ρ) * (1 + ‖ell B j * B.a 0‖)) := by linarith
    _ ≤ (C * ‖Dm B m‖) * ((1 + 8 * C ^ 2 / ρ) * (1 + ‖ell B j * B.a 0‖)) := by gcongr
    _ = _ := by ring

end stepB

section stepB

/-- **A.3, "The return near a closest pair".** For stationary cycles with multipliers tending to `1` and bounded ratio
`L`, the return `G` tends to the identity on a fixed disk about `0`. -/
theorem stepB (hU : Cusp.Uniformization) {c : ℕ → ℂ} {p : ℕ → ℕ} [∀ n, NeZero (p n)] {B : ∀ n, Cycle (c n) (p n)}
    {j : ℕ → ℕ} (hp : ∀ n, 2 ≤ p n) (hμ : Tendsto (fun n => (B n).mult) atTop (𝓝 1)) (hμ1 : ∀ n, (B n).mult ≠ 1)
    (hμ' : ∀ n, ‖(B n).mult - 1‖ ≤ 1 / 2) (hd : ∀ n, (B n).dmult = 0) {K : ℝ} (hK : 1 ≤ K) (hL : ∀ n, RatioLe (B n) K)
    (hj : ∀ n, ell (B n) (j n) ≠ 0) (hcl : ∀ n, Closest (B n) (j n)) :
    ∃ r > 0, ∀ ε > 0, ∀ᶠ n in atTop, ∀ x ∈ ball (0 : ℂ) r, ‖GG (B n) (j n) x - x‖ ≤ ε := by
  have hlow : ∀ n, 1 / 2 ≤ ‖(B n).mult‖ := fun n => by
    have := norm_sub_norm_le (1 : ℂ) (B n).mult; rw [norm_one, norm_sub_rev] at this; linarith [hμ' n]
  have hup : ∀ n, ‖(B n).mult‖ ≤ 2 := fun n => by
    have := norm_sub_norm_le (B n).mult 1; rw [norm_one] at this; linarith [hμ' n]
  have hm0 : ∀ n, (B n).mult ≠ 0 := fun n h => by have := hlow n; rw [h, norm_zero] at this; linarith
  obtain ⟨ρ, C, hρ, hρ3, hC, hT'⟩ := (cuspLemmas hU).l25 K hK
  have hT : ∀ n, Transport (B n) ρ C := fun n => hT' _ _ (B n) (hp n) (hm0 n) (hup n) (hL n)
  set lam : ℕ → ℂ := fun n => ell (B n) (j n) with hlam
  have hs0 : ∀ n, sp (B n) 0 = ‖lam n‖ := fun n => (hcl n).sp_zero (hp n) (hj n)
  have hl : ∀ n, 0 < ‖lam n‖ := fun n => norm_pos_iff.2 (hj n)
  have hPsi : ∀ n x, pt (B n) 0 + lam n * x = Psi (B n) (j n) 0 x := fun n x => by rw [Psi, lm_zero]
  have hG : ∀ n x, (f (c n))^[p n] (pt (B n) 0 + lam n * x) = pt (B n) 0 + lam n * GG (B n) (j n) x := fun n x => by
    rw [hPsi, hPsi, Psi_GG _ (hm0 n) (hj n)]
  have hmem : ∀ n, ∀ x ∈ ball (0 : ℂ) ρ, pt (B n) 0 + lam n * x ∈ ball (pt (B n) 0) (ρ * sp (B n) 0) := fun n x hx => by
    rw [mem_ball_zero_iff] at hx
    rw [mem_ball_iff_norm, add_sub_cancel_left, norm_mul, hs0, mul_comm]
    exact mul_lt_mul_of_pos_right hx (hl n)
  have hinj : ∀ n, InjOn (GG (B n) (j n)) (ball 0 ρ) := fun n x hx y hy h => by
    have h1 := (hT n).inj 0 (p n) (by have := hp n; omega) le_rfl (hmem n x hx) (hmem n y hy) (by rw [hG, hG, h])
    exact mul_left_cancel₀ (hj n) (add_left_cancel h1)
  have hGb : ∀ n, ∀ x ∈ ball (0 : ℂ) ρ, ‖GG (B n) (j n) x‖ ≤ 1 / 3 := fun n x hx => by
    have h1 := ((hT n).bound 0 (p n) (by have := hp n; omega) le_rfl _ (hmem n x hx)).1
    rw [zero_add, show pt (B n) (p n) = pt (B n) 0 from pt_p _, hG, mem_ball_iff_norm, add_sub_cancel_left, norm_mul] at h1
    have h2 : sp (B n) (p n) = ‖lam n‖ := by rw [← hs0]; simp only [sp, pt_p]
    rw [h2] at h1
    have h3 : ‖lam n‖ * ‖GG (B n) (j n) x‖ < ‖lam n‖ * (1 / 3) := by linarith
    exact (lt_of_mul_lt_mul_left h3 (hl n).le).le
  -- coefficients
  set ω : ℕ → ℂ := fun n => ((max 1 ‖lam n * (B n).a 0‖ : ℝ) : ℂ)⁻¹ with hω
  have hmx : ∀ n, 0 < max 1 ‖lam n * (B n).a 0‖ := fun n => lt_max_of_lt_left one_pos
  have hωn : ∀ n, ‖ω n‖ = (max 1 ‖lam n * (B n).a 0‖)⁻¹ := fun n => by
    simp only [hω]; rw [norm_inv, Complex.norm_real, Real.norm_of_nonneg (hmx n).le]
  have hω1 : ∀ n, ‖ω n‖ ≤ 1 := fun n => by rw [hωn]; exact inv_le_one_of_one_le₀ (le_max_left _ _)
  have hC0 : 0 < C := by linarith
  set C₁ := C * (1 + 8 * C ^ 2 / ρ)
  have hC1 : 0 ≤ C₁ := by positivity
  have hcn : ∀ n i, ‖ω n * (lam n * (B n).a i)‖ ≤ 2 * C₁ := by
    intro n i
    have h1 := coef_bound (hm0 n) (hμ1 n) (hp n) (hcl n) (hj n) hρ hC (hT n) i
    rw [norm_mul, hωn, inv_mul_le_iff₀ (hmx n)]
    refine h1.trans ?_
    have h2 : 1 + ‖lam n * (B n).a 0‖ ≤ 2 * max 1 ‖lam n * (B n).a 0‖ := by
      linarith [le_max_left 1 ‖lam n * (B n).a 0‖, le_max_right 1 ‖lam n * (B n).a 0‖]
    calc _ ≤ C₁ * (2 * max 1 ‖lam n * (B n).a 0‖) := by gcongr
      _ = _ := by ring
  have hc0 : ∀ n, 1 ≤ ‖ω n‖ ∨ 1 ≤ ‖ω n * (lam n * (B n).a 0)‖ := by
    intro n
    rcases le_total ‖lam n * (B n).a 0‖ 1 with h | h
    · left; rw [hωn, max_eq_left h, inv_one]
    · right; rw [norm_mul, hωn, max_eq_right h, inv_mul_cancel₀ (by linarith)]
  -- the masses
  set e : ∀ n, ZMod (p n) → ℂ := fun n i => ((B n).b i - pt (B n) 0) / lam n with he
  have he0 : ∀ n, e n 0 = 0 := fun n => by simp [he, pt]
  have hes : ∀ n, ∀ i k, i ≠ k → (1 : ℝ) ≤ ‖e n i - e n k‖ := fun n i k hik => by
    simp only [he]
    rw [← sub_div, sub_sub_sub_cancel_right, norm_div, le_div_iff₀ (hl n), one_mul]
    exact hcl n i k hik
  have hdj : ∀ n m k, pt (B n) m ≠ pt (B n) k → Disjoint (ball (pt (B n) m) (sp (B n) m / 3)) (ball (pt (B n) k) (sp (B n) k / 3)) := by
    intro n m k hmk
    have h1 := sp_le (B := B n) (m := m) (pt_mem _ k) (Ne.symm hmk)
    have h2 := sp_le (B := B n) (m := k) (pt_mem _ m) hmk
    have h3 := sp_pos (B := B n) (hp n) m
    rw [norm_sub_rev] at h1
    refine ball_disjoint_ball ?_
    rw [dist_eq_norm]; linarith
  have hmass : ∀ n, ∃ G : ℂ → ℝ, MeasureTheory.IntegrableOn G (ball 0 ρ \ {0}) ∧
      ∫ x in ball 0 ρ \ {0}, G x ≤ ‖ω n‖ * ((1 : ℕ) * (2 * π * Real.log ‖(B n).mult‖)) ∧
      ∀ x ∈ ball (0 : ℂ) ρ \ {0}, ‖pfr (e n) (ω n) (fun i => ω n * (lam n * (B n).a i)) (GG (B n) (j n) x) * deriv (GG (B n) (j n)) x ^ 2 -
          pfr (e n) (ω n) (fun i => ω n * (lam n * (B n).a i)) x‖ +
        ‖pfr (e n) (ω n) (fun i => ω n * (lam n * (B n).a i)) x‖ -
        ‖pfr (e n) (ω n) (fun i => ω n * (lam n * (B n).a i)) (GG (B n) (j n) x) * deriv (GG (B n) (j n)) x ^ 2‖ ≤ G x := by
    intro n
    have h0b : (0 : ℂ) ∈ ball (0 : ℂ) ρ := mem_ball_self hρ
    have hG0 : GG (B n) (j n) 0 = 0 := by
      have := hG n 0
      rw [mul_zero, add_zero, iter_pt, zero_add, pt_p] at this
      have h2 : lam n * GG (B n) (j n) 0 = 0 := by linear_combination -this
      exact (mul_eq_zero.1 h2).resolve_left (hj n)
    refine defect_ret (B n) (hm0 n) (hμ1 n) (hd n) (isOpen_ball.sdiff isClosed_singleton) (pt (B n) 0) (hj n) (ω n)
      (hG n) ((hinj n).mono sdiff_subset) ?_ ?_
    · rintro x ⟨hx, hx0⟩ hr
      have hx0 : x ≠ 0 := hx0
      have h1 := ((hT n).bound 0 (p n) (by have := hp n; omega) le_rfl _ (hmem n x hx)).1
      rw [zero_add, show pt (B n) (p n) = pt (B n) 0 from pt_p _, hG] at h1
      have h2 : sp (B n) (p n) = sp (B n) 0 := by simp only [sp, pt_p]
      rw [h2] at h1
      have h3 : pt (B n) 0 + lam n * GG (B n) (j n) x = pt (B n) 0 := by
        by_contra hne
        have h4 := sp_le (B := B n) (m := 0) hr hne
        rw [mem_ball_iff_norm] at h1
        have := sp_pos (B := B n) (hp n) 0
        linarith
      have h5 : lam n * GG (B n) (j n) x = 0 := by linear_combination h3
      have h6 := (mul_eq_zero.1 h5).resolve_left (hj n)
      exact hx0 (hinj n hx h0b (by rw [h6, hG0]))
    · refine overlap_one (F := fun i => (f (c n))^[i] ∘ fun x => pt (B n) 0 + lam n * x)
        (fun i => ball (pt (B n) i) (sp (B n) i / 3)) ?_ ?_
      · rintro i hi1 hi _ ⟨x, hx, rfl⟩
        have := ((hT n).bound 0 i hi1 hi _ (hmem n x hx.1)).1
        rwa [zero_add] at this
      · intro a b ha1 ha hb1 hb hab
        refine hdj n a b fun h => hab ?_
        have h2 := (pt_eq_iff (B n)).1 h
        rcases eq_or_lt_of_le ha with h3 | h3 <;> rcases eq_or_lt_of_le hb with h4 | h4
        · omega
        · rw [h3, Nat.mod_self, Nat.mod_eq_of_lt h4] at h2; omega
        · rw [h4, Nat.mod_self, Nat.mod_eq_of_lt h3] at h2; omega
        · rwa [Nat.mod_eq_of_lt h3, Nat.mod_eq_of_lt h4] at h2
  choose Gm m1 m2 m3 using hmass
  -- along every ultrafilter
  have hdG : ∀ n, Differentiable ℂ (GG (B n) (j n)) := fun n => differentiable_GG (B n)
  have main : ∀ 𝒰 : Ultrafilter ℕ, (𝒰 : Filter ℕ) ≤ atTop → IdAt (𝒰 : Filter ℕ) (fun n => GG (B n) (j n)) 0 := by
    intro 𝒰 h𝒰
    obtain ⟨S, hS, hSc⟩ := ultra_locConv (𝒰 := 𝒰) fun n => range (e n)
    have h0S : (0 : ℂ) ∈ S := hSc.zero_mem hS fun n => ⟨0, he0 n⟩
    have hSs := hSc.sep (σ := 1) (by
      rintro n _ ⟨i, rfl⟩ _ ⟨k, rfl⟩ hik; exact hes n i k fun h => hik (by rw [h]))
    obtain ⟨N, q, L⟩ := exists_plim (𝒰 := 𝒰) (e := e) (w := ω) (a := fun n i => ω n * (lam n * (B n).a i)) (S := S)
      (σ := 1) (C := 2 * C₁) one_pos (by positivity) (fun n => 0) he0 hes hω1 hcn hS hSs hSc
    have hμn : Tendsto (fun n => (B n).mult) 𝒰 (𝓝 1) := hμ.mono_left h𝒰
    have hlog : Tendsto (fun n => Real.log ‖(B n).mult‖) 𝒰 (𝓝 0) := by
      have := (Real.continuousAt_log (by norm_num : ‖(1 : ℂ)‖ ≠ 0)).tendsto.comp hμn.norm
      simpa [Function.comp_def] using this
    have hlog1 : ∀ n, 0 ≤ (1 : ℕ) * (2 * π * Real.log ‖(B n).mult‖) := fun n => by
      have h1 := (m1 n); have h2 := m2 n
      by_contra hneg
      push Not at hneg
      have h3 : 0 ≤ ∫ x in ball 0 ρ \ {0}, Gm n x := by
        refine MeasureTheory.setIntegral_nonneg (isOpen_ball.sdiff isClosed_singleton).measurableSet fun x hx => ?_
        refine le_trans ?_ (m3 n x hx)
        have := norm_sub_norm_le (pfr (e n) (ω n) (fun i => ω n * (lam n * (B n).a i)) (GG (B n) (j n) x) * deriv (GG (B n) (j n)) x ^ 2)
          (pfr (e n) (ω n) (fun i => ω n * (lam n * (B n).a i)) x)
        linarith
      have h4 : 0 < ‖ω n‖ := by rw [hωn]; exact inv_pos.2 (hmx n)
      have := mul_neg_of_pos_of_neg h4 hneg
      linarith
    refine near_id L one_pos (fun n => 0) he0 h0S hS hSs ⟨1, one_pos, Eventually.of_forall hc0⟩
      (r := ρ) hρ (R := 1 / 3) (Eventually.of_forall fun n => ⟨(hdG n).differentiableOn, hGb n⟩)
      (Eventually.of_forall fun n => ?_) ?_ (G := Gm) (t := fun n => (1 : ℕ) * (2 * π * Real.log ‖(B n).mult‖))
      (Or.inl (Eventually.of_forall fun n => ⟨m1 n, (m2 n).trans (mul_le_of_le_one_left (hlog1 n) (hω1 n)), m3 n⟩)) ?_
    · have := hG n 0
      rw [mul_zero, add_zero, iter_pt, zero_add, pt_p] at this
      have h2 : lam n * GG (B n) (j n) 0 = 0 := by linear_combination -this
      exact (mul_eq_zero.1 h2).resolve_left (hj n)
    · refine hμn.congr fun n => ?_
      have h1 : HasDerivAt (fun x => pt (B n) 0 + lam n * x) (lam n) 0 := by
        simpa using ((hasDerivAt_id' (0 : ℂ)).const_mul (lam n)).const_add (pt (B n) 0)
      have h2 : HasDerivAt (f (c n))^[p n] (B n).mult (pt (B n) 0 + lam n * 0) := by
        rw [mul_zero, add_zero]; exact (B n).hasDerivAt_return _
      have h3 := h2.comp (0 : ℂ) h1
      have h4 : ((f (c n))^[p n] ∘ fun x => pt (B n) 0 + lam n * x) = fun x => pt (B n) 0 + lam n * GG (B n) (j n) x :=
        funext (hG n)
      rw [h4] at h3
      have h5 := h3.unique (((hdG n 0).hasDerivAt.const_mul (lam n)).const_add (pt (B n) 0))
      rw [mul_comm] at h5
      exact mul_left_cancel₀ (hj n) h5
    · simpa using (hlog.const_mul (2 * π)).const_mul (((1 : ℕ) : ℝ))
  refine ⟨ρ / 4, by positivity, fun ε hε => ?_⟩
  refine Filter.mem_iff_ultrafilter.2 fun 𝒰 h𝒰 => ?_
  have h1 := IdAt.spread hρ (Eventually.of_forall fun n => (hdG n).differentiableOn) (Eventually.of_forall hinj) (main 𝒰 h𝒰)
  filter_upwards [IdAt.compact (isCompact_closedBall (0 : ℂ) (ρ / 4))
    (fun x hx => h1 x (closedBall_subset_ball (by linarith) hx)) hε] with n hn x hx
  exact hn x (ball_subset_closedBall hx)

end stepB

end MLC.Ident
