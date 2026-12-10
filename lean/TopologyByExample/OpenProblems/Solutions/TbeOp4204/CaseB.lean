/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4204.CaseA

/-!
# A disc with a spiral: closed sets missing the centre

Let the nonempty closed set `F` miss the centre `0` of the disc. Put `a = s 0 > 0` and
`ε = min (dist(0, F) / 2) (1/4)`, so that disc points with `‖z‖ < 2ε` are not in `F`. Following
the cited paper, the disc formula is
* `z ↦ γ (a (1 - ‖z‖/ε))` on the small disc `‖z‖ ≤ ε`, which is sent onto the initial piece
  `γ [0, a]` of the spiral, each circle `‖z‖ = r` to one point and the circle `‖z‖ = ε` to the
  centre;
* `z ↦ λ(‖z‖) z e^{is}` on `‖z‖ ≥ ε`, where `λ r = min (max (r/ε - 1) 0) 1`: the annulus
  `ε ≤ ‖z‖ ≤ 2ε` is stretched radially over the disc `‖z‖ ≤ 2ε` and the rest is rotated.
We write it as the single continuous formula `γ (a κ(‖z‖)) + (λ(‖z‖) z e^{is}, 0)` with
`κ r = max (1 - r/ε) 0`.

The resulting map is a continuous surjection whose fibres are points, except that the circle
`‖z‖ = ε (1 - τ/a)` is the fibre over `γ τ` for `0 ≤ τ < a`; its fixed points are exactly `F`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4204

section caseB

variable (F : Set X)

/-- The radius `ε = min (dist(0, F) / 2) (1/4)` of the small disc. -/
def eps : ℝ := min (infDist c0 F / 2) (1 / 4)

/-- The stretching factor `λ r = min (max (r/ε - 1) 0) 1`. -/
def lam (r : ℝ) : ℝ := min (max (r / eps F - 1) 0) 1

/-- The profile `κ r = max (1 - r/ε) 0` of the small disc. -/
def kap (r : ℝ) : ℝ := max (1 - r / eps F) 0

/-- The disc formula `γ (a κ(‖z‖)) + (λ(‖z‖) z e^{is}, 0)`. -/
def DeltaB (p : X) : E :=
  gam (spd F c0 * kap F ‖(p : E).1‖) +
    (((lam F ‖(p : E).1‖ : ℝ) : ℂ) * (p : E).1 * cis (spd F p), 0)

variable {F}

variable (hc : c0 ∉ F) (hF : IsClosed F) (hne : F.Nonempty)

section lemmas

include hc hF hne

theorem eps_pos : 0 < eps F := by
  have := (hF.notMem_iff_infDist_pos hne).1 hc
  unfold eps; exact lt_min (by linarith) (by norm_num)

theorem a_pos : 0 < spd F c0 := spd_pos hF hne hc

omit hc hF hne in
theorem eps_le : eps F ≤ 1 / 4 := min_le_right _ _

omit hc hF hne in
theorem two_eps_le : 2 * eps F ≤ infDist c0 F := by
  have := min_le_left (infDist c0 F / 2) (1 / 4); unfold eps; linarith

omit hc hF hne in
theorem notMem_of_norm_lt {p : X} (hp : (p : E).2 = 0) (hr : ‖(p : E).1‖ < 2 * eps F) :
    p ∉ F := by
  intro hpF
  have h1 := infDist_le_dist_of_mem hpF (x := c0)
  rw [dist_of_snd (by simp [c0]) hp] at h1
  have : ‖(c0 : E).1 - (p : E).1‖ = ‖(p : E).1‖ := by simp [c0]
  linarith [two_eps_le (F := F)]

theorem kap_eq_zero {r : ℝ} (hr : eps F ≤ r) : kap F r = 0 := by
  have := eps_pos hc hF hne
  unfold kap; refine max_eq_right ?_
  rw [sub_nonpos, le_div_iff₀ this]; linarith

