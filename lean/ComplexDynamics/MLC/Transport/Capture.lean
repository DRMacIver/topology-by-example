/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Transport.Motion
public import MLC.Transport.Round

@[expose] public section

/-! # Transport, Capture

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate ENNReal

namespace MLC.Transport
open MLC.FinOrb

/-! ## 7. The capturing domains `ϖ(𝔻_a)` (large `k`) -/

/-- the inverse of a holomorphic injection of a ball is continuous on the image (open mapping theorem) -/
lemma invFun_cont {ϖ : ℂ → ℂ} {ρ : ℝ} (hρ : 0 < ρ) (hϖ : DifferentiableOn ℂ ϖ (ball 0 ρ)) (hi : InjOn ϖ (ball 0 ρ)) :
    ContinuousOn (Function.invFunOn ϖ (ball 0 ρ)) (ϖ '' ball 0 ρ) := by
  have han : AnalyticOnNhd ℂ ϖ (ball 0 ρ) := hϖ.analyticOnNhd isOpen_ball
  have hopen : ∀ s ⊆ ball (0 : ℂ) ρ, IsOpen s → IsOpen (ϖ '' s) := by
    refine (han.is_constant_or_isOpen (convex_ball _ _).isPreconnected).resolve_left ?_
    rintro ⟨w, hw⟩
    have h1 : (ρ / 2 : ℂ) ∈ ball (0 : ℂ) ρ := by
      rw [mem_ball_zero_iff, norm_div, RCLike.norm_ofNat, Complex.norm_real, Real.norm_of_nonneg hρ.le]; linarith
    have := hi h1 (mem_ball_self hρ) ((hw _ h1).trans (hw _ (mem_ball_self hρ)).symm)
    have : (ρ : ℂ) = 0 := by linear_combination 2 * this
    exact hρ.ne' (by exact_mod_cast this)
  have hinv : ∀ u ∈ ball (0 : ℂ) ρ, Function.invFunOn ϖ (ball 0 ρ) (ϖ u) = u := fun u hu =>
    hi (Function.invFunOn_mem ⟨u, hu, rfl⟩) hu (Function.invFunOn_eq ⟨u, hu, rfl⟩)
  rw [Metric.continuousOn_iff]
  rintro _ ⟨u, hu, rfl⟩ ε hε
  obtain ⟨ε', hε', hε'b⟩ := Metric.isOpen_iff.1 isOpen_ball u hu
  set e := min ε ε'
  have he : 0 < e := lt_min hε hε'
  have hsub : ball u e ⊆ ball 0 ρ := (ball_subset_ball (min_le_right _ _)).trans hε'b
  obtain ⟨δ, hδ, hδb⟩ := Metric.isOpen_iff.1 (hopen _ hsub isOpen_ball) (ϖ u) ⟨u, mem_ball_self he, rfl⟩
  refine ⟨δ, hδ, ?_⟩
  rintro _ ⟨v, hv, rfl⟩ hd
  obtain ⟨v', hv', hvv'⟩ := hδb (mem_ball.2 hd)
  have : v' = v := hi (hsub hv') hv hvv'
  subst this
  rw [hinv _ hv, hinv u hu]
  exact lt_of_lt_of_le (mem_ball.1 hv') (min_le_left _ _)

/-- `𝔻_a = D(0, 1 - a/k)` -/
noncomputable def Dk (k : ℕ) (a : ℝ) : Set ℂ := ball 0 (1 - a / k)

/-- **The based disk and the inverse lift at one parameter** [Jas26b, Sections 6.1, 7.3]: `ϖ` is holomorphic on `𝔻` with
`ϖ(0) = α` (from `Based`), and on `𝔻_{a₀}`: `ϖ` is injective and avoids `z_1, …, z_n`, the inverse lift `Iv` satisfies
`F ∘ ϖ ∘ Iv = ϖ` (`InvLift`), and `|Iv(u)| ≤ q |u|`. This is the content of Lemma 7.3(a) at a point of `Π` with
`a₀ = B_δ^{C_E}` and `q = 1 - c₈δ²/(2k)`. -/
structure DiskAt (O : Obj) (μ : ℂ) (ϖ Iv : ℂ → ℂ) (a₀ q : ℝ) : Prop where
  diff : DifferentiableOn ℂ ϖ (ball 0 1)
  zero : ϖ 0 = O.α μ
  inj : InjOn ϖ (Dk O.k a₀)
  avoid : ∀ u ∈ Dk O.k a₀, ∀ l, 1 ≤ l → l ≤ O.n → ϖ u ≠ O.z l μ
  I_cont : ContinuousOn Iv (Dk O.k a₀)
  I_eq : ∀ u ∈ Dk O.k a₀, O.F μ (ϖ (Iv u)) = ϖ u
  contr : ∀ u ∈ Dk O.k a₀, ‖Iv u‖ ≤ q * ‖u‖

/-- the branch `g = ϖ ∘ Iv ∘ ϖ⁻¹` of `F⁻¹` on `ϖ(𝔻_{a₀})` -/
noncomputable def gOf (k : ℕ) (ϖ Iv : ℂ → ℂ) (a₀ : ℝ) (z : ℂ) : ℂ := ϖ (Iv (Function.invFunOn ϖ (Dk k a₀) z))

namespace DiskAt
variable {O : Obj} {μ : ℂ} {ϖ Iv : ℂ → ℂ} {a₀ q : ℝ} (P : DiskAt O μ ϖ Iv a₀ q)
include P

set_option linter.unusedSectionVars false in
lemma sub {a : ℝ} (ha : a₀ ≤ a) (hk : 0 < O.k) : Dk O.k a ⊆ Dk O.k a₀ :=
  ball_subset_ball (by have : a₀ / O.k ≤ a / O.k := div_le_div_of_nonneg_right ha (by positivity); linarith)

lemma sub1 (hk : 0 < O.k) (ha₀ : 0 ≤ a₀) {a : ℝ} (ha : a₀ ≤ a) : Dk O.k a ⊆ ball 0 1 :=
  (P.sub ha hk).trans (ball_subset_ball (by have : 0 ≤ a₀ / O.k := by positivity
                                            linarith))

lemma inv_pi {u : ℂ} (hu : u ∈ Dk O.k a₀) : Function.invFunOn ϖ (Dk O.k a₀) (ϖ u) = u :=
  P.inj (Function.invFunOn_mem ⟨u, hu, rfl⟩) hu (Function.invFunOn_eq ⟨u, hu, rfl⟩)

lemma g_pi {u : ℂ} (hu : u ∈ Dk O.k a₀) : gOf O.k ϖ Iv a₀ (ϖ u) = ϖ (Iv u) := by
  unfold gOf; rw [P.inv_pi hu]

lemma I_maps (_hq0 : 0 ≤ q) (hq1 : q ≤ 1) {a : ℝ} (ha : a₀ ≤ a) (hk : 0 < O.k) {u : ℂ} (hu : u ∈ Dk O.k a) :
    Iv u ∈ Dk O.k a := by
  have h1 := P.contr u (P.sub ha hk hu)
  unfold Dk at hu ⊢; rw [mem_ball_zero_iff] at hu ⊢
  calc ‖Iv u‖ ≤ q * ‖u‖ := h1
    _ ≤ 1 * ‖u‖ := by gcongr
    _ < _ := by rwa [one_mul]

lemma I_iter (hq0 : 0 ≤ q) (hq1 : q ≤ 1) {a : ℝ} (ha : a₀ ≤ a) (hk : 0 < O.k) (m : ℕ) {u : ℂ} (hu : u ∈ Dk O.k a) :
    Iv^[m] u ∈ Dk O.k a ∧ ‖Iv^[m] u‖ ≤ q ^ m * ‖u‖ ∧ (gOf O.k ϖ Iv a₀)^[m] (ϖ u) = ϖ (Iv^[m] u) := by
  induction m with
  | zero => simp [hu]
  | succ m ih =>
    obtain ⟨h1, h2, h3⟩ := ih
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply', h3, P.g_pi (P.sub ha hk h1)]
    refine ⟨P.I_maps hq0 hq1 ha hk h1, ?_, rfl⟩
    calc ‖Iv (Iv^[m] u)‖ ≤ q * ‖Iv^[m] u‖ := P.contr _ (P.sub ha hk h1)
      _ ≤ q * (q ^ m * ‖u‖) := by gcongr
      _ = q ^ (m + 1) * ‖u‖ := by ring

/-- **`ϖ(𝔻_a)` is a domain for the capture**: `g = ϖ ∘ Iv ∘ ϖ⁻¹` is a continuous branch of `F⁻¹` on it that fixes `α`, maps it
into itself, and whose iterates contract to `α` -/
lemma domain (hq0 : 0 ≤ q) (hq1 : q < 1) {a : ℝ} (ha₀ : 0 ≤ a₀) (ha : a₀ ≤ a) (hak : a < O.k) :
    O.α μ ∈ ϖ '' Dk O.k a ∧ ContinuousOn (gOf O.k ϖ Iv a₀) (ϖ '' Dk O.k a) ∧ MapsTo (gOf O.k ϖ Iv a₀) (ϖ '' Dk O.k a) (ϖ '' Dk O.k a) ∧
    (∀ z ∈ ϖ '' Dk O.k a, O.F μ (gOf O.k ϖ Iv a₀ z) = z) ∧ gOf O.k ϖ Iv a₀ (O.α μ) = O.α μ ∧
    ∀ z ∈ ϖ '' Dk O.k a, Tendsto (fun m => (gOf O.k ϖ Iv a₀)^[m] z) atTop (𝓝 (O.α μ)) := by
  have hk : 0 < O.k := by
    by_contra h; push Not at h
    have : O.k = 0 := by omega
    rw [this, Nat.cast_zero] at hak; linarith
  have hk' : (0 : ℝ) < O.k := by exact_mod_cast hk
  have h0 : (0 : ℂ) ∈ Dk O.k a := by
    unfold Dk; refine mem_ball_self ?_; rw [sub_pos, div_lt_one hk']; exact hak
  have hsub := P.sub ha hk
  have hI0 : Iv 0 = 0 := by simpa using P.contr 0 (hsub h0)
  have hrad : 0 < 1 - a₀ / O.k := by
    have : a₀ / O.k < 1 := by rw [div_lt_one hk']; linarith
    linarith
  refine ⟨⟨0, h0, P.zero⟩, ?_, ?_, ?_, ?_, ?_⟩
  · -- continuity
    have h1 : ContinuousOn (Function.invFunOn ϖ (Dk O.k a₀)) (ϖ '' Dk O.k a₀) :=
      invFun_cont hrad (P.diff.mono (P.sub1 hk ha₀ le_rfl)) P.inj
    have hmaps : MapsTo (Function.invFunOn ϖ (Dk O.k a₀)) (ϖ '' Dk O.k a) (Dk O.k a) := by
      rintro _ ⟨u, hu, rfl⟩; rw [P.inv_pi (hsub hu)]; exact hu
    exact (P.diff.continuousOn.mono (P.sub1 hk ha₀ ha)).comp ((P.I_cont.mono hsub).comp (h1.mono (image_mono hsub)) hmaps)
      fun z hz => P.I_maps hq0 hq1.le ha hk (hmaps hz)
  · rintro _ ⟨u, hu, rfl⟩
    rw [P.g_pi (hsub hu)]; exact ⟨Iv u, P.I_maps hq0 hq1.le ha hk hu, rfl⟩
  · rintro _ ⟨u, hu, rfl⟩
    rw [P.g_pi (hsub hu)]; exact P.I_eq u (hsub hu)
  · rw [← P.zero, P.g_pi (hsub h0), hI0]
  · rintro _ ⟨u, hu, rfl⟩
    have hcont : ContinuousAt ϖ 0 := P.diff.continuousOn.continuousAt (isOpen_ball.mem_nhds (mem_ball_self one_pos))
    have hlim : Tendsto (fun m => Iv^[m] u) atTop (𝓝 0) := by
      refine squeeze_zero_norm (fun m => (P.I_iter hq0 hq1.le ha hk m hu).2.1) ?_
      simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one hq0 hq1).mul_const ‖u‖
    rw [← P.zero]
    exact (hcont.tendsto.comp hlim).congr fun m => (P.I_iter hq0 hq1.le ha hk m hu).2.2.symm

end DiskAt

/-! ## 8. Capture persists over a step -/

/-- `t ↦ min 1 (max 0 t)` -/
noncomputable def clamp (t : ℝ) : ℝ := min 1 (max 0 t)

lemma clamp_mem (t : ℝ) : clamp t ∈ Icc (0 : ℝ) 1 := ⟨le_min zero_le_one (le_max_left _ _), min_le_left _ _⟩
@[fun_prop] lemma continuous_clamp : Continuous clamp := by unfold clamp; fun_prop
@[simp] lemma clamp_zero : clamp 0 = 0 := by simp [clamp]
@[simp] lemma clamp_one : clamp 1 = 1 := by simp [clamp]

lemma clamp_smul_mem {u : ℂ} {ρ : ℝ} (hu : u ∈ ball (0 : ℂ) ρ) (t : ℝ) : (clamp t : ℂ) * u ∈ ball (0 : ℂ) ρ := by
  rw [mem_ball_zero_iff] at hu ⊢
  rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg (clamp_mem t).1]
  calc clamp t * ‖u‖ ≤ 1 * ‖u‖ := by gcongr; exact (clamp_mem t).2
    _ < ρ := by rwa [one_mul]

/-- a motion over a step `φ` that carries `W`, `𝒱`, the arcs, and `M` marks -/
def Carries (O : Obj) (N M : ℕ) (φ : ℂ → ℂ) (H : Motion) : Prop :=
  ∀ a : Lab ((N + 2) * O.n : ℕ) M, ∀ s ∈ ball (0 : ℂ) 1, H.H s (Lab.val O a (φ 0)) = Lab.val O a (φ s)

lemma half_sub : ball (0 : ℂ) (1 / 2) ⊆ ball 0 1 := ball_subset_ball (by norm_num)

/-- **Lemma 12.4, an interior step, large `k`** [Jas26b, p. 60]: capture by `ϖ(𝔻_{a'})` at the start of a step gives capture by
`ϖ(𝔻_a)` at every parameter of its half disk, by a holomorphic motion of `W`, `𝒱` and the arcs and the first inclusion
of (7.4) (hypothesis `h74`). -/
theorem step_large {O : Obj} {Dm : Set ℂ} {N M : ℕ} (B : Basic O Dm N) (_hN : 1 ≤ N) {φ : ℂ → ℂ}
    (hφ : DifferentiableOn ℂ φ (ball 0 1)) (hφm : ∀ s ∈ ball (0 : ℂ) 1, φ s ∈ Dm) {H : Motion} (hH : Carries O N M φ H)
    {ϖs Is : ℂ → ℂ → ℂ} {a₀ q a a' : ℝ} (hq0 : 0 ≤ q) (hq1 : q < 1) (ha₀ : 0 ≤ a₀) (ha : a₀ ≤ a) (haa' : a ≤ a')
    (hak : a < O.k) (hdisk : ∀ s ∈ ball (0 : ℂ) (1 / 2), DiskAt O (φ s) (ϖs (φ s)) (Is (φ s)) a₀ q)
    (h74 : ∀ s ∈ ball (0 : ℂ) (1 / 2), ∀ u ∈ Dk O.k a', H.H s (ϖs (φ 0) u) ∈ ϖs (φ s) '' Dk O.k a) {j : ℕ}
    (hj : j ≤ N)
    (hcap : Captures (O.F (φ 0)) O.n (O.α (φ 0)) (fun σ d => O.y σ d (φ 0)) (ϖs (φ 0) '' Dk O.k a') j
      (gOf O.k (ϖs (φ 0)) (Is (φ 0)) a₀)) :
    ∀ s ∈ ball (0 : ℂ) (1 / 2), Captures (O.F (φ s)) O.n (O.α (φ s)) (fun σ d => O.y σ d (φ s)) (ϖs (φ s) '' Dk O.k a) j
      (gOf O.k (ϖs (φ s)) (Is (φ s)) a₀) := by
  have hn := B.n_pos
  have hk : 0 < O.k := by have := B.two_le; omega
  have hmS : ∀ s ∈ ball (0 : ℂ) (1 / 2), φ s ∈ Dm := fun s hs => hφm s (half_sub hs)
  have h00 : (0 : ℂ) ∈ ball (0 : ℂ) (1 / 2) := mem_ball_self (by norm_num)
  have hD0 := hdisk 0 h00
  have hdom := fun s hs => (hdisk s hs).domain hq0 hq1 ha₀ ha hak
  -- the moved vertex and arcs
  have hHα : ∀ s ∈ ball (0 : ℂ) 1, H.H s (O.α (φ 0)) = O.α (φ s) := fun s hs => hH (.v 0) s hs
  have hHy : ∀ σ, ∀ d ∈ Icc (0 : ℝ) ((N + 2) * O.n : ℕ), ∀ s ∈ ball (0 : ℂ) 1, H.H s (O.y σ d (φ 0)) = O.y σ d (φ s) :=
    fun σ d hd s hs => hH (.y σ ⟨d, hd⟩) s hs
  have hDj : ∀ d ∈ Icc ((j * O.n : ℕ) : ℝ) ((j + 2) * O.n : ℕ), d ∈ Icc (0 : ℝ) ((N + 2) * O.n : ℕ) := fun d hd => by
    refine ⟨le_trans (Nat.cast_nonneg _) hd.1, hd.2.trans ?_⟩
    exact_mod_cast Nat.mul_le_mul_right _ (by omega)
  -- the arcs lie in the moved domains
  have harcs : ∀ σ, ∀ d ∈ Icc ((j * O.n : ℕ) : ℝ) ((j + 2) * O.n : ℕ), ∀ s ∈ ball (0 : ℂ) (1 / 2),
      O.y σ d (φ s) ∈ ϖs (φ s) '' Dk O.k a := fun σ d hd s hs => by
    obtain ⟨u, hu, hue⟩ := hcap.arcs σ d hd
    rw [← hHy σ d (hDj d hd) s (half_sub hs), ← hue]
    exact h74 s hs u hu
  refine fun s hs => ⟨(hdom s hs).1, (hdom s hs).2.1, (hdom s hs).2.2.1, (hdom s hs).2.2.2.1, (hdom s hs).2.2.2.2.1,
    (hdom s hs).2.2.2.2.2, fun σ d hd => harcs σ d hd s hs, fun σ d hd => ?_⟩
  -- the equation for `g`, by `persist`
  have hd' : d ∈ Icc ((j * O.n : ℕ) : ℝ) ((j + 2) * O.n : ℕ) := ⟨hd.1, hd.2.trans (by
    exact_mod_cast Nat.mul_le_mul_right _ (by omega))⟩
  have hdn : d + O.n ∈ Icc (0 : ℝ) ((N + 2) * O.n : ℕ) := by
    have := hDj _ hd'; refine ⟨by linarith [this.1, (Nat.cast_nonneg O.n : (0 : ℝ) ≤ O.n)], ?_⟩
    have h1 := hd.2; push_cast at h1 ⊢
    have : (j : ℝ) + 1 ≤ N + 1 := by exact_mod_cast Nat.succ_le_succ hj
    nlinarith
  obtain ⟨u₀, hu₀, hu₀e⟩ := hcap.arcs σ d hd'
  have hcφ : ContinuousOn (fun s => O.ψ (φ s)) (ball 0 (1 / 2)) :=
    (B.ψ_diff.continuousOn.comp hφ.continuousOn hφm).mono half_sub
  have hDa'1 : Dk O.k a' ⊆ ball 0 1 := hD0.sub1 hk ha₀ (ha.trans haa')
  refine persist isOpen_ball (convex_ball _ _) h00 hcφ (((B.v_diff 0).continuousOn.comp hφ.continuousOn hφm).mono half_sub)
    (n := O.n) (fun s hs => B.F_α (hmS s hs)) (U := fun s => ϖs (φ s) '' Dk O.k a)
    (g := fun s => gOf O.k (ϖs (φ s)) (Is (φ s)) a₀) (fun s hs => (hdom s hs).2.1) (fun s hs => (hdom s hs).2.2.2.1)
    (fun s hs => (hdom s hs).2.2.2.2.1) (fun s hs z hz l hl hln => ?_)
    (y₁ := fun s => O.y σ d (φ s)) (y₂ := fun s => O.y σ (d + O.n) (φ s))
    (((B.y_diff σ _ hdn).continuousOn.comp hφ.continuousOn hφm).mono half_sub)
    (fun s hs => B.y_back σ d (φ s) (hmS s hs) (hDj d hd').1 (by have := hdn.2; linarith))
    (Γ := fun p => H.H p.1 (ϖs (φ 0) ((clamp p.2 : ℂ) * u₀))) ?_ (fun s hs t => h74 s hs _ (clamp_smul_mem hu₀ t))
    (fun s hs => by simp only [clamp_zero, Complex.ofReal_zero, zero_mul]; rw [hD0.zero]; exact hHα s (half_sub hs))
    (fun s hs => by simp only [clamp_one, Complex.ofReal_one, one_mul]; rw [hu₀e]; exact hHy σ d (hDj d hd') s (half_sub hs))
    (hcap.eqn σ d hd) s hs
  · obtain ⟨u, hu, rfl⟩ := hz
    exact (hdisk s hs).avoid u ((hdisk s hs).sub ha hk hu) l hl hln
  · have h1 : ContinuousOn (fun p : ℂ × ℝ => (p.1, ϖs (φ 0) ((clamp p.2 : ℂ) * u₀))) (ball 0 (1 / 2) ×ˢ univ) := by
      refine continuousOn_fst.prodMk (hD0.diff.continuousOn.comp_continuous (by fun_prop) fun p => ?_).continuousOn
      exact hDa'1 (clamp_smul_mem hu₀ p.2)
    exact H.cont.comp h1 fun p hp => ⟨half_sub hp.1, trivial⟩

/-- **The marks stay outside** [Jas26b, p. 60]: by the inverse inclusion of (7.4) (hypothesis `h74'`), for a motion that also
carries the marks. -/
theorem step_marks {O : Obj} {N M : ℕ} {φ : ℂ → ℂ} {H : Motion} (hH : Carries O N M φ H) {ϖs : ℂ → ℂ → ℂ} {a a' : ℝ}
    (h74' : ∀ s ∈ ball (0 : ℂ) (1 / 2), ∀ u ∈ Dk O.k a', (H.H s).symm (ϖs (φ s) u) ∈ ϖs (φ 0) '' Dk O.k a)
    (h122 : ∀ u ∈ Dk O.k a, ∀ j : Fin M, ϖs (φ 0) u ≠ O.z (j + 1) (φ 0)) :
    ∀ s ∈ ball (0 : ℂ) (1 / 2), ∀ u ∈ Dk O.k a', ∀ j : Fin M, ϖs (φ s) u ≠ O.z (j + 1) (φ s) := by
  intro s hs u hu j h
  obtain ⟨u', hu', he⟩ := h74' s hs u hu
  have h1 := hH (.z j) s (half_sub hs)
  simp only [Lab.val] at h1
  rw [h, ← h1, Homeomorph.symm_apply_apply] at he
  exact h122 u' hu' j he

end MLC.Transport
