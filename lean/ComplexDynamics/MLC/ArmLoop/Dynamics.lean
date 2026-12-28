/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.ArmLoop.Loops

@[expose] public section

/-! # ArmLoop, Dynamics

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section PartH

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ComplexConjugate ENNReal

namespace MLC.ArmLoop
open MLC.Cusp MLC.Center

/-- `f z = z² + c` -/
noncomputable def f (c z : ℂ) : ℂ := z ^ 2 + c

/-- The center `c = c_H`: the cycle `W`, the internal coordinates and the based disk at the vertex `α` of `D₁`. `C` bounds the constants
of the results of Sections 5 and 6 that are used. `β i` is the inverse of the internal coordinate `b_i`, extended to the closed disk;
`α = β 1 1`; `pr` is the based disk at `α`. -/
structure Dyn (C : ℝ) where
  /-- the based disks of Section 6, with their inverse lifts -/
  D : Data C
  c : ℂ
  w : ℤ → ℂ
  w_one : w 1 = c
  w_succ : ∀ i, w (i + 1) = f c (w i)
  /-- the cycle has exact period `n` -/
  w_eq : ∀ i j, w i = w j ↔ ((D.k * D.nm : ℕ) : ℤ) ∣ i - j
  β : ℤ → ℂ → ℂ
  /-- ACCEPTED (Riemann, Carathéodory; [Mil00b, Lemma 4.6]): `b_i` extends to a homeomorphism of the closed basin -/
  β_cont : ∀ i, ContinuousOn (β i) (closedBall 0 1)
  β_inj : ∀ i, InjOn (β i) (closedBall 0 1)
  β_diff : ∀ i, DifferentiableOn ℂ (β i) (ball 0 1)
  β_zero : ∀ i, β i 0 = w i
  /-- ACCEPTED (Böttcher; [Jas26b, Lemma 5.1(a)] at the center): `b_i ∘ F = b_i²`, `F = fⁿ` -/
  β_F : ∀ i, ∀ b : ℂ, ‖b‖ ≤ 1 → (f c)^[D.k * D.nm] (β i b) = β i (b ^ 2)
  /-- ACCEPTED (Fatou): the closed basin `D_i` contains no other point of `W` -/
  β_w : ∀ i, ∀ b : ℂ, ‖b‖ ≤ 1 → b ≠ 0 → β i b ∉ range w
  pr : ℂ → ℂ
  /-- ACCEPTED (uniformization) -/
  pr_univ : Univ (range w)ᶜ pr
  pr_zero : pr 0 = β 1 1
  /-- `D.R 1` is the inverse lift of `F` (Section 6.1) -/
  pr_R : ∀ u : ℂ, ‖u‖ < 1 → (f c)^[D.k * D.nm] (pr (D.R 1 u)) = pr u
  /-- `D.arm 1` is the lift from `0` of the arm of `D₁`, parametrized by `b₁ = e^{-2πs}` (Lemma 6.9) -/
  pr_arm : ∀ s : ℝ, 0 < s → pr (D.arm 1 s) = β 1 (Real.exp (-(2 * π * s)) : ℝ)
  arm_zero : Tendsto (D.arm 1) (𝓝[>] 0) (𝓝 0)
  /-- NEW, [Jas26b, Lemma 6.9(d)]: the injectivity radius of `X` is at least `1 / C` at the points of the arm of `D₁` with `1/2 ≤ b₁ ≤ 1`
  and at all points with `|b₁| = 1/2` -/
  inj_arm : ∀ b ∈ S₀, Inj (range w)ᶜ (β 1 b) (1 / C)
  /-- NEW, [Jas26b, Lemma 6.1(a)]: `D(w_i, σ_i / C) ⊂ {|b_i| < 1/2}`, `σ_i` the distance of `w_i` to the other points of `W` -/
  disk : ∀ i, ball (w i) (spacing (range w) (w i) / C) ⊆ β i '' ball 0 (1 / 2)

