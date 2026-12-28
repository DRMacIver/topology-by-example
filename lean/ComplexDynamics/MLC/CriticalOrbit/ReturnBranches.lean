/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.CriticalOrbit.Estimates

@[expose] public section

/-! # CriticalOrbit, Return Branches

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section

namespace MLC.Crit

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real Polynomial ENNReal
open MLC.Cusp (Uniformization Moduli orb spacing)

/-! ## 12. Proposition 5.2: `L → ∞` -/

/-- The conclusions of Proposition 2.6(a), (b) for one cycle, with `1/2 ≤ |μ| ≤ 2`. -/
structure Big (T : ℝ) (c : ℂ) (p : ℕ) (b : ℕ → ℂ) : Prop where
  cyc : Cusp.Cycle c p b
  two : 2 ≤ p
  r_pos : 0 < ‖b 0‖
  mu_le : ‖Cusp.mult p b‖ ≤ 2
  le_mu : 1 / 2 ≤ ‖Cusp.mult p b‖
  T_pos : 0 < T
  inj : InjOn (fun z => z ^ 2 + c)^[p - 1] (ball (b 1) (T * ‖b 0‖ ^ 2))
  near : ∀ l, l + 2 ≤ p → ∀ x ∈ ball (b 1) (T * ‖b 0‖ ^ 2),
    ‖(fun z => z ^ 2 + c)^[l] x - b (l + 1)‖ < spacing (orb p b) (b (l + 1)) / 3 ∧
    T * ‖b 0‖ ≤ ‖(fun z => z ^ 2 + c)^[l] x‖

/-- The units `l_i`, `1 ≤ i ≤ p`, with `l_p = l_0 = r`. -/
noncomputable def ell (c : ℂ) (p : ℕ) (b : ℕ → ℂ) (i : ℕ) : ℝ :=
  if i = p then ‖b 0‖ else ‖b 0‖ ^ 2 * ‖deriv (fun z => z ^ 2 + c)^[i - 1] (b 1)‖

/-- `g_i(v) = P^{i-1}(b_1 + r² v)`. -/
noncomputable def gg' (c : ℂ) (b : ℕ → ℂ) (i : ℕ) (v : ℂ) : ℂ :=
  (fun z => z ^ 2 + c)^[i - 1] (b 1 + (‖b 0‖ : ℂ) ^ 2 * v)

/-- `g_i'(0)`. -/
noncomputable def Dg (c : ℂ) (b : ℕ → ℂ) (i : ℕ) : ℂ :=
  (‖b 0‖ : ℂ) ^ 2 * deriv (fun z => z ^ 2 + c)^[i - 1] (b 1)