theorem kap_of_le {r : ℝ} (hr : r ≤ eps F) : kap F r = 1 - r / eps F := by
  have := eps_pos hc hF hne
  unfold kap; refine max_eq_left ?_
  rw [sub_nonneg, div_le_one this]; exact hr

theorem lam_eq_zero {r : ℝ} (hr : r ≤ eps F) : lam F r = 0 := by
  have := eps_pos hc hF hne
  have h : r / eps F - 1 ≤ 0 := by rw [sub_nonpos, div_le_one this]; exact hr
  unfold lam; rw [max_eq_right h]; simp

theorem lam_eq_one {r : ℝ} (hr : 2 * eps F ≤ r) : lam F r = 1 := by
  have := eps_pos hc hF hne
  have h : 1 ≤ r / eps F - 1 := by rw [le_sub_iff_add_le, le_div_iff₀ this]; linarith
  unfold lam; rw [max_eq_left (by linarith)]; exact min_eq_right h

theorem lam_pos {r : ℝ} (hr : eps F < r) : 0 < lam F r := by
  have := eps_pos hc hF hne
  have h : 0 < r / eps F - 1 := by rw [sub_pos, one_lt_div this]; exact hr
  unfold lam; rw [max_eq_left h.le]; exact lt_min h one_pos

theorem lam_lt_one {r : ℝ} (hr : r < 2 * eps F) : lam F r < 1 := by
  have := eps_pos hc hF hne
  have h : r / eps F - 1 < 1 := by rw [sub_lt_iff_lt_add, div_lt_iff₀ this]; linarith
  unfold lam
  exact lt_of_le_of_lt (min_le_left _ _) (max_lt h one_pos)

omit hc hF hne in
theorem lam_nonneg (r : ℝ) : 0 ≤ lam F r := le_min (le_max_right _ _) zero_le_one

omit hc hF hne in
theorem lam_le_one (r : ℝ) : lam F r ≤ 1 := min_le_right _ _

theorem lam_mono {r₁ r₂ : ℝ} (h : r₁ ≤ r₂) : lam F r₁ ≤ lam F r₂ := by
  have := eps_pos hc hF hne
  unfold lam
  gcongr

theorem lam_mul_strictMono {r₁ r₂ : ℝ} (h1 : 0 ≤ r₁) (h : r₁ < r₂) (h2 : eps F < r₂) :
    lam F r₁ * r₁ < lam F r₂ * r₂ := by
  have hm := lam_mono hc hF hne h.le
  have hp := lam_pos hc hF hne h2
  calc lam F r₁ * r₁ ≤ lam F r₂ * r₁ := by gcongr
    _ < lam F r₂ * r₂ := by gcongr

omit hc hF hne in
theorem continuous_lam : Continuous (lam F) := by unfold lam; fun_prop

omit hc hF hne in
theorem continuous_kap : Continuous (kap F) := by unfold kap; fun_prop

end lemmas

