/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.AreaMap.Blaschke

@[expose] public section

/-! # AreaMap, Basins

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex Function
open scoped Real ComplexConjugate

namespace MLC.AMap
open MLC.Vertex

/-! ## 2. Normalized coordinates of the basin of the critical point -/

/-- A conformal coordinate `φ = b_i⁻¹` in which the return `F = f^n` of a basin `D_i` is the normalized Blaschke product: `b_i ∘ F = B ∘ b_i`. -/
structure CB (c : ℂ) (n : ℕ) (μ : ℂ) (φ : ℂ → ℂ) : Prop where
  diff : DifferentiableOn ℂ φ (ball 0 1)
  inj : InjOn φ (ball 0 1)
  eqn : ∀ b ∈ ball (0 : ℂ) 1, (f c)^[n] (φ b) = φ (Bl μ b)

/-- The inverse `φ = b_0⁻¹` of the coordinate `b_0` of Lemma 5.1(a), normalized by `B(1) = 1`: this is `Vertex.Basin` with the
normalized Blaschke product. -/
structure NB (c : ℂ) (n : ℕ) (μ : ℂ) (φ : ℂ → ℂ) : Prop extends CB c n μ φ where
  zero : ∃ p ∈ ball (0 : ℂ) 1, φ p = 0
  disj : ∀ j, 0 < j → j < n → ∀ b ∈ ball (0 : ℂ) 1, (f c)^[j] (φ b) ∉ φ '' ball 0 1

