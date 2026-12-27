/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Transport.Radial

@[expose] public section

/-! # Transport, Small

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate ENNReal

namespace MLC.Transport
open MLC.FinOrb

/-! ## 15. Lemma 12.4, small `k` -/
/-- `capture_small`, part 1: the start at the center and the chain, up to `μ_*` -/
lemma small_chain {O : Obj} {Dm : Set ℂ} {N : ℕ} (B : Basic O Dm N) (hN : 1 ≤ N) {E : ℝ}
    (hE : ∀ q : ℂ → ℂ, DifferentiableOn ℂ q (ball 0 1) → (∀ s ∈ ball (0 : ℂ) 1, q s ≠ 0 ∧ q s ≠ 1) → ∀ x : ℝ, 0 < x →
      x ≤ 1 / 3 → ‖q 0‖ ≤ x ^ E → ∀ s ∈ ball (0 : ℂ) (1 / 2), ‖q s‖ < x) (hE1 : 1 ≤ E)
    {ζ : ℂ} (hζ : ‖ζ‖ = 1) {δ c₈ : ℝ} (hc₈ : 0 < c₈) (hc₈1 : c₈ ≤ 1) (hδ : 0 < δ) (hδ1 : δ ≤ 1) (hζδ : δ ≤ ‖1 - ζ‖)
    {ϵ : ℝ} (hϵ : 0 < ϵ) (hϵ1 : ϵ ≤ 1) (hϵc : ϵ ≤ c₈ * δ ^ 2) (hDm : ball (0 : ℂ) 1 ∪ ball ζ ϵ ⊆ Dm)
    {rs ρ₃ : ℝ} (hrs0 : 0 < rs) (hrs : rs ≤ 1 / 2) (hρ0 : 0 < ρ₃) (hρ : ρ₃ ≤ rs / 4)
    (h71 : ∀ μ ∈ Pi c₈ ζ δ, ‖deriv (O.F μ) (O.α μ)‖⁻¹ ≤ 1 - c₈ * δ ^ 2 / O.k)
    (_hz0 : ∀ i, 1 ≤ i → i ≤ O.n → ∃ j, O.z i 0 = O.w j 0)
    {ϖ Iv : ℂ → ℂ} {ρ₀ : ℝ} (hρ₀ : 0 < ρ₀) (hρ₁ : ρ₀ ≤ 1) (hϖ : DifferentiableOn ℂ ϖ (ball 0 1)) (hϖ0 : ϖ 0 = O.α 0)
    (h69 : InjOn ϖ (ball 0 ρ₀)) (hϖz : ∀ u ∈ ball (0 : ℂ) ρ₀, ∀ l, 1 ≤ l → l ≤ O.n → ϖ u ≠ O.z l 0)
    (hIc : ContinuousOn Iv (ball 0 ρ₀)) (hIm : MapsTo Iv (ball 0 ρ₀) (ball 0 1)) (hI0 : Iv 0 = 0)
    (hIe : ∀ u ∈ ball (0 : ℂ) ρ₀, O.F 0 (ϖ (Iv u)) = ϖ u)
    {L C₁₇ : ℝ} {u : Bool → ℝ → ℂ} (hlift : ∀ σ, ∀ d ∈ Icc (0 : ℝ) ((N + 2) * O.n : ℕ), ϖ (u σ d) = O.y σ d 0)
    (h113 : ∀ σ d (x : ℝ), 0 < x → x ≤ 1 / 4 → O.n * (2 * L ^ 2 + C₁₇ * √L + C₁₇ * O.k * Real.log (2 / x)) ≤ d →
      ‖u σ d‖ ≤ x)
    (h112 : ∀ σ d, O.n * (2 * L ^ 2 + C₁₇ * √L) ≤ d → u σ (d + O.n) = Iv (u σ d)) (hC₁₇ : 0 ≤ C₁₇)
    {M : ℕ} (hM : M + (N + 2) * O.n ≤ 4 * N * O.n) (hnM : O.n ≤ M) {Cm : ℝ} (_hCm : 0 ≤ Cm)
    (_hmarks : ϵ ^ Cm * rad O O.n (((1 - ϵ / 16 : ℝ) : ℂ) * ζ) ≤ rad O M (((1 - ϵ / 16 : ℝ) : ℂ) * ζ))
    {g : ℂ → ℂ → ℂ} (hg : ∀ μ ∈ Pi c₈ ζ δ ∩ Dm, RoundAt O μ O.n (rad O O.n μ) (g μ) (c₈ * δ ^ 2 / (2 * O.k)))
    (hzα : ∀ μ ∈ Dm, ∀ i, 1 ≤ i → i ≤ M → (μ ≠ 0 ∨ i ≤ O.n) → O.z i μ ≠ O.α μ) :
    ∃ m : ℕ, (m : ℝ) ≤ 1 + 8 / ρ₃ * max 0 (Real.log (16 / ϵ)) ∧
      (⌈2 * L ^ 2 + C₁₇ * √L + C₁₇ * O.k * Real.log (2 / (ρ₀ * (c₈ * δ ^ 2 / (8 * O.k)) ^ E / 32))⌉₊ + (m + 1) * ⌈(E - 1) * Real.log (1 / (c₈ * δ ^ 2 / (8 * O.k))) / (c₈ * δ ^ 2 / (2 * O.k))⌉₊ ≤ N →
      Captures (O.F (((1 - ϵ / 16 : ℝ) : ℂ) * ζ)) O.n (O.α (((1 - ϵ / 16 : ℝ) : ℂ) * ζ)) (fun σ d => O.y σ d (((1 - ϵ / 16 : ℝ) : ℂ) * ζ)) (ball (O.α (((1 - ϵ / 16 : ℝ) : ℂ) * ζ)) ((c₈ * δ ^ 2 / (8 * O.k)) ^ E * rad O O.n (((1 - ϵ / 16 : ℝ) : ℂ) * ζ))) (⌈2 * L ^ 2 + C₁₇ * √L + C₁₇ * O.k * Real.log (2 / (ρ₀ * (c₈ * δ ^ 2 / (8 * O.k)) ^ E / 32))⌉₊ + (m + 1) * ⌈(E - 1) * Real.log (1 / (c₈ * δ ^ 2 / (8 * O.k))) / (c₈ * δ ^ 2 / (2 * O.k))⌉₊) (g (((1 - ϵ / 16 : ℝ) : ℂ) * ζ))) := by
  obtain ⟨m, hm, C, h0, hlast⟩ := radial_chain hζ hδ hδ1 hζδ hϵ hϵ1 hϵc hDm hrs0 hrs hρ0 hρ
  have C' := C.inter
  refine ⟨m, hm, fun hJN => ?_⟩
  have hn := B.n_pos
  have hk2 : (2 : ℝ) ≤ O.k := by exact_mod_cast B.two_le
  have hk' : (0 : ℝ) < O.k := by linarith
  set y := c₈ * δ ^ 2 / (2 * O.k) with hy
  set x := c₈ * δ ^ 2 / (8 * O.k) with hx
  have hy0 : 0 < y := by positivity
  have hδ2 : δ ^ 2 ≤ 1 := by nlinarith
  have hcδ : c₈ * δ ^ 2 ≤ 1 := by nlinarith
  have hy1 : y ≤ 1 / 2 := by
    rw [hy, div_le_iff₀ (by positivity)]; nlinarith
  have hx0 : 0 < x := by positivity
  have hxy : x = y / 4 := by rw [hx, hy]; field_simp; ring
  have hx1 : x ≤ 1 / 8 := by linarith
  set X := x ^ E with hX
  have hX0 : 0 < X := Real.rpow_pos_of_pos hx0 E
  have hXx : X ≤ x := by
    calc x ^ E ≤ x ^ (1 : ℝ) := Real.rpow_le_rpow_of_exponent_ge hx0 (by linarith) hE1
      _ = x := Real.rpow_one x
  have h71' : ∀ μ ∈ Pi c₈ ζ δ, ‖deriv (O.F μ) (O.α μ)‖⁻¹ ≤ 1 - 2 * y := fun μ hμ => by
    have := h71 μ hμ
    have e : 2 * y = c₈ * δ ^ 2 / O.k := by rw [hy]; field_simp
    rw [e]; exact this
  -- the start at the center
  have h0Pi : (0 : ℂ) ∈ Pi c₈ ζ δ := Or.inl ⟨by simp, by simp; linarith⟩
  have h0D : (0 : ℂ) ∈ Dm := hDm (Or.inl (mem_ball_self one_pos))
  set x'' := ρ₀ * X / 32 with hx''
  have hx''0 : 0 < x'' := by positivity
  have hx''1 : x'' ≤ 1 / 4 := by
    rw [hx'']; have : ρ₀ * X ≤ 1 * 1 := by nlinarith
    linarith
  set T₁ := 2 * L ^ 2 + C₁₇ * √L + C₁₇ * O.k * Real.log (2 / x'') with hT₁
  have hlog : 0 ≤ Real.log (2 / x'') := Real.log_nonneg (by rw [le_div_iff₀ hx''0]; linarith)
  set ms := ⌈(E - 1) * Real.log (1 / x) / y⌉₊ with hms
  have hT1N : ⌈T₁⌉₊ ≤ N := by omega
  have hXy : X ≤ y / 4 := by linarith
  have h113' : ∀ σ d, O.n * T₁ ≤ d → ‖u σ d‖ ≤ ρ₀ * X / 32 := fun σ d hd => h113 σ d x'' hx''0 hx''1 hd
  have hT0 : O.n * (2 * L ^ 2 + C₁₇ * √L) ≤ O.n * T₁ := by
    have : 0 ≤ C₁₇ * O.k * Real.log (2 / x'') := by positivity
    exact mul_le_mul_of_nonneg_left (by rw [hT₁]; linarith) (Nat.cast_nonneg _)
  have h112' : ∀ σ d, O.n * T₁ ≤ d → u σ (d + O.n) = Iv (u σ d) := fun σ d hd => h112 σ d (hT0.trans hd)
  have hc0 := center_small B h0D hρ₀ hρ₁ hϖ hϖ0 h69 hϖz hIc hIm hI0 hIe (hg 0 ⟨h0Pi, h0D⟩) hy0 hy1 hX0 hXy
    hlift h113' h112' hT1N
  have hs00 : steps ζ rs ρ₃ ϵ m 0 0 = 0 := by rw [h0]; simp
  rw [← hs00] at hc0
  -- along the chain
  have hms' : (1 - y) ^ ms * x ≤ x ^ E := by
    have h1 := MLC.LoopLength.pow_le_exp_neg hy0 (by linarith) (Nat.le_ceil ((E - 1) * Real.log (1 / x) / y))
    have h2 : Real.exp (-((E - 1) * Real.log (1 / x))) * x = x ^ E := by
      rw [one_div, Real.log_inv, mul_neg, neg_neg, ← Real.log_rpow hx0, Real.exp_log (Real.rpow_pos_of_pos hx0 _),
        ← Real.rpow_add_one hx0.ne']; ring_nf
    rw [← h2]; exact mul_le_mul_of_nonneg_right h1 hx0.le
  have hch := chain_small B hN hE hE1 C' (M := O.n) (by nlinarith)
    (fun μ hμ i h1 h2 => hzα μ hμ i h1 (h2.trans hnM) (Or.inr h2)) (fun μ hμ => hg μ hμ) hy0 hy1 hx0 hxy.le
    (j := ⌈T₁⌉₊) (m := ms) (by omega) hms' hc0
  have hμs : steps ζ rs ρ₃ ϵ m (m + 1) 0 = (((1 - ϵ / 16 : ℝ) : ℂ)) * ζ := by rw [hlast, lastStep_zero]
  rw [hμs] at hch
  exact hch

/-- `capture_small`, part 2: more turns at `μ_*`, and the last step -/
lemma small_end {O : Obj} {Dm : Set ℂ} {N : ℕ} (B : Basic O Dm N) (hN : 1 ≤ N) {E : ℝ}
    (hE : ∀ q : ℂ → ℂ, DifferentiableOn ℂ q (ball 0 1) → (∀ s ∈ ball (0 : ℂ) 1, q s ≠ 0 ∧ q s ≠ 1) → ∀ x : ℝ, 0 < x →
      x ≤ 1 / 3 → ‖q 0‖ ≤ x ^ E → ∀ s ∈ ball (0 : ℂ) (1 / 2), ‖q s‖ < x) (hE1 : 1 ≤ E)
    {ζ : ℂ} (hζ : ‖ζ‖ = 1) {δ c₈ : ℝ} (hc₈ : 0 < c₈) (hc₈1 : c₈ ≤ 1) (hδ : 0 < δ) (hδ1 : δ ≤ 1) (hζδ : δ ≤ ‖1 - ζ‖)
    {ϵ : ℝ} (hϵ : 0 < ϵ) (hϵ1 : ϵ ≤ 1) (hϵc : ϵ ≤ c₈ * δ ^ 2) (hDm : ball (0 : ℂ) 1 ∪ ball ζ ϵ ⊆ Dm)
    {rs ρ₃ : ℝ} (hrs0 : 0 < rs) (hrs : rs ≤ 1 / 2) (hρ0 : 0 < ρ₃) (hρ : ρ₃ ≤ rs / 4)
    (h71 : ∀ μ ∈ Pi c₈ ζ δ, ‖deriv (O.F μ) (O.α μ)‖⁻¹ ≤ 1 - c₈ * δ ^ 2 / O.k)
    {M : ℕ} (hM : M + (N + 2) * O.n ≤ 4 * N * O.n) (hnM : O.n ≤ M) {Cm : ℝ}
    (hmarks : ϵ ^ Cm * rad O O.n (((1 - ϵ / 16 : ℝ) : ℂ) * ζ) ≤ rad O M (((1 - ϵ / 16 : ℝ) : ℂ) * ζ))
    {g : ℂ → ℂ → ℂ} (hg : ∀ μ ∈ Pi c₈ ζ δ ∩ Dm, RoundAt O μ O.n (rad O O.n μ) (g μ) (c₈ * δ ^ 2 / (2 * O.k)))
    (hzα : ∀ μ ∈ Dm, ∀ i, 1 ≤ i → i ≤ M → (μ ≠ 0 ∨ i ≤ O.n) → O.z i μ ≠ O.α μ) {j ml : ℕ} (hml : ml = ⌈Cm * Real.log (1 / ϵ) / (c₈ * δ ^ 2 / (2 * O.k))⌉₊) (hjN : j + ml ≤ N)
    (hch : Captures (O.F (((1 - ϵ / 16 : ℝ) : ℂ) * ζ)) O.n (O.α (((1 - ϵ / 16 : ℝ) : ℂ) * ζ)) (fun σ d => O.y σ d (((1 - ϵ / 16 : ℝ) : ℂ) * ζ)) (ball (O.α (((1 - ϵ / 16 : ℝ) : ℂ) * ζ)) ((c₈ * δ ^ 2 / (8 * O.k)) ^ E * rad O O.n (((1 - ϵ / 16 : ℝ) : ℂ) * ζ))) j (g (((1 - ϵ / 16 : ℝ) : ℂ) * ζ))) :
      ∀ s ∈ ball (0 : ℂ) (1 / 2), ∃ (U : Set ℂ) (g : ℂ → ℂ), (∀ j : Fin M, O.z (j + 1) (lastStep ζ ϵ s) ∉ U) ∧
        Captures (O.F (lastStep ζ ϵ s)) O.n (O.α (lastStep ζ ϵ s)) (fun σ d => O.y σ d (lastStep ζ ϵ s)) U (j + ml) g := by
  obtain ⟨m, -, C, -, hlast⟩ := radial_chain hζ hδ hδ1 hζδ hϵ hϵ1 hϵc hDm hrs0 hrs hρ0 hρ
  have C' := C.inter
  intro s hs
  have hn := B.n_pos
  have hk2 : (2 : ℝ) ≤ O.k := by exact_mod_cast B.two_le
  have hk' : (0 : ℝ) < O.k := by linarith
  set y := c₈ * δ ^ 2 / (2 * O.k) with hy
  set x := c₈ * δ ^ 2 / (8 * O.k) with hx
  have hy0 : 0 < y := by positivity
  have hδ2 : δ ^ 2 ≤ 1 := by nlinarith
  have hcδ : c₈ * δ ^ 2 ≤ 1 := by nlinarith
  have hy1 : y ≤ 1 / 2 := by
    rw [hy, div_le_iff₀ (by positivity)]; nlinarith
  have hx0 : 0 < x := by positivity
  have hxy : x = y / 4 := by rw [hx, hy]; field_simp; ring
  have hx1 : x ≤ 1 / 8 := by linarith
  set X := x ^ E with hX
  have hX0 : 0 < X := Real.rpow_pos_of_pos hx0 E
  have hXx : X ≤ x := by
    calc x ^ E ≤ x ^ (1 : ℝ) := Real.rpow_le_rpow_of_exponent_ge hx0 (by linarith) hE1
      _ = x := Real.rpow_one x
  have h71' : ∀ μ ∈ Pi c₈ ζ δ, ‖deriv (O.F μ) (O.α μ)‖⁻¹ ≤ 1 - 2 * y := fun μ hμ => by
    have := h71 μ hμ
    have e : 2 * y = c₈ * δ ^ 2 / O.k := by rw [hy]; field_simp
    rw [e]; exact this
  have hμP := C'.start (m + 1)
  rw [hlast, lastStep_zero] at hμP
  set μs := (((1 - ϵ / 16 : ℝ) : ℂ)) * ζ with hμsdef
  have hμ0 : μs ≠ 0 := by
    intro h; have := congrArg norm h; rw [norm_real_mul (by linarith) hζ, norm_zero] at this; linarith
  -- more turns at `μ_*`
  have hrn := rad_pos O (M := O.n) (by omega) (fun i h1 h2 => hzα μs hμP.2 i h1 (h2.trans hnM) (Or.inl hμ0))
  have hrM := rad_pos O (M := M) (by omega) (fun i h1 h2 => hzα μs hμP.2 i h1 h2 (Or.inl hμ0))
  have hrMn := rad_anti O (by omega) hnM μs
  set x' := X * rad O M μs / rad O O.n μs with hx'
  have hx'0 : 0 < x' := by positivity
  have hx'X : x' ≤ X := by rw [hx', div_le_iff₀ hrn]; nlinarith
  have hml' : (1 - y) ^ ml * X ≤ x' := by
    have h1 := MLC.LoopLength.pow_le_exp_neg hy0 (by linarith) (show Cm * Real.log (1 / ϵ) / y ≤ ml by rw [hml]; exact Nat.le_ceil _)
    have h2 : Real.exp (-(Cm * Real.log (1 / ϵ))) = ϵ ^ Cm := by
      rw [one_div, Real.log_inv, mul_neg, neg_neg, ← Real.log_rpow hϵ, Real.exp_log (Real.rpow_pos_of_pos hϵ _)]
    rw [h2] at h1
    have h3 : ϵ ^ Cm ≤ rad O M μs / rad O O.n μs := by rw [le_div_iff₀ hrn]; exact hmarks
    rw [hx', mul_div_assoc]
    calc (1 - y) ^ ml * X ≤ ϵ ^ Cm * X := mul_le_mul_of_nonneg_right h1 hX0.le
      _ ≤ (rad O M μs / rad O O.n μs) * X := mul_le_mul_of_nonneg_right h3 hX0.le
      _ = X * (rad O M μs / rad O O.n μs) := mul_comm _ _
  have hsh := round_shrink B hN hμP.2 (hg μs hμP) hy0 hy1 hx'0 (hXx.trans hxy.le) hx'X
    (j := j) (m := ml) hjN hml' hch
  rw [show x' * rad O O.n μs = X * rad O M μs by
    rw [hx']; field_simp] at hsh
  -- the last step
  have hst := C.step (m + 1)
  have hdom := C.dom (m + 1)
  have hhalf := C'.half (m + 1)
  rw [hlast] at hst hdom hhalf
  have hne := lastStep_ne hζ hϵ hϵ1 hst
  have hround : ∀ s ∈ ball (0 : ℂ) (1 / 2), RoundAt O (lastStep ζ ϵ s) M (rad O M (lastStep ζ ϵ s)) (g (lastStep ζ ϵ s)) y :=
    fun s hs => by
      have hμ := hhalf s hs
      have hz' := fun i h1 h2 => hzα _ hμ.2 i h1 h2 (Or.inl (hne s (half_sub hs)))
      exact (hg _ hμ).mono (rad_pos O (by omega) hz') (rad_anti O (by omega) hnM _) hnM
        (fun i h1 h2 => rad_le O M _ h1 h2) (rad_eq O (by omega) _)
  have hl0 : lastStep ζ ϵ 0 = μs := lastStep_zero ζ ϵ
  rw [← hl0] at hsh
  have hcap := step_small B hN hE hst.diff hdom hM
    (fun s hs i h1 h2 => hzα _ (hdom s hs) i h1 h2 (Or.inl (hne s hs))) hround hy0 hy1 hx0 hxy.le hjN hsh s hs
  refine ⟨_, _, fun j hj => ?_, hcap⟩
  rw [mem_ball_iff_norm] at hj
  have h1 := rad_le O M (lastStep ζ ϵ s) (i := j + 1) (by omega) (by have := j.2; omega)
  have h2 := (hround s hs).pos
  nlinarith

/-- **Lemma 12.4, small `k`** [Jas26b, pp. 60-61]: the round disks `D(α, x^E s)`, `x = y/4`, `y = c₈δ²/(2k)`, capture the
sides along the steps, and on the half disk of the last step `D(α, x s')`, `s'` the least distance to the `M` marks,
captures them, at the turn `J = ⌈T₁⌉ + (m + 1)⌈(E - 1) log(1/x)/y⌉ + ⌈C_m log(1/ϵ)/y⌉`. Hypotheses: (7.1) (`h71`, NEW); at the
center the critical orbit is the cycle `W` (`hz0`, NEW: the center of `H`); the based disk at the center with Lemma 6.9(d)
and the inverse lift on `D(0, ρ₀)` (`hϖ … hIe`, NEW); the lifts `u` with Proposition 11.3(c) and Lemma 11.2(b) (`hlift`,
`h113`, `h112`, NEW); and the distance of the marks at `μ_*` (`hmarks`, see the report). -/
theorem capture_small {O : Obj} {Dm : Set ℂ} {N : ℕ} (B : Basic O Dm N) (hN : 1 ≤ N) {E : ℝ}
    (hE : ∀ q : ℂ → ℂ, DifferentiableOn ℂ q (ball 0 1) → (∀ s ∈ ball (0 : ℂ) 1, q s ≠ 0 ∧ q s ≠ 1) → ∀ x : ℝ, 0 < x →
      x ≤ 1 / 3 → ‖q 0‖ ≤ x ^ E → ∀ s ∈ ball (0 : ℂ) (1 / 2), ‖q s‖ < x) (hE1 : 1 ≤ E)
    {ζ : ℂ} (hζ : ‖ζ‖ = 1) {δ c₈ : ℝ} (hc₈ : 0 < c₈) (hc₈1 : c₈ ≤ 1) (hδ : 0 < δ) (hδ1 : δ ≤ 1) (hζδ : δ ≤ ‖1 - ζ‖)
    {ϵ : ℝ} (hϵ : 0 < ϵ) (hϵ1 : ϵ ≤ 1) (hϵc : ϵ ≤ c₈ * δ ^ 2) (hDm : ball (0 : ℂ) 1 ∪ ball ζ ϵ ⊆ Dm)
    {rs ρ₃ : ℝ} (hrs0 : 0 < rs) (hrs : rs ≤ 1 / 2) (hρ0 : 0 < ρ₃) (hρ : ρ₃ ≤ rs / 4)
    (h71 : ∀ μ ∈ Pi c₈ ζ δ, ‖deriv (O.F μ) (O.α μ)‖⁻¹ ≤ 1 - c₈ * δ ^ 2 / O.k)
    (hz0 : ∀ i, 1 ≤ i → i ≤ O.n → ∃ j, O.z i 0 = O.w j 0)
    {ϖ Iv : ℂ → ℂ} {ρ₀ : ℝ} (hρ₀ : 0 < ρ₀) (hρ₁ : ρ₀ ≤ 1) (hϖ : DifferentiableOn ℂ ϖ (ball 0 1)) (hϖ0 : ϖ 0 = O.α 0)
    (h69 : InjOn ϖ (ball 0 ρ₀)) (hϖz : ∀ u ∈ ball (0 : ℂ) ρ₀, ∀ l, 1 ≤ l → l ≤ O.n → ϖ u ≠ O.z l 0)
    (hIc : ContinuousOn Iv (ball 0 ρ₀)) (hIm : MapsTo Iv (ball 0 ρ₀) (ball 0 1)) (hI0 : Iv 0 = 0)
    (hIe : ∀ u ∈ ball (0 : ℂ) ρ₀, O.F 0 (ϖ (Iv u)) = ϖ u)
    {L C₁₇ : ℝ} {u : Bool → ℝ → ℂ} (hlift : ∀ σ, ∀ d ∈ Icc (0 : ℝ) ((N + 2) * O.n : ℕ), ϖ (u σ d) = O.y σ d 0)
    (h113 : ∀ σ d (x : ℝ), 0 < x → x ≤ 1 / 4 → O.n * (2 * L ^ 2 + C₁₇ * √L + C₁₇ * O.k * Real.log (2 / x)) ≤ d →
      ‖u σ d‖ ≤ x)
    (h112 : ∀ σ d, O.n * (2 * L ^ 2 + C₁₇ * √L) ≤ d → u σ (d + O.n) = Iv (u σ d)) (hC₁₇ : 0 ≤ C₁₇)
    {M : ℕ} (hM : M + (N + 2) * O.n ≤ 4 * N * O.n) (hnM : O.n ≤ M) {Cm : ℝ} (hCm : 0 ≤ Cm)
    (hmarks : ϵ ^ Cm * rad O O.n (((1 - ϵ / 16 : ℝ) : ℂ) * ζ) ≤ rad O M (((1 - ϵ / 16 : ℝ) : ℂ) * ζ)) :
    ∃ m : ℕ, (m : ℝ) ≤ 1 + 8 / ρ₃ * max 0 (Real.log (16 / ϵ)) ∧
      ∀ J : ℕ, J = ⌈2 * L ^ 2 + C₁₇ * √L + C₁₇ * O.k * Real.log (2 / (ρ₀ * (c₈ * δ ^ 2 / (8 * O.k)) ^ E / 32))⌉₊ +
        (m + 1) * ⌈(E - 1) * Real.log (1 / (c₈ * δ ^ 2 / (8 * O.k))) / (c₈ * δ ^ 2 / (2 * O.k))⌉₊ +
        ⌈Cm * Real.log (1 / ϵ) / (c₈ * δ ^ 2 / (2 * O.k))⌉₊ → J ≤ N →
      ∀ s ∈ ball (0 : ℂ) (1 / 2), ∃ (U : Set ℂ) (g : ℂ → ℂ), (∀ j : Fin M, O.z (j + 1) (lastStep ζ ϵ s) ∉ U) ∧
        Captures (O.F (lastStep ζ ϵ s)) O.n (O.α (lastStep ζ ϵ s)) (fun σ d => O.y σ d (lastStep ζ ϵ s)) U J g := by
  have hk2 : (2 : ℝ) ≤ O.k := by exact_mod_cast B.two_le
  have hy0 : 0 < c₈ * δ ^ 2 / (2 * O.k) := by positivity
  have hzα : ∀ μ ∈ Dm, ∀ i, 1 ≤ i → i ≤ M → (μ ≠ 0 ∨ i ≤ O.n) → O.z i μ ≠ O.α μ := fun μ hμ i hi1 hiM h => by
    by_cases hμ0 : μ = 0
    · subst hμ0
      have hin : i ≤ O.n := h.resolve_left (not_not.2 rfl)
      obtain ⟨j, hj⟩ := hz0 i hi1 hin
      rw [hj]; exact B.wv j 0 0 hμ
    · exact B.z_ne_v hμ hμ0 (by nlinarith) 0
  have h71' : ∀ μ ∈ Pi c₈ ζ δ, ‖deriv (O.F μ) (O.α μ)‖⁻¹ ≤ 1 - 2 * (c₈ * δ ^ 2 / (2 * O.k)) := fun μ hμ => by
    have := h71 μ hμ
    have e : 2 * (c₈ * δ ^ 2 / (2 * O.k)) = c₈ * δ ^ 2 / O.k := by field_simp
    rw [e]; exact this
  have hex : ∀ μ, ∃ g : ℂ → ℂ, μ ∈ Pi c₈ ζ δ ∩ Dm → RoundAt O μ O.n (rad O O.n μ) g (c₈ * δ ^ 2 / (2 * O.k)) := fun μ => by
    by_cases h : μ ∈ Pi c₈ ζ δ ∩ Dm
    · obtain ⟨g, hg⟩ := exists_round B h.2 le_rfl (fun i h1 h2 => hzα μ h.2 i h1 (h2.trans hnM) (Or.inr h2)) (h71' μ h.1)
      exact ⟨g, fun _ => hg⟩
    · exact ⟨id, fun h' => absurd h' h⟩
  choose g hg using hex
  obtain ⟨m, hm, hch⟩ := small_chain B hN hE hE1 hζ hc₈ hc₈1 hδ hδ1 hζδ hϵ hϵ1 hϵc hDm hrs0 hrs hρ0 hρ h71 hz0 hρ₀ hρ₁ hϖ
    hϖ0 h69 hϖz hIc hIm hI0 hIe hlift h113 h112 hC₁₇ hM hnM hCm hmarks hg hzα
  refine ⟨m, hm, fun J hJ hJN => ?_⟩
  have h1 := hch (by omega)
  rw [hJ]
  exact small_end B hN hE hE1 hζ hc₈ hc₈1 hδ hδ1 hζδ hϵ hϵ1 hϵc hDm hrs0 hrs hρ0 hρ h71
    hM hnM hmarks hg hzα rfl (by omega) h1

end MLC.Transport
