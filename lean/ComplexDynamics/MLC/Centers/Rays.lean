/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Centers.Geometry

@[expose] public section

/-! # Centers, Rays

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

/-! ## External rays -/

/-- the point of angle `φ` (in turns) on the unit circle -/
noncomputable def uc (φ : ℝ) : ℂ := exp (2 * π * Complex.I * φ)

lemma norm_uc (φ : ℝ) : ‖uc φ‖ = 1 := by
  rw [uc, show 2 * (π : ℂ) * Complex.I * φ = ((2 * π * φ : ℝ) : ℂ) * Complex.I by push_cast; ring, norm_exp_ofReal_mul_I]

/-- the Böttcher coordinate of the point of depth `d` (height `2^{-d}`) on the external ray of angle `ϑ` -/
noncomputable def wd (ϑ d : ℝ) : ℂ := ((Real.exp ((2 : ℝ) ^ (-d)) : ℝ) : ℂ) * uc ϑ

lemma norm_wd (ϑ d : ℝ) : ‖wd ϑ d‖ = Real.exp ((2 : ℝ) ^ (-d)) := by
  rw [wd, norm_mul, norm_uc, mul_one, norm_real, Real.norm_of_nonneg (Real.exp_pos _).le]

lemma log_wd (ϑ d : ℝ) : Real.log ‖wd ϑ d‖ = (2 : ℝ) ^ (-d) := by rw [norm_wd, Real.log_exp]

lemma one_lt_wd (ϑ d : ℝ) : 1 < ‖wd ϑ d‖ := by rw [norm_wd]; exact Real.one_lt_exp_iff.2 (Real.rpow_pos_of_pos two_pos _)

lemma continuous_wd (ϑ : ℝ) : Continuous (wd ϑ) := by
  unfold wd
  have : Continuous fun d : ℝ => (2 : ℝ) ^ (-d) := continuous_const.rpow continuous_neg fun d => Or.inl two_ne_zero
  fun_prop

/-- the point of depth `d` on the external ray of angle `ϑ` of `f_c` -/
noncomputable def ray (Y : ℂ → ℂ → ℂ) (c : ℂ) (ϑ d : ℝ) : ℂ := Y (wd ϑ d) c

/-- the external ray of angle `ϑ` lands at `x` -/
def Lands (Y : ℂ → ℂ → ℂ) (c : ℂ) (ϑ : ℝ) (x : ℂ) : Prop := Tendsto (ray Y c ϑ) atTop (𝓝 x)

/-- the ray from its landing point (`t = 0`) to depth `d` (`t = 1`) -/
noncomputable def rfun (Y : ℂ → ℂ → ℂ) (c : ℂ) (ϑ d : ℝ) (x : ℂ) (t : ℝ) : ℂ := if t ≤ 0 then x else ray Y c ϑ (d + (1 / t - 1))

variable {Y : ℂ → ℂ → ℂ} {c x : ℂ} {ϑ d : ℝ}

lemma continuous_ray (hY : Ext Y) (h0 : Gr c 0 = 0) (ϑ : ℝ) : Continuous (ray Y c ϑ) := by
  refine hY.cont.comp_continuous (f := fun d => (wd ϑ d, c)) ((continuous_wd ϑ).prodMk continuous_const) fun d => ⟨one_lt_wd ϑ d, ?_⟩
  simp only [h0]; exact Real.log_pos (one_lt_wd ϑ d)

