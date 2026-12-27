/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Vertex.ParentChart

@[expose] public section

/-! # Vertex, Area

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex Function
open scoped Real

namespace MLC.Vertex

/-! ## 6. The area bound -/

/-- Two continuous logarithms of the same function that agree at a point agree on a connected set. -/
lemma log_unique {S : Set ℂ} (hS : IsPreconnected S) {l₁ l₂ : ℂ → ℂ} (h1 : ContinuousOn l₁ S) (h2 : ContinuousOn l₂ S)
    (he : ∀ x ∈ S, exp (l₁ x) = exp (l₂ x)) {x₀ : ℂ} (hx₀ : x₀ ∈ S) (h0 : l₁ x₀ = l₂ x₀) : EqOn l₁ l₂ S := fun x hx => by
  have := Lin.lift_sub_log hS (L := fun x => l₁ x - l₂ x) (v := fun _ => 1) (κ := 1) (h1.sub h2) continuousOn_const
    (fun _ _ => one_mem_slitPlane) (fun x hx => by rw [exp_sub, he x hx, div_self (exp_ne_zero _), one_mul]) hx hx₀
  simp only [h0, sub_self, log_one, sub_zero] at this
  exact sub_eq_zero.1 this

/-- `log β` with the multiplier `β = 1 + |1 - μ|² / (1 - |μ|²)` of (5.1). -/
noncomputable def lb (μ : ℂ) : ℝ := Real.log (1 + ‖1 - μ‖ ^ 2 / (1 - ‖μ‖ ^ 2))

/-- The maps `E = ψ ∘ b_i⁻¹ ∘ Φ` of the paper, for all `μ ∈ 𝔻`: `mm μ` is the multiplier `μ₋`. The properties of each
`E μ` are the hypotheses of Lemma 3.6 with `λ = μ₋`, `r = k`; `cont` is the joint continuity in `(μ, w)`, which the paper
gets from local linearization and Lemma 5.1(b). Source: [Jas26b, Appendix B.3 and Lemma 5.1(b)], NEW but routine;
Not constructed in this file.
PROVED where used (`AMap.exists_areaMap_sat`); the labels give the origin. -/
structure AreaMap (k : ℕ) (mm : ℂ → ℂ) (E : ℂ → ℂ → ℂ) : Prop where
  diff : ∀ μ ∈ ball (0 : ℂ) 1, DifferentiableOn ℂ (E μ) Lin.uhp
  ne : ∀ μ ∈ ball (0 : ℂ) 1, ∀ w ∈ Lin.uhp, E μ w ≠ 0
  scale : ∀ μ ∈ ball (0 : ℂ) 1, ∀ w ∈ Lin.uhp,
    E μ ((1 + ‖1 - μ‖ ^ 2 / (1 - ‖μ‖ ^ 2) : ℝ) * w) = mm μ ^ k * E μ w
  inj : ∀ μ ∈ ball (0 : ℂ) 1, ∀ w ∈ Lin.uhp, ∀ w' ∈ Lin.uhp, ∀ j : ℤ, E μ w / E μ w' = mm μ ^ j →
    ∃ i : ℤ, w / w' = ((1 + ‖1 - μ‖ ^ 2 / (1 - ‖μ‖ ^ 2) : ℝ) : ℂ) ^ i
  cont : ContinuousOn (fun p : ℂ × ℂ => E p.1 p.2) (ball 0 1 ×ˢ Lin.uhp)

lemma one_sub_pos {μ : ℂ} (h : ‖μ‖ < 1) : 0 < 1 - ‖μ‖ ^ 2 := by nlinarith [norm_nonneg μ]

lemma ne_one {μ : ℂ} (h : ‖μ‖ < 1) : 0 < ‖1 - μ‖ := norm_pos_iff.2 fun h0 => by
  rw [← sub_eq_zero.1 h0, norm_one] at h; exact lt_irrefl _ h

lemma beta_gt {μ : ℂ} (h : ‖μ‖ < 1) : 1 < 1 + ‖1 - μ‖ ^ 2 / (1 - ‖μ‖ ^ 2) := by
  have := one_sub_pos h; have := ne_one h
  linarith [show 0 < ‖1 - μ‖ ^ 2 / (1 - ‖μ‖ ^ 2) by positivity]

