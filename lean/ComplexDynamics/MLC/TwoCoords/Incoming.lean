/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.TwoCoords.Charts

@[expose] public section

/-! # TwoCoords, Incoming

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real UpperHalfPlane

namespace MLC.Two
open MLC.Passage

lemma open_image' {φ : ℂ → ℂ} {U V : Set ℂ} (hU : IsOpen U) (hd : DifferentiableOn ℂ φ U) (hi : InjOn φ U)
    (hV : IsOpen V) (hVU : V ⊆ U) : IsOpen (φ '' V) := by
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨w, hw, rfl⟩
  have h1 := Koebe.deriv_ne_zero_of_injOn hU hd hi (hVU hw)
  have h2 := (hd.analyticOnNhd hU w (hVU hw)).hasStrictDerivAt.map_nhds_eq h1
  rw [← h2]; exact image_mem_map (hV.mem_nhds hw)

/-- A small error on a disk is a small perturbation in the Lipschitz sense on the half disk. -/
lemma cauchy_lip {E : ℂ → ℂ} {p : ℂ} {ρ ε : ℝ} (hρ : 0 < ρ) (hd : DifferentiableOn ℂ E (ball p (2 * ρ)))
    (hE : ∀ x ∈ ball p (2 * ρ), ‖E x‖ ≤ ε) {x y : ℂ} (hx : x ∈ ball p ρ) (hy : y ∈ ball p ρ) :
    ‖E x - E y‖ ≤ 2 * ε / ρ * ‖x - y‖ := by
  refine Convex.norm_image_sub_le_of_norm_deriv_le (𝕜 := ℂ) (s := ball p ρ) (fun z hz => ?_) (fun z hz => ?_)
    (convex_ball _ _) hy hx
  · exact (hd z (ball_subset_ball (by linarith) hz)).differentiableAt
      (isOpen_ball.mem_nhds (ball_subset_ball (by linarith) hz))
  · have hsub : closedBall z (ρ / 2) ⊆ ball p (2 * ρ) := fun w hw => by
      rw [mem_ball] at hz ⊢
      rw [mem_closedBall] at hw
      have := dist_triangle w z p; linarith
    have h1 := Complex.norm_deriv_le_of_forall_mem_sphere_norm_le (c := z) (f := E) (C := ε) (half_pos hρ)
      (hd.mono (by rw [closure_ball _ (half_pos hρ).ne']; exact hsub)).diffContOnCl
      fun w hw => hE w (hsub (sphere_subset_closedBall hw))
    refine h1.trans (le_of_eq ?_); field_simp

/-- Change of the chart from the turn `m` to the turn `j ≤ m`. -/
lemma Base.change {c : Comp} {C : ℝ} {j₀ : ℕ} (B : Base c C j₀) {j : ℕ} (hj : j₀ ≤ j) (i : ℕ)
    (hi : i * C0 / j ≤ 1 / 8) : ∃ t s : ℂ, (∀ x, c.ch (j + i) 0 x = c.ch j 0 (t + s * x)) ∧
      ‖t‖ ≤ 2 * (i * C0 / j) ∧ ‖s - 1‖ ≤ 4 * (i * C0 / j) := by
  have hj0 := B.pos0 hj
  have hC0 := C0_ge
  induction i with
  | zero => exact ⟨0, 1, by simp, by simp, by simp⟩
  | succ i ih =>
    set δ := C0 / j with hδ
    have hδ0 : 0 < δ := by positivity
    have e : ∀ i : ℕ, i * C0 / j = i * δ := fun i => by rw [hδ]; ring
    rw [e] at hi ⊢
    push_cast at hi ⊢
    obtain ⟨t, s, h1, h2, h3⟩ := ih (by rw [e]; nlinarith)
    rw [e] at h2 h3
    have h := B.est (j + i) (by omega)
    have hD : ∀ x : ℂ, ‖x‖ ≤ 1 → ‖c.D (j + i) 0 x‖ ≤ δ := fun x hx => (h.hD x hx).trans (by
      rw [hδ]; gcongr; have : (0 : ℝ) ≤ i := Nat.cast_nonneg i
      linarith)
    have d0 := hD 0 (by simp)
    have d1 := hD 1 (by simp)
    set d := c.D (j + i) 0 0
    set d' := c.D (j + i) 0 1
    have hs : ‖s‖ ≤ 3 / 2 := by
      have := norm_le_norm_add_norm_sub' s 1
      rw [norm_one] at this; nlinarith
    refine ⟨t + s * d, s * (1 + d' - d), fun x => ?_, ?_, ?_⟩
    · rw [← add_assoc, h.ch_succ, h1]; congr 1; simp only [d, d']; ring
    · refine (norm_add_le _ _).trans ?_
      rw [norm_mul]
      have : ‖s‖ * ‖d‖ ≤ 3 / 2 * δ := mul_le_mul hs d0 (norm_nonneg _) (by norm_num)
      linarith
    · have e2 : s * (1 + d' - d) - 1 = (s - 1) + s * (d' - d) := by ring
      rw [e2]
      refine (norm_add_le _ _).trans ?_
      rw [norm_mul]
      have h5 : ‖d' - d‖ ≤ 2 * δ := (norm_sub_le _ _).trans (by linarith)
      have : ‖s‖ * ‖d' - d‖ ≤ 3 / 2 * (2 * δ) := mul_le_mul hs h5 (norm_nonneg _) (by norm_num)
      linarith

/-- `cΩ` of Lemma 18.3. -/
noncomputable def cOm : ℝ := 1 / (8000 * C0)

lemma cOm_pos : 0 < cOm := by have := C0_ge; unfold cOm; positivity
lemma cOm_le : cOm ≤ 1 / 8000 := by
  have := C0_ge; unfold cOm; exact one_div_le_one_div_of_le (by norm_num) (by linarith)

/-- `Ω_a(r)`, the component of `ϕ⁻¹(D(a,r))` that contains `u_a` (Lemma 18.3). -/
noncomputable def Om (D : Set ℂ) (c : Comp) (a : ℕ) (r : ℝ) : Set ℂ :=
  connectedComponentIn {z ∈ D | c.phi z ∈ ball (a : ℂ) r} (c.u a 0)

namespace Loc
variable {R : Root} {c : Comp} {C : ℝ} {j₀ : ℕ} (L : Loc R c C j₀)
include L

/-- The position of `u_j` in the chart at the turn `a`. -/
lemma u_pos {a j : ℕ} (ha : 2 * j₀ ≤ a) (h : |(j : ℝ) - a| ≤ 2 * cOm * a) :
    ∃ x, c.u j 0 = c.ch a 0 x ∧ ‖x‖ ≤ 1 / 500 := by
  have ha0 : (0 : ℝ) < a := L.base.pos0 (by omega)
  have hC0 := C0_ge
  have hc1 := cOm_le
  have hc0 := cOm_pos
  have ec : cOm * C0 = 1 / 8000 := by unfold cOm; field_simp
  rcases le_total a j with haj | haj
  · obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le haj
    have h1 : (i : ℝ) ≤ 2 * cOm * a := by
      have := (le_abs_self _).trans h; push_cast at this; linarith
    have h2 : i * C0 / a ≤ 1 / 4000 := by
      rw [div_le_iff₀ ha0]
      calc (i : ℝ) * C0 ≤ 2 * cOm * a * C0 := mul_le_mul_of_nonneg_right h1 (by linarith)
        _ = 2 * (cOm * C0) * a := by ring
        _ = _ := by rw [ec]; ring
    obtain ⟨t, s, h3, h4, -⟩ := L.base.change (j := a) (by omega) i (by linarith)
    exact ⟨t, by rw [← Est.ch_zero, h3]; simp, by linarith⟩
  · obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le haj
    have h1 : (i : ℝ) ≤ 2 * cOm * (j + i : ℕ) := by
      have := (neg_abs_le _).trans' (neg_le_neg h); push_cast at this ⊢; linarith
    have hj : ((j + i : ℕ) : ℝ) ≤ 2 * j := by
      have : 2 * cOm * ((j + i : ℕ) : ℝ) ≤ 1 / 2 * ((j + i : ℕ) : ℝ) :=
        mul_le_mul_of_nonneg_right (by linarith) ha0.le
      push_cast at this h1 ⊢; linarith
    have hj1 : j₀ ≤ j := by
      have h2 : ((j + i : ℕ) : ℝ) ≤ ((2 * j : ℕ) : ℝ) := by push_cast at hj ⊢; linarith
      have h3 : j + i ≤ 2 * j := by exact_mod_cast h2
      omega
    have hj0 := L.base.pos0 hj1
    have h2 : i * C0 / j ≤ 1 / 2000 := by
      rw [div_le_iff₀ hj0]
      calc (i : ℝ) * C0 ≤ 2 * cOm * (2 * j) * C0 :=
            mul_le_mul_of_nonneg_right (h1.trans (mul_le_mul_of_nonneg_left hj (by linarith))) (by linarith)
        _ = 4 * (cOm * C0) * j := by ring
        _ = _ := by rw [ec]; ring
    obtain ⟨t, s, h3, h4, h5⟩ := L.base.change (j := j) hj1 i (by linarith)
    have hs : 1 / 2 ≤ ‖s‖ := by
      have := norm_sub_le s (s - 1)
      rw [sub_sub_cancel, norm_one] at this; linarith
    have hs0 : s ≠ 0 := by rw [← norm_pos_iff]; linarith
    refine ⟨-t / s, by rw [h3, ← Est.ch_zero]; congr 1; field_simp; ring, ?_⟩
    rw [norm_div, norm_neg, div_le_iff₀ (by linarith)]
    linarith

lemma ch_diffAt (j : ℕ) (x : ℂ) : DifferentiableAt ℂ (c.ch j 0) x := by
  have _ := L.one
  exact (c.ch_deriv j 0 x).differentiableAt

/-- `ϕ` in the chart at the turn `a`: holomorphic on `|x| < 1/200`, and `|ϕ(x) - ϕ(y)| ≥ 3a|x-y|` on the half disk. -/
lemma phi_chart {a : ℕ} (ha : j₀ ≤ a) (haC : 32000 * C ≤ a) :
    DifferentiableOn ℂ (fun x => c.phi (c.ch a 0 x)) (ball 0 (1 / 200)) ∧
    ∀ x ∈ ball (0 : ℂ) (1 / 400), ∀ y ∈ ball (0 : ℂ) (1 / 400),
      3 * a * ‖x - y‖ ≤ ‖c.phi (c.ch a 0 x) - c.phi (c.ch a 0 y)‖ := by
  have ha0 := L.base.pos0 ha
  have ha1 := L.base.pos ha
  have hd : DifferentiableOn ℂ (fun x => c.phi (c.ch a 0 x)) (ball 0 (1 / 200)) := fun x hx => by
    rw [mem_ball_zero_iff] at hx
    have h1 := (L.prop_18_2a.2.2.1 _ (L.disk a ha x (by linarith))).differentiableAt
      (L.open_D.mem_nhds (L.disk a ha x (by linarith)))
    exact (h1.comp x (L.ch_diffAt a x)).differentiableWithinAt
  refine ⟨hd, fun x hx y hy => ?_⟩
  set E : ℂ → ℂ := fun x => c.phi (c.ch a 0 x) - a - c.Ax a 0 x with hE
  have h200 : (1 / 200 : ℝ) = 2 * (1 / 400) := by norm_num
  have hEd : DifferentiableOn ℂ E (ball 0 (2 * (1 / 400))) := by
    rw [← h200]
    refine (hd.sub_const _).sub fun x hx => ?_
    rw [mem_ball_zero_iff] at hx
    exact ((L.est ha).Ax_deriv (mem_zero (by linarith))).differentiableAt.differentiableWithinAt
  have h1 := cauchy_lip (by norm_num) hEd (ε := 2 * C / a) (fun x hx => by
    rw [← h200, mem_ball_zero_iff] at hx; exact L.prop_18_2b ha hx) hx hy
  have h2 := ((L.est ha).Ax_lips ha0 (v0 a) (ball_subset_ball (by norm_num) hx) (ball_subset_ball (by norm_num) hy)).1
  have h3 : 2 * (2 * C / a) / (1 / 400) ≤ 1 / 10 * a := by
    have e : 2 * (2 * C / a) / (1 / 400) = 1600 * C / a := by ring
    rw [e, div_le_iff₀ ha0]
    nlinarith
  have h4 : ‖c.Ax a 0 x - c.Ax a 0 y‖ ≤ ‖c.phi (c.ch a 0 x) - c.phi (c.ch a 0 y)‖ + ‖E x - E y‖ := by
    have e : c.Ax a 0 x - c.Ax a 0 y = (c.phi (c.ch a 0 x) - c.phi (c.ch a 0 y)) - (E x - E y) := by
      simp only [hE]; ring
    rw [e]; exact norm_sub_le _ _
  have h5 := mul_le_mul_of_nonneg_right h3 (norm_nonneg (x - y))
  have h6 : 3.1 * a * ‖x - y‖ ≤ π * a * ‖x - y‖ := by
    gcongr; linarith [Real.pi_gt_d2]
  linarith

/-- **Lemma 18.3(a)**: for `a ≥ aΩ` and `0 < r ≤ 2 cΩ a` the map `ϕ` takes `Ω_a(r)` conformally onto `D(a,r)`, and
`Ω_a(r)` lies in the disk `|x| < 1/400` of the chart at the turn `a` (`rϕ = 1/200`). -/
theorem lemma_18_3a {a : ℕ} (ha : 2 * j₀ ≤ a) (haC : 32000 * C ≤ a) {r : ℝ} (hr : 0 < r) (hra : r ≤ 2 * cOm * a) :
    IsOpen (Om (R.D 0) c a r) ∧ Om (R.D 0) c a r ⊆ R.D 0 ∧ c.u a 0 ∈ Om (R.D 0) c a r ∧
    InjOn c.phi (Om (R.D 0) c a r) ∧ c.phi '' Om (R.D 0) c a r = ball (a : ℂ) r ∧
    Om (R.D 0) c a r = c.ch a 0 '' {x ∈ ball (0 : ℂ) (1 / 400) | c.phi (c.ch a 0 x) ∈ ball (a : ℂ) r} := by
  have ha1 : j₀ ≤ a := by omega
  have ha0 := L.base.pos0 ha1
  obtain ⟨hd, hlip⟩ := L.phi_chart ha1 haC
  set h : ℂ → ℂ := fun x => c.phi (c.ch a 0 x) with hh
  have hE := L.est ha1
  have h0 : h 0 = a := by
    have := L.prop_18_2a.2.2.2.2.2 a
    rw [← L.u_eq] at this
    simp only [hh, Est.ch_zero, this]
  have hinj : InjOn h (ball 0 (1 / 400)) := fun x hx y hy hxy => by
    have := hlip x hx y hy
    rw [show c.phi (c.ch a 0 x) = c.phi (c.ch a 0 y) from hxy, sub_self, norm_zero] at this
    exact sub_eq_zero.1 (norm_le_zero_iff.1 (by nlinarith [norm_nonneg (x - y)]))
  have hd' : DifferentiableOn ℂ h (ball 0 (1 / 400)) := hd.mono (ball_subset_ball (by norm_num))
  -- everything happens in the closed disk of radius `1/500`
  have hr' : r ≤ a / 4000 := by have := cOm_le; nlinarith
  have hsmall : ∀ x ∈ ball (0 : ℂ) (1 / 400), h x ∈ closedBall (a : ℂ) r → x ∈ closedBall (0 : ℂ) (1 / 500) := by
    intro x hx hx2
    have h1 := hlip x hx 0 (mem_ball_self (by norm_num))
    change _ ≤ ‖h x - h 0‖ at h1
    rw [mem_closedBall, dist_eq_norm] at hx2
    rw [h0, sub_zero] at h1
    rw [mem_closedBall_zero_iff]
    have h2 : 3 * a * ‖x‖ ≤ a / 4000 := h1.trans (hx2.trans hr')
    by_contra hlt
    push Not at hlt
    nlinarith
  have hsub : closedBall (0 : ℂ) (1 / 500) ⊆ ball 0 (1 / 400) := closedBall_subset_ball (by norm_num)
  have hK : IsCompact (h '' closedBall 0 (1 / 500)) :=
    (isCompact_closedBall _ _).image_of_continuousOn (hd'.continuousOn.mono hsub)
  have himo : IsOpen (h '' ball 0 (1 / 400)) := open_image' isOpen_ball hd' hinj isOpen_ball Subset.rfl
  have hsurj : ball (a : ℂ) r ⊆ h '' ball 0 (1 / 400) := by
    refine (convex_ball (a : ℂ) r).isPreconnected.subset_left_of_subset_union
      (himo) (isOpen_ball.inter hK.isClosed.isOpen_compl) ?_ ?_ ?_ (v := ball (a : ℂ) r ∩ (h '' closedBall 0 (1 / 500))ᶜ)
    · rw [disjoint_left]; rintro _ ⟨x, hx, rfl⟩ ⟨h1, h2⟩
      exact h2 ⟨x, hsmall x hx (ball_subset_closedBall h1), rfl⟩
    · intro w hw
      by_cases h1 : w ∈ h '' closedBall 0 (1 / 500)
      · exact Or.inl (image_mono hsub h1)
      · exact Or.inr ⟨hw, h1⟩
    · exact ⟨a, mem_ball_self hr, 0, mem_ball_self (by norm_num), h0⟩
  set T : Set ℂ := {x ∈ ball (0 : ℂ) (1 / 400) | h x ∈ ball (a : ℂ) r} with hT
  have hTo : IsOpen T := hd'.continuousOn.isOpen_inter_preimage isOpen_ball isOpen_ball
  -- `T` is connected
  set g := Function.invFunOn h (ball 0 (1 / 400)) with hg
  have g1 : ∀ w ∈ ball (a : ℂ) r, g w ∈ ball (0 : ℂ) (1 / 400) ∧ h (g w) = w := fun w hw =>
    ⟨Function.invFunOn_mem (hsurj hw), Function.invFunOn_eq (hsurj hw)⟩
  have hgc : ContinuousOn g (ball (a : ℂ) r) := by
    have : LipschitzOnWith (Real.toNNReal (1 / (3 * a))) g (ball (a : ℂ) r) := by
      refine LipschitzOnWith.of_dist_le_mul fun x hx y hy => ?_
      have h1 := hlip _ (g1 x hx).1 _ (g1 y hy).1
      change _ ≤ ‖h (g x) - h (g y)‖ at h1
      rw [(g1 x hx).2, (g1 y hy).2] at h1
      rw [Real.coe_toNNReal _ (by positivity), dist_eq_norm, dist_eq_norm, div_mul_eq_mul_div, one_mul,
        le_div_iff₀ (by positivity)]
      linarith
    exact this.continuousOn
  have hTg : T = g '' ball (a : ℂ) r := by
    ext x; constructor
    · rintro ⟨hx, hx2⟩
      exact ⟨h x, hx2, hinj (g1 _ hx2).1 hx (g1 _ hx2).2⟩
    · rintro ⟨w, hw, rfl⟩; exact ⟨(g1 w hw).1, by rw [(g1 w hw).2]; exact hw⟩
  have hTc : IsPreconnected T := by
    rw [hTg]; exact (convex_ball _ _).isPreconnected.image _ hgc
  -- the chart
  have hchc : Continuous (c.ch a 0) := continuous_iff_continuousAt.2 fun x => (L.ch_diffAt a x).continuousAt
  have hcho : ∀ U : Set ℂ, IsOpen U → IsOpen (c.ch a 0 '' U) := fun U hU => by
    have : c.ch a 0 '' U = (fun z => (z - c.u a 0) / c.e a 0) ⁻¹' U := by
      ext z; constructor
      · rintro ⟨y, hy, rfl⟩; rw [mem_preimage, hE.pos_ch]; exact hy
      · intro h; exact ⟨_, h, hE.ch_pos z⟩
    rw [this]; exact hU.preimage (by fun_prop)
  have h0T : (0 : ℂ) ∈ T := ⟨mem_ball_self (by norm_num), by rw [h0]; exact mem_ball_self hr⟩
  have hTX : c.ch a 0 '' T ⊆ {z ∈ R.D 0 | c.phi z ∈ ball (a : ℂ) r} := by
    rintro _ ⟨x, ⟨hx, hx2⟩, rfl⟩
    rw [mem_ball_zero_iff] at hx
    exact ⟨L.disk a ha1 x (by linarith), hx2⟩
  have huX : c.u a 0 ∈ {z ∈ R.D 0 | c.phi z ∈ ball (a : ℂ) r} := by
    rw [← Est.ch_zero]; exact hTX (mem_image_of_mem _ h0T)
  have hXo : IsOpen {z ∈ R.D 0 | c.phi z ∈ ball (a : ℂ) r} :=
    L.prop_18_2a.2.2.1.continuousOn.isOpen_inter_preimage L.open_D isOpen_ball
  have key : Om (R.D 0) c a r = c.ch a 0 '' T := by
    apply Subset.antisymm
    · have hKc : IsCompact (c.ch a 0 '' closedBall 0 (1 / 500)) := (isCompact_closedBall _ _).image hchc
      have h1 : Om (R.D 0) c a r ⊆ c.ch a 0 '' T := by
        refine isPreconnected_connectedComponentIn.subset_left_of_subset_union (hcho T hTo)
          (v := {z ∈ R.D 0 | c.phi z ∈ ball (a : ℂ) r} ∩ (c.ch a 0 '' closedBall 0 (1 / 500))ᶜ)
          (hXo.inter hKc.isClosed.isOpen_compl) ?_ ?_ ?_
        · rw [disjoint_left]; rintro _ ⟨x, hx, rfl⟩ ⟨-, h2⟩
          exact h2 ⟨x, hsmall x hx.1 (ball_subset_closedBall hx.2), rfl⟩
        · intro z hz
          have hzX := connectedComponentIn_subset _ _ hz
          by_cases h2 : z ∈ c.ch a 0 '' closedBall 0 (1 / 500)
          · obtain ⟨x, hx, rfl⟩ := h2
            exact Or.inl ⟨x, ⟨hsub hx, hzX.2⟩, rfl⟩
          · exact Or.inr ⟨hzX, h2⟩
        · exact ⟨c.u a 0, mem_connectedComponentIn huX, 0, h0T, Est.ch_zero⟩
      exact h1
    · refine (hTc.image _ hchc.continuousOn).subset_connectedComponentIn ⟨0, h0T, Est.ch_zero⟩ hTX
  refine ⟨hXo.connectedComponentIn, fun z hz => (connectedComponentIn_subset _ _ hz).1, mem_connectedComponentIn huX,
    ?_, ?_, key⟩
  · rw [key]; rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hxy
    rw [hinj hx.1 hy.1 hxy]
  · rw [key]; ext w; constructor
    · rintro ⟨_, ⟨x, hx, rfl⟩, rfl⟩; exact hx.2
    · intro hw
      exact ⟨_, ⟨g w, ⟨(g1 w hw).1, by rw [(g1 w hw).2]; exact hw⟩, rfl⟩, (g1 w hw).2⟩

/-- **Lemma 18.3(b)**: `u_j ∈ Ω_a(r)` for every integer `j` with `|j - a| < r`. -/
theorem lemma_18_3b {a : ℕ} (ha : 2 * j₀ ≤ a) (haC : 32000 * C ≤ a) {r : ℝ} (hr : 0 < r) (hra : r ≤ 2 * cOm * a)
    {j : ℕ} (hj : |(j : ℝ) - a| < r) : c.u j 0 ∈ Om (R.D 0) c a r := by
  obtain ⟨x, h1, h2⟩ := L.u_pos ha (hj.le.trans hra)
  rw [(L.lemma_18_3a ha haC hr hra).2.2.2.2.2, h1]
  refine ⟨x, ⟨by rw [mem_ball_zero_iff]; linarith, ?_⟩, rfl⟩
  rw [← h1, L.u_eq, L.prop_18_2a.2.2.2.2.2, mem_ball, dist_eq_norm]
  have : (j : ℂ) - a = ((j - a : ℝ) : ℂ) := by push_cast; ring
  rwa [this, Complex.norm_real]

/-- **Lemma 18.3(c)**: `Ω_{a'}(r') ⊂ Ω_a(r)` if `D(a',r') ⊂ D(a,r)`. -/
theorem lemma_18_3c {a a' : ℕ} (ha : 2 * j₀ ≤ a) (haC : 32000 * C ≤ a) {r r' : ℝ} (hr : 0 < r) (hra : r ≤ 2 * cOm * a)
    (hr' : 0 < r') (hsub : ball (a' : ℂ) r' ⊆ ball (a : ℂ) r) (ha' : c.u a' 0 ∈ Om (R.D 0) c a' r') :
    Om (R.D 0) c a' r' ⊆ Om (R.D 0) c a r := by
  have h1 : |(a' : ℝ) - a| < r := by
    have := hsub (mem_ball_self hr')
    rw [mem_ball, dist_eq_norm] at this
    have e : (a' : ℂ) - a = ((a' - a : ℝ) : ℂ) := by push_cast; ring
    rwa [e, Complex.norm_real] at this
  refine comp_mem_eq isPreconnected_connectedComponentIn ?_ ha' (L.lemma_18_3b ha haC hr hra h1)
  exact (connectedComponentIn_subset _ _).trans fun z hz => ⟨hz.1, hsub hz.2⟩

end Loc

end MLC.Two
