/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.ArmLoop.Lengths

@[expose] public section

/-! # ArmLoop, Rays

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section PartM

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ComplexConjugate ENNReal

namespace MLC.ArmLoop
open MLC.Cusp MLC.Center MLC.LoopLength

/-- `e(t) = exp(2πit)` -/
noncomputable def ex (t : ℝ) : ℂ := exp (2 * π * t * I)

lemma norm_ex (t : ℝ) : ‖ex t‖ = 1 := by
  rw [ex, show (2 * π * t * I : ℂ) = ((2 * π * t : ℝ) : ℂ) * I by push_cast; ring]; exact norm_exp_ofReal_mul_I _

lemma ex_add (s t : ℝ) : ex (s + t) = ex s * ex t := by rw [ex, ex, ex, ← exp_add]; congr 1; push_cast; ring

lemma ex_eq_one {t : ℝ} : ex t = 1 ↔ ∃ m : ℤ, t = m := by
  rw [ex, exp_eq_one_iff]
  refine exists_congr fun m => ⟨fun h => ?_, fun h => by rw [h]; push_cast; ring⟩
  have h2 : (t : ℂ) = m := mul_right_cancel₀ two_pi_I_ne_zero (by linear_combination h)
  exact_mod_cast h2

lemma ex_eq {s t : ℝ} : ex s = ex t ↔ ∃ m : ℤ, s = t + m := by
  have h0 : ex t ≠ 0 := norm_ne_zero_iff.1 (by rw [norm_ex]; exact one_ne_zero)
  have h1 : ex s = ex (s - t) * ex t := by rw [← ex_add, sub_add_cancel]
  rw [h1, mul_eq_right₀ h0, ex_eq_one]
  exact exists_congr fun m => ⟨fun h => by linarith, fun h => by linarith⟩

lemma ex_int (m : ℤ) : ex m = 1 := ex_eq_one.2 ⟨m, rfl⟩
lemma ex_zero : ex 0 = 1 := by simp [ex]
lemma ex_pow (t : ℝ) (m : ℕ) : ex t ^ m = ex (m * t) := by rw [ex, ex, ← exp_natCast_mul]; congr 1; push_cast; ring

lemma ex_cont : Continuous ex := by unfold ex; fun_prop

/-- the unit circle -/
lemma exists_ex {z : ℂ} (hz : ‖z‖ = 1) : ∃ t : ℝ, ex t = z := by
  refine ⟨arg z / (2 * π), ?_⟩
  have := norm_mul_exp_arg_mul_I z
  rw [hz, ofReal_one, one_mul] at this
  refine Eq.trans ?_ this
  have h0 : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  rw [ex]; congr 1; push_cast; field_simp

/-- `exp (s + 2πiθ)`, the point of height `s` and angle `θ` in the Böttcher coordinate -/
lemma exp_ray (s θ : ℝ) : exp (s + 2 * π * θ * I) = (Real.exp s : ℂ) * ex θ := by rw [exp_add, ex, ofReal_exp]

/-- The external rays and the results of Sections 9 and 10. `p` bounds the denominators, `L = log (10 p)`. `ψ` is the inverse Böttcher
map, on `|z| ≥ 1`; the point of height `s` (that is, depth `d` with `s = 2^{-d}`) and external angle `ϑ` is `ψ (exp (s + 2πiϑ))`. -/
structure Rays (C p : ℝ) extends Dyn C where
  /-- the denominators of the chain are at most `p` -/
  k_le : (D.k : ℝ) ≤ p
  ψ : ℂ → ℂ
  /-- ACCEPTED (Böttcher, Carathéodory; [Mil90, 17.4–17.5]; quoted in [Jas26b, Lemma 5.1(b)]): this field and the next three -/
  ψ_cont : ContinuousOn ψ {z | 1 ≤ ‖z‖}
  ψ_diff : DifferentiableOn ℂ ψ {z | 1 < ‖z‖}
  ψ_inj : InjOn ψ {z | 1 < ‖z‖}
  ψ_f : ∀ z : ℂ, 1 ≤ ‖z‖ → ψ (z ^ 2) = f c (ψ z)
  /-- ACCEPTED: the circle is mapped to the Julia set, which contains no point of an open basin … -/
  ψ_J : ∀ z : ℂ, 1 ≤ ‖z‖ → ∀ i, ∀ b : ℂ, ‖b‖ < 1 → ψ z ≠ β i b
  /-- … and the exterior to the basin of infinity, which contains no point of the Julia set or of a closed basin -/
  ψ_out : ∀ z : ℂ, 1 < ‖z‖ → (∀ y : ℂ, ‖y‖ = 1 → ψ z ≠ ψ y) ∧ ∀ i, ∀ b : ℂ, ‖b‖ ≤ 1 → ψ z ≠ β i b
  /-- ACCEPTED (local connectivity of the Julia set): every point of `∂D_i` is the landing point of an external ray -/
  land : ∀ i, ∀ φ : ℝ, ∃ ϑ : ℝ, ψ (ex ϑ) = β i (ex φ)
  /-- the length of the pair `(i, φ, ϑ)` at depth `d` (Definition 9.1): the infimum of the `X`-lengths of the admissible paths homotopic to
  the path of the pair. Only the two results below are used. -/
  plen : ℤ → ℝ → ℝ → ℝ → ℝ

