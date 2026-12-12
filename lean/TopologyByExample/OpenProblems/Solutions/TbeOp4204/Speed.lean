/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4204.Continuum

/-!
# A disc with a spiral: the speed function, rotations and advancing along the spiral

Fix a nonempty closed set `F ⊆ X`. The *speed* `s p = dist(p, F) / 4` is continuous, takes values in
`[0, 1/2]`, is `1/4`-Lipschitz and vanishes exactly on `F`. Following the cited paper, points of the
disc are rotated by the angle `s p` and points of the spiral are advanced by `s p` along it.

* Rotations: `z ↦ z e^{i s(z)}` is injective on the disc (if `z₁ e^{i s₁} = z₂ e^{i s₂}` then with
  `δ = s₂ - s₁` we get `|δ| ≤ ‖z₁ - z₂‖ / 4 = ‖z₂‖ ‖e^{iδ} - 1‖ / 4 ≤ |δ| / 4`) and maps each circle
  `‖z‖ = r` onto itself (intermediate value theorem for `θ ↦ θ + s(r e^{iθ})` on `[φ - 1/2, φ]`).
* Advancing: `G t = t + s(γ t)` satisfies `G u - G t ≥ (u - t) / 2` for `0 ≤ t ≤ u`, because `γ` is
  `2`-Lipschitz; so `G` is strictly increasing, `G t ≥ t`, and `G` maps `[0, ∞)` onto `[G 0, ∞)`.

The paper uses the speed `dist(p, F)` in a different metric; the factor `1/4` here makes the
injectivity arguments immediate.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4204

/-! ### Points of the disc and of the spiral -/

/-- The point `(r e^{iθ}, 0)` of the disc, for `0 ≤ r ≤ 1`. -/
def circX {r : ℝ} (hr : r ∈ Icc (0 : ℝ) 1) (θ : ℝ) : X :=
  ⟨((r : ℂ) * cis θ, 0), Or.inl ⟨by
    rw [norm_mul, norm_cis, mul_one, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg hr.1]
    exact hr.2, rfl⟩⟩

theorem continuous_circX {r : ℝ} (hr : r ∈ Icc (0 : ℝ) 1) : Continuous (circX hr) := by
  refine Continuous.subtype_mk ?_ _
  exact (continuous_const.mul continuous_cis).prodMk continuous_const

theorem norm_circX {r : ℝ} (hr : r ∈ Icc (0 : ℝ) 1) (θ : ℝ) : ‖((circX hr θ : X) : E).1‖ = r := by
  change ‖(r : ℂ) * cis θ‖ = r
  rw [norm_mul, norm_cis, mul_one, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg hr.1]

/-- The spiral as a map `ℝ → X` (constant on `(-∞, 0]`). -/
def gX (t : ℝ) : X := ⟨gam (max t 0), gam_mem_XS (le_max_right _ _)⟩

theorem continuous_gX : Continuous gX := by
  refine Continuous.subtype_mk ?_ _
  exact continuous_gam.comp (continuous_id.max continuous_const)

theorem gX_val {t : ℝ} (ht : 0 ≤ t) : (gX t : E) = gam t := by
  simp [gX, max_eq_left ht]

theorem gX_zero : gX 0 = c0 := Subtype.ext (by simp [gX, c0, gam_zero])

/-- Every point of `X` is in the disc or is a point `γ t`, `t > 0`, of the spiral. -/
theorem cases_point (p : X) : (p : E).2 = 0 ∨ ∃ t > 0, p = gX t := by
  rcases p.property with hp | ⟨t, ht, hpt⟩
  · exact Or.inl hp.2
  · rcases eq_or_lt_of_le (mem_Ici.1 ht) with h | h
    · subst h; left; rw [← hpt, gam_zero]; rfl
    · exact Or.inr ⟨t, h, Subtype.ext (by rw [gX_val h.le, hpt])⟩

theorem gX_snd_pos {t : ℝ} (ht : 0 < t) : 0 < (gX t : E).2 := by
  rw [gX_val ht.le]; exact sig_pos ht

theorem gX_injOn : InjOn gX (Ici 0) := by
  intro a ha b hb h
  have h' : (gX a : E) = gX b := congrArg Subtype.val h
  rw [gX_val ha, gX_val hb] at h'
  exact gam_injOn ha hb h'

/-- A point of the disc in the spiral is the centre. -/
theorem eq_c0_of_snd {p : X} (hp : (p : E).2 = 0) {t : ℝ} (ht : 0 ≤ t) (h : p = gX t) :
    t = 0 := by
  rcases eq_or_lt_of_le ht with h0 | h0
  · exact h0.symm
  · have := gX_snd_pos h0; rw [← h, hp] at this; exact absurd this (lt_irrefl 0)