include hc hF hne in
theorem discDataB : DiscData F (DeltaB F) where
  cont := by
    unfold DeltaB
    have hz : Continuous fun q : X ↦ (q : E).1 := by fun_prop
    have hn : Continuous fun q : X ↦ ‖(q : E).1‖ := by fun_prop
    refine (continuous_gam.comp (continuous_const.mul (continuous_kap.comp hn))).add ?_
    refine Continuous.prodMk ?_ continuous_const
    exact ((Complex.continuous_ofReal.comp (continuous_lam.comp hn)).mul hz).mul
      (continuous_cis.comp (continuous_spd F))
  centre := by
    have h0 : ‖(c0 : E).1‖ = 0 := by simp [c0]
    simp only [DeltaB, h0, kap_of_le hc hF hne (eps_pos hc hF hne).le,
      lam_eq_zero hc hF hne (eps_pos hc hF hne).le]
    simp [c0]
  boundary p _ h1 := by
    have he := eps_le (F := F)
    simp only [DeltaB, h1, kap_eq_zero hc hF hne (by linarith : eps F ≤ 1),
      lam_eq_one hc hF hne (by linarith : 2 * eps F ≤ 1)]
    simp [gam_zero]
  mem p hp := by
    rcases le_total ‖(p : E).1‖ (eps F) with h | h
    · simp only [DeltaB, lam_eq_zero hc hF hne h]
      simp only [Complex.ofReal_zero, zero_mul, Prod.mk_zero_zero, add_zero]
      refine gam_mem_XS (mul_nonneg (spd_nonneg F c0) (le_max_right _ _))
    · simp only [DeltaB, kap_eq_zero hc hF hne h, mul_zero, gam_zero, zero_add]
      refine Or.inl ⟨?_, rfl⟩
      change ‖((lam F ‖(p : E).1‖ : ℝ) : ℂ) * (p : E).1 * cis (spd F p)‖ ≤ 1
      rw [norm_mul, norm_mul, norm_cis, mul_one, Complex.norm_real, Real.norm_eq_abs,
        abs_of_nonneg (lam_nonneg _)]
      have := lam_le_one (F := F) ‖(p : E).1‖
      have := norm_le_one p
      nlinarith [norm_nonneg (p : E).1, lam_nonneg (F := F) ‖(p : E).1‖]

include hc hF hne

/-- The map on the small disc. -/
theorem fB_inner {p : X} (hp : (p : E).2 = 0) (hr : ‖(p : E).1‖ ≤ eps F) :
    fX (discDataB hc hF hne) p = gX (spd F c0 * (1 - ‖(p : E).1‖ / eps F)) := by
  have hu : 0 ≤ spd F c0 * (1 - ‖(p : E).1‖ / eps F) := by
    rw [← kap_of_le hc hF hne hr]; exact mul_nonneg (spd_nonneg F c0) (le_max_right _ _)
  refine Subtype.ext ?_
  rw [fX_disc_val _ hp, gX_val hu]
  simp only [DeltaB, lam_eq_zero hc hF hne hr, kap_of_le hc hF hne hr]
  simp

/-- The map outside the small disc. -/
theorem fB_outer {p : X} (hp : (p : E).2 = 0) (hr : eps F ≤ ‖(p : E).1‖) :
    (fX (discDataB hc hF hne) p : E) =
      (((lam F ‖(p : E).1‖ : ℝ) : ℂ) * (p : E).1 * cis (spd F p), 0) := by
  rw [fX_disc_val _ hp]
  simp only [DeltaB, kap_eq_zero hc hF hne hr, mul_zero, gam_zero, zero_add]

theorem norm_fB_outer {p : X} (hp : (p : E).2 = 0) (hr : eps F ≤ ‖(p : E).1‖) :
    ‖(fX (discDataB hc hF hne) p : E).1‖ = lam F ‖(p : E).1‖ * ‖(p : E).1‖ := by
  rw [fB_outer hc hF hne hp hr, norm_mul, norm_mul, norm_cis, mul_one, Complex.norm_real,
    Real.norm_eq_abs, abs_of_nonneg (lam_nonneg _)]

theorem fB_outer_snd {p : X} (hp : (p : E).2 = 0) (hr : eps F ≤ ‖(p : E).1‖) :
    (fX (discDataB hc hF hne) p : E).2 = 0 := by
  rw [fB_outer hc hF hne hp hr]

/-! ### Fixed points -/

