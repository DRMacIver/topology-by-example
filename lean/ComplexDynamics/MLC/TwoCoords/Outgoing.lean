/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.TwoCoords.Incoming

@[expose] public section

/-! # TwoCoords, Outgoing

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real UpperHalfPlane

namespace MLC
/-- `P_l(y)`, the point within `1/200` of `-1/2` in the chart at the turn `l` with `b_l(P_l(y)) = y` (Section 18.3). -/
noncomputable def Passage.Comp.P (c : Passage.Comp) (l : ℕ) (y : ℂ) : ℂ := c.ch l 0 (c.xout l y 0)
/-- One outgoing transition in the coordinate: `b_j(F(P_{j+1}(y)))`. -/
noncomputable def Passage.Comp.tau (c : Passage.Comp) (j : ℕ) (y : ℂ) : ℂ := c.b j 0 (c.F 0 (c.P (j + 1) y))
/-- The outgoing transitions from the turn `l+i` to the turn `l`, in the coordinate. -/
noncomputable def Passage.Comp.B (c : Passage.Comp) (l : ℕ) : ℕ → ℂ → ℂ
  | 0, y => y
  | i + 1, y => Passage.Comp.B c l i (c.tau (l + i) y)
/-- The limit of `B l i` as `i → ∞`: `b_l(Ψ_l(y))`. -/
noncomputable def Passage.Comp.Bi (c : Passage.Comp) (l : ℕ) (y : ℂ) : ℂ := limUnder atTop fun i => c.B l i y
/-- The outgoing function `Ψ(y) = lim F_*^m(P_m(y))` of Proposition 18.4. -/
noncomputable def Passage.Comp.psi (c : Passage.Comp) (y : ℂ) : ℂ :=
  limUnder atTop fun m => (c.F 0)^[m] (c.P m y)

namespace Two
open MLC.Passage

/-- The size conditions on the turn in Section 18.3. -/
structure Big (C : ℝ) (j₀ l : ℕ) : Prop where
  ge : 2 * j₀ ≤ l
  C_le : 32000 * C ≤ l

lemma Big.mono {C : ℝ} {j₀ l m : ℕ} (h : Big C j₀ l) (hm : l ≤ m) : Big C j₀ m :=
  ⟨h.ge.trans hm, h.C_le.trans (by exact_mod_cast hm)⟩

lemma exists_big (C : ℝ) (j₀ : ℕ) (N : ℕ) : ∃ l, N ≤ l ∧ Big C j₀ l := by
  obtain ⟨m, hm⟩ := exists_nat_gt (32000 * C)
  exact ⟨max N (max (2 * j₀) m), le_max_left _ _, (le_max_left _ _).trans (le_max_right _ _),
    hm.le.trans (by exact_mod_cast (le_max_right _ _).trans (le_max_right _ _))⟩

namespace Loc
variable {R : Root} {c : Comp} {C : ℝ} {j₀ : ℕ} (L : Loc R c C j₀)
include L

lemma big_num {l : ℕ} (h : Big C j₀ l) : j₀ ≤ l ∧ (2000 : ℝ) ≤ l ∧ 0 < C ∧ C / l ≤ 1 / 32000 ∧ C / l ^ 2 ≤ C / l ∧
    C0 / l ≤ 1 / 2000 := by
  have h1 : j₀ ≤ l := by have := h.ge; omega
  have h2 := L.base.pos h1
  have hC := L.base.C_pos
  have h3 := L.base.big
  have h4 : (j₀ : ℝ) ≤ l := by exact_mod_cast h1
  refine ⟨h1, h2, hC, ?_, ?_, ?_⟩
  · rw [div_le_iff₀ (by linarith)]; linarith [h.C_le]
  · gcongr; nlinarith
  · rw [div_le_iff₀ (by linarith)]; linarith

lemma xout_diffAt {l : ℕ} (hl : j₀ ≤ l) {y : ℂ} (hy : ‖y‖ < l / 100) :
    c.xout l y 0 ∈ ball (-1 / 2 : ℂ) (1 / 200) ∧ c.bx l 0 (c.xout l y 0) = y ∧
      HasDerivAt (fun y => c.xout l y 0) (deriv (c.bx l 0) (c.xout l y 0))⁻¹ y ∧
      deriv (c.bx l 0) (c.xout l y 0) ≠ 0 := by
  have hl0 := L.base.pos0 hl
  have hE := L.est hl
  obtain ⟨h1, h2⟩ := hE.xout_spec hl0 (v0 l) hy
  have hs : ball (-1 / 2 : ℂ) (1 / 200) ⊆ ball (-1 / 2) (1 / 50) := ball_subset_ball (by norm_num)
  have hs2 : ball (-1 / 2 : ℂ) (1 / 50) ⊆ Nn := fun x hx => mem_half (by rw [mem_ball, dist_eq_norm] at hx; linarith)
  have hd : DifferentiableOn ℂ (c.bx l 0) (ball (-1 / 2) (1 / 50)) := fun x hx =>
    (hE.bx_deriv (hs2 hx)).differentiableAt.differentiableWithinAt
  have h3 := Koebe.deriv_ne_zero_of_injOn isOpen_ball hd (hE.bx_inj hl0 (v0 l)) (hs h1)
  refine ⟨h1, h2, ?_, h3⟩
  have hc : ContinuousAt (fun y => c.xout l y 0) y := by
    rw [Metric.continuousAt_iff]
    intro ε hε
    have hO : {w : ℂ | ‖w‖ < l / 100} ∈ 𝓝 y := (isOpen_lt continuous_norm continuous_const).mem_nhds hy
    obtain ⟨δ, hδ, hδ2⟩ := Metric.mem_nhds_iff.1 hO
    refine ⟨min δ ε, by positivity, fun {w} hw => ?_⟩
    obtain ⟨g1, g2⟩ := hE.xout_spec hl0 (v0 l) (hδ2 (hw.trans_le (min_le_left _ _)))
    have g3 := (hE.bx_lips hl0 (v0 l) (hs g1) (hs h1)).1
    rw [g2, h2] at g3
    rw [dist_eq_norm] at hw ⊢
    have g4 : 1 ≤ π * l := by nlinarith [Real.pi_gt_three, L.base.pos hl]
    have g5 := hw.trans_le (min_le_right _ _)
    nlinarith [norm_nonneg (c.xout l w 0 - c.xout l y 0)]
  refine HasDerivAt.of_local_left_inverse (f := c.bx l 0) (g := fun y => c.xout l y 0) hc ?_ h3 ?_
  · exact ((hd _ (hs h1)).differentiableAt (isOpen_ball.mem_nhds (hs h1))).hasDerivAt
  · filter_upwards [(isOpen_lt continuous_norm continuous_const).mem_nhds hy] with w hw
    exact (hE.xout_spec hl0 (v0 l) hw).2