/-- Distance between two points of the disc. -/
theorem dist_of_snd {p q : X} (hp : (p : E).2 = 0) (hq : (q : E).2 = 0) :
    dist p q = ‖(p : E).1 - (q : E).1‖ := by
  rw [Subtype.dist_eq, Prod.dist_eq, hp, hq, dist_self, dist_eq_norm]
  exact max_eq_left (norm_nonneg _)

theorem norm_le_one (p : X) : ‖(p : E).1‖ ≤ 1 := (norm_le_one_of_mem p.property).1

theorem dist_le_two (p q : X) : dist p q ≤ 2 := by
  rw [Subtype.dist_eq, Prod.dist_eq]
  have hp := norm_le_one_of_mem p.property
  have hq := norm_le_one_of_mem q.property
  refine max_le ?_ ?_
  · rw [dist_eq_norm]
    linarith [norm_sub_le (p : E).1 (q : E).1]
  · rw [Real.dist_eq]
    have := abs_sub (p : E).2 (q : E).2
    linarith

/-- The circle `‖z‖ = r` of the disc. -/
def circleSet (r : ℝ) : Set X := {p | (p : E).2 = 0 ∧ ‖(p : E).1‖ = r}

theorem circleSet_eq_range {r : ℝ} (hr : r ∈ Icc (0 : ℝ) 1) : circleSet r = range (circX hr) := by
  ext p
  constructor
  · rintro ⟨h2, h1⟩
    refine ⟨Complex.arg (p : E).1, Subtype.ext (Prod.ext ?_ ?_)⟩
    · change (r : ℂ) * cis _ = (p : E).1
      rw [← h1, cis]; exact Complex.norm_mul_exp_arg_mul_I _
    · exact h2.symm
  · rintro ⟨θ, rfl⟩
    exact ⟨rfl, norm_circX hr θ⟩

theorem isConnected_circleSet {r : ℝ} (hr : r ∈ Icc (0 : ℝ) 1) : IsConnected (circleSet r) := by
  rw [circleSet_eq_range hr]
  exact isConnected_range (continuous_circX hr)

/-! ### The speed function -/

section speed

variable (F : Set X)

/-- The speed `s p = dist(p, F) / 4`. -/
def spd (p : X) : ℝ := infDist p F / 4

theorem continuous_spd : Continuous (spd F) := (continuous_infDist_pt F).div_const 4

theorem spd_nonneg (p : X) : 0 ≤ spd F p := div_nonneg infDist_nonneg (by norm_num)

variable {F}

theorem spd_le_half (hne : F.Nonempty) (p : X) : spd F p ≤ 1 / 2 := by
  obtain ⟨q, hq⟩ := hne
  have := (infDist_le_dist_of_mem hq (x := p)).trans (dist_le_two p q)
  unfold spd; linarith

theorem abs_spd_sub_le (p q : X) : |spd F p - spd F q| ≤ dist p q / 4 := by
  unfold spd
  rw [← sub_div, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 4)]
  gcongr
  rw [abs_sub_le_iff]
  constructor
  · linarith [infDist_le_infDist_add_dist (s := F) (x := p) (y := q)]
  · linarith [infDist_le_infDist_add_dist (s := F) (x := q) (y := p), dist_comm p q]

theorem spd_eq_zero_iff (hF : IsClosed F) (hne : F.Nonempty) (p : X) : spd F p = 0 ↔ p ∈ F := by
  rw [hF.mem_iff_infDist_zero hne]; unfold spd; constructor <;> intro h <;> linarith

theorem spd_pos (hF : IsClosed F) (hne : F.Nonempty) {p : X} (hp : p ∉ F) : 0 < spd F p :=
  lt_of_le_of_ne (spd_nonneg F p) (fun h ↦ hp ((spd_eq_zero_iff hF hne p).1 h.symm))

/-! ### Rotations -/

/-- Rotation by the speed is injective on the disc, even after a common nonzero scaling. -/
theorem rot_inj {p q : X} (hp : (p : E).2 = 0) (hq : (q : E).2 = 0)
    (h : (p : E).1 * cis (spd F p) = (q : E).1 * cis (spd F q)) : p = q := by
  set z₁ := (p : E).1
  set z₂ := (q : E).1
  set δ := spd F q - spd F p
  have hz : z₁ = z₂ * cis δ := by
    have e : z₁ = z₁ * cis (spd F p) * cis (-spd F p) := by
      rw [mul_assoc, ← cis_add, add_neg_cancel, cis_zero, mul_one]
    rw [e, h, mul_assoc, ← cis_add, ← sub_eq_add_neg]
  have h1 : ‖z₁ - z₂‖ ≤ |δ| := by
    rw [hz, show z₂ * cis δ - z₂ = z₂ * (cis δ - cis 0) by rw [cis_zero]; ring, norm_mul]
    calc ‖z₂‖ * ‖cis δ - cis 0‖ ≤ 1 * |δ - 0| := by
          gcongr
          · exact norm_le_one q
          · exact norm_cis_sub_cis_le δ 0
      _ = |δ| := by simp
  have h2 : |δ| ≤ ‖z₁ - z₂‖ / 4 := by
    rw [← dist_of_snd hp hq, show δ = -(spd F p - spd F q) by ring, abs_neg]
    exact abs_spd_sub_le p q
  have h3 : ‖z₁ - z₂‖ = 0 := by
    have := norm_nonneg (z₁ - z₂); have := abs_nonneg δ; linarith
  refine Subtype.ext (Prod.ext (sub_eq_zero.1 (norm_eq_zero.1 h3)) ?_)
  rw [hp, hq]

