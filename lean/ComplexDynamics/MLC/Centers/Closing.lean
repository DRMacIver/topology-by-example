/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Centers.Limit

@[expose] public section

/-! # Centers, Closing

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

/-! ## The coordinate `v(x_s)` for `s > 0` -/

section
variable {ψp ψ ap a : ℂ → ℂ} {nm k : ℕ} {ξ : ℂ} {Bp B : ℂ → ℕ → ℂ → ℂ}

/-- "Its coordinate `v(x_s)` is real, of period `l` under `g_s`, and is not `0` or `∞`." -/
lemma coord_pos (hB : Charts ψ (k * nm) a B) (hn : 0 < k * nm) {s : ℝ} (h0 : 0 < s) (h1 : s < 1) {x : ℂ} {m : ℕ} (hm : 0 < m)
    (hx : x ∈ frontier (basin (ψ (rs s)) 0)) (hf : (f (ψ (rs s)))^[m * (k * nm)] x = x) (hne : (f (ψ (rs s)))^[k * nm] x ≠ x) :
    ∃ v : ℂ, v.im = 0 ∧ (∀ i, (Gs ξ k s)^[i] v ≠ 0) ∧ (Gs ξ k s)^[m] v = v ∧ Phs Bp B ξ s v = x := by
  obtain ⟨hr0, hr1⟩ := rs_mem h0 h1
  have e2 := (rs_unit h0 h1).2
  have hJ : JordanChart (B (rs s) 0) := hB.chart _ (by rw [e2]; exact hr0) (by rw [e2]; exact hr1) 0 hn
  obtain ⟨u, hu, rfl⟩ := bdry_coord hJ (hB.img _ (by rw [e2]; exact hr0) (by rw [e2]; exact hr1) 0 hn) hx
  have hU : ∀ i, ‖(Qr (rs s))^[i] u‖ = 1 := fun i => by
    induction i with
    | zero => exact hu
    | succ i ih => rw [Function.iterate_succ_apply']; exact norm_Qr_one hr1 hr0.le ih
  have hit : ∀ i, (f (ψ (rs s)))^[i * (k * nm)] (B (rs s) 0 u) = B (rs s) 0 ((Qr (rs s))^[i] u) := fun i => by
    induction i with
    | zero => simp
    | succ i ih => rw [Nat.succ_mul, Nat.add_comm, Function.iterate_add_apply, ih, ret_pos hB hn h0 h1 (hU i).le, Function.iterate_succ_apply']
  have hmem : ∀ i, (Qr (rs s))^[i] u ∈ closedBall (0 : ℂ) 1 := fun i => mem_closedBall_zero_iff.2 (hU i).le
  have hper : (Qr (rs s))^[m] u = u := hJ.inj (hmem m) (hmem 0) (by rw [← hit, hf])
  have hr1' : (1 : ℂ) + rs s ≠ 0 := by exact_mod_cast (show (1 + rs s : ℝ) ≠ 0 by linarith)
  have hr2' : (1 : ℂ) - rs s ≠ 0 := by exact_mod_cast (show (1 - rs s : ℝ) ≠ 0 by linarith)
  have q1 : Qr (rs s) (-1) = -1 := by
    rw [Qr, show (1 : ℂ) - rs s * -1 = 1 + rs s by ring, show (-1 : ℂ) * (rs s - -1) = -(1 + rs s) by ring, neg_div, div_self hr1']
  have q2 : Qr (rs s) 1 = -1 := by
    rw [Qr, show (1 : ℂ) - rs s * 1 = 1 - rs s by ring, show (1 : ℂ) * (rs s - 1) = -(1 - rs s) by ring, neg_div, div_self hr2']
  have hn1 : ∀ i, (Qr (rs s))^[i] u ≠ -1 := fun i hi => by
    have h2 : (Qr (rs s))^[m * (i + 1)] u = u := by rw [Function.iterate_mul]; exact Function.iterate_fixed hper _
    have h3 : (Qr (rs s))^[m * (i + 1)] u = -1 := by
      have : i ≤ m * (i + 1) := by nlinarith
      rw [← Nat.sub_add_cancel this, Function.iterate_add_apply, hi]; exact Function.iterate_fixed q1 _
    rw [h2] at h3
    apply hne
    rw [ret_pos hB hn h0 h1 hu.le, h3, q1]
  have hp1 : ∀ i, (Qr (rs s))^[i] u ≠ 1 := fun i hi => hn1 (i + 1) (by rw [Function.iterate_succ_apply', hi, q2])
  have h1b : ∀ i, 1 + (Qr (rs s))^[i] u ≠ 0 := fun i h => hn1 i (by linear_combination h)
  have him : ∀ i, (vt s ((Qr (rs s))^[i] u)).im = 0 := fun i => by rw [vt_im h0 (h1b i), hU]; simp
  have hs' : (s : ℂ) ≠ 0 := by exact_mod_cast h0.ne'
  have hv0 : ∀ i, vt s ((Qr (rs s))^[i] u) ≠ 0 := fun i => by
    rw [vt]; exact div_ne_zero (mul_ne_zero I_ne_zero (sub_ne_zero.2 (hp1 i).symm)) (mul_ne_zero hs' (h1b i))
  have hG : ∀ i, (Gs ξ k s)^[i] (vt s u) = vt s ((Qr (rs s))^[i] u) := fun i => by
    induction i with
    | zero => rfl
    | succ i ih =>
      rw [Function.iterate_succ_apply', ih, Function.iterate_succ_apply', Gs, ite_eq_right (not_lt.2 h0.le)]
      have h4 : 0 ≤ (gg (vt s ((Qr (rs s))^[i] u)) / (1 + (s : ℂ) ^ 2)).im := by rw [ofReal_inv_im, gg_im, him]; simp
      have h5 : vt s ((Qr (rs s))^[i] u) + Complex.I * s ≠ 0 := fun h => by
        have := congrArg im h; rw [add_im, him] at this; simp at this; linarith
      have h6 := Qr_bt h0 (hv0 i) (den_ne h0.le (him i).ge) h5
      rw [bt_vt h0.ne' (h1b i)] at h6
      rw [h6, vt_bt h0.ne' (den_ne h0.le h4)]
  refine ⟨vt s u, him 0, fun i => by rw [hG]; exact hv0 i, by rw [hG, hper], ?_⟩
  have him0 : 0 ≤ (vt s u).im := (him 0).ge
  have h1b0 : 1 + u ≠ 0 := h1b 0
  rw [Phs_pos h0 him0, bt_vt h0.ne' h1b0]

/-! ## `Φ_s` for all `|s| < 1`, with `Φ₀` at `s = 0` -/

/-- `Φ_s`, also for `s = 0` -/
noncomputable def Ph0 (Bp B : ℂ → ℕ → ℂ → ℂ) (ξ : ℂ) (Φ₀ : ℂ → ℂ) (s : ℝ) : ℂ → ℂ := if s = 0 then Φ₀ else Phs Bp B ξ s

/-- the situation near the root -/
structure Root (ψp ψ : ℂ → ℂ) (nm k : ℕ) (ξ : ℂ) (Bp B : ℂ → ℕ → ℂ → ℂ) (Φ₀ : ℂ → ℂ) : Prop where
  hk : 2 ≤ k
  hξ : IsPrimitiveRoot ξ k
  hnm : 0 < nm
  bp : ∃ ap, Charts ψp nm ap Bp
  b : ∃ a, Charts ψ (k * nm) a B
  hc : ContinuousOn (cc ψp ψ ξ) (Icc (-1) 1)
  model : RootModel (cc ψp ψ ξ 0) (k * nm) Φ₀

namespace Root
variable {Φ₀ : ℂ → ℂ} (R : Root ψp ψ nm k ξ Bp B Φ₀)
include R

lemma norm_ξ : ‖ξ‖ = 1 := R.hξ.norm'_eq_one (by have := R.hk; omega)
lemma k_pos : 0 < k := by have := R.hk; omega

lemma lim : TendstoLocallyUniformlyOn (Phs Bp B ξ) Φ₀ (𝓝[≠] 0) {v | 0 < v.im} := by
  obtain ⟨ap, hBp⟩ := R.bp; obtain ⟨a, hB⟩ := R.b
  exact lemma_10_2_b R.hk R.hξ hBp hB R.hnm (R.hc 0 (by constructor <;> norm_num)) R.model

lemma hp {s : ℝ} (hs : |s| < 1) : HP (Ph0 Bp B ξ Φ₀ s) (basin (cc ψp ψ ξ s) 0) := by
  obtain ⟨ap, hBp⟩ := R.bp; obtain ⟨a, hB⟩ := R.b
  unfold Ph0
  split_ifs with h
  · rw [h]; exact R.model.hp
  · exact Phs_HP hBp hB R.hnm R.k_pos R.norm_ξ h hs

lemma conj {s : ℝ} (hs : |s| < 1) {v : ℂ} (hv : 0 < v.im) (l : ℕ) :
    (f (cc ψp ψ ξ s))^[l * (k * nm)] (Ph0 Bp B ξ Φ₀ s v) = Ph0 Bp B ξ Φ₀ s ((Gs ξ k s)^[l] v) ∧ 0 < ((Gs ξ k s)^[l] v).im := by
  obtain ⟨ap, hBp⟩ := R.bp; obtain ⟨a, hB⟩ := R.b
  unfold Ph0
  split_ifs with h
  · subst h
    induction l with
    | zero => simpa using hv
    | succ l ih =>
      have h1 := R.model.conj _ ih.2
      rw [Nat.succ_mul, Nat.add_comm, Function.iterate_add_apply, ih.1, Function.iterate_succ_apply', h1, Gs_zero]
      refine ⟨rfl, ?_⟩
      have h2 := ih.2
      rw [Gs_zero] at h2
      rw [gg_im]; positivity
  · exact conj_iter hBp hB R.hnm R.k_pos R.norm_ξ h hs hv l

lemma joint : ContinuousOn (fun p : ℝ × ℂ => Ph0 Bp B ξ Φ₀ p.1 p.2) (Ioo (-1) 1 ×ˢ {v | 0 < v.im}) := by
  obtain ⟨ap, hBp⟩ := R.bp; obtain ⟨a, hB⟩ := R.b
  rintro ⟨s₀, v₀⟩ ⟨hs₀, hv₀⟩
  by_cases h : s₀ = 0
  · subst h
    refine ContinuousAt.continuousWithinAt ?_
    rw [Metric.continuousAt_iff']
    intro ε hε
    obtain ⟨t, ht, h1⟩ := Metric.tendstoLocallyUniformlyOn_iff.1 R.lim (ε / 2) (by positivity) v₀ hv₀
    have ht' : t ∈ 𝓝 v₀ := by rwa [isOpen_H.nhdsWithin_eq hv₀] at ht
    have h2 : ContinuousAt Φ₀ v₀ := (R.model.hp.diff.differentiableAt (isOpen_H.mem_nhds hv₀)).continuousAt
    have h3 := Metric.continuousAt_iff'.1 h2 (ε / 2) (by positivity)
    have h4 : ∀ᶠ s : ℝ in 𝓝 0, s ≠ 0 → ∀ y ∈ t, dist (Φ₀ y) (Phs Bp B ξ s y) < ε / 2 := eventually_nhdsWithin_iff.1 h1
    rw [nhds_prod_eq]
    filter_upwards [h4.prod_mk (h3.and (show ∀ᶠ y in 𝓝 v₀, y ∈ t from ht'))] with p ⟨h5, h6, h7⟩
    have e0 : Ph0 Bp B ξ Φ₀ 0 v₀ = Φ₀ v₀ := by rw [Ph0, ite_eq_left rfl]
    simp only [e0]
    unfold Ph0
    split_ifs with h8
    · linarith
    · have := dist_triangle_left (Phs Bp B ξ p.1 p.2) (Φ₀ v₀) (Φ₀ p.2)
      linarith [h5 h8 p.2 h7]
  · have h1 := Phs_joint hBp hB R.norm_ξ (s₀, v₀) ⟨⟨h, abs_lt.2 hs₀⟩, show 0 ≤ v₀.im from le_of_lt hv₀⟩
    have h2 : ContinuousWithinAt (fun p : ℝ × ℂ => Phs Bp B ξ p.1 p.2) (Ioo (-1) 1 ×ˢ {v | 0 < v.im}) (s₀, v₀) := by
      refine h1.mono_of_mem_nhdsWithin ?_
      filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (continuousAt_fst.eventually (isOpen_ne.mem_nhds h))] with p hp h3
      exact ⟨⟨h3, abs_lt.2 hp.1⟩, show 0 ≤ p.2.im from le_of_lt hp.2⟩
    refine h2.congr_of_eventuallyEq ?_ (by simp only [Ph0, ite_eq_right h])
    filter_upwards [mem_nhdsWithin_of_mem_nhds (continuousAt_fst.eventually (isOpen_ne.mem_nhds h))] with p h3
    simp only [Ph0, ite_eq_right h3]

/-- for `s₀ ≠ 0` the continuity includes the boundary of the half-plane -/
lemma joint_ne {s₀ : ℝ} (hs₀ : |s₀| < 1) (h : s₀ ≠ 0) {v₀ : ℂ} (hv₀ : 0 ≤ v₀.im) :
    ContinuousWithinAt (fun p : ℝ × ℂ => Ph0 Bp B ξ Φ₀ p.1 p.2) (Ioo (-1) 1 ×ˢ {v | 0 ≤ v.im}) (s₀, v₀) := by
  obtain ⟨ap, hBp⟩ := R.bp; obtain ⟨a, hB⟩ := R.b
  have h2 : ContinuousWithinAt (fun p : ℝ × ℂ => Phs Bp B ξ p.1 p.2) (Ioo (-1) 1 ×ˢ {v | 0 ≤ v.im}) (s₀, v₀) := by
    refine (Phs_joint hBp hB R.norm_ξ (s₀, v₀) ⟨⟨h, hs₀⟩, hv₀⟩).mono_of_mem_nhdsWithin ?_
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (continuousAt_fst.eventually (isOpen_ne.mem_nhds h))] with p hp h3
    exact ⟨⟨h3, abs_lt.2 hp.1⟩, hp.2⟩
  refine h2.congr_of_eventuallyEq ?_ (by simp only [Ph0, ite_eq_right h])
  filter_upwards [mem_nhdsWithin_of_mem_nhds (continuousAt_fst.eventually (isOpen_ne.mem_nhds h))] with p h3
  simp only [Ph0, ite_eq_right h3]

/-- boundary points of the half-plane go to the boundary of the basin -/
lemma front {s : ℝ} (hs : |s| < 1) {v : ℂ} (hv : v.im = 0) : Ph0 Bp B ξ Φ₀ s v ∈ frontier (basin (cc ψp ψ ξ s) 0) := by
  have h := R.hp hs
  have h1 : v ∈ closure {w : ℂ | 0 < w.im} := by
    rw [closure_setOfPred_lt_im]; exact hv.ge
  refine ⟨?_, ?_⟩
  · rw [← h.img]
    have h2 : ContinuousWithinAt (Ph0 Bp B ξ Φ₀ s) {w : ℂ | 0 < w.im} v := (h.cont v hv.ge).mono fun w hw => show 0 ≤ w.im from le_of_lt hw
    exact h2.mem_closure_image h1
  · rw [(isOpen_basin _ _).interior_eq, ← h.img]
    rintro ⟨w, hw, he⟩
    have := h.inj (show 0 ≤ w.im from le_of_lt hw) (show 0 ≤ v.im from hv.ge) he
    rw [this] at hw; exact absurd hv (ne_of_gt hw)
end Root
end

end MLC.Centers
end

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

/-! ## Lemma 10.3 near the root -/

namespace Inv
variable {P h : ℝ → ℂ → ℂ} {v : ℂ} {M r δ : ℝ}

lemma fix_im (W : Inv P h v M r δ) (hv : v.im = 0) (hreal : ∀ s ∈ Ioo (-δ) δ, ∀ x : ℂ, x.im = 0 → (P s x).im = 0) {s : ℝ} (hs : s ∈ Ioo (-δ) δ) {z : ℂ}
    (hz : z ∈ closedBall v r) (hf : P s z = z) : z.im = 0 := by
  have h1 := W.im_eq hv hreal hs hz
  rw [hf, show z.im - M * z.im = -((M - 1) * z.im) by ring, abs_neg, abs_mul, abs_of_pos (by linarith [W.M_gt])] at h1
  have := W.M_gt
  have h2 := abs_nonneg z.im
  exact abs_eq_zero.1 (by nlinarith)

/-- the end point of the path is a continuous function of `s`, uniformly approached -/
lemma pw_unif (W : Inv P h v M r δ) {z : ℝ → ℂ} (hz : ∀ s ∈ Ioo (-δ) δ, z s ∈ closedBall v r ∧ h s (z s) = z s) : ∀ s₀ ∈ Ioo (-δ) δ, ∀ ε > 0, ∃ δ' > 0, ∃ T : ℝ,
    ∀ s ∈ Ioo (-δ) δ, |s - s₀| < δ' → ∀ τ, T ≤ τ → ‖pw h v r s τ - z s₀‖ < ε := by
  intro s₀ hs₀ ε hε
  obtain ⟨T, hT0, hT⟩ := W.pw_lim (show 0 < ε / 4 by positivity)
  have h1 : ContinuousWithinAt (fun s => pw h v r s T) (Ioo (-δ) δ) s₀ :=
    ContinuousWithinAt.comp (g := fun q : ℝ × ℝ => pw h v r q.1 q.2) (f := fun s : ℝ => (s, T)) (W.pw_cont (s₀, T) ⟨hs₀, hT0⟩) (by fun_prop) fun s hs => ⟨hs, hT0⟩
  obtain ⟨δ', hδ', h2⟩ := Metric.continuousWithinAt_iff.1 h1 (ε / 4) (by positivity)
  refine ⟨δ', hδ', T, fun s hs hd τ hτ => ?_⟩
  have h3 := hT s hs (z s) (hz s hs).1 (hz s hs).2 τ hτ
  have h4 := hT s hs (z s) (hz s hs).1 (hz s hs).2 T le_rfl
  have h5 := h2 hs hd
  have h6 := hT s₀ hs₀ (z s₀) (hz s₀ hs₀).1 (hz s₀ hs₀).2 T le_rfl
  rw [dist_eq_norm] at h5
  have e : pw h v r s τ - z s₀ = (pw h v r s τ - z s) - (pw h v r s T - z s) + (pw h v r s T - pw h v r s₀ T) + (pw h v r s₀ T - z s₀) := by ring
  rw [e]
  have h7 := norm_add_le ((pw h v r s τ - z s) - (pw h v r s T - z s) + (pw h v r s T - pw h v r s₀ T)) (pw h v r s₀ T - z s₀)
  have h8 := norm_add_le ((pw h v r s τ - z s) - (pw h v r s T - z s)) (pw h v r s T - pw h v r s₀ T)
  have h9 := norm_sub_le (pw h v r s τ - z s) (pw h v r s T - z s)
  linarith
end Inv

section
variable {ψp ψ : ℂ → ℂ} {nm k : ℕ} {ξ : ℂ} {Bp B : ℂ → ℕ → ℂ → ℂ} {Φ₀ : ℂ → ℂ}

namespace Root

/-- **Lemma 10.3** for one neighborhood of `v_*`: the paths `ϖ_s`, and `x_s = Φ_s(v_s)` for small `|s|`. -/
theorem local_paths (R : Root ψp ψ nm k ξ Bp B Φ₀) (hcyc : ∀ (x : ℂ) (l : ℕ), 0 < l → (f (cc ψp ψ ξ 0))^[l] x = x → 1 < ‖deriv (f (cc ψp ψ ξ 0))^[l] x‖ ∨
      (f (cc ψp ψ ξ 0))^[k * nm] x = x) {m : ℕ} (hm : 0 < m) {x : ℝ → ℂ} (hxc : ContinuousOn x (Icc (-1) 1))
    (hx : ∀ s ∈ Icc (-1 : ℝ) 1, (f (cc ψp ψ ξ s))^[m * (k * nm)] (x s) = x s) (𝒰 : Ultrafilter ℝ) (h𝒰 : (𝒰 : Filter ℝ) ≤ 𝓝[>] 0) {v : ℝ → ℂ} {vs : ℂ}
    (hv : ∀ᶠ s in (𝒰 : Filter ℝ), (Gs ξ k s)^[m] (v s) = v s ∧ Phs Bp B ξ s (v s) = x s) (hvs : Tendsto v 𝒰 (𝓝 vs)) (him : vs.im = 0)
    (h0 : ∀ i, gg^[i] vs ≠ 0) (hfix : gg^[m] vs = vs) {ε : ℝ} (hε : 0 < ε) :
    ∃ (δ : ℝ) (ϖ : ℝ → ℝ → ℂ), 0 < δ ∧ δ < 1 ∧ ContinuousOn (fun p : ℝ × ℝ => ϖ p.1 p.2) (Ioo (-δ) δ ×ˢ Icc 0 1) ∧
      (∀ s ∈ Ioo (-δ) δ, (∀ t ∈ Icc (0 : ℝ) 1, ‖ϖ s t - vs‖ < ε) ∧ (∀ t ∈ Ico (0 : ℝ) 1, 0 < (ϖ s t).im) ∧ (ϖ s 1).im = 0) ∧ ϖ 0 1 = vs ∧
      (∀ s ∈ Ioo (-δ) δ, Ph0 Bp B ξ Φ₀ s (ϖ s 1) = x s) ∧
      ContinuousOn (fun p : ℝ × ℝ => if p.2 < 1 then Ph0 Bp B ξ Φ₀ p.1 (ϖ p.1 p.2) else x p.1) (Ioo (-δ) δ ×ˢ Icc 0 1) := by
  have h0U : (𝒰 : Filter ℝ) ≤ 𝓝 0 := h𝒰.trans nhdsWithin_le_nhds
  set P : ℝ → ℂ → ℂ := fun s => (Gs ξ k s)^[m] with hP
  have hP0 : P 0 = gg^[m] := by simp only [P, Gs_zero]
  have hnice : Nice P vs := nice_iter R.hk R.hξ m fun i _ => h0 i
  obtain ⟨-, M, -, hM, hMd⟩ := gg_mult him m fun i _ => h0 i
  obtain ⟨h, r, δ₁, hrε, hδ₁, W⟩ := exists_Inv (P := P) hnice (by rw [hP0]; exact hMd) (hM hm) (by rw [hP0]; exact hfix) (show 0 < min (ε / 2) (1 / 2) by positivity)
  have hr2 : r ≤ ε / 2 := hrε.trans (min_le_left _ _)
  have hδ12 : δ₁ ≤ 1 / 2 := hδ₁.trans (min_le_right _ _)
  have hδpos := W.δ_pos
  have hA1 : ∀ s ∈ Ioo (-δ₁) δ₁, s ∈ Ioo (-1 : ℝ) 1 := fun s hs => ⟨by linarith [hs.1], by linarith [hs.2]⟩
  have hA2 : ∀ s ∈ Ioo (-δ₁) δ₁, |s| < 1 := fun s hs => abs_lt.2 (hA1 s hs)
  have hreal : ∀ s ∈ Ioo (-δ₁) δ₁, ∀ x : ℂ, x.im = 0 → (P s x).im = 0 := fun s hs x hx => Gs_iter_real R.norm_ξ (hA1 s hs).1 hx m
  have h00 : (0 : ℝ) ∈ Ioo (-δ₁) δ₁ := ⟨by linarith, hδpos⟩
  have hex : ∀ s, ∃ z, s ∈ Ioo (-δ₁) δ₁ → z ∈ closedBall vs r ∧ h s z = z := fun s => by
    by_cases hs : s ∈ Ioo (-δ₁) δ₁
    · obtain ⟨z, h1, h2⟩ := W.exists_fix hs; exact ⟨z, fun _ => ⟨h1, h2⟩⟩
    · exact ⟨0, fun h => absurd h hs⟩
  choose z hz using hex
  have hzP : ∀ s ∈ Ioo (-δ₁) δ₁, P s (z s) = z s := fun s hs => by
    have := W.inv s hs (z s) (hz s hs).1; rwa [(hz s hs).2] at this
  have hzim : ∀ s ∈ Ioo (-δ₁) δ₁, (z s).im = 0 := fun s hs => W.fix_im him hreal hs (hz s hs).1 (hzP s hs)
  have hvsm : vs ∈ closedBall vs r := mem_closedBall_self W.r_pos.le
  have hz0 : z 0 = vs := W.fix_unique h00 (hz 0 h00).1 hvsm (hzP 0 h00) (by rw [hP0]; exact hfix)
  have hpim : ∀ s ∈ Ioo (-δ₁) δ₁, ∀ τ, 0 ≤ τ → 0 < (Inv.pw h vs r s τ).im := fun s hs τ hτ => W.pw_im him hreal hs hτ
  have hpl : ∀ s ∈ Ioo (-δ₁) δ₁, Tendsto (Inv.pw h vs r s) atTop (𝓝 (z s)) := fun s hs => by
    rw [Metric.tendsto_atTop]
    intro η hη
    obtain ⟨T, hT0, hT⟩ := W.pw_lim hη
    exact ⟨T, fun τ hτ => by rw [dist_eq_norm]; exact hT s hs (z s) (hz s hs).1 (hz s hs).2 τ hτ⟩
  -- the paths in the dynamical plane
  set γ : ℝ → ℝ → ℂ := fun s τ => Ph0 Bp B ξ Φ₀ s (Inv.pw h vs r s τ) with hγ
  have hγc : ContinuousOn (fun q : ℝ × ℝ => γ q.1 q.2) (Ioo (-δ₁) δ₁ ×ˢ Ici 0) :=
    ContinuousOn.comp (g := fun p : ℝ × ℂ => Ph0 Bp B ξ Φ₀ p.1 p.2) (f := fun q : ℝ × ℝ => (q.1, Inv.pw h vs r q.1 q.2)) R.joint
      (continuous_fst.continuousOn.prodMk W.pw_cont) fun q hq => ⟨hA1 _ hq.1, hpim _ hq.1 _ hq.2⟩
  have hγF : ∀ s ∈ Ioo (-δ₁) δ₁, ∀ τ, 0 ≤ τ → (f (cc ψp ψ ξ s))^[m * (k * nm)] (γ s (τ + 1)) = γ s τ := fun s hs τ hτ => by
    have h1 := (R.conj (hA2 s hs) (hpim s hs (τ + 1) (by linarith)) m).1
    have h2 := W.pw_step hs hτ
    simp only [γ]; rw [h1]; exact congrArg _ h2
  have hγl : ∀ s ∈ Ioo (-δ₁) δ₁, Tendsto (γ s) atTop (𝓝 (Ph0 Bp B ξ Φ₀ s (z s))) := fun s hs => by
    have h1 := (R.hp (hA2 s hs)).cont (z s) (hzim s hs).ge
    refine h1.tendsto.comp (tendsto_nhdsWithin_iff.2 ⟨hpl s hs, ?_⟩)
    filter_upwards [eventually_ge_atTop 0] with τ hτ using le_of_lt (hpim s hs τ hτ)
  have hshift : Tendsto (fun τ : ℝ => τ + 1) atTop atTop := tendsto_atTop_add_const_right _ _ tendsto_id
  have hγfix : ∀ s ∈ Ioo (-δ₁) δ₁, (f (cc ψp ψ ξ s))^[m * (k * nm)] (Ph0 Bp B ξ Φ₀ s (z s)) = Ph0 Bp B ξ Φ₀ s (z s) := fun s hs => by
    have h1 := (((differentiable_f (cc ψp ψ ξ s)).iterate (m * (k * nm))).continuous.tendsto _).comp ((hγl s hs).comp hshift)
    refine tendsto_nhds_unique (h1.congr' ?_) (hγl s hs)
    filter_upwards [eventually_ge_atTop 0] with τ hτ using hγF s hs τ hτ
  -- the landing point at the root
  set p := Φ₀ vs with hp
  have e0 : Ph0 Bp B ξ Φ₀ 0 = Φ₀ := by rw [Ph0, ite_eq_left rfl]
  have hp0 : Ph0 Bp B ξ Φ₀ 0 (z 0) = p := by rw [e0, hz0]
  have hpfix : (f (cc ψp ψ ξ 0))^[m * (k * nm)] p = p := by have := hγfix 0 h00; rwa [hp0] at this
  -- "This point is not fixed by `f^n`"
  have hpn : (f (cc ψp ψ ξ 0))^[k * nm] p ≠ p := by
    have hgv : vs ≠ 0 := h0 0
    have hggim : (gg vs).im = 0 := by rw [gg_im, him, zero_mul]
    have h1 : Tendsto (fun τ => (f (cc ψp ψ ξ 0))^[k * nm] (γ 0 τ)) atTop (𝓝 ((f (cc ψp ψ ξ 0))^[k * nm] p)) := by
      have := hγl 0 h00
      rw [hp0] at this
      exact (((differentiable_f (cc ψp ψ ξ 0)).iterate (k * nm)).continuous.tendsto _).comp this
    have h2 : Tendsto (fun τ => Φ₀ (gg (Inv.pw h vs r 0 τ))) atTop (𝓝 (Φ₀ (gg vs))) := by
      have h3 := hpl 0 h00
      rw [hz0] at h3
      refine (R.model.hp.cont (gg vs) hggim.ge).tendsto.comp (tendsto_nhdsWithin_iff.2 ⟨(gg_diff hgv).continuousAt.tendsto.comp h3, ?_⟩)
      filter_upwards [eventually_ge_atTop 0] with τ hτ
      have h4 := hpim 0 h00 τ hτ
      show 0 ≤ (gg (Inv.pw h vs r 0 τ)).im
      rw [gg_im]; positivity
    have h5 : (f (cc ψp ψ ξ 0))^[k * nm] p = Φ₀ (gg vs) := by
      refine tendsto_nhds_unique (h1.congr' ?_) h2
      filter_upwards [eventually_ge_atTop 0] with τ hτ
      simp only [γ, e0]
      exact R.model.conj _ (hpim 0 h00 τ hτ)
    rw [h5]
    intro h6
    have h7 := R.model.hp.inj (show 0 ≤ (gg vs).im from hggim.ge) (show 0 ≤ vs.im from him.ge) h6
    rw [gg, sub_eq_self, one_div] at h7
    exact inv_ne_zero hgv h7
  have hN : 0 < m * (k * nm) := Nat.mul_pos hm (Nat.mul_pos R.k_pos R.hnm)
  have hprep : 1 < ‖deriv (f (cc ψp ψ ξ 0))^[m * (k * nm)] p‖ := (hcyc p _ hN hpfix).resolve_right hpn
  have hcA : ContinuousWithinAt (cc ψp ψ ξ) (Ioo (-δ₁) δ₁) 0 :=
    (R.hc 0 (by constructor <;> norm_num)).mono fun s hs => Ioo_subset_Icc_self (hA1 s hs)
  have hγ0 : Tendsto (γ 0) atTop (𝓝 p) := by have := hγl 0 h00; rwa [hp0] at this
  have htail := tails h00 hcA hpfix hprep hγc hγF hγ0
  have hend : ∀ η > 0, ∃ δ > 0, ∀ s ∈ Ioo (-δ₁) δ₁, |s| < δ → Ph0 Bp B ξ Φ₀ s (z s) ∈ ball p η := fun η hη => by
    obtain ⟨δ, hδ, T, -, H⟩ := htail η hη
    refine ⟨δ, hδ, fun s hs h1 => ?_⟩
    obtain ⟨w, hw, -, hl, -⟩ := H s hs (by rwa [sub_zero])
    rwa [tendsto_nhds_unique (hγl s hs) hl]
  -- "The landing point is `x_s` for `s > 0`, hence also at `s = 0`"
  have hxU : ∀ᶠ s in (𝒰 : Filter ℝ), s ∈ Ioo (-δ₁) δ₁ ∧ x s = Ph0 Bp B ξ Φ₀ s (z s) := by
    filter_upwards [hv, hvs.eventually (closedBall_mem_nhds vs W.r_pos), h0U (Ioo_mem_nhds h00.1 h00.2), h𝒰 self_mem_nhdsWithin] with s h1 h2 h3 h4
    refine ⟨h3, ?_⟩
    rw [← W.fix_unique h3 h2 (hz s h3).1 h1.1 (hzP s h3), Ph0, ite_eq_right (ne_of_gt h4), h1.2]
  have hx0c : ContinuousAt x 0 := hxc.continuousAt (Icc_mem_nhds (by norm_num) (by norm_num))
  have hx0 : x 0 = p := by
    refine tendsto_nhds_unique (hx0c.tendsto.mono_left h0U) ?_
    rw [Metric.tendsto_nhds]
    intro η hη
    obtain ⟨δ, hδ, H⟩ := hend η hη
    have h1 : ∀ᶠ s : ℝ in 𝓝 0, |s| < δ := by
      filter_upwards [Ioo_mem_nhds (show -δ < 0 by linarith) hδ] with s hs using abs_lt.2 hs
    filter_upwards [hxU, h0U h1] with s h2 h3
    rw [h2.2]; exact H s h2.1 h3
  -- "and for `s < 0` by simple continuation"
  obtain ⟨ρ, hρ, huniq⟩ := repel_unique hpfix hprep
  have hxall : ∃ δ > 0, δ ≤ δ₁ ∧ ∀ s ∈ Ioo (-δ) δ, x s = Ph0 Bp B ξ Φ₀ s (z s) := by
    obtain ⟨δ₂, hδ₂, H⟩ := hend ρ hρ
    have hcc0 : ContinuousAt (cc ψp ψ ξ) 0 := R.hc.continuousAt (Icc_mem_nhds (by norm_num) (by norm_num))
    obtain ⟨δ₃, hδ₃, h3⟩ := Metric.continuousAt_iff.1 hcc0 ρ hρ
    obtain ⟨δ₄, hδ₄, h4⟩ := Metric.continuousAt_iff.1 hx0c ρ hρ
    refine ⟨min (min δ₁ δ₂) (min δ₃ δ₄), by positivity, (min_le_left _ _).trans (min_le_left _ _), fun s hs => ?_⟩
    have hs' : |s| < min (min δ₁ δ₂) (min δ₃ δ₄) := abs_lt.2 hs
    simp only [lt_min_iff] at hs'
    obtain ⟨⟨a1, a2⟩, a3, a4⟩ := hs'
    have hsA : s ∈ Ioo (-δ₁) δ₁ := abs_lt.1 a1
    have b1 := h3 (show dist s 0 < δ₃ by rwa [Real.dist_eq, sub_zero])
    have b2 := h4 (show dist s 0 < δ₄ by rwa [Real.dist_eq, sub_zero])
    rw [hx0] at b2
    rw [dist_eq_norm] at b1
    exact huniq _ b1 _ b2 _ (H s hsA a2) (hx s (Ioo_subset_Icc_self (hA1 s hsA))) (hγfix s hsA)
  obtain ⟨δ, hδ, hδδ, hxz⟩ := hxall
  have hsub : ∀ s ∈ Ioo (-δ) δ, s ∈ Ioo (-δ₁) δ₁ := fun s hs => ⟨by linarith [hs.1], by linarith [hs.2]⟩
  have hunif := W.pw_unif hz
  have hτ0 : ∀ t ∈ Ico (0 : ℝ) 1, 0 ≤ t / (1 - t) := fun t ht => div_nonneg ht.1 (by linarith [ht.2])
  refine ⟨δ, fun s t => if t < 1 then Inv.pw h vs r s (t / (1 - t)) else z s, hδ, by linarith, ?_, fun s hs => ⟨fun t ht => ?_, fun t ht => ?_, ?_⟩, ?_,
    fun s hs => ?_, ?_⟩
  · exact (close_up W.pw_cont hunif).mono (prod_mono hsub subset_rfl)
  · have h1 : ∀ w ∈ closedBall vs r, ‖w - vs‖ < ε := fun w hw => (mem_closedBall_iff_norm.1 hw).trans_lt (by linarith)
    simp only
    split_ifs with h2
    · exact h1 _ (W.pw_mem (hsub s hs) (hτ0 t ⟨ht.1, h2⟩))
    · exact h1 _ (hz s (hsub s hs)).1
  · simp only [ite_eq_left ht.2]; exact hpim s (hsub s hs) _ (hτ0 t ht)
  · simp only [lt_irrefl, ite_false]; exact hzim s (hsub s hs)
  · simp only [lt_irrefl, ite_false]; exact hz0
  · simp only [lt_irrefl, ite_false]; exact (hxz s hs).symm
  · have h1 := close_up (A := Ioo (-δ) δ) (γ := γ) (y := x) (hγc.mono (prod_mono hsub subset_rfl)) fun s₀ hs₀ η hη => by
      by_cases hs0 : s₀ = 0
      · subst hs0
        obtain ⟨δ', hδ', T, -, H⟩ := htail η hη
        refine ⟨δ', hδ', T, fun s hs h1 τ hτ => ?_⟩
        obtain ⟨w, -, -, -, h2⟩ := H s (hsub s hs) h1
        rw [hx0, ← dist_eq_norm]; exact h2 τ hτ
      · have h2 := R.joint_ne (hA2 s₀ (hsub s₀ hs₀)) hs0 (hzim s₀ (hsub s₀ hs₀)).ge
        obtain ⟨d, hd, h3⟩ := Metric.continuousWithinAt_iff.1 h2 η hη
        obtain ⟨δ', hδ', T, h4⟩ := hunif s₀ (hsub s₀ hs₀) d hd
        refine ⟨min δ' d, by positivity, max T 0, fun s hs h5 τ hτ => ?_⟩
        have h6 := h4 s (hsub s hs) (h5.trans_le (min_le_left _ _)) τ ((le_max_left _ _).trans hτ)
        have hτ0 : 0 ≤ τ := (le_max_right _ _).trans hτ
        have h7 := h3 (x := (s, Inv.pw h vs r s τ)) ⟨hA1 s (hsub s hs), show 0 ≤ (Inv.pw h vs r s τ).im from le_of_lt (hpim s (hsub s hs) τ hτ0)⟩ (by
          rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, dist_eq_norm]; exact ⟨h5.trans_le (min_le_right _ _), h6⟩)
        rw [hxz s₀ hs₀, ← dist_eq_norm]; exact h7
    refine h1.congr fun p hp => ?_
    simp only
    split_ifs with h2 <;> rfl

end Root
end

end MLC.Centers
end