/-- **Lemma 5.1(a)**, existence: a rotation normalizes the coordinate. -/
lemma _root_.MLC.Vertex.Basin.normalize {c μ : ℂ} {n : ℕ} {φ : ℂ → ℂ} (h : Basin c n μ φ) (hμ : ‖μ‖ < 1) :
    ∃ ω : ℂ, ‖ω‖ = 1 ∧ NB c n μ fun b => φ (ω * b) := by
  obtain ⟨κ, a, hκ, ha, hκa, hconj⟩ := h.«conj»
  have hs := one_sub_conj_ne hμ
  have hκc : κ * conj κ = 1 := by rw [mul_conj, normSq_eq_norm_sq, hκ]; simp
  have hac : conj a = -(κ * conj μ) := by
    have := congrArg conj hκa
    simp only [map_mul, map_neg] at this
    linear_combination κ * this - conj a * hκc
  set ω := conj κ * ((1 - μ) / (1 - conj μ)) with hω
  have hn : ‖ω‖ = 1 := by
    have h7 : ‖1 - conj μ‖ = ‖1 - μ‖ := by rw [← RCLike.norm_conj (1 - μ)]; simp
    rw [hω, norm_mul, norm_div, h7, RCLike.norm_conj, hκ, one_mul, div_self (ne_one hμ).ne']
  have hω0 : ω ≠ 0 := norm_pos_iff.1 (by rw [hn]; exact one_pos)
  have hm : ∀ b ∈ ball (0 : ℂ) 1, ω * b ∈ ball (0 : ℂ) 1 := fun b hb => by simpa [hn] using hb
  have hk : κ * ω * (1 - conj μ) = 1 - μ := by
    rw [hω]
    have : κ * (conj κ * ((1 - μ) / (1 - conj μ))) * (1 - conj μ) = (κ * conj κ) * (1 - μ) := by field_simp
    rw [this, hκc, one_mul]
  have hm' : ∀ b ∈ ball (0 : ℂ) 1, ω⁻¹ * b ∈ ball (0 : ℂ) 1 := fun b hb => by
    rw [mem_ball_zero_iff, norm_mul, norm_inv, hn, inv_one, one_mul]; simpa using hb
  have himg : (fun b => φ (ω * b)) '' ball 0 1 = φ '' ball 0 1 := by
    ext x; constructor
    · rintro ⟨b, hb, rfl⟩; exact ⟨_, hm b hb, rfl⟩
    · rintro ⟨b, hb, rfl⟩
      exact ⟨ω⁻¹ * b, hm' b hb, by simp only; rw [mul_inv_cancel_left₀ hω0]⟩
  refine ⟨ω, hn, ?_⟩
  have hE : ∀ b ∈ ball (0 : ℂ) 1, (f c)^[n] (φ (ω * b)) = φ (ω * Bl μ b) := by
    intro b hb
    have e1 : (1 - μ) * b + μ * (1 - conj μ) = (1 - conj μ) * (κ * (ω * b - a)) := by
      linear_combination -b * hk + (1 - conj μ) * hκa
    have e2 : (1 - conj μ) + conj μ * (1 - μ) * b = (1 - conj μ) * (1 - conj a * (ω * b)) := by
      rw [hac]; linear_combination -(conj μ * b) * hk
    have e3 : κ * (ω * b) * (ω * b - a) / (1 - conj a * (ω * b)) = ω * Bl μ b := by
      rw [Bl, e1, e2, mul_left_comm b, mul_div_mul_left _ _ hs]
      ring
    have e4 := hconj _ (hm b hb)
    rw [e3] at e4
    exact e4
  refine NB.mk (CB.mk ?_ ?_ hE) ?_ ?_
  · exact h.diff.comp (by fun_prop) hm
  · exact fun x hx y hy e => mul_left_cancel₀ hω0 (h.inj (hm x hx) (hm y hy) e)
  · obtain ⟨p, hp, hp0⟩ := h.zero
    exact ⟨ω⁻¹ * p, hm' p hp, by rw [mul_inv_cancel_left₀ hω0, hp0]⟩
  · intro j h1 h2 b hb
    rw [himg]; exact h.disj j h1 h2 _ (hm b hb)

lemma isBounded_of_iter {c z : ℂ} {n : ℕ} (hn : 0 < n) {R : ℝ} (h : ∀ j : ℕ, ‖((f c)^[n])^[j] z‖ ≤ R) : ‖z‖ ≤ 2 + ‖c‖ := by
  by_contra! hc
  have key : ∀ j : ℕ, 2 ^ j * ‖z‖ ≤ ‖(f c)^[j] z‖ := by
    intro j
    induction j with
    | zero => simp
    | succ j ih =>
      rw [iterate_succ_apply']
      set u := (f c)^[j] z
      have h0 : (1 : ℝ) ≤ 2 ^ j := one_le_pow₀ one_le_two
      have hz := norm_nonneg z
      have h1 : 2 + ‖c‖ ≤ ‖u‖ := hc.le.trans ((le_mul_of_one_le_left hz h0).trans ih)
      have h2 : ‖u‖ ^ 2 - ‖c‖ ≤ ‖f c u‖ := by
        rw [← norm_pow]
        have := norm_sub_norm_le (u ^ 2) (-c)
        rwa [norm_neg, sub_neg_eq_add] at this
      have h3 : 2 * ‖u‖ ≤ ‖f c u‖ := by nlinarith [norm_nonneg c, norm_nonneg u]
      calc _ = 2 * (2 ^ j * ‖z‖) := by ring
        _ ≤ _ := by linarith
  have hz : 0 < ‖z‖ := by linarith [norm_nonneg c]
  obtain ⟨j, hj⟩ := pow_unbounded_of_one_lt (R / ‖z‖) one_lt_two
  rw [div_lt_iff₀ hz] at hj
  have h1 := h j
  rw [← iterate_mul] at h1
  have h2 := key (n * j)
  have h3 : (2 : ℝ) ^ j ≤ 2 ^ (n * j) := pow_le_pow_right₀ one_le_two (Nat.le_mul_of_pos_left _ hn)
  have : 2 ^ j * ‖z‖ ≤ 2 ^ (n * j) * ‖z‖ := by gcongr
  linarith

namespace CB
variable {c μ : ℂ} {n : ℕ} {φ : ℂ → ℂ}

lemma iter (h : CB c n μ φ) (hμ : ‖μ‖ < 1) {b : ℂ} (hb : b ∈ ball (0 : ℂ) 1) (j : ℕ) :
    ((f c)^[n])^[j] (φ b) = φ ((Bl μ)^[j] b) := by
  induction j with
  | zero => rfl
  | succ j ih => rw [iterate_succ_apply', iterate_succ_apply', ih, h.eqn _ (Bl_iter_mem hμ hb j)]

lemma zmem : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos

lemma da (h : CB c n μ φ) {b : ℂ} (hb : b ∈ ball (0 : ℂ) 1) : DifferentiableAt ℂ φ b :=
  h.diff.differentiableAt (isOpen_ball.mem_nhds hb)

lemma deriv_ne (h : CB c n μ φ) {b : ℂ} (hb : b ∈ ball (0 : ℂ) 1) : deriv φ b ≠ 0 :=
  Koebe.deriv_ne_zero_of_injOn isOpen_ball h.diff h.inj hb

lemma isOpen_image (h : CB c n μ φ) : IsOpen (φ '' ball 0 1) := by
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨b, hb, rfl⟩
  have hs := (h.diff.analyticAt (isOpen_ball.mem_nhds hb)).hasStrictDerivAt
  rw [← hs.map_nhds_eq (h.deriv_ne hb)]
  exact image_mem_map (isOpen_ball.mem_nhds hb)

lemma fix (h : CB c n μ φ) : (f c)^[n] (φ 0) = φ 0 := by rw [h.eqn 0 zmem, Bl_zero]

/-- the multiplier of the cycle -/
lemma mult (h : CB c n μ φ) (hμ : ‖μ‖ < 1) : m n c (φ 0) = μ := by
  have h1 : HasDerivAt (fun b => (f c)^[n] (φ b)) (m n c (φ 0) * deriv φ 0) 0 :=
    (hasDerivAt_iter n c (φ 0)).differentiableAt.hasDerivAt.comp 0 (h.da zmem).hasDerivAt
  have h2 : HasDerivAt (fun b => φ (Bl μ b)) (deriv φ 0 * μ) 0 :=
    HasDerivAt.comp_of_eq 0 (h.da zmem).hasDerivAt (hasDerivAt_Bl_zero hμ) (Bl_zero μ).symm
  have h3 := h1.unique (h2.congr_of_eventuallyEq (Filter.eventually_of_mem (isOpen_ball.mem_nhds zmem) h.eqn))
  exact mul_right_cancel₀ (h.deriv_ne zmem) (h3.trans (mul_comm _ _))

lemma tendsto_iter (h : CB c n μ φ) (hμ : ‖μ‖ < 1) {b : ℂ} (hb : b ∈ ball (0 : ℂ) 1) :
    Tendsto (fun j => ((f c)^[n])^[j] (φ b)) atTop (𝓝 (φ 0)) := by
  simp_rw [h.iter hμ hb]
  exact (h.da zmem).continuousAt.tendsto.comp (Bl_iter_tendsto hμ (by simpa using hb))

lemma norm_le (h : CB c n μ φ) (hn : 0 < n) (hμ : ‖μ‖ < 1) {b : ℂ} (hb : b ∈ ball (0 : ℂ) 1) : ‖φ b‖ ≤ 2 + ‖c‖ := by
  obtain ⟨R, hR⟩ := (h.tendsto_iter hμ hb).norm.bddAbove_range
  exact isBounded_of_iter hn fun j => hR ⟨j, rfl⟩

/-- The return maps the boundary of the basin into itself. -/
lemma frontier_map (h : CB c n μ φ) (hμ : ‖μ‖ < 1) {x : ℂ} (hx : x ∈ frontier (φ '' ball 0 1)) :
    (f c)^[n] x ∈ frontier (φ '' ball 0 1) := by
  have hFc : Continuous (f c)^[n] := Continuous.iterate (by unfold f; fun_prop) n
  have ho := h.isOpen_image
  rw [ho.frontier_eq] at hx ⊢
  obtain ⟨𝒱, h𝒱1, h𝒱2⟩ := mem_closure_iff_ultrafilter.1 hx.1
  set g := invFunOn φ (ball 0 1)
  have hg : ∀ y ∈ φ '' ball 0 1, g y ∈ ball (0 : ℂ) 1 ∧ φ (g y) = y := fun y hy => ⟨invFunOn_mem hy, invFunOn_eq hy⟩
  have hev : ∀ᶠ y in (𝒱 : Filter ℂ), y ∈ φ '' ball 0 1 := h𝒱1
  obtain ⟨b, hb, hb1⟩ := Ident.exists_lim (𝒰 := 𝒱) (u := g) (B := 1)
    (hev.mono fun y hy => by have := (hg y hy).1; rw [mem_ball_zero_iff] at this; exact this.le)
  have hbn : ‖b‖ = 1 := by
    refine le_antisymm hb1 (not_lt.1 fun hlt => hx.2 ?_)
    have hbm : b ∈ ball (0 : ℂ) 1 := by simpa using hlt
    have h1 : Tendsto (fun y => φ (g y)) 𝒱 (𝓝 (φ b)) := (h.da hbm).continuousAt.tendsto.comp hb
    have h2 : Tendsto (fun y => φ (g y)) 𝒱 (𝓝 x) := (show Tendsto id 𝒱 (𝓝 x) from h𝒱2).congr' (hev.mono fun y hy => (hg y hy).2.symm)
    exact ⟨b, hbm, tendsto_nhds_unique h1 h2⟩
  have h3 : Tendsto (fun y => φ (Bl μ (g y))) 𝒱 (𝓝 ((f c)^[n] x)) :=
    ((hFc.tendsto x).comp (show Tendsto id 𝒱 (𝓝 x) from h𝒱2)).congr' (hev.mono fun y hy => by
      simp only [comp_apply, id]; rw [← h.eqn _ (hg y hy).1, (hg y hy).2])
  refine ⟨mem_closure_of_tendsto h3 (hev.mono fun y hy => ⟨_, Bl_mem hμ (hg y hy).1, rfl⟩), ?_⟩
  rintro ⟨b', hb', hb'e⟩
  rw [← hb'e] at h3
  have h4 : ContinuousAt g (φ b') :=
    (Chart.hasDerivAt_invFunOn isOpen_ball h.diff h.inj hb' (h.deriv_ne hb')).continuousAt
  have h5 : Tendsto (fun y => g (φ (Bl μ (g y)))) 𝒱 (𝓝 (g (φ b'))) := h4.tendsto.comp h3
  have hleft : ∀ z ∈ ball (0 : ℂ) 1, g (φ z) = z := fun z hz => h.inj.leftInvOn_invFunOn hz
  rw [hleft b' hb'] at h5
  have h6 : Tendsto (fun y => Bl μ (g y)) 𝒱 (𝓝 (Bl μ b)) :=
    ((continuousAt_Bl hμ hb1).comp (f := fun y : ℂ => (μ, y)) (by fun_prop)).tendsto.comp hb
  have h7 := tendsto_nhds_unique h6 (h5.congr' (hev.mono fun y hy => hleft _ (Bl_mem hμ (hg y hy).1)))
  have h8 := norm_Bl_eq hμ hbn
  rw [h7] at h8
  rw [mem_ball_zero_iff] at hb'
  linarith

/-- A fixed point of the return in the closure of the basin that is attracting is the point of the cycle in the basin. -/
lemma fix_attr (h : CB c n μ φ) (hμ : ‖μ‖ < 1) {y : ℂ} (hy : y ∈ closure (φ '' ball 0 1)) (hf : (f c)^[n] y = y)
    (hm : ‖m n c y‖ < 1) : y = φ 0 := by
  have hd : HasDerivAt (f c)^[n] (m n c y) y := (hasDerivAt_iter n c y).differentiableAt.hasDerivAt
  obtain ⟨κ, hκ1, hκ2⟩ := exists_between hm
  have hκ0 : 0 ≤ κ := (norm_nonneg _).trans hκ1.le
  have h1 : ∀ᶠ z in 𝓝 y, ‖(f c)^[n] z - y‖ ≤ κ * ‖z - y‖ := by
    filter_upwards [hd.isLittleO.def (sub_pos.2 hκ1)] with z hz
    have e : (f c)^[n] z - y = ((f c)^[n] z - (f c)^[n] y - (z - y) • m n c y) + (z - y) • m n c y := by rw [hf]; ring
    rw [e]
    exact (norm_add_le _ _).trans ((add_le_add hz (norm_smul_le _ _)).trans (le_of_eq (by ring)))
  obtain ⟨r, hr, hrs⟩ := Metric.eventually_nhds_iff_ball.1 h1
  obtain ⟨x, hxb, hx⟩ := mem_closure_iff.1 hy (ball y r) isOpen_ball (mem_ball_self hr)
  have hit : ∀ j, ‖((f c)^[n])^[j] x - y‖ ≤ κ ^ j * ‖x - y‖ := by
    intro j
    induction j with
    | zero => simp
    | succ j ih =>
      rw [iterate_succ_apply']
      have h2 : ((f c)^[n])^[j] x ∈ ball y r := by
        rw [mem_ball_iff_norm] at hxb ⊢
        exact ih.trans_lt ((mul_le_of_le_one_left (norm_nonneg _) (pow_le_one₀ hκ0 hκ2.le)).trans_lt hxb)
      calc _ ≤ κ * ‖((f c)^[n])^[j] x - y‖ := hrs _ h2
        _ ≤ κ * (κ ^ j * ‖x - y‖) := by gcongr
        _ = _ := by ring
  have h2 : Tendsto (fun j => ((f c)^[n])^[j] x) atTop (𝓝 y) := by
    rw [tendsto_iff_norm_sub_tendsto_zero]
    refine squeeze_zero (fun n => norm_nonneg _) hit ?_
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one hκ0 hκ2).mul_const ‖x - y‖
  obtain ⟨b, hb, rfl⟩ := hx
  exact tendsto_nhds_unique h2 (h.tendsto_iter hμ hb)

lemma h_id {h : ℂ → ℂ} (hd : DifferentiableOn ℂ h (ball 0 1)) (hm : MapsTo h (ball 0 1) (ball 0 1)) (h0 : h 0 = 0)
    {p : ℂ} (hp : p ∈ ball (0 : ℂ) 1) (hs : dslope h 0 p = 1) : ∀ b ∈ ball (0 : ℂ) 1, h b = b := fun b hb => by
  have := affine_of_mapsTo_ball_of_norm_dslope_eq_div (f := h) (c := 0) (R₁ := 1) (R₂ := 1) hd
    (fun x hx => by rw [h0]; exact ball_subset_closedBall (hm hx)) hp (by rw [hs]; simp) hb
  simpa [h0, hs] using this

end CB

namespace NB
variable {c μ : ℂ} {n : ℕ} {φ : ℂ → ℂ}

lemma zmem : (0 : ℂ) ∈ ball (0 : ℂ) 1 := mem_ball_self one_pos

lemma crit (h : NB c n μ φ) (hn : 0 < n) (hμ : ‖μ‖ < 1) {p : ℂ} (hp : p ∈ ball (0 : ℂ) 1) (hp0 : φ p = 0) : Crit μ p := by
  have hp1 : ‖p‖ < 1 := by simpa using hp
  have e1 : HasDerivAt (fun b => (f c)^[n] (φ b)) (0 * deriv φ p) p := by
    have h1 : HasDerivAt (f c)^[n] 0 (φ p) := by rw [hp0]; exact m_zero hn c
    exact h1.comp p (h.da hp).hasDerivAt
  have e2 := (h.da (Bl_mem hμ hp)).hasDerivAt.comp p (hasDerivAt_Bl hμ hp1.le)
  have e3 := e1.unique (e2.congr_of_eventuallyEq (f₁ := fun b => (f c)^[n] (φ b))
    (Filter.eventually_of_mem (isOpen_ball.mem_nhds hp) h.eqn))
  rw [zero_mul] at e3
  exact (div_eq_zero_iff.1 ((mul_eq_zero.1 e3.symm).resolve_left (h.deriv_ne (Bl_mem hμ hp)))).resolve_right
    (pow_ne_zero 2 (Bl_den_ne hμ hp1.le))

/-- **Uniqueness in Lemma 5.1(a).** -/
theorem unique (h : NB c n μ φ) (hn : 0 < n) (hμ : ‖μ‖ < 1) {g : ℂ → ℂ} (hg : NB c n μ g) : EqOn g φ (ball 0 1) := by
  obtain ⟨p, hp, hp0⟩ := h.zero
  obtain ⟨q, hq, hq0⟩ := hg.zero
  have hpq : p = q := Crit.unique hμ (by simpa using hp) (by simpa using hq) (h.crit hn hμ hp hp0) (hg.crit hn hμ hq hq0)
  subst hpq
  have ho := h.isOpen_image
  -- `g (𝔻)` lies in the basin
  have hsub : g '' ball 0 1 ⊆ φ '' ball 0 1 := by
    have hconn : IsPreconnected (g '' ball 0 1) := (convex_ball (0 : ℂ) 1).isPreconnected.image g hg.diff.continuousOn
    by_contra hcon
    have h1 : (g '' ball 0 1 ∩ frontier (φ '' ball 0 1)).Nonempty := by
      by_contra he
      rw [not_nonempty_iff_eq_empty] at he
      refine hcon (hconn.subset_of_closure_inter_subset ho ⟨0, ⟨p, hq, hq0⟩, ⟨p, hp, hp0⟩⟩ ?_)
      rintro x ⟨hx1, hx2⟩
      by_contra hx3
      have : x ∈ g '' ball 0 1 ∩ frontier (φ '' ball 0 1) := ⟨hx2, by rw [ho.frontier_eq]; exact ⟨hx1, hx3⟩⟩
      rw [he] at this; exact this
    obtain ⟨_, ⟨b, hb, rfl⟩, hbf⟩ := h1
    have h2 : ∀ j, ((f c)^[n])^[j] (g b) ∈ frontier (φ '' ball 0 1) := by
      intro j
      induction j with
      | zero => exact hbf
      | succ j ih => rw [iterate_succ_apply']; exact h.frontier_map hμ ih
    have h3 : g 0 ∈ frontier (φ '' ball 0 1) :=
      isClosed_frontier.mem_of_tendsto (hg.tendsto_iter hμ hb) (Eventually.of_forall h2)
    have h4 := h.fix_attr hμ (frontier_subset_closure h3) hg.fix (by rwa [hg.mult hμ])
    rw [ho.frontier_eq] at h3
    exact h3.2 (h4 ▸ ⟨0, zmem, rfl⟩)
  -- the comparison map
  set χ : ℂ → ℂ := fun b => invFunOn φ (ball 0 1) (g b)
  have hχ : ∀ b ∈ ball (0 : ℂ) 1, χ b ∈ ball (0 : ℂ) 1 ∧ φ (χ b) = g b := fun b hb =>
    ⟨invFunOn_mem (hsub ⟨b, hb, rfl⟩), invFunOn_eq (hsub ⟨b, hb, rfl⟩)⟩
  have hχd : DifferentiableOn ℂ χ (ball 0 1) := fun b hb => by
    have h1 := Chart.hasDerivAt_invFunOn isOpen_ball h.diff h.inj (hχ b hb).1 (h.deriv_ne (hχ b hb).1)
    exact (h1.comp_of_eq b (hg.da hb).hasDerivAt (hχ b hb).2).differentiableAt.differentiableWithinAt
  have hcomm : ∀ b ∈ ball (0 : ℂ) 1, χ (Bl μ b) = Bl μ (χ b) := fun b hb => by
    refine h.inj (hχ _ (Bl_mem hμ hb)).1 (Bl_mem hμ (hχ b hb).1) ?_
    rw [(hχ _ (Bl_mem hμ hb)).2, ← hg.eqn b hb, ← h.eqn _ (hχ b hb).1, (hχ b hb).2]
  have hχ0 : χ 0 = 0 := by
    refine Bl_fix hμ (by simpa using (hχ 0 zmem).1) ?_
    rw [← hcomm 0 zmem, Bl_zero]
  have hχp : χ p = p := h.inj (hχ p hp).1 hp (by rw [(hχ p hp).2, hp0, hq0])
  have hid : ∀ b ∈ ball (0 : ℂ) 1, χ b = b := by
    by_cases hpz : p = 0
    · -- `μ = 0`
      have hc := h.crit hn hμ hp hp0
      have hμ0 : μ = 0 := by
        rw [Crit, hpz] at hc
        simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, mul_zero, zero_add] at hc
        exact (mul_eq_zero.1 hc).resolve_right (pow_ne_zero 2 (one_sub_conj_ne hμ))
      have hB : ∀ b, Bl μ b = b ^ 2 := fun b => by rw [hμ0, Bl]; simp; ring
      set k := dslope χ 0
      have hk : ∀ b, χ b = b * k b := fun b => by
        have := sub_smul_dslope χ 0 b; simp [hχ0] at this; exact this.symm
      have hkc : ContinuousAt k 0 := continuousAt_dslope_same.2 (hχd.differentiableAt (isOpen_ball.mem_nhds zmem))
      have h1 : ∀ᶠ b in 𝓝[≠] (0 : ℂ), k (b ^ 2) = k b ^ 2 := by
        filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds (isOpen_ball.mem_nhds zmem)] with b hb hb1
        have h2 := hcomm b hb1
        rw [hB, hB, hk, hk b] at h2
        exact mul_left_cancel₀ (pow_ne_zero 2 hb) (by linear_combination h2)
      have h2 : Tendsto (fun b : ℂ => k (b ^ 2)) (𝓝[≠] 0) (𝓝 (k 0)) := by
        have : ContinuousAt (fun b : ℂ => k (b ^ 2)) 0 := ContinuousAt.comp_of_eq hkc (by fun_prop) (by simp)
        have h3 := this.tendsto
        simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow] at h3
        exact h3.mono_left nhdsWithin_le_nhds
      have h3 := tendsto_nhds_unique (h2.congr' h1) ((hkc.tendsto.mono_left nhdsWithin_le_nhds).pow 2)
      have hk0 : k 0 ≠ 0 := by
        simp only [k, dslope_same]
        refine Koebe.deriv_ne_zero_of_injOn isOpen_ball hχd (fun x hx y hy e => ?_) zmem
        exact hg.inj hx hy (by rw [← (hχ x hx).2, ← (hχ y hy).2]; exact congrArg φ e)
      refine CB.h_id hχd (fun b hb => (hχ b hb).1) hχ0 zmem ?_
      exact mul_left_cancel₀ hk0 (by linear_combination -h3)
    · refine CB.h_id hχd (fun b hb => (hχ b hb).1) hχ0 hp ?_
      rw [dslope_of_ne _ hpz, slope_def_field, hχp, hχ0, sub_zero, div_self hpz]
  intro b hb
  rw [← (hχ b hb).2, hid b hb]

end NB

/-! ## 3. The basins depend continuously on the parameter -/

lemma tendsto_eval {ι : Type*} {l : Filter ι} {F : ι → ℂ → ℂ} {g : ℂ → ℂ} {U : Set ℂ} (hU : IsOpen U)
    (h : TendstoLocallyUniformlyOn F g l U) (hg : DifferentiableOn ℂ g U) {x : ι → ℂ} {z : ℂ} (hz : z ∈ U)
    (hx : Tendsto x l (𝓝 z)) : Tendsto (fun i => F i (x i)) l (𝓝 (g z)) :=
  h.tendsto_comp (hg.continuousOn z hz) hz
    (tendsto_nhdsWithin_iff.2 ⟨hx, hx.eventually (hU.mem_nhds hz)⟩)

lemma tendsto_iter' {ι : Type*} {l : Filter ι} {c z : ι → ℂ} {c₀ z₀ : ℂ} (hc : Tendsto c l (𝓝 c₀)) (hz : Tendsto z l (𝓝 z₀))
    (n : ℕ) : Tendsto (fun i => (f (c i))^[n] (z i)) l (𝓝 ((f c₀)^[n] z₀)) :=
  ((contDiff_J n).continuous.tendsto (c₀, z₀)).comp (hc.prodMk_nhds hz)

lemma tendsto_m {ι : Type*} {l : Filter ι} {c z : ι → ℂ} {c₀ z₀ : ℂ} (hc : Tendsto c l (𝓝 c₀)) (hz : Tendsto z l (𝓝 z₀))
    (n : ℕ) : Tendsto (fun i => m n (c i) (z i)) l (𝓝 (m n c₀ z₀)) :=
  Tendsto.comp (g := fun p : ℂ × ℂ => m n p.1 p.2) (f := fun i => (c i, z i))
    ((contDiff_m n).continuous.tendsto (c₀, z₀)) (hc.prodMk_nhds hz)

/-- Second order expansion of the iterates, locally uniform in the parameter and the point. -/
lemma second_order (n : ℕ) (R : ℝ) : ∃ K : ℝ, 1 ≤ K ∧ ∀ c w : ℂ, ‖c‖ ≤ R → ‖w‖ ≤ R → ∀ t ∈ ball (0 : ℂ) 1,
    ‖(f c)^[n] (w + t) - ((f c)^[n] w + m n c w * t)‖ ≤ K * ‖t‖ ^ 2 := by
  have hcomp : IsCompact (closedBall (0 : ℂ) R ×ˢ closedBall (0 : ℂ) (R + 1)) :=
    (isCompact_closedBall _ _).prod (isCompact_closedBall _ _)
  obtain ⟨M, hM⟩ := hcomp.exists_bound_of_continuousOn (contDiff_J n).continuous.continuousOn
  obtain ⟨K, hK, H⟩ := taylor one_pos (le_max_right M 0)
  refine ⟨K, hK, fun c w hc hw t ht => ?_⟩
  have hd : ∀ x : ℂ, HasDerivAt (fun t => (f c)^[n] (w + t)) (m n c (w + x)) x := fun x => by
    have := ((hasDerivAt_iter n c (w + x)).differentiableAt.hasDerivAt).comp_const_add w x
    exact this
  obtain ⟨b, -, -, h, -⟩ := H (fun t => (f c)^[n] (w + t)) (fun x _ => (hd x).differentiableAt.differentiableWithinAt)
    fun x hx => by
      refine le_trans (hM (c, w + x) ⟨by simpa using hc, ?_⟩) (le_max_left _ _)
      rw [mem_ball_zero_iff] at hx
      rw [mem_closedBall_zero_iff]
      exact (norm_add_le _ _).trans (by linarith)
  have h1 := h t ht
  rw [(hd 0).deriv] at h1
  simpa using h1

/-- **Limits of basins are basins.** A locally uniform limit of normalized coordinates, for converging parameters `c` and multipliers
`μ → μ₀ ∈ 𝔻`, is a normalized coordinate. In particular the basins do not shrink to a point. -/
theorem NB.limit {ι : Type*} {𝒰 : Ultrafilter ι} {c μ : ι → ℂ} {φ : ι → ℂ → ℂ} {c₀ μ₀ : ℂ} {g : ℂ → ℂ} {n : ℕ} (hn : 0 < n)
    (h : ∀ᶠ i in 𝒰, NB (c i) n (μ i) (φ i)) (hc : Tendsto c 𝒰 (𝓝 c₀)) (hμ : Tendsto μ 𝒰 (𝓝 μ₀)) (hμ₀ : ‖μ₀‖ < 1)
    (hg : DifferentiableOn ℂ g (ball 0 1)) (hT : TendstoLocallyUniformlyOn φ g 𝒰 (ball 0 1)) : NB c₀ n μ₀ g := by
  have z0 : (0 : ℂ) ∈ ball (0 : ℂ) 1 := NB.zmem
  obtain ⟨r, hr1, hr2⟩ := exists_between hμ₀
  have hμr : ∀ᶠ i in 𝒰, ‖μ i‖ < r := hμ.norm.eventually_lt_const hr1
  have hB : ∀ b : ℂ, ‖b‖ ≤ 1 → Tendsto (fun i => Bl (μ i) b) 𝒰 (𝓝 (Bl μ₀ b)) := fun b hb =>
    ((continuousAt_Bl hμ₀ hb).comp (f := fun y : ℂ => (y, b)) (by fun_prop)).tendsto.comp hμ
  have heqn : ∀ b ∈ ball (0 : ℂ) 1, (f c₀)^[n] (g b) = g (Bl μ₀ b) := fun b hb => by
    have h1 := tendsto_iter' hc (tendsto_eval isOpen_ball hT hg hb (tendsto_const_nhds (x := b))) n
    have h2 := tendsto_eval isOpen_ball hT hg (Bl_mem hμ₀ hb) (hB b (by have : ‖b‖ < 1 := by simpa using hb
                                                                        exact this.le))
    exact tendsto_nhds_unique h1 (h2.congr' (h.mono fun i hi => (hi.eqn b hb).symm))
  -- the critical point
  obtain ⟨p, hp⟩ : ∃ p : ι → ℂ, ∀ᶠ i in 𝒰, p i ∈ ball (0 : ℂ) 1 ∧ φ i (p i) = 0 := by
    have : ∀ i, ∃ q : ℂ, NB (c i) n (μ i) (φ i) → q ∈ ball (0 : ℂ) 1 ∧ φ i q = 0 := fun i => by
      by_cases hi : NB (c i) n (μ i) (φ i)
      · obtain ⟨q, hq⟩ := hi.zero; exact ⟨q, fun _ => hq⟩
      · exact ⟨0, fun h => absurd h hi⟩
    choose p hp using this
    exact ⟨p, h.mono fun i hi => hp i hi⟩
  obtain ⟨p₀, hp₀, hp₀r⟩ := Ident.exists_lim (𝒰 := 𝒰) (u := p) (B := r) (by
    filter_upwards [h, hp, hμr] with i h1 h2 h3
    have h4 : ‖μ i‖ < 1 := h3.trans hr2
    exact (Crit.norm_le h4 (by simpa using h2.1) (h1.crit hn h4 h2.1 h2.2)).trans h3.le)
  have hp₀m : p₀ ∈ ball (0 : ℂ) 1 := by rw [mem_ball_zero_iff]; linarith
  have hgp : g p₀ = 0 := tendsto_nhds_unique (tendsto_eval isOpen_ball hT hg hp₀m hp₀)
    (tendsto_const_nhds.congr' (hp.mono fun i hi => hi.2.symm))
  have hw : Tendsto (fun i => φ i 0) 𝒰 (𝓝 (g 0)) := tendsto_eval isOpen_ball hT hg z0 tendsto_const_nhds
  have hda : ∀ᶠ i in 𝒰, DifferentiableOn ℂ (φ i) (ball 0 1) := h.mono fun i hi => hi.diff
  have hder : ∀ b ∈ ball (0 : ℂ) 1, Tendsto (fun i => deriv (φ i) b) 𝒰 (𝓝 (deriv g b)) := fun b hb =>
    (hT.deriv hda isOpen_ball).tendsto_at hb
  have hga := hg.analyticOnNhd isOpen_ball
  -- the limit is not constant
  have hnc : ¬ ∀ b ∈ ball (0 : ℂ) 1, g b = 0 := by
    intro hz
    have h1 := tendsto_m hc hw n
    rw [hz 0 z0, m, (m_zero hn c₀).deriv] at h1
    have hμz : μ₀ = 0 := tendsto_nhds_unique hμ (h1.congr' (by
      filter_upwards [h, hμr] with i h2 h3 using h2.mult (h3.trans hr2)))
    have hd0 : Tendsto (fun i => ‖deriv (φ i) 0‖) 𝒰 (𝓝 0) := by
      have h2 := (hder 0 z0).norm
      have h3 : deriv g 0 = 0 := by
        have : g =ᶠ[𝓝 0] fun _ => 0 := Filter.eventually_of_mem (isOpen_ball.mem_nhds z0) hz
        rw [this.deriv_eq]; simp
      rwa [h3, norm_zero] at h2
    set R := ‖c₀‖ + 3
    obtain ⟨K, hK, H⟩ := second_order n R
    have hhalf : ((1 / 2 : ℂ)) ∈ ball (0 : ℂ) 1 := by rw [mem_ball_zero_iff]; norm_num
    have hBh : Tendsto (fun i => ‖Bl (μ i) (1 / 2)‖) 𝒰 (𝓝 (1 / 4)) := by
      have h2 := (hB (1 / 2) (by norm_num)).norm
      have : ‖Bl μ₀ (1 / 2)‖ = 1 / 4 := by rw [hμz, Bl]; norm_num
      rwa [this] at h2
    have hlim : Tendsto (fun i => 32 * ‖μ i‖ + K * 1024 * ‖deriv (φ i) 0‖) 𝒰 (𝓝 0) := by
      have := (hμ.norm.const_mul 32).add (hd0.const_mul (K * 1024))
      simpa [hμz] using this
    have hc1 : ∀ᶠ i in 𝒰, ‖c i‖ < ‖c₀‖ + 1 := hc.norm.eventually_lt_const (by linarith)
    obtain ⟨i, h2, h3, h4, h5, h6, h7⟩ := (h.and (hμr.and ((hBh.eventually_const_lt (by norm_num : (1 : ℝ) / 8 < 1 / 4)).and
      ((hd0.eventually_lt_const (by norm_num : (0 : ℝ) < 1 / 64)).and ((hlim.eventually_lt_const
        (by norm_num : (0 : ℝ) < 1 / 32)).and hc1))))).exists
    have hμ1 : ‖μ i‖ < 1 := h3.trans hr2
    set d := ‖deriv (φ i) 0‖
    have hd : 0 < d := norm_pos_iff.2 (h2.deriv_ne z0)
    set t := φ i (1 / 2) - φ i 0
    have ht : ‖t‖ ≤ 32 * d := by
      have := koebe_lip h2.diff h2.inj (ρ := 1 / 2) (by norm_num) (x := 0) (y := 1 / 2) (by norm_num) (by norm_num)
      calc _ ≤ _ := this
        _ = 32 * d := by norm_num; ring
    have h8 := H (c i) (φ i 0) (by simp only [R]; linarith) (by
      have := h2.norm_le hn hμ1 z0; simp only [R]; linarith) t (by rw [mem_ball_zero_iff]; linarith)
    have e1 : φ i 0 + t = φ i (1 / 2) := by simp [t]
    rw [e1, h2.eqn _ hhalf, h2.fix, h2.mult hμ1] at h8
    -- the lower bound
    set b := Bl (μ i) (1 / 2)
    have hb1 : b ∈ ball (0 : ℂ) 1 := Bl_mem hμ1 hhalf
    have hbn : ‖b‖ < 1 := by simpa using hb1
    have h9 := quarter_dist h2.diff h2.inj (p := 0) (r := ‖b‖) (w := φ i b) (by linarith) (by simpa using hbn.le) (by
      rintro ⟨x, hx, hxe⟩
      have hx' : ‖x‖ < ‖b‖ := by simpa using hx
      have := h2.inj (by rw [mem_ball_zero_iff]; linarith) hb1 hxe
      rw [this] at hx'; exact lt_irrefl _ hx')
    have h10 : ‖φ i b - φ i 0‖ ≤ K * ‖t‖ ^ 2 + ‖μ i‖ * ‖t‖ := by
      have : φ i b - φ i 0 = (φ i b - (φ i 0 + μ i * t)) + μ i * t := by ring
      rw [this]
      refine (norm_add_le _ _).trans ?_
      rw [norm_mul]; gcongr
    have h11 : 1 / 8 * d / 4 ≤ ‖b‖ * d / 4 := by gcongr
    have h12 : K * ‖t‖ ^ 2 + ‖μ i‖ * ‖t‖ ≤ K * (32 * d) ^ 2 + ‖μ i‖ * (32 * d) := by gcongr
    have h13 : d * (1 / 32) ≤ d * (32 * ‖μ i‖ + K * 1024 * d) := by
      calc _ = 1 / 8 * d / 4 := by ring
        _ ≤ K * (32 * d) ^ 2 + ‖μ i‖ * (32 * d) := by linarith
        _ = _ := by ring
    have := le_of_mul_le_mul_left h13 hd
    linarith
  -- injectivity
  have hinj : InjOn g (ball 0 1) := by
    intro x hx y hy hxy
    by_contra hne
    have hdist : 0 < dist x y := dist_pos.2 hne
    obtain ⟨ρ, hρ, hρU⟩ := Metric.isOpen_iff.1 isOpen_ball y hy
    set s := min ρ (dist x y)
    have hs : 0 < s := lt_min hρ hdist
    have hsU : ball y s ⊆ ball 0 1 := (ball_subset_ball (min_le_left _ _)).trans hρU
    have hxs : x ∉ ball y s := fun h => absurd (mem_ball.1 h) (not_lt.2 (min_le_right _ _))
    rcases Ident.hurwitz_ne isOpen_ball (convex_ball y s).isPreconnected (hT.mono hsU) (hg.mono hsU)
      (a := fun i => φ i x) (b := g x) (tendsto_eval isOpen_ball hT hg hx tendsto_const_nhds) (fun z hz => by
        obtain ⟨ρ', hρ', hz'⟩ := Metric.isOpen_iff.1 isOpen_ball z hz
        refine ⟨ρ', hρ', h.mono fun i hi => ⟨hi.diff.mono (hz'.trans hsU), fun w hw e => ?_⟩⟩
        exact hxs (hi.inj (hsU (hz' hw)) hx e ▸ hz' hw)) with h1 | h1
    · exact h1 y (mem_ball_self hs) hxy.symm
    · have h2 : ∀ b ∈ ball (0 : ℂ) 1, g b = g x := hga.eqOn_of_preconnected_of_eventuallyEq
        (analyticOnNhd_const) (convex_ball _ _).isPreconnected hy
        (Filter.eventually_of_mem (isOpen_ball.mem_nhds (mem_ball_self hs)) h1)
      refine hnc fun b hb => ?_
      rw [h2 b hb, ← h2 p₀ hp₀m, hgp]
  refine ⟨⟨hg, hinj, heqn⟩, ⟨p₀, hp₀m, hgp⟩, ?_⟩
  rintro j hj0 hjn b hb ⟨b', hb', he⟩
  have hb'n : ‖b'‖ < 1 := by simpa using hb'
  have h1 : Tendsto (fun i => ‖(f (c i))^[j] (φ i b) - φ i b'‖) 𝒰 (𝓝 0) := by
    have := ((tendsto_iter' hc (tendsto_eval isOpen_ball hT hg hb (tendsto_const_nhds (x := b))) j).sub
      (tendsto_eval isOpen_ball hT hg hb' (tendsto_const_nhds (x := b')))).norm
    rwa [he, sub_self, norm_zero] at this
  have h2 : Tendsto (fun i => (1 - ‖b'‖) * ‖deriv (φ i) b'‖ / 4) 𝒰 (𝓝 ((1 - ‖b'‖) * ‖deriv g b'‖ / 4)) :=
    ((hder b' hb').norm.const_mul _).div_const _
  have h3 : 0 < (1 - ‖b'‖) * ‖deriv g b'‖ / 4 := by
    have := norm_pos_iff.2 (Koebe.deriv_ne_zero_of_injOn isOpen_ball hg hinj hb')
    have h4 : 0 < 1 - ‖b'‖ := by linarith
    positivity
  obtain ⟨i, h4, h5⟩ := ((h1.eventually_lt h2 h3).and h).exists
  have h6 : (f (c i))^[j] (φ i b) ∉ φ i '' ball b' (1 - ‖b'‖) := fun h7 =>
    h5.disj j hj0 hjn b hb (image_mono (ball_sub_unit (by linarith)) h7)
  have := quarter_dist h5.diff h5.inj (by linarith) (by linarith) h6
  linarith

/-- a normal family of basins -/
lemma exists_limit_fun {ι : Type*} {𝒰 : Ultrafilter ι} {c μ : ι → ℂ} {φ : ι → ℂ → ℂ} {c₀ : ℂ} {n : ℕ} (hn : 0 < n)
    (h : ∀ᶠ i in 𝒰, NB (c i) n (μ i) (φ i) ∧ ‖μ i‖ < 1) (hc : Tendsto c 𝒰 (𝓝 c₀)) :
    ∃ g : ℂ → ℂ, DifferentiableOn ℂ g (ball 0 1) ∧ TendstoLocallyUniformlyOn φ g 𝒰 (ball 0 1) := by
  refine Ident.montel isOpen_ball fun x hx => ?_
  obtain ⟨r, hr, hrU⟩ := Metric.isOpen_iff.1 isOpen_ball x hx
  refine ⟨r, hr, ‖c₀‖ + 3, ?_⟩
  filter_upwards [h, hc.norm.eventually_lt_const (by linarith : ‖c₀‖ < ‖c₀‖ + 1)] with i h1 h2
  exact ⟨h1.1.diff.mono hrU, fun w hw => (h1.1.norm_le hn h1.2 (hrU hw)).trans (by linarith)⟩

/-- **Lemma 5.1(b)**, joint continuity of `b_0⁻¹` in the parameter `μ ∈ 𝔻` and the point of the OPEN disk. Proof by normal families and
uniqueness, without holomorphic motions. -/
theorem NB.continuousAt {ψ : ℂ → ℂ} {φ : ℂ → ℂ → ℂ} {n : ℕ} (hn : 0 < n) (hψ : ContinuousOn ψ (ball 0 1))
    (h : ∀ μ ∈ ball (0 : ℂ) 1, NB (ψ μ) n μ (φ μ)) {μ₀ b₀ : ℂ} (hμ₀ : μ₀ ∈ ball (0 : ℂ) 1) (hb₀ : b₀ ∈ ball (0 : ℂ) 1) :
    ContinuousAt (fun p : ℂ × ℂ => φ p.1 p.2) (μ₀, b₀) := by
  rw [continuousAt_iff_ultrafilter]
  intro 𝒰 h𝒰
  have h1 : Tendsto (fun p : ℂ × ℂ => p.1) 𝒰 (𝓝 μ₀) := (continuous_fst.tendsto (μ₀, b₀)).mono_left h𝒰
  have h2 : Tendsto (fun p : ℂ × ℂ => p.2) 𝒰 (𝓝 b₀) := (continuous_snd.tendsto (μ₀, b₀)).mono_left h𝒰
  have hev : ∀ᶠ p : ℂ × ℂ in 𝒰, p.1 ∈ ball (0 : ℂ) 1 := h1.eventually (isOpen_ball.mem_nhds hμ₀)
  have hc : Tendsto (fun p : ℂ × ℂ => ψ p.1) 𝒰 (𝓝 (ψ μ₀)) :=
    ((hψ.continuousAt (isOpen_ball.mem_nhds hμ₀)).tendsto).comp h1
  have hμn : ‖μ₀‖ < 1 := by simpa using hμ₀
  obtain ⟨g, hg, hT⟩ := exists_limit_fun (φ := fun p : ℂ × ℂ => φ p.1) hn
    (hev.mono fun p hp => ⟨h p.1 hp, by simpa using hp⟩) hc
  have hN := NB.limit hn (hev.mono fun p hp => h p.1 hp) hc h1 hμn hg hT
  have h3 := tendsto_eval isOpen_ball hT hg hb₀ h2
  rwa [(h μ₀ hμ₀).unique hn hμn hN hb₀] at h3

/-- **Lemma 5.1(a)** for all parameters of the component, from `BasinFact`. `BasinFact` excludes the multiplier `0`; the coordinate at the
center is obtained as a limit. -/
theorem exists_NB (hB : BasinFact) {ψ : ℂ → ℂ} {n : ℕ} (hn : 0 < n) (hψ : ContinuousOn ψ (ball 0 1))
    (hcyc : ∀ μ : ℂ, ‖μ‖ < 1 → ∃ z, minimalPeriod (f (ψ μ)) z = n ∧ m n (ψ μ) z = μ) :
    ∃ φ : ℂ → ℂ → ℂ, ∀ μ ∈ ball (0 : ℂ) 1, NB (ψ μ) n μ (φ μ) := by
  have h1 : ∀ μ ∈ ball (0 : ℂ) 1, μ ≠ 0 → ∃ φ, NB (ψ μ) n μ φ := fun μ hμ h0 => by
    have hμn : ‖μ‖ < 1 := by simpa using hμ
    obtain ⟨z, hz, hzm⟩ := hcyc μ hμn
    obtain ⟨φ, hφ⟩ := hB (ψ μ) z n hn hz (by rw [hzm]; exact norm_pos_iff.2 h0) (by rwa [hzm])
    rw [hzm] at hφ
    obtain ⟨ω, -, h⟩ := hφ.normalize hμn
    exact ⟨_, h⟩
  have h2 : ∃ φ, NB (ψ 0) n 0 φ := by
    have : ∀ μ, ∃ φ, μ ∈ ball (0 : ℂ) 1 → μ ≠ 0 → NB (ψ μ) n μ φ := fun μ => by
      by_cases h : μ ∈ ball (0 : ℂ) 1 ∧ μ ≠ 0
      · obtain ⟨φ, hφ⟩ := h1 μ h.1 h.2; exact ⟨φ, fun _ _ => hφ⟩
      · exact ⟨0, fun a b => absurd ⟨a, b⟩ h⟩
    choose φ hφ using this
    set 𝒰 := Ultrafilter.of (𝓝[≠] (0 : ℂ))
    have hU : (𝒰 : Filter ℂ) ≤ 𝓝[≠] 0 := Ultrafilter.of_le _
    have hU0 : Tendsto (fun μ : ℂ => μ) 𝒰 (𝓝 0) := hU.trans nhdsWithin_le_nhds
    have hc := ((hψ.continuousAt (isOpen_ball.mem_nhds NB.zmem)).tendsto).comp hU0
    have hev : ∀ᶠ μ in (𝒰 : Filter ℂ), NB (ψ μ) n μ (φ μ) ∧ ‖μ‖ < 1 := by
      filter_upwards [hU self_mem_nhdsWithin, hU0.eventually (isOpen_ball.mem_nhds NB.zmem)] with μ a b
      exact ⟨hφ μ b a, by simpa using b⟩
    obtain ⟨g, hg, hT⟩ := exists_limit_fun hn hev hc
    exact ⟨g, NB.limit hn (hev.mono fun _ h => h.1) hc hU0 (by simp) hg hT⟩
  have h3 : ∀ μ, ∃ φ, μ ∈ ball (0 : ℂ) 1 → NB (ψ μ) n μ φ := fun μ => by
    by_cases h : μ ∈ ball (0 : ℂ) 1
    · by_cases h0 : μ = 0
      · subst h0; obtain ⟨φ, hφ⟩ := h2; exact ⟨φ, fun _ => hφ⟩
      · obtain ⟨φ, hφ⟩ := h1 μ h h0; exact ⟨φ, fun _ => hφ⟩
    · exact ⟨0, fun a => absurd a h⟩
  choose φ hφ using h3
  exact ⟨φ, hφ⟩

end MLC.AMap