/-- Rotation by the speed maps each circle of the disc onto itself. -/
theorem rot_surj (hne : F.Nonempty) {r : ℝ} (hr : r ∈ Icc (0 : ℝ) 1) (w : ℂ) (hw : ‖w‖ = r) :
    ∃ p : X, (p : E).2 = 0 ∧ ‖(p : E).1‖ = r ∧ (p : E).1 * cis (spd F p) = w := by
  set φ := Complex.arg w
  let L : ℝ → ℝ := fun θ ↦ θ + spd F (circX hr θ)
  have hL : Continuous L := continuous_id.add ((continuous_spd F).comp (continuous_circX hr))
  have h0 : L (φ - 1 / 2) ≤ φ := by
    have := spd_le_half hne (circX hr (φ - 1 / 2)); simp only [L]; linarith
  have h1 : φ ≤ L φ := by
    have := spd_nonneg F (circX hr φ); simp only [L]; linarith
  obtain ⟨θ, -, hθ⟩ := intermediate_value_Icc (by linarith : φ - 1 / 2 ≤ φ) hL.continuousOn
    ⟨h0, h1⟩
  refine ⟨circX hr θ, rfl, norm_circX hr θ, ?_⟩
  change (r : ℂ) * cis θ * cis (spd F (circX hr θ)) = w
  rw [mul_assoc, ← cis_add]
  change (r : ℂ) * cis (L θ) = w
  rw [hθ, ← hw, cis]
  exact Complex.norm_mul_exp_arg_mul_I w

/-! ### Advancing along the spiral -/

variable (F) in
/-- The advanced parameter `G t = t + s(γ t)`. -/
def G (t : ℝ) : ℝ := t + spd F (gX t)

theorem continuous_G : Continuous (G F) := continuous_id.add ((continuous_spd F).comp continuous_gX)

theorem le_G (t : ℝ) : t ≤ G F t := by have := spd_nonneg F (gX t); unfold G; linarith

theorem G_sub_ge {t u : ℝ} (ht : 0 ≤ t) (htu : t ≤ u) : (u - t) / 2 ≤ G F u - G F t := by
  have hu : 0 ≤ u := ht.trans htu
  have h1 := abs_spd_sub_le (F := F) (gX u) (gX t)
  have h2 : dist (gX u) (gX t) ≤ 2 * |u - t| := by
    rw [Subtype.dist_eq, gX_val hu, gX_val ht]; exact dist_gam_le hu ht
  rw [abs_of_nonneg (by linarith : 0 ≤ u - t)] at h2
  have h3 := (abs_le.1 h1).1
  unfold G; linarith

theorem G_strictMonoOn : StrictMonoOn (G F) (Ici 0) := by
  intro t ht u _ htu
  have := G_sub_ge (F := F) ht htu.le
  linarith

theorem G_lt_G {t u : ℝ} (ht : 0 ≤ t) (htu : t < u) : G F t < G F u :=
  G_strictMonoOn ht (mem_Ici.2 (ht.trans htu.le)) htu

theorem G_injOn : InjOn (G F) (Ici 0) := G_strictMonoOn.injOn

theorem G_zero : G F 0 = spd F c0 := by simp [G, gX_zero]

/-- `G` maps `[0, ∞)` onto `[G 0, ∞)`. -/
theorem exists_G_eq {τ : ℝ} (hτ : G F 0 ≤ τ) : ∃ t, 0 ≤ t ∧ t ≤ τ ∧ G F t = τ := by
  have hτ0 : 0 ≤ τ := le_trans (by rw [G_zero]; exact spd_nonneg F c0) hτ
  obtain ⟨t, ht, hGt⟩ := intermediate_value_Icc hτ0 (continuous_G (F := F)).continuousOn
    ⟨hτ, le_G τ⟩
  exact ⟨t, ht.1, ht.2, hGt⟩

end speed

end TopologyByExample.OpenProblems.Solutions.TbeOp4204