theorem fixed_caseB : {p : X | fX (discDataB hc hF hne) p = p} = F := by
  have he := eps_pos hc hF hne
  have ha := a_pos hc hF hne
  ext p
  simp only [mem_ofPred_eq]
  rcases cases_point p with hp | ⟨t, ht, rfl⟩
  · set r := ‖(p : E).1‖ with hr_def
    by_cases h2 : r < 2 * eps F
    · refine iff_of_false ?_ (notMem_of_norm_lt hp h2)
      intro hfix
      rcases le_or_gt r (eps F) with h1 | h1
      · rw [fB_inner hc hF hne hp h1] at hfix
        have hu : 0 ≤ spd F c0 * (1 - r / eps F) := by
          rw [← kap_of_le hc hF hne h1]; exact mul_nonneg (spd_nonneg F c0) (le_max_right _ _)
        have h0 := eq_c0_of_snd hp hu hfix.symm
        rw [h0, gX_zero] at hfix
        have hr0 : r = 0 := by rw [hr_def, ← hfix]; simp [c0]
        rw [hr0, zero_div, sub_zero, mul_one] at h0
        exact ha.ne' h0
      · have hn := congrArg (fun q : X ↦ ‖(q : E).1‖) hfix
        rw [norm_fB_outer hc hF hne hp h1.le] at hn
        have hl := lam_lt_one hc hF hne h2
        have : 0 < r := he.trans h1
        nlinarith
    · push Not at h2
      have hl := lam_eq_one hc hF hne h2
      have hz : (p : E).1 ≠ 0 := by
        intro h; rw [hr_def, h, norm_zero] at h2; linarith
      constructor
      · intro hfix
        have h1 := congrArg (fun q : X ↦ (q : E).1) hfix
        rw [fB_outer hc hF hne hp (by linarith), hl, Complex.ofReal_one, one_mul] at h1
        have h3 : cis (spd F p) = 1 := mul_left_cancel₀ hz (h1.trans (mul_one _).symm)
        refine (spd_eq_zero_iff hF hne p).1 (eq_zero_of_cis_eq_one (spd_nonneg F p) ?_ h3)
        have := spd_le_half hne p; have := Real.two_le_pi; linarith
      · intro hpF
        refine Subtype.ext (Prod.ext ?_ ?_)
        · rw [fB_outer hc hF hne hp (by linarith), hl, (spd_eq_zero_iff hF hne p).2 hpF,
            cis_zero]
          simp
        · rw [fB_outer_snd hc hF hne hp (by linarith), hp]
  · rw [fX_gX_eq_iff _ ht, spd_eq_zero_iff hF hne]

/-! ### Surjectivity -/

