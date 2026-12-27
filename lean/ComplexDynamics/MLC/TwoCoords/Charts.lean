/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.TwoCoords.Orbit

@[expose] public section

/-! # TwoCoords, Charts

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real UpperHalfPlane

namespace MLC
open Two

/-- The attracting Fatou coordinate `ϕ(z) = lim A_j(F_*^j(z))` of Proposition 18.2(a). -/
noncomputable def Passage.Comp.phi (c : Passage.Comp) (z : ℂ) : ℂ :=
  limUnder atTop fun j => c.A j 0 ((c.F 0)^[j] z)

namespace Two
open MLC.Passage

lemma tanh_lt_iff {x y : ℝ} : Real.tanh x < Real.tanh y ↔ x < y := by
  have := Real.artanh_lt_artanh_iff (x := Real.tanh x) (y := Real.tanh y)
    ⟨Real.neg_one_lt_tanh x, Real.tanh_lt_one x⟩ ⟨Real.neg_one_lt_tanh y, Real.tanh_lt_one y⟩
  rw [Real.artanh_tanh, Real.artanh_tanh] at this
  exact this.symm

namespace Loc
variable {R : Root} {c : Comp} {C : ℝ} {j₀ : ℕ} (L : Loc R c C j₀)
include L

lemma est {j : ℕ} (hj : j₀ ≤ j) : Est c j 0 (1 / 400) := L.base.est j hj
lemma he {j : ℕ} (hj : j₀ ≤ j) : c.e j 0 ≠ 0 := (L.est hj).he
lemma mapsD : MapsTo R.F (R.D 0) (R.D 0) := fun _ hx => L.surj ▸ mem_image_of_mem _ hx
omit L in
lemma v0 (j : ℕ) : ‖(j : ℂ) * 0‖ ≤ 2 * cw := by simp [cw_pos.le]

lemma orbit_conj {Φ : ℂ → ℂ} (hc : ∀ ζ ∈ Hp, R.F (Φ ζ) = Φ (gm ζ)) {ζ : ℂ} (hζ : ζ ∈ Hp) (j : ℕ) :
    gm^[j] ζ ∈ Hp ∧ R.F^[j] (Φ ζ) = Φ (gm^[j] ζ) := by
  have _ := L.one
  induction j with
  | zero => exact ⟨hζ, rfl⟩
  | succ j ih =>
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih.2, hc _ ih.1]
    exact ⟨(gm_mem ih.1).1, rfl⟩