lemma P_diffAt {l : ℕ} (hl : j₀ ≤ l) {y : ℂ} (hy : ‖y‖ < l / 100) : DifferentiableAt ℂ (c.P l) y :=
  (L.ch_diffAt l _).comp y (L.xout_diffAt hl hy).2.2.1.differentiableAt

/-- One outgoing transition. -/
lemma tau_spec {j : ℕ} (h : Big C j₀ j) {y : ℂ} (hy : ‖y‖ < j / 200) :
    c.F 0 (c.P (j + 1) y) = c.P j (c.tau j y) ∧ ‖c.tau j y - y‖ ≤ C / j ^ 2 ∧ DifferentiableAt ℂ (c.tau j) y := by
  obtain ⟨n1, n2, n3, n4, n5, n6⟩ := L.big_num h
  have hy' : ‖y‖ < ((j + 1 : ℕ) : ℝ) / 100 := by push_cast; linarith
  obtain ⟨h1, h2, h3, -⟩ := L.xout_diffAt (l := j + 1) (by omega) hy'
  obtain ⟨⟨x, hx, hx2⟩, h4⟩ := L.base.out j n1 _ h1
  rw [h2] at h4
  change ‖c.tau j y - y‖ ≤ _ at h4
  change c.F 0 (c.P (j + 1) y) = _ at hx2
  have h5 : c.bx j 0 x = c.tau j y := by rw [Comp.tau, hx2]; rfl
  have h6 : ‖c.tau j y‖ < j / 100 := by
    have := norm_le_norm_add_norm_sub' (c.tau j y) y; linarith
  have h7 := (L.est n1).eq_xout (L.base.pos0 n1) (v0 j) hx (by rw [h5]; exact h6)
  rw [h5] at h7
  refine ⟨by rw [hx2, h7]; rfl, h4, ?_⟩
  -- holomorphy
  have h8 : DifferentiableAt ℂ (c.b j 0) (c.F 0 (c.P (j + 1) y)) := by
    rw [hx2]
    exact ((L.A_diffAt n1 (mem_half (by rw [mem_ball, dist_eq_norm] at hx; linarith))).neg).sub_const _
  have h9 : DifferentiableAt ℂ (fun y => c.F 0 (c.P (j + 1) y)) y :=
    ((L.est n1).diff _).comp y (L.P_diffAt (l := j + 1) (by omega) hy')
  exact DifferentiableAt.comp (g := c.b j 0) (f := fun y => c.F 0 (c.P (j + 1) y)) y h8 h9

/-- The transitions from the turn `l+i` to the turn `l`. -/
lemma B_spec {l : ℕ} (h : Big C j₀ l) (i : ℕ) : ∀ y : ℂ, ‖y‖ + (2 * C / l - 2 * C / (l + i)) < l / 300 →
    (c.F 0)^[i] (c.P (l + i) y) = c.P l (c.B l i y) ∧ ‖c.B l i y - y‖ ≤ 2 * C / l - 2 * C / (l + i) ∧
      DifferentiableAt ℂ (c.B l i) y := by
  obtain ⟨n1, n2, n3, n4, n5, n6⟩ := L.big_num h
  induction i with
  | zero => intro y hy; exact ⟨rfl, by simp [Comp.B], differentiableAt_id⟩
  | succ i ih =>
    intro y hy
    have hi : (0 : ℝ) ≤ i := Nat.cast_nonneg i
    have hli : ((l + i : ℕ) : ℝ) = l + i := by push_cast; ring
    set x : ℝ := l + i with hx
    have hx1 : (l : ℝ) ≤ x := by linarith
    have hx0 : 0 < x := by linarith
    have hst : C / x ^ 2 ≤ 2 * C / x - 2 * C / (x + 1) := by
      have e2 : 2 * C / x - 2 * C / (x + 1) = C * (2 / (x * (x + 1))) := by field_simp; ring
      rw [e2, div_eq_mul_inv]
      refine mul_le_mul_of_nonneg_left ?_ n3.le
      rw [← one_div, div_le_div_iff₀ (by positivity) (by positivity)]; nlinarith
    have e3 : (l : ℝ) + ((i + 1 : ℕ) : ℝ) = x + 1 := by rw [hx]; push_cast; ring
    rw [e3] at hy ⊢
    have hle : 2 * C / (x + 1) ≤ 2 * C / l := by gcongr; linarith
    obtain ⟨t1, t2, t3⟩ := L.tau_spec (h.mono (Nat.le_add_right l i)) (y := y) (by rw [hli]; linarith)
    rw [hli] at t2
    have hn : ‖c.tau (l + i) y‖ ≤ ‖y‖ + C / x ^ 2 := by
      have := norm_le_norm_add_norm_sub' (c.tau (l + i) y) y; linarith
    obtain ⟨i1, i2, i3⟩ := ih (c.tau (l + i) y) (by linarith)
    refine ⟨?_, ?_, ?_⟩
    · rw [Function.iterate_succ_apply, ← add_assoc, t1, i1]; rfl
    · have e : c.B l (i + 1) y - y = (c.B l i (c.tau (l + i) y) - c.tau (l + i) y) + (c.tau (l + i) y - y) := by
        rw [Comp.B]; ring
      rw [e]; refine (norm_add_le _ _).trans ?_; linarith
    · exact DifferentiableAt.comp (g := c.B l i) (f := c.tau (l + i)) y i3 t3

/-- `B l i` is 2-Lipschitz. -/
lemma B_lip {l : ℕ} (h : Big C j₀ l) (i : ℕ) {x y : ℂ} (hx : ‖x‖ < l / 800) (hy : ‖y‖ < l / 800) :
    ‖c.B l i x - c.B l i y‖ ≤ 2 * ‖x - y‖ := by
  obtain ⟨n1, n2, n3, n4, n5, n6⟩ := L.big_num h
  have hl0 : (0 : ℝ) < l := by linarith
  have hp : 0 ≤ 2 * C / (l + i) := by positivity
  have e0 : 2 * C / l = 2 * (C / l) := by ring
  have hin : ∀ z ∈ ball (0 : ℂ) (2 * (l / 800)), ‖z‖ + (2 * C / l - 2 * C / (l + i)) < l / 300 := fun z hz => by
    rw [mem_ball_zero_iff] at hz; linarith
  have h1 := cauchy_lip (E := fun z => c.B l i z - z) (ρ := l / 800) (p := 0) (ε := 2 * C / l) (by positivity)
    (fun z hz => (((L.B_spec h i z (hin z hz)).2.2).sub differentiableAt_id).differentiableWithinAt)
    (fun z hz => (L.B_spec h i z (hin z hz)).2.1.trans (by linarith)) (x := x) (y := y)
    (by simpa using hx) (by simpa using hy)
  have h2 : 2 * (2 * C / l) / (l / 800) ≤ 1 := by
    rw [div_le_one (by positivity)]; linarith
  have h3 := mul_le_mul_of_nonneg_right h2 (norm_nonneg (x - y))
  have e : c.B l i x - c.B l i y = ((c.B l i x - x) - (c.B l i y - y)) + (x - y) := by ring
  rw [e]; refine (norm_add_le _ _).trans ?_; linarith

/-- The limit of the transitions. -/
lemma Bi_spec {l : ℕ} (h : Big C j₀ l) {y : ℂ} (hy : ‖y‖ < l / 1000) :
    Tendsto (fun i => c.B l i y) atTop (𝓝 (c.Bi l y)) ∧ ∀ i : ℕ, ‖c.Bi l y - c.B l i y‖ ≤ 4 * C / (l + i) := by
  obtain ⟨n1, n2, n3, n4, n5, n6⟩ := L.big_num h
  have hl0 : (0 : ℝ) < l := by linarith
  have h1 : ∀ j, l ≤ j → ‖(fun j => c.B l (j - l) y) (j + 1) - (fun j => c.B l (j - l) y) j‖ ≤ 2 * C / j ^ 2 := by
    intro j hj
    obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le hj
    have e1 : l + i + 1 - l = i + 1 := by omega
    have e2 : l + i - l = i := by omega
    simp only [e1, e2]
    have hli : (l : ℝ) ≤ (l + i : ℕ) := by push_cast; linarith [Nat.cast_nonneg (α := ℝ) i]
    obtain ⟨-, t2, -⟩ := L.tau_spec (h.mono (Nat.le_add_right l i)) (y := y) (by linarith)
    obtain ⟨m1, m2, m3, m4, m5, m6⟩ := L.big_num (h.mono (Nat.le_add_right l i))
    have hn := norm_le_norm_add_norm_sub' (c.tau (l + i) y) y
    refine (L.B_lip h i (x := c.tau (l + i) y) (y := y) (by linarith) (by linarith)).trans ?_
    rw [mul_div_assoc]; linarith
  obtain ⟨-, lim, hl, hl2⟩ := tail_sum (a := fun j => c.B l (j - l) y) (J := l) (by have := L.one; omega) (mul_nonneg zero_le_two L.base.C_pos.le) h1
  have h2 : Tendsto (fun i => c.B l i y) atTop (𝓝 lim) := by
    refine ((tendsto_add_atTop_iff_nat l).2 hl).congr fun i => ?_
    rw [Nat.add_sub_cancel]
  have h3 : c.Bi l y = lim := h2.limUnder_eq
  refine ⟨h3 ▸ h2, fun i => ?_⟩
  have := hl2 (l + i) (by omega)
  have e2 : l + i - l = i := by omega
  simp only [e2] at this
  rw [h3]
  refine this.trans (le_of_eq ?_)
  push_cast; ring

/-- `b_l(Ψ_l(y)) = y + O(1/l)`, holomorphic, with derivative `1 + O(l⁻²)`. -/
lemma Bi_est {l : ℕ} (h : Big C j₀ l) :
    DifferentiableOn ℂ (c.Bi l) (ball 0 (l / 1000)) ∧ (∀ y : ℂ, ‖y‖ < l / 1000 → ‖c.Bi l y - y‖ ≤ 4 * C / l) ∧
    ∀ x y : ℂ, ‖x‖ < l / 2000 → ‖y‖ < l / 2000 →
      ‖(c.Bi l x - x) - (c.Bi l y - y)‖ ≤ 16000 * C / l ^ 2 * ‖x - y‖ := by
  obtain ⟨n1, n2, n3, n4, n5, n6⟩ := L.big_num h
  have hl0 : (0 : ℝ) < l := by linarith
  have h1 : ∀ y : ℂ, ‖y‖ < l / 1000 → ‖c.Bi l y - y‖ ≤ 4 * C / l := fun y hy => by
    have := (L.Bi_spec h hy).2 0
    simpa [Comp.B] using this
  have h2 : DifferentiableOn ℂ (c.Bi l) (ball 0 (l / 1000)) := by
    have hu : TendstoUniformlyOn (fun i y => c.B l i y) (c.Bi l) atTop (ball 0 (l / 1000)) := by
      rw [Metric.tendstoUniformlyOn_iff]
      intro ε hε
      have t : Tendsto (fun i : ℕ => 4 * C / ((l : ℝ) + i)) atTop (𝓝 0) :=
        tendsto_const_nhds.div_atTop (tendsto_atTop_add_const_left _ _ tendsto_natCast_atTop_atTop)
      filter_upwards [t.eventually (gt_mem_nhds hε)] with i hi y hy
      rw [dist_eq_norm]
      exact ((L.Bi_spec h (by simpa using hy)).2 i).trans_lt hi
    refine hu.tendstoLocallyUniformlyOn.differentiableOn (Eventually.of_forall fun i y hy => ?_) isOpen_ball
    rw [mem_ball_zero_iff] at hy
    have hp : 0 ≤ 2 * C / (l + i) := by positivity
    have e0 : 2 * C / l = 2 * (C / l) := by ring
    exact (L.B_spec h i y (by linarith)).2.2.differentiableWithinAt
  refine ⟨h2, h1, fun x y hx hy => ?_⟩
  have e1 : (l / 1000 : ℝ) = 2 * (l / 2000) := by ring
  have h3 := cauchy_lip (E := fun z => c.Bi l z - z) (ρ := l / 2000) (p := 0) (ε := 4 * C / l) (by positivity)
    (by rw [← e1]; exact h2.sub differentiableOn_id)
    (fun z hz => h1 z (by rw [← e1] at hz; simpa using hz)) (x := x) (y := y) (by simpa using hx) (by simpa using hy)
  refine h3.trans (le_of_eq ?_)
  field_simp; ring

/-- `F_*^m(P_{m+d}(y))` converges, and the limit in the chart at any large turn `l`. -/
lemma lim_P {l d : ℕ} (h : Big C j₀ l) (hd : d ≤ l) {y : ℂ} (hy : ‖y‖ < l / 1000) :
    Tendsto (fun m => R.F^[m] (c.P (m + d) y)) atTop (𝓝 (R.F^[l - d] (c.P l (c.Bi l y)))) := by
  obtain ⟨n1, n2, n3, n4, n5, n6⟩ := L.big_num h
  obtain ⟨h1, h2⟩ := L.Bi_spec h hy
  have h3 : ‖c.Bi l y‖ < l / 100 := by
    have := (L.Bi_est h).2.1 y hy
    have h4 := norm_le_norm_add_norm_sub' (c.Bi l y) y
    have : 4 * C / l = 4 * (C / l) := by ring
    linarith
  have h5 : Tendsto (fun i => R.F^[l - d] (c.P l (c.B l i y))) atTop (𝓝 (R.F^[l - d] (c.P l (c.Bi l y)))) :=
    ((Root.F_cont (R := R)).iterate (l - d)).continuousAt.tendsto.comp
      ((L.P_diffAt n1 h3).continuousAt.tendsto.comp h1)
  refine (tendsto_add_atTop_iff_nat (l - d)).1 (h5.congr fun i => ?_)
  have hp : 0 ≤ 2 * C / (l + i) := by positivity
  have e0 : 2 * C / l = 2 * (C / l) := by ring
  rw [← (L.B_spec h i y (by linarith)).1, L.F_eq, ← Function.iterate_add_apply, add_comm (l - d) i]
  congr 2; omega

/-- The change of the outgoing coordinate from the turn `m+1` to the turn `m`. -/
lemma P_shift {m : ℕ} (h : Big C j₀ m) {y : ℂ} (hy : ‖y‖ < m / 300) :
    ∃ y', c.P (m + 1) y = c.P m y' ∧ ‖y' - (y + 1)‖ ≤ C / m ^ 2 := by
  obtain ⟨n1, n2, n3, n4, n5, n6⟩ := L.big_num h
  obtain ⟨h1, h2, -, -⟩ := L.xout_diffAt (l := m + 1) (y := y) (by omega) (by push_cast; linarith)
  set x := c.xout (m + 1) y 0
  obtain ⟨t, s, h3, h4, h5⟩ := L.base.change n1 1 (by rw [Nat.cast_one, one_mul]; linarith)
  rw [Nat.cast_one, one_mul] at h4 h5
  rw [mem_ball, dist_eq_norm] at h1
  have hx1 : ‖x‖ ≤ 1 := by
    have := norm_le_norm_add_norm_sub' x (-1 / 2)
    have e : ‖(-1 / 2 : ℂ)‖ = 1 / 2 := by norm_num
    linarith
  have h6 : ‖t + s * x - (-1 / 2)‖ < 1 / 50 := by
    have e : t + s * x - (-1 / 2) = t + (s - 1) * x + (x - (-1 / 2)) := by ring
    rw [e]
    refine (norm_add_le _ _).trans_lt ?_
    have h7 := norm_add_le t ((s - 1) * x)
    rw [norm_mul] at h7
    have h8 : ‖s - 1‖ * ‖x‖ ≤ ‖s - 1‖ * 1 := mul_le_mul_of_nonneg_left hx1 (norm_nonneg _)
    linarith
  have h7 := L.base.shift m n1 _ (Or.inr h6)
  have e1 : c.P (m + 1) y = c.ch m 0 (t + s * x) := h3 x
  rw [← h3 x] at h7
  set y' := c.bx m 0 (t + s * x) with hy'
  have e2 : y' - (y + 1) = -(c.A m 0 (c.ch (m + 1) 0 x) - c.A (m + 1) 0 (c.ch (m + 1) 0 x) - 1) := by
    rw [hy', ← h2, Comp.bx, Comp.bx, Comp.b, Comp.b, ← h3 x]; push_cast; ring
  have h8 : ‖y' - (y + 1)‖ ≤ C / m ^ 2 := by rw [e2, norm_neg]; exact h7
  refine ⟨y', ?_, h8⟩
  have h9 : ‖y'‖ < m / 100 := by
    have h10 := norm_le_norm_add_norm_sub' y' (y + 1)
    have h11 := norm_add_le y 1
    rw [norm_one] at h11
    linarith
  rw [e1, Comp.P, ← (L.est n1).eq_xout (L.base.pos0 n1) (v0 m) (x := t + s * x)
    (by rw [mem_ball, dist_eq_norm]; exact h6) h9]

/-- The two descriptions of the same limit. -/
lemma Bi_shift {l : ℕ} (h : Big C j₀ l) {y : ℂ} (hy : ‖y‖ < l / 1000) (hy' : ‖y + 1‖ < l / 1000) :
    c.P (l + 1) (c.Bi (l + 1) y) = c.P l (c.Bi l (y + 1)) := by
  obtain ⟨n1, n2, n3, n4, n5, n6⟩ := L.big_num h
  have h' := h.mono (Nat.le_succ l)
  have t1 := L.lim_P h' le_rfl (y := y) (by push_cast; linarith)
  rw [Nat.sub_self, Function.iterate_zero, id] at t1
  obtain ⟨b1, b2⟩ := L.Bi_spec h hy'
  choose! q hq1 hq2 using fun (i : ℕ) => L.P_shift (h.mono (Nat.le_add_right l i)) (y := y)
    (by push_cast; linarith [Nat.cast_nonneg (α := ℝ) i])
  have t2 : Tendsto (fun i => c.B l i (q i) - c.B l i (y + 1)) atTop (𝓝 0) := by
    have t3 : Tendsto (fun i : ℕ => 2 * (C / ((l + i : ℕ) : ℝ) ^ 2)) atTop (𝓝 0) := by
      have : Tendsto (fun i : ℕ => ((l + i : ℕ) : ℝ)) atTop atTop := by
        refine tendsto_natCast_atTop_atTop.comp ?_
        exact (tendsto_add_atTop_nat l).congr fun i => add_comm i l
      have := (tendsto_const_nhds (x := C)).div_atTop ((tendsto_pow_atTop two_ne_zero).comp this)
      simpa using this.const_mul 2
    refine squeeze_zero_norm (fun i => ?_) t3
    obtain ⟨m1, m2, m3, m4, m5, m6⟩ := L.big_num (h.mono (Nat.le_add_right l i))
    refine (L.B_lip h i ?_ (by linarith)).trans (mul_le_mul_of_nonneg_left (hq2 i) two_pos.le)
    have h4 := norm_le_norm_add_norm_sub' (q i) (y + 1)
    have := hq2 i
    linarith
  have t4 : Tendsto (fun i => c.B l i (q i)) atTop (𝓝 (c.Bi l (y + 1))) := by
    have := t2.add b1; rw [zero_add] at this; exact this.congr fun i => by ring
  have h3 : ‖c.Bi l (y + 1)‖ < l / 100 := by
    have := (L.Bi_est h).2.1 _ hy'
    have h4 := norm_le_norm_add_norm_sub' (c.Bi l (y + 1)) (y + 1)
    have : 4 * C / l = 4 * (C / l) := by ring
    linarith
  have t5 := (L.P_diffAt n1 h3).continuousAt.tendsto.comp t4
  refine tendsto_nhds_unique t1 (t5.congr fun i => ?_)
  obtain ⟨m1, m2, m3, m4, m5, m6⟩ := L.big_num (h.mono (Nat.le_add_right l i))
  have hp : 0 ≤ 2 * C / (l + i) := by positivity
  have e0 : 2 * C / l = 2 * (C / l) := by ring
  have h4 := norm_le_norm_add_norm_sub' (q i) (y + 1)
  have h5 := hq2 i
  simp only [Function.comp]
  rw [← (L.B_spec h i (q i) (by linarith)).1, L.F_eq, ← hq1 i]
  congr 2; omega

/-- `Ψ(d+y)` in the chart at any turn `l ≥ d` with `|y| < l/1000`. -/
lemma psi_eq (d : ℕ) : ∀ (y : ℂ) (l : ℕ), Big C j₀ l → d ≤ l → ‖y‖ < l / 1000 →
    c.psi (d + y) = R.F^[l - d] (c.P l (c.Bi l y)) := by
  induction d with
  | zero =>
    intro y l h hd hy
    have := (L.lim_P h (Nat.zero_le l) hy).limUnder_eq
    rw [Comp.psi, L.F_eq]; simpa using this
  | succ d ih =>
    intro y l h hd hy
    -- go to a larger turn
    obtain ⟨N, hN⟩ := exists_nat_gt (1000 * (‖y‖ + 1))
    set m := max l N with hm
    have hm' := h.mono (le_max_left l N)
    have hmN : 1000 * (‖y‖ + 1) < m := hN.trans_le (by exact_mod_cast le_max_right l N)
    have hy1 := norm_add_le y 1
    rw [norm_one] at hy1
    have h1 := ih (y + 1) m hm' (by have := le_max_left l N; omega) (by linarith)
    have e : ((d + 1 : ℕ) : ℂ) + y = d + (y + 1) := by push_cast; ring
    rw [e, h1, ← L.Bi_shift hm' (by linarith) (by linarith)]
    have a1 := L.lim_P h hd hy
    have a2 := L.lim_P (d := d + 1) (hm'.mono (Nat.le_succ m)) (by have := le_max_left l N; omega) (y := y)
      (by push_cast; linarith)
    have := tendsto_nhds_unique a2 a1
    rwa [Nat.succ_sub_succ] at this

/-- **Proposition 18.4**: with `c'₂ = 1/2000`, for every `l` with `2j₀ ≤ l` and `32000 C ≤ l`:
(a) for `|y| < l/1000` the limit `Ψ_l(y)` of `F_*^{m-l}(P_m(y))` exists; it is `Ψ(l+y)`, the point at the position
`x`, `|x + 1/2| < 1/200`, with `b_l = β`, and `|β - y| ≤ 4C/l`; the convergence is uniform (rate `4C/m` in the
coordinate `b_l`). -/
theorem prop_18_4a {l : ℕ} (h : Big C j₀ l) {y : ℂ} (hy : ‖y‖ < l / 1000) :
    Tendsto (fun i => R.F^[i] (c.P (l + i) y)) atTop (𝓝 (c.psi (l + y))) ∧
    (∃ x, c.psi (l + y) = c.ch l 0 x ∧ ‖x - (-1 / 2)‖ < 1 / 200 ∧ c.bx l 0 x = c.Bi l y) ∧
    ‖c.Bi l y - y‖ ≤ 4 * C / l ∧
    ∀ i : ℕ, ∃ β, R.F^[i] (c.P (l + i) y) = c.P l β ∧ ‖β‖ < l / 200 ∧ ‖c.Bi l y - β‖ ≤ 4 * C / (l + i) := by
  obtain ⟨n1, n2, n3, n4, n5, n6⟩ := L.big_num h
  have h1 := L.psi_eq l y l h le_rfl hy
  rw [Nat.sub_self, Function.iterate_zero, id] at h1
  have h2 := L.lim_P h le_rfl hy
  rw [Nat.sub_self, Function.iterate_zero, id, ← h1] at h2
  have h4 := (L.Bi_est h).2.1 y hy
  have e1 : 4 * C / l = 4 * (C / l) := by ring
  have h3 : ‖c.Bi l y‖ < l / 100 := by
    have h4' := norm_le_norm_add_norm_sub' (c.Bi l y) y
    linarith
  obtain ⟨x1, x2, -⟩ := L.xout_diffAt n1 h3
  rw [mem_ball, dist_eq_norm] at x1
  refine ⟨h2.congr fun i => by rw [add_comm], ⟨_, h1, x1, x2⟩, h4, fun i => ⟨c.B l i y, ?_, ?_, (L.Bi_spec h hy).2 i⟩⟩
  · have hp : 0 ≤ 2 * C / (l + i) := by positivity
    have e0 : 2 * C / l = 2 * (C / l) := by ring
    rw [← (L.B_spec h i y (by linarith)).1, L.F_eq]
  · have hp : 0 ≤ 2 * C / (l + i) := by positivity
    have e0 : 2 * C / l = 2 * (C / l) := by ring
    have h5 := (L.B_spec h i y (by linarith)).2.1
    have h6 := norm_le_norm_add_norm_sub' (c.B l i y) y
    linarith

/-- The derivative estimate of (a): `d/dy b_l(Ψ_l(y)) = 1 + O(l⁻²)`, for `|y| < c'₂ l`. -/
theorem prop_18_4a' {l : ℕ} (h : Big C j₀ l) {y : ℂ} (hy : ‖y‖ < l / 2000) :
    DifferentiableAt ℂ (c.Bi l) y ∧ ‖deriv (c.Bi l) y - 1‖ ≤ 16000 * C / l ^ 2 := by
  obtain ⟨n1, n2, n3, n4, n5, n6⟩ := L.big_num h
  obtain ⟨d1, -, d3⟩ := L.Bi_est h
  have hd := (d1 y (by rw [mem_ball_zero_iff]; linarith)).differentiableAt
    (isOpen_ball.mem_nhds (by rw [mem_ball_zero_iff]; linarith))
  refine ⟨hd, ?_⟩
  have h1 := (hd.hasDerivAt.sub (hasDerivAt_id y))
  refine h1.le_of_lip' (by positivity) ?_
  filter_upwards [(isOpen_lt continuous_norm continuous_const).mem_nhds hy] with x hx
  exact d3 x y hx hy

/-- **Proposition 18.4(b)**: `Ψ` is entire and `F_*(Ψ(y+1)) = Ψ(y)`. -/
theorem prop_18_4b : Differentiable ℂ c.psi ∧ ∀ y, R.F (c.psi (y + 1)) = c.psi y := by
  have key : ∀ y : ℂ, ∃ l : ℕ, Big C j₀ l ∧ 1 ≤ l ∧ ‖y‖ < l / 1000 := fun y => by
    obtain ⟨N, hN⟩ := exists_nat_gt (1000 * ‖y‖)
    obtain ⟨l, hl, h⟩ := exists_big C j₀ (max 1 N)
    have : (N : ℝ) ≤ l := by exact_mod_cast (le_max_right 1 N).trans hl
    exact ⟨l, h, (le_max_left 1 N).trans hl, by linarith⟩
  constructor
  · intro y
    obtain ⟨l, h, -, hy⟩ := key y
    obtain ⟨n1, n2, n3, n4, n5, n6⟩ := L.big_num h
    have e1 : 4 * C / l = 4 * (C / l) := by ring
    have h3 : ‖c.Bi l y‖ < l / 100 := by
      have h4 := (L.Bi_est h).2.1 y hy
      have h4' := norm_le_norm_add_norm_sub' (c.Bi l y) y
      linarith
    have h1 : DifferentiableAt ℂ (fun y => R.F^[l] (c.P l (c.Bi l y))) y := by
      have h5 : DifferentiableAt ℂ (c.Bi l) y := ((L.Bi_est h).1 y (by rwa [mem_ball_zero_iff])).differentiableAt
        (isOpen_ball.mem_nhds (by rwa [mem_ball_zero_iff]))
      have h6 : DifferentiableAt ℂ (fun y => c.P l (c.Bi l y)) y :=
        DifferentiableAt.comp (g := c.P l) (f := c.Bi l) y (L.P_diffAt n1 h3) h5
      exact DifferentiableAt.comp (g := R.F^[l]) (f := fun y => c.P l (c.Bi l y)) y (((F_diff (R := R)).iterate l) _) h6
    refine h1.congr_of_eventuallyEq ?_
    filter_upwards [(isOpen_lt continuous_norm continuous_const).mem_nhds hy] with x hx
    have := L.psi_eq 0 x l h (Nat.zero_le _) hx
    simpa using this
  · intro y
    obtain ⟨l, h, h1, hy⟩ := key y
    have a1 := L.psi_eq 1 y l h h1 hy
    have a0 := L.psi_eq 0 y l h (Nat.zero_le _) hy
    rw [Nat.cast_one, add_comm] at a1
    rw [Nat.cast_zero, zero_add, Nat.sub_zero] at a0
    rw [a1, a0, ← Function.iterate_succ_apply' (f := R.F)]
    congr 2; omega

lemma psi_iter (j : ℕ) (y : ℂ) : R.F^[j] (c.psi (y + j)) = c.psi y := by
  induction j generalizing y with
  | zero => simp
  | succ j ih =>
    have e : y + ((j + 1 : ℕ) : ℂ) = (y + j) + 1 := by push_cast; ring
    rw [Function.iterate_succ_apply, e, L.prop_18_4b.2, ih]

/-- **Proposition 18.4(c)**: `y ↦ Ψ(l+y)` is univalent on `|y| < c'₂ l`, with a derivative of modulus between
`|e_l|/(4πl)` and `|e_l|/l`. -/
theorem prop_18_4c {l : ℕ} (h : Big C j₀ l) : InjOn c.psi (ball (l : ℂ) (l / 2000)) ∧
    ∀ y ∈ ball (l : ℂ) (l / 2000), ‖c.e l 0‖ / (4 * π * l) ≤ ‖deriv c.psi y‖ ∧ ‖deriv c.psi y‖ ≤ ‖c.e l 0‖ / l := by
  obtain ⟨n1, n2, n3, n4, n5, n6⟩ := L.big_num h
  have hl0 : (0 : ℝ) < l := by linarith
  obtain ⟨d1, d2, d3⟩ := L.Bi_est h
  have hE := L.est n1
  have he := L.he n1
  have e1 : 4 * C / l = 4 * (C / l) := by ring
  have hsm : 16000 * C / l ^ 2 ≤ 1 / 100 := by
    have : 16000 * C / l ^ 2 = 16000 * (C / l ^ 2) := by ring
    have h5 : C / l ^ 2 ≤ 1 / 32000 / 2000 := by
      have : C / l ^ 2 = C / l / l := by rw [div_div]; ring_nf
      rw [this]; exact div_le_div₀ (by norm_num) n4 (by norm_num) n2
    linarith
  have hb : ∀ y : ℂ, ‖y‖ < l / 2000 → ‖c.Bi l y‖ < l / 100 := fun y hy => by
    have h4 := d2 y (by linarith)
    have h4' := norm_le_norm_add_norm_sub' (c.Bi l y) y
    linarith
  have hps : ∀ y : ℂ, ‖y‖ < l / 2000 → c.psi (l + y) = c.P l (c.Bi l y) := fun y hy => by
    simpa using L.psi_eq l y l h le_rfl (by linarith)
  have hin : ∀ y ∈ ball (l : ℂ) (l / 2000), ‖y - l‖ < l / 2000 := fun y hy => by rwa [mem_ball, dist_eq_norm] at hy
  constructor
  · intro y hy z hz hyz
    have h1 := hps _ (hin y hy)
    have h2 := hps _ (hin z hz)
    rw [add_sub_cancel] at h1 h2
    rw [h1, h2] at hyz
    have h3 : c.xout l (c.Bi l (y - l)) 0 = c.xout l (c.Bi l (z - l)) 0 := by
      have := congrArg (fun P => (P - c.u l 0) / c.e l 0) hyz
      simpa only [Comp.P, hE.pos_ch] using this
    have h4 := congrArg (c.bx l 0) h3
    rw [(L.xout_diffAt n1 (hb _ (hin y hy))).2.1, (L.xout_diffAt n1 (hb _ (hin z hz))).2.1] at h4
    have h5 := d3 _ _ (hin y hy) (hin z hz)
    rw [h4] at h5
    have e2 : (c.Bi l (z - l) - (y - l)) - (c.Bi l (z - l) - (z - l)) = -((y - l) - (z - l)) := by ring
    rw [e2, norm_neg] at h5
    have h6 : ‖(y - l) - (z - (l : ℂ))‖ = 0 := by
      have := mul_le_mul_of_nonneg_right hsm (norm_nonneg ((y - l) - (z - (l : ℂ))))
      nlinarith [norm_nonneg ((y - l) - (z - (l : ℂ)))]
    have := norm_eq_zero.1 h6
    linear_combination this
  · intro y hy
    have hy' := hin y hy
    obtain ⟨x1, x2, x3, x4⟩ := L.xout_diffAt n1 (hb _ hy')
    obtain ⟨b1, b2⟩ := L.prop_18_4a' h hy'
    set w := y - (l : ℂ)
    set x := c.xout l (c.Bi l w) 0
    set D := deriv (c.bx l 0) x
    -- the derivative of `Ψ`
    have h1 : HasDerivAt (fun y => c.P l (c.Bi l (y - l))) (c.e l 0 * (D⁻¹ * deriv (c.Bi l) w)) y := by
      have a1 : HasDerivAt (fun y : ℂ => y - (l : ℂ)) 1 y := (hasDerivAt_id y).sub_const _
      have a2 : HasDerivAt (fun y => c.Bi l (y - l)) (deriv (c.Bi l) w * 1) y :=
        HasDerivAt.comp (h₂ := c.Bi l) (h := fun y : ℂ => y - (l : ℂ)) y b1.hasDerivAt a1
      have a3 : HasDerivAt (fun y => c.xout l (c.Bi l (y - l)) 0) (D⁻¹ * (deriv (c.Bi l) w * 1)) y :=
        HasDerivAt.comp (h₂ := fun y => c.xout l y 0) (h := fun y => c.Bi l (y - l)) y x3 a2
      have a4 := HasDerivAt.comp (h₂ := c.ch l 0) (h := fun y => c.xout l (c.Bi l (y - l)) 0) y (c.ch_deriv l 0 x) a3
      rw [mul_one] at a4; exact a4
    have h2 : deriv c.psi y = c.e l 0 * (D⁻¹ * deriv (c.Bi l) w) := by
      refine (h1.congr_of_eventuallyEq ?_).deriv
      filter_upwards [isOpen_ball.mem_nhds hy] with z hz
      rw [← hps _ (hin z hz), add_sub_cancel]
    -- the derivative of `b_l`
    have hs : ball (-1 / 2 : ℂ) (1 / 200) ⊆ ball (-1 / 2) (1 / 50) := ball_subset_ball (by norm_num)
    have hs2 : x ∈ Nn := mem_half (by rw [mem_ball, dist_eq_norm] at x1; linarith)
    have h3 : HasDerivAt (c.bx l 0) D x := (hE.bx_deriv hs2).differentiableAt.hasDerivAt
    have hnb : ∀ᶠ z in 𝓝 x, z ∈ ball (-1 / 2 : ℂ) (1 / 50) := isOpen_ball.mem_nhds (hs x1)
    have h4 : ‖D‖ ≤ 3 * π * l := h3.le_of_lip' (by positivity) (by
      filter_upwards [hnb] with z hz; exact (hE.bx_lips hl0 (v0 l) hz (hs x1)).2)
    have h5 : π * l ≤ ‖D‖ := by
      have t1 := h3.tendsto_slope.norm
      refine ge_of_tendsto t1 ?_
      filter_upwards [nhdsWithin_le_nhds hnb, self_mem_nhdsWithin] with z hz hzx
      have hne : 0 < ‖z - x‖ := norm_pos_iff.2 (sub_ne_zero.2 hzx)
      rw [slope_def_field, norm_div, le_div_iff₀ hne]
      exact (hE.bx_lips hl0 (v0 l) hz (hs x1)).1
    have h6 : ‖deriv (c.Bi l) w‖ ≤ 101 / 100 := by
      have := norm_le_norm_add_norm_sub' (deriv (c.Bi l) w) 1
      rw [norm_one] at this; linarith
    have h7 : 99 / 100 ≤ ‖deriv (c.Bi l) w‖ := by
      have := norm_sub_le (deriv (c.Bi l) w) (deriv (c.Bi l) w - 1)
      rw [sub_sub_cancel, norm_one] at this; linarith
    have hpi := Real.pi_gt_three
    have hD0 : 0 < ‖D‖ := norm_pos_iff.2 x4
    have hen := norm_pos_iff.2 he
    rw [h2, norm_mul, norm_mul, norm_inv]
    constructor
    · rw [div_le_iff₀ (by positivity)]
      have : 1 ≤ ‖D‖⁻¹ * ‖deriv (c.Bi l) w‖ * (4 * π * l) := by
        rw [inv_mul_eq_div, div_mul_eq_mul_div, one_le_div hD0]
        have : 99 / 100 * (4 * π * l) ≤ ‖deriv (c.Bi l) w‖ * (4 * π * l) :=
          mul_le_mul_of_nonneg_right h7 (by positivity)
        have : 0 < π * l := by positivity
        linarith
      calc ‖c.e l 0‖ = ‖c.e l 0‖ * 1 := (mul_one _).symm
        _ ≤ ‖c.e l 0‖ * (‖D‖⁻¹ * ‖deriv (c.Bi l) w‖ * (4 * π * l)) := mul_le_mul_of_nonneg_left this hen.le
        _ = _ := by ring
    · rw [div_eq_mul_inv]
      refine mul_le_mul_of_nonneg_left ?_ hen.le
      rw [inv_mul_eq_div, ← one_div, div_le_div_iff₀ hD0 hl0]
      nlinarith

/-- **Proposition 18.4(d)**: `Ψ(l+y) → α` as `l → ∞`, uniformly in `|y| < c'₂ l`. -/
theorem prop_18_4d {α : ℂ} (hu : Tendsto (fun j => c.u j 0) atTop (𝓝 α)) (he : Tendsto (fun j => c.e j 0) atTop (𝓝 0))
    {ε : ℝ} (hε : 0 < ε) : ∃ l₀ : ℕ, ∀ l ≥ l₀, ∀ y ∈ ball (l : ℂ) (l / 2000), ‖c.psi y - α‖ < ε := by
  obtain ⟨l₁, -, h1⟩ := exists_big C j₀ 0
  have h2 := (Metric.tendsto_atTop.1 hu) (ε / 2) (half_pos hε)
  have h3 := (Metric.tendsto_atTop.1 he) (ε / 2) (half_pos hε)
  obtain ⟨l₂, h2⟩ := h2
  obtain ⟨l₃, h3⟩ := h3
  refine ⟨max l₁ (max l₂ l₃), fun l hl y hy => ?_⟩
  simp only [ge_iff_le, max_le_iff] at hl
  have hb := h1.mono hl.1
  rw [mem_ball, dist_eq_norm] at hy
  obtain ⟨n1, n2, -⟩ := L.big_num hb
  obtain ⟨-, ⟨x, h4, h5, -⟩, -⟩ := L.prop_18_4a hb (y := y - l) (by linarith)
  rw [add_sub_cancel] at h4
  have h6 := h2 l hl.2.1
  have h7 := h3 l hl.2.2
  rw [dist_eq_norm] at h6 h7
  rw [sub_zero] at h7
  have hx1 : ‖x‖ ≤ 1 := by
    have := norm_le_norm_add_norm_sub' x (-1 / 2)
    have e : ‖(-1 / 2 : ℂ)‖ = 1 / 2 := by norm_num
    linarith
  have e : c.psi y - α = (c.u l 0 - α) + c.e l 0 * x := by rw [h4, Comp.ch]; ring
  rw [e]
  refine (norm_add_le _ _).trans_lt ?_
  rw [norm_mul]
  have := mul_le_mul_of_nonneg_left hx1 (norm_nonneg (c.e l 0))
  linarith

end Loc
end Two
end MLC