namespace Dyn
variable {C : ℝ} (G : Dyn C)

/-- `n = k n₋` -/
abbrev n : ℕ := G.D.k * G.D.nm
/-- `W` -/
abbrev W : Set ℂ := range G.w
/-- the return `F = fⁿ` -/
noncomputable def F : ℂ → ℂ := (f G.c)^[G.n]
/-- `Δ_i = D(w_i, ε_Δ σ_i)` of Section 11.4, `ε_Δ = 1 / C` -/
noncomputable def Δ (i : ℤ) : Set ℂ := ball (G.w i) (spacing G.W (G.w i) / C)

lemma n_pos : 0 < G.n := Nat.mul_pos (by have := G.D.two_le; omega) G.D.nm_pos
lemma two_le_n : 2 ≤ G.n := le_trans G.D.two_le (Nat.le_mul_of_pos_right _ G.D.nm_pos)

lemma W_finite : G.W.Finite := by
  have hn : (0 : ℤ) < (G.n : ℤ) := by exact_mod_cast G.n_pos
  refine ((finite_Ico (0 : ℤ) G.n).image G.w).subset ?_
  rintro _ ⟨i, rfl⟩
  refine ⟨i % G.n, ⟨Int.emod_nonneg _ hn.ne', Int.emod_lt_of_pos _ hn⟩, ?_⟩
  rw [G.w_eq]
  exact ⟨-(i / G.n), by have := Int.emod_add_mul_ediv i G.n; push_cast at this ⊢; linarith⟩

lemma W_nontrivial : G.W.Nontrivial := by
  refine ⟨G.w 0, ⟨0, rfl⟩, G.w 1, ⟨1, rfl⟩, fun h => ?_⟩
  have h1 := (G.w_eq 0 1).1 h
  have h2 := Int.le_of_dvd one_pos (by simpa using h1 : ((G.D.k * G.D.nm : ℕ) : ℤ) ∣ 1)
  have := G.two_le_n
  have h3 : ((2 : ℕ) : ℤ) ≤ ((G.D.k * G.D.nm : ℕ) : ℤ) := by exact_mod_cast this
  push_cast at h3 h2; linarith