/-- The local inverse of a univalent function, by Koebe's quarter theorem. -/
lemma exists_inv {g : ℂ → ℂ} {a : ℂ} {R : ℝ} (hR : 0 < R) (hg : DifferentiableOn ℂ g (ball a R)) (hi : InjOn g (ball a R)) :
    ∃ h : ℂ → ℂ, DifferentiableOn ℂ h (ball (g a) (R * ‖deriv g a‖ / 4)) ∧ InjOn h (ball (g a) (R * ‖deriv g a‖ / 4)) ∧
      MapsTo h (ball (g a) (R * ‖deriv g a‖ / 4)) (ball a R) ∧ (∀ z ∈ ball (g a) (R * ‖deriv g a‖ / 4), g (h z) = z) ∧
      h (g a) = a := by
  have hq := Cusp.quarter' hR hg hi
  have ha : a ∈ ball a R := mem_ball_self hR
  have hd := Koebe.deriv_ne_zero_of_injOn isOpen_ball hg hi ha
  have hga : g a ∈ ball (g a) (R * ‖deriv g a‖ / 4) := mem_ball_self (by have := norm_pos_iff.2 hd; positivity)
  set h := Function.invFunOn g (ball a R)
  have h1 : ∀ z ∈ ball (g a) (R * ‖deriv g a‖ / 4), h z ∈ ball a R ∧ g (h z) = z := fun z hz =>
    ⟨Function.invFunOn_mem (hq hz), Function.invFunOn_eq (hq hz)⟩
  refine ⟨h, fun z hz => ?_, fun x hx y hy hxy => ?_, fun z hz => (h1 z hz).1, fun z hz => (h1 z hz).2,
    hi (h1 _ hga).1 ha (h1 _ hga).2⟩
  · obtain ⟨h2, h3⟩ := h1 z hz
    have hs := (hg.analyticAt (isOpen_ball.mem_nhds h2)).hasStrictDerivAt
    have hd' := Koebe.deriv_ne_zero_of_injOn isOpen_ball hg hi h2
    have h4 := hs.to_localInverse hd'
    have h5 := (hs.hasStrictFDerivAt_equiv hd').eventually_right_inverse
    rw [h3] at h4 h5
    have h6 : hs.localInverse g _ (h z) hd' z = h z := by
      have := (hs.hasStrictFDerivAt_equiv hd').eventually_left_inverse.self_of_nhds
      rwa [h3] at this
    have h7 : ∀ᶠ y in 𝓝 z, hs.localInverse g _ (h z) hd' y ∈ ball a R :=
      h4.hasDerivAt.continuousAt.eventually_mem (by rw [h6]; exact isOpen_ball.mem_nhds h2)
    refine (h4.hasDerivAt.congr_of_eventuallyEq ?_).differentiableAt.differentiableWithinAt
    filter_upwards [h5, h7, isOpen_ball.mem_nhds hz] with y h8 h9 h10
    exact hi (h1 y h10).1 h9 ((h1 y h10).2.trans h8.symm)
  · rw [← (h1 x hx).2, ← (h1 y hy).2, hxy]

/-- A branch of `P^{-k}` on `D(a₁, r₁)` with value `a₂` at `a₁` and values in `D(a₂, r₂)`. -/
def Brs (c : ℂ) (a₁ : ℂ) (r₁ : ℝ) (a₂ : ℂ) (r₂ : ℝ) (k : ℕ) : Prop :=
  ∃ G : ℂ → ℂ, DifferentiableOn ℂ G (ball a₁ r₁) ∧ (∀ z ∈ ball a₁ r₁, (fun z => z ^ 2 + c)^[k] (G z) = z) ∧ G a₁ = a₂ ∧
    InjOn G (ball a₁ r₁) ∧ MapsTo G (ball a₁ r₁) (ball a₂ r₂)

lemma Brs.comp {c a₁ a₂ a₃ : ℂ} {r₁ r₂ r₃ : ℝ} {k m : ℕ} (h : Brs c a₁ r₁ a₂ r₂ k) (h' : Brs c a₂ r₂ a₃ r₃ m) :
    Brs c a₁ r₁ a₃ r₃ (k + m) := by
  obtain ⟨G, g1, g2, g3, g4, g5⟩ := h
  obtain ⟨F, f1, f2, f3, f4, f5⟩ := h'
  refine ⟨F ∘ G, f1.comp g1 g5, fun z hz => ?_, by rw [Function.comp_apply, g3, f3], f4.comp g4 g5, f5.comp g5⟩
  rw [Function.iterate_add_apply, Function.comp_apply, f2 _ (g5 hz), g2 z hz]

lemma Brs.mono {c a₁ a₂ : ℂ} {r₁ r₂ r₁' r₂' : ℝ} {k : ℕ} (h : Brs c a₁ r₁ a₂ r₂ k) (h1 : r₁' ≤ r₁) (h2 : r₂ ≤ r₂') :
    Brs c a₁ r₁' a₂ r₂' k := by
  obtain ⟨G, g1, g2, g3, g4, g5⟩ := h
  have hs := ball_subset_ball (x := a₁) h1
  exact ⟨G, g1.mono hs, fun z hz => g2 z (hs hz), g3, g4.mono hs, (g5.mono_left hs).mono_right (ball_subset_ball h2)⟩

namespace Big
variable {T : ℝ} {c : ℂ} {p : ℕ} {b : ℕ → ℂ}

section
variable (H : Big T c p b)
include H

lemma maps {v : ℂ} (hv : v ∈ ball (0 : ℂ) T) : b 1 + (‖b 0‖ : ℂ) ^ 2 * v ∈ ball (b 1) (T * ‖b 0‖ ^ 2) := by
  have hr := H.r_pos
  rw [mem_ball, dist_eq_norm, add_sub_cancel_left, norm_mul, norm_pow, Complex.norm_real, norm_norm, mul_comm]
  have := mem_ball_zero_iff.1 hv
  gcongr

omit H in
lemma gd (i : ℕ) : Differentiable ℂ (gg' c b i) := fun v =>
  ((iter_deriv c (i - 1) _).differentiableAt).comp v (by fun_prop)

lemma gi {i : ℕ} (hi1 : 1 ≤ i) (hi : i ≤ p) : InjOn (gg' c b i) (ball 0 T) := by
  have hr := H.r_pos
  intro x hx y hy hxy
  have h1 := congrArg (fun z => z ^ 2 + c)^[p - i] hxy
  rw [gg', gg', ← Function.iterate_add_apply, ← Function.iterate_add_apply, show p - i + (i - 1) = p - 1 by omega] at h1
  have h2 := add_left_cancel (H.inj (H.maps hx) (H.maps hy) h1)
  exact mul_left_cancel₀ (by simpa using hr.ne') h2

lemma g0 {i : ℕ} (hi1 : 1 ≤ i) : gg' c b i 0 = b i := by
  rw [gg', mul_zero, add_zero, iter H.cyc]; congr 1; omega

omit H in
lemma gder (i : ℕ) : deriv (gg' c b i) 0 = Dg c b i := by
  have h1 : HasDerivAt (fun z => z ^ 2 + c)^[i - 1] (deriv (fun z => z ^ 2 + c)^[i - 1] (b 1)) (b 1 + (‖b 0‖ : ℂ) ^ 2 * 0) := by
    rw [mul_zero, add_zero]; exact (iter_deriv c (i - 1) (b 1)).differentiableAt.hasDerivAt
  have h2 := h1.comp (0 : ℂ) (((hasDerivAt_id' (0 : ℂ)).const_mul ((‖b 0‖ : ℂ) ^ 2)).const_add (b 1))
  rw [mul_one, mul_comm] at h2; exact h2.deriv

/-- `(P^{p-1})'(b_1) = μ / (2 b_0)`. -/
lemma Dg_p : 2 * b 0 * Dg c b p = Cusp.mult p b * (‖b 0‖ : ℂ) ^ 2 := by
  have h1 : deriv (fun z => z ^ 2 + c)^[p - 1] (b 1) = ∏ m ∈ Finset.range (p - 1), 2 * b (m + 1) := by
    rw [(iter_deriv c (p - 1) (b 1)).deriv]
    exact Finset.prod_congr rfl fun m _ => by rw [iter H.cyc, add_comm]
  obtain ⟨q, rfl⟩ : ∃ q, p = q + 1 := ⟨p - 1, by have := H.two; omega⟩
  rw [Dg, h1, Cusp.mult, Finset.prod_range_succ', Nat.add_sub_cancel]; ring

lemma norm_Dg_p : ‖Dg c b p‖ = ‖Cusp.mult p b‖ / 2 * ‖b 0‖ := by
  have hr := H.r_pos
  have h1 := congrArg norm H.Dg_p
  rw [norm_mul, norm_mul, norm_mul, norm_pow, Complex.norm_real, norm_norm, Complex.norm_ofNat] at h1
  field_simp at h1 ⊢; linarith

omit H in
lemma ell_lt {i : ℕ} (hi : i ≠ p) : ell c p b i = ‖Dg c b i‖ := by
  rw [ell, ite_eq_right hi, Dg, norm_mul, norm_pow, Complex.norm_real, norm_norm]

omit H in
lemma ell_p : ell c p b p = ‖b 0‖ := by rw [ell, ite_eq_left rfl]

lemma Dg_ne {i : ℕ} (hi1 : 1 ≤ i) (hi : i ≤ p) : Dg c b i ≠ 0 := by
  rw [← gder (c := c) (b := b)]
  exact Koebe.deriv_ne_zero_of_injOn isOpen_ball (gd (c := c) (b := b) i).differentiableOn (H.gi hi1 hi) (mem_ball_self H.T_pos)

lemma Dg_bound {i : ℕ} (hi : i ≤ p) : ell c p b i / 4 ≤ ‖Dg c b i‖ ∧ ‖Dg c b i‖ ≤ ell c p b i := by
  have hr := H.r_pos
  rcases hi.eq_or_lt with rfl | h
  · rw [ell_p (c := c) (b := b), H.norm_Dg_p]
    have := H.mu_le; have := H.le_mu
    constructor <;> nlinarith
  · rw [ell_lt (c := c) (b := b) h.ne]; constructor <;> linarith [norm_nonneg (Dg c b i)]

lemma ell_pos {i : ℕ} (hi1 : 1 ≤ i) (hi : i ≤ p) : 0 < ell c p b i :=
  (norm_pos_iff.2 (H.Dg_ne hi1 hi)).trans_le (H.Dg_bound hi).2

/-- The Koebe distortion theorem: `g_i` is nearly affine. -/
lemma taylor {i : ℕ} (hi1 : 1 ≤ i) (hi : i ≤ p) {v : ℂ} (hv : ‖v‖ < T / 2) :
    ‖gg' c b i v - b i - Dg c b i * v‖ ≤ 10 * ‖Dg c b i‖ * ‖v‖ ^ 2 / T := by
  have h1 := Near.near_affine (F := fun v => gg' c b i v - b i) H.T_pos ((gd (c := c) (b := b) i).sub_const _).differentiableOn
    (fun x hx y hy h => H.gi hi1 hi hx hy (sub_left_injective h)) (by simp only [H.g0 hi1, sub_self]) hv
  rwa [deriv_sub_const, gder (c := c) (b := b)] at h1

lemma quarter {i : ℕ} (hi1 : 1 ≤ i) (hi : i ≤ p) {R : ℝ} (hR : 0 < R) (hRT : R ≤ T) :
    ball (b i) (R * ‖Dg c b i‖ / 4) ⊆ gg' c b i '' ball 0 R := by
  have h1 := Cusp.quarter' hR (gd (c := c) (b := b) i).differentiableOn ((H.gi hi1 hi).mono (ball_subset_ball hRT))
  rwa [gder (c := c) (b := b), H.g0 hi1] at h1

/-- **(a)**. -/
theorem disjoint {S : ℝ} (hS : 1 ≤ S) (hST : 4 * S ≤ T) {i j : ℕ} (hi1 : 1 ≤ i) (hi : i ≤ p) (hj1 : 1 ≤ j) (hj : j ≤ p)
    (hij : i ≠ j) : Disjoint (ball (b i) (S * ell c p b i)) (ball (b j) (S * ell c p b j)) := by
  have hC := H.cyc
  have hr := H.r_pos
  have key : ∀ m, 1 ≤ m → m < p → ∀ x ∈ ball (b m) (S * ell c p b m), ‖x - b m‖ < spacing (orb p b) (b m) / 3 ∧ T * ‖b 0‖ ≤ ‖x‖ := by
    intro m hm1 hm x hx
    rw [ell_lt (c := c) (b := b) hm.ne, show S * ‖Dg c b m‖ = 4 * S * ‖Dg c b m‖ / 4 by ring] at hx
    obtain ⟨v, hv, rfl⟩ := H.quarter hm1 hm.le (by linarith) hST hx
    have h1 := H.near (m - 1) (by omega) _ (H.maps (ball_subset_ball hST hv))
    rwa [Nat.sub_add_cancel hm1] at h1
  have key' : ∀ m, 1 ≤ m → m < p → Disjoint (ball (b m) (S * ell c p b m)) (ball (b p) (S * ell c p b p)) := by
    intro m hm1 hm
    rw [Set.disjoint_left]
    intro x hx hx'
    have h1 := (key m hm1 hm x hx).2
    have hbp : b p = b 0 := by have := hC.per 0; rwa [zero_add] at this
    rw [ell_p (c := c) (b := b), hbp, mem_ball, dist_eq_norm] at hx'
    have h2 := norm_sub_norm_le x (b 0)
    nlinarith
  rcases hi.eq_or_lt with rfl | hi'
  · exact (key' j hj1 (lt_of_le_of_ne hj hij.symm)).symm
  rcases hj.eq_or_lt with rfl | hj'
  · exact key' i hi1 hi'
  rw [Set.disjoint_left]
  intro x hx hx'
  have h1 := (key i hi1 hi' x hx).1
  have h2 := (key j hj1 hj' x hx').1
  have hne : b i ≠ b j := fun h => hij (hC.inj hi' hj' h)
  have h3 := Cusp.spacing_le (E := (orb p b : Set ℂ)) (e := b i) (Cusp.mem_orb hC (i := j)) hne.symm
  have h4 := Cusp.spacing_le (E := (orb p b : Set ℂ)) (e := b j) (Cusp.mem_orb hC (i := i)) hne
  have h5 := norm_sub_le_norm_sub_add_norm_sub (b i) x (b j)
  rw [norm_sub_rev (b i) x] at h5
  rw [norm_sub_rev] at h3
  have := norm_pos_iff.2 (sub_ne_zero.2 hne)
  linarith

/-- **(b)**. -/
theorem crit_near (hT : 2 < T) {i : ℕ} (hi1 : 1 ≤ i) (hi : i ≤ p) :
    |‖zz c i - b i‖ - ‖Dg c b i‖| ≤ 10 / T * ‖Dg c b i‖ := by
  have hr := H.r_pos
  have hr' : (‖b 0‖ : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
  set w : ℂ := -(b 0) ^ 2 / (‖b 0‖ : ℂ) ^ 2 with hw
  have hw1 : ‖w‖ = 1 := by
    rw [hw, norm_div, norm_neg, norm_pow, norm_pow, Complex.norm_real, norm_norm, div_self (by positivity)]
  have h1 : gg' c b i w = zz c i := by
    have h2 : b 1 + (‖b 0‖ : ℂ) ^ 2 * w = c := by
      rw [show b 1 = b 0 ^ 2 + c from H.cyc.step 0, hw]; field_simp; ring
    rw [gg', h2, ← H_zero c hi1, add_zero]
  have h3 := H.taylor hi1 hi (v := w) (by rw [hw1]; linarith)
  rw [h1, hw1, one_pow, mul_one] at h3
  have h4 := abs_norm_sub_norm_le (zz c i - b i) (Dg c b i * w)
  rw [norm_mul, hw1, mul_one] at h4
  exact h4.trans (h3.trans (le_of_eq (by ring)))

/-- The return in terms of the `g_i`: `P^p(g_i(v)) = g_i(V)` with `r² V = 2 b_0 y + y²`, `y = g_p(v) - b_0`. -/
lemma return_eq {i : ℕ} (v : ℂ) : (fun z => z ^ 2 + c)^[p] (gg' c b i v) =
    gg' c b i ((2 * b 0 * (gg' c b p v - b 0) + (gg' c b p v - b 0) ^ 2) / (‖b 0‖ : ℂ) ^ 2) := by
  have hr' : (‖b 0‖ : ℂ) ≠ 0 := by exact_mod_cast H.r_pos.ne'
  have h1 : b 1 + (‖b 0‖ : ℂ) ^ 2 * ((2 * b 0 * (gg' c b p v - b 0) + (gg' c b p v - b 0) ^ 2) / (‖b 0‖ : ℂ) ^ 2) =
      gg' c b p v ^ 2 + c := by
    rw [show b 1 = b 0 ^ 2 + c from H.cyc.step 0]; field_simp; ring
  rw [gg', gg', h1, gg']
  have hp := H.two
  rw [← Function.iterate_succ_apply' (f := fun z => z ^ 2 + c), ← Function.iterate_add_apply, ← Function.iterate_add_apply]
  congr 1; omega

lemma return_zero (w : ℂ) : (fun z => z ^ 2 + c)^[p] (b 0 + w) = gg' c b p ((2 * b 0 * w + w ^ 2) / (‖b 0‖ : ℂ) ^ 2) := by
  have hr' : (‖b 0‖ : ℂ) ≠ 0 := by exact_mod_cast H.r_pos.ne'
  have h1 : b 1 + (‖b 0‖ : ℂ) ^ 2 * ((2 * b 0 * w + w ^ 2) / (‖b 0‖ : ℂ) ^ 2) = (b 0 + w) ^ 2 + c := by
    rw [show b 1 = b 0 ^ 2 + c from H.cyc.step 0]; field_simp; ring
  have hp := H.two
  rw [gg', h1, ← Function.iterate_succ_apply (f := fun z => z ^ 2 + c)]
  congr 1; omega

lemma branch_down {R : ℝ} (hR : 0 < R) (hRT : 20 * R ≤ T) {i j : ℕ} (hj1 : 1 ≤ j) (hji : j ≤ i) (hi : i ≤ p) :
    Brs c (b i) (R / 16 * ell c p b i) (b j) (2 * R * ell c p b j) (i - j) := by
  have hi1 := hj1.trans hji
  have hT := H.T_pos
  have hsub : ball (0 : ℂ) R ⊆ ball 0 T := ball_subset_ball (by linarith)
  obtain ⟨h, h1, h2, h3, h4, h5⟩ := exists_inv hR (gd (c := c) (b := b) i).differentiableOn ((H.gi hi1 hi).mono hsub)
  rw [gder (c := c) (b := b), H.g0 hi1] at h1 h2 h3 h4
  rw [H.g0 hi1] at h5
  have h6 : Brs c (b i) (R * ‖Dg c b i‖ / 4) (b j) (2 * R * ell c p b j) (i - j) := by
    refine ⟨fun z => gg' c b j (h z), (gd (c := c) (b := b) j).comp_differentiableOn h1, fun z hz => ?_, by simp only [h5, H.g0 hj1],
      fun x hx y hy hxy => h2 hx hy (H.gi hj1 (hji.trans hi) (hsub (h3 hx)) (hsub (h3 hy)) hxy), fun z hz => ?_⟩
    · have h7 := h4 z hz
      change (fun z => z ^ 2 + c)^[i - j] (gg' c b j (h z)) = z
      conv_rhs => rw [← h7]
      rw [gg', gg', ← Function.iterate_add_apply]; congr 2; omega
    · have h7 := mem_ball_zero_iff.1 (h3 hz)
      have h8 := H.taylor hj1 (hji.trans hi) (v := h z) (by linarith)
      have h9 := (H.Dg_bound (hji.trans hi)).2
      have h10 := norm_pos_iff.2 (H.Dg_ne hj1 (hji.trans hi))
      rw [mem_ball, dist_eq_norm]
      have h11 : ‖gg' c b j (h z) - b j‖ ≤ ‖gg' c b j (h z) - b j - Dg c b j * h z‖ + ‖Dg c b j * h z‖ := by
        have := norm_add_le (gg' c b j (h z) - b j - Dg c b j * h z) (Dg c b j * h z)
        rwa [sub_add_cancel] at this
      have h12 : 10 * ‖Dg c b j‖ * ‖h z‖ ^ 2 / T ≤ ‖Dg c b j‖ * (R / 2) := by
        rw [div_le_iff₀ hT]
        calc _ ≤ 10 * ‖Dg c b j‖ * R ^ 2 := by gcongr
          _ = ‖Dg c b j‖ * (R / 2) * (20 * R) := by ring
          _ ≤ _ := by gcongr
      rw [norm_mul] at h11
      have h13 : ‖Dg c b j‖ * ‖h z‖ ≤ ‖Dg c b j‖ * R := by gcongr
      nlinarith
  refine h6.mono ?_ le_rfl
  have := (H.Dg_bound hi).1
  nlinarith

lemma branch_b0 {R : ℝ} (hR : 0 < R) (hR1 : R ≤ 1) : Brs c (b 1) (R / 2 * ell c p b 1) (b p) (R * ell c p b p) 1 := by
  have hr := H.r_pos
  have hbp : b p = b 0 := by have := H.cyc.per 0; rwa [zero_add] at this
  have hinj : InjOn (fun z => z ^ 2 + c) (ball (b 0) (R * ‖b 0‖)) := by
    intro x hx y hy hxy
    rcases sq_eq_sq_iff_eq_or_eq_neg.1 (add_right_cancel hxy) with h | h
    · exact h
    · exfalso
      rw [mem_ball, dist_eq_norm] at hx hy
      have h1 := norm_sub_le (x - b 0) (-(y - b 0))
      rw [show x - b 0 - -(y - b 0) = -(2 * b 0) by rw [h]; ring, norm_neg, norm_neg, norm_mul, Complex.norm_ofNat] at h1
      nlinarith
  obtain ⟨h, h1, h2, h3, h4, h5⟩ := exists_inv (by positivity : 0 < R * ‖b 0‖) (by fun_prop) hinj
  have hd : deriv (fun z => z ^ 2 + c) (b 0) = 2 * b 0 := by
    simp
  have he : R * ‖b 0‖ * ‖deriv (fun z => z ^ 2 + c) (b 0)‖ / 4 = R / 2 * ell c p b 1 := by
    have : deriv (fun z => z ^ 2 + c)^[1 - 1] (b 1) = 1 := by
      simp
    rw [hd, ell, ite_eq_right (by have := H.two; omega), this, norm_mul, Complex.norm_ofNat, norm_one]; ring
  have hb1 : (b 0) ^ 2 + c = b 1 := (H.cyc.step 0).symm
  simp only [he, hb1] at h1 h2 h3 h4 h5
  rw [hbp, ell_p (c := c) (b := b)]
  exact ⟨h, h1, h4, h5, h2, h3⟩

/-- **(d)**, with `ρ = 1/2048`. -/
theorem branch (hT : 20 ≤ T) {i : ℕ} (hi1 : 1 ≤ i) (hi : i ≤ p) {k : ℕ} (hk : k ≤ p) :
    ∃ j, 1 ≤ j ∧ j ≤ p ∧ (j + k = i ∨ j + k = i + p) ∧
      Brs c (b i) (1 / 2048 * ell c p b i) (b j) (ell c p b j) k := by
  have hp := H.two
  have hbp : b p = b 0 := by have := H.cyc.per 0; rwa [zero_add] at this
  have h1 : ∀ j, 1 ≤ j → j ≤ i → Brs c (b i) (1 / 2048 * ell c p b i) (b j) (1 / 64 * ell c p b j) (i - j) := fun j hj1 hj => by
    have := H.branch_down (R := 1 / 128) (by norm_num) (by linarith) hj1 hj hi
    convert this using 2 <;> norm_num
  rcases lt_trichotomy k i with h | h | h
  · refine ⟨i - k, by omega, by omega, Or.inl (by omega), ?_⟩
    have h2 := h1 (i - k) (by omega) (by omega)
    rw [show i - (i - k) = k by omega] at h2
    exact h2.mono le_rfl (by have := H.ell_pos (i := i - k) (by omega) (by omega); linarith)
  · have h2 := H.branch_b0 (R := 1 / 32) (by norm_num) (by norm_num)
    have h3 := (h1 1 le_rfl hi1).comp (h2.mono (r₁' := 1 / 64 * ell c p b 1) (by norm_num) le_rfl)
    refine ⟨p, by omega, le_rfl, Or.inr (by omega), ?_⟩
    rw [show i - 1 + 1 = k by omega] at h3
    exact h3.mono le_rfl (by have := H.ell_pos (i := p) (by omega) le_rfl; linarith)
  · have h2 := H.branch_b0 (R := 1 / 32) (by norm_num) (by norm_num)
    have h3 := (h1 1 le_rfl hi1).comp (h2.mono (r₁' := 1 / 64 * ell c p b 1) (by norm_num) le_rfl)
    have h4 := H.branch_down (R := 1 / 2) (by norm_num) (by linarith) (i := p) (j := i + p - k) (by omega) (by omega) le_rfl
    have h5 := h3.comp (h4.mono (r₁' := 1 / 32 * ell c p b p) (by norm_num) le_rfl)
    refine ⟨i + p - k, by omega, by omega, Or.inr (by omega), ?_⟩
    rw [show i - 1 + 1 + (p - (i + p - k)) = k by omega] at h5
    exact h5.mono le_rfl (by linarith)

end
end Big

end MLC.Crit

end