/-- **Definition 9.1**: `(i, φ, ϑ)` is a pair: `φ ≠ 0` is periodic under doubling, and the internal ray of `D_i` of angle `φ` and the external
ray of angle `ϑ` land at the same point. -/
structure Rays.IsPair {C p : ℝ} (G : Rays C p) (i : ℤ) (φ ϑ : ℝ) : Prop where
  per : ∃ q : ℕ, 0 < q ∧ ∃ m : ℤ, (2 ^ q - 1) * φ = m
  ne : ∀ m : ℤ, φ ≠ m
  eq : G.ψ (ex ϑ) = G.β i (ex φ)

/-- **Definition 9.2**, in `D₁`: `u` is the end of the lifted path that follows the arm of `D₁` from `α` to modulus `1/2`, winds by `φ`, follows
the internal ray of angle `φ` to its landing point and then the external ray of angle `ϑ` to height `s = 2^{-d}` (`s = 0` for `d = ∞`).
`A` is the lift of the closed basin without `w₁` along the arm, and `B` the lift of the exterior along the external ray. -/
def Rays.IsEnd {C p : ℝ} (G : Rays C p) (φ ϑ s : ℝ) (u : ℂ) : Prop := ∃ B : ℂ → ℂ, ContinuousOn B Hr ∧ (∀ y ∈ Hr, ‖B y‖ < 1) ∧
  (∀ y ∈ Hr, G.pr (B y) = G.ψ (exp y)) ∧ B (2 * π * ϑ * I) = G.A (-(2 * π * φ * I)) ∧ u = B (s + 2 * π * ϑ * I)

/-- NEW, PROVED where used (`ArmWire.input`): the inputs from Sections 9 and 10. -/
structure Rays.Input {C p : ℝ} (G : Rays C p) : Prop where
  /-- NEW, [Jas26b, Proposition 10.7]: every pair has length at most `D⋆ L` at every real depth `d ≥ n L²` -/
  prop_10_7 : ∀ i φ ϑ, G.IsPair i φ ϑ → ∀ d : ℝ, G.n * Lp p ^ 2 ≤ d → G.plen i φ ϑ d ≤ C * Lp p
  /-- NEW, [Jas26b, Proposition 9.5(a)], (9.4) for a pair in `D₁`, without the last term. The constants `B₀` (in `τ`) and `C₁₁` of the paper are
  replaced by a common bound `C`: Lemma 9.4 holds for every integer `τ ≥ B₀ (log (2K) + log L)`. -/
  prop_9_5a : ∀ K x₁ x₂ : ℝ, 2 ≤ K → 0 ≤ x₁ → x₁ < x₂ →
    (∀ i φ ϑ, G.IsPair i φ ϑ → ∀ d : ℝ, G.n * x₁ ≤ d → d ≤ G.n * x₂ → G.plen i φ ϑ d ≤ K) →
      ∀ φ ϑ, G.IsPair 1 φ ϑ → φ ∈ Ioo (-(1 / 2) : ℝ) (1 / 2) → ∀ d : ℝ,
        G.n * (x₁ + ⌈C * (Real.log (2 * K) + Real.log (Lp p))⌉₊ + 1) ≤ d → d ≤ G.n * x₂ → ∀ u, G.IsEnd φ ϑ (2 ^ (-d)) u →
          dd 0 u ≤ Real.log G.D.k + C * (1 + ⌈C * (Real.log (2 * K) + Real.log (Lp p))⌉₊ + √K)
  /-- NEW, [Jas26b, Lemma 9.3(a)], (9.1) at the end of the lifted path -/
  lemma_9_3a : ∀ φ ϑ, G.IsPair 1 φ ϑ → φ ∈ Ioo (-(1 / 2) : ℝ) (1 / 2) → ∀ d : ℝ, 0 ≤ d → ∀ u, G.IsEnd φ ϑ (2 ^ (-d)) u →
    ‖u - G.D.η 1‖ ≤ C * (1 / G.D.k + (1 - ‖u‖))

