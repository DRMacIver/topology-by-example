/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Centers.Marks

@[expose] public section

/-! # Centers, Root Steps

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

/-! ## Through the root: half-disk steps in one chart -/

/-- The situation on one side of the root. `φ` is the chart, `φ(1)` the root, `F ρ`, `r₀ ≤ ρ ≤ 1`, the continuous family of paths from
`z_n` to the point `y` of depth `d` on the external ray, in the plane without `E = {z_0, …, z_{n-1}}`; for `0 < |μ| < 1 + ε` the points
`z_0, …, z_n` are distinct and lower than `y` (Lemma 4.1). -/
structure Arm (Y : ℂ → ℂ → ℂ) (φ : ℂ → ℂ) (ε : ℝ) (n : ℕ) (ϑ d r₀ : ℝ) (F : ℝ → I → ℂ) : Prop where
  diff : DifferentiableOn ℂ φ (ball 0 (1 + ε))
  inj : ∀ μ : ℂ, μ ≠ 0 → ‖μ‖ < 1 + ε → InjOn (fun i : ℕ => (f (φ μ))^[i] 0) (Iic n)
  gr : ∀ μ : ℂ, μ ≠ 0 → ‖μ‖ < 1 + ε → 2 ^ n * Gr (φ μ) 0 < (2 : ℝ) ^ (-d)
  cont : ContinuousOn (fun q : ℝ × I => F q.1 q.2) (Icc r₀ 1 ×ˢ univ)
  start : ∀ ρ ∈ Icc r₀ 1, F ρ 0 = (f (φ (ρ : ℂ)))^[n] 0
  stop : ∀ ρ ∈ Icc r₀ 1, F ρ 1 = ray Y (φ (ρ : ℂ)) ϑ d
  avoid : ∀ ρ ∈ Icc r₀ 1, ∀ t, F ρ t ∉ Es (φ (ρ : ℂ)) n

/-- the class of `F ρ` in the plane without the marks has length at most `ℓ` -/
def Arm.P (φ : ℂ → ℂ) (n : ℕ) (F : ℝ → I → ℂ) (ρ ℓ : ℝ) : Prop :=
  Cls (Es (φ (ρ : ℂ)) n)ᶜ (ed (Es (φ (ρ : ℂ)) n)) (F ρ) ℓ

