/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Transport.Capture

@[expose] public section

/-! # Transport, Small Steps

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate ENNReal

namespace MLC.Transport
open MLC.FinOrb

/-! ## 9. Round disks over a step (Lemma 12.4, small `k`) -/

/-- Koebe's growth theorem on a disk `D(a, r)` -/
lemma koebe_ball {g : ℂ → ℂ} {a : ℂ} {r : ℝ} (hr : 0 < r) (hg : DifferentiableOn ℂ g (ball a r)) (hi : InjOn g (ball a r))
    {z : ℂ} (hz : ‖z - a‖ < r) : ‖g z - g a‖ ≤ ‖deriv g a‖ * ‖z - a‖ / (1 - ‖z - a‖ / r) ^ 2 := by
  have hr' : (r : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
  have hm : ∀ w ∈ ball (0 : ℂ) 1, a + r * w ∈ ball a r := fun w hw => by
    rw [mem_ball_iff_norm, add_sub_cancel_left, norm_mul, norm_real, Real.norm_of_nonneg hr.le]
    exact mul_lt_of_lt_one_right hr (by simpa using hw)
  have hgd : HasDerivAt g (deriv g a) a := (hg.differentiableAt (isOpen_ball.mem_nhds (mem_ball_self hr))).hasDerivAt
  obtain ⟨φ, hφdef⟩ : ∃ φ : ℂ → ℂ, φ = fun w => g (a + r * w) := ⟨_, rfl⟩
  have hφ : DifferentiableOn ℂ φ (ball 0 1) := hφdef ▸ hg.comp (by fun_prop) hm
  have hφi : InjOn φ (ball 0 1) := fun u hu v hv h => by
    simp only [hφdef] at h
    exact mul_left_cancel₀ hr' (add_left_cancel (hi (hm u hu) (hm v hv) h))
  have hφ0 : deriv φ 0 = r * deriv g a := by
    have h3 : HasDerivAt (fun w : ℂ => a + r * w) (r * 1) 0 := ((hasDerivAt_id (0 : ℂ)).const_mul (r : ℂ)).const_add a
    have h2 := HasDerivAt.comp_of_eq (x := (0 : ℂ)) hgd h3 (by simp)
    rw [hφdef]; exact h2.deriv.trans (by ring)
  obtain ⟨w, hwdef⟩ : ∃ w : ℂ, w = (z - a) / r := ⟨_, rfl⟩
  have hw : ‖w‖ = ‖z - a‖ / r := by rw [hwdef, norm_div, norm_real, Real.norm_of_nonneg hr.le]
  have hw1 : ‖w‖ < 1 := by rw [hw, div_lt_one hr]; exact hz
  have hgr := MLC.Koebe.growth hφ hφi hw1
  have e1 : φ w = g z := by rw [hφdef, hwdef]; dsimp only; congr 1; rw [mul_div_cancel₀ _ hr']; ring
  have e2 : φ 0 = g a := by rw [hφdef]; simp
  rw [e1, e2, hφ0, hw, norm_mul, norm_real, Real.norm_of_nonneg hr.le] at hgr
  calc ‖g z - g a‖ ≤ r * ‖deriv g a‖ * (‖z - a‖ / r) / (1 - ‖z - a‖ / r) ^ 2 := hgr
    _ = ‖deriv g a‖ * ‖z - a‖ / (1 - ‖z - a‖ / r) ^ 2 := by
      rw [mul_assoc, mul_div_assoc', mul_div_assoc', mul_div_cancel_left₀ _ hr.ne']

/-- **The round disk at one parameter** [Jas26b, p. 60]: `r` is the least distance from `α` to the marks `z_1, …, z_{M}`,
`M ≥ n`, and `g` is a branch of `F⁻¹` on `D(α, r)` that fixes `α`; with (7.1), `|F'(α)|⁻¹ ≤ 1 - 2y`. -/
structure RoundAt (O : Obj) (μ : ℂ) (M : ℕ) (r : ℝ) (g : ℂ → ℂ) (y : ℝ) : Prop where
  pos : 0 < r
  le : ∀ i, 1 ≤ i → i ≤ M → r ≤ ‖O.z i μ - O.α μ‖
  eq : ∃ i, 1 ≤ i ∧ i ≤ M ∧ r = ‖O.z i μ - O.α μ‖
  nM : O.n ≤ M
  diff : DifferentiableOn ℂ g (ball (O.α μ) r)
  fix : g (O.α μ) = O.α μ
  inv : ∀ z ∈ ball (O.α μ) r, O.F μ (g z) = z
  eq71 : ‖deriv (O.F μ) (O.α μ)‖⁻¹ ≤ 1 - 2 * y

namespace RoundAt
variable {O : Obj} {μ : ℂ} {M : ℕ} {r : ℝ} {g : ℂ → ℂ} {y : ℝ} (R : RoundAt O μ M r g y)
include R

lemma avoid : ∀ z ∈ ball (O.α μ) r, ∀ l, 1 ≤ l → l ≤ O.n → z ≠ O.z l μ := fun z hz l hl hln h => by
  have := R.le l hl (hln.trans R.nM)
  rw [mem_ball_iff_norm, h] at hz; linarith

lemma contract (hy0 : 0 ≤ y) (hy : y ≤ 1 / 2) : ∀ z, ‖z - O.α μ‖ ≤ y / 4 * r → ‖g z - O.α μ‖ ≤ (1 - y) * ‖z - O.α μ‖ :=
  round_contract R.pos R.diff R.fix R.inv hy0 hy R.eq71

/-- the round disk `D(α, x r)`, `x ≤ y/4`, is a domain for the capture -/
lemma domain (hy0 : 0 < y) (hy : y ≤ 1 / 2) {x : ℝ} (hx0 : 0 < x) (hx : x ≤ y / 4) :
    O.α μ ∈ ball (O.α μ) (x * r) ∧ ContinuousOn g (ball (O.α μ) (x * r)) ∧
    MapsTo g (ball (O.α μ) (x * r)) (ball (O.α μ) (x * r)) ∧ (∀ z ∈ ball (O.α μ) (x * r), O.F μ (g z) = z) ∧
    g (O.α μ) = O.α μ ∧ ∀ z ∈ ball (O.α μ) (x * r), Tendsto (fun m => g^[m] z) atTop (𝓝 (O.α μ)) := by
  have hr := R.pos
  have hx1 : x < 1 := by linarith
  have hsub : ball (O.α μ) (x * r) ⊆ ball (O.α μ) r := ball_subset_ball (by nlinarith)
  have hc := R.contract hy0.le hy
  have hle : ∀ z ∈ ball (O.α μ) (x * r), ‖z - O.α μ‖ ≤ y / 4 * r := fun z hz => by
    rw [mem_ball_iff_norm] at hz; nlinarith
  refine ⟨mem_ball_self (by positivity), R.diff.continuousOn.mono hsub, fun z hz => ?_, fun z hz => R.inv z (hsub hz), R.fix,
    fun z hz => ?_⟩
  · have h1 := hc z (hle z hz)
    rw [mem_ball_iff_norm] at hz ⊢
    calc ‖g z - O.α μ‖ ≤ (1 - y) * ‖z - O.α μ‖ := h1
      _ ≤ 1 * ‖z - O.α μ‖ := by gcongr; linarith
      _ < x * r := by rwa [one_mul]
  · have h2 := iter_contract (α := O.α μ) (by linarith) (by linarith) hc
    rw [tendsto_iff_norm_sub_tendsto_zero]
    refine squeeze_zero (fun m => norm_nonneg _) (fun m => h2 m z (hle z hz)) ?_
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by linarith : 0 ≤ 1 - y) (by linarith)).mul_const ‖z - O.α μ‖