theorem surjective_caseB : Function.Surjective (fX (discDataB hc hF hne)) := by
  have he := eps_pos hc hF hne
  have he4 := eps_le (F := F)
  have ha := a_pos hc hF hne
  intro y
  rcases cases_point y with hy | ⟨τ, hτ, rfl⟩
  · by_cases hw : (y : E).1 = 0
    · -- the circle `‖z‖ = ε` goes to the centre
      have hr : eps F ∈ Icc (0 : ℝ) 1 := ⟨he.le, by linarith⟩
      refine ⟨circX hr 0, ?_⟩
      rw [fB_inner hc hF hne rfl (norm_circX hr 0).le, norm_circX hr 0, div_self he.ne',
        sub_self, mul_zero, gX_zero]
      exact Subtype.ext (Prod.ext (by simp [c0, hw]) (by simp [c0, hy]))
    · set ρ' := ‖(y : E).1‖
      have hρ0 : 0 < ρ' := norm_pos_iff.2 hw
      have hρ1 : ρ' ≤ 1 := norm_le_one y
      let h : ℝ → ℝ := fun r ↦ lam F r * r
      have hh : Continuous h := continuous_lam.mul continuous_id
      have hh0 : h (eps F) = 0 := by simp [h, lam_eq_zero hc hF hne le_rfl]
      have hh1 : h 1 = 1 := by simp [h, lam_eq_one hc hF hne (by linarith : 2 * eps F ≤ 1)]
      obtain ⟨r, ⟨hr0, hr1⟩, hrρ⟩ := intermediate_value_Icc (by linarith : eps F ≤ 1)
        hh.continuousOn (show ρ' ∈ Icc (h (eps F)) (h 1) by rw [hh0, hh1]; exact ⟨hρ0.le, hρ1⟩)
      have hr' : eps F < r := by
        rcases eq_or_lt_of_le hr0 with h' | h'
        · rw [← h', hh0] at hrρ; linarith
        · exact h'
      have hl := lam_pos hc hF hne hr'
      have hw' : ‖(y : E).1 / (lam F r : ℂ)‖ = r := by
        rw [norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hl]
        change ρ' / lam F r = r
        have hrρ' : lam F r * r = ρ' := hrρ
        rw [← hrρ']; field_simp
      obtain ⟨p, hp, hpr, hpw⟩ := rot_surj hne ⟨by linarith, hr1⟩ _ hw'
      refine ⟨p, Subtype.ext (Prod.ext ?_ ?_)⟩
      · rw [fB_outer hc hF hne hp (by rw [hpr]; exact hr0), hpr, mul_assoc, hpw]
        have : (lam F r : ℂ) ≠ 0 := by exact_mod_cast hl.ne'
        field_simp
      · rw [fB_outer_snd hc hF hne hp (by rw [hpr]; exact hr0), hy]
  · rcases le_or_gt (spd F c0) τ with h | h
    · obtain ⟨t, ht, -, hGt⟩ := exists_G_eq (show G F 0 ≤ τ by rw [G_zero]; exact h)
      exact ⟨gX t, by rw [fX_gX _ ht, hGt]⟩
    · set r := eps F * (1 - τ / spd F c0)
      have hr0 : 0 ≤ r := mul_nonneg he.le (by rw [sub_nonneg, div_le_one ha]; exact h.le)
      have hre : r ≤ eps F := by
        have : 0 ≤ τ / spd F c0 := div_nonneg hτ.le ha.le
        nlinarith
      have hr : r ∈ Icc (0 : ℝ) 1 := ⟨hr0, by linarith⟩
      refine ⟨circX hr 0, ?_⟩
      rw [fB_inner hc hF hne rfl (by rw [norm_circX hr 0]; exact hre), norm_circX hr 0]
      congr 1
      simp only [r]; field_simp; ring

/-! ### Fibres -/

/-- Preimages of a spiral point `γ τ`, `τ > 0`. -/
theorem preimage_gX {τ : ℝ} (hτ : 0 < τ) {p : X} (h : fX (discDataB hc hF hne) p = gX τ) :
    ((p : E).2 = 0 ∧ ‖(p : E).1‖ ≤ eps F ∧ spd F c0 * (1 - ‖(p : E).1‖ / eps F) = τ) ∨
      ∃ t > 0, p = gX t ∧ G F t = τ := by
  rcases cases_point p with hp | ⟨t, ht, rfl⟩
  · left
    refine ⟨hp, ?_⟩
    rcases le_or_gt ‖(p : E).1‖ (eps F) with h1 | h1
    · refine ⟨h1, ?_⟩
      rw [fB_inner hc hF hne hp h1] at h
      have hu : 0 ≤ spd F c0 * (1 - ‖(p : E).1‖ / eps F) := by
        rw [← kap_of_le hc hF hne h1]; exact mul_nonneg (spd_nonneg F c0) (le_max_right _ _)
      exact gX_injOn hu (mem_Ici.2 hτ.le) h
    · have h2 := fB_outer_snd hc hF hne hp h1.le
      rw [h] at h2
      exact absurd h2 (gX_snd_pos hτ).ne'
  · right
    refine ⟨t, ht, rfl, ?_⟩
    rw [fX_gX _ ht.le] at h
    exact gX_injOn (mem_Ici.2 (G_nonneg ht.le)) (mem_Ici.2 hτ.le) h

/-- Preimages of a disc point. -/
theorem preimage_disc {y : X} (hy : (y : E).2 = 0) {p : X}
    (h : fX (discDataB hc hF hne) p = y) :
    (p : E).2 = 0 ∧ ((‖(p : E).1‖ = eps F ∧ y = c0) ∨ eps F < ‖(p : E).1‖) := by
  have he := eps_pos hc hF hne
  rcases cases_point p with hp | ⟨t, ht, rfl⟩
  · refine ⟨hp, ?_⟩
    rcases le_or_gt ‖(p : E).1‖ (eps F) with h1 | h1
    · left
      rw [fB_inner hc hF hne hp h1] at h
      have hu : 0 ≤ spd F c0 * (1 - ‖(p : E).1‖ / eps F) := by
        rw [← kap_of_le hc hF hne h1]; exact mul_nonneg (spd_nonneg F c0) (le_max_right _ _)
      have h0 := eq_c0_of_snd hy hu h.symm
      have ha := a_pos hc hF hne
      rcases mul_eq_zero.1 h0 with h2 | h2
      · exact absurd h2 ha.ne'
      · refine ⟨?_, by rw [← h, h0, gX_zero]⟩
        rw [sub_eq_zero, eq_comm, div_eq_one_iff_eq he.ne'] at h2
        exact h2
    · exact Or.inr h1
  · have := fX_gX_snd_pos (discDataB hc hF hne) ht
    rw [h, hy] at this
    exact absurd this (lt_irrefl 0)

theorem fibres_caseB (y : X) :
    (fX (discDataB hc hF hne) ⁻¹' {y}).Subsingleton ∨
      ∃ r ∈ Icc (0 : ℝ) 1, fX (discDataB hc hF hne) ⁻¹' {y} = circleSet r := by
  have he := eps_pos hc hF hne
  have he4 := eps_le (F := F)
  have ha := a_pos hc hF hne
  rcases cases_point y with hy | ⟨τ, hτ, rfl⟩
  · by_cases hy0 : y = c0
    · -- the fibre over the centre is the circle `‖z‖ = ε`
      right
      refine ⟨eps F, ⟨he.le, by linarith⟩, ?_⟩
      ext p
      simp only [mem_preimage, mem_singleton_iff]
      constructor
      · intro h
        obtain ⟨hp, h1 | h1⟩ := preimage_disc hc hF hne hy h
        · exact ⟨hp, h1.1⟩
        · exfalso
          have hn := congrArg (fun q : X ↦ ‖(q : E).1‖) h
          rw [norm_fB_outer hc hF hne hp h1.le, hy0] at hn
          have := lam_pos hc hF hne h1
          have : 0 < lam F ‖(p : E).1‖ * ‖(p : E).1‖ := mul_pos this (he.trans h1)
          have h0 : ‖(c0 : E).1‖ = 0 := by simp [c0]
          rw [h0] at hn; linarith
      · rintro ⟨hp, h1⟩
        rw [fB_inner hc hF hne hp h1.le, h1, div_self he.ne', sub_self, mul_zero, gX_zero, hy0]
    · -- other disc points have one preimage
      left
      intro p hp q hq
      simp only [mem_preimage, mem_singleton_iff] at hp hq
      obtain ⟨hp2, hp1⟩ := preimage_disc hc hF hne hy hp
      obtain ⟨hq2, hq1⟩ := preimage_disc hc hF hne hy hq
      have hp1 : eps F < ‖(p : E).1‖ := hp1.resolve_left (fun h ↦ hy0 h.2)
      have hq1 : eps F < ‖(q : E).1‖ := hq1.resolve_left (fun h ↦ hy0 h.2)
      have hpq : fX (discDataB hc hF hne) p = fX (discDataB hc hF hne) q := hp.trans hq.symm
      have hn : ‖(p : E).1‖ = ‖(q : E).1‖ := by
        have := congrArg (fun q : X ↦ ‖(q : E).1‖) hpq
        rw [norm_fB_outer hc hF hne hp2 hp1.le, norm_fB_outer hc hF hne hq2 hq1.le] at this
        rcases lt_trichotomy ‖(p : E).1‖ ‖(q : E).1‖ with h | h | h
        · exact absurd this (lam_mul_strictMono hc hF hne (norm_nonneg _) h hq1).ne
        · exact h
        · exact absurd this (lam_mul_strictMono hc hF hne (norm_nonneg _) h hp1).ne'
      have h1 := congrArg (fun q : X ↦ (q : E).1) hpq
      rw [fB_outer hc hF hne hp2 hp1.le, fB_outer hc hF hne hq2 hq1.le, hn, mul_assoc,
        mul_assoc] at h1
      have hl : ((lam F ‖(q : E).1‖ : ℝ) : ℂ) ≠ 0 := by
        exact_mod_cast (lam_pos hc hF hne hq1).ne'
      exact rot_inj hp2 hq2 (mul_left_cancel₀ hl h1)
  · rcases le_or_gt (spd F c0) τ with h | h
    · -- above `γ a` the fibres are points
      left
      have key : ∀ p ∈ fX (discDataB hc hF hne) ⁻¹' {gX τ}, ∃ t, 0 ≤ t ∧ p = gX t ∧ G F t = τ := by
        intro p hp
        rcases preimage_gX hc hF hne hτ hp with ⟨hp2, -, hpu⟩ | ⟨t, ht, rfl, hGt⟩
        · have hz : ‖(p : E).1‖ = 0 := by
            have : spd F c0 * (‖(p : E).1‖ / eps F) ≤ 0 := by nlinarith
            have h0 : ‖(p : E).1‖ / eps F ≤ 0 := nonpos_of_mul_nonpos_right this ha
            have := div_nonneg (norm_nonneg (p : E).1) he.le
            have h3 : ‖(p : E).1‖ / eps F = 0 := le_antisymm h0 this
            rcases div_eq_zero_iff.1 h3 with h4 | h4
            · exact h4
            · exact absurd h4 he.ne'
          refine ⟨0, le_rfl, ?_, ?_⟩
          · rw [gX_zero]; exact Subtype.ext (Prod.ext (norm_eq_zero.1 hz) hp2)
          · rw [hz, zero_div, sub_zero, mul_one] at hpu; rw [G_zero, hpu]
        · exact ⟨t, ht.le, rfl, hGt⟩
      intro p hp q hq
      obtain ⟨t, ht, rfl, hGt⟩ := key p hp
      obtain ⟨u, hu, rfl, hGu⟩ := key q hq
      rw [G_injOn (mem_Ici.2 ht) (mem_Ici.2 hu) (hGt.trans hGu.symm)]
    · -- below `γ a` the fibres are circles
      right
      set r := eps F * (1 - τ / spd F c0) with hr_def
      have hr0 : 0 ≤ r := mul_nonneg he.le (by rw [sub_nonneg, div_le_one ha]; exact h.le)
      have hre : r < eps F := by
        have : 0 < τ / spd F c0 := div_pos hτ ha
        nlinarith
      refine ⟨r, ⟨hr0, by linarith⟩, ?_⟩
      ext p
      simp only [mem_preimage, mem_singleton_iff]
      constructor
      · intro hp
        rcases preimage_gX hc hF hne hτ hp with ⟨hp2, -, hpu⟩ | ⟨t, ht, rfl, hGt⟩
        · refine ⟨hp2, ?_⟩
          rw [hr_def, ← hpu]; field_simp; ring
        · exfalso
          have := G_lt_G (F := F) le_rfl ht
          rw [G_zero, hGt] at this
          linarith
      · rintro ⟨hp2, hpr⟩
        rw [fB_inner hc hF hne hp2 (by rw [hpr]; exact hre.le), hpr]
        congr 1
        rw [hr_def]; field_simp; ring

theorem isMonotoneMap_caseB : IsMonotoneMap (fX (discDataB hc hF hne)) :=
  isMonotoneMap_of (continuous_fX _) (surjective_caseB hc hF hne) (fibres_caseB hc hF hne)

end caseB

end TopologyByExample.OpenProblems.Solutions.TbeOp4204