/-- one step, in both directions -/
lemma arm_step (hQ : QSmall) (hM : MotionExt) : ∃ C : ℝ, 1 ≤ C ∧ ∀ (Y : ℂ → ℂ → ℂ), Ext Y → ∀ (φ : ℂ → ℂ) (ε : ℝ) (n : ℕ) (ϑ d r₀ : ℝ) (F : ℝ → I → ℂ),
    0 < n → Arm Y φ ε n ϑ d r₀ F → ∀ ρ ρ' R : ℝ, r₀ ≤ ρ → ρ ≤ ρ' → ρ' ≤ 1 → 0 < R → R ≤ ρ → R ≤ 1 + ε - ρ → ρ' - ρ ≤ R / 2 → ∀ ℓ : ℝ, 0 ≤ ℓ →
      (Arm.P φ n F ρ ℓ → Arm.P φ n F ρ' (C * (1 + ℓ))) ∧ (Arm.P φ n F ρ' ℓ → Arm.P φ n F ρ (C * (1 + ℓ))) := by
  obtain ⟨C, hC, tr⟩ := transport hQ hM
  refine ⟨C, hC, ?_⟩
  intro Y hY φ ε n ϑ d r₀ F hn A ρ ρ' R h1 h2 h3 hR0 hR1 hR2 h4 ℓ hℓ
  have : NeZero n := ⟨hn.ne'⟩
  have hρ : 0 < ρ := by linarith
  have hmem : ∀ μ ∈ ball (ρ : ℂ) R, μ ≠ 0 ∧ ‖μ‖ < 1 + ε := fun μ hμ => by
    rw [mem_ball_iff_norm] at hμ
    have hn1 : ‖(ρ : ℂ)‖ = ρ := by rw [norm_real, Real.norm_of_nonneg hρ.le]
    constructor
    · rintro rfl; rw [zero_sub, norm_neg, hn1] at hμ; linarith
    · have := norm_add_le (μ - ρ) (ρ : ℂ); rw [sub_add_cancel, hn1] at this; linarith
  have hφ : ∀ μ ∈ ball (ρ : ℂ) R, DifferentiableAt ℂ φ μ := fun μ hμ =>
    A.diff.differentiableAt (isOpen_ball.mem_nhds (mem_ball_zero_iff.2 (hmem μ hμ).2))
  have hG0 : ∀ μ ∈ ball (ρ : ℂ) R, Gr (φ μ) 0 < Real.log ‖wd ϑ d‖ := fun μ hμ => by
    rw [log_wd]
    refine lt_of_le_of_lt ?_ (A.gr μ (hmem μ hμ).1 (hmem μ hμ).2)
    exact le_mul_of_one_le_left (Gr_nonneg _ _) (one_le_pow₀ one_le_two)
  have hyE : ∀ μ ∈ ball (ρ : ℂ) R, ∀ i ≤ n, (f (φ μ))^[i] 0 ≠ Y (wd ϑ d) (φ μ) := fun μ hμ i hi h => by
    have h5 := hY.gr _ _ (one_lt_wd ϑ d) (hG0 μ hμ)
    rw [← h, Gr_iter, log_wd] at h5
    have h6 := A.gr μ (hmem μ hμ).1 (hmem μ hμ).2
    have h7 : (2 : ℝ) ^ i * Gr (φ μ) 0 ≤ 2 ^ n * Gr (φ μ) 0 :=
      mul_le_mul_of_nonneg_right (pow_le_pow_right₀ one_le_two hi) (Gr_nonneg _ _)
    linarith
  set m : I → ℂ := fun s => ((ρ + (s : ℝ) * (ρ' - ρ) : ℝ) : ℂ) with hm
  have hms : ∀ s : I, ρ + (s : ℝ) * (ρ' - ρ) ∈ Icc r₀ 1 := fun s =>
    ⟨by nlinarith [s.2.1], by nlinarith [s.2.2, s.2.1]⟩
  have hmb : ∀ s, m s ∈ ball (ρ : ℂ) R := fun s => by
    rw [mem_ball_iff_norm, hm]; simp only
    rw [← ofReal_sub, add_sub_cancel_left, norm_real, Real.norm_of_nonneg (mul_nonneg s.2.1 (by linarith))]
    nlinarith [s.2.2, s.2.1]
  have hEs : ∀ μ, pts (fun (i : Fin n) μ => (f (φ μ))^[i] 0) μ = Es (φ μ) n := fun μ => rfl
  have e0 : m 0 = (ρ : ℂ) := by simp [hm]
  have e1 : m 1 = (ρ' : ℂ) := by simp [hm]
  have hcG : Continuous fun q : I × I => F (ρ + (q.1 : ℝ) * (ρ' - ρ)) q.2 :=
    A.cont.comp_continuous (f := fun q : I × I => (ρ + (q.1 : ℝ) * (ρ' - ρ), q.2)) (by fun_prop) fun q => ⟨hms q.1, mem_univ _⟩
  have key := tr (Fin n) (fun (i : Fin n) μ => (f (φ μ))^[i] 0) (fun μ => (f (φ μ))^[n] 0) (fun μ => Y (wd ϑ d) (φ μ)) (ρ : ℂ) R hR0
    (fun i μ hμ => (iter_diff (ψ := φ) (a := fun _ => 0) (hφ μ hμ) (differentiableAt_const _) i).differentiableWithinAt)
    (fun μ hμ => (iter_diff (ψ := φ) (a := fun _ => 0) (hφ μ hμ) (differentiableAt_const _) n).differentiableWithinAt)
    (fun μ hμ => ((hY.diff _ _ (one_lt_wd ϑ d) (hG0 μ hμ)).comp μ (hφ μ hμ)).differentiableWithinAt)
    (fun μ hμ => by
      have hi := A.inj μ (hmem μ hμ).1 (hmem μ hμ).2
      refine ⟨fun i j hij => Fin.ext (hi (mem_Iic.2 i.2.le) (mem_Iic.2 j.2.le) hij), ?_, ?_, hyE μ hμ n le_rfl⟩
      · rintro ⟨i, h⟩
        have := hi (mem_Iic.2 i.2.le) (mem_Iic.2 le_rfl) h
        exact absurd this i.2.ne
      · rintro ⟨i, h⟩; exact hyE μ hμ i i.2.le h)
    m (by rw [hm]; fun_prop) hmb e0 (by
      rw [e1, ← ofReal_sub, norm_real, Real.norm_of_nonneg (by linarith)]; exact h4)
    (fun q => F (ρ + (q.1 : ℝ) * (ρ' - ρ)) q.2) hcG (fun s => A.start _ (hms s)) (fun s => A.stop _ (hms s)) (fun s t => A.avoid _ (hms s) t) ℓ hℓ
  rw [e1] at key
  have g0 : (fun t : I => F (ρ + (((0 : I) : ℝ)) * (ρ' - ρ)) t) = F ρ := by funext t; simp
  have g1 : (fun t : I => F (ρ + (((1 : I) : ℝ)) * (ρ' - ρ)) t) = F ρ' := by funext t; simp
  simp only [hEs, g0, g1] at key
  exact key

/-- **Half-disk steps up to the root and back** (Section 10.5, "Through the root"): the number of steps is `J + 1` with
`2^{-J} ≤ ε`, `ε = ε_F/N_*²`; it does not depend on the family `F`. -/
theorem approach (hQ : QSmall) (hM : MotionExt) : ∃ C : ℝ, 1 ≤ C ∧ ∀ (Y : ℂ → ℂ → ℂ), Ext Y → ∀ (φ : ℂ → ℂ) (ε : ℝ) (n : ℕ) (ϑ d r₀ : ℝ)
    (F : ℝ → I → ℂ), 0 < n → 0 < ε → ε ≤ 1 / 2 → 1 / 2 ≤ r₀ → r₀ < 1 → Arm Y φ ε n ϑ d r₀ F → ∀ J : ℕ, 1 / 2 ^ J ≤ ε → ∀ ℓ : ℝ, 0 ≤ ℓ →
      (Arm.P φ n F r₀ ℓ → ∃ ℓ' : ℝ, 0 ≤ ℓ' ∧ ℓ' ≤ C ^ (J + 1) * (1 + ℓ) ∧ Arm.P φ n F 1 ℓ') ∧
      (Arm.P φ n F 1 ℓ → ∃ ℓ' : ℝ, 0 ≤ ℓ' ∧ ℓ' ≤ C ^ (J + 1) * (1 + ℓ) ∧ Arm.P φ n F r₀ ℓ') := by
  obtain ⟨C, hC, st⟩ := arm_step hQ hM
  refine ⟨8 * C, by linarith, ?_⟩
  intro Y hY φ ε n ϑ d r₀ F hn hε hε1 hr0 hr1 A J hJ ℓ hℓ
  set r := max r₀ ((1 + ε) / 2) with hr
  have h1 : r₀ ≤ r := le_max_left _ _
  have h2 : (1 + ε) / 2 ≤ r := le_max_right _ _
  have h3 : r ≤ 1 := max_le hr1.le (by linarith)
  have h4 : r - r₀ ≤ (1 / 2) / 2 := by
    rcases max_cases r₀ ((1 + ε) / 2) with ⟨h, _⟩ | ⟨h, _⟩ <;> rw [hr, h] <;> linarith
  have first := fun ℓ hℓ => st Y hY φ ε n ϑ d r₀ F hn A r₀ r (min (1 / 2) (1 + ε - r₀)) le_rfl h1 h3 (lt_min (by norm_num) (by linarith))
    ((min_le_left _ _).trans hr0) (min_le_right _ _) (by
      rcases max_cases r₀ ((1 + ε) / 2) with ⟨h, _⟩ | ⟨h, _⟩ <;> rcases min_cases (1 / 2) (1 + ε - r₀) with ⟨h', _⟩ | ⟨h', _⟩ <;>
        rw [hr, h, h'] <;> linarith) ℓ hℓ
  have next : ∀ ρ ρ' ℓ : ℝ, r ≤ ρ → ρ ≤ ρ' → ρ' ≤ 1 → ρ' - ρ ≤ (1 + ε - ρ) / 2 → 0 ≤ ℓ → _ := fun ρ ρ' ℓ g1 g2 g3 g4 g5 =>
    st Y hY φ ε n ϑ d r₀ F hn A ρ ρ' (1 + ε - ρ) (h1.trans g1) g2 g3 (by linarith) (by linarith) le_rfl g4 ℓ g5
  have hJ' : (1 + ε - r) / 2 ^ J ≤ 1 + ε - 1 := by
    calc (1 + ε - r) / 2 ^ J ≤ 1 / 2 ^ J := by gcongr; linarith
      _ ≤ _ := by linarith
  constructor
  · intro h
    obtain ⟨ℓ', g1, g2, g3⟩ := steps hC (P := Arm.P φ n F) h3 (by linarith : (1 : ℝ) < 1 + ε) (fun ρ ρ' ℓ a b c d e => (next ρ ρ' ℓ a b c d e).1) hJ'
      (show 0 ≤ C * (1 + ℓ) by positivity) ((first ℓ hℓ).1 h)
    refine ⟨ℓ', g1, g2.trans ?_, g3⟩
    calc (2 * C) ^ J * (1 + C * (1 + ℓ)) ≤ (8 * C) ^ J * (8 * C * (1 + ℓ)) := by gcongr <;> nlinarith
      _ = _ := by rw [pow_succ]; ring
  · intro h
    obtain ⟨M, g1, g2, g3⟩ := steps (C := 2 * C) (T := 1 + ε) (by linarith) (P := fun ρ M => ∀ ℓ : ℝ, 0 ≤ ℓ → Arm.P φ n F ρ ℓ →
        ∃ ℓ' : ℝ, 0 ≤ ℓ' ∧ 1 + ℓ' ≤ (1 + M) * (1 + ℓ) ∧ Arm.P φ n F r ℓ') h3 (by linarith : (1 : ℝ) < 1 + ε)
      (fun ρ ρ' M a b c d e hM ℓ hℓ hP => by
        obtain ⟨ℓ', k1, k2, k3⟩ := hM _ (by positivity) ((next ρ ρ' ℓ a b c d hℓ).2 hP)
        refine ⟨ℓ', k1, k2.trans ?_, k3⟩
        have : 1 + C * (1 + ℓ) ≤ 2 * C * (1 + ℓ) := by nlinarith
        calc (1 + M) * (1 + C * (1 + ℓ)) ≤ (1 + M) * (2 * C * (1 + ℓ)) := by gcongr
          _ = (2 * C * (1 + M)) * (1 + ℓ) := by ring
          _ ≤ _ := by gcongr; linarith) hJ' (ℓ := 0) le_rfl (fun ℓ hℓ hP => ⟨ℓ, hℓ, by simp, hP⟩)
    obtain ⟨ℓ', k1, k2, k3⟩ := g3 ℓ hℓ h
    refine ⟨C * (1 + ℓ'), by positivity, ?_, (first ℓ' k1).2 k3⟩
    have hM : 1 + M ≤ 2 * (2 * (2 * C)) ^ J := by
      have : (1 : ℝ) ≤ (2 * (2 * C)) ^ J := one_le_pow₀ (by linarith)
      linarith
    calc C * (1 + ℓ') ≤ C * ((1 + M) * (1 + ℓ)) := by gcongr
      _ ≤ C * (2 * (2 * (2 * C)) ^ J * (1 + ℓ)) := by gcongr
      _ ≤ C * (8 * (8 * C) ^ J * (1 + ℓ)) := by
        have h7 : (2 * (2 * C)) ^ J ≤ (8 * C) ^ J := pow_le_pow_left₀ (by positivity) (by linarith) J
        have h8 : 0 ≤ (8 * C) ^ J := by positivity
        gcongr ?_ * (?_ * (1 + ℓ)); linarith
      _ = _ := by rw [pow_succ]; ring

end MLC.Centers
end

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

/-! ## Lemma 10.4(b): the continuous family of paths on one side of the root -/

/-- `χ = (v - i)/(v + i)` -/
noncomputable def cay (v : ℂ) : ℂ := (v - Complex.I) / (v + Complex.I)
/-- `v = i (1 + χ)/(1 - χ)` -/
noncomputable def cinv (χ : ℂ) : ℂ := Complex.I * (1 + χ) / (1 - χ)
/-- the branch of `log χ` with imaginary part in `(0, 2π)` -/
noncomputable def Lg (v : ℂ) : ℂ := log (-cay v) + π * Complex.I

lemma add_I_ne {v : ℂ} (hv : 0 ≤ v.im) : v + Complex.I ≠ 0 := fun h => by
  have := congrArg im h; simp at this; linarith

lemma cinv_cay {v : ℂ} (hv : 0 ≤ v.im) : cinv (cay v) = v := by
  have h := add_I_ne hv
  have h2 : (2 : ℂ) * Complex.I ≠ 0 := mul_ne_zero two_ne_zero I_ne_zero
  have e1 : 1 + cay v = 2 * v / (v + Complex.I) := by unfold cay; field_simp; ring
  have e2 : 1 - cay v = 2 * Complex.I / (v + Complex.I) := by unfold cay; field_simp; ring
  rw [cinv, e1, e2]; field_simp

lemma normSq_cay {v : ℂ} (hv : 0 ≤ v.im) : ‖v + Complex.I‖ ^ 2 * (1 - ‖cay v‖ ^ 2) = 4 * v.im := by
  have h := norm_pos_iff.2 (add_I_ne hv)
  rw [cay, norm_div, div_pow, mul_sub, mul_one, mul_div_cancel₀ _ (by positivity)]
  rw [← normSq_eq_norm_sq, ← normSq_eq_norm_sq, normSq_apply, normSq_apply]
  simp; ring

lemma norm_cay_le {v : ℂ} (hv : 0 ≤ v.im) : ‖cay v‖ ≤ 1 := by
  have h := normSq_cay hv
  have h2 : 0 < ‖v + Complex.I‖ ^ 2 := by have := norm_pos_iff.2 (add_I_ne hv); positivity
  have h3 : 0 ≤ 1 - ‖cay v‖ ^ 2 := nonneg_of_mul_nonneg_right (by rw [h]; linarith) h2
  nlinarith [norm_nonneg (cay v)]

lemma norm_cay_lt {v : ℂ} (hv : 0 < v.im) : ‖cay v‖ < 1 := by
  have h := normSq_cay hv.le
  have h2 : 0 < ‖v + Complex.I‖ ^ 2 := by have := norm_pos_iff.2 (add_I_ne hv.le); positivity
  have h3 : 0 < 1 - ‖cay v‖ ^ 2 := (mul_pos_iff_of_pos_left h2).1 (by rw [h]; linarith)
  nlinarith [norm_nonneg (cay v)]

lemma cinv_im {χ : ℂ} (h : ‖χ‖ < 1) : 0 < (cinv χ).im := by
  have h1 : 1 - χ ≠ 0 := fun h2 => by rw [← sub_eq_zero.1 h2, norm_one] at h; exact lt_irrefl _ h
  have h2 : 0 < normSq (1 - χ) := normSq_pos.2 h1
  have h3 : (cinv χ).im = (1 - normSq χ) / normSq (1 - χ) := by
    rw [cinv, div_im, eq_div_iff h2.ne']
    have h4 := normSq_apply (1 - χ)
    field_simp
    simp only [normSq_apply]; simp; ring
  rw [h3, normSq_eq_norm_sq]
  exact div_pos (by nlinarith [norm_nonneg χ]) h2

lemma exp_Lg {v : ℂ} (h : cay v ≠ 0) : exp (Lg v) = cay v := by
  rw [Lg, exp_add, exp_log (neg_ne_zero.2 h), exp_pi_mul_I]; ring

lemma Lg_re {v : ℂ} : (Lg v).re = Real.log ‖cay v‖ := by simp [Lg, log_re]

lemma Lg_im {v : ℂ} : (Lg v).im = arg (-cay v) + π := by simp [Lg, log_im]

/-- the path in the coordinate `log χ` that ends with the path `ϖ` of Lemma 10.3 -/
noncomputable def lhat (L₀ : ℂ) (ϖ : ℝ → ℂ) (t : ℝ) : ℂ :=
  L₀ + ((min (2 * t) 1 : ℝ) : ℂ) * (Lg (ϖ 0) - L₀) + (Lg (ϖ (max (2 * t - 1) 0)) - Lg (ϖ 0))

lemma lhat_first {L₀ : ℂ} {ϖ : ℝ → ℂ} {t : ℝ} (ht : t ≤ 1 / 2) : lhat L₀ ϖ t = (1 - ((2 * t : ℝ) : ℂ)) * L₀ + ((2 * t : ℝ) : ℂ) * Lg (ϖ 0) := by
  rw [lhat, min_eq_left (by linarith), max_eq_right (by linarith)]; ring

lemma lhat_second {L₀ : ℂ} {ϖ : ℝ → ℂ} {t : ℝ} (ht : 1 / 2 ≤ t) : lhat L₀ ϖ t = Lg (ϖ (2 * t - 1)) := by
  rw [lhat, min_eq_right (by linarith), max_eq_left (by linarith)]; push_cast; ring

/-- the cut-off function: `1` for `q ≤ δ/4`, `0` for `q ≥ δ/2` -/
noncomputable def lam' (δ q : ℝ) : ℝ := max 0 (min 1 (2 - 4 * q / δ))

lemma lam'_mem (δ q : ℝ) : 0 ≤ lam' δ q ∧ lam' δ q ≤ 1 := ⟨le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩

lemma lam'_one {δ q : ℝ} (hδ : 0 < δ) (h : q ≤ δ / 4) : lam' δ q = 1 := by
  have : 4 * q / δ ≤ 1 := by rw [div_le_one hδ]; linarith
  rw [lam', min_eq_left (by linarith), max_eq_right zero_le_one]

lemma lam'_zero' {δ q : ℝ} (hδ : 0 < δ) (h : δ / 2 ≤ q) : lam' δ q = 0 := by
  have : 2 ≤ 4 * q / δ := by rw [le_div_iff₀ hδ]; linarith
  rw [lam', min_eq_right (by linarith), max_eq_left (by linarith)]

lemma lam'_zero {δ q : ℝ} (hδ : 0 < δ) (h : δ ≤ q) : lam' δ q = 0 := lam'_zero' hδ (by linarith)

lemma continuous_lam' (δ : ℝ) : Continuous (lam' δ) := by unfold lam'; fun_prop

/-- the inner part of the path at the parameter of modulus `q = |s|`. At `q = 0` it is given by `Φ₀` and the path `ϖ` of Lemma 10.3. -/
noncomputable def Jf (δ : ℝ) (Ψ Φ : ℝ → ℂ → ℂ) (L₀ : ℝ → ℂ) (θ : ℝ → ℝ) (ϖ : ℝ → ℝ → ℂ) (x : ℝ → ℂ) (q t : ℝ) : ℂ :=
  if q ≤ 0 then (if t < 1 then Φ 0 (cinv (exp (lhat (L₀ 0) (ϖ 0) t))) else x 0)
  else Ψ q (chi q (exp ((1 - (lam' δ q : ℂ)) * ell (L₀ q) (θ q) t + (lam' δ q : ℂ) * lhat (L₀ q) (ϖ q) t)))

/-- **One side of the root**: the facts from which the continuous family is built. `q = |s|`, `c q` is the parameter, `Ψ q` the closed chart of the
critical basin for `q > 0`, `Φ q = Ψ q ∘ χ⁻¹` in the coordinate `v`, and `Φ 0 = Φ₀`. -/
structure Side (Y : ℂ → ℂ → ℂ) (c : ℝ → ℂ) (n : ℕ) (ϑ d q₁ δ : ℝ) (Ψ Φ : ℝ → ℂ → ℂ) (L₀ : ℝ → ℂ) (θ : ℝ → ℝ) (ϖ : ℝ → ℝ → ℂ) (u x : ℝ → ℂ) :
    Prop where
  q₁_lt : q₁ < 1
  δ_pos : 0 < δ
  δ_le : δ ≤ q₁
  Ψ_cont : ContinuousOn (fun p : ℝ × ℂ => Ψ p.1 p.2) (Ioc 0 q₁ ×ˢ closedBall 0 1)
  ray_cont : ContinuousOn (fun p : ℝ × ℝ => rfun Y (c p.1) ϑ d (x p.1) p.2) (Icc 0 q₁ ×ˢ Icc 0 1)
  u_norm : ∀ q ∈ Ioc 0 q₁, ‖u q‖ = 1
  xu : ∀ q ∈ Ioc 0 q₁, x q = Ψ q (u q)
  L_cont : ContinuousOn L₀ (Icc 0 q₁)
  L_re : ∀ q ∈ Icc 0 q₁, (L₀ q).re < 0
  start : ∀ q ∈ Ioc 0 q₁, Ψ q (chi q (exp (L₀ q))) = (f (c q))^[n] 0
  start0 : Φ 0 (cinv (exp (L₀ 0))) = (f (c 0))^[n] 0
  θ_cont : ContinuousOn θ (Ioc 0 q₁)
  θu : ∀ q ∈ Ioc 0 q₁, exp (θ q * Complex.I) = chi q (u q)
  ϖ_cont : ContinuousOn (fun p : ℝ × ℝ => ϖ p.1 p.2) (Ico 0 δ ×ˢ Icc 0 1)
  ϖ_im : ∀ q ∈ Ico 0 δ, ∀ t ∈ Ico (0 : ℝ) 1, 0 < (ϖ q t).im
  ϖ_im1 : ∀ q ∈ Ico 0 δ, 0 ≤ (ϖ q 1).im
  ϖ_slit : ∀ q ∈ Ico 0 δ, ∀ t ∈ Icc (0 : ℝ) 1, -cay (ϖ q t) ∈ slitPlane
  ϖ_θ : ∀ q ∈ Ioo 0 δ, Lg (ϖ q 1) = θ q * Complex.I
  Φ_cont : ContinuousOn (fun p : ℝ × ℂ => Φ p.1 p.2) (Ico 0 δ ×ˢ {v | 0 < v.im})
  Φ_eq : ∀ q ∈ Ioo 0 δ, ∀ v : ℂ, 0 < v.im → Φ q v = Ψ q (chi q (cay v))
  Φϖ_cont : ContinuousOn (fun p : ℝ × ℝ => if p.2 < 1 then Φ p.1 (ϖ p.1 p.2) else x p.1) (Ico 0 δ ×ˢ Icc 0 1)
  ray_avoid : ∀ q ∈ Icc 0 q₁, ∀ t ∈ Icc (0 : ℝ) 1, rfun Y (c q) ϑ d (x q) t ∉ Es (c q) n
  avoid0 : ∀ v : ℂ, 0 < v.im → v ≠ Complex.I → Φ 0 v ∉ Es (c 0) n
  avoid : ∀ q ∈ Ioc 0 q₁, ∀ t ∈ Icc (0 : ℝ) 1, Ψ q (chi q (exp ((1 - (lam' δ q : ℂ)) * ell (L₀ q) (θ q) t + (lam' δ q : ℂ) * lhat (L₀ q) (ϖ q) t))) ∉ Es (c q) n

namespace Side
variable {Y : ℂ → ℂ → ℂ} {c : ℝ → ℂ} {n : ℕ} {ϑ d q₁ δ : ℝ} {Ψ Φ : ℝ → ℂ → ℂ} {L₀ : ℝ → ℂ} {θ : ℝ → ℝ} {ϖ : ℝ → ℝ → ℂ} {u x : ℝ → ℂ}

lemma ϖ_im' (S : Side Y c n ϑ d q₁ δ Ψ Φ L₀ θ ϖ u x) {q : ℝ} (hq : q ∈ Ico 0 δ) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : 0 ≤ (ϖ q t).im := by
  rcases ht.2.eq_or_lt with rfl | h
  · exact S.ϖ_im1 q hq
  · exact (S.ϖ_im q hq t ⟨ht.1, h⟩).le

lemma cay_ne (S : Side Y c n ϑ d q₁ δ Ψ Φ L₀ θ ϖ u x) {q : ℝ} (hq : q ∈ Ico 0 δ) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : cay (ϖ q t) ≠ 0 := fun h => by
  have := slitPlane_ne_zero (S.ϖ_slit q hq t ht); rw [h, neg_zero] at this; exact this rfl

lemma Lg_cont (S : Side Y c n ϑ d q₁ δ Ψ Φ L₀ θ ϖ u x) : ContinuousOn (fun p : ℝ × ℝ => Lg (ϖ p.1 p.2)) (Ico 0 δ ×ˢ Icc 0 1) := by
  have h1 : ContinuousOn (fun p : ℝ × ℝ => cay (ϖ p.1 p.2)) (Ico 0 δ ×ˢ Icc 0 1) :=
    (S.ϖ_cont.sub continuousOn_const).div (S.ϖ_cont.add continuousOn_const) fun p hp => add_I_ne (S.ϖ_im' hp.1 hp.2)
  exact (h1.neg.clog fun p hp => S.ϖ_slit _ hp.1 _ hp.2).add continuousOn_const

lemma Lg_re_le (S : Side Y c n ϑ d q₁ δ Ψ Φ L₀ θ ϖ u x) {q : ℝ} (hq : q ∈ Ico 0 δ) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : (Lg (ϖ q t)).re ≤ 0 := by
  rw [Lg_re]; exact Real.log_nonpos (norm_nonneg _) (norm_cay_le (S.ϖ_im' hq ht))

lemma Lg_re_lt (S : Side Y c n ϑ d q₁ δ Ψ Φ L₀ θ ϖ u x) {q : ℝ} (hq : q ∈ Ico 0 δ) : (Lg (ϖ q 0)).re < 0 := by
  rw [Lg_re]
  exact Real.log_neg (norm_pos_iff.2 (S.cay_ne hq ⟨le_rfl, zero_le_one⟩)) (norm_cay_lt (S.ϖ_im q hq 0 ⟨le_rfl, zero_lt_one⟩))

lemma mem_q (S : Side Y c n ϑ d q₁ δ Ψ Φ L₀ θ ϖ u x) {q : ℝ} (hq : q ∈ Ico 0 δ) : q ∈ Icc 0 q₁ := ⟨hq.1, hq.2.le.trans S.δ_le⟩

lemma lhat_re (S : Side Y c n ϑ d q₁ δ Ψ Φ L₀ θ ϖ u x) {q : ℝ} (hq : q ∈ Ico 0 δ) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    (lhat (L₀ q) (ϖ q) t).re ≤ 0 ∧ (t ≤ 1 / 2 → (lhat (L₀ q) (ϖ q) t).re < 0) := by
  have key : t ≤ 1 / 2 → (lhat (L₀ q) (ϖ q) t).re < 0 := fun h => by
    have e : (lhat (L₀ q) (ϖ q) t).re = (1 - 2 * t) * (L₀ q).re + 2 * t * (Lg (ϖ q 0)).re := by rw [lhat_first h]; simp
    rw [e]
    have h1 := S.L_re q (S.mem_q hq)
    have h2 := S.Lg_re_lt hq
    rcases ht.1.eq_or_lt with h3 | h3
    · rw [← h3]; linarith
    · nlinarith [mul_pos h3 (neg_pos.2 h2), mul_nonneg (show 0 ≤ 1 - 2 * t by linarith) (neg_pos.2 h1).le]
  refine ⟨?_, key⟩
  rcases le_total t (1 / 2) with h | h
  · exact (key h).le
  · rw [lhat_second h]; exact S.Lg_re_le hq ⟨by linarith, by linarith [ht.2]⟩

lemma lhat_cont (S : Side Y c n ϑ d q₁ δ Ψ Φ L₀ θ ϖ u x) : ContinuousOn (fun p : ℝ × ℝ => lhat (L₀ p.1) (ϖ p.1) p.2) (Ico 0 δ ×ˢ Icc 0 1) := by
  have hL : ContinuousOn (fun p : ℝ × ℝ => L₀ p.1) (Ico 0 δ ×ˢ Icc 0 1) :=
    S.L_cont.comp continuousOn_fst fun p hp => S.mem_q hp.1
  have h0 : ContinuousOn (fun p : ℝ × ℝ => Lg (ϖ p.1 0)) (Ico 0 δ ×ˢ Icc 0 1) :=
    S.Lg_cont.comp (f := fun p : ℝ × ℝ => (p.1, (0 : ℝ))) (by fun_prop) fun p hp => ⟨hp.1, le_rfl, zero_le_one⟩
  have h1 : ContinuousOn (fun p : ℝ × ℝ => Lg (ϖ p.1 (max (2 * p.2 - 1) 0))) (Ico 0 δ ×ˢ Icc 0 1) :=
    S.Lg_cont.comp (f := fun p : ℝ × ℝ => (p.1, max (2 * p.2 - 1) 0)) (by fun_prop) fun p hp =>
      ⟨hp.1, le_max_right _ _, max_le (by linarith [hp.2.2]) zero_le_one⟩
  have h2 : Continuous fun p : ℝ × ℝ => ((min (2 * p.2) 1 : ℝ) : ℂ) := continuous_ofReal.comp (by fun_prop)
  exact (hL.add (h2.continuousOn.mul (h0.sub hL))).add (h1.sub h0)

/-- the logarithm of `χ` along the path, for `q > 0` -/
lemma mix_re (S : Side Y c n ϑ d q₁ δ Ψ Φ L₀ θ ϖ u x) {q : ℝ} (hq : q ∈ Ioc 0 q₁) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    ((1 - (lam' δ q : ℂ)) * ell (L₀ q) (θ q) t + (lam' δ q : ℂ) * lhat (L₀ q) (ϖ q) t).re ≤ 0 := by
  have h1 := (ell_re (S.L_re q ⟨hq.1.le, hq.2⟩).le (θ := θ q) ht.1).2
  obtain ⟨h2, h3⟩ := lam'_mem δ q
  have e : ((1 - (lam' δ q : ℂ)) * ell (L₀ q) (θ q) t + (lam' δ q : ℂ) * lhat (L₀ q) (ϖ q) t).re =
      (1 - lam' δ q) * (ell (L₀ q) (θ q) t).re + lam' δ q * (lhat (L₀ q) (ϖ q) t).re := by simp
  rw [e]
  rcases lt_or_ge q δ with h | h
  · have h4 := (S.lhat_re ⟨hq.1.le, h⟩ ht).1
    nlinarith
  · rw [lam'_zero S.δ_pos h]; linarith

lemma J_one (S : Side Y c n ϑ d q₁ δ Ψ Φ L₀ θ ϖ u x) {q : ℝ} (hq : q ∈ Icc 0 q₁) : Jf δ Ψ Φ L₀ θ ϖ x q 1 = x q := by
  rcases hq.1.eq_or_lt with rfl | h0
  · simp [Jf]
  · have hq' : q ∈ Ioc 0 q₁ := ⟨h0, hq.2⟩
    rw [Jf, ite_eq_right (not_le.2 h0)]
    have e : (1 - (lam' δ q : ℂ)) * ell (L₀ q) (θ q) 1 + (lam' δ q : ℂ) * lhat (L₀ q) (ϖ q) 1 = θ q * Complex.I := by
      rcases lt_or_ge q δ with h | h
      · rw [ell_one, lhat_second (by norm_num), show (2 : ℝ) * 1 - 1 = 1 by norm_num, S.ϖ_θ q ⟨h0, h⟩]; ring
      · rw [lam'_zero S.δ_pos h, ell_one]; push_cast; ring
    rw [e, S.θu q hq', chi_chi h0 (hq.2.trans S.q₁_lt.le) (S.u_norm q hq').le, S.xu q hq']

lemma J_zero (S : Side Y c n ϑ d q₁ δ Ψ Φ L₀ θ ϖ u x) {q : ℝ} (hq : q ∈ Icc 0 q₁) : Jf δ Ψ Φ L₀ θ ϖ x q 0 = (f (c q))^[n] 0 := by
  have e0 : ∀ L v, lhat L v 0 = L := fun L v => by rw [lhat_first (by norm_num)]; simp
  rcases hq.1.eq_or_lt with rfl | h0
  · rw [Jf, ite_eq_left le_rfl, ite_eq_left zero_lt_one, e0, S.start0]
  · rw [Jf, ite_eq_right (not_le.2 h0), e0, ell_zero, show (1 - (lam' δ q : ℂ)) * L₀ q + (lam' δ q : ℂ) * L₀ q = L₀ q by ring, S.start q ⟨h0, hq.2⟩]

lemma J_avoid (S : Side Y c n ϑ d q₁ δ Ψ Φ L₀ θ ϖ u x) {q : ℝ} (hq : q ∈ Icc 0 q₁) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    Jf δ Ψ Φ L₀ θ ϖ x q t ∉ Es (c q) n := by
  rcases hq.1.eq_or_lt with rfl | h0
  · have hx := S.ray_avoid 0 hq 0 ⟨le_rfl, zero_le_one⟩
    rw [rfun, ite_eq_left le_rfl] at hx
    rw [Jf, ite_eq_left le_rfl]
    split_ifs with h
    · have h0' : (0 : ℝ) ∈ Ico 0 δ := ⟨le_rfl, S.δ_pos⟩
      have hne : ∀ w : ℂ, cinv (exp w) ≠ Complex.I := fun w h2 => by
        have h3 : 1 - exp w ≠ 0 := fun h3 => by rw [cinv, h3, div_zero] at h2; exact I_ne_zero h2.symm
        rw [cinv, div_eq_iff h3] at h2
        have h4 := mul_left_cancel₀ I_ne_zero h2
        have h5 : 2 * exp w = 0 := by linear_combination h4
        exact exp_ne_zero w ((mul_eq_zero.mp h5).resolve_left two_ne_zero)
      refine S.avoid0 _ ?_ (hne _)
      rcases le_or_gt t (1 / 2) with h1 | h1
      · refine cinv_im ?_
        rw [norm_exp]; exact Real.exp_lt_one_iff.2 ((S.lhat_re h0' ht).2 h1)
      · rw [lhat_second h1.le, exp_Lg (S.cay_ne h0' ⟨by linarith, by linarith⟩), cinv_cay (S.ϖ_im' h0' ⟨by linarith, by linarith⟩)]
        exact S.ϖ_im 0 h0' _ ⟨by linarith, by linarith⟩
    · exact hx
  · rw [Jf, ite_eq_right (not_le.2 h0)]; exact S.avoid q ⟨h0, hq.2⟩ t ht

/-- near the root the inner part is given by `Φ` -/
lemma J_near (S : Side Y c n ϑ d q₁ δ Ψ Φ L₀ θ ϖ u x) {q : ℝ} (hq : q ∈ Ico 0 (δ / 4)) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    (t ≤ 1 / 2 → Jf δ Ψ Φ L₀ θ ϖ x q t = Φ q (cinv (exp (lhat (L₀ q) (ϖ q) t)))) ∧
    (1 / 2 ≤ t → Jf δ Ψ Φ L₀ θ ϖ x q t = if 2 * t - 1 < 1 then Φ q (ϖ q (2 * t - 1)) else x q) := by
  have hδ := S.δ_pos
  have hq' : q ∈ Ico 0 δ := ⟨hq.1, by linarith [hq.2]⟩
  have key : t < 1 → 0 < (cinv (exp (lhat (L₀ q) (ϖ q) t))).im ∧ Jf δ Ψ Φ L₀ θ ϖ x q t = Φ q (cinv (exp (lhat (L₀ q) (ϖ q) t))) := fun h => by
    have hlt : ‖exp (lhat (L₀ q) (ϖ q) t)‖ < 1 := by
      rcases le_or_gt t (1 / 2) with h1 | h1
      · rw [norm_exp]; exact Real.exp_lt_one_iff.2 ((S.lhat_re hq' ht).2 h1)
      · rw [lhat_second h1.le, exp_Lg (S.cay_ne hq' ⟨by linarith, by linarith⟩)]
        exact norm_cay_lt (S.ϖ_im q hq' _ ⟨by linarith, by linarith⟩)
    refine ⟨cinv_im hlt, ?_⟩
    rcases hq.1.eq_or_lt with rfl | h0
    · rw [Jf, ite_eq_left le_rfl, ite_eq_left h]
    · rw [Jf, ite_eq_right (not_le.2 h0), lam'_one hδ hq.2.le, S.Φ_eq q ⟨h0, hq'.2⟩ _ (cinv_im hlt)]
      have h1 : 1 - exp (lhat (L₀ q) (ϖ q) t) ≠ 0 := fun h2 => by rw [← sub_eq_zero.1 h2, norm_one] at hlt; exact lt_irrefl _ hlt
      have h2 : cay (cinv (exp (lhat (L₀ q) (ϖ q) t))) = exp (lhat (L₀ q) (ϖ q) t) := by
        have hI := I_ne_zero
        rw [cay, cinv, div_sub' h1, div_add' _ _ _ h1, div_div_div_cancel_right₀ h1, div_eq_iff]
        · ring
        · rw [show Complex.I * (1 + exp (lhat (L₀ q) (ϖ q) t)) + Complex.I * (1 - exp (lhat (L₀ q) (ϖ q) t)) = 2 * Complex.I by ring]
          exact mul_ne_zero two_ne_zero hI
      rw [h2]; push_cast; congr 3; ring
  constructor
  · exact fun h => (key (by linarith)).2
  · intro h
    split_ifs with h1
    · rw [(key (by linarith)).2, lhat_second h, exp_Lg (S.cay_ne hq' ⟨by linarith, by linarith⟩),
        cinv_cay (S.ϖ_im' hq' ⟨by linarith, by linarith⟩)]
    · have : t = 1 := by linarith [ht.2]
      rw [this, S.J_one (S.mem_q hq')]

lemma J_cont (S : Side Y c n ϑ d q₁ δ Ψ Φ L₀ θ ϖ u x) : ContinuousOn (fun p : ℝ × ℝ => Jf δ Ψ Φ L₀ θ ϖ x p.1 p.2) (Icc 0 q₁ ×ˢ Icc 0 1) := by
  have hδ := S.δ_pos
  rintro ⟨q, t⟩ ⟨hq, ht⟩
  simp only at hq ht
  rcases hq.1.eq_or_lt with rfl | h0
  · -- at the root
    have hsub : Ico 0 (δ / 4) ×ˢ Icc (0 : ℝ) 1 ⊆ Ico 0 δ ×ˢ Icc 0 1 := prod_mono (Ico_subset_Ico_right (by linarith)) subset_rfl
    have hA : ContinuousOn (fun p : ℝ × ℝ => Jf δ Ψ Φ L₀ θ ϖ x p.1 p.2) (Ico 0 (δ / 4) ×ˢ Icc 0 (1 / 2)) := by
      have h1 : ContinuousOn (fun p : ℝ × ℝ => Φ p.1 (cinv (exp (lhat (L₀ p.1) (ϖ p.1) p.2)))) (Ico 0 (δ / 4) ×ˢ Icc 0 (1 / 2)) := by
        have hs2 : Ico 0 (δ / 4) ×ˢ Icc (0 : ℝ) (1 / 2) ⊆ Ico 0 δ ×ˢ Icc 0 1 :=
          prod_mono (Ico_subset_Ico_right (by linarith)) (Icc_subset_Icc_right (by norm_num))
        have hlt : ∀ p ∈ Ico 0 (δ / 4) ×ˢ Icc (0 : ℝ) (1 / 2), ‖exp (lhat (L₀ p.1) (ϖ p.1) p.2)‖ < 1 := fun p hp => by
          rw [norm_exp]; exact Real.exp_lt_one_iff.2 ((S.lhat_re (hs2 hp).1 (hs2 hp).2).2 hp.2.2)
        have h2 : ContinuousOn (fun p : ℝ × ℝ => exp (lhat (L₀ p.1) (ϖ p.1) p.2)) (Ico 0 (δ / 4) ×ˢ Icc 0 (1 / 2)) := (S.lhat_cont.mono hs2).cexp
        have h3 : ContinuousOn (fun p : ℝ × ℝ => cinv (exp (lhat (L₀ p.1) (ϖ p.1) p.2))) (Ico 0 (δ / 4) ×ˢ Icc 0 (1 / 2)) :=
          (continuousOn_const.mul (continuousOn_const.add h2)).div (continuousOn_const.sub h2) fun p hp h4 => by
            have := hlt p hp; rw [← sub_eq_zero.1 h4, norm_one] at this; exact lt_irrefl _ this
        exact S.Φ_cont.comp (continuousOn_fst.prodMk h3) fun p hp => ⟨(hs2 hp).1, cinv_im (hlt p hp)⟩
      exact h1.congr fun p (hp : p ∈ Ico 0 (δ / 4) ×ˢ Icc (0 : ℝ) (1 / 2)) => (S.J_near hp.1 ⟨hp.2.1, by linarith [hp.2.2]⟩).1 hp.2.2
    have hB : ContinuousOn (fun p : ℝ × ℝ => Jf δ Ψ Φ L₀ θ ϖ x p.1 p.2) (Ico 0 (δ / 4) ×ˢ Icc (1 / 2) 1) := by
      have h1 := S.Φϖ_cont.comp (f := fun p : ℝ × ℝ => (p.1, 2 * p.2 - 1)) (s := Ico 0 (δ / 4) ×ˢ Icc (1 / 2) 1) (by fun_prop) fun p hp =>
        ⟨⟨hp.1.1, by linarith [hp.1.2]⟩, by linarith [hp.2.1], by linarith [hp.2.2]⟩
      exact h1.congr fun p (hp : p ∈ Ico 0 (δ / 4) ×ˢ Icc (1 / 2 : ℝ) 1) => (S.J_near hp.1 ⟨by linarith [hp.2.1], hp.2.2⟩).2 hp.2.1
    have hAB : ContinuousOn (fun p : ℝ × ℝ => Jf δ Ψ Φ L₀ θ ϖ x p.1 p.2) (Ico 0 (δ / 4) ×ˢ Icc 0 1) := by
      have h1 : ∀ p ∈ Ico 0 (δ / 4) ×ˢ Icc (0 : ℝ) 1, ContinuousWithinAt (fun p : ℝ × ℝ => Jf δ Ψ Φ L₀ θ ϖ x p.1 p.2) (Ico 0 (δ / 4) ×ˢ Icc 0 (1 / 2)) p := by
        intro p hp
        by_cases h2 : p.2 ≤ 1 / 2
        · exact hA p ⟨hp.1, hp.2.1, h2⟩
        · refine continuousWithinAt_of_notMem_closure fun h3 => h2 ?_
          exact closure_minimal (s := Ico 0 (δ / 4) ×ˢ Icc (0 : ℝ) (1 / 2)) (t := {p : ℝ × ℝ | p.2 ≤ 1 / 2}) (fun p hp => hp.2.2) (isClosed_le continuous_snd continuous_const) h3
      have h1' : ∀ p ∈ Ico 0 (δ / 4) ×ˢ Icc (0 : ℝ) 1, ContinuousWithinAt (fun p : ℝ × ℝ => Jf δ Ψ Φ L₀ θ ϖ x p.1 p.2) (Ico 0 (δ / 4) ×ˢ Icc (1 / 2) 1) p := by
        intro p hp
        by_cases h2 : 1 / 2 ≤ p.2
        · exact hB p ⟨hp.1, h2, hp.2.2⟩
        · refine continuousWithinAt_of_notMem_closure fun h3 => h2 ?_
          exact closure_minimal (s := Ico 0 (δ / 4) ×ˢ Icc (1 / 2 : ℝ) 1) (t := {p : ℝ × ℝ | 1 / 2 ≤ p.2}) (fun p hp => hp.2.1) (isClosed_le continuous_const continuous_snd) h3
      intro p hp
      have := (h1 p hp).union (h1' p hp)
      rwa [← prod_union, Icc_union_Icc_eq_Icc (by norm_num) (by norm_num)] at this
    refine (hAB (0, t) ⟨⟨le_rfl, by linarith⟩, ht⟩).mono_of_mem_nhdsWithin ?_
    have h1 : (Iio (δ / 4) ×ˢ (univ : Set ℝ)) ∈ 𝓝 ((0 : ℝ), t) := (isOpen_Iio.prod isOpen_univ).mem_nhds ⟨by simp only [mem_Iio]; linarith, mem_univ _⟩
    filter_upwards [mem_nhdsWithin_of_mem_nhds h1, self_mem_nhdsWithin] with p h2 h3
    exact ⟨⟨h3.1.1, h2.1⟩, h3.2⟩
  · -- away from the root
    have hC : ContinuousOn (fun p : ℝ × ℝ => Jf δ Ψ Φ L₀ θ ϖ x p.1 p.2) (Ioc 0 q₁ ×ˢ Icc 0 1) := by
      have h2 : ContinuousOn (fun p : ℝ × ℝ => (1 - (lam' δ p.1 : ℂ)) * ell (L₀ p.1) (θ p.1) p.2 + (lam' δ p.1 : ℂ) * lhat (L₀ p.1) (ϖ p.1) p.2)
          (Ioc 0 q₁ ×ˢ Icc 0 1) := by
        have hl : Continuous fun p : ℝ × ℝ => (lam' δ p.1 : ℂ) := continuous_ofReal.comp ((continuous_lam' δ).comp continuous_fst)
        have hL : ContinuousOn (fun p : ℝ × ℝ => L₀ p.1) (Ioc 0 q₁ ×ˢ Icc 0 1) := S.L_cont.comp continuousOn_fst fun p hp => ⟨hp.1.1.le, hp.1.2⟩
        have hθ : ContinuousOn (fun p : ℝ × ℝ => (θ p.1 : ℂ)) (Ioc 0 q₁ ×ˢ Icc 0 1) :=
          continuous_ofReal.comp_continuousOn (S.θ_cont.comp continuousOn_fst fun p hp => hp.1)
        have he : ContinuousOn (fun p : ℝ × ℝ => ell (L₀ p.1) (θ p.1) p.2) (Ioc 0 q₁ ×ˢ Icc 0 1) := by
          have m1 : Continuous fun p : ℝ × ℝ => ((min (2 * p.2) 1 : ℝ) : ℂ) := continuous_ofReal.comp (by fun_prop)
          have m2 : Continuous fun p : ℝ × ℝ => ((max (2 * p.2 - 1) 0 : ℝ) : ℂ) := continuous_ofReal.comp (by fun_prop)
          exact (hL.add (m1.continuousOn.mul (continuousOn_const.sub hL))).add (m2.continuousOn.mul ((hθ.sub continuousOn_const).mul continuousOn_const))
        refine ((continuousOn_const.sub hl.continuousOn).mul he).add ?_
        -- the second term vanishes for `q ≥ δ`
        rintro ⟨q', t'⟩ ⟨hq', ht'⟩
        simp only at hq' ht'
        rcases lt_or_ge q' δ with h | h
        · have h3 := (hl.continuousOn (s := Ico 0 δ ×ˢ Icc (0 : ℝ) 1)).mul S.lhat_cont
          refine (h3 (q', t') ⟨⟨hq'.1.le, h⟩, ht'⟩).mono_of_mem_nhdsWithin ?_
          have h1 : (Iio δ ×ˢ (univ : Set ℝ)) ∈ 𝓝 (q', t') := (isOpen_Iio.prod isOpen_univ).mem_nhds ⟨h, mem_univ _⟩
          filter_upwards [mem_nhdsWithin_of_mem_nhds h1, self_mem_nhdsWithin] with p h2 h3
          exact ⟨⟨h3.1.1.le, h2.1⟩, h3.2⟩
        · refine ContinuousAt.continuousWithinAt ?_
          refine (continuousAt_const (y := (0 : ℂ))).congr ?_
          have h1 : (Ioi (δ / 2) ×ˢ (univ : Set ℝ)) ∈ 𝓝 (q', t') :=
            (isOpen_Ioi.prod isOpen_univ).mem_nhds ⟨by simp only [mem_Ioi]; linarith, mem_univ _⟩
          filter_upwards [h1] with p h2
          rw [lam'_zero' hδ (mem_Ioi.1 h2.1).le]; push_cast; ring
      have h3 : ContinuousOn (fun p : ℝ × ℝ => chi p.1 (exp ((1 - (lam' δ p.1 : ℂ)) * ell (L₀ p.1) (θ p.1) p.2 + (lam' δ p.1 : ℂ) * lhat (L₀ p.1) (ϖ p.1) p.2)))
          (Ioc 0 q₁ ×ˢ Icc 0 1) := by
        have h4 := h2.cexp
        have h5 : ContinuousOn (fun p : ℝ × ℝ => (p.1 : ℂ)) (Ioc 0 q₁ ×ˢ Icc 0 1) := (continuous_ofReal.comp continuous_fst).continuousOn
        exact ((continuousOn_const.sub h4).sub (h5.mul (continuousOn_const.add h4))).div ((continuousOn_const.sub h4).add (h5.mul (continuousOn_const.add h4)))
          fun p hp => chi_den_ne hp.1.1 (hp.1.2.trans S.q₁_lt.le) (norm_exp_le (S.mix_re hp.1 hp.2))
      refine (S.Ψ_cont.comp (continuousOn_fst.prodMk h3) fun p hp => ⟨hp.1, mem_closedBall_zero_iff.2
        (norm_chi_le hp.1.1 (hp.1.2.trans S.q₁_lt.le) (norm_exp_le (S.mix_re hp.1 hp.2)))⟩).congr fun p hp => ?_
      simp only [Jf]; rw [ite_eq_right (not_le.2 hp.1.1)]; rfl
    refine (hC (q, t) ⟨⟨h0, hq.2⟩, ht⟩).mono_of_mem_nhdsWithin ?_
    have h1 : (Ioi 0 ×ˢ (univ : Set ℝ)) ∈ 𝓝 (q, t) := (isOpen_Ioi.prod isOpen_univ).mem_nhds ⟨h0, mem_univ _⟩
    filter_upwards [mem_nhdsWithin_of_mem_nhds h1, self_mem_nhdsWithin] with p h2 h3
    exact ⟨⟨h2.1, h3.1.2⟩, h3.2⟩

end Side

end MLC.Centers
end