/-- bounded distance from bounded comparison with the deficits -/
lemma dd_bound {u v : ℂ} (hu : ‖u‖ < 1) (hv : ‖v‖ < 1) {T : ℝ} (hT : 0 ≤ T) (h1 : ‖u - v‖ ≤ T * (1 - ‖u‖)) (h2 : ‖u - v‖ ≤ T * (1 - ‖v‖)) :
    dd u v ≤ Real.log (4 * (1 + T ^ 2)) := by
  have a1 := norm_nonneg u
  have a2 := norm_nonneg v
  have h3 : ‖u - v‖ ^ 2 ≤ T ^ 2 * ((1 - ‖u‖ ^ 2) * (1 - ‖v‖ ^ 2)) := by
    calc ‖u - v‖ ^ 2 = ‖u - v‖ * ‖u - v‖ := sq _
      _ ≤ T * (1 - ‖u‖) * (T * (1 - ‖v‖)) := mul_le_mul h1 h2 (norm_nonneg _) (mul_nonneg hT (by linarith))
      _ = T ^ 2 * ((1 - ‖u‖) * (1 - ‖v‖)) := by ring
      _ ≤ _ := by gcongr <;> nlinarith
  have h4 := Pick.φ_bound hu hv (sq_nonneg T) h3
  rw [pd_eq_φ, pd_comm] at h4
  have h5 := pd_nonneg u v
  have h6 := pd_lt_one hu hv
  refine Real.log_le_log (div_pos (by linarith) (by linarith)) ?_
  rw [div_le_iff₀ (by linarith)]
  rw [div_le_iff₀ (by positivity)] at h4
  nlinarith

namespace Rays
variable {C p : ℝ} (G : Rays C p)

