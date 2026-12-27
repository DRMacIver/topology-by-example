/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Centers.Closing
public import MLC.Centers.Pairs

@[expose] public section

/-! # Centers, Side

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section
open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ENNReal NNReal unitInterval

namespace MLC.Centers
open MLC.Delay MLC.FinOrb

/-! ## The landing point stays on the boundary of the basin

The paper takes this from [Jas26b, Lemma 5.1(c)]. Here it is proved from the holomorphic motion of the external coordinate (`MotionExt`). -/

section
variable {Y : ℂ → ℂ → ℂ}

/-- a homeomorphism that commutes with the external coordinates maps the basin of `0` to the basin of `0` -/
lemma homeo_front (hY : Ext Y) {h : ℂ ≃ₜ ℂ} {c c' : ℂ} (h0 : Gr c 0 = 0) (h0' : Gr c' 0 = 0) (hext : ∀ v : ℂ, 1 < ‖v‖ → h (Y v c) = Y v c') (hz : h 0 = 0)
    (hK0 : (0 : ℂ) ∈ intK c) : h '' frontier (basin c 0) = frontier (basin c' 0) := by
  have hlog : ∀ v : ℂ, 1 < ‖v‖ → Gr c 0 < Real.log ‖v‖ ∧ Gr c' 0 < Real.log ‖v‖ := fun v hv => by
    rw [h0, h0']; exact ⟨Real.log_pos hv, Real.log_pos hv⟩
  have hK : h '' {z | Gr c z = 0} = {z | Gr c' z = 0} := by
    ext z
    constructor
    · rintro ⟨z, hz, rfl⟩
      by_contra hne
      have h1 : 0 < Gr c' (h z) := lt_of_le_of_ne (Gr_nonneg _ _) (Ne.symm hne)
      obtain ⟨v, hv, h2⟩ := hY.surj c' (h z) (by rwa [h0'])
      rw [← hext v hv] at h2
      have h3 := h.injective h2
      have h4 := hY.gr v c hv (hlog v hv).1
      rw [h3, show Gr c z = 0 from hz] at h4
      linarith [Real.log_pos hv]
    · intro hz
      obtain ⟨z', rfl⟩ := h.surjective z
      refine mem_image_of_mem _ ?_
      by_contra hne
      have h1 : 0 < Gr c z' := lt_of_le_of_ne (Gr_nonneg _ _) (Ne.symm hne)
      obtain ⟨v, hv, h2⟩ := hY.surj c z' (by rwa [h0])
      have h4 := hY.gr v c' hv (hlog v hv).2
      rw [← hext v hv, h2, show Gr c' (h z') = 0 from hz] at h4
      linarith [Real.log_pos hv]
  have hI : h '' intK c = intK c' := by unfold intK; rw [h.image_interior, hK]
  have hB : h '' basin c 0 = basin c' 0 := by
    have h1 := h.image_connectedComponentIn hK0
    rw [hI, hz] at h1; exact h1
  rw [h.image_frontier, hB]

lemma homeo_lands {h : ℂ ≃ₜ ℂ} {c c' : ℂ} (hext : ∀ v : ℂ, 1 < ‖v‖ → h (Y v c) = Y v c') {ϑ : ℝ} {x : ℂ} (hx : Lands Y c ϑ x) : Lands Y c' ϑ (h x) :=
  ((h.continuous.tendsto x).comp hx).congr fun d => hext _ (one_lt_wd ϑ d)

/-- the ray of angle `ϑ` lands on the boundary of the basin of `0` -/
def LandsBd (Y : ℂ → ℂ → ℂ) (ϑ : ℝ) (c : ℂ) : Prop := ∃ x, Lands Y c ϑ x ∧ x ∈ frontier (basin c 0)

