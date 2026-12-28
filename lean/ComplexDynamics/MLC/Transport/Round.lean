/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Transport.Lifting

@[expose] public section

/-! # Transport, Round

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate ENNReal

namespace MLC.Transport
open MLC.FinOrb

/-! ## 4. Round disks (Lemma 12.4, small `k`) -/

section Round

/-- **(2.8) over a half disk**: there is an absolute exponent `E` such that a function on the unit disk that omits `0` and `1`
and is at most `x^E` at `0` is less than `x` on the half disk, for `x ≤ 1/3`. (In the paper `E = 3` up to a constant factor,
from the sharp form of (2.8); here `(2.8)` comes from Schottky's theorem, `MLC.Delay.step`.) -/
theorem half_disk_small (hS : MLC.Near.Schottky) : ∃ E : ℝ, 3 ≤ E ∧ ∀ q : ℂ → ℂ, DifferentiableOn ℂ q (ball 0 1) →
    (∀ s ∈ ball (0 : ℂ) 1, q s ≠ 0 ∧ q s ≠ 1) → ∀ x : ℝ, 0 < x → x ≤ 1 / 3 → ‖q 0‖ ≤ x ^ E →
    ∀ s ∈ ball (0 : ℂ) (1 / 2), ‖q s‖ < x := by
  obtain ⟨Λ, hΛ, hst⟩ := MLC.Delay.step hS
  refine ⟨2 * Λ ^ 2 + 3, by nlinarith, fun q hq h01 x hx0 hx hq0 => ?_⟩
  have hU : ∀ s ∈ ball (0 : ℂ) (1 / 2), MLC.Delay.U (q 0) ≤ Λ ^ 2 * MLC.Delay.U (q s) := fun s hs => by
    rw [mem_ball_zero_iff] at hs
    have hs2 : ‖s / 2‖ < 1 / 4 := by rw [norm_div, RCLike.norm_ofNat]; linarith
    have hb1 : ball (s / 2) (1 / 2) ⊆ ball (0 : ℂ) 1 := fun z hz => by
      rw [mem_ball_iff_norm] at hz; rw [mem_ball_zero_iff]
      calc ‖z‖ = ‖(z - s / 2) + s / 2‖ := by ring_nf
        _ ≤ ‖z - s / 2‖ + ‖s / 2‖ := norm_add_le _ _
        _ < 1 := by linarith
    have hb2 : ball s (1 / 2) ⊆ ball (0 : ℂ) 1 := fun z hz => by
      rw [mem_ball_iff_norm] at hz; rw [mem_ball_zero_iff]
      calc ‖z‖ = ‖(z - s) + s‖ := by ring_nf
        _ ≤ ‖z - s‖ + ‖s‖ := norm_add_le _ _
        _ < 1 := by linarith
    have e1 := hst q (s / 2) (1 / 2) (by norm_num) (hq.mono hb1) (fun z hz => h01 z (hb1 hz)) 0 (by
      rw [mem_ball_iff_norm, zero_sub, norm_neg]; linarith)
    have e2 := hst q s (1 / 2) (by norm_num) (hq.mono hb2) (fun z hz => h01 z (hb2 hz)) (s / 2) (by
      rw [mem_ball_iff_norm, show s / 2 - s = -(s / 2) by ring, norm_neg]; linarith)
    calc MLC.Delay.U (q 0) ≤ Λ * MLC.Delay.U (q (s / 2)) := e1
      _ ≤ Λ * (Λ * MLC.Delay.U (q s)) := by gcongr
      _ = Λ ^ 2 * MLC.Delay.U (q s) := by ring
  have hlx : 1 ≤ Real.log (1 / x) := by
    rw [Real.le_log_iff_exp_le (by positivity), le_div_iff₀ hx0]
    have := Real.exp_one_lt_d9; nlinarith
  -- at `0`: `log |q 0| ≤ -E log (1/x)`
  have hq00 : 0 < ‖q 0‖ := norm_pos_iff.2 (h01 0 (mem_ball_self one_pos)).1
  have hlog0 : Real.log ‖q 0‖ ≤ -((2 * Λ ^ 2 + 3) * Real.log (1 / x)) := by
    have := Real.log_le_log hq00 hq0
    rw [Real.log_rpow hx0, one_div, Real.log_inv] at *; linarith
  -- everywhere on the half disk `|log |q s|| > log (1/x)`
  have hbig : ∀ s ∈ ball (0 : ℂ) (1 / 2), Real.log (1 / x) < |Real.log ‖q s‖| := fun s hs => by
    have h1 := hU s hs
    unfold MLC.Delay.U at h1
    rw [abs_of_nonpos (by nlinarith)] at h1
    by_contra hc; push Not at hc
    nlinarith
  -- the sign is constant, by connectedness
  have hsub : ball (0 : ℂ) (1 / 2) ⊆ ball 0 1 := ball_subset_ball (by norm_num)
  have hcont : ContinuousOn (fun s => Real.log ‖q s‖) (ball 0 (1 / 2)) :=
    ((hq.continuousOn.mono hsub).norm).log fun s hs => (norm_pos_iff.2 (h01 s (hsub hs)).1).ne'
  have hneg : ∀ s ∈ ball (0 : ℂ) (1 / 2), Real.log ‖q s‖ < 0 := by
    by_contra hc; push Not at hc
    obtain ⟨s, hs, hs0⟩ := hc
    have hconn : IsPreconnected (ball (0 : ℂ) (1 / 2)) := (convex_ball _ _).isPreconnected
    obtain ⟨t, ht, ht0⟩ := hconn.intermediate_value₂ (mem_ball_self (by norm_num)) hs hcont continuousOn_const
      (show Real.log ‖q 0‖ ≤ 0 by nlinarith) hs0
    have := hbig t ht
    rw [ht0, abs_zero] at this; linarith
  intro s hs
  have h1 := hbig s hs
  rw [abs_of_neg (hneg s hs)] at h1
  have hqs : 0 < ‖q s‖ := norm_pos_iff.2 (h01 s (hsub hs)).1
  rw [one_div, Real.log_inv] at h1
  have : Real.log ‖q s‖ < Real.log x := by linarith
  exact (Real.log_lt_log_iff hqs hx0).1 this

variable {c α : ℂ} {n : ℕ} {r : ℝ}

/-- the branch of `F⁻¹` that fixes `α` on a round disk without critical values of `F = f_c^n` -/
lemma round_branch (hr : 0 < r) (hα : (f c)^[n] α = α) (hav : ∀ z ∈ ball α r, ∀ l, 1 ≤ l → l ≤ n → z ≠ (f c)^[l] 0) :
    ∃ g : ℂ → ℂ, DifferentiableOn ℂ g (ball α r) ∧ g α = α ∧ ∀ z ∈ ball α r, (f c)^[n] (g z) = z := by
  obtain ⟨G, h1, h2, h3⟩ := root_section (c := fun _ => c) isOpen_ball (convex_ball α r) (differentiableOn_const c) n
    (Γ := id) differentiableOn_id (fun z hz l hl hln => hav z hz l hl hln) (mem_ball_self hr) (b := α) hα
  exact ⟨G, h1, h2, h3⟩

/-- **Koebe's growth theorem for the branch**, in the form used by `round_disk_contraction` -/
lemma round_koebe (hr : 0 < r) {g : ℂ → ℂ} (hg : DifferentiableOn ℂ g (ball α r)) (hgα : g α = α)
    (hgi : ∀ z ∈ ball α r, (f c)^[n] (g z) = z) :
    deriv g α = (deriv (f c)^[n] α)⁻¹ ∧
    ∀ z, ‖z - α‖ < r → ‖g z - α‖ ≤ ‖deriv g α‖ * ‖z - α‖ / (1 - ‖z - α‖ / r) ^ 2 := by
  have hαm : α ∈ ball α r := mem_ball_self hr
  have hgd : HasDerivAt g (deriv g α) α := (hg.differentiableAt (isOpen_ball.mem_nhds hαm)).hasDerivAt
  have hF : HasDerivAt (f c)^[n] (deriv (f c)^[n] α) (g α) := by
    rw [hgα]; exact (iter_deriv c α n).differentiableAt.hasDerivAt
  have hcomp := hF.comp α hgd
  have hid : HasDerivAt ((f c)^[n] ∘ g) 1 α := by
    refine (hasDerivAt_id α).congr_of_eventuallyEq ?_
    filter_upwards [isOpen_ball.mem_nhds hαm] with z hz using hgi z hz
  have h1 : deriv (f c)^[n] α * deriv g α = 1 := hcomp.unique hid
  have hne : deriv (f c)^[n] α ≠ 0 := left_ne_zero_of_mul_eq_one h1
  refine ⟨eq_inv_of_mul_eq_one_right h1, fun z hz => ?_⟩
  -- rescale to the unit disk
  have hr' : (r : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
  have hm : ∀ w ∈ ball (0 : ℂ) 1, α + r * w ∈ ball α r := fun w hw => by
    rw [mem_ball_iff_norm, add_sub_cancel_left, norm_mul, norm_real, Real.norm_of_nonneg hr.le]
    exact mul_lt_of_lt_one_right hr (by simpa using hw)
  obtain ⟨φ, hφdef⟩ : ∃ φ : ℂ → ℂ, φ = fun w => g (α + r * w) := ⟨_, rfl⟩
  have hφ : DifferentiableOn ℂ φ (ball 0 1) := hφdef ▸ hg.comp (by fun_prop) hm
  have hφi : InjOn φ (ball 0 1) := fun u hu v hv h => by
    have := congrArg (f c)^[n] h
    simp only [hφdef] at this
    rw [hgi _ (hm u hu), hgi _ (hm v hv)] at this
    exact mul_left_cancel₀ hr' (add_left_cancel this)
  have hφ0 : deriv φ 0 = r * deriv g α := by
    have h3 : HasDerivAt (fun w : ℂ => α + r * w) (r * 1) 0 := ((hasDerivAt_id (0 : ℂ)).const_mul (r : ℂ)).const_add α
    have h2 := HasDerivAt.comp_of_eq (x := (0 : ℂ)) hgd h3 (by simp)
    rw [hφdef]; exact h2.deriv.trans (by ring)
  obtain ⟨w, hwdef⟩ : ∃ w : ℂ, w = (z - α) / r := ⟨_, rfl⟩
  have hw : ‖w‖ = ‖z - α‖ / r := by rw [hwdef, norm_div, norm_real, Real.norm_of_nonneg hr.le]
  have hw1 : ‖w‖ < 1 := by rw [hw, div_lt_one hr]; exact hz
  have hgr := MLC.Koebe.growth hφ hφi hw1
  have e1 : φ w = g z := by
    rw [hφdef, hwdef]; dsimp only; congr 1; rw [mul_div_cancel₀ _ hr']; ring
  have e2 : φ 0 = α := by rw [hφdef]; simp [hgα]
  rw [e1, e2, hφ0, hw, norm_mul, norm_real, Real.norm_of_nonneg hr.le] at hgr
  calc ‖g z - α‖ ≤ r * ‖deriv g α‖ * (‖z - α‖ / r) / (1 - ‖z - α‖ / r) ^ 2 := hgr
    _ = ‖deriv g α‖ * ‖z - α‖ / (1 - ‖z - α‖ / r) ^ 2 := by rw [mul_assoc, mul_div_assoc', mul_div_assoc', mul_div_cancel_left₀ _ hr.ne']

/-- **The round disk captures**: with `(7.1)`, `|F'(α)|⁻¹ ≤ 1 - 2y`, the branch contracts distances to `α` by `1 - y` on the
disk of radius `y r / 4` [Jas26b, p. 60]. -/
lemma round_contract (hr : 0 < r) {g : ℂ → ℂ} (hg : DifferentiableOn ℂ g (ball α r)) (hgα : g α = α)
    (hgi : ∀ z ∈ ball α r, (f c)^[n] (g z) = z) {y : ℝ} (hy0 : 0 ≤ y) (hy : y ≤ 1 / 2)
    (h71 : ‖deriv (f c)^[n] α‖⁻¹ ≤ 1 - 2 * y) : ∀ z, ‖z - α‖ ≤ y / 4 * r → ‖g z - α‖ ≤ (1 - y) * ‖z - α‖ := by
  obtain ⟨hd, hk⟩ := round_koebe hr hg hgα hgi
  exact MLC.LoopLength.round_disk_contraction hr hy0 hy (by rw [hd, norm_inv]; exact h71) hk

/-- iterates of a contraction about `α` -/
lemma iter_contract {g : ℂ → ℂ} {q R : ℝ} (hq0 : 0 ≤ q) (hq1 : q ≤ 1) (hg : ∀ z, ‖z - α‖ ≤ R → ‖g z - α‖ ≤ q * ‖z - α‖) :
    ∀ m : ℕ, ∀ z, ‖z - α‖ ≤ R → ‖g^[m] z - α‖ ≤ q ^ m * ‖z - α‖ := by
  intro m
  induction m with
  | zero => intro z _; simp
  | succ m ih =>
    intro z hz
    rw [Function.iterate_succ_apply']
    have h1 := ih z hz
    have h2 : ‖g^[m] z - α‖ ≤ R := h1.trans ((mul_le_of_le_one_left (norm_nonneg _) (pow_le_one₀ hq0 hq1)).trans hz)
    calc ‖g (g^[m] z) - α‖ ≤ q * ‖g^[m] z - α‖ := hg _ h2
      _ ≤ q * (q ^ m * ‖z - α‖) := by gcongr
      _ = q ^ (m + 1) * ‖z - α‖ := by ring

end Round

end MLC.Transport