lemma lb_pos {μ : ℂ} (h : ‖μ‖ < 1) : 0 < lb μ := Real.log_pos (beta_gt h)

lemma continuousOn_lb : ContinuousOn lb (ball 0 1) := fun μ hμ => by
  have h : ‖μ‖ < 1 := by simpa using hμ
  have h1 := (one_sub_pos h).ne'
  have h2 := (one_pos.trans (beta_gt h)).ne'
  refine ContinuousAt.continuousWithinAt ?_
  unfold lb
  exact (continuousAt_const.add ((by fun_prop : ContinuousAt (fun μ : ℂ => ‖1 - μ‖ ^ 2) μ).div
    (by fun_prop) h1)).log h2

lemma strip_add {s : ℂ} (hs : s ∈ Cyl.strip) (x : ℝ) : s + x ∈ Cyl.strip := by simpa [Cyl.strip] using hs

/-- `AreaMap.exists_nu`, and `ν(μ)` is the increment of a branch of `log E(eˢ)`. -/
lemma AreaMap.exists_nu' {k : ℕ} {mm : ℂ → ℂ} {E : ℂ → ℂ → ℂ} (h : AreaMap k mm E)
    (hmm : ∀ μ ∈ ball (0 : ℂ) 1, 1 < ‖mm μ‖) : ∃ ν : ℂ → ℂ, ContinuousOn ν (ball 0 1) ∧ ∀ μ ∈ ball (0 : ℂ) 1,
      (exp (ν μ) = mm μ ^ k ∧ ‖ν μ‖ ^ 2 ≤ 2 * Real.log ‖mm μ‖ * lb μ) ∧ ∃ l : ℂ → ℂ, DifferentiableOn ℂ l Cyl.strip ∧
        (∀ s ∈ Cyl.strip, exp (l s) = E μ (exp s)) ∧ ∀ s ∈ Cyl.strip, l (s + lb μ) = l s + ν μ := by
  have hs0 : (((π / 2 : ℝ) : ℂ) * I) ∈ Cyl.strip := by
    have := Real.pi_pos; constructor <;> simp <;> linarith
  set s₀ : ℂ := ((π / 2 : ℝ) : ℂ) * I
  have hconvs : Convex ℝ Cyl.strip := by
    have : Cyl.strip = Complex.im ⁻¹' Ioo 0 π := rfl
    rw [this]; exact (convex_Ioo 0 π).linear_preimage Complex.imLm
  have hl : ∀ μ, ∃ l : ℂ → ℂ, μ ∈ ball (0 : ℂ) 1 → DifferentiableOn ℂ l Cyl.strip ∧
      ∀ s ∈ Cyl.strip, exp (l s) = E μ (exp s) := fun μ => by
    by_cases hμ : μ ∈ ball (0 : ℂ) 1
    · obtain ⟨l, h1, h2⟩ := Lin.exists_log Cyl.isOpen_strip hconvs ⟨_, hs0⟩ (f := fun s => E μ (exp s))
        ((h.diff μ hμ).comp (by fun_prop) fun s hs => Lin.exp_mem_uhp hs)
        (fun s hs => h.ne μ hμ _ (Lin.exp_mem_uhp hs))
      exact ⟨l, fun _ => ⟨h1, h2⟩⟩
    · exact ⟨0, fun h' => absurd h' hμ⟩
  choose l hl using hl
  have hν : ∀ μ, ∃ ν : ℂ, μ ∈ ball (0 : ℂ) 1 → (∀ s ∈ Cyl.strip, l μ (s + lb μ) = l μ s + ν) ∧
      exp ν = mm μ ^ k ∧ ‖ν‖ ^ 2 ≤ 2 * Real.log ‖mm μ‖ * lb μ := fun μ => by
    by_cases hμ : μ ∈ ball (0 : ℂ) 1
    · obtain ⟨ν, h1, h2, h3⟩ := Cyl.lemma_3_6 (beta_gt (by simpa using hμ)) (hmm μ hμ) k (fun w hw => h.ne μ hμ w hw)
        (fun w hw => h.scale μ hμ w hw) (fun w w' hw hw' j he => h.inj μ hμ w hw w' hw' j he)
        (hl μ hμ).1 (hl μ hμ).2
      exact ⟨ν, fun _ => ⟨h1, h2, h3⟩⟩
    · exact ⟨0, fun h' => absurd h' hμ⟩
  choose ν hν using hν
  refine ⟨ν, fun μ₁ hμ₁ => ?_, fun μ hμ => ⟨(hν μ hμ).2, l μ, (hl μ hμ).1, (hl μ hμ).2, (hν μ hμ).1⟩⟩
  -- continuity at `μ₁`
  refine ContinuousAt.continuousWithinAt ?_
  have hμn := isOpen_ball.mem_nhds hμ₁
  have hlbc : ContinuousAt lb μ₁ := continuousOn_lb.continuousAt hμn
  rw [Metric.continuousAt_iff']
  intro e he
  set e' := min (e / 8) (1 / 2)
  have he' : 0 < e' := by positivity
  -- the compact segment
  set P : Set ℂ := (fun x : ℝ => s₀ + x) '' Icc 0 (lb μ₁ + 1)
  have hP : IsCompact P := isCompact_Icc.image (by fun_prop)
  have hPc : IsPreconnected P := isPreconnected_Icc.image _ (by fun_prop)
  have hPs : P ⊆ Cyl.strip := by rintro _ ⟨x, -, rfl⟩; exact strip_add hs0 x
  have hclose : ∀ᶠ μ in 𝓝 μ₁, ∀ s ∈ P, ‖E μ (exp s) / E μ₁ (exp s) - 1‖ < e' := by
    refine hP.eventually_forall_of_forall_eventually fun s hs => ?_
    have hsu := Lin.exp_mem_uhp (hPs hs)
    have hopen : IsOpen (ball (0 : ℂ) 1 ×ˢ Lin.uhp) := isOpen_ball.prod Lin.isOpen_uhp
    have c0 : ContinuousAt (fun p : ℂ × ℂ => E p.1 p.2) (μ₁, exp s) :=
      h.cont.continuousAt (hopen.mem_nhds ⟨hμ₁, hsu⟩)
    have c1 : ContinuousAt (fun p : ℂ × ℂ => E p.1 (exp p.2)) (μ₁, s) :=
      ContinuousAt.comp (g := fun p : ℂ × ℂ => E p.1 p.2) (f := fun p : ℂ × ℂ => (p.1, exp p.2)) c0
        (by fun_prop)
    have c2 : ContinuousAt (fun p : ℂ × ℂ => E μ₁ (exp p.2)) (μ₁, s) :=
      ContinuousAt.comp (g := fun p : ℂ × ℂ => E p.1 p.2) (f := fun p : ℂ × ℂ => (μ₁, exp p.2)) c0
        (by fun_prop)
    have hne : E μ₁ (exp s) ≠ 0 := h.ne μ₁ hμ₁ _ hsu
    have c3 : ContinuousAt (fun p : ℂ × ℂ => ‖E p.1 (exp p.2) / E μ₁ (exp p.2) - 1‖) (μ₁, s) :=
      ((c1.div c2 hne).sub continuousAt_const).norm
    refine c3.eventually (gt_mem_nhds ?_)
    simp [div_self hne, he']
  have hl₁c : ContinuousOn (l μ₁) Cyl.strip := (hl μ₁ hμ₁).1.continuousOn
  have hinc : ∀ᶠ μ in 𝓝 μ₁, dist (l μ₁ (s₀ + lb μ)) (l μ₁ (s₀ + lb μ₁)) < e / 4 := by
    have c : ContinuousAt (fun μ => l μ₁ (s₀ + lb μ)) μ₁ := by
      refine ContinuousAt.comp (g := l μ₁) (f := fun μ => s₀ + (lb μ : ℂ))
        (hl₁c.continuousAt (Cyl.isOpen_strip.mem_nhds (strip_add hs0 _))) ?_
      exact continuousAt_const.add (Complex.continuous_ofReal.continuousAt.comp hlbc)
    exact Metric.continuousAt_iff'.1 c _ (by positivity)
  filter_upwards [hclose, hinc, hμn, hlbc.eventually (gt_mem_nhds (lt_add_one (lb μ₁)))] with μ h1 h2 hμ h3
  have hlbμ := lb_pos (μ := μ) (by simpa using hμ)
  have hlb₁ := lb_pos (μ := μ₁) (by simpa using hμ₁)
  have hp0 : s₀ ∈ P := ⟨0, ⟨le_rfl, by linarith⟩, by simp⟩
  have hp1 : s₀ + lb μ ∈ P := ⟨lb μ, ⟨hlbμ.le, h3.le⟩, rfl⟩
  set q : ℂ → ℂ := fun s => E μ (exp s) / E μ₁ (exp s)
  have hqs : ∀ s ∈ P, q s ∈ slitPlane := fun s hs => by
    refine Or.inl ?_
    have := (abs_lt.1 ((abs_re_le_norm _).trans_lt (h1 s hs))).1
    simp only [sub_re, one_re] at this
    linarith [min_le_right (e / 8) (1 / 2 : ℝ)]
  have hqc : ContinuousOn q P := by
    have a1 : ContinuousOn (fun s => E μ (exp s)) P :=
      ((h.diff μ hμ).continuousOn).comp (by fun_prop) fun s hs => Lin.exp_mem_uhp (hPs hs)
    have a2 : ContinuousOn (fun s => E μ₁ (exp s)) P :=
      ((h.diff μ₁ hμ₁).continuousOn).comp (by fun_prop) fun s hs => Lin.exp_mem_uhp (hPs hs)
    exact a1.div a2 fun s hs => h.ne μ₁ hμ₁ _ (Lin.exp_mem_uhp (hPs hs))
  have h4 := Lin.lift_sub_log hPc (L := fun s => l μ s - l μ₁ s) (v := q) (κ := 1)
    (((hl μ hμ).1.continuousOn.mono hPs).sub (hl₁c.mono hPs)) hqc hqs (fun s hs => by
      rw [exp_sub, (hl μ hμ).2 s (hPs hs), (hl μ₁ hμ₁).2 s (hPs hs), one_mul]) hp1 hp0
  have h5 := (hν μ hμ).1 s₀ hs0
  have h6 := (hν μ₁ hμ₁).1 s₀ hs0
  have hlog : ∀ s ∈ P, ‖log (q s)‖ ≤ e / 4 := fun s hs => by
    have h7 := (h1 s hs).le
    have h8 := Complex.norm_log_one_add_half_le_self (z := q s - 1) (h7.trans (min_le_right _ _))
    rw [add_sub_cancel] at h8
    have := h7.trans (min_le_left _ _)
    linarith
  have e1 : ν μ - ν μ₁ = (l μ₁ (s₀ + lb μ) - l μ₁ (s₀ + lb μ₁)) + (log (q (s₀ + lb μ)) - log (q s₀)) := by
    linear_combination h4 - h5 + h6
  rw [dist_eq_norm, e1]
  rw [dist_eq_norm] at h2
  have := norm_add_le (l μ₁ (s₀ + lb μ) - l μ₁ (s₀ + lb μ₁)) (log (q (s₀ + lb μ)) - log (q s₀))
  have := norm_sub_le (log (q (s₀ + lb μ))) (log (q s₀))
  linarith [hlog _ hp0, hlog _ hp1]

/-- The logarithm `ν(μ)` of `μ₋^k` given by Lemma 3.6 depends continuously on `μ`. -/
lemma AreaMap.exists_nu {k : ℕ} {mm : ℂ → ℂ} {E : ℂ → ℂ → ℂ} (h : AreaMap k mm E)
    (hmm : ∀ μ ∈ ball (0 : ℂ) 1, 1 < ‖mm μ‖) : ∃ ν : ℂ → ℂ, ContinuousOn ν (ball 0 1) ∧ ∀ μ ∈ ball (0 : ℂ) 1,
      exp (ν μ) = mm μ ^ k ∧ ‖ν μ‖ ^ 2 ≤ 2 * Real.log ‖mm μ‖ * lb μ :=
  let ⟨ν, h1, h2⟩ := h.exists_nu' hmm; ⟨ν, h1, fun μ hμ => (h2 μ hμ).1⟩

/-- `β → 1` as `μ → 1` along the radius. -/
lemma lb_real {x : ℝ} (h0 : 0 ≤ x) (h1 : x < 1) : lb x ≤ 1 - x := by
  have h2 : ‖(x : ℂ)‖ = x := by rw [Complex.norm_real, Real.norm_of_nonneg h0]
  have h3 : ‖1 - (x : ℂ)‖ = 1 - x := by
    rw [← ofReal_one, ← ofReal_sub, Complex.norm_real, Real.norm_of_nonneg (by linarith)]
  unfold lb
  rw [h2, h3]
  have h4 : (1 - x) ^ 2 / (1 - x ^ 2) = (1 - x) / (1 + x) := by
    have : 1 - x ≠ 0 := by linarith
    have : 1 + x ≠ 0 := by linarith
    have e : 1 - x ^ 2 = (1 - x) * (1 + x) := by ring
    rw [e]; field_simp
  rw [h4]
  have h5 : 0 ≤ (1 - x) / (1 + x) := div_nonneg (by linarith) (by linarith)
  have h6 := Real.log_le_sub_one_of_pos (x := 1 + (1 - x) / (1 + x)) (by linarith)
  have h7 : (1 - x) / (1 + x) ≤ 1 - x := div_le_self (by linarith) (by linarith)
  linarith

/-- **The area bound** `|Z|² ≤ 2 log β Re Z` of the proof of Lemma 5.3: `ν = Z / k`, since the difference is continuous with
values in `2πiℤ` and tends to `0` along the radius to `1`. -/
theorem area_bound {k : ℕ} (hk : 0 < k) {mm Z : ℂ → ℂ} {ξ : ℂ} (hξ : ξ ^ k = 1) {E : ℂ → ℂ → ℂ} (h : AreaMap k mm E)
    (hmm : ∀ μ ∈ ball (0 : ℂ) 1, 1 < ‖mm μ‖) (hZ : ContinuousOn Z (ball 0 1))
    (hZm : ∀ μ ∈ ball (0 : ℂ) 1, mm μ = ξ * exp (Z μ / k ^ 2)) (hZ1 : Tendsto Z (𝓝[ball 0 1] 1) (𝓝 0)) :
    ∀ μ ∈ ball (0 : ℂ) 1, ‖Z μ‖ ^ 2 ≤ 2 * lb μ * (Z μ).re := by
  obtain ⟨ν, hνc, hν⟩ := h.exists_nu hmm
  have hkc : (k : ℂ) ≠ 0 := by exact_mod_cast hk.ne'
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk
  have hξn : ‖ξ‖ = 1 := norm_eq_one_of_pow_eq_one hξ hk.ne'
  have hlog : ∀ μ ∈ ball (0 : ℂ) 1, Real.log ‖mm μ‖ = (Z μ).re / k ^ 2 := fun μ hμ => by
    rw [hZm μ hμ, norm_mul, hξn, one_mul, Complex.norm_exp, Real.log_exp]
    have : Z μ / (k : ℂ) ^ 2 = ((1 / (k : ℝ) ^ 2 : ℝ) : ℂ) * Z μ := by push_cast; ring
    rw [this, re_ofReal_mul]; ring
  have hexp : ∀ μ ∈ ball (0 : ℂ) 1, exp (ν μ - Z μ / k) = 1 := fun μ hμ => by
    rw [exp_sub, (hν μ hμ).1, hZm μ hμ, mul_pow, hξ, one_mul, ← exp_natCast_mul]
    have : (k : ℂ) * (Z μ / k ^ 2) = Z μ / k := by field_simp
    rw [this, div_self (exp_ne_zero _)]
  -- the difference is constant
  have hconst : ∀ x ∈ ball (0 : ℂ) 1, ∀ y ∈ ball (0 : ℂ) 1, ν x - Z x / k = ν y - Z y / k := fun x hx y hy => by
    have := Lin.lift_sub_log (convex_ball (0 : ℂ) 1).isPreconnected (L := fun x => ν x - Z x / k) (v := fun _ => 1)
      (κ := 1) (hνc.sub (hZ.div_const _)) continuousOn_const (fun _ _ => one_mem_slitPlane)
      (fun x hx => by rw [hexp x hx, one_mul]) hx hy
    simpa using this
  -- the radius
  have hrad : Tendsto (fun x : ℝ => (x : ℂ)) (𝓝[<] 1) (𝓝[ball 0 1] 1) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have := (Complex.continuous_ofReal.tendsto (1 : ℝ)).mono_left (nhdsWithin_le_nhds (s := Iio 1))
      simpa using this
    · filter_upwards [Ico_mem_nhdsLT (zero_lt_one' ℝ)] with x hx
      rw [mem_ball_zero_iff, Complex.norm_real, Real.norm_of_nonneg hx.1]; exact hx.2
  have hZr := hZ1.comp hrad
  have hνr : Tendsto (fun x : ℝ => ν x) (𝓝[<] 1) (𝓝 0) := by
    have h1 : Tendsto (fun x : ℝ => ‖ν x‖ ^ 2) (𝓝[<] 1) (𝓝 0) := by
      have h2 : Tendsto (fun x : ℝ => 2 * (‖Z x‖ / k ^ 2) * (1 - x)) (𝓝[<] 1) (𝓝 (2 * (‖(0 : ℂ)‖ / k ^ 2) * (1 - 1))) := by
        refine ((hZr.norm.div_const _).const_mul 2).mul ?_
        exact (tendsto_const_nhds.sub tendsto_id).mono_left nhdsWithin_le_nhds
      rw [sub_self, mul_zero] at h2
      refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds h2
        (Eventually.of_forall fun x => by positivity) ?_
      filter_upwards [Ico_mem_nhdsLT (zero_lt_one' ℝ)] with x hx
      have hxb : (x : ℂ) ∈ ball (0 : ℂ) 1 := by
        rw [mem_ball_zero_iff, Complex.norm_real, Real.norm_of_nonneg hx.1]; exact hx.2
      refine (hν x hxb).2.trans ?_
      have h3 : 0 ≤ Real.log ‖mm x‖ := (Real.log_pos (hmm x hxb)).le
      have h4 : Real.log ‖mm x‖ ≤ ‖Z x‖ / k ^ 2 := by
        rw [hlog x hxb]; gcongr; exact (le_abs_self _).trans (abs_re_le_norm _)
      have h5 := lb_real hx.1 hx.2
      have h6 : (0 : ℝ) ≤ 1 - x := by linarith [hx.2]
      calc _ ≤ 2 * Real.log ‖mm x‖ * (1 - x) := by gcongr
        _ ≤ _ := by gcongr
    have h7 := (Real.continuous_sqrt.tendsto 0).comp h1
    rw [Real.sqrt_zero] at h7
    refine tendsto_zero_iff_norm_tendsto_zero.2 (h7.congr fun x => ?_)
    simp [Real.sqrt_sq (norm_nonneg _)]
  have hzero : ∀ x ∈ ball (0 : ℂ) 1, ν x = Z x / k := fun x hx => by
    have h1 : Tendsto (fun y : ℝ => ν y - Z y / k) (𝓝[<] 1) (𝓝 (0 - 0 / k)) := hνr.sub (hZr.div_const _)
    have h2 : Tendsto (fun y : ℝ => ν y - Z y / k) (𝓝[<] 1) (𝓝 (ν x - Z x / k)) := by
      refine tendsto_const_nhds.congr' ?_
      filter_upwards [Ico_mem_nhdsLT (zero_lt_one' ℝ)] with y hy
      refine hconst x hx y ?_
      rw [mem_ball_zero_iff, Complex.norm_real, Real.norm_of_nonneg hy.1]; exact hy.2
    have h3 := tendsto_nhds_unique h2 h1
    rw [zero_div, sub_zero] at h3
    exact sub_eq_zero.1 h3
  intro μ hμ
  have h1 := (hν μ hμ).2
  rw [hzero μ hμ, hlog μ hμ, norm_div, Complex.norm_natCast, div_pow] at h1
  have h2 : 2 * ((Z μ).re / k ^ 2) * lb μ = 2 * lb μ * (Z μ).re / k ^ 2 := by ring
  rw [h2] at h1
  exact (div_le_div_iff_of_pos_right (by positivity)).1 h1

/-- **`|μ₋ - 1| ≥ 1/(C l)`**, for `k ≤ k₀`; the constant depends on `k₀`, which is absolute in the proof of Lemma 5.3. -/
lemma away_of_area {k k₀ : ℕ} (hk : 2 ≤ k) (hk₀ : k ≤ k₀) {ξ Zv : ℂ} (hξ : IsPrimitiveRoot ξ k) {L : ℝ} (hL : 0 < L)
    (h : ‖Zv‖ ^ 2 ≤ 2 * L * Zv.re) : min (1 / (2 * (k₀ : ℝ))) (1 / (32 * L)) ≤ ‖ξ * exp (Zv / k ^ 2) - 1‖ := by
  have hk0 : (0 : ℝ) < k := by exact_mod_cast (by omega : 0 < k)
  have hk2 : (2 : ℝ) ≤ k := by exact_mod_cast hk
  have hkk : (k : ℝ) ≤ k₀ := by exact_mod_cast hk₀
  have hξn : ‖ξ‖ = 1 := hξ.norm'_eq_one (by omega)
  have hwn : ‖Zv / (k : ℂ) ^ 2‖ = ‖Zv‖ / k ^ 2 := by rw [norm_div, norm_pow, Complex.norm_natCast]
  by_cases hs : ‖Zv‖ ≤ k / 4
  · refine (min_le_left _ _).trans ?_
    have h1 : ‖Zv‖ / k ^ 2 ≤ 1 / (4 * k) := by
      rw [div_le_div_iff₀ (by positivity) (by positivity)]; nlinarith
    have h2 : 1 / (4 * (k : ℝ)) ≤ 1 := by rw [div_le_one (by positivity)]; linarith
    have h3 := Complex.norm_exp_sub_one_le (x := Zv / (k : ℂ) ^ 2) (by rw [hwn]; linarith)
    rw [hwn] at h3
    have h4 := root_dist hk hξ
    have e : ξ * exp (Zv / k ^ 2) - 1 = (ξ - 1) + ξ * (exp (Zv / k ^ 2) - 1) := by ring
    have h5 := norm_sub_le_norm_add (ξ - 1) (ξ * (exp (Zv / k ^ 2) - 1))
    rw [← e, norm_mul, hξn, one_mul] at h5
    have h6 : 1 / (2 * (k₀ : ℝ)) ≤ 1 / (2 * k) := by gcongr
    have h7 : 1 / (k : ℝ) - 2 * (1 / (4 * k)) = 1 / (2 * k) := by field_simp; ring
    linarith
  · push Not at hs
    refine (min_le_right _ _).trans ?_
    have h1 : (k : ℝ) ^ 2 / (32 * L) ≤ Zv.re := by
      rw [div_le_iff₀ (by positivity)]
      have : ((k : ℝ) / 4) ^ 2 ≤ ‖Zv‖ ^ 2 := by gcongr
      nlinarith
    have h2 : ‖ξ * exp (Zv / k ^ 2)‖ = Real.exp (Zv.re / k ^ 2) := by
      rw [norm_mul, hξn, one_mul, Complex.norm_exp]
      have : Zv / (k : ℂ) ^ 2 = ((1 / (k : ℝ) ^ 2 : ℝ) : ℂ) * Zv := by push_cast; ring
      rw [this, re_ofReal_mul]; congr 1; ring
    have h3 := norm_sub_norm_le (ξ * exp (Zv / k ^ 2)) 1
    rw [h2, norm_one] at h3
    have h4 := Real.add_one_le_exp (Zv.re / k ^ 2)
    have h5 : 1 / (32 * L) ≤ Zv.re / k ^ 2 := by
      rw [le_div_iff₀ (by positivity)]
      calc _ = (k : ℝ) ^ 2 / (32 * L) := by ring
        _ ≤ _ := h1
    linarith

end MLC.Vertex