/-- the same branch serves a smaller radius, formed with more marks -/
lemma mono {M' : ℕ} {r' : ℝ} (hr' : 0 < r') (hrr : r' ≤ r) (hM : M ≤ M')
    (hle : ∀ i, 1 ≤ i → i ≤ M' → r' ≤ ‖O.z i μ - O.α μ‖) (heq : ∃ i, 1 ≤ i ∧ i ≤ M' ∧ r' = ‖O.z i μ - O.α μ‖) :
    RoundAt O μ M' r' g y :=
  ⟨hr', hle, heq, R.nM.trans hM, R.diff.mono (ball_subset_ball hrr), R.fix, fun z hz => R.inv z (ball_subset_ball hrr hz), R.eq71⟩

end RoundAt

/-- capture by round disks: shrinking the radius from `x r` to `x' r` takes `m` turns if `(1 - y)^m x ≤ x'` -/
theorem round_shrink {O : Obj} {Dm : Set ℂ} {N : ℕ} (B : Basic O Dm N) (hN : 1 ≤ N) {μ : ℂ} (hμ : μ ∈ Dm) {M : ℕ} {r : ℝ}
    {g : ℂ → ℂ} {y x x' : ℝ} (R : RoundAt O μ M r g y) (hy0 : 0 < y) (hy : y ≤ 1 / 2) (hx0 : 0 < x') (hx : x ≤ y / 4)
    (hxx : x' ≤ x) {j m : ℕ} (hjm : j + m ≤ N) (hm : (1 - y) ^ m * x ≤ x')
    (hcap : Captures (O.F μ) O.n (O.α μ) (fun σ d => O.y σ d μ) (ball (O.α μ) (x * r)) j g) :
    Captures (O.F μ) O.n (O.α μ) (fun σ d => O.y σ d μ) (ball (O.α μ) (x' * r)) (j + m) g := by
  have hr := R.pos
  have hdom := R.domain hy0 hy hx0 (hxx.trans hx)
  have hc := R.contract hy0.le hy
  have h2 := iter_contract (α := O.α μ) (by linarith) (by linarith) hc
  refine hcap.shrink (B.raysAt hμ hN) le_rfl hjm (ball_subset_ball (by nlinarith)) hdom.1 hdom.2.2.1 fun z hz => ?_
  rw [mem_ball_iff_norm] at hz ⊢
  have h3 := h2 m z (by nlinarith)
  calc ‖g^[m] z - O.α μ‖ ≤ (1 - y) ^ m * ‖z - O.α μ‖ := h3
    _ < (1 - y) ^ m * (x * r) := by
      have : 0 < (1 - y) ^ m := pow_pos (by linarith) m
      gcongr
    _ ≤ x' * r := by nlinarith

/-- **Lemma 12.4, a step, small `k`** [Jas26b, p. 60]: if the arcs lie within `x^E r` of `α` at the start of a step, they lie
within `x r` on its half disk, by (2.8) for the ratios `(y - α)/(z_i - α)`, which omit `0` and `1` by the heights; and the
equation for `g` persists along the radial paths. `E` is the exponent of `half_disk_small`. -/
theorem step_small {O : Obj} {Dm : Set ℂ} {N : ℕ} (B : Basic O Dm N) (_hN : 1 ≤ N) {E : ℝ}
    (hE : ∀ q : ℂ → ℂ, DifferentiableOn ℂ q (ball 0 1) → (∀ s ∈ ball (0 : ℂ) 1, q s ≠ 0 ∧ q s ≠ 1) → ∀ x : ℝ, 0 < x →
      x ≤ 1 / 3 → ‖q 0‖ ≤ x ^ E → ∀ s ∈ ball (0 : ℂ) (1 / 2), ‖q s‖ < x)
    {φ : ℂ → ℂ} (hφ : DifferentiableOn ℂ φ (ball 0 1)) (hφm : ∀ s ∈ ball (0 : ℂ) 1, φ s ∈ Dm) {M : ℕ}
    (hM : M + (N + 2) * O.n ≤ 4 * N * O.n) (hzα : ∀ s ∈ ball (0 : ℂ) 1, ∀ i, 1 ≤ i → i ≤ M → O.z i (φ s) ≠ O.α (φ s))
    {r : ℂ → ℝ} {g : ℂ → ℂ → ℂ} {y x : ℝ} (hround : ∀ s ∈ ball (0 : ℂ) (1 / 2), RoundAt O (φ s) M (r (φ s)) (g (φ s)) y)
    (hy0 : 0 < y) (hy : y ≤ 1 / 2) (hx0 : 0 < x) (hx : x ≤ y / 4) {j : ℕ} (hj : j ≤ N)
    (hcap : Captures (O.F (φ 0)) O.n (O.α (φ 0)) (fun σ d => O.y σ d (φ 0)) (ball (O.α (φ 0)) (x ^ E * r (φ 0))) j (g (φ 0))) :
    ∀ s ∈ ball (0 : ℂ) (1 / 2), Captures (O.F (φ s)) O.n (O.α (φ s)) (fun σ d => O.y σ d (φ s)) (ball (O.α (φ s)) (x * r (φ s)))
      j (g (φ s)) := by
  have hn := B.n_pos
  have hmS : ∀ s ∈ ball (0 : ℂ) (1 / 2), φ s ∈ Dm := fun s hs => hφm s (half_sub hs)
  have h00 : (0 : ℂ) ∈ ball (0 : ℂ) (1 / 2) := mem_ball_self (by norm_num)
  have hdom := fun s hs => (hround s hs).domain hy0 hy hx0 hx
  have hDj : ∀ d ∈ Icc ((j * O.n : ℕ) : ℝ) ((j + 2) * O.n : ℕ), d ∈ Icc (0 : ℝ) ((N + 2) * O.n : ℕ) := fun d hd => by
    refine ⟨le_trans (Nat.cast_nonneg _) hd.1, hd.2.trans ?_⟩
    exact_mod_cast Nat.mul_le_mul_right _ (by omega)
  have hx3 : x ≤ 1 / 3 := by linarith
  -- the arcs stay within `x r`, by (2.8)
  have harcs : ∀ σ, ∀ d ∈ Icc ((j * O.n : ℕ) : ℝ) ((j + 2) * O.n : ℕ), ∀ s ∈ ball (0 : ℂ) (1 / 2),
      ‖O.y σ d (φ s) - O.α (φ s)‖ < x * r (φ s) := fun σ d hd s hs => by
    obtain ⟨i, hi1, hiM, hie⟩ := (hround s hs).eq
    have hd' := hDj d hd
    set q : ℂ → ℂ := fun t => (O.y σ d (φ t) - O.α (φ t)) / (O.z i (φ t) - O.α (φ t)) with hq
    have hden : ∀ t ∈ ball (0 : ℂ) 1, O.z i (φ t) - O.α (φ t) ≠ 0 := fun t ht => sub_ne_zero.2 (hzα t ht i hi1 hiM)
    have hqd : DifferentiableOn ℂ q (ball 0 1) :=
      ((((B.y_diff σ d hd').comp hφ hφm).sub ((B.v_diff 0).comp hφ hφm))).div
        (((B.z_diff i).comp hφ hφm).sub ((B.v_diff 0).comp hφ hφm)) hden
    have hq01 : ∀ t ∈ ball (0 : ℂ) 1, q t ≠ 0 ∧ q t ≠ 1 := fun t ht => by
      refine ⟨div_ne_zero (sub_ne_zero.2 (B.y_ne_v hd' (hφm t ht) 0)) (hden t ht), fun h => ?_⟩
      rw [hq, div_eq_one_iff_eq (hden t ht), sub_left_inj] at h
      exact B.y_ne_z hd' (hφm t ht) (j := i) (by omega) h
    have hq0 : ‖q 0‖ ≤ x ^ E := by
      obtain ⟨i0, -, -, -⟩ := (hround 0 h00).eq
      have h1 := hcap.arcs σ d hd
      rw [mem_ball_iff_norm] at h1
      have h2 := (hround 0 h00).le i hi1 hiM
      have h3 : 0 < ‖O.z i (φ 0) - O.α (φ 0)‖ := norm_pos_iff.2 (hden 0 zero_D)
      rw [hq]; dsimp only; rw [norm_div, div_le_iff₀ h3]
      have : 0 ≤ x ^ E := Real.rpow_nonneg hx0.le E
      nlinarith
    have h4 := hE q hqd hq01 x hx0 hx3 hq0 s hs
    have h5 : 0 < ‖O.z i (φ s) - O.α (φ s)‖ := norm_pos_iff.2 (hden s (half_sub hs))
    rw [hq] at h4; dsimp only at h4; rw [norm_div, div_lt_iff₀ h5] at h4
    rw [hie]; exact h4
  refine fun s hs => ⟨(hdom s hs).1, (hdom s hs).2.1, (hdom s hs).2.2.1, (hdom s hs).2.2.2.1, (hdom s hs).2.2.2.2.1,
    (hdom s hs).2.2.2.2.2, fun σ d hd => mem_ball_iff_norm.2 (harcs σ d hd s hs), fun σ d hd => ?_⟩
  have hd' : d ∈ Icc ((j * O.n : ℕ) : ℝ) ((j + 2) * O.n : ℕ) := ⟨hd.1, hd.2.trans (by
    exact_mod_cast Nat.mul_le_mul_right _ (by omega))⟩
  have hdn : d + O.n ∈ Icc (0 : ℝ) ((N + 2) * O.n : ℕ) := by
    have := hDj _ hd'; refine ⟨by linarith [this.1, (Nat.cast_nonneg O.n : (0 : ℝ) ≤ O.n)], ?_⟩
    have h1 := hd.2; push_cast at h1 ⊢
    have : (j : ℝ) + 1 ≤ N + 1 := by exact_mod_cast Nat.succ_le_succ hj
    nlinarith
  have hcφ : ContinuousOn (fun s => O.ψ (φ s)) (ball 0 (1 / 2)) :=
    (B.ψ_diff.continuousOn.comp hφ.continuousOn hφm).mono half_sub
  have hαc : ContinuousOn (fun s => O.α (φ s)) (ball 0 (1 / 2)) :=
    (((B.v_diff 0).continuousOn.comp hφ.continuousOn hφm).mono half_sub)
  have hyc : ContinuousOn (fun s => O.y σ d (φ s)) (ball 0 (1 / 2)) :=
    (((B.y_diff σ d (hDj d hd')).continuousOn.comp hφ.continuousOn hφm).mono half_sub)
  refine persist isOpen_ball (convex_ball _ _) h00 hcφ hαc (n := O.n) (fun s hs => B.F_α (hmS s hs))
    (U := fun s => ball (O.α (φ s)) (r (φ s))) (g := fun s => g (φ s)) (fun s hs => (hround s hs).diff.continuousOn)
    (fun s hs => (hround s hs).inv) (fun s hs => (hround s hs).fix) (fun s hs => (hround s hs).avoid)
    (y₁ := fun s => O.y σ d (φ s)) (y₂ := fun s => O.y σ (d + O.n) (φ s))
    (((B.y_diff σ _ hdn).continuousOn.comp hφ.continuousOn hφm).mono half_sub)
    (fun s hs => B.y_back σ d (φ s) (hmS s hs) (hDj d hd').1 (by have := hdn.2; linarith))
    (Γ := fun p => O.α (φ p.1) + (clamp p.2 : ℂ) * (O.y σ d (φ p.1) - O.α (φ p.1))) ?_ (fun s hs t => ?_)
    (fun s hs => by simp) (fun s hs => by simp) (hcap.eqn σ d hd) s hs
  · have hf : MapsTo Prod.fst (ball (0 : ℂ) (1 / 2) ×ˢ (univ : Set ℝ)) (ball 0 (1 / 2)) := fun p hp => hp.1
    exact (hαc.comp continuousOn_fst hf).add ((continuous_ofReal.comp (continuous_clamp.comp
      continuous_snd)).continuousOn.mul ((hyc.comp continuousOn_fst hf).sub (hαc.comp continuousOn_fst hf)))
  · have h1 := harcs σ d hd' s hs
    have hr := (hround s hs).pos
    rw [mem_ball_iff_norm, add_sub_cancel_left, norm_mul, Complex.norm_real, Real.norm_of_nonneg (clamp_mem t).1]
    calc clamp t * ‖O.y σ d (φ s) - O.α (φ s)‖ ≤ 1 * ‖O.y σ d (φ s) - O.α (φ s)‖ := by gcongr; exact (clamp_mem t).2
      _ < x * r (φ s) := by rwa [one_mul]
      _ ≤ r (φ s) := by nlinarith

end MLC.Transport