/-- Positions of the forward orbits of a hyperbolic ball about `0`. -/
lemma orbit_pos {Φ : ℂ → ℂ} (hΦ : Conf Φ (R.D 0)) (hI : Φ I = 0) (hc : ∀ ζ ∈ Hp, R.F (Φ ζ) = Φ (gm ζ))
    {W : ℝ} (hW : 0 < W) {j : ℕ} (hj : j₀ ≤ j) (hWj : 2 * W ≤ 1 + 2 * (j : ℝ)) {ζ : ℂ} (hζ : ζ ∈ Hp)
    {y : ℝ} (hy : 0 < y) (hy1 : gm^[j] I = y * I) (hy2 : 1 + 2 * (j : ℝ) ≤ y ^ 2)
    (hyW : ‖gm^[j] ζ - y * I‖ ≤ W / y) :
    ∃ x, R.F^[j] (Φ ζ) = c.ch j 0 x ∧ ‖x‖ ≤ 8 * W / j := by
  have hj0 := L.base.pos0 hj
  have he := norm_pos_iff.2 (L.he hj)
  obtain ⟨-, h1⟩ := L.orbit_conj hc hζ j
  have h2 := (L.orbit_conj hc I_mem j).2
  rw [hI, ← L.u_eq, hy1] at h2
  have hsub : ball ((y : ℂ) * I) y ⊆ Hp := fun w hw => by
    rw [mem_ball, dist_eq_norm] at hw
    have h3 := (abs_im_le_norm (w - y * I)).trans_lt hw
    have h4 : (w - y * I).im = w.im - y := by simp
    rw [h4, abs_lt] at h3
    change 0 < w.im; linarith [h3.1]
  obtain ⟨k1, k2⟩ := koebe_disk hy (hΦ.diff.mono hsub) (hΦ.inj.mono hsub)
  rw [← h2] at k1 k2
  have k3 : y * ‖deriv Φ (y * I)‖ / 4 ≤ ‖c.e j 0‖ := by
    by_contra hlt
    push Not at hlt
    obtain ⟨D', hD', -, hD2⟩ := L.other
    have h5 : c.ch j 0 (-1) ∈ D' := hD2 j hj _ (by norm_num)
    have h6 : c.ch j 0 (-1) ∈ R.D 0 := by
      obtain ⟨w, hw, hw'⟩ := k1 (show c.ch j 0 (-1) ∈ _ by
        rw [mem_ball, dist_eq_norm, Comp.ch]; simpa using hlt)
      rw [← hw']; exact hΦ.mem (hsub hw)
    exact disjoint_left.1 hD' h6 h5
  set t := W / (1 + 2 * (j : ℝ)) with ht
  have hp : 0 < 1 + 2 * (j : ℝ) := by positivity
  have ht0 : 0 < t := by positivity
  have ht1 : t ≤ 1 / 2 := by rw [ht, div_le_iff₀ hp]; linarith
  have k4 := k2 t (by linarith) (gm^[j] ζ) (hyW.trans (by
    rw [div_le_iff₀ hy, ht]
    have : W / (1 + 2 * (j : ℝ)) * y * y = W * (y ^ 2 / (1 + 2 * j)) := by ring
    rw [this]
    have h3 : 1 ≤ y ^ 2 / (1 + 2 * (j : ℝ)) := by rwa [le_div_iff₀ hp, one_mul]
    nlinarith))
  rw [← h1] at k4
  refine ⟨(R.F^[j] (Φ ζ) - c.u j 0) / c.e j 0, ((L.est hj).ch_pos _).symm, ?_⟩
  rw [norm_div, div_le_iff₀ he]
  refine k4.trans ?_
  have h5 : 1 / 4 ≤ (1 - t) ^ 2 := by nlinarith
  have h6 : t ≤ W / (2 * j) := by rw [ht]; gcongr; linarith
  have hd : 0 ≤ y * ‖deriv Φ (y * I)‖ := by positivity
  have h7 : y * ‖deriv Φ (y * I)‖ ≤ 4 * ‖c.e j 0‖ := by linarith
  calc _ ≤ (4 * ‖c.e j 0‖) * t / (1 / 4) :=
        div_le_div₀ (by positivity) (mul_le_mul_of_nonneg_right h7 ht0.le) (by norm_num) h5
    _ = 16 * ‖c.e j 0‖ * t := by ring
    _ ≤ 16 * ‖c.e j 0‖ * (W / (2 * j)) := by gcongr
    _ = _ := by field_simp; ring

lemma A_diffAt {j : ℕ} (hj : j₀ ≤ j) {x : ℂ} (hx : x ∈ Nn) : DifferentiableAt ℂ (c.A j 0) (c.ch j 0 x) := by
  have h := L.est hj
  have h1 : c.A j 0 = fun P => c.Ax j 0 ((P - c.u j 0) / c.e j 0) := by
    funext P; rw [Comp.Ax, h.ch_pos]
  have h2 : DifferentiableAt ℂ (c.Ax j 0) ((c.ch j 0 x - c.u j 0) / c.e j 0) := by
    rw [h.pos_ch]; exact (h.Ax_deriv hx).differentiableAt
  generalize c.ch j 0 x = P at h2 ⊢
  rw [h1]
  generalize c.Ax j 0 = G at h2 ⊢
  generalize c.u j 0 = u at h2 ⊢
  generalize c.e j 0 = e at h2 ⊢
  exact DifferentiableAt.comp (g := G) (f := fun P => (P - u) / e) P h2 (by fun_prop)

omit L in
lemma F_diff : Differentiable ℂ R.F := it_diff _ _

end Loc

/-- **Proposition 18.2(a)**, uniform part: on the hyperbolic ball of radius `b` about `0` the limit exists, uniformly,
and `|ϕ| ≤ Cb`. The position of `F_*^j(z)` at the turn `j` is at most `Cb/j`. The constants do not depend on the
component. -/
theorem ball_18_2 (C : ℝ) (j₀ : ℕ) (b : ℝ) : ∃ Cb : ℝ, ∃ J : ℕ, 0 < Cb ∧ j₀ ≤ J ∧ ∀ (R : Root) (c : Comp),
    Loc R c C j₀ → ∀ Φ, Conf Φ (R.D 0) → Φ I = 0 → (∀ ζ ∈ Hp, R.F (Φ ζ) = Φ (gm ζ)) →
    ∀ ζ : ℍ, dist ζ UpperHalfPlane.I ≤ b →
      (∀ j, J ≤ j → ∃ x, R.F^[j] (Φ ζ) = c.ch j 0 x ∧ ‖x‖ ≤ Cb / j ∧ ‖x‖ < 1 / 200) ∧
      Tendsto (fun j => c.A j 0 (R.F^[j] (Φ ζ))) atTop (𝓝 (c.phi (Φ ζ))) ∧
      (∀ j, J ≤ j → ‖c.phi (Φ ζ) - c.A j 0 (R.F^[j] (Φ ζ))‖ ≤ Cb / j) ∧ ‖c.phi (Φ ζ)‖ ≤ Cb := by
  obtain ⟨W, hW, h1⟩ := g_orbit b
  obtain ⟨J, hJ⟩ := exists_nat_gt (1600 * W)
  refine ⟨100 * W + 2 * |C|, max j₀ (J + 1), by positivity, le_max_left _ _, fun R c L Φ hΦ hI hc ζ hζ => ?_⟩
  have hC := L.base.C_pos
  rw [abs_of_pos hC]
  have p1 : ∀ j, max j₀ (J + 1) ≤ j → ∃ x, R.F^[j] (Φ ζ) = c.ch j 0 x ∧ ‖x‖ ≤ 8 * W / j ∧ ‖x‖ < 1 / 200 := by
    intro j hj
    have hj1 : j₀ ≤ j := (le_max_left _ _).trans hj
    have hj2 : (J : ℝ) ≤ j := by exact_mod_cast (Nat.le_succ J).trans ((le_max_right _ _).trans hj)
    have hj0 := L.base.pos0 hj1
    obtain ⟨-, y, hy, a1, a2, a3⟩ := h1 ζ hζ j
    obtain ⟨x, h2, h3⟩ := L.orbit_pos hΦ hI hc hW hj1 (by linarith) (coe_mem ζ) hy a1 a2 a3
    refine ⟨x, h2, h3, h3.trans_lt ?_⟩
    rw [div_lt_iff₀ hj0]; linarith
  have p2 : ∀ j, max j₀ (J + 1) ≤ j → ‖c.A (j + 1) 0 (R.F^[j + 1] (Φ ζ)) - c.A j 0 (R.F^[j] (Φ ζ))‖ ≤ C / j ^ 2 := by
    intro j hj
    obtain ⟨x, h2, -, h4⟩ := p1 j hj
    have := L.base.inn j ((le_max_left _ _).trans hj) x (by rwa [mem_ball_zero_iff])
    rwa [L.F_eq, Comp.Ax, ← h2, ← Function.iterate_succ_apply' (f := R.F)] at this
  obtain ⟨-, l, hl, hl2⟩ := tail_sum (a := fun j => c.A j 0 (R.F^[j] (Φ ζ))) ((Nat.le_add_left 1 J).trans (le_max_right _ _))
    hC.le p2
  have hphi : c.phi (Φ ζ) = l := by rw [Comp.phi, L.F_eq]; exact hl.limUnder_eq
  rw [hphi]
  have hbd : ∀ j, max j₀ (J + 1) ≤ j → ‖c.A j 0 (R.F^[j] (Φ ζ))‖ ≤ 100 * W := by
    intro j hj
    obtain ⟨x, h2, h3, h4⟩ := p1 j hj
    have hj1 : j₀ ≤ j := (le_max_left _ _).trans hj
    have hj0 := L.base.pos0 hj1
    have := ((L.est hj1).Ax_lips hj0 (Loc.v0 j) (x := x) (y := 0) (by rw [mem_ball_zero_iff]; linarith)
      (mem_ball_self (by norm_num))).2
    rw [Est.Ax_zero, sub_zero, sub_zero, Comp.Ax, ← h2] at this
    refine this.trans ?_
    calc _ ≤ 3 * π * j * (8 * W / j) := by gcongr
      _ = 24 * π * W := by field_simp; ring
      _ ≤ _ := by nlinarith [Real.pi_lt_d2]
  refine ⟨fun j hj => ?_, hl, fun j hj => ?_, ?_⟩
  · obtain ⟨x, h2, h3, h4⟩ := p1 j hj
    exact ⟨x, h2, h3.trans (by gcongr; linarith), h4⟩
  · exact (hl2 j hj).trans (by gcongr; linarith)
  · refine (le_of_tendsto hl.norm (eventually_atTop.2 ⟨_, hbd⟩)).trans (by linarith)

namespace Loc
variable {R : Root} {c : Comp} {C : ℝ} {j₀ : ℕ} (L : Loc R c C j₀)
include L

/-- **Proposition 18.2(a)**: the limit exists on `D₀`, locally uniformly, `ϕ` is holomorphic, `ϕ ∘ F_* = ϕ + 1` and
`ϕ(0) = 0`, so `ϕ(u_j) = j`. (The bound on the hyperbolic balls is `ball_18_2`.) -/
theorem prop_18_2a :
    (∀ z ∈ R.D 0, Tendsto (fun j => c.A j 0 (R.F^[j] z)) atTop (𝓝 (c.phi z))) ∧
    TendstoLocallyUniformlyOn (fun j z => c.A j 0 (R.F^[j] z)) c.phi atTop (R.D 0) ∧
    DifferentiableOn ℂ c.phi (R.D 0) ∧ (∀ z ∈ R.D 0, c.phi (R.F z) = c.phi z + 1) ∧ c.phi 0 = 0 ∧
    ∀ j, c.phi (R.F^[j] 0) = j := by
  obtain ⟨Φ, hΦ, hI, hc⟩ := L.conj
  -- a ball about `0` around every point
  have cover : ∀ z ∈ R.D 0, ∃ Cb : ℝ, ∃ J : ℕ, ∃ U : Set ℂ, j₀ ≤ J ∧ IsOpen U ∧ U ⊆ R.D 0 ∧ z ∈ U ∧ ∀ w ∈ U,
      (∀ j, J ≤ j → ∃ x, R.F^[j] w = c.ch j 0 x ∧ ‖x‖ < 1 / 200) ∧
      Tendsto (fun j => c.A j 0 (R.F^[j] w)) atTop (𝓝 (c.phi w)) ∧
      ∀ j, J ≤ j → ‖c.phi w - c.A j 0 (R.F^[j] w)‖ ≤ Cb / j := by
    intro z hz
    set ζ : ℍ := ⟨Conf.inv Φ z, hΦ.inv_mem hz⟩
    obtain ⟨Cb, J, hCb, hJ, h⟩ := ball_18_2 C j₀ (dist ζ UpperHalfPlane.I + 1)
    set T : Set ℂ := {w ∈ Hp | ‖chi w‖ < Real.tanh ((dist ζ UpperHalfPlane.I + 1) / 2)} with hT
    have hTo : IsOpen T := by
      have := chi_diff.continuousOn.isOpen_inter_preimage isOpen_Hp
        (isOpen_ball (x := (0 : ℂ)) (ε := Real.tanh ((dist ζ UpperHalfPlane.I + 1) / 2)))
      convert this using 1
      ext w; simp [hT]
    have hUo : IsOpen (Φ '' T) := by
      rw [isOpen_iff_mem_nhds]
      rintro _ ⟨w, hw, rfl⟩
      have h1 := Koebe.deriv_ne_zero_of_injOn isOpen_Hp hΦ.diff hΦ.inj hw.1
      have h2 := (hΦ.diff.analyticOnNhd isOpen_Hp w hw.1).hasStrictDerivAt.map_nhds_eq h1
      rw [← h2]; exact image_mem_map (hTo.mem_nhds hw)
    refine ⟨Cb, J, Φ '' T, hJ, hUo, ?_, ⟨ζ, ⟨coe_mem ζ, ?_⟩, hΦ.map_inv hz⟩, ?_⟩
    · rintro _ ⟨w, hw, rfl⟩; exact hΦ.mem hw.1
    · rw [chi_norm]
      exact tanh_lt_iff.2 (by linarith)
    · rintro _ ⟨w, ⟨hw, hw2⟩, rfl⟩
      have h3 := h R c L Φ hΦ hI hc ⟨w, hw⟩ (by
        have := chi_norm ⟨w, hw⟩
        rw [show ((⟨w, hw⟩ : ℍ) : ℂ) = w from rfl] at this
        rw [this, tanh_lt_iff] at hw2
        linarith)
      exact ⟨fun j hj => (h3.1 j hj).imp fun x hx => ⟨hx.1, hx.2.2⟩, h3.2.1, h3.2.2.1⟩
  have lim : ∀ z ∈ R.D 0, Tendsto (fun j => c.A j 0 (R.F^[j] z)) atTop (𝓝 (c.phi z)) := fun z hz => by
    obtain ⟨Cb, J, U, -, -, -, hzU, h⟩ := cover z hz
    exact (h z hzU).2.1
  have unif : TendstoLocallyUniformlyOn (fun j z => c.A j 0 (R.F^[j] z)) c.phi atTop (R.D 0) := by
    rw [Metric.tendstoLocallyUniformlyOn_iff]
    intro ε hε z hz
    obtain ⟨Cb, J, U, -, hUo, -, hzU, h⟩ := cover z hz
    refine ⟨U, mem_nhdsWithin_of_mem_nhds (hUo.mem_nhds hzU), ?_⟩
    have t1 : Tendsto (fun j : ℕ => Cb / (j : ℝ)) atTop (𝓝 0) := tendsto_const_div_atTop_nhds_zero_nat Cb
    filter_upwards [eventually_ge_atTop J, t1.eventually (gt_mem_nhds hε)] with j hj hj2 w hw
    rw [dist_eq_norm]; exact ((h w hw).2.2 j hj).trans_lt hj2
  have hdiff : DifferentiableOn ℂ c.phi (R.D 0) := by
    intro z hz
    obtain ⟨Cb, J, U, hJ, hUo, hUD, hzU, h⟩ := cover z hz
    have h1 : DifferentiableOn ℂ c.phi U := by
      refine (unif.mono hUD).differentiableOn ?_ hUo
      filter_upwards [eventually_ge_atTop J] with j hj w hw
      obtain ⟨x, hx, hx2⟩ := (h w hw).1 j hj
      have h2 : DifferentiableAt ℂ (c.A j 0) (R.F^[j] w) := by
        rw [hx]; exact L.A_diffAt (hJ.trans hj) (mem_zero (by linarith))
      exact (h2.comp w (((Loc.F_diff (R := R)).iterate j) w)).differentiableWithinAt
    exact (h1.differentiableAt (hUo.mem_nhds hzU)).differentiableWithinAt
  have hadd : ∀ z ∈ R.D 0, c.phi (R.F z) = c.phi z + 1 := by
    intro z hz
    obtain ⟨Cb, J, U, hJ, -, -, hzU, h⟩ := cover _ (L.mapsD hz)
    have t1 := lim _ (L.mapsD hz)
    have t2 := ((lim z hz).comp (tendsto_add_atTop_nat 1)).add_const 1
    refine tendsto_nhds_unique t1 (t2.congr_dist ?_)
    have t3 : Tendsto (fun j : ℕ => C / (j : ℝ) ^ 2) atTop (𝓝 0) :=
      tendsto_const_nhds.div_atTop ((tendsto_pow_atTop two_ne_zero).comp tendsto_natCast_atTop_atTop)
    refine squeeze_zero' (Eventually.of_forall fun _ => dist_nonneg) ?_ t3
    filter_upwards [eventually_ge_atTop J] with j hj
    obtain ⟨x, hx, hx2⟩ := (h _ hzU).1 j hj
    have h1 := L.base.shift j (hJ.trans hj) x (Or.inl (by linarith))
    rw [← hx] at h1
    rw [dist_comm, dist_eq_norm]
    simp only [Function.comp, Function.iterate_succ_apply]
    convert h1 using 2; ring
  have h0 : c.phi 0 = 0 := by
    refine tendsto_nhds_unique (lim 0 L.zero_mem) (tendsto_const_nhds.congr fun j => ?_)
    rw [← L.u_eq, ← Est.ch_zero, ← Comp.Ax, Est.Ax_zero]
  refine ⟨lim, unif, hdiff, hadd, h0, fun j => ?_⟩
  induction j with
  | zero => simpa using h0
  | succ j ih =>
    rw [Function.iterate_succ_apply', hadd _ (L.mapsD.iterate j L.zero_mem), ih]; push_cast; ring

lemma phi_iter {z : ℂ} (hz : z ∈ R.D 0) (j : ℕ) : c.phi (R.F^[j] z) = c.phi z + j := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [Function.iterate_succ_apply', L.prop_18_2a.2.2.2.1 _ (L.mapsD.iterate j hz), ih]; push_cast; ring

/-- **Proposition 18.2(b)**, (18.1): on the whole disk `|x| < 1/200` of the chart at the turn `j`,
`|ϕ(P) - j - A_j(P)| ≤ 2C/j`. The condition `|A_j(P)| ≤ c'_ω j/4` of the paper is not needed. -/
theorem prop_18_2b {j : ℕ} (hj : j₀ ≤ j) {x : ℂ} (hx : ‖x‖ < 1 / 200) :
    ‖c.phi (c.ch j 0 x) - j - c.A j 0 (c.ch j 0 x)‖ ≤ 2 * C / j := by
  -- `P = F^j(P₀)` with `P₀` in `D₀`
  have hP : c.ch j 0 x ∈ R.D 0 := L.disk j hj x (by linarith)
  have hs : ∀ m : ℕ, R.F^[m] '' R.D 0 = R.D 0 := fun m => by
    induction m with
    | zero => simp
    | succ m ih => rw [Function.iterate_succ, image_comp, L.surj, ih]
  obtain ⟨P₀, hP₀, hP₁⟩ := (hs j).symm ▸ hP
  have h1 : c.phi (c.ch j 0 x) - j = c.phi P₀ := by rw [← hP₁, L.phi_iter hP₀]; ring
  set a : ℕ → ℂ := fun m => c.A m 0 (R.F^[m] P₀) with ha
  have h2 : ∀ m, j ≤ m → ‖a (m + 1) - a m‖ ≤ C / m ^ 2 := by
    intro m hm
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hm
    obtain ⟨y, h3, h4, -⟩ := L.base.iter hj (Or.inl rfl) (x := x) (by rw [sub_zero]; linarith) d
    rw [L.F_eq, ← hP₁, ← Function.iterate_add_apply, add_comm d j] at h3
    rw [sub_zero, sub_zero] at h4
    have := L.base.inn (j + d) (by omega) y (by rw [mem_ball_zero_iff]; linarith)
    rwa [L.F_eq, Comp.Ax, ← h3, ← Function.iterate_succ_apply' (f := R.F)] at this
  obtain ⟨-, l, hl, hl2⟩ := tail_sum (L.one.trans hj) L.base.C_pos.le h2
  have h3 : c.phi P₀ = l := tendsto_nhds_unique (L.prop_18_2a.1 P₀ hP₀) hl
  have := hl2 j le_rfl
  rw [h1, h3]
  simpa only [ha, hP₁] using this

end Loc

end Two
end MLC