lemma iter_w (m : ℕ) (i : ℤ) : (f G.c)^[m] (G.w i) = G.w (i + m) := by
  induction m with
  | zero => simp
  | succ m ih => rw [Function.iterate_succ_apply', ih, ← G.w_succ]; congr 1; push_cast; ring

/-- `W_m = f^{-m}(W)`, so that `X_m = ℂ \ W_m` -/
def Wm (m : ℕ) : Set ℂ := {z | (f G.c)^[m] z ∈ G.W}

lemma Wm_succ (m : ℕ) : G.Wm (m + 1) = pre G.c (G.Wm m) := by
  ext z; simp only [Wm, mem_ofPred_eq, Function.iterate_succ_apply]; rfl

lemma Wm_finite (m : ℕ) : (G.Wm m).Finite := by
  induction m with
  | zero => exact G.W_finite
  | succ m ih => rw [G.Wm_succ]; exact pre_finite _ ih

lemma W_sub (m : ℕ) : G.W ⊆ G.Wm m := by
  rintro _ ⟨i, rfl⟩; exact ⟨i + m, (G.iter_w m i).symm⟩

lemma Wm_nontrivial (m : ℕ) : (G.Wm m).Nontrivial := G.W_nontrivial.mono (G.W_sub m)

/-- `f^m` as a polynomial -/
noncomputable def Q (m : ℕ) : Polynomial ℂ := (fun p => p ^ 2 + Polynomial.C G.c)^[m] Polynomial.X

lemma Q_eval (m : ℕ) (z : ℂ) : (G.Q m).eval z = (f G.c)^[m] z := by
  induction m with
  | zero => simp [Q]
  | succ m ih =>
    rw [Q, Function.iterate_succ_apply', Function.iterate_succ_apply', ← ih, Q, f]
    simp

lemma univ_Q (m : ℕ) {P : ℂ → ℂ} (hP : Univ (G.Wm m)ᶜ P) : Univ G.Wᶜ fun z => (G.Q m).eval (P z) := by
  induction m generalizing P with
  | zero =>
    have e : G.Wm 0 = G.W := rfl
    rw [e] at hP; simpa [Q] using hP
  | succ m ih =>
    rw [G.Wm_succ] at hP
    have h1 := ih (univ_sq (G.W_sub m ⟨1, G.w_one⟩) hP)
    refine (congrArg (Univ G.Wᶜ) (funext fun z => ?_)).mp h1
    rw [Q_eval, Q_eval, Function.iterate_succ_apply]; rfl

lemma F_iter (h : ℕ) (i : ℤ) {b : ℂ} (hb : ‖b‖ ≤ 1) : (f G.c)^[h * G.n] (G.β i b) = G.β i (b ^ 2 ^ h) := by
  induction h with
  | zero => simp
  | succ h ih =>
    rw [Nat.succ_mul, add_comm, Function.iterate_add_apply, ih, G.β_F i _ (by rw [norm_pow]; exact pow_le_one₀ (norm_nonneg _) hb),
      ← pow_mul, ← pow_succ]

lemma w_zero : G.w 0 = 0 := by
  have := G.w_succ 0
  rw [zero_add, G.w_one, f] at this
  exact pow_eq_zero_iff two_ne_zero |>.1 (by linear_combination -this)

lemma Q_step (i : ℤ) (m : ℕ) : G.Q (m + 1) - Polynomial.C (G.w (i + (m + 1 : ℕ))) =
    (G.Q m - Polynomial.C (G.w (i + m))) * (G.Q m + Polynomial.C (G.w (i + m))) := by
  have h : G.w (i + (m + 1 : ℕ)) = G.w (i + m) ^ 2 + G.c := by
    have := G.w_succ (i + m)
    rw [f] at this; rw [← this]; congr 1; push_cast; ring
  rw [h, Q, Function.iterate_succ_apply', ← Q]; simp only [map_add, map_pow]; ring

lemma mult_mono {i : ℤ} {a : Polynomial ℂ} {m : ℕ} (hd : a ∣ G.Q m - Polynomial.C (G.w (i + m))) (j : ℕ) :
    a ∣ G.Q (m + j) - Polynomial.C (G.w (i + (m + j : ℕ))) := by
  induction j with
  | zero => simpa using hd
  | succ j ih => rw [← add_assoc, Q_step]; exact ih.mul_right _

lemma exists_phase {n : ℕ} (hn : 0 < n) (a : ℤ) : ∃ j : ℕ, j < n ∧ (n : ℤ) ∣ a + j := by
  have hn' : (0 : ℤ) < n := by exact_mod_cast hn
  have h1 := Int.emod_nonneg (-a) hn'.ne'
  refine ⟨((-a) % n).toNat, (Int.toNat_lt h1).2 (Int.emod_lt_of_pos _ hn'), -((-a) / n), ?_⟩
  have h2 := Int.emod_add_mul_ediv (-a) n
  rw [Int.toNat_of_nonneg h1]; linarith

lemma mult_double {i : ℤ} {a : Polynomial ℂ} {m : ℕ} (hd : a ∣ G.Q m - Polynomial.C (G.w (i + m))) :
    a * a ∣ G.Q (m + G.n) - Polynomial.C (G.w (i + (m + G.n : ℕ))) := by
  obtain ⟨j, hj, hj'⟩ := exists_phase G.n_pos (i + m)
  have h1 := G.mult_mono hd j
  have hw : G.w (i + (m + j : ℕ)) = 0 := by
    rw [← G.w_zero, G.w_eq, sub_zero]; push_cast at hj' ⊢; rwa [← add_assoc]
  have h2 : a * a ∣ G.Q (m + j + 1) - Polynomial.C (G.w (i + (m + j + 1 : ℕ))) := by
    rw [Q_step, hw, map_zero, sub_zero, add_zero]
    rw [hw, map_zero, sub_zero] at h1
    exact mul_dvd_mul h1 h1
  have h3 := G.mult_mono h2 (G.n - (j + 1))
  have e : m + j + 1 + (G.n - (j + 1)) = m + G.n := by omega
  rw [e] at h3; exact h3

/-- `F^h` has local degree at least `2^h` at the points of `W` -/
lemma mult (h : ℕ) (i : ℤ) : (Polynomial.X - Polynomial.C (G.w i)) ^ 2 ^ h ∣ G.Q (h * G.n) - Polynomial.C (G.w i) := by
  have key : ∀ h : ℕ, (Polynomial.X - Polynomial.C (G.w i)) ^ 2 ^ h ∣ G.Q (h * G.n) - Polynomial.C (G.w (i + (h * G.n : ℕ))) := by
    intro h
    induction h with
    | zero => simp [Q]
    | succ h ih => rw [pow_succ, mul_comm (2 ^ h) 2, two_mul, pow_add, Nat.succ_mul]; exact G.mult_double ih
  have hw : G.w (i + (h * G.n : ℕ)) = G.w i := by rw [G.w_eq]; exact ⟨h, by push_cast; ring⟩
  have := key h
  rw [hw] at this; exact this

lemma Sh_mem {h : ℕ} {b : ℂ} (hb : b ∈ Sh (2 ^ h)) : G.β 1 b ∈ (G.Wm (h * G.n))ᶜ := fun hm => by
  have h1 := Sh_norm (by positivity) hb
  rw [Wm, mem_ofPred_eq, G.F_iter h 1 h1.1] at hm
  exact G.β_w 1 _ (by rw [norm_pow]; exact pow_le_one₀ (norm_nonneg _) h1.1) (pow_ne_zero _ h1.2) hm

/-- The hypotheses of the winding argument hold. -/
lemma windData (h : ℕ) {i : ℤ} (hi : ¬ ((G.D.k * G.D.nm : ℕ) : ℤ) ∣ i - 1) :
    WindData G.Wᶜ (G.Wm (h * G.n))ᶜ (G.Q (h * G.n)) (G.β 1) (2 ^ h) (G.w i) := by
  have hgw : ∀ b : ℂ, ‖b‖ ≤ 1 → G.β 1 b ≠ G.w i := fun b hb he => by
    rcases eq_or_ne b 0 with h0 | h0
    · rw [h0, G.β_zero] at he; exact hi ((G.w_eq i 1).1 he.symm)
    · exact G.β_w 1 b hb h0 ⟨i, he.symm⟩
  have hne : G.Q (h * G.n) - Polynomial.C (G.w i) ≠ 0 := fun h0 => by
    have h1 := congrArg (Polynomial.eval (G.β 1 0)) h0
    rw [Polynomial.eval_sub, Q_eval, G.F_iter h 1 (by simp), Polynomial.eval_C, Polynomial.eval_zero, zero_pow (by positivity)] at h1
    exact hgw 0 (by simp) (sub_eq_zero.1 h1)
  refine ⟨(G.Wm_finite _).isClosed.isOpen_compl, (isPathConnected_compl (G.Wm_finite _)).isConnected.isPreconnected, fun P hP => G.univ_Q _ hP,
    by positivity, G.β_cont 1, G.β_inj 1, G.β_diff 1, fun b hb => by rw [Q_eval, G.F_iter h 1 hb], hgw, fun b hb => G.Sh_mem hb,
    fun hm => hm ⟨i, rfl⟩, hne, ?_⟩
  exact (Polynomial.le_rootMultiplicity_iff hne).2 (G.mult h i)

end Dyn
end MLC.ArmLoop

end PartH

section PartI

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ComplexConjugate ENNReal

namespace MLC.ArmLoop
open MLC.Cusp MLC.Center

/-- `log 2 / (2π)`, the parameter of the point `x₀` of the arm -/
noncomputable def s₀ : ℝ := Real.log 2 / (2 * π)

lemma s₀_pos : 0 < s₀ := div_pos (Real.log_pos (by norm_num)) (by positivity)

lemma vel_int {C : ℝ} (D : Data C) {a b : ℝ} (ha : 0 < a) (hab : a ≤ b) : IntervalIntegrable (D.vel 1) volume a b :=
  ((D.vel_cont 1).mono fun s hs => by rw [uIcc_of_le hab] at hs; exact mem_Ioi.2 (ha.trans_le hs.1)).intervalIntegrable

/-- Lemma 6.9(c), for all parts of the arm outside modulus `1/2` -/
lemma arm_int {C : ℝ} (hC : 1 ≤ C) : ∃ K : ℝ, 1 ≤ K ∧ ∀ (D : Data C) (s s' : ℝ), 0 < s → s ≤ s' → s' ≤ s₀ →
    ∫ t in s..s', D.vel 1 t ≤ K * Real.log (10 * D.k) := by
  obtain ⟨K, hK, h⟩ := Data.lemma_6_9c hC
  refine ⟨K, hK, fun D s s' hs hss hs' => ?_⟩
  obtain ⟨J, hJ⟩ := exists_pow_lt_of_lt_one (show 0 < s / s₀ from div_pos hs s₀_pos) (show (1 / 2 : ℝ) < 1 by norm_num)
  have h1 : s₀ / 2 ^ J ≤ s := by
    rw [lt_div_iff₀ s₀_pos, one_div, inv_pow] at hJ
    rw [div_eq_inv_mul]; exact hJ.le
  have h0 : 0 < s₀ / 2 ^ J := by have := s₀_pos; positivity
  refine le_trans ?_ (h D 1 J)
  refine intervalIntegral.integral_mono_interval h1 hss hs' ?_ (vel_int D h0 (h1.trans (hss.trans hs')))
  refine (ae_restrict_iff' measurableSet_Ioc).2 (Eventually.of_forall fun t ht => D.vel_nonneg 1 (h0.trans ht.1))

/-- the change of a function along the arm, by the hyperbolic size of its derivative -/
lemma along_arm {C : ℝ} (D : Data C) {Φ Φ' : ℂ → ℂ} {c a b : ℝ} (ha : 0 < a) (hab : a ≤ b)
    (hΦ : ∀ t ∈ Icc a b, HasDerivAt Φ (Φ' (D.arm 1 t)) (D.arm 1 t))
    (hb : ∀ t ∈ Icc a b, ‖Φ' (D.arm 1 t)‖ ≤ c * (2 / (1 - ‖D.arm 1 t‖ ^ 2))) :
    ‖Φ (D.arm 1 b) - Φ (D.arm 1 a)‖ ≤ c * ∫ t in a..b, D.vel 1 t := by
  have hd : ∀ t ∈ Icc a b, HasDerivAt (fun t => Φ (D.arm 1 t) - Φ (D.arm 1 a)) (Φ' (D.arm 1 t) * deriv (D.arm 1) t) t := fun t ht =>
    ((hΦ t ht).comp t (D.arm_deriv 1 (ha.trans_le ht.1)).differentiableAt.hasDerivAt).sub_const _
  have hI : ∀ t ∈ Icc a b, HasDerivAt (fun x => c * ∫ t in a..x, D.vel 1 t) (c * D.vel 1 t) t := fun t ht => by
    have ht0 : 0 < t := ha.trans_le ht.1
    refine (intervalIntegral.integral_hasDerivAt_right (vel_int D ha ht.1) ?_ ((D.vel_cont 1).continuousAt (Ioi_mem_nhds ht0))).const_mul c
    exact ((D.vel_cont 1).stronglyMeasurableAtFilter isOpen_Ioi t ht0)
  exact image_norm_le_of_norm_deriv_right_le_deriv_boundary' (f := fun t => Φ (D.arm 1 t) - Φ (D.arm 1 a)) (a := a) (b := b)
    (fun t ht => (hd t ht).continuousAt.continuousWithinAt) (fun t ht => (hd t (Ico_subset_Icc_self ht)).hasDerivWithinAt)
    (by simp) (fun t ht => (hI t ht).continuousAt.continuousWithinAt) (fun t ht => (hI t (Ico_subset_Icc_self ht)).hasDerivWithinAt)
    (fun t ht => by
      have h1 := hb t (Ico_subset_Icc_self ht)
      rw [norm_mul]
      calc _ ≤ c * (2 / (1 - ‖D.arm 1 t‖ ^ 2)) * ‖deriv (D.arm 1) t‖ := by gcongr
        _ = _ := by rw [Data.vel]; ring) (right_mem_Icc.2 hab)

/-- Schwarz–Pick for the derivative, at any point -/
lemma norm_deriv_pick {F : ℂ → ℂ} (hF : DifferentiableOn ℂ F (ball 0 1)) (hm : MapsTo F (ball 0 1) (ball 0 1)) {z : ℂ} (hz : ‖z‖ < 1) :
    ‖deriv F z‖ / (1 - ‖F z‖ ^ 2) ≤ 1 / (1 - ‖z‖ ^ 2) := by
  have h1 := norm_deriv_le_pick (F := fun x => F (mob z x)) (hF.comp (differentiableOn_mob hz) (mapsTo_mob hz)) (hm.comp (mapsTo_mob hz))
  have h2 : HasDerivAt (fun x => F (mob z x)) (deriv F z * ((1 - ‖z‖ ^ 2 : ℝ) : ℂ)) 0 :=
    HasDerivAt.comp_of_eq (h₂ := F) (h := mob z) 0 (hF.differentiableAt (isOpen_ball.mem_nhds (mem_ball1.2 hz))).hasDerivAt (hasDerivAt_mob z)
      (mob_zero z).symm
  have hp := Pick.pos hz
  rw [h2.deriv, norm_mul, norm_real, Real.norm_of_nonneg hp.le, mob_zero] at h1
  have hp' := Pick.pos (mem_ball1.1 (hm (mem_ball1.2 hz)))
  rw [div_le_div_iff₀ hp' hp, one_mul]; exact h1

/-- the distance is at most the length of the arm -/
lemma dd_arm {C : ℝ} (D : Data C) {a b : ℝ} (ha : 0 < a) (hab : a ≤ b) : dd (D.arm 1 a) (D.arm 1 b) ≤ ∫ t in a..b, D.vel 1 t := by
  set p := D.arm 1 a with hp
  have hp1 : ‖p‖ < 1 := D.arm_lt 1 ha
  have hnp : ‖-p‖ < 1 := by simpa using hp1
  set q := mob (-p) (D.arm 1 b) with hq
  have hq1 : ‖q‖ < 1 := mob_neg_lt hp1 (D.arm_lt 1 (ha.trans_le hab))
  obtain ⟨ζ, hζ, hζq⟩ : ∃ ζ : ℂ, ‖ζ‖ = 1 ∧ ζ * q = ‖q‖ := by
    by_cases h0 : q = 0
    · exact ⟨1, by simp, by simp [h0]⟩
    · refine ⟨conj q / ‖q‖, ?_, ?_⟩
      · rw [norm_div, RCLike.norm_conj, norm_real, norm_norm, div_self (norm_ne_zero_iff.2 h0)]
      · have hn : (‖q‖ : ℂ) ≠ 0 := by exact_mod_cast norm_ne_zero_iff.2 h0
        rw [div_mul_eq_mul_div, conj_mul', div_eq_iff hn]; ring
  -- the hyperbolic coordinate along the diameter
  set m : ℂ → ℂ := fun z => ζ * mob (-p) z with hm
  have hmn : ∀ z : ℂ, ‖z‖ < 1 → ‖m z‖ < 1 := fun z hz => by rw [hm]; simp only; rw [norm_mul, hζ, one_mul]; exact norm_mob_lt hnp hz
  have hmd : DifferentiableOn ℂ m (ball 0 1) := (differentiableOn_mob hnp).const_mul ζ
  have hs : ∀ z : ℂ, ‖z‖ < 1 → 1 + z ∈ slitPlane ∧ 1 - z ∈ slitPlane := fun z hz => by
    have h1 := (abs_le.1 (abs_re_le_norm z))
    exact ⟨Or.inl (by rw [add_re, one_re]; linarith), Or.inl (by rw [sub_re, one_re]; linarith)⟩
  set ψ : ℂ → ℂ := fun z => log (1 + z) - log (1 - z) with hψ
  have hψd : ∀ z : ℂ, ‖z‖ < 1 → HasDerivAt ψ (2 / (1 - z ^ 2)) z := fun z hz => by
    obtain ⟨h1, h2⟩ := hs z hz
    have h3 := ((hasDerivAt_id' z).const_add 1).clog h1
    have h4 := ((hasDerivAt_id' z).const_sub 1).clog h2
    refine (h3.sub h4).congr_deriv ?_
    have k1 := slitPlane_ne_zero h1
    have k2 := slitPlane_ne_zero h2
    have k3 : 1 - z ^ 2 ≠ 0 := by rw [show 1 - z ^ 2 = (1 + z) * (1 - z) by ring]; exact mul_ne_zero k1 k2
    field_simp; ring
  have hmain := along_arm D (Φ := fun z => ψ (m z)) (Φ' := fun z => 2 / (1 - m z ^ 2) * deriv m z) (c := 1) ha hab
    (fun t ht => by
      have hz := D.arm_lt 1 (ha.trans_le ht.1)
      exact HasDerivAt.comp (h₂ := ψ) _ (hψd _ (hmn _ hz)) (hmd.differentiableAt (isOpen_ball.mem_nhds (mem_ball1.2 hz))).hasDerivAt)
    (fun t ht => by
      set z := D.arm 1 t
      have hz : ‖z‖ < 1 := D.arm_lt 1 (ha.trans_le ht.1)
      have h1 := norm_deriv_pick hmd (fun x hx => mem_ball1.2 (hmn x (mem_ball1.1 hx))) hz
      have h2 := Pick.pos (hmn z hz)
      have h3 : 1 - ‖m z‖ ^ 2 ≤ ‖1 - m z ^ 2‖ := by
        have := norm_sub_norm_le 1 (m z ^ 2); rwa [norm_one, norm_pow] at this
      rw [norm_mul, norm_div, Complex.norm_two, one_mul]
      calc 2 / ‖1 - m z ^ 2‖ * ‖deriv m z‖ ≤ 2 / (1 - ‖m z‖ ^ 2) * ‖deriv m z‖ := by gcongr
        _ = 2 * (‖deriv m z‖ / (1 - ‖m z‖ ^ 2)) := by ring
        _ ≤ 2 * (1 / (1 - ‖z‖ ^ 2)) := by gcongr
        _ = _ := by ring)
  have e1 : m (D.arm 1 b) = ‖q‖ := hζq
  have e2 : m p = 0 := by simp [hm, mob]
  have hq0 := norm_nonneg q
  have e3 : ψ (‖q‖ : ℂ) - ψ 0 = ((dd p (D.arm 1 b) : ℝ) : ℂ) := by
    rw [dd, pd_eq, ← hq, Real.log_div (by linarith) (by linarith)]
    simp only [hψ, add_zero, sub_zero, log_one]
    push_cast
    rw [← ofReal_one, ← ofReal_add, ← ofReal_sub, ofReal_log (by linarith), ofReal_log (by linarith)]
  simp only [e1, ← hp, e2, e3, one_mul, norm_real] at hmain
  exact (le_abs_self _).trans hmain

end MLC.ArmLoop

end PartI