lemma continuousOn_rfun (hY : Ext Y) (h0 : Gr c 0 = 0) (hx : Lands Y c ϑ x) (d : ℝ) : ContinuousOn (rfun Y c ϑ d x) (Ici 0) := by
  intro t ht
  rcases (mem_Ici.1 ht).eq_or_lt with rfl | ht0
  · have h1 : Tendsto (rfun Y c ϑ d x) (𝓝[>] 0) (𝓝 x) := by
      have h2 : Tendsto (fun t : ℝ => d + (1 / t - 1)) (𝓝[>] 0) atTop := by
        simp only [one_div]
        exact tendsto_atTop_add_const_left _ _ (tendsto_atTop_add_const_right _ _ tendsto_inv_nhdsGT_zero)
      refine (hx.comp h2).congr' ?_
      filter_upwards [self_mem_nhdsWithin] with s hs
      rw [rfun, ite_eq_right (not_le.2 hs)]; rfl
    have h3 : ContinuousWithinAt (rfun Y c ϑ d x) (Ioi 0) 0 := by
      have : rfun Y c ϑ d x 0 = x := by simp [rfun]
      rw [ContinuousWithinAt, this]; exact h1
    have h4 := h3.insert
    rwa [insert_Ioi] at h4
  · have h1 : ContinuousAt (fun t : ℝ => ray Y c ϑ (d + (1 / t - 1))) t := by
      refine (continuous_ray hY h0 ϑ).continuousAt.comp ?_
      exact continuousAt_const.add ((continuousAt_const.div continuousAt_id ht0.ne').sub continuousAt_const)
    refine (h1.congr ?_).continuousWithinAt
    filter_upwards [Ioi_mem_nhds ht0] with s hs
    rw [rfun, ite_eq_right (not_le.2 hs)]

/-- the external ray as a path from the landing point to depth `d` -/
noncomputable def rpath (hY : Ext Y) (h0 : Gr c 0 = 0) (hx : Lands Y c ϑ x) (d : ℝ) : Path x (ray Y c ϑ d) :=
  ⟨⟨fun t => rfun Y c ϑ d x t, (continuousOn_rfun hY h0 hx d).comp_continuous (by fun_prop) fun t => t.2.1⟩, by simp [rfun], by simp [rfun]⟩

/-- the Böttcher coordinate along the ray path -/
noncomputable def wt (ϑ d : ℝ) (t : I) : ℂ := wd ϑ (d + (1 / (t : ℝ) - 1))

lemma rpath_ray (hY : Ext Y) (h0 : Gr c 0 = 0) (hx : Lands Y c ϑ x) (d : ℝ) (t : I) (ht : 0 < t) : rpath hY h0 hx d t = Y (wt ϑ d t) c := by
  change rfun Y c ϑ d x t = _
  rw [rfun, ite_eq_right (not_le.2 (by exact_mod_cast ht))]; rfl

/-! ## The charts over a hyperbolic component -/

/-- **PROVED where used** (`ParamFacts.Charts₀.charts`): facts (Douady-Hubbard; [Mil90, Section 6, with Böttcher's theorem 6.7]; Carathéodory; [MSS83]) on the hyperbolic component with multiplier chart `ψ`, of
period `n`, `0 < |μ| < 1`:
`a μ` is the point of the attracting cycle in the immediate basin of `0`; `B μ i`, `0 ≤ i < n`, is the inverse of a disk coordinate of the
immediate basin `D_i` of `f^i(0)`, a Jordan domain, extended to the closed disk, centered at the point of the cycle; the coordinate of
`D_0` is normalized as in Section 10.2 of [Jas26b], so that the return is `b ↦ (μ/|μ|) Q_{|μ|}(b)` and `b(0) = (1-q)/(1+q)` for
`|μ| = (1-q²)/(1+q²)`, and the others so that `f` is the identity in the coordinates from `D_1` to `D_0`. The closed basins move continuously. -/
structure Charts (ψ : ℂ → ℂ) (n : ℕ) (a : ℂ → ℂ) (B : ℂ → ℕ → ℂ → ℂ) : Prop where
  a_diff : DifferentiableOn ℂ a (ball 0 1)
  a_cycle : ∀ μ : ℂ, ‖μ‖ < 1 → IsCycle (ψ μ) n (a μ) μ
  chart : ∀ μ : ℂ, 0 < ‖μ‖ → ‖μ‖ < 1 → ∀ i < n, JordanChart (B μ i)
  img : ∀ μ : ℂ, 0 < ‖μ‖ → ‖μ‖ < 1 → ∀ i < n, B μ i '' ball 0 1 = basin (ψ μ) i
  zero : ∀ μ : ℂ, 0 < ‖μ‖ → ‖μ‖ < 1 → ∀ i < n, B μ i 0 = (f (ψ μ))^[i] (a μ)
  a_zero : a 0 = 0
  dyn : ∀ μ : ℂ, 0 < ‖μ‖ → ‖μ‖ < 1 → ∀ i < n, ∀ b ∈ closedBall (0 : ℂ) 1,
    f (ψ μ) (B μ i b) = B μ ((i + 1) % n) (if i = 0 then μ / ‖μ‖ * Qr ‖μ‖ b else b)
  crit : ∀ μ : ℂ, ∀ q : ℝ, 0 < q → q < 1 → ‖μ‖ = rs q → B μ 0 (b0 q) = 0
  disj : ∀ μ : ℂ, 0 < ‖μ‖ → ‖μ‖ < 1 → ∀ i < n, ∀ j < n, i ≠ j → Disjoint (B μ i '' ball 0 1) (B μ j '' ball 0 1)
  cont : ContinuousOn (fun q : ℂ × ℂ => B q.1 0 q.2) ({μ | 0 < ‖μ‖ ∧ ‖μ‖ < 1} ×ˢ closedBall 0 1)

/-- **PROVED where used** (`ParamFacts.hasCharts`): the charts exist for the main cardioid and for every satellite component. -/
def HasCharts : Prop := ∀ (κ : ℝ) (ψ : ℂ → ℂ) (n : ℕ), 0 < κ → Comp κ ψ n → ∃ a B, Charts ψ n a B

lemma Charts.sys {ψ : ℂ → ℂ} {n : ℕ} {a : ℂ → ℂ} {B : ℂ → ℕ → ℂ → ℂ} (h : Charts ψ n a B) {μ : ℂ} (h0 : 0 < ‖μ‖) (h1 : ‖μ‖ < 1) :
    Sys n (B μ) :=
  ⟨(h.a_cycle μ h1).pos, fun i hi => (h.chart μ h0 h1 i hi).diff, fun i hi => (h.chart μ h0 h1 i hi).cont,
    fun i hi => (h.chart μ h0 h1 i hi).inj', h.disj μ h0 h1⟩

/-- **Coordinates at a center** `c` of period `n`: `B i` is the inverse of the internal coordinate `b_i` of the immediate basin `D_i` of
`f^i(0)`, a Jordan domain, extended to the closed disk. The coordinates are determined by these properties. -/
structure Coord (c : ℂ) (n : ℕ) (B : ℕ → ℂ → ℂ) : Prop where
  chart : ∀ i < n, JordanChart (B i)
  img : ∀ i < n, B i '' ball 0 1 = basin c i
  zero : ∀ i < n, B i 0 = (f c)^[i] 0
  dyn : ∀ i < n, ∀ b ∈ closedBall (0 : ℂ) 1, f c (B i b) = B ((i + 1) % n) (if i = 0 then b ^ 2 else b)
  disj : ∀ i < n, ∀ j < n, i ≠ j → Disjoint (B i '' ball 0 1) (B j '' ball 0 1)

/-- **PROVED** (`CoverFacts.centerCoord`; Böttcher's theorem at a superattracting cycle, [Mil90, Theorem 6.7]; Douady-Hubbard; the Fatou components of a
hyperbolic quadratic polynomial are Jordan domains; Carathéodory). -/
def CenterCoord : Prop := ∀ (c : ℂ) (n : ℕ), IsCycle c n 0 0 → ∃ B, Coord c n B

/-! ## Half-disk steps -/

/-- iteration of steps that halve the distance to `T` -/
lemma steps {C T : ℝ} (hC : 1 ≤ C) {P : ℝ → ℝ → Prop} {r₀ r₁ : ℝ} (h01 : r₀ ≤ r₁) (h1 : r₁ < T)
    (h : ∀ ρ ρ' ℓ : ℝ, r₀ ≤ ρ → ρ ≤ ρ' → ρ' ≤ r₁ → ρ' - ρ ≤ (T - ρ) / 2 → 0 ≤ ℓ → P ρ ℓ → P ρ' (C * (1 + ℓ))) {J : ℕ}
    (hJ : (T - r₀) / 2 ^ J ≤ T - r₁) {ℓ : ℝ} (hℓ : 0 ≤ ℓ) (h0 : P r₀ ℓ) : ∃ ℓ' : ℝ, 0 ≤ ℓ' ∧ ℓ' ≤ (2 * C) ^ J * (1 + ℓ) ∧ P r₁ ℓ' := by
  have key : ∀ j : ℕ, ∃ ρ ℓ', r₀ ≤ ρ ∧ ρ ≤ r₁ ∧ (T - ρ ≤ (T - r₀) / 2 ^ j ∨ ρ = r₁) ∧ 0 ≤ ℓ' ∧ 1 + ℓ' ≤ (2 * C) ^ j * (1 + ℓ) ∧ P ρ ℓ' := by
    intro j
    induction j with
    | zero => exact ⟨r₀, ℓ, le_rfl, h01, Or.inl (by simp), hℓ, by simp, h0⟩
    | succ j ih =>
      obtain ⟨ρ, ℓ', h2, h3, h4, h5, h6, h7⟩ := ih
      refine ⟨min r₁ ((ρ + T) / 2), C * (1 + ℓ'), le_min h01 (by linarith), min_le_left _ _, ?_, by positivity, ?_, ?_⟩
      · rcases le_total r₁ ((ρ + T) / 2) with h8 | h8
        · right; exact min_eq_left h8
        · rcases h4 with h4 | rfl
          · left; rw [min_eq_right h8, pow_succ, ← div_div]; linarith
          · left; exfalso; linarith
      · rw [pow_succ]
        calc 1 + C * (1 + ℓ') ≤ 2 * C * (1 + ℓ') := by nlinarith
          _ ≤ 2 * C * ((2 * C) ^ j * (1 + ℓ)) := by gcongr
          _ = _ := by ring
      · refine h ρ _ ℓ' h2 (le_min h3 (by linarith)) (min_le_left _ _) ?_ h5 h7
        have := min_le_right r₁ ((ρ + T) / 2); linarith
  obtain ⟨ρ, ℓ', h2, h3, h4, h5, h6, h7⟩ := key J
  obtain rfl : ρ = r₁ := by rcases h4 with h4 | h4 <;> linarith
  exact ⟨ℓ', h5, by linarith, h7⟩

/-- the marks of the cycle `W`: `f^i(a μ)` -/
def cy (ψ a : ℂ → ℂ) (n : ℕ) (i : Fin n) (μ : ℂ) : ℂ := (f (ψ μ))^[i] (a μ)

lemma iter_diff {ψ a : ℂ → ℂ} {μ : ℂ} (h1 : DifferentiableAt ℂ ψ μ) (h2 : DifferentiableAt ℂ a μ) (j : ℕ) :
    DifferentiableAt ℂ (fun μ => (f (ψ μ))^[j] (a μ)) μ := by
  induction j with
  | zero => exact h2
  | succ j ih =>
    simp only [Function.iterate_succ_apply', f] at ih ⊢
    exact (ih.pow 2).add h1

/-- `β_c` as a function: the internal radius from modulus `1/2` to the landing point, and the external ray to depth `d` -/
noncomputable def bf (Y : ℂ → ℂ → ℂ) (c : ℂ) (ϑ d : ℝ) (Ψ : ℂ → ℂ) (u : ℂ) (t : I) : ℂ :=
  if (t : ℝ) ≤ 1 / 2 then Ψ (rd (1 / 2) u (2 * t)) else rfun Y c ϑ d (Ψ u) (2 * t - 1)

lemma Lay.S_iff {E : Set ℂ} {Ψ : ℂ → ℂ} {p u : ℂ} (hY : Ext Y) (h0 : Gr c 0 = 0) (hx : Lands Y c ϑ (Ψ u))
    (L : Lay Y c E (wt ϑ d) Ψ p u (Centers.ray Y c ϑ d) (rpath hY h0 hx d)) (ℓ : ℝ) : L.S ℓ ↔ Cls Eᶜ (ed E) (bf Y c ϑ d Ψ u) ℓ := by
  unfold Lay.S
  refine (cls_iff _ fun t => ?_).symm
  rw [Path.trans_apply, bf]
  split_ifs <;> rfl

/-- **From the center of `H⁻` to a parameter `r ξ`** (Section 10.5): with `J` half-disk steps, `2^{-J} ≤ 1 - r`, the length grows at most by the
factor `(2C)^J`, by Lemma 10.6 for the marks `W⁻`. -/
theorem stage_B (hQ : QSmall) (hM : MotionExt) (hD : QcDisk) : ∃ C : ℝ, 1 ≤ C ∧ ∀ (Y : ℂ → ℂ → ℂ), Ext Y → ∀ (κ : ℝ) (ψ : ℂ → ℂ) (n : ℕ), 0 < κ →
    Comp κ ψ n → (∀ μ : ℂ, ‖μ‖ < 1 → Gr (ψ μ) 0 = 0) → ∀ a B, Charts ψ n a B → ∀ B₀, Coord (ψ 0) n B₀ → ∀ ξ : ℂ, ‖ξ‖ = 1 →
    ∀ (r ϑ d : ℝ) (u : ℝ → ℂ) (u₀ : ℂ), 0 < r → r < 1 → ‖u₀‖ = 1 → Lands Y (ψ 0) ϑ (B₀ 0 u₀) →
    (∀ ρ : ℝ, 0 < ρ → ρ ≤ r → ‖u ρ‖ = 1 ∧ Lands Y (ψ (ρ * ξ)) ϑ (B (ρ * ξ) 0 (u ρ))) → ∀ J : ℕ, 1 / 2 ^ J ≤ 1 - r → ∀ ℓ : ℝ, 0 ≤ ℓ →
      Cls (pts (cy ψ a n) 0)ᶜ (ed (pts (cy ψ a n) 0)) (bf Y (ψ 0) ϑ d (B₀ 0) u₀) ℓ →
      ∃ ℓ' : ℝ, 0 ≤ ℓ' ∧ ℓ' ≤ (2 * C) ^ J * (1 + ℓ) ∧
        Cls (pts (cy ψ a n) (r * ξ))ᶜ (ed (pts (cy ψ a n) (r * ξ))) (bf Y (ψ (r * ξ)) ϑ d (B (r * ξ) 0) (u r)) ℓ' := by
  obtain ⟨C, hC, h106⟩ := lemma_10_6 hQ hM hD
  refine ⟨C, hC, ?_⟩
  intro Y hY κ ψ n hκ hcomp hG a B hB B₀ hB₀ ξ hξ r ϑ d u u₀ hr0 hr1 hu₀ hl₀ hu J hJ ℓ hℓ hS
  have hn : 0 < n := hcomp.n_pos
  have : NeZero n := ⟨hn.ne'⟩
  let Ψ : ℝ → ℂ → ℂ := fun ρ => if ρ ≤ 0 then B₀ 0 else B (ρ * ξ) 0
  let v : ℝ → ℂ := fun ρ => if ρ ≤ 0 then u₀ else u ρ
  have hnr : ∀ ρ : ℝ, 0 ≤ ρ → ‖(ρ : ℂ) * ξ‖ = ρ := fun ρ hρ => by rw [norm_mul, hξ, mul_one, norm_real, Real.norm_of_nonneg hρ]
  have hψd : DifferentiableOn ℂ ψ (ball 0 1) := fun μ hμ =>
    (hcomp.analytic (by rw [mem_ball_zero_iff] at hμ; linarith)).differentiableAt.differentiableWithinAt
  have hK : ∀ μ : ℂ, ‖μ‖ < 1 → ∀ i : Fin n, cy ψ a n i μ ∈ intK (ψ μ) := fun μ hμ i => by
    rcases eq_or_ne μ 0 with rfl | h0
    · have h1 : cy ψ a n i 0 ∈ basin (ψ 0) i := by
        rw [cy, hB.a_zero, ← hB₀.zero i i.2, ← hB₀.img i i.2]; exact mem_image_of_mem _ (mem_ball_self one_pos)
      exact connectedComponentIn_subset _ _ h1
    · have h0 := norm_pos_iff.2 h0
      have h1 : cy ψ a n i μ ∈ basin (ψ μ) i := by
        rw [cy, ← hB.zero μ h0 hμ i i.2, ← hB.img μ h0 hμ i i.2]; exact mem_image_of_mem _ (mem_ball_self one_pos)
      exact connectedComponentIn_subset _ _ h1
  have hinj : ∀ μ : ℂ, ‖μ‖ < 1 → Function.Injective fun i => cy ψ a n i μ := fun μ hμ i j hij => by
    have h1 := hB.a_cycle μ hμ
    have h2 := Function.iterate_injOn_Iio_minimalPeriod (f := f (ψ μ)) (x := a μ)
    rw [h1.per] at h2
    exact Fin.ext (h2 i.2 j.2 hij)
  have hLay : ∀ ρ : ℝ, 0 ≤ ρ → ρ ≤ r → ∃ (h0 : Gr (ψ (ρ * ξ)) 0 = 0) (hx : Lands Y (ψ (ρ * ξ)) ϑ (Ψ ρ (v ρ))),
      Lay Y (ψ (ρ * ξ)) (pts (cy ψ a n) (ρ * ξ)) (wt ϑ d) (Ψ ρ) 0 (v ρ) (ray Y (ψ (ρ * ξ)) ϑ d) (rpath hY h0 hx d) ∧
      cy ψ a n 0 (ρ * ξ) = Ψ ρ 0 := by
    intro ρ hρ hρr
    have hμ : ‖(ρ : ℂ) * ξ‖ < 1 := by rw [hnr ρ hρ]; linarith
    rcases hρ.eq_or_lt with rfl | hρ0
    · have e : ((0 : ℝ) : ℂ) * ξ = 0 := by simp
      rw [e] at hμ ⊢
      have e1 : Ψ 0 = B₀ 0 := ite_eq_left le_rfl
      have e2 : v 0 = u₀ := ite_eq_left le_rfl
      rw [e1, e2]
      have e3 : cy ψ a n 0 0 = B₀ 0 0 := by rw [hB₀.zero 0 hn, cy, hB.a_zero]; rfl
      refine ⟨hG _ hμ, hl₀, ⟨hB₀.chart 0 hn, hB₀.img 0 hn, by norm_num, ⟨0, e3⟩, finite_range _, ?_, ?_, hu₀, fun t ht => rpath_ray hY _ _ d t ht⟩, e3⟩
      · rintro _ ⟨i, rfl⟩; exact hK _ hμ i
      · rintro _ ⟨i, rfl⟩ h
        by_cases hi : (i : ℕ) = 0
        · rw [show i = 0 from Fin.ext hi]; exact e3
        · exfalso
          refine disjoint_left.1 (hB₀.disj i i.2 0 hn hi) ?_ (by rw [hB₀.img 0 hn]; exact h)
          exact ⟨0, mem_ball_self one_pos, by rw [hB₀.zero i i.2]; simp only [cy, hB.a_zero]⟩
    · have h0 : 0 < ‖(ρ : ℂ) * ξ‖ := by rw [hnr ρ hρ]; exact hρ0
      have e1 : Ψ ρ = B (ρ * ξ) 0 := ite_eq_right (not_le.2 hρ0)
      have e2 : v ρ = u ρ := ite_eq_right (not_le.2 hρ0)
      rw [e1, e2]
      obtain ⟨h2, h3⟩ := hu ρ hρ0 hρr
      have e3 : cy ψ a n 0 (ρ * ξ) = B (ρ * ξ) 0 0 := by rw [hB.zero _ h0 hμ 0 hn]; rfl
      refine ⟨hG _ hμ, h3, ⟨hB.chart _ h0 hμ 0 hn, hB.img _ h0 hμ 0 hn, by norm_num, ⟨0, e3⟩, finite_range _, ?_, ?_, h2,
        fun t ht => rpath_ray hY _ _ d t ht⟩, e3⟩
      · rintro _ ⟨i, rfl⟩; exact hK _ hμ i
      · rintro _ ⟨i, rfl⟩ h
        by_cases hi : (i : ℕ) = 0
        · rw [show i = 0 from Fin.ext hi]; exact e3
        · exfalso
          refine disjoint_left.1 (hB.disj _ h0 hμ i i.2 0 hn hi) ?_ (by rw [hB.img _ h0 hμ 0 hn]; exact h)
          exact ⟨0, mem_ball_self one_pos, by rw [hB.zero _ h0 hμ i i.2]; rfl⟩
  have key := steps (C := C) (T := 1) hC (P := fun ρ ℓ => Cls (pts (cy ψ a n) (ρ * ξ))ᶜ (ed (pts (cy ψ a n) (ρ * ξ)))
    (bf Y (ψ (ρ * ξ)) ϑ d (Ψ ρ) (v ρ)) ℓ) (r₀ := 0) hr0.le hr1 (fun ρ ρ' ℓ h1 h2 h3 h4 h5 h6 => by
      obtain ⟨g1, x1, L1, m1⟩ := hLay ρ h1 (h2.trans h3)
      obtain ⟨g2, x2, L2, m2⟩ := hLay ρ' (h1.trans h2) h3
      have hsub : ball ((ρ : ℂ) * ξ) (1 - ‖(ρ : ℂ) * ξ‖) ⊆ ball (0 : ℂ) 1 := ball_subset_ball' (by rw [dist_zero_right]; linarith)
      have hdist : ‖(ρ' : ℂ) * ξ - ρ * ξ‖ ≤ (1 - ‖(ρ : ℂ) * ξ‖) / 2 := by
        rw [hnr ρ h1, show (ρ' : ℂ) * ξ - ρ * ξ = ((ρ' - ρ : ℝ) : ℂ) * ξ by push_cast; ring, hnr _ (by linarith)]; exact h4
      have h7 := h106 Y hY ψ hψd (fun μ hμ => hG μ (mem_ball_zero_iff.1 hμ)) (ρ * ξ) (ρ' * ξ) (by rw [hnr ρ h1]; linarith) hdist (Fin n) (cy ψ a n)
        (fun i μ hμ => (iter_diff (hψd.differentiableAt (isOpen_ball.mem_nhds (hsub hμ)))
          (hB.a_diff.differentiableAt (isOpen_ball.mem_nhds (hsub hμ))) i).differentiableWithinAt)
        (fun μ hμ => hinj μ (mem_ball_zero_iff.1 (hsub hμ))) (fun μ hμ i => hK μ (mem_ball_zero_iff.1 (hsub hμ)) i) (wt ϑ d)
        (fun t _ => one_lt_wd _ _) (Ψ ρ) (Ψ ρ') 0 (v ρ) _ 0 (v ρ') _ _ _ L1 L2 0 m1 m2 ℓ h5
      exact (L2.S_iff hY g2 x2 _).1 (h7.1 ((L1.S_iff hY g1 x1 _).2 h6))) (J := J) (by simpa using hJ) hℓ (by
      have e : ((0 : ℝ) : ℂ) * ξ = 0 := by simp
      have e1 : Ψ 0 = B₀ 0 := ite_eq_left le_rfl
      have e2 : v 0 = u₀ := ite_eq_left le_rfl
      simp only [e, e1, e2]; exact hS)
  have e1 : Ψ r = B (r * ξ) 0 := ite_eq_right (not_le.2 hr0)
  have e2 : v r = u r := ite_eq_right (not_le.2 hr0)
  simp only [e1, e2] at key
  exact key

end MLC.Centers
end

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

variable {x y z x' : ℂ}

/-! ## The coordinate `χ` and the explicit path of Section 10.3 -/

/-- the denominator of `χ` -/
lemma chi_den {q : ℝ} (h0 : 0 < q) (h1 : q ≤ 1) {b : ℂ} (hb : ‖b‖ ≤ 1) : 2 * q ≤ ‖(1 - b) + q * (1 + b)‖ := by
  have h := norm_sub_norm_le ((1 + q : ℝ) : ℂ) (((1 - q : ℝ) : ℂ) * b)
  rw [norm_mul, norm_real, Real.norm_of_nonneg (add_nonneg zero_le_one h0.le), norm_real,
    Real.norm_of_nonneg (sub_nonneg.mpr h1), ofReal_add, ofReal_sub, ofReal_one] at h
  rw [show (1 - b) + q * (1 + b) = 1 + q - (1 - q) * b by ring]
  exact le_trans (by linarith [mul_le_mul_of_nonneg_left hb (sub_nonneg.mpr h1)]) h

lemma chi_den_ne {q : ℝ} (h0 : 0 < q) (h1 : q ≤ 1) {b : ℂ} (hb : ‖b‖ ≤ 1) : (1 - b) + q * (1 + b) ≠ 0 :=
  norm_pos_iff.1 (lt_of_lt_of_le (by linarith) (chi_den h0 h1 hb))

lemma chi_chi {q : ℝ} (h0 : 0 < q) (h1 : q ≤ 1) {b : ℂ} (hb : ‖b‖ ≤ 1) : chi q (chi q b) = b := by
  have h := chi_den_ne h0 h1 hb
  have hq : (q : ℂ) ≠ 0 := by exact_mod_cast h0.ne'
  unfold chi
  set D := (1 - b) + q * (1 + b) with hD
  have e1 : 1 - (1 - b - q * (1 + b)) / D = 2 * q * (1 + b) / D := by rw [eq_div_iff h, sub_mul, div_mul_cancel₀ _ h, hD]; ring
  have e2 : 1 + (1 - b - q * (1 + b)) / D = 2 * (1 - b) / D := by rw [eq_div_iff h, add_mul, div_mul_cancel₀ _ h, hD]; ring
  rw [e1, e2]
  have e3 : 2 * q * (1 + b) / D + q * (2 * (1 - b) / D) = 4 * q / D := by field_simp; ring
  rw [e3]
  field_simp; ring

lemma chi_sub {q : ℝ} (h0 : 0 < q) (h1 : q ≤ 1) {b b' : ℂ} (hb : ‖b‖ ≤ 1) (hb' : ‖b'‖ ≤ 1) : ‖chi q b - chi q b'‖ ≤ ‖b - b'‖ / q := by
  have h := chi_den_ne h0 h1 hb
  have h' := chi_den_ne h0 h1 hb'
  have e : chi q b - chi q b' = -(4 * q) * (b - b') / (((1 - b) + q * (1 + b)) * ((1 - b') + q * (1 + b'))) := by
    unfold chi; field_simp; ring
  have hn : ‖(-(4 * (q : ℂ)))‖ = 4 * q := by rw [norm_neg, norm_mul, norm_real, Real.norm_of_nonneg h0.le]; norm_num
  rw [e, norm_div, norm_mul, norm_mul, hn, div_le_div_iff₀ (mul_pos (norm_pos_iff.2 h) (norm_pos_iff.2 h')) h0]
  have h2 : (2 * q) * (2 * q) ≤ ‖(1 - b) + q * (1 + b)‖ * ‖(1 - b') + q * (1 + b')‖ :=
    mul_le_mul (chi_den h0 h1 hb) (chi_den h0 h1 hb') (by positivity) (norm_nonneg _)
  nlinarith [norm_nonneg (b - b')]

lemma normSq_chi {q : ℝ} (h0 : 0 < q) (h1 : q ≤ 1) {b : ℂ} (hb : ‖b‖ ≤ 1) :
    ‖(1 - b) + q * (1 + b)‖ ^ 2 * (1 - ‖chi q b‖ ^ 2) = 4 * q * (1 - ‖b‖ ^ 2) := by
  have h := norm_pos_iff.2 (chi_den_ne h0 h1 hb)
  rw [chi, norm_div, div_pow, mul_sub, mul_one, mul_div_cancel₀ _ (by positivity)]
  rw [← normSq_eq_norm_sq, ← normSq_eq_norm_sq, ← normSq_eq_norm_sq, normSq_apply, normSq_apply, normSq_apply]
  simp; ring

lemma norm_chi_le {q : ℝ} (h0 : 0 < q) (h1 : q ≤ 1) {b : ℂ} (hb : ‖b‖ ≤ 1) : ‖chi q b‖ ≤ 1 := by
  have h := normSq_chi h0 h1 hb
  have h2 : 0 < ‖(1 - b) + q * (1 + b)‖ ^ 2 := by have := norm_pos_iff.2 (chi_den_ne h0 h1 hb); positivity
  have h3 : 0 ≤ 4 * q * (1 - ‖b‖ ^ 2) := by have : ‖b‖ ^ 2 ≤ 1 := pow_le_one₀ (norm_nonneg _) hb
                                            have : 0 ≤ 1 - ‖b‖ ^ 2 := by linarith
                                            positivity
  rw [← h] at h3
  have h4 := nonneg_of_mul_nonneg_right h3 h2
  nlinarith [norm_nonneg (chi q b)]

lemma norm_chi_eq {q : ℝ} (h0 : 0 < q) (h1 : q ≤ 1) {b : ℂ} (hb : ‖b‖ = 1) : ‖chi q b‖ = 1 := by
  have h := normSq_chi h0 h1 hb.le
  have h2 : 0 < ‖(1 - b) + q * (1 + b)‖ ^ 2 := by have := norm_pos_iff.2 (chi_den_ne h0 h1 hb.le); positivity
  rw [hb, one_pow, sub_self, mul_zero] at h
  have h4 := (mul_eq_zero.1 h).resolve_left h2.ne'
  have h5 : ‖chi q b‖ ^ 2 = 1 := by linarith
  exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 h5

/-- the path in the coordinate `log χ`: from `L₀` straight to `iπ`, then along the imaginary axis to `iθ` -/
noncomputable def ell (L₀ : ℂ) (θ t : ℝ) : ℂ :=
  L₀ + ((min (2 * t) 1 : ℝ) : ℂ) * (π * Complex.I - L₀) + ((max (2 * t - 1) 0 : ℝ) : ℂ) * ((θ - π) * Complex.I)

lemma ell_zero (L₀ : ℂ) (θ : ℝ) : ell L₀ θ 0 = L₀ := by simp [ell]
lemma ell_one (L₀ : ℂ) (θ : ℝ) : ell L₀ θ 1 = θ * Complex.I := by
  rw [ell, min_eq_right (by norm_num), max_eq_left (by norm_num)]; push_cast; ring

lemma ell_first {L₀ : ℂ} {θ t : ℝ} (ht : t ≤ 1 / 2) : ell L₀ θ t = L₀ + ((2 * t : ℝ) : ℂ) * (π * Complex.I - L₀) := by
  rw [ell, min_eq_left (by linarith), max_eq_right (by linarith)]; push_cast; ring

lemma ell_second {L₀ : ℂ} {θ t : ℝ} (ht : 1 / 2 ≤ t) : ell L₀ θ t = ((π + (2 * t - 1) * (θ - π) : ℝ) : ℂ) * Complex.I := by
  rw [ell, min_eq_right (by linarith), max_eq_left (by linarith)]; push_cast; ring

lemma ell_re {L₀ : ℂ} (hL : L₀.re ≤ 0) {θ t : ℝ} (ht : 0 ≤ t) : L₀.re ≤ (ell L₀ θ t).re ∧ (ell L₀ θ t).re ≤ 0 := by
  rcases le_total t (1 / 2) with h | h
  · have : (ell L₀ θ t).re = L₀.re * (1 - 2 * t) := by rw [ell_first h]; simp; ring
    rw [this]; constructor <;> nlinarith
  · have : (ell L₀ θ t).re = 0 := by rw [ell_second h]; simp
    rw [this]; exact ⟨hL, le_rfl⟩

lemma ell_sub (L₀ : ℂ) (θ s t : ℝ) : ‖ell L₀ θ s - ell L₀ θ t‖ ≤ (2 * ‖π * Complex.I - L₀‖ + 2 * |θ - π|) * |s - t| := by
  have e : ell L₀ θ s - ell L₀ θ t = ((min (2 * s) 1 - min (2 * t) 1 : ℝ) : ℂ) * (π * Complex.I - L₀) +
      ((max (2 * s - 1) 0 - max (2 * t - 1) 0 : ℝ) : ℂ) * ((θ - π) * Complex.I) := by
    unfold ell; rw [ofReal_sub, ofReal_sub]; ring
  have h1 : |min (2 * s) 1 - min (2 * t) 1| ≤ 2 * |s - t| := by
    rw [min_def, min_def]
    split_ifs <;> rw [abs_le] <;> constructor <;> cases abs_cases (s - t) <;> linarith
  have h2 : |max (2 * s - 1) 0 - max (2 * t - 1) 0| ≤ 2 * |s - t| := by
    rw [max_def, max_def]
    split_ifs <;> rw [abs_le] <;> constructor <;> cases abs_cases (s - t) <;> linarith
  have h3 : ‖((θ : ℂ) - π) * Complex.I‖ = |θ - π| := by
    rw [norm_mul, norm_I, mul_one, ← ofReal_sub, norm_real, Real.norm_eq_abs]
  rw [e]
  refine (norm_add_le _ _).trans ?_
  rw [norm_mul, norm_mul, norm_real, norm_real, Real.norm_eq_abs, Real.norm_eq_abs, h3]
  have := abs_nonneg (θ - π)
  have := norm_nonneg (π * Complex.I - L₀)
  nlinarith [mul_le_mul_of_nonneg_right h1 this, mul_le_mul_of_nonneg_right h2 (abs_nonneg (θ - π))]

/-- the exponential contracts the closed left half-plane -/
lemma exp_sub_le {a b : ℂ} (ha : a.re ≤ 0) (hb : b.re ≤ 0) : ‖exp a - exp b‖ ≤ ‖a - b‖ := by
  have h := (convex_halfSpace_re_le (0 : ℝ)).norm_image_sub_le_of_norm_deriv_le (𝕜 := ℂ) (f := exp) (C := 1) (x := b) (y := a)
    (fun z _ => Complex.differentiableAt_exp) (fun z hz => by rw [Complex.deriv_exp, norm_exp]; exact Real.exp_le_one_iff.2 hz) hb ha
  simpa using h

/-- the path of Section 10.3 in the disk coordinate `b` -/
noncomputable def kap (q : ℝ) (L₀ : ℂ) (θ t : ℝ) : ℂ := chi q (exp (ell L₀ θ t))

lemma norm_exp_le {a : ℂ} (h : a.re ≤ 0) : ‖exp a‖ ≤ 1 := by rw [norm_exp]; exact Real.exp_le_one_iff.2 h

lemma kap_norm {q : ℝ} (h0 : 0 < q) (h1 : q ≤ 1) {L₀ : ℂ} (hL : L₀.re ≤ 0) {θ t : ℝ} (ht : 0 ≤ t) : ‖kap q L₀ θ t‖ ≤ 1 :=
  norm_chi_le h0 h1 (norm_exp_le (ell_re hL ht).2)

lemma kap_sub {q : ℝ} (h0 : 0 < q) (h1 : q ≤ 1) {L₀ : ℂ} (hL : L₀.re ≤ 0) {θ s t : ℝ} (hs : 0 ≤ s) (ht : 0 ≤ t) :
    ‖kap q L₀ θ s - kap q L₀ θ t‖ ≤ (2 * ‖π * Complex.I - L₀‖ + 2 * |θ - π|) / q * |s - t| := by
  have h2 := (ell_re (θ := θ) hL hs).2
  have h3 := (ell_re (θ := θ) hL ht).2
  refine (chi_sub h0 h1 (norm_exp_le h2) (norm_exp_le h3)).trans ?_
  rw [div_mul_eq_mul_div]
  gcongr
  exact (exp_sub_le h2 h3).trans (ell_sub _ _ _ _)

/-! ## Exchange of initial parts -/

/-- **Exchange of the initial part of a path.** `κ₁`, `κ₂` are paths in the closed coordinate disk with the same end, Lipschitz with
constant `Λ`, at distance at least `η` from the marks `P`, that start in `|b| ≤ 1 - η/2`. -/
theorem swap {Ψ : ℂ → ℂ} (hΨ : JordanChart Ψ) {E : Set ℂ} (hE : E.Nonempty) {P : Set ℂ} (hp : ∀ b ∈ closedBall (0 : ℂ) 1, b ∉ P → Ψ b ∉ E)
    {a₁ a₂ u : ℂ} (κ₁ : Path a₁ u) (κ₂ : Path a₂ u) {η Λ : ℝ} (hη : 0 < η) (hη1 : η ≤ 1) (hΛ : 0 ≤ Λ)
    (h1 : ∀ t, κ₁ t ∈ closedBall (0 : ℂ) 1) (h2 : ∀ t, κ₂ t ∈ closedBall (0 : ℂ) 1) (hP1 : ∀ t, ∀ p ∈ P, η ≤ ‖κ₁ t - p‖)
    (hP2 : ∀ t, ∀ p ∈ P, η ≤ ‖κ₂ t - p‖) (ha1 : ‖a₁‖ ≤ 1 - η / 2) (ha2 : ‖a₂‖ ≤ 1 - η / 2)
    (hL1 : ∀ s t : I, ‖κ₁ s - κ₁ t‖ ≤ Λ * |(s : ℝ) - t|) (hL2 : ∀ s t : I, ‖κ₂ s - κ₂ t‖ ≤ Λ * |(s : ℝ) - t|)
    {R : Path (Ψ u) y} (hR : ∀ t, R t ∉ E) {ℓ : ℝ} (hℓ : 0 ≤ ℓ)
    (h : Short Eᶜ (ed E) ((mapOn κ₂ hΨ.cont h2).trans R) ℓ) :
    Short Eᶜ (ed E) ((mapOn κ₁ hΨ.cont h1).trans R) (16 * (256 * Λ / η + 2) + ℓ) := by
  obtain ⟨N, hN1, hN2⟩ : ∃ N : ℕ, 256 * Λ / η + 1 ≤ N ∧ (N : ℝ) ≤ 256 * Λ / η + 2 := by
    refine ⟨⌈256 * Λ / η + 1⌉₊, Nat.le_ceil _, ?_⟩
    have := Nat.ceil_lt_add_one (show 0 ≤ 256 * Λ / η + 1 by positivity)
    linarith
  have h0 : 0 ≤ 256 * Λ / η := by positivity
  have hNp : (0 : ℝ) < N := by linarith
  have hN' : 0 < N := by exact_mod_cast hNp
  have hnP1 : ∀ t, κ₁ t ∉ P := fun t ht => by have := hP1 t _ ht; rw [sub_self, norm_zero] at this; linarith
  have hnP2 : ∀ t, κ₂ t ∉ P := fun t ht => by have := hP2 t _ ht; rw [sub_self, norm_zero] at this; linarith
  have hω : Λ * (2 * (1 / N)) ≤ η / 128 := by
    have h3 : 256 * Λ / η ≤ N := by linarith
    rw [div_le_iff₀ hη] at h3
    rw [mul_one_div, mul_div_assoc', div_le_iff₀ hNp]; linarith
  have hext : ∀ {a : ℂ} (γ : Path a u), (∀ s t : I, ‖γ s - γ t‖ ≤ Λ * |(s : ℝ) - t|) → ∀ s s' : ℝ, |s - s'| ≤ 2 * (1 / N) →
      ‖γ.extend s - γ.extend s'‖ ≤ η / 128 := fun γ hγ s s' hs => by
    refine (hγ (projIcc 0 1 zero_le_one s) (projIcc 0 1 zero_le_one s')).trans (le_trans ?_ hω)
    gcongr
    exact (clip_sub s s').trans hs
  have hmod := trans_mod κ₁ κ₂.symm (hext κ₁ hL1) (fun s s' hs => by
    rw [Path.extend_symm_apply, Path.extend_symm_apply]
    exact hext κ₂ hL2 _ _ (by rwa [show 1 - s - (1 - s') = -(s - s') by ring, abs_neg]))
  have hall : ∀ t, (κ₁.trans κ₂.symm) t ∈ closedBall (0 : ℂ) 1 \ P ∧ ∀ p ∈ P, η ≤ ‖(κ₁.trans κ₂.symm) t - p‖ := fun t => by
    rw [Path.trans_apply]
    split_ifs
    · exact ⟨⟨h1 _, hnP1 _⟩, hP1 _⟩
    · rw [symm_ap]; exact ⟨⟨h2 _, hnP2 _⟩, hP2 _⟩
  have key := disk_short hΨ.cont hΨ.diff hΨ.inj' hE hp (κ₁.trans κ₂.symm) (fun t => (hall t).1) hη hη1 (fun t => (hall t).2) ha1 ha2
    (unif_mono N) (unif_zero N) (unif_self hN') fun i _ s hs => by
      have := hmod s (unif N i) (unif_diff hN' i hs); linarith
  have key2 : Short Eᶜ (ed E) ((mapOn κ₁ hΨ.cont h1).trans (mapOn κ₂ hΨ.cont h2).symm) (16 * N) := by
    refine short_of_eq (fun t => ?_) key
    change Ψ ((κ₁.trans κ₂.symm) t) = _
    rw [Path.trans_apply, Path.trans_apply]
    split_ifs <;> rfl
  refine (key2.change h (by positivity) hℓ (fun t => hp _ (h1 t) (hnP1 t)) (fun t => hp _ (h2 t) (hnP2 t)) hR).mono ?_
  gcongr

end MLC.Centers
end