/-- moving radially inwards to the deficit `1/k` -/
lemma exists_radial {k X : ℝ} (hk : 2 ≤ k) {u : ℂ} (hu : ‖u‖ < 1) (hX : 0 ≤ X) (hd : dd 0 u ≤ Real.log k + X) :
    ∃ u' : ℂ, ‖u'‖ < 1 ∧ dd u u' ≤ X ∧ 1 / k ≤ 1 - ‖u'‖ ∧ (u' = u ∨ (1 - ‖u‖ ≤ 1 / k ∧ 1 - ‖u'‖ = 1 / k ∧ ‖u - u'‖ ≤ 1 / k)) := by
  rcases le_or_gt (1 / k) (1 - ‖u‖) with h | h
  · exact ⟨u, hu, by rw [dd_self]; exact hX, h, Or.inl rfl⟩
  · have hk0 : 0 < k := by linarith
    have h1k : 1 / k ≤ 1 / 2 := one_div_le_one_div_of_le two_pos hk
    set r := 1 - 1 / k with hr
    have hr0 : 0 < r := by linarith
    have hr1 : r < 1 := by
      have : 0 < 1 / k := by positivity
      linarith
    have hn : 0 < ‖u‖ := by linarith
    have hnc : (‖u‖ : ℂ) ≠ 0 := by exact_mod_cast hn.ne'
    set ζ := u / ‖u‖ with hζ
    have hζ1 : ‖ζ‖ = 1 := by rw [hζ, norm_div, norm_real, norm_norm, div_self hn.ne']
    have hζu : ζ * (‖u‖ : ℝ) = u := div_mul_cancel₀ _ hnc
    have e : ∀ t : ℝ, 0 ≤ t → ‖ζ * t‖ = t := fun t ht => by rw [norm_mul, hζ1, one_mul, norm_real, Real.norm_of_nonneg ht]
    have hiso : dd u (ζ * r) = dd ((‖u‖ : ℝ) : ℂ) (r : ℂ) := by
      rw [← hζu, dd, dd]
      have : pd (ζ * (‖u‖ : ℝ)) (ζ * r) = pd ((‖u‖ : ℝ) : ℂ) (r : ℂ) := by
        have hz : conj ζ * ζ = 1 := by rw [conj_mul', hζ1]; simp
        rw [pd, pd, ← mul_sub, norm_mul, hζ1, one_mul, map_mul,
          show conj ζ * conj ((‖u‖ : ℝ) : ℂ) * (ζ * r) = conj ζ * ζ * (conj ((‖u‖ : ℝ) : ℂ) * r) by ring, hz, one_mul]
      rw [hζu] at this ⊢; rw [this]
    have hadd := dd_real hr0.le (show r ≤ ‖u‖ by linarith) hu
    have h0u : dd 0 ((‖u‖ : ℝ) : ℂ) = dd 0 u := by rw [dd, dd, pd_zero, pd_zero, norm_real, norm_norm]
    have h0r : Real.log k ≤ dd 0 (r : ℂ) := by
      rw [dd, pd_zero, norm_real, Real.norm_of_nonneg hr0.le]
      refine Real.log_le_log hk0 ?_
      rw [show 1 - r = 1 / k by rw [hr]; ring, div_div_eq_mul_div, div_one]; nlinarith
    refine ⟨ζ * r, by rw [e r hr0.le]; exact hr1, ?_, ?_, Or.inr ⟨h.le, ?_, ?_⟩⟩
    · rw [hiso, dd_comm]; linarith
    · rw [e r hr0.le, hr]; linarith
    · rw [e r hr0.le, hr]; ring
    · have : u - ζ * r = ζ * ((‖u‖ - r : ℝ) : ℂ) := by
        have h9 : ζ * (‖u‖ : ℂ) = u := hζu
        push_cast; rw [mul_sub, h9]
      rw [this, e _ (by linarith), hr]; linarith

/-- **the second half of the proof of Lemma 11.1**: a point with (9.1) and (11.1) lies near the arm -/
lemma near_arm (hC : 1 ≤ C) : ∃ K₂ : ℝ, 1 ≤ K₂ ∧ ∀ (p : ℝ) (G : Rays C p) (u : ℂ) (X : ℝ), ‖u‖ < 1 → 0 ≤ X → dd 0 u ≤ Real.log G.D.k + X →
    ‖u - G.D.η 1‖ ≤ C * (1 / G.D.k + (1 - ‖u‖)) → ∃ t ∈ Icc (0 : ℝ) (Real.log 2), dd u (G.A t) ≤ X + K₂ := by
  obtain ⟨C₉, hC₉, h69⟩ := Data.lemma_6_9a hC
  obtain ⟨K, hK, h69b⟩ := Data.lemma_6_9b hC
  set C₂ := 2 * C + 1 with hC₂
  set T := C₂ + K + (C₂ + 1) * C₉ ^ 2 with hT
  have hT0 : 1 ≤ T := by nlinarith
  refine ⟨Real.log (4 * (1 + T ^ 2)) + 1, ?_, fun p G u X hu hX hd h91 => ?_⟩
  · linarith [Real.log_nonneg (show 1 ≤ 4 * (1 + T ^ 2) by nlinarith)]
  have hk2 : (2 : ℝ) ≤ G.D.k := by exact_mod_cast G.D.two_le
  have hk0 : (0 : ℝ) < G.D.k := by linarith
  have hπ := Real.pi_pos
  obtain ⟨u', hu', h1, h2, h3⟩ := exists_radial hk2 hu hX hd
  have h4 : ‖u' - G.D.η 1‖ ≤ C₂ * (1 - ‖u'‖) := by
    rcases h3 with rfl | ⟨h8, h3, h5⟩
    · refine h91.trans ?_; nlinarith
    · have h6 : ‖u' - G.D.η 1‖ ≤ ‖u - u'‖ + ‖u - G.D.η 1‖ := by
        rw [norm_sub_rev u u']; exact norm_sub_le_norm_sub_add_norm_sub _ _ _
      have h7 : C * (1 / G.D.k + (1 - ‖u‖)) ≤ C * (1 / G.D.k + 1 / G.D.k) := by gcongr
      rw [h3, hC₂]; linarith
  suffices h : ∃ t ∈ Icc (0 : ℝ) (Real.log 2), dd u' (G.A t) ≤ Real.log (4 * (1 + T ^ 2)) by
    obtain ⟨t, ht, h5⟩ := h
    exact ⟨t, ht, (dd_tri hu hu' (G.A_lt (real_Hr ht.1))).trans (by linarith)⟩
  have hx0 : G.A ((Real.log 2 : ℝ) : ℂ) = G.D.x 1 := by
    rw [← Dyn.two_pi_s₀, G.A_arm s₀_pos, Data.x_eq_arm]; rfl
  have harm : ∀ t ∈ Icc (0 : ℝ) (Real.log 2), ‖G.A t - G.D.η 1‖ ≤ K * (1 - ‖G.A t‖) := fun t ht => by
    rcases eq_or_lt_of_le ht.1 with h | h
    · rw [← h, ofReal_zero, G.A_zero, zero_sub, norm_neg, G.D.norm_η, norm_zero]; linarith
    · have e : 2 * π * (t / (2 * π)) = t := by field_simp
      have := h69b G.D 1 (t / (2 * π)) (by positivity)
      rwa [← G.A_arm (by positivity), e] at this
  have hl2 : (0 : ℝ) ≤ Real.log 2 := Real.log_nonneg one_le_two
  rcases le_or_gt ‖u'‖ ‖G.D.x 1‖ with h5 | h5
  · -- the point of the arm of the same modulus
    have hmA : MapsTo (fun t : ℝ => (t : ℂ)) (Icc 0 (Real.log 2)) Hr := fun t ht => real_Hr ht.1
    have hc : ContinuousOn (fun t : ℝ => ‖G.A t‖) (Icc 0 (Real.log 2)) := (G.A_cont.comp (by fun_prop) hmA).norm
    obtain ⟨t, ht, h6⟩ := intermediate_value_Icc hl2 hc (show ‖u'‖ ∈ Icc ‖G.A ((0 : ℝ) : ℂ)‖ ‖G.A ((Real.log 2 : ℝ) : ℂ)‖ from
      ⟨by rw [ofReal_zero, G.A_zero, norm_zero]; exact norm_nonneg _, by rw [hx0]; exact h5⟩)
    simp only at h6
    have h7 := harm t ht
    have h8 : ‖u' - G.A t‖ ≤ T * (1 - ‖u'‖) := by
      have := norm_sub_le_norm_sub_add_norm_sub u' (G.D.η 1) (G.A t)
      rw [norm_sub_rev (G.D.η 1)] at this
      rw [h6] at h7
      have h9 : (C₂ + K) * (1 - ‖u'‖) ≤ T * (1 - ‖u'‖) := by
        have : 0 ≤ 1 - ‖u'‖ := by linarith
        have h10 : 0 ≤ (C₂ + 1) * C₉ ^ 2 := by positivity
        gcongr; linarith
      linarith
    exact ⟨t, ht, dd_bound hu' (G.A_lt (real_Hr ht.1)) (by linarith) h8 (by rw [h6]; exact h8)⟩
  · -- the point `x₀`
    obtain ⟨g1, g2, g3, g4⟩ := h69 G.D 1
    refine ⟨Real.log 2, ⟨hl2, le_rfl⟩, ?_⟩
    rw [hx0]
    have h6 : ‖u' - G.D.x 1‖ ≤ (C₂ + 1) * C₉ / G.D.k := by
      have := norm_sub_le_norm_sub_add_norm_sub u' (G.D.η 1) (G.D.x 1)
      rw [norm_sub_rev (G.D.η 1)] at this
      have h7 : C₂ * (1 - ‖u'‖) ≤ C₂ * (C₉ / G.D.k) := by gcongr; linarith
      calc _ ≤ C₂ * (C₉ / G.D.k) + C₉ / G.D.k := by linarith
        _ = _ := by ring
    have hx1 : ‖G.D.x 1‖ < 1 := G.D.norm_x 1
    have h8 : (C₂ + 1) * C₉ ≤ T := by
      have : (C₂ + 1) * C₉ ≤ (C₂ + 1) * C₉ ^ 2 := by gcongr; nlinarith
      linarith
    refine dd_bound hu' hx1 (by linarith) (h6.trans ?_) (h6.trans ?_)
    · calc (C₂ + 1) * C₉ / G.D.k = (C₂ + 1) * C₉ * (1 / G.D.k) := by ring
        _ ≤ T * (1 - ‖u'‖) := by gcongr
    · calc (C₂ + 1) * C₉ / G.D.k = (C₂ + 1) * C₉ ^ 2 * (1 / (C₉ * G.D.k)) := by field_simp
        _ ≤ T * (1 - ‖G.D.x 1‖) := by gcongr; linarith

end Rays
end MLC.ArmLoop

end PartM