/-- this property does not change in a hyperbolic component -/
theorem lands_bd (hM : MotionExt) (hY : Ext Y) {ψ : ℂ → ℂ} (hψ : DifferentiableOn ℂ ψ (ball 0 1)) (hG : ∀ μ ∈ ball (0 : ℂ) 1, Gr (ψ μ) 0 = 0)
    (hK : ∀ μ ∈ ball (0 : ℂ) 1, (0 : ℂ) ∈ intK (ψ μ)) (ϑ : ℝ) {μ₁ μ₂ : ℂ} (h1 : μ₁ ∈ ball (0 : ℂ) 1) (h2 : μ₂ ∈ ball (0 : ℂ) 1) :
    LandsBd Y ϑ (ψ μ₁) ↔ LandsBd Y ϑ (ψ μ₂) := by
  have loc : ∀ μ₁ ∈ ball (0 : ℂ) 1, ∀ μ₂ ∈ ball μ₁ (1 - ‖μ₁‖), LandsBd Y ϑ (ψ μ₁) ↔ LandsBd Y ϑ (ψ μ₂) := fun μ₁ h1 μ₂ h2 => by
    have hr : 0 < 1 - ‖μ₁‖ := by rw [mem_ball_zero_iff] at h1; linarith
    have hsub : ball μ₁ (1 - ‖μ₁‖) ⊆ ball (0 : ℂ) 1 := ball_subset_ball' (by rw [dist_zero_right]; linarith)
    have hlog : ∀ μ ∈ ball μ₁ (1 - ‖μ₁‖), ∀ v : ℂ, 1 < ‖v‖ → Gr (ψ μ) 0 < Real.log ‖v‖ := fun μ hμ v hv => by
      rw [hG μ (hsub hμ)]; exact Real.log_pos hv
    have : Nonempty (Unit ⊕ {v : ℂ // 1 < ‖v‖}) := ⟨Sum.inl ()⟩
    obtain ⟨H, hH, -⟩ := motion_idx hM (J := Unit ⊕ {v : ℂ // 1 < ‖v‖}) (fun o μ => Sum.elim (fun _ => (0 : ℂ)) (fun v => Y v (ψ μ)) o) hr
      (by
        rintro (i | v)
        · exact differentiableOn_const _
        · intro μ hμ
          have h2 : DifferentiableAt ℂ ψ μ := hψ.differentiableAt (isOpen_ball.mem_nhds (hsub hμ))
          exact ((hY.diff v (ψ μ) v.2 (hlog μ hμ v v.2)).comp μ h2).differentiableWithinAt)
      (by
        have key : ∀ μ ∈ ball μ₁ (1 - ‖μ₁‖), ∀ v : {v : ℂ // 1 < ‖v‖}, (0 : ℂ) ≠ Y v (ψ μ) := fun μ hμ v h => by
          have h3 := hY.gr v (ψ μ) v.2 (hlog μ hμ v v.2)
          rw [← h, hG μ (hsub hμ)] at h3
          linarith [Real.log_pos v.2]
        rintro μ hμ (i | v) (j | v') h
        · rfl
        · exact absurd h (key μ hμ v')
        · exact absurd h.symm (key μ hμ v)
        · rw [Subtype.ext (hY.inj v v' (ψ μ) v.2 (hlog μ hμ v v.2) v'.2 (hlog μ hμ v' v'.2) h)])
    have hz : H μ₂ 0 = 0 := hH (Sum.inl ()) μ₂ h2
    have hext : ∀ v : ℂ, 1 < ‖v‖ → H μ₂ (Y v (ψ μ₁)) = Y v (ψ μ₂) := fun v hv => hH (Sum.inr ⟨v, hv⟩) μ₂ h2
    have hfr := homeo_front hY (hG μ₁ h1) (hG μ₂ (hsub h2)) hext hz (hK μ₁ h1)
    constructor
    · rintro ⟨x, a1, a2⟩
      exact ⟨H μ₂ x, homeo_lands hext a1, by rw [← hfr]; exact mem_image_of_mem _ a2⟩
    · rintro ⟨x, a1, a2⟩
      rw [← hfr] at a2
      obtain ⟨y, hy, rfl⟩ := a2
      refine ⟨y, ?_, hy⟩
      have := homeo_lands (h := (H μ₂).symm) (c := ψ μ₂) (c' := ψ μ₁) (fun v hv => by rw [Homeomorph.symm_apply_eq, hext v hv]) a1
      rwa [Homeomorph.symm_apply_apply] at this
  -- the ball is connected
  have hS : IsOpen {μ ∈ ball (0 : ℂ) 1 | LandsBd Y ϑ (ψ μ) ↔ LandsBd Y ϑ (ψ μ₁)} := isOpen_iff_mem_nhds.2 fun μ hμ => by
    have hr : 0 < 1 - ‖μ‖ := by have := mem_ball_zero_iff.1 hμ.1; linarith
    filter_upwards [ball_mem_nhds μ hr, isOpen_ball.mem_nhds hμ.1] with ν h3 h4 using ⟨h4, (loc μ hμ.1 ν h3).symm.trans hμ.2⟩
  have hS' : IsOpen {μ ∈ ball (0 : ℂ) 1 | ¬ (LandsBd Y ϑ (ψ μ) ↔ LandsBd Y ϑ (ψ μ₁))} := isOpen_iff_mem_nhds.2 fun μ hμ => by
    have hr : 0 < 1 - ‖μ‖ := by have := mem_ball_zero_iff.1 hμ.1; linarith
    filter_upwards [ball_mem_nhds μ hr, isOpen_ball.mem_nhds hμ.1] with ν h3 h4 using ⟨h4, fun h5 => hμ.2 ((loc μ hμ.1 ν h3).trans h5)⟩
  by_contra hcon
  obtain ⟨μ, -, h3, h4⟩ := (convex_ball (0 : ℂ) 1).isPreconnected _ _ hS hS' (fun μ hμ => by
    by_cases h : LandsBd Y ϑ (ψ μ) ↔ LandsBd Y ϑ (ψ μ₁)
    · exact Or.inl ⟨hμ, h⟩
    · exact Or.inr ⟨hμ, h⟩) ⟨μ₁, h1, h1, Iff.rfl⟩ ⟨μ₂, h2, h2, fun h => hcon h.symm⟩
  exact h4.2 h3.2

/-- the critical point is interior to the filled Julia set, in the whole component -/
lemma comp_intK (hco : CenterCoord) {κ : ℝ} {ψ : ℂ → ℂ} {n : ℕ} (hcomp : Comp κ ψ n) {a : ℂ → ℂ} {B : ℂ → ℕ → ℂ → ℂ} (hB : Charts ψ n a B) :
    ∀ μ ∈ ball (0 : ℂ) 1, (0 : ℂ) ∈ intK (ψ μ) := fun μ hμ => by
  have hn := hcomp.n_pos
  rcases eq_or_ne μ 0 with rfl | hne
  · obtain ⟨B₁, hB₁⟩ := hco _ _ (center_cycle hcomp)
    have h2 : B₁ 0 0 ∈ basin (ψ 0) 0 := by rw [← hB₁.img 0 hn]; exact mem_image_of_mem _ (mem_ball_self one_pos)
    rw [hB₁.zero 0 hn] at h2
    exact connectedComponentIn_subset _ _ h2
  · have hμ1 := mem_ball_zero_iff.1 hμ
    obtain ⟨q, hq0, hq1, hq⟩ := exists_q (norm_pos_iff.2 hne) hμ1
    exact zero_intK hB hn (norm_pos_iff.2 hne) hμ1 hq0 hq1 hq
end

/-! ## Section 10.2: `L103` from the dynamics at the root -/

/-- **The dynamics at the root of a satellite component of the chain**: the cycles and rays (`RootRays`; ACCEPTED, and NEW for the rays on the parabolic cycle)
and the parabolic model (`RootModel`; NEW: first half of [Jas26b, Lemma 10.2(b)]).
PROVED where used (`RootMap.rootFacts`); the labels give the origin. -/
def RootFacts (κ C₁ : ℝ) : Prop := ∀ (Y : ℂ → ℂ → ℂ), Ext Y → ∀ (p : ℕ) (ψp ψ : ℂ → ℂ) (nm k : ℕ), Chain κ C₁ p ψp nm → Sat κ C₁ ψp ψ nm k → k ≤ p →
  RootRays Y (ψ 1) (k * nm) ∧ ∃ Φ₀, RootModel (ψ 1) (k * nm) Φ₀

/-- **[Jas26b, Section 10.2, Lemma 10.2(b) and Lemma 10.3]** -/
theorem L103_of (hM : MotionExt) (hco : CenterCoord) (hRL : RaysLand) {κ C₁ εF : ℝ} (hκ : 0 < κ) (hε0 : 0 < εF) (h41 : L41 κ εF) (hRF : RootFacts κ C₁) :
    L103 κ C₁ := by
  intro Y hY p ψp ψ nm k hch S hkp ξ hξ h11 ap Bp a B hBp hB B₁ hB₁ φ ϑ hpair
  obtain ⟨hRR, Φ₀, hRM⟩ := hRF Y hY p ψp ψ nm k hch S hkp
  have hk := S.two_le
  have hnm : 0 < nm := S.lt.1
  have hn : 0 < k * nm := Nat.mul_pos (by omega) hnm
  have hξ1 : ‖ξ‖ = 1 := hξ.norm'_eq_one (by omega)
  have hc := cc_cont hκ S.par S.comp hξ1 h11
  have hc0 : cc ψp ψ ξ 0 = ψ 1 := by rw [cc_pos h11 le_rfl, rs_zero, ofReal_one]
  have hc1 : cc ψp ψ ξ 1 = ψ 0 := by rw [cc_pos h11 zero_le_one, show rs 1 = 0 by simp [rs], ofReal_zero]
  have hG0 : Gr (ψ 0) 0 = 0 := G_zero' hε0 h41 S.comp (by simp)
  -- the angle `ϑ` is periodic and not fixed by `2^n`
  obtain ⟨l, hl, e, he⟩ := hpair.per
  have hu := norm_uc φ
  have hret := fun j => center_ret hB₁ hn hu.le j
  have hx1 : (f (ψ 0))^[l * (k * nm)] (B₁ 0 (uc φ)) = B₁ 0 (uc φ) := by
    rw [hret, uc_pow]; congr 1; push_cast
    rw [show (2 : ℝ) ^ l * φ = φ + e by linarith, uc_add_int]
  have hpow : ∀ e : ℕ, uc φ ^ e ∈ closedBall (0 : ℂ) 1 := fun e => by rw [mem_closedBall_zero_iff, norm_pow, hu, one_pow]
  have hx1n : (f (ψ 0))^[k * nm] (B₁ 0 (uc φ)) ≠ B₁ 0 (uc φ) := fun h => by
    have h1 := hret 1
    rw [one_mul, h, pow_one] at h1
    have h2 := (hB₁.chart 0 hn).inj (by simpa using hpow 1) (hpow 2) h1
    have h3 : uc φ ≠ 0 := norm_pos_iff.1 (by rw [hu]; exact one_pos)
    have h4 : uc φ = 1 := by
      have : uc φ * (uc φ - 1) = 0 := by linear_combination -h2
      exact sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_left h3)
    obtain ⟨m, hm⟩ := uc_eq (a := φ) (b := 0) (by rw [h4, uc]; simp)
    exact hpair.ne m (by linarith)
  -- the landing point at the center is a boundary point, so it is not on the superattracting cycle, and it repels
  have hfr : B₁ 0 (uc φ) ∈ frontier (basin (ψ 0) 0) := by
    have h4 : B₁ 0 (uc φ) ∈ closure (basin (ψ 0) 0) := by
      rw [← hB₁.img 0 hn]
      have h5 : uc φ ∈ closure (ball (0 : ℂ) 1) := by rw [closure_ball _ one_ne_zero]; simpa using hpow 1
      exact (((hB₁.chart 0 hn).cont (uc φ) (by simpa using hpow 1)).mono ball_subset_closedBall).mem_closure_image h5
    refine ⟨h4, ?_⟩
    rw [(isOpen_basin _ _).interior_eq, ← hB₁.img 0 hn]
    rintro ⟨b, hb, h5⟩
    have := (hB₁.chart 0 hn).inj (ball_subset_closedBall hb) (by simpa using hpow 1) h5
    rw [this, mem_ball_zero_iff, hu] at hb; exact lt_irrefl _ hb
  have hcy := center_cycle S.comp
  have hrep : 1 < ‖deriv (f (ψ 0))^[l * (k * nm)] (B₁ 0 (uc φ))‖ := AMap.repelling (c := ψ 0) (w := 0) (n := k * nm) hn (Nat.mul_pos hl hn) hcy.fix
    (by change ‖deriv (f (ψ 0))^[k * nm] 0‖ < 1; rw [hcy.mult, norm_zero]; exact one_pos) hx1 fun i hi => bdry_notMem hfr (by
      rw [← hi]; exact iter_intK (comp_intK hco S.comp hB 0 (mem_ball_self one_pos)) i)
  obtain ⟨m, hm, hϑ⟩ := (hRL Y hY (ψ 0) hG0 ϑ).2 _ _ (Nat.mul_pos hl hn) hx1 (Or.inl hrep) hpair.land
  have hϑn : ¬ ∃ a : ℤ, 2 ^ (k * nm) * ϑ - ϑ = a := fun h => hx1n (lands_fix hY hG0 h hpair.land)
  have h1 : ∀ x, Lands Y (cc ψp ψ ξ 1) ϑ x → (f (cc ψp ψ ξ 1))^[k * nm] x ≠ x := fun x hx => by
    rw [hc1] at hx ⊢; rw [tendsto_nhds_unique hx hpair.land]; exact hx1n
  obtain ⟨x, hland, hxc, hcont, hper⟩ := rays_follow hκ hε0 h41 S.par S.comp hξ1 h11 hRL hY hRR hm hϑ hϑn h1
  have hxm : ∀ s ∈ Icc (-1 : ℝ) 1, (f (cc ψp ψ ξ s))^[m * (k * nm)] (x s) = x s := fun s hs => by
    rw [Function.iterate_mul]; exact Function.iterate_fixed (hper s hs).1 _
  have R : Root ψp ψ nm k ξ Bp B Φ₀ := ⟨hk, hξ, hnm, ⟨ap, hBp⟩, ⟨a, hB⟩, hc, by rw [hc0]; exact hRM⟩
  -- the boundary for `s > 0`
  have hdiff : ∀ {ψ : ℂ → ℂ} {n : ℕ}, Comp κ ψ n → DifferentiableOn ℂ ψ (ball 0 1) := fun hcomp μ hμ =>
    (hcomp.analytic (by rw [mem_ball_zero_iff] at hμ; linarith)).differentiableAt.differentiableWithinAt
  have hGb : ∀ {ψ : ℂ → ℂ} {n : ℕ}, Comp κ ψ n → ∀ μ ∈ ball (0 : ℂ) 1, Gr (ψ μ) 0 = 0 := fun hcomp μ hμ =>
    G_zero' hε0 h41 hcomp (mem_ball_zero_iff.1 hμ).le
  have hrsb : ∀ s : ℝ, s ∈ Icc (-1 : ℝ) 1 → s ≠ 0 → ‖((rs s : ℝ) : ℂ)‖ < 1 := fun s hs h0 => by
    rw [norm_real, Real.norm_of_nonneg (rs_mem' hs).1]; exact rs_lt' h0
  have hbpos : ∀ s : ℝ, 0 < s → s ≤ 1 → x s ∈ frontier (basin (cc ψp ψ ξ s) 0) := fun s h0 h2 => by
    have hs : s ∈ Icc (-1 : ℝ) 1 := ⟨by linarith, h2⟩
    have h3 : LandsBd Y ϑ (ψ 0) := ⟨B₁ 0 (uc φ), hpair.land, hfr⟩
    obtain ⟨y, h4, h5⟩ := (lands_bd hM hY (hdiff S.comp) (hGb S.comp) (comp_intK hco S.comp hB) ϑ (mem_ball_self one_pos)
      (mem_ball_zero_iff.2 (hrsb s hs h0.ne'))).1 h3
    have h6 := hland s hs
    rw [cc_pos h11 h0.le] at h6 ⊢
    rwa [tendsto_nhds_unique h6 h4]
  -- the coordinates `v(x_s)` and `v_*`
  have hv : ∀ s : ℝ, ∃ v : ℂ, 0 < s → s < 1 → v.im = 0 ∧ (∀ i, (Gs ξ k s)^[i] v ≠ 0) ∧ (Gs ξ k s)^[m] v = v ∧ Phs Bp B ξ s v = x s := fun s => by
    by_cases hs : 0 < s ∧ s < 1
    · have hs' : s ∈ Icc (-1 : ℝ) 1 := ⟨by linarith [hs.1], hs.2.le⟩
      have a1 := hbpos s hs.1 hs.2.le
      have a2 := hxm s hs'
      have a3 := (hper s hs').2.2
      rw [cc_pos h11 hs.1.le] at a1 a2 a3
      obtain ⟨v, hv⟩ := coord_pos (ξ := ξ) (Bp := Bp) hB hn hs.1 hs.2 hm a1 a2 a3
      exact ⟨v, fun _ _ => hv⟩
    · exact ⟨0, fun h1 h2 => absurd ⟨h1, h2⟩ hs⟩
  choose v hv using hv
  set 𝒰 : Ultrafilter ℝ := Ultrafilter.of (𝓝[>] (0 : ℝ)) with h𝒰d
  have h𝒰 : (𝒰 : Filter ℝ) ≤ 𝓝[>] 0 := Ultrafilter.of_le _
  have hvU : ∀ᶠ s in (𝒰 : Filter ℝ), (v s).im = 0 ∧ (∀ i, (Gs ξ k s)^[i] (v s) ≠ 0) ∧ (Gs ξ k s)^[m] (v s) = v s ∧ Phs Bp B ξ s (v s) = x s := by
    filter_upwards [h𝒰 (Ioo_mem_nhdsGT one_pos)] with s hs using hv s hs.1 hs.2
  obtain ⟨vs, him, hvs, hv0, hvfix⟩ := exists_vstar hk hξ hm 𝒰 h𝒰 (v := v) (by filter_upwards [hvU] with s hs using ⟨hs.1, hs.2.1, hs.2.2.1⟩)
  have hloc := fun (ε : ℝ) (hε : 0 < ε) => R.local_paths (by rw [hc0]; exact hRR.cycles) hm hxc hxm 𝒰 h𝒰 (v := v)
    (by filter_upwards [hvU] with s hs using hs.2.2) hvs him hv0 hvfix hε
  have hvsr : ((vs.re : ℝ) : ℂ) = vs := ofReal_re_eq him
  -- the boundary for small `|s|`, and then for all `s < 0`
  obtain ⟨δ, hδ, hsmall⟩ : ∃ δ > 0, ∀ s : ℝ, |s| < δ → x s ∈ frontier (basin (cc ψp ψ ξ s) 0) := by
    obtain ⟨δ, ϖ, h2, h3, -, h4, -, h5, -⟩ := hloc 1 one_pos
    refine ⟨δ, h2, fun s hs => ?_⟩
    rw [← h5 s (abs_lt.1 hs)]
    exact R.front (hs.trans h3) (h4 s (abs_lt.1 hs)).2.2
  have hbneg : ∀ s : ℝ, -1 ≤ s → s < 0 → x s ∈ frontier (basin (cc ψp ψ ξ s) 0) := fun s h2 h0 => by
    have hs : s ∈ Icc (-1 : ℝ) 1 := ⟨h2, by linarith⟩
    have hmin : 0 < min (δ / 2) 1 := by positivity
    set s' : ℝ := -(min (δ / 2) 1) with hs'
    have a0 : s' < 0 := by linarith
    have a1 : s' ∈ Icc (-1 : ℝ) 1 := ⟨by linarith [min_le_right (δ / 2) 1], by linarith⟩
    have a2 := hsmall s' (by rw [abs_of_neg a0]; linarith [min_le_left (δ / 2) 1])
    have hcs : ∀ s : ℝ, s < 0 → cc ψp ψ ξ s = ψp (rs s * ξ) := fun s h => by rw [cc, ite_eq_left h.le]
    have hbl : ∀ s : ℝ, s ∈ Icc (-1 : ℝ) 1 → s < 0 → (rs s * ξ : ℂ) ∈ ball (0 : ℂ) 1 := fun s h h' => by
      rw [mem_ball_zero_iff, norm_mul, hξ1, mul_one]; exact hrsb s h h'.ne
    have a3 := hland s' a1
    rw [hcs s' a0] at a2 a3
    obtain ⟨y, h4, h5⟩ := (lands_bd hM hY (hdiff S.par) (hGb S.par) (comp_intK hco S.par hBp) ϑ (hbl s' a1 a0) (hbl s hs h0)).1 ⟨_, a3, a2⟩
    have h6 := hland s hs
    rw [hcs s h0] at h6 ⊢
    rwa [tendsto_nhds_unique h6 h4]
  refine ⟨x, Φ₀, vs.re, hland, hcont, fun s hs => ⟨(hper s hs).2.2, m, hm, hxm s hs⟩, fun s hs => ?_, R.model.hp.diff,
    R.model.hp.inj.mono fun v hv => show 0 ≤ v.im from le_of_lt hv, R.model.hp.img, R.model.base, R.model.conj, R.lim, R.model.phases, fun ε hε => ?_⟩
  · rcases lt_trichotomy s 0 with h | h | h
    · exact hbneg s hs.1 h
    · exact hsmall s (by rw [h, abs_zero]; exact hδ)
    · exact hbpos s h hs.2
  · obtain ⟨δ, ϖ, h2, h3, h4, h5, h6, h7, h8⟩ := hloc ε hε
    rw [hvsr]
    refine ⟨δ, ϖ, h2, h4, h5, h6, fun s hs h0 => ?_, h8⟩
    have := h7 s hs
    rwa [Ph0, ite_eq_right h0] at this

end MLC.Centers
end
