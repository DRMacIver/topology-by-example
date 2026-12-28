/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Vertex.Area
public import MLC.Vertex.Attraction
public import MLC.Vertex.Continuation
public import MLC.Vertex.Multiplier
public import MLC.Vertex.RealPart

@[expose] public section

/-! # Vertex, Across

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex Function
open scoped Real

namespace MLC.Vertex

/-! ## 8. Continuation across the circle: (a) without its last inequality, and (b) -/

/-- The data of Lemma 5.3: `H = ψ(𝔻)`, of period `k nm`, is attached at `ψp ξ` to its parent `ψp(𝔻)`, of period `nm`.
`V μ` is a vertex at `ψ μ`, `|μ| < 1`. `κ` is the absolute constant of Theorem 2.1; `εF` is a quarter of the constant `ε_F` of
Lemma 4.1, whose disk for `j = 2` is `|μ| < 1 + ε_F / 4`. No instance of the whole structure is given here, since `chart` and
`sat` need Theorem 2.1 for infinitely many components; `SatFun` and `AreaMap` have instances in Section 9. -/
structure SatData (κ εF : ℝ) (ψp ψ : ℂ → ℂ) (nm k : ℕ) (ξ : ℂ) (V : ℂ → ℂ) (E : ℂ → ℂ → ℂ) : Prop where
  /-- [Jas26b, Theorem 2.1] for the parent, or the parent is the main cardioid. NEW -/
  parent : Chart.IsChart' κ ψp
  /-- [Jas26b, Theorem 2.1] for `H`. NEW -/
  chart : Chart.IsChart κ ψ
  nm_pos : 0 < nm
  two_le : 2 ≤ k
  prim : IsPrimitiveRoot ξ k
  /-- definition of "attached" -/
  root : ψ 1 = ψp ξ
  /-- (2.1), [Jas26b, Proposition A.9]. NEW there, classical (Guckenheimer, McGehee; [Mil00b]) -/
  der : deriv ψ 1 = -(ξ * deriv ψp ξ) / k ^ 2
  /-- `ψ` is the inverse of the multiplier of the attracting cycle of `H`. ACCEPTED (Douady-Hubbard) -/
  cyc : ∀ μ : ℂ, ‖μ‖ < 1 → ∃ z, minimalPeriod (f (ψ μ)) z = k * nm ∧ m (k * nm) (ψ μ) z = μ
  /-- [Jas26b, Lemma 4.1(b)] with `j = 2`. NEW -/
  dist : ∀ μ : ℂ, ‖μ‖ < 1 + εF → μ ≠ 0 → ∀ i j : ℕ, i < j → j ≤ 2 * (k * nm) → (f (ψ μ))^[i] 0 ≠ (f (ψ μ))^[j] 0
  /-- the vertices move holomorphically over `H`, Lemma 5.1(c). ACCEPTED (implicit function theorem) -/
  V_branch : Branch ψ nm (ball 0 1) V
  /-- at the root of `H` the vertices become the parabolic cycle, of multiplier `ξ`. ACCEPTED [Mil00b] -/
  V_lim : Tendsto (fun μ => m nm (ψ μ) (V μ)) (𝓝[ball 0 1] 1) (𝓝 ξ)
  /-- near the root the extended chart of the parent is the inverse of the multiplier of the vertices. ACCEPTED -/
  V_chart : ∀ᶠ μ in 𝓝[ball 0 1] 1, ψp (m nm (ψ μ) (V μ)) = ψ μ
  /-- [Jas26b, Appendix B.3]. NEW, routine -/
  area : AreaMap k (fun μ => m nm (ψ μ) (V μ)) E
  /-- at every root of unity `η ≠ 1` a component is attached to `H`; it has a chart (Theorem 2.1), (2.1) holds for it, and its
  chart is the inverse of the multiplier of its attracting cycle. NEW / ACCEPTED as for `H` -/
  sat : ∀ (r : ℕ) (η : ℂ), 2 ≤ r → IsPrimitiveRoot η r → ∃ ψ' : ℂ → ℂ, Chart.IsChart κ ψ' ∧ ψ' 1 = ψ η ∧
    deriv ψ' 1 = -(η * deriv ψ η) / r ^ 2 ∧
    ∀ μ : ℂ, ‖μ‖ < 1 → ∃ z, minimalPeriod (f (ψ' μ)) z = r * (k * nm) ∧ m (r * (k * nm)) (ψ' μ) z = μ

variable {κ εF : ℝ} {ψp ψ : ℂ → ℂ} {nm k : ℕ} {ξ : ℂ} {V : ℂ → ℂ} {E : ℂ → ℂ → ℂ}

lemma analyticAt_mult {n : ℕ} {φ : ℂ → ℂ} {U : Set ℂ} (hU : IsOpen U) (hψ : DifferentiableOn ℂ ψ U)
    (hφ : DifferentiableOn ℂ φ U) : AnalyticOnNhd ℂ (fun μ => m n (ψ μ) (φ μ)) U := fun _ hμ =>
  analyticAt_m (hψ.analyticAt (hU.mem_nhds hμ)) (hφ.analyticAt (hU.mem_nhds hμ))

lemma analyticAt_model {Z : ℂ → ℂ} {U : Set ℂ} (hU : IsOpen U) (hZ : DifferentiableOn ℂ Z U) :
    AnalyticOnNhd ℂ (fun μ => ξ * exp (Z μ / k ^ 2)) U :=
  (((hZ.div_const _).cexp).const_mul ξ).analyticOnNhd hU

lemma one_mem_closure : (1 : ℂ) ∈ closure (ball (0 : ℂ) 1) := by
  rw [closure_ball _ one_ne_zero]; simp

/-- **Lemma 5.1(c)**, as far as needed: the vertices are repelling in `H`. A second attracting cycle is impossible, and a
neutral one at one parameter would make the multiplier constant, by the maximum principle. -/
lemma SatData.V_rep (hκ : κ ∈ Ioo (0 : ℝ) (1 / 2)) (D : SatData κ εF ψp ψ nm k ξ V E) :
    ∀ μ ∈ ball (0 : ℂ) 1, 1 < ‖m nm (ψ μ) (V μ)‖ := by
  have hψ : DifferentiableOn ℂ ψ (ball 0 1) := D.chart.diff.mono (ball_subset_ball (by linarith [hκ.1]))
  set M : ℂ → ℂ := fun μ => m nm (ψ μ) (V μ)
  have hMd : DifferentiableOn ℂ M (ball 0 1) := (analyticAt_mult isOpen_ball hψ D.V_branch.diff).differentiableOn
  have hkn : nm < k * nm := by nlinarith [D.two_le, D.nm_pos]
  have h1 : ∀ μ ∈ ball (0 : ℂ) 1, 1 ≤ ‖M μ‖ := fun μ hμ => by
    by_contra h
    push Not at h
    obtain ⟨z, hz, hzm⟩ := D.cyc μ (by simpa using hμ)
    have := attracting_period D.nm_pos (D.nm_pos.trans hkn) (D.V_branch.per μ hμ) hz h
      (by rw [hzm]; simpa using hμ)
    omega
  intro μ₀ hμ₀
  refine lt_of_le_of_ne (h1 μ₀ hμ₀) fun h => ?_
  have h0 : ∀ μ ∈ ball (0 : ℂ) 1, M μ ≠ 0 := fun μ hμ => norm_pos_iff.1 (one_pos.trans_le (h1 μ hμ))
  have hconst := Complex.eqOn_of_isPreconnected_of_isMaxOn_norm (convex_ball (0 : ℂ) 1).isPreconnected isOpen_ball
    (hMd.inv h0) hμ₀ (fun μ hμ => by
      change ‖(M μ)⁻¹‖ ≤ ‖(M μ₀)⁻¹‖
      rw [norm_inv, norm_inv, ← h, inv_one]; exact inv_le_one_of_one_le₀ (h1 μ hμ))
  have hM : ∀ μ ∈ ball (0 : ℂ) 1, M μ = M μ₀ := fun μ hμ => inv_injective (hconst hμ)
  obtain ⟨O, hO, h1O, hOe⟩ := mem_nhdsWithin.1 D.V_chart
  obtain ⟨x, hxO, hxb⟩ := mem_closure_iff.1 one_mem_closure O hO h1O
  have hev1 : ∀ᶠ y in 𝓝[≠] x, y ∈ O ∩ ball (0 : ℂ) 1 :=
    nhdsWithin_le_nhds ((hO.inter isOpen_ball).mem_nhds ⟨hxO, hxb⟩)
  have hev : ∀ᶠ y in 𝓝[≠] x, y ∈ O ∩ ball (0 : ℂ) 1 ∧ y ≠ x := hev1.and self_mem_nhdsWithin
  obtain ⟨y, hy, hyx⟩ := hev.exists
  have e1 : ψp (M x) = ψ x := hOe ⟨hxO, hxb⟩
  have e2 : ψp (M y) = ψ y := hOe hy
  rw [hM x hxb] at e1
  rw [hM y hy.2] at e2
  exact hyx (D.chart.inj hy.2 hxb (e2.symm.trans e1))

/-- In `𝔻`, the multiplier of the vertices is the one given by the chart of the parent. -/
lemma SatData.near_eq (hκ : κ ∈ Ioo (0 : ℝ) (1 / 2)) (D : SatData κ εF ψp ψ nm k ξ V E) {U : Set ℂ} (hU : IsOpen U)
    (hUc : Convex ℝ U) (h1 : (1 : ℂ) ∈ U) {Z : ℂ → ℂ} (hZ : DifferentiableOn ℂ Z U)
    (hZe : ∀ μ ∈ U, ψp (ξ * exp (Z μ / k ^ 2)) = ψ μ ∧ ξ * exp (Z μ / k ^ 2) ∈ ball ξ (2 * κ / k)) :
    ∀ μ ∈ U ∩ ball 0 1, m nm (ψ μ) (V μ) = ξ * exp (Z μ / k ^ 2) := by
  have hk0 : (0 : ℝ) < k := by exact_mod_cast (by linarith [D.two_le] : 0 < k)
  have ho : IsOpen (U ∩ ball 0 1) := hU.inter isOpen_ball
  have hψ : DifferentiableOn ℂ ψ (ball 0 1) := D.chart.diff.mono (ball_subset_ball (by linarith [hκ.1]))
  have hr : 0 < 2 * κ / k := by have := hκ.1; positivity
  obtain ⟨O, hO, h1O, hOe⟩ := mem_nhdsWithin.1 (D.V_chart.and (D.V_lim.eventually (isOpen_ball.mem_nhds (mem_ball_self hr))))
  obtain ⟨x, ⟨hxO, hxU⟩, hxb⟩ := mem_closure_iff.1 one_mem_closure (O ∩ U) (hO.inter hU) ⟨h1O, h1⟩
  refine AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq
    ((analyticAt_mult isOpen_ball hψ D.V_branch.diff).mono inter_subset_right)
    ((analyticAt_model hU hZ).mono inter_subset_left) (hUc.inter (convex_ball 0 1)).isPreconnected (z₀ := x)
    ⟨hxU, hxb⟩ ?_
  filter_upwards [hO.mem_nhds hxO, ho.mem_nhds ⟨hxU, hxb⟩] with y hy hy'
  obtain ⟨e1, e2⟩ := hOe ⟨hy, hy'.2⟩
  obtain ⟨e3, e4⟩ := hZe y hy'.1
  exact parent_inj hκ D.parent D.two_le D.prim e2 e4 (e1.trans e3.symm)

/-- `Z` on the disk `𝔻`, with the area bound. -/
lemma SatData.disk (hκ : κ ∈ Ioo (0 : ℝ) (1 / 2)) (D : SatData κ εF ψp ψ nm k ξ V E) {U : Set ℂ} (hU : IsOpen U)
    (hUc : Convex ℝ U) (h1 : (1 : ℂ) ∈ U) {Z : ℂ → ℂ} (hZ : DifferentiableOn ℂ Z U) (hZ1 : Z 1 = 0)
    (hZe : ∀ μ ∈ U, ψp (ξ * exp (Z μ / k ^ 2)) = ψ μ ∧ ξ * exp (Z μ / k ^ 2) ∈ ball ξ (2 * κ / k)) :
    ∃ Zd : ℂ → ℂ, (∀ μ ∈ ball (0 : ℂ) 1, m nm (ψ μ) (V μ) = ξ * exp (Zd μ / k ^ 2)) ∧
      ∀ μ ∈ ball (0 : ℂ) 1, ‖Zd μ‖ ^ 2 ≤ 2 * lb μ * (Zd μ).re := by
  have hk0 : 0 < k := by linarith [D.two_le]
  have hkc : (k : ℂ) ^ 2 ≠ 0 := pow_ne_zero 2 (by exact_mod_cast hk0.ne')
  have hξ0 : ξ ≠ 0 := D.prim.ne_zero hk0.ne'
  have hψ : DifferentiableOn ℂ ψ (ball 0 1) := D.chart.diff.mono (ball_subset_ball (by linarith [hκ.1]))
  have hmd : DifferentiableOn ℂ (fun μ => m nm (ψ μ) (V μ)) (ball 0 1) :=
    (analyticAt_mult isOpen_ball hψ D.V_branch.diff).differentiableOn
  have hm0 : ∀ μ ∈ ball (0 : ℂ) 1, m nm (ψ μ) (V μ) ≠ 0 := fun μ hμ =>
    norm_pos_iff.1 (one_pos.trans (D.V_rep hκ μ hμ))
  obtain ⟨l, hl, hle⟩ := Lin.exists_log isOpen_ball (convex_ball (0 : ℂ) 1) ⟨0, mem_ball_self one_pos⟩ hmd hm0
  obtain ⟨x, hxU, hxb⟩ := mem_closure_iff.1 one_mem_closure U hU h1
  have hnear := D.near_eq hκ hU hUc h1 hZ hZe
  set Zd : ℂ → ℂ := fun μ => k ^ 2 * (l μ - l x) + Z x
  have hZd : DifferentiableOn ℂ Zd (ball 0 1) := ((hl.sub_const _).const_mul _).add_const _
  have hZdm : ∀ μ ∈ ball (0 : ℂ) 1, m nm (ψ μ) (V μ) = ξ * exp (Zd μ / k ^ 2) := fun μ hμ => by
    have e : Zd μ / (k : ℂ) ^ 2 = l μ - l x + Z x / k ^ 2 := by
      simp only [Zd]; rw [add_div, mul_div_cancel_left₀ _ hkc]
    have h2 := hnear x ⟨hxU, hxb⟩
    rw [e, exp_add, exp_sub, hle μ hμ, hle x hxb]
    have h3 := hm0 x hxb
    rw [mul_left_comm, ← h2, div_mul_cancel₀ _ h3]
  have heq : EqOn (fun μ => Zd μ / k ^ 2) (fun μ => Z μ / k ^ 2) (U ∩ ball 0 1) := by
    refine log_unique (hUc.inter (convex_ball 0 1)).isPreconnected
      ((hZd.continuousOn.mono inter_subset_right).div_const _) ((hZ.continuousOn.mono inter_subset_left).div_const _)
      (fun y hy => ?_) (x₀ := x) ⟨hxU, hxb⟩ (by simp [Zd])
    exact mul_left_cancel₀ hξ0 ((hZdm y hy.2).symm.trans (hnear y hy))
  have hlim : Tendsto Zd (𝓝[ball 0 1] 1) (𝓝 0) := by
    have h2 : Tendsto Z (𝓝[ball 0 1] 1) (𝓝 0) := by
      have := (hZ.differentiableAt (hU.mem_nhds h1)).continuousAt.tendsto
      rw [hZ1] at this; exact this.mono_left nhdsWithin_le_nhds
    refine h2.congr' ?_
    filter_upwards [nhdsWithin_le_nhds (hU.mem_nhds h1), self_mem_nhdsWithin] with y hy hy'
    exact ((div_left_inj₀ hkc).1 (heq ⟨hy, hy'⟩)).symm
  exact ⟨Zd, hZdm, area_bound hk0 D.prim.pow_eq_one D.area (D.V_rep hκ) hZd.continuousOn hZdm hlim⟩

/-- `log β ≤ 8 / t` for `|μ| ≤ 1 - t⁴`. -/
lemma lb_le {t : ℝ} (ht : 0 < t) {μ : ℂ} (h : ‖μ‖ ≤ 1 - t ^ 4) : lb μ ≤ 8 / t := by
  have ht4 : 0 < t ^ 4 := by positivity
  have h0 := norm_nonneg μ
  have h1 : t ^ 4 ≤ 1 - ‖μ‖ ^ 2 := by nlinarith
  have h2 : ‖1 - μ‖ ^ 2 ≤ 4 := by
    have := norm_sub_le 1 μ
    rw [norm_one] at this
    nlinarith [norm_nonneg (1 - μ)]
  have h3 : 1 + ‖1 - μ‖ ^ 2 / (1 - ‖μ‖ ^ 2) ≤ (2 / t) ^ 4 := by
    calc _ ≤ 1 + 4 / t ^ 4 := by gcongr
      _ ≤ 12 / t ^ 4 + 4 / t ^ 4 := by
          gcongr; rw [le_div_iff₀ ht4]; linarith
      _ = _ := by ring
  have h4 : 0 < 1 + ‖1 - μ‖ ^ 2 / (1 - ‖μ‖ ^ 2) := by
    have : 0 ≤ ‖1 - μ‖ ^ 2 / (1 - ‖μ‖ ^ 2) := div_nonneg (sq_nonneg _) (by linarith)
    linarith
  calc lb μ ≤ Real.log ((2 / t) ^ 4) := Real.log_le_log h4 h3
    _ = 4 * Real.log (2 / t) := by rw [Real.log_pow]; norm_num
    _ ≤ 4 * (2 / t) := by gcongr; exact (Real.log_le_sub_one_of_pos (by positivity)).trans (by linarith)
    _ = _ := by ring

/-- **The vertices continue to `D(b, 2ϵ)`**, `|b| = 1 - ϵ`, `ϵ = t⁴`. For large `k` the multiplier is given by the chart of
the parent; for `k ≤ k₀` the area bound and the bound for the speed keep it away from `1`. -/
lemma SatData.cont (hκ : κ ∈ Ioo (0 : ℝ) (1 / 2)) (hFκ : εF ≤ κ) (D : SatData κ εF ψp ψ nm k ξ V E)
    {C₁ : ℝ} (hC₁ : 1 ≤ C₁)
    (hnear : ∀ (U : Set ℂ) (R : ℝ), IsOpen U → (1 : ℂ) ∈ U → U ⊆ ball 0 (1 + κ / 2) →
      (∀ μ ∈ U, ‖μ - 1‖ ≤ R) → C₁ * R ≤ k →
      ∃ Z : ℂ → ℂ, DifferentiableOn ℂ Z U ∧ Z 1 = 0 ∧ deriv Z 1 = -1 ∧ ∀ μ ∈ U, ‖Z μ‖ ≤ C₁ * ‖μ - 1‖ ∧
        ψp (ξ * exp (Z μ / k ^ 2)) = ψ μ ∧ ‖ξ * exp (Z μ / k ^ 2) - ξ‖ ≤ C₁ * ‖μ - 1‖ / k ^ 2 ∧
        ξ * exp (Z μ / k ^ 2) ∈ ball ξ (2 * κ / k))
    {ε ρ : ℝ} (hε : 0 < ε) (hε1 : ε < 1) (hρ : 0 < ρ) (hρF : ρ ≤ εF / 8)
    (hlow : ∀ ζ : ℂ, ‖ζ‖ = 1 → ∀ μ ∈ ball ζ ρ, ∀ z, minimalPeriod (f (ψ μ)) z = nm → ε ≤ ‖m nm (ψ μ) z‖)
    {k₀ : ℕ} (hk₀ : 6 * C₁ ≤ k₀) {t : ℝ} (ht : 0 < t) (ht1 : t ≤ 1) (htρ : 16 * t ^ 4 ≤ ρ)
    (htk : t / 256 ≤ 1 / (2 * (k₀ : ℝ))) (hts : 32 * (2 * t ^ 4) ≤ ρ / 2 * (ε ^ 2 * (t / 256) / 2) ^ 3)
    {b : ℂ} (hb : ‖b‖ = 1 - t ^ 4) :
    ∃ φ, Branch ψ nm (ball b (2 * t ^ 4)) φ ∧ φ b = V b ∧ ∀ μ ∈ ball b (2 * t ^ 4), m nm (ψ μ) (φ μ) ≠ 1 := by
  obtain ⟨hκ0, hκ1⟩ := hκ
  have ht4 : 0 < t ^ 4 := by positivity
  have hb1 : b ∈ ball (0 : ℂ) 1 := by rw [mem_ball_zero_iff, hb]; linarith
  have hkN : 0 < k := by linarith [D.two_le]
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hkN
  -- it is enough to find `δ`
  suffices H : ∃ δ : ℝ, 0 < δ ∧ δ ≤ ‖m nm (ψ b) (V b) - 1‖ ∧ ∀ r', 0 < r' → r' ≤ 2 * t ^ 4 →
      ∀ φ, Branch ψ nm (ball b r') φ → φ b = V b → ∀ μ ∈ ball b r', δ ≤ ‖m nm (ψ μ) (φ μ) - 1‖ by
    obtain ⟨δ, hδ, h0, hap⟩ := H
    have hψb : DifferentiableOn ℂ ψ (ball b (3 * t ^ 4)) := D.chart.diff.mono fun w hw => by
      rw [mem_ball_iff_norm] at hw
      rw [mem_ball_zero_iff]
      have := norm_add_le (w - b) b
      rw [sub_add_cancel, hb] at this; linarith
    obtain ⟨φ, h1, h2⟩ := continuation D.nm_pos (by positivity) (by linarith : 2 * t ^ 4 < 3 * t ^ 4) hδ hψb
      (D.V_branch.per b hb1) h0 hap
    refine ⟨φ, h1, h2, fun μ hμ h => ?_⟩
    have := hap _ (by positivity) le_rfl φ h1 h2 μ hμ
    rw [h, sub_self, norm_zero] at this; linarith
  by_cases hkk : k ≤ k₀
  · -- small `k`
    set ζ : ℂ := ((1 / (1 - t ^ 4) : ℝ) : ℂ) * b
    have h1t : 0 < 1 - t ^ 4 := by linarith
    have hζ : ‖ζ‖ = 1 := by
      rw [norm_mul, hb, Complex.norm_real, Real.norm_of_nonneg (by positivity)]; field_simp
    have hbζ : ‖b - ζ‖ = t ^ 4 := by
      have : b - ζ = ((-(t ^ 4) : ℝ) : ℂ) * ζ := by
        have h2 : ((1 - t ^ 4 : ℝ) : ℂ) ≠ 0 := by exact_mod_cast h1t.ne'
        simp only [ζ]; push_cast at h2 ⊢; field_simp; ring
      rw [this, norm_mul, hζ, mul_one, Complex.norm_real, norm_neg, Real.norm_of_nonneg ht4.le]
    have hballζ : ∀ x : ℝ, ball ζ x ⊆ ball 0 (1 + x) := fun x w hw => by
      rw [mem_ball_iff_norm] at hw
      rw [mem_ball_zero_iff]
      have := norm_add_le (w - ζ) ζ
      rw [sub_add_cancel, hζ] at this; linarith
    -- the area bound at `b`
    set ρ' := min (κ / 2) (1 / C₁)
    have hρ' : 0 < ρ' := by positivity
    obtain ⟨Z, h1, h2, -, h3⟩ := hnear (ball 1 ρ') ρ' isOpen_ball (mem_ball_self hρ') (fun w hw => by
        rw [mem_ball_iff_norm] at hw
        rw [mem_ball_zero_iff]
        have := norm_add_le (w - 1) 1
        rw [sub_add_cancel, norm_one] at this
        linarith [min_le_left (κ / 2) (1 / C₁)])
      (fun _ hμ => (mem_ball_iff_norm.1 hμ).le) (by
        calc C₁ * ρ' ≤ C₁ * (1 / C₁) := by gcongr; exact min_le_right _ _
          _ = 1 := by field_simp
          _ ≤ k := by exact_mod_cast hkN)
    obtain ⟨Zd, h4, h5⟩ := D.disk ⟨hκ0, hκ1⟩ isOpen_ball (convex_ball _ _) (mem_ball_self hρ') h1 h2
      (fun μ hμ => ⟨(h3 μ hμ).2.1, (h3 μ hμ).2.2.2⟩)
    have hd : t / 256 ≤ ‖m nm (ψ b) (V b) - 1‖ := by
      rw [h4 b hb1]
      have h6 := h5 b hb1
      have h7 := lb_le ht hb.le
      have h8 := lb_pos (μ := b) (by simpa using hb1)
      have h9 : 0 ≤ (Zd b).re := by
        by_contra hc; push Not at hc
        nlinarith only [h6, h8, hc]
      refine le_trans ?_ (away_of_area D.two_le hkk D.prim (L := 8 / t) (by positivity) (h6.trans (by gcongr)))
      refine le_min htk (le_of_eq ?_)
      field_simp; norm_num
    refine ⟨ε * (t / 256) / 4, by positivity, le_trans ?_ hd, fun r' hr' hr'2 φ hφ hφb μ hμ => ?_⟩
    · have : ε * (t / 256) ≤ 1 * (t / 256) := by gcongr
      have : 0 < t / 256 := by positivity
      linarith
    refine stay_away D.nm_pos hε hε1 (a := ζ) (r := ρ / 2) (r₁ := ρ) (by positivity) (by linarith)
      (D.chart.diff.mono ((hballζ ρ).trans (ball_subset_ball (by linarith)))) (hlow ζ hζ) (b := b) (s := r')
      (d := t / 256) (fun w hw => ?_) (by positivity) (by linarith) (le_trans (by gcongr) hts) hφ (by rwa [hφb]) μ hμ
    rw [mem_ball_iff_norm] at hw ⊢
    have := norm_add_le (w - b) (b - ζ)
    rw [sub_add_sub_cancel, hbζ] at this; linarith
  · -- large `k`
    push Not at hkk
    have hkk' : (k₀ : ℝ) ≤ k := by exact_mod_cast hkk.le
    obtain ⟨Z, h1, h2, -, h3⟩ := hnear (ball 0 (1 + κ / 2)) 3 isOpen_ball
      (by rw [mem_ball_zero_iff, norm_one]; linarith) Subset.rfl (fun w hw => by
        rw [mem_ball_zero_iff] at hw
        have := norm_sub_le w 1
        rw [norm_one] at this; linarith) (by linarith)
    have hV := D.near_eq ⟨hκ0, hκ1⟩ isOpen_ball (convex_ball _ _) (by rw [mem_ball_zero_iff, norm_one]; linarith) h1
      (fun μ hμ => ⟨(h3 μ hμ).2.1, (h3 μ hμ).2.2.2⟩)
    have hfar : ∀ μ ∈ ball (0 : ℂ) (1 + κ / 2), 1 / (2 * (k : ℝ)) ≤ ‖ξ * exp (Z μ / k ^ 2) - 1‖ := fun μ hμ => by
      have h4 := (h3 μ hμ).2.2.1
      have h5 := root_dist D.two_le D.prim
      have h6 : ‖μ - 1‖ ≤ 3 := by
        rw [mem_ball_zero_iff] at hμ
        have := norm_sub_le μ 1
        rw [norm_one] at this; linarith
      have h7 : C₁ * ‖μ - 1‖ / k ^ 2 ≤ 1 / (2 * k) := by
        rw [div_le_div_iff₀ (by positivity) (by positivity)]
        have : C₁ * ‖μ - 1‖ ≤ C₁ * 3 := by gcongr
        nlinarith only [hk₀, hkk', this]
      have h8 := norm_sub_norm_le (ξ - 1) (ξ - ξ * exp (Z μ / k ^ 2))
      rw [sub_sub_sub_cancel_left, norm_sub_rev ξ (ξ * _)] at h8
      have h9 : 1 / (k : ℝ) - 1 / (2 * k) = 1 / (2 * k) := by field_simp; norm_num
      linarith
    have hbU : ball b (2 * t ^ 4) ⊆ ball 0 (1 + κ / 2) := fun w hw => by
      rw [mem_ball_iff_norm] at hw
      rw [mem_ball_zero_iff]
      have := norm_add_le (w - b) b
      rw [sub_add_cancel, hb] at this; linarith
    refine ⟨1 / (2 * k), by positivity, ?_, fun r' hr' hr'2 φ hφ hφb μ hμ => ?_⟩
    · have hbU' := hbU (mem_ball_self (by positivity))
      rw [hV b ⟨hbU', hb1⟩]; exact hfar b hbU'
    · have hsub : ball b r' ⊆ ball 0 (1 + κ / 2) := (ball_subset_ball hr'2).trans hbU
      have hψ1 : DifferentiableOn ℂ ψ (ball b r') := D.chart.diff.mono (hsub.trans (ball_subset_ball (by linarith)))
      have hbb : b ∈ ball b r' ∩ ball 0 1 := ⟨mem_ball_self hr', hb1⟩
      have ho : IsOpen (ball b r' ∩ ball (0 : ℂ) 1) := isOpen_ball.inter isOpen_ball
      have e1 : EqOn φ V (ball b r' ∩ ball 0 1) := by
        refine (hφ.root.mono inter_subset_left).unique ho ((convex_ball b r').inter (convex_ball 0 1)).isPreconnected
          (hψ1.mono inter_subset_left) (D.V_branch.root.mono inter_subset_right) hbb hφb (fun h => ?_)
        have := D.V_rep ⟨hκ0, hκ1⟩ b hb1
        rw [hφb] at h; rw [h, norm_one] at this; exact lt_irrefl _ this
      have e2 : EqOn (fun μ => m nm (ψ μ) (φ μ)) (fun μ => ξ * exp (Z μ / k ^ 2)) (ball b r') := by
        refine AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq (analyticAt_mult isOpen_ball hψ1 hφ.diff)
          ((analyticAt_model isOpen_ball h1).mono hsub) (convex_ball b r').isPreconnected (mem_ball_self hr') ?_
        filter_upwards [ho.mem_nhds hbb] with w hw
        rw [e1 hw]; exact hV w ⟨hsub hw.1, hw.2⟩
      rw [show m nm (ψ μ) (φ μ) = _ from e2 hμ]
      exact hfar μ (hsub hμ)

/-- **Lemma 5.3(a) without the last inequality of (5.3), and (b)**, with the vertices themselves. -/
theorem extension (hS : Near.Schottky) (hB : BasinFact) (hκ : κ ∈ Ioo (0 : ℝ) (1 / 2)) (hεF : 0 < εF)
    (hFκ : εF ≤ κ) : ∃ c C : ℝ, 0 < c ∧ c ≤ κ / 2 ∧ 1 ≤ C ∧ ∀ (ψp ψ : ℂ → ℂ) (nm k : ℕ) (ξ : ℂ) (V : ℂ → ℂ)
      (E : ℂ → ℂ → ℂ), SatData κ εF ψp ψ nm k ξ V E → ∃ G Z : ℂ → ℂ, Branch ψ nm (ball 0 (1 + c)) G ∧
        EqOn G V (ball 0 1) ∧ (∀ μ ∈ ball (0 : ℂ) (1 + c), m nm (ψ μ) (G μ) ≠ 1) ∧
        DifferentiableOn ℂ Z (ball 0 (1 + c)) ∧
        (∀ μ ∈ ball (0 : ℂ) (1 + c), m nm (ψ μ) (G μ) = ξ * exp (Z μ / k ^ 2)) ∧ Z 1 = 0 ∧ deriv Z 1 = -1 ∧
        (∀ μ ∈ ball (0 : ℂ) (1 + c), ‖Z μ‖ ≤ C) ∧
        ∀ μ : ℂ, ‖μ - 1‖ < c → ‖Z μ - (1 - μ)‖ ≤ C * ‖1 - μ‖ ^ 2 := by
  obtain ⟨C₁, hC₁, hnear⟩ := near hκ
  obtain ⟨ε, ρ, hε, hε1, hρ, hρF, hlow⟩ := mult_lower hS hB hεF (hFκ.trans (by linarith [hκ.2]))
  obtain ⟨k₀, hk₀⟩ := exists_nat_ge (6 * C₁)
  have hκ0 := hκ.1
  have hκ1 := hκ.2
  have hk₀p : (0 : ℝ) < k₀ := by linarith
  -- the choice of `t`
  obtain ⟨t, ht, ht1, htρ, htk, hts⟩ : ∃ t : ℝ, 0 < t ∧ t ≤ 1 ∧ 16 * t ^ 4 ≤ ρ ∧ t / 256 ≤ 1 / (2 * (k₀ : ℝ)) ∧
      32 * (2 * t ^ 4) ≤ ρ / 2 * (ε ^ 2 * (t / 256) / 2) ^ 3 := by
    refine ⟨min (min 1 (ρ / 16)) (min (256 / (2 * k₀)) (ρ / 128 * (ε ^ 2 / 512) ^ 3)), by positivity,
      (min_le_left _ _).trans (min_le_left _ _), ?_, ?_, ?_⟩ <;>
      set t := min (min 1 (ρ / 16)) (min (256 / (2 * k₀)) (ρ / 128 * (ε ^ 2 / 512) ^ 3)) <;>
      have ht : 0 < t := by positivity
    · have h1 : t ≤ 1 := (min_le_left _ _).trans (min_le_left _ _)
      have h2 : t ≤ ρ / 16 := (min_le_left _ _).trans (min_le_right _ _)
      have h3 : t ^ 4 ≤ t := pow_le_of_le_one ht.le h1 (by norm_num)
      linarith
    · have h1 : t ≤ 256 / (2 * k₀) := (min_le_right _ _).trans (min_le_left _ _)
      calc _ ≤ 256 / (2 * (k₀ : ℝ)) / 256 := by gcongr
        _ = _ := by ring
    · have h1 : t ≤ ρ / 128 * (ε ^ 2 / 512) ^ 3 := (min_le_right _ _).trans (min_le_right _ _)
      calc _ = 64 * t ^ 3 * t := by ring
        _ ≤ 64 * t ^ 3 * (ρ / 128 * (ε ^ 2 / 512) ^ 3) := by gcongr
        _ = _ := by ring
  have ht4 : 0 < t ^ 4 := by positivity
  have ht4κ : t ^ 4 ≤ κ / 2 := by linarith
  -- the disk about `1`
  set ρ' := min (t ^ 4) (1 / C₁)
  have hρ' : 0 < ρ' := by positivity
  have hρ't : ρ' ≤ t ^ 4 := min_le_left _ _
  have hρ'C : C₁ * ρ' ≤ 1 := by
    calc C₁ * ρ' ≤ C₁ * (1 / C₁) := by gcongr; exact min_le_right _ _
      _ = 1 := by field_simp
  obtain ⟨K, hK, hT⟩ := taylor hρ' (C := 1) zero_le_one
  have hεl : 0 < -Real.log ε := by have := Real.log_neg hε hε1; linarith
  set C := max (max K (3 * C₁)) (6 * (k₀ ^ 2 * -Real.log ε) + 7 * (16 / t))
  refine ⟨min (t ^ 4 / 2) ρ', C, by positivity, (min_le_left _ _).trans (by linarith),
    hK.trans ((le_max_left _ _).trans (le_max_left _ _)), fun ψp ψ nm k ξ V E D => ?_⟩
  have hkN : 0 < k := by linarith [D.two_le]
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hkN
  have hk1 : (1 : ℝ) ≤ k := by exact_mod_cast hkN
  have hkc : (k : ℂ) ^ 2 ≠ 0 := pow_ne_zero 2 (by exact_mod_cast hk0.ne')
  have hξ0 : ξ ≠ 0 := D.prim.ne_zero hkN.ne'
  have hξn : ‖ξ‖ = 1 := D.prim.norm'_eq_one hkN.ne'
  have hnear' := hnear ψp ψ k ξ D.parent D.chart D.two_le D.prim D.root D.der
  have hlow' := hlow ψ nm k D.nm_pos D.two_le (D.chart.diff.mono (ball_subset_ball (by linarith))) D.cyc D.dist
  -- glue
  have hcont := fun b (hb : b ∈ {b : ℂ | ‖b‖ = 1 - t ^ 4}) =>
    D.cont hκ hFκ hC₁ hnear' hε hε1 hρ hρF hlow' hk₀ ht ht1 htρ htk hts hb
  choose! φ h1 h2 h3 using hcont
  have hSU : {b : ℂ | ‖b‖ = 1 - t ^ 4} ⊆ ball 0 1 := fun b hb => by
    have hb' : ‖b‖ = 1 - t ^ 4 := hb
    rw [mem_ball_zero_iff, hb']; linarith
  have hsub2 : ∀ b ∈ {b : ℂ | ‖b‖ = 1 - t ^ 4}, ball b (2 * t ^ 4) ⊆ ball 0 (1 + t ^ 4) := fun b hb w hw => by
    have hb' : ‖b‖ = 1 - t ^ 4 := hb
    rw [mem_ball_iff_norm] at hw
    rw [mem_ball_zero_iff]
    have := norm_add_le (w - b) b
    rw [sub_add_cancel, hb'] at this; linarith
  have hψΩ : DifferentiableOn ℂ ψ (ball 0 (1 + t ^ 4)) := D.chart.diff.mono (ball_subset_ball (by linarith))
  have hψ1 : DifferentiableOn ℂ ψ (ball 0 1) := D.chart.diff.mono (ball_subset_ball (by linarith))
  have hag : ∀ b ∈ {b : ℂ | ‖b‖ = 1 - t ^ 4}, EqOn (φ b) V (ball b (2 * t ^ 4) ∩ ball 0 1) := fun b hb =>
    ((h1 b hb).root.mono inter_subset_left).unique (isOpen_ball.inter isOpen_ball)
      ((convex_ball b _).inter (convex_ball 0 1)).isPreconnected (hψ1.mono inter_subset_right)
      (D.V_branch.root.mono inter_subset_right) ⟨mem_ball_self (by positivity), hSU hb⟩ (h2 b hb)
      (h3 b hb b (mem_ball_self (by positivity)))
  obtain ⟨G, g1, g2, g3⟩ := glue isOpen_ball (convex_ball (0 : ℂ) 1) hSU D.V_branch.diff (fun b hb => (h1 b hb).diff) hag
  have hcov : ∀ μ : ℂ, 1 - t ^ 4 < ‖μ‖ → ∃ b ∈ {b : ℂ | ‖b‖ = 1 - t ^ 4}, ‖μ - b‖ = ‖μ‖ - (1 - t ^ 4) := fun μ hμ => by
    have h0 : 0 ≤ 1 - t ^ 4 := by linarith
    have h4 : 0 < ‖μ‖ := by linarith
    refine ⟨(((1 - t ^ 4) / ‖μ‖ : ℝ) : ℂ) * μ, ?_, ?_⟩
    · change ‖_‖ = _
      rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg (by positivity), div_mul_cancel₀ _ h4.ne']
    · have e : μ - (((1 - t ^ 4) / ‖μ‖ : ℝ) : ℂ) * μ = ((1 - (1 - t ^ 4) / ‖μ‖ : ℝ) : ℂ) * μ := by push_cast; ring
      have h5 : (1 - t ^ 4) / ‖μ‖ ≤ 1 := (div_le_one h4).2 hμ.le
      rw [e, norm_mul, Complex.norm_real, Real.norm_of_nonneg (by linarith), sub_mul, one_mul, div_mul_cancel₀ _ h4.ne']
  have hcase : ∀ μ ∈ ball (0 : ℂ) (1 + t ^ 4), μ ∈ ball (0 : ℂ) 1 ∨
      ∃ b ∈ {b : ℂ | ‖b‖ = 1 - t ^ 4}, μ ∈ ball b (2 * t ^ 4) := fun μ hμ => by
    rw [mem_ball_zero_iff] at hμ
    by_cases h : ‖μ‖ < 1
    · exact Or.inl (by simpa using h)
    · push Not at h
      obtain ⟨b, hb, he⟩ := hcov μ (by linarith)
      exact Or.inr ⟨b, hb, by rw [mem_ball_iff_norm, he]; linarith⟩
  have hroot : Root ψ nm (ball 0 (1 + t ^ 4)) G := by
    refine ⟨g1.mono fun μ hμ => ?_, fun μ hμ => ?_⟩
    · rcases hcase μ hμ with h | ⟨b, hb, h⟩
      · exact Or.inl h
      · exact Or.inr (mem_iUnion₂.2 ⟨b, hb, h⟩)
    · rcases hcase μ hμ with h | ⟨b, hb, h⟩
      · rw [g2 h]; exact D.V_branch.root.fix μ h
      · rw [g3 b hb h]; exact (h1 b hb).root.fix μ h
  have hG1 : ∀ μ ∈ ball (0 : ℂ) (1 + t ^ 4), m nm (ψ μ) (G μ) ≠ 1 := fun μ hμ => by
    rcases hcase μ hμ with h | ⟨b, hb, h⟩
    · rw [g2 h]; intro h'
      have := D.V_rep hκ μ h
      rw [h', norm_one] at this; exact lt_irrefl _ this
    · rw [g3 b hb h]; exact h3 b hb μ h
  have h0b : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos
  have hGb : Branch ψ nm (ball 0 (1 + t ^ 4)) G := hroot.period D.nm_pos isOpen_ball (convex_ball _ _).isPreconnected hψΩ
    hG1 (mem_ball_self (by linarith)) (by rw [g2 h0b]; exact D.V_branch.per 0 h0b)
  -- the lower bound for the multiplier
  have hlowG : ∀ b ∈ {b : ℂ | ‖b‖ = 1 - t ^ 4}, ∀ μ ∈ ball b (2 * t ^ 4), ε ≤ ‖m nm (ψ μ) (G μ)‖ := fun b hb μ hμ => by
    have hb' : ‖b‖ = 1 - t ^ 4 := hb
    have h1t : 0 < 1 - t ^ 4 := by linarith
    refine hlow' (((1 / (1 - t ^ 4) : ℝ) : ℂ) * b) ?_ μ ?_ _ (hGb.per μ (hsub2 b hb hμ))
    · rw [norm_mul, hb', Complex.norm_real, Real.norm_of_nonneg (by positivity)]; field_simp
    · have h5 : b - ((1 / (1 - t ^ 4) : ℝ) : ℂ) * b = ((-(t ^ 4 / (1 - t ^ 4)) : ℝ) : ℂ) * b := by
        have h2 : ((1 - t ^ 4 : ℝ) : ℂ) ≠ 0 := by exact_mod_cast h1t.ne'
        push_cast at h2 ⊢; field_simp; ring
      have h6 : ‖b - ((1 / (1 - t ^ 4) : ℝ) : ℂ) * b‖ = t ^ 4 := by
        rw [h5, norm_mul, Complex.norm_real, norm_neg, Real.norm_of_nonneg (by positivity), hb',
          div_mul_cancel₀ _ h1t.ne']
      rw [mem_ball_iff_norm] at hμ ⊢
      have := norm_add_le (μ - b) (b - ((1 / (1 - t ^ 4) : ℝ) : ℂ) * b)
      rw [sub_add_sub_cancel, h6] at this; linarith
  have hM0 : ∀ μ ∈ ball (0 : ℂ) (1 + t ^ 4), m nm (ψ μ) (G μ) ≠ 0 := fun μ hμ => by
    rcases hcase μ hμ with h | ⟨b, hb, h⟩
    · rw [g2 h]; exact norm_pos_iff.1 (one_pos.trans (D.V_rep hκ μ h))
    · exact norm_pos_iff.1 (hε.trans_le (hlowG b hb μ h))
  have hMa := analyticAt_mult (n := nm) isOpen_ball hψΩ hGb.diff
  -- the multiplier is the model near `1`
  have hmodel : ∀ U : Set ℂ, IsOpen U → Convex ℝ U → (1 : ℂ) ∈ U → U ⊆ ball 0 (1 + t ^ 4) → ∀ Zn : ℂ → ℂ,
      DifferentiableOn ℂ Zn U → (∀ μ ∈ U, ψp (ξ * exp (Zn μ / k ^ 2)) = ψ μ ∧
        ξ * exp (Zn μ / k ^ 2) ∈ ball ξ (2 * κ / k)) →
      ∀ μ ∈ U, m nm (ψ μ) (G μ) = ξ * exp (Zn μ / k ^ 2) := fun U hU hUc h1U hUs Zn hZn hZe => by
    obtain ⟨x, hxU, hxb⟩ := mem_closure_iff.1 one_mem_closure U hU h1U
    refine AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq (hMa.mono hUs) (analyticAt_model hU hZn)
      hUc.isPreconnected hxU ?_
    filter_upwards [(hU.inter isOpen_ball).mem_nhds ⟨hxU, hxb⟩] with y hy
    rw [g2 hy.2]; exact D.near_eq hκ hU hUc h1U hZn hZe y hy
  have hU1 : ball (1 : ℂ) ρ' ⊆ ball 0 (1 + t ^ 4) := fun w hw => by
    rw [mem_ball_iff_norm] at hw
    rw [mem_ball_zero_iff]
    have := norm_add_le (w - 1) 1
    rw [sub_add_cancel, norm_one] at this; linarith
  have h1U : (1 : ℂ) ∈ ball (1 : ℂ) ρ' := mem_ball_self hρ'
  have h1Ω : (1 : ℂ) ∈ ball (0 : ℂ) (1 + t ^ 4) := hU1 h1U
  obtain ⟨Zn, n1, n2, n3, n4⟩ := hnear' (ball 1 ρ') ρ' isOpen_ball h1U
    (hU1.trans (ball_subset_ball (by linarith))) (fun _ hμ => (mem_ball_iff_norm.1 hμ).le) (hρ'C.trans hk1)
  have n5 := hmodel _ isOpen_ball (convex_ball _ _) h1U hU1 Zn n1 fun μ hμ => ⟨(n4 μ hμ).2.1, (n4 μ hμ).2.2.2⟩
  -- `Z`
  obtain ⟨l, hl, hle⟩ := Lin.exists_log isOpen_ball (convex_ball (0 : ℂ) (1 + t ^ 4)) ⟨1, h1Ω⟩ hMa.differentiableOn hM0
  have hM1 : m nm (ψ 1) (G 1) = ξ := by rw [n5 1 h1U, n2, zero_div, exp_zero, mul_one]
  set Z : ℂ → ℂ := fun μ => k ^ 2 * (l μ - l 1)
  have hZd : DifferentiableOn ℂ Z (ball 0 (1 + t ^ 4)) := (hl.sub_const _).const_mul _
  have hZe : ∀ μ ∈ ball (0 : ℂ) (1 + t ^ 4), m nm (ψ μ) (G μ) = ξ * exp (Z μ / k ^ 2) := fun μ hμ => by
    simp only [Z]
    rw [mul_div_cancel_left₀ _ hkc, exp_sub, hle μ hμ, hle 1 h1Ω, hM1]; field_simp
  have hZ1 : Z 1 = 0 := by simp [Z]
  have huniq : ∀ U : Set ℂ, IsPreconnected U → (1 : ℂ) ∈ U → U ⊆ ball 0 (1 + t ^ 4) → ∀ Zn : ℂ → ℂ,
      DifferentiableOn ℂ Zn U → Zn 1 = 0 → (∀ μ ∈ U, m nm (ψ μ) (G μ) = ξ * exp (Zn μ / k ^ 2)) → EqOn Z Zn U :=
    fun U hUc h1U hUs Zn hZn h0 he μ hμ => by
      have := log_unique hUc ((hZd.continuousOn.mono hUs).div_const ((k : ℂ) ^ 2)) (hZn.continuousOn.div_const _)
        (fun x hx => mul_left_cancel₀ hξ0 ((hZe x (hUs hx)).symm.trans (he x hx))) h1U (by simp only [hZ1, h0]) hμ
      exact (div_left_inj₀ hkc).1 this
  have hZZn := huniq _ (convex_ball _ _).isPreconnected h1U hU1 Zn n1 n2 n5
  -- the area bound on the disk
  have harea : ∀ μ ∈ ball (0 : ℂ) 1, ‖Z μ‖ ^ 2 ≤ 2 * lb μ * (Z μ).re := by
    refine area_bound hkN D.prim.pow_eq_one D.area (D.V_rep hκ)
      (hZd.continuousOn.mono (ball_subset_ball (by linarith))) (fun μ hμ => ?_) ?_
    · rw [← hZe μ (ball_subset_ball (by linarith) hμ), g2 hμ]
    · have := (hZd.differentiableAt (isOpen_ball.mem_nhds h1Ω)).continuousAt.tendsto
      rw [hZ1] at this; exact this.mono_left nhdsWithin_le_nhds
  have hin : ∀ μ : ℂ, ‖μ‖ ≤ 1 - t ^ 4 → ‖Z μ‖ ≤ 16 / t := fun μ hμ => by
    have hμ1 : μ ∈ ball (0 : ℂ) 1 := by rw [mem_ball_zero_iff]; linarith
    have h4 := harea μ hμ1
    have h5 := lb_le ht hμ
    have h6 := lb_pos (μ := μ) (by simpa using hμ1)
    have h7 : (Z μ).re ≤ ‖Z μ‖ := (le_abs_self _).trans (abs_re_le_norm _)
    rcases (norm_nonneg (Z μ)).eq_or_lt with h8 | h8
    · rw [← h8]; positivity
    · have h9 : ‖Z μ‖ * ‖Z μ‖ ≤ ‖Z μ‖ * (2 * lb μ) := by nlinarith only [h4, h6, h7]
      have h10 := le_of_mul_le_mul_left h9 h8
      calc _ ≤ 2 * (8 / t) := h10.trans (by gcongr)
        _ = _ := by ring
  have hΩsub : ball (0 : ℂ) (1 + min (t ^ 4 / 2) ρ') ⊆ ball 0 (1 + t ^ 4) :=
    ball_subset_ball (by linarith [min_le_left (t ^ 4 / 2) ρ'])
  refine ⟨G, Z, hGb.mono hΩsub, g2, fun μ hμ => hG1 μ (hΩsub hμ), hZd.mono hΩsub, fun μ hμ => hZe μ (hΩsub hμ), hZ1,
    ?_, fun μ hμ => ?_, fun μ hμ => ?_⟩
  · rw [← n3]
    have he : Z =ᶠ[𝓝 1] Zn := Filter.eventually_of_mem (isOpen_ball.mem_nhds h1U) hZZn
    exact he.deriv_eq
  · -- the bound for `Z`
    have hμ' : ‖μ‖ < 1 + t ^ 4 / 2 := (mem_ball_zero_iff.1 hμ).trans_le (by linarith [min_le_left (t ^ 4 / 2) ρ'])
    by_cases hkk : k ≤ k₀
    · refine le_trans ?_ (le_max_right _ _)
      have hkk' : (k : ℝ) ≤ k₀ := by exact_mod_cast hkk
      have hA0 : 0 ≤ (k₀ : ℝ) ^ 2 * -Real.log ε := by positivity
      by_cases h : ‖μ‖ ≤ 1 - t ^ 4
      · have := hin μ h
        have h16 : 0 < 16 / t := by positivity
        linarith
      · push Not at h
        obtain ⟨b, hb, he⟩ := hcov μ h
        have hb' : ‖b‖ = 1 - t ^ 4 := hb
        have hM : 0 < (k : ℝ) ^ 2 * -Real.log ε := by positivity
        have hmap : ∀ w ∈ ball (0 : ℂ) (2 * t ^ 4), b + w ∈ ball b (2 * t ^ 4) := fun w hw => by
          rw [mem_ball_iff_norm, add_sub_cancel_left]; simpa using hw
        have hbc := Complex.borelCaratheodory (f := fun w => -Z (b + w)) (R := 2 * t ^ 4) (z := μ - b) hM
          ((hZd.comp (by fun_prop) fun w hw => hsub2 b hb (hmap w hw)).neg) (fun w hw => ?_) (by positivity)
          (by rw [mem_ball_zero_iff, he]; linarith)
        · simp only [add_sub_cancel, norm_neg, add_zero] at hbc
          have h5 := hin b hb'.le
          have h6 : ‖μ - b‖ ≤ 3 / 2 * t ^ 4 := by rw [he]; linarith
          have h7 : 0 < 2 * t ^ 4 - ‖μ - b‖ := by linarith
          refine hbc.trans ?_
          have h8 : 2 * ((k : ℝ) ^ 2 * -Real.log ε) * ‖μ - b‖ / (2 * t ^ 4 - ‖μ - b‖) ≤
              6 * (k₀ ^ 2 * -Real.log ε) := by
            rw [div_le_iff₀ h7]
            have h9 : (k : ℝ) ^ 2 * -Real.log ε ≤ k₀ ^ 2 * -Real.log ε := by gcongr
            have h10 := norm_nonneg (μ - b)
            calc _ ≤ 2 * ((k₀ : ℝ) ^ 2 * -Real.log ε) * ‖μ - b‖ := by gcongr
              _ = (k₀ : ℝ) ^ 2 * -Real.log ε * (2 * ‖μ - b‖) := by ring
              _ ≤ (k₀ : ℝ) ^ 2 * -Real.log ε * (6 * (2 * t ^ 4 - ‖μ - b‖)) :=
                  mul_le_mul_of_nonneg_left (by linarith) hA0
              _ = _ := by ring
          have h9 : ‖Z b‖ * (2 * t ^ 4 + ‖μ - b‖) / (2 * t ^ 4 - ‖μ - b‖) ≤ 7 * (16 / t) := by
            rw [div_le_iff₀ h7]
            calc _ ≤ 16 / t * (7 * (2 * t ^ 4 - ‖μ - b‖)) :=
                  mul_le_mul h5 (by linarith) (by positivity) (by positivity)
              _ = _ := by ring
          linarith
        · -- `Re (-Z) ≤ -k² log ε`
          have hw' := hmap w hw
          have h5 := hlowG b hb _ hw'
          rw [hZe _ (hsub2 b hb hw'), norm_mul, hξn, one_mul, Complex.norm_exp] at h5
          have h6 : Z (b + w) / (k : ℂ) ^ 2 = ((1 / (k : ℝ) ^ 2 : ℝ) : ℂ) * Z (b + w) := by push_cast; ring
          rw [h6, re_ofReal_mul, ← Real.log_le_iff_le_exp hε, one_div_mul_eq_div, le_div_iff₀ (by positivity)] at h5
          change (-Z (b + w)).re ≤ _
          rw [neg_re]; linarith
    · push Not at hkk
      have hkk' : (k₀ : ℝ) ≤ k := by exact_mod_cast hkk.le
      refine le_trans ?_ ((le_max_right K (3 * C₁)).trans (le_max_left _ _))
      have hR : ∀ w ∈ ball (0 : ℂ) (1 + t ^ 4), ‖w - 1‖ ≤ 3 := fun w hw => by
        rw [mem_ball_zero_iff] at hw
        have := norm_sub_le w 1
        rw [norm_one] at this; linarith
      obtain ⟨Zb, b1, b2, -, b4⟩ := hnear' (ball 0 (1 + t ^ 4)) 3 isOpen_ball h1Ω
        (ball_subset_ball (by linarith)) hR (by linarith)
      have b5 := hmodel _ isOpen_ball (convex_ball _ _) h1Ω Subset.rfl Zb b1 fun μ hμ =>
        ⟨(b4 μ hμ).2.1, (b4 μ hμ).2.2.2⟩
      have hμΩ : μ ∈ ball (0 : ℂ) (1 + t ^ 4) := by rw [mem_ball_zero_iff]; linarith
      rw [huniq _ (convex_ball _ _).isPreconnected h1Ω Subset.rfl Zb b1 b2 b5 hμΩ]
      calc _ ≤ C₁ * ‖μ - 1‖ := (b4 μ hμΩ).1
        _ ≤ C₁ * 3 := by gcongr; exact hR μ hμΩ
        _ = _ := by ring
  · -- the quadratic bound
    have hμρ : ‖μ - 1‖ < ρ' := hμ.trans_le (min_le_right _ _)
    have hmp : ∀ w ∈ ball (0 : ℂ) ρ', 1 + w ∈ ball (1 : ℂ) ρ' := fun w hw => by
      rw [mem_ball_iff_norm, add_sub_cancel_left]; simpa using hw
    obtain ⟨-, -, -, q, -⟩ := hT (fun w => Zn (1 + w)) (n1.comp (by fun_prop) hmp) (fun w hw => by
      refine (n4 _ (hmp w hw)).1.trans ?_
      rw [add_sub_cancel_left]
      refine le_trans ?_ hρ'C
      gcongr; exact (mem_ball_zero_iff.1 hw).le)
    have hd : deriv (fun w => Zn (1 + w)) 0 = -1 := by
      rw [deriv_comp_const_add, add_zero, n3]
    have q1 := q (μ - 1) (by simpa using hμρ)
    simp only [hd, add_zero, n2, add_sub_cancel] at q1
    rw [hZZn (by rwa [mem_ball_iff_norm])]
    have e : Zn μ - (1 - μ) = Zn μ - (0 + -1 * (μ - 1)) := by ring
    rw [e, norm_sub_rev 1 μ]
    refine q1.trans ?_
    gcongr
    exact (le_max_left _ _).trans (le_max_left _ _)

/-- The function `Z` satisfies the hypotheses of `re_lower`: at the parameters of the attached components another cycle
attracts, so the vertices do not. -/
lemma satFun_const (hκ : κ ∈ Ioo (0 : ℝ) (1 / 2)) {c C : ℝ} (hc : 0 < c) : ∃ A x₀ : ℝ, 0 ≤ A ∧ 0 < x₀ ∧
    ∀ (ψp ψ : ℂ → ℂ) (nm k : ℕ) (ξ : ℂ) (V : ℂ → ℂ) (E : ℂ → ℂ → ℂ), SatData κ εF ψp ψ nm k ξ V E → ∀ G Z : ℂ → ℂ,
      Branch ψ nm (ball 0 (1 + c)) G → EqOn G V (ball 0 1) → DifferentiableOn ℂ Z (ball 0 (1 + c)) →
      (∀ μ ∈ ball (0 : ℂ) (1 + c), m nm (ψ μ) (G μ) = ξ * exp (Z μ / k ^ 2)) → Z 1 = 0 → deriv Z 1 = -1 →
      (∀ μ ∈ ball (0 : ℂ) (1 + c), ‖Z μ‖ ≤ C) → SatFun c C A x₀ Z := by
  obtain ⟨C₁, hC₁, hnear⟩ := near hκ
  have hκ0 := hκ.1
  set ρ := min (κ / 2) (1 / C₁)
  have hρ : 0 < ρ := by positivity
  have hρC : C₁ * ρ ≤ 1 := by
    calc C₁ * ρ ≤ C₁ * (1 / C₁) := by gcongr; exact min_le_right _ _
      _ = 1 := by field_simp
  obtain ⟨K, hK, hT⟩ := taylor hρ (C := 1) zero_le_one
  set x₀ := min (min (ρ / 2) (1 / 2)) (min (1 / K) (c / 4))
  have hx₀ : 0 < x₀ := by positivity
  refine ⟨K, x₀, by linarith, hx₀, fun ψp ψ nm k ξ V E D G Z hG hGV hZ hM h1 hd hb => ?_⟩
  have hkN : 0 < k := by linarith [D.two_le]
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hkN
  have hξn : ‖ξ‖ = 1 := D.prim.norm'_eq_one hkN.ne'
  have hnorm : ∀ μ ∈ ball (0 : ℂ) (1 + c), ‖m nm (ψ μ) (G μ)‖ = Real.exp ((Z μ).re / k ^ 2) := fun μ hμ => by
    rw [hM μ hμ, norm_mul, hξn, one_mul, Complex.norm_exp]
    have : Z μ / (k : ℂ) ^ 2 = ((1 / (k : ℝ) ^ 2 : ℝ) : ℂ) * Z μ := by push_cast; ring
    rw [this, re_ofReal_mul]; congr 1; ring
  refine ⟨hZ, hb, h1, hd, fun μ hμ => ?_, fun r η hr hη x hx hxx => ?_⟩
  · have hμ' := ball_subset_ball (show (1 : ℝ) ≤ 1 + c by linarith) hμ
    have h2 := D.V_rep hκ μ hμ
    rw [← hGV hμ, hnorm μ hμ', Real.one_lt_exp_iff] at h2
    exact (div_pos_iff_of_pos_right (by positivity)).1 h2
  · obtain ⟨ψ', s1, s2, s3, s4⟩ := D.sat r η hr hη
    have hr0 : (0 : ℝ) < r := by exact_mod_cast (by omega : 0 < r)
    have hr2 : (2 : ℝ) ≤ r := by exact_mod_cast hr
    have x1 : x ≤ ρ / 2 := hxx.trans ((min_le_left _ _).trans (min_le_left _ _))
    have x2 : x ≤ 1 / 2 := hxx.trans ((min_le_left _ _).trans (min_le_right _ _))
    have x3 : x ≤ 1 / K := hxx.trans ((min_le_right _ _).trans (min_le_left _ _))
    have x4 : x ≤ c / 4 := hxx.trans ((min_le_right _ _).trans (min_le_right _ _))
    obtain ⟨Zn, n1, n2, n3, n4⟩ := hnear ψ ψ' r η (Or.inl D.chart) s1 hr hη s2 s3 (ball 1 ρ) ρ isOpen_ball
      (mem_ball_self hρ) (fun w hw => by
        rw [mem_ball_iff_norm] at hw
        rw [mem_ball_zero_iff]
        have := norm_add_le (w - 1) 1
        rw [sub_add_cancel, norm_one] at this; linarith [min_le_left (κ / 2) (1 / C₁)])
      (fun _ hμ => (mem_ball_iff_norm.1 hμ).le) (by linarith)
    have hmp : ∀ w ∈ ball (0 : ℂ) ρ, 1 + w ∈ ball (1 : ℂ) ρ := fun w hw => by
      rw [mem_ball_iff_norm, add_sub_cancel_left]; simpa using hw
    obtain ⟨-, -, -, q, -⟩ := hT (fun w => Zn (1 + w)) (n1.comp (by fun_prop) hmp) (fun w hw => by
      refine (n4 _ (hmp w hw)).1.trans ?_
      rw [add_sub_cancel_left]
      refine le_trans ?_ hρC
      gcongr; exact (mem_ball_zero_iff.1 hw).le)
    have hdn : deriv (fun w => Zn (1 + w)) 0 = -1 := by rw [deriv_comp_const_add, add_zero, n3]
    have hxn : ‖-(x : ℂ)‖ = x := by rw [norm_neg, Complex.norm_real, Real.norm_of_nonneg hx.le]
    have hxb : -(x : ℂ) ∈ ball (0 : ℂ) ρ := by rw [mem_ball_zero_iff, hxn]; linarith
    have q1 := q _ hxb
    simp only [hdn, add_zero, n2] at q1
    rw [hxn] at q1
    set μ' : ℂ := 1 + -(x : ℂ)
    set δ : ℂ := Zn μ' - x
    have hδ : ‖δ‖ ≤ K * x ^ 2 := by
      refine le_trans (le_of_eq ?_) q1
      congr 1; simp only [δ]; ring
    refine ⟨δ, hδ, ?_⟩
    have e : (x : ℂ) + δ = Zn μ' := by simp only [δ]; ring
    rw [e]
    set μ := η * exp (Zn μ' / r ^ 2)
    have hμψ : ψ μ = ψ' μ' := (n4 _ (hmp _ hxb)).2.1
    have hμ : μ ∈ ball (0 : ℂ) (1 + c) := by
      have h2 : ‖Zn μ'‖ ≤ 2 * x := by
        rw [← e]
        refine (norm_add_le _ _).trans ?_
        rw [Complex.norm_real, Real.norm_of_nonneg hx.le]
        have : K * x ≤ 1 := by
          calc _ ≤ K * (1 / K) := by gcongr
            _ = 1 := by field_simp
        nlinarith only [hx, hδ, this]
      have h3 : (Zn μ' / (r : ℂ) ^ 2).re ≤ x := by
        refine (le_abs_self _).trans ((abs_re_le_norm _).trans ?_)
        rw [norm_div, norm_pow, Complex.norm_natCast, div_le_iff₀ (by positivity)]
        have h4 : (2 : ℝ) ≤ r ^ 2 := by nlinarith only [hr2]
        calc _ ≤ x * 2 := by linarith
          _ ≤ _ := by gcongr
      rw [mem_ball_zero_iff, norm_mul, hη.norm'_eq_one (by omega), one_mul, Complex.norm_exp]
      have h4 : Real.exp x ≤ 1 + 2 * x := by
        have h5 := Real.one_sub_le_exp_neg x
        rw [Real.exp_neg] at h5
        have h6 := Real.exp_pos x
        have h7 : (1 - x) * Real.exp x ≤ 1 := by
          calc _ ≤ (Real.exp x)⁻¹ * Real.exp x := by gcongr
            _ = 1 := inv_mul_cancel₀ h6.ne'
        have h8 : (1 - x) * Real.exp x ≤ (1 - x) * (1 + 2 * x) := h7.trans (by nlinarith only [hx, x2])
        exact le_of_mul_le_mul_left h8 (by linarith)
      linarith [Real.exp_le_exp.2 h3]
    -- another cycle attracts
    have hμ'n : ‖μ'‖ < 1 := by
      have : μ' = ((1 - x : ℝ) : ℂ) := by simp only [μ']; push_cast; ring
      rw [this, Complex.norm_real, Real.norm_of_nonneg (by linarith)]; linarith
    obtain ⟨z, z1, z2⟩ := s4 μ' hμ'n
    have h2 : 1 ≤ ‖m nm (ψ μ) (G μ)‖ := by
      by_contra h
      push Not at h
      have hkn : nm < r * (k * nm) := by
        have h3 : 2 * nm ≤ k * nm := Nat.mul_le_mul_right _ D.two_le
        have h4 : 2 * (k * nm) ≤ r * (k * nm) := Nat.mul_le_mul_right _ hr
        have := D.nm_pos
        omega
      have := attracting_period D.nm_pos (D.nm_pos.trans hkn) (hG.per μ hμ) (hμψ ▸ z1) h (by
        rw [hμψ, z2]; exact hμ'n)
      omega
    rw [hnorm μ hμ, Real.one_le_exp_iff] at h2
    by_contra h
    push Not at h
    exact absurd h2 (not_le.2 (div_neg_of_neg_of_pos h (by positivity)))

/-- **[Jas26b, Lemma 5.3]**. The constants `cV`, `C` depend only on `κ` and `εF`, the absolute constants of Theorem 2.1 and
Lemma 4.1. `G` is the continuation of the vertices along `ψ`, so `m nm (ψ μ) (G μ)` is `μ₋`, and `k² log(μ₋/ξ) = Z`. -/
theorem lemma_5_3 (hS : Near.Schottky) (hB : BasinFact) (hκ : κ ∈ Ioo (0 : ℝ) (1 / 2)) (hεF : 0 < εF)
    (hFκ : εF ≤ κ) : ∃ cV C : ℝ, 0 < cV ∧ cV < 1 / 2 ∧ 1 ≤ C ∧ ∀ (ψp ψ : ℂ → ℂ) (nm k : ℕ) (ξ : ℂ) (V : ℂ → ℂ)
      (E : ℂ → ℂ → ℂ), SatData κ εF ψp ψ nm k ξ V E → ∃ G Z : ℂ → ℂ,
        -- (a)
        (Branch ψ nm (ball 0 (1 + cV)) G ∧ EqOn G V (ball 0 1) ∧
          (∀ μ ∈ ball (0 : ℂ) (1 + cV), m nm (ψ μ) (G μ) ≠ 0 ∧ m nm (ψ μ) (G μ) ≠ 1) ∧
          DifferentiableOn ℂ Z (ball 0 (1 + cV)) ∧
          (∀ μ ∈ ball (0 : ℂ) (1 + cV), m nm (ψ μ) (G μ) = ξ * exp (Z μ / k ^ 2)) ∧
          (∀ μ ∈ ball (0 : ℂ) (1 + cV), ‖Z μ‖ ≤ C) ∧ Z 1 = 0 ∧ deriv Z 1 = -1 ∧
          ∀ μ : ℂ, ‖μ‖ ≤ 1 → cV * (1 - μ.re) ≤ (Z μ).re) ∧
        -- (b)
        (∀ μ : ℂ, ‖μ - 1‖ < cV → ‖Z μ - (1 - μ)‖ ≤ C * ‖1 - μ‖ ^ 2) ∧
        -- (c)
        (‖(m nm (ψ 0) (G 0))⁻¹ - starRingEnd ℂ ξ‖ ≤ C / k ^ 2 ∧
          1 / (C * k) ≤ 1 - (‖m nm (ψ 0) (G 0)‖ ^ k)⁻¹ ∧ 1 - (‖m nm (ψ 0) (G 0)‖ ^ k)⁻¹ ≤ C / k) := by
  obtain ⟨c, C, hc, hcκ, hC, H⟩ := extension hS hB hκ hεF hFκ
  obtain ⟨A, x₀, hA, hx₀, hsat⟩ := satFun_const (εF := εF) hκ (C := C) hc
  obtain ⟨c', hc', hlow⟩ := re_lower (C := C) hc (by linarith) hA hx₀
  have hκ1 := hκ.2
  set cV := min c c'
  have hcV : 0 < cV := lt_min hc hc'
  have hcVc : cV ≤ c := min_le_left _ _
  have hCe : C ≤ C * Real.exp C := le_mul_of_one_le_right (by linarith) (Real.one_le_exp (by linarith))
  set C' := max (C * Real.exp C) (2 / cV)
  have hCC' : C ≤ C' := hCe.trans (le_max_left _ _)
  refine ⟨cV, C', hcV, by linarith, hC.trans hCC', fun ψp ψ nm k ξ V E D => ?_⟩
  obtain ⟨G, Z, g1, g2, g3, z1, z2, z3, z4, z5, z6⟩ := H ψp ψ nm k ξ V E D
  have hZsat := hsat ψp ψ nm k ξ V E D G Z g1 g2 z1 z2 z3 z4 z5
  have hsub : ball (0 : ℂ) (1 + cV) ⊆ ball 0 (1 + c) := ball_subset_ball (by linarith)
  have hkN : 0 < k := by linarith [D.two_le]
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hkN
  have hk1 : (1 : ℝ) ≤ k := by exact_mod_cast hkN
  have hξn : ‖ξ‖ = 1 := D.prim.norm'_eq_one hkN.ne'
  have hξ0 : ξ ≠ 0 := D.prim.ne_zero hkN.ne'
  have hre : ∀ μ : ℂ, ‖μ‖ ≤ 1 → cV * (1 - μ.re) ≤ (Z μ).re := fun μ hμ => by
    refine le_trans ?_ (hlow Z hZsat μ hμ)
    have : 0 ≤ 1 - μ.re := by linarith [(le_abs_self _).trans ((abs_re_le_norm μ).trans hμ)]
    gcongr; exact min_le_right _ _
  refine ⟨G, Z, ⟨g1.mono hsub, g2, fun μ hμ => ⟨?_, g3 μ (hsub hμ)⟩, z1.mono hsub, fun μ hμ => z2 μ (hsub hμ),
    fun μ hμ => (z5 μ (hsub hμ)).trans hCC', z3, z4, hre⟩, fun μ hμ => (z6 μ (hμ.trans_le hcVc)).trans (by gcongr), ?_⟩
  · rw [z2 μ (hsub hμ)]; exact mul_ne_zero hξ0 (exp_ne_zero _)
  -- (c)
  have h0 : (0 : ℂ) ∈ ball (0 : ℂ) (1 + c) := mem_ball_self (by linarith)
  have hM := z2 0 h0
  set R := (Z 0).re
  have hR1 : cV ≤ R := by have := hre 0 (by simp); simpa using this
  have hR2 : R ≤ C := (le_abs_self _).trans ((abs_re_le_norm _).trans (z5 0 h0))
  have hwn : ‖-(Z 0 / (k : ℂ) ^ 2)‖ ≤ C / k ^ 2 := by
    rw [norm_neg, norm_div, norm_pow, Complex.norm_natCast]; gcongr; exact z5 0 h0
  have hwC : C / (k : ℝ) ^ 2 ≤ C := div_le_self (by linarith) (one_le_pow₀ hk1)
  have hpow : (‖m nm (ψ 0) (G 0)‖ ^ k)⁻¹ = Real.exp (-(R / k)) := by
    rw [hM, norm_mul, hξn, one_mul, Complex.norm_exp, ← Real.exp_natCast_mul, ← Real.exp_neg]
    have : Z 0 / (k : ℂ) ^ 2 = ((1 / (k : ℝ) ^ 2 : ℝ) : ℂ) * Z 0 := by push_cast; ring
    rw [this, re_ofReal_mul]; congr 1; field_simp; rfl
  have hR0 : 0 < R := by linarith
  refine ⟨?_, ?_, ?_⟩
  · have hconj : starRingEnd ℂ ξ = ξ⁻¹ := (Complex.inv_eq_conj hξn).symm
    have e : (m nm (ψ 0) (G 0))⁻¹ - starRingEnd ℂ ξ = ξ⁻¹ * (exp (-(Z 0 / k ^ 2)) - 1) := by
      rw [hM, hconj, mul_inv, exp_neg]; ring
    rw [e, norm_mul, norm_inv, hξn, inv_one, one_mul]
    have h1 := Complex.norm_exp_sub_sum_le_norm_mul_exp (-(Z 0 / (k : ℂ) ^ 2)) 1
    simp only [Finset.range_one, Finset.sum_singleton, pow_zero, Nat.factorial_zero, Nat.cast_one, div_one, pow_one] at h1
    calc _ ≤ _ := h1
      _ ≤ C / k ^ 2 * Real.exp C := by gcongr; exact hwn.trans hwC
      _ = C * Real.exp C / k ^ 2 := by ring
      _ ≤ _ := by gcongr; exact le_max_left _ _
  · rw [hpow]
    have h1 := Real.add_one_le_exp (R / k)
    have h2 : 0 < R / k := by positivity
    have h3 : Real.exp (-(R / k)) ≤ (1 + R / k)⁻¹ := by
      rw [Real.exp_neg]; exact inv_anti₀ (by positivity) (by linarith)
    have h4 : cV / (2 * k) ≤ 1 - (1 + R / k)⁻¹ := by
      have e : 1 - (1 + R / k)⁻¹ = R / (k + R) := by field_simp; ring
      rw [e, div_le_div_iff₀ (by positivity) (by positivity)]
      have : cV * R ≤ 1 * R := by gcongr; linarith
      nlinarith only [hk1, hR1, hR0, this]
    have h5 : 1 / (C' * k) ≤ cV / (2 * k) := by
      calc _ ≤ 1 / (2 / cV * k) := by gcongr; exact le_max_right _ _
        _ = _ := by field_simp
    linarith
  · rw [hpow]
    have h1 := Real.add_one_le_exp (-(R / k))
    have h2 : R / k ≤ C' / k := by gcongr; linarith
    linarith

/-- **The fields `Z_diff`, `Z_one`, `Z_near`, `Z_bdd`, `mult` of `MLC.Chart.Attached`**, with one absolute `C₁`. `mm` is the
multiplier of the vertices as a function of the parameter `c` (the field `m` of `Attached`). -/
theorem attached_fields (hS : Near.Schottky) (hB : BasinFact) (hκ : κ ∈ Ioo (0 : ℝ) (1 / 2)) (hεF : 0 < εF)
    (hFκ : εF ≤ κ) : ∃ C₁ : ℝ, 1 ≤ C₁ ∧ ∀ (ψp ψ : ℂ → ℂ) (nm k : ℕ) (ξ : ℂ) (V : ℂ → ℂ) (E : ℂ → ℂ → ℂ),
      SatData κ εF ψp ψ nm k ξ V E → ∃ Z : ℂ → ℂ, DifferentiableOn ℂ Z (ball 0 (1 + 1 / C₁)) ∧ Z 1 = 0 ∧
        (∀ μ : ℂ, ‖μ - 1‖ < 1 / C₁ → ‖Z μ - (1 - μ)‖ ≤ C₁ * ‖1 - μ‖ ^ 2) ∧
        (∀ μ : ℂ, ‖μ‖ < 1 + 1 / C₁ → ‖Z μ‖ ≤ C₁) ∧
        ∀ mm : ℂ → ℂ, AnalyticAt ℂ mm (ψ 1) → (∀ᶠ μ in 𝓝[ball 0 1] 1, mm (ψ μ) = m nm (ψ μ) (V μ)) →
          ∀ᶠ μ in 𝓝 (1 : ℂ), mm (ψ μ) = ξ * exp (Z μ / k ^ 2) := by
  obtain ⟨c, C, hc, -, hC, H⟩ := lemma_5_3 hS hB hκ hεF hFκ
  have hκ0 := hκ.1
  set C₁ := max C (1 / c)
  have hC₁ : 0 < C₁ := by positivity
  have h1 : 1 / C₁ ≤ c := by
    rw [div_le_iff₀ hC₁]
    calc 1 = c * (1 / c) := by field_simp
      _ ≤ _ := by gcongr; exact le_max_right _ _
  have hCC : C ≤ C₁ := le_max_left _ _
  refine ⟨C₁, hC.trans hCC, fun ψp ψ nm k ξ V E D => ?_⟩
  obtain ⟨G, Z, ⟨-, g2, -, z1, z2, z5, z3, -, -⟩, z6, -⟩ := H ψp ψ nm k ξ V E D
  refine ⟨Z, z1.mono (ball_subset_ball (by linarith)), z3, fun μ hμ => (z6 μ (hμ.trans_le h1)).trans (by gcongr),
    fun μ hμ => (z5 μ (by rw [mem_ball_zero_iff]; linarith)).trans hCC, fun mm hmm hev => ?_⟩
  have h1c : (1 : ℂ) ∈ ball (0 : ℂ) (1 + c) := by rw [mem_ball_zero_iff, norm_one]; linarith
  have h1κ : (1 : ℂ) ∈ ball (0 : ℂ) (1 + κ) := by rw [mem_ball_zero_iff, norm_one]; linarith
  have a1 : AnalyticAt ℂ (fun μ => mm (ψ μ)) 1 :=
    hmm.comp (D.chart.diff.analyticAt (isOpen_ball.mem_nhds h1κ))
  have a2 := analyticAt_model (ξ := ξ) (k := k) isOpen_ball z1 1 h1c
  refine (a1.frequently_eq_iff_eventually_eq a2).1 ?_
  have h2 : ∀ᶠ μ in 𝓝[ball 0 1] (1 : ℂ), mm (ψ μ) = ξ * exp (Z μ / k ^ 2) ∧ μ ≠ 1 := by
    filter_upwards [hev, self_mem_nhdsWithin] with μ hμ hμ1
    refine ⟨?_, fun h => ?_⟩
    · rw [hμ, ← g2 hμ1]; exact z2 μ (ball_subset_ball (by linarith) hμ1)
    · rw [h, mem_ball_zero_iff, norm_one] at hμ1; exact lt_irrefl _ hμ1
  have : (𝓝[ball (0 : ℂ) 1] 1).NeBot := mem_closure_iff_nhdsWithin_neBot.1 one_mem_closure
  rw [frequently_nhdsWithin_iff]
  exact h2.frequently.filter_mono nhdsWithin_le_nhds

/-! ## 9. The hypotheses are satisfiable -/

end MLC.Vertex
