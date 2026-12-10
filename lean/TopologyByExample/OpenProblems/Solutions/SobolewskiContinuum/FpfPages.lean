/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Defs

/-!
# A fixed-point-free self-map of the Sobolewski continuum: the pages

This is the first part of the construction of a continuous self-map without fixed points of the
concrete model `Xset ⊆ ℝ⁴` of the continuum of M. Sobolewski (*A weakly chainable uniquely
arcwise connected continuum without the fixed point property*, Fund. Math. 228 (2015), 81–86;
read in full). The mechanism follows the paper: the pages are
shifted along the accordion (`sh`), each page is mapped to the next one by the reflection
`s ↦ -f s` of the parameter, with `f` stretching `[0, 1]` onto `[0, 3]`, and the two limit
segments are exchanged. The concrete formulas, and the model itself, are the agents' own.

Here we define the map `G1 : ℝ⁴ → ℝ⁴` used on the pages and the limit segments, show that it
is continuous on their union `Fmap '' Kset`, that it maps that union into the continuum, and
that it has no fixed point there. The key tool is `continuousOn_image_of_isCompact`: a map is
continuous on the continuous image of a compact set as soon as its composite with the
parametrisation is continuous.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Real

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Fpf

/-! ### Continuity on a compact image -/

/-- A map `G` is continuous on the image `F '' K` of a compact closed set under a continuous map
into a Hausdorff space as soon as `G ∘ F` agrees on `K` with a function continuous on `K`. -/
theorem continuousOn_image_of_isCompact {α β γ : Type*} [TopologicalSpace α]
    [TopologicalSpace β] [T2Space β] [TopologicalSpace γ] {K : Set α} (hK : IsCompact K)
    (hKc : IsClosed K) {F : α → β} (hF : Continuous F) {G : β → γ} {H : α → γ}
    (hH : ContinuousOn H K) (hGH : ∀ x ∈ K, G (F x) = H x) : ContinuousOn G (F '' K) := by
  rw [continuousOn_iff_isClosed]
  intro t ht
  refine ⟨F '' (K ∩ H ⁻¹' t), ?_, ?_⟩
  · exact ((hK.of_isClosed_subset (hH.preimage_isClosed_of_isClosed hKc ht)
      inter_subset_left).image hF).isClosed
  · ext y
    simp only [mem_inter_iff, mem_preimage, mem_image]
    constructor
    · rintro ⟨hy, x, hx, rfl⟩
      exact ⟨⟨x, ⟨hx, by rwa [← hGH x hx]⟩, rfl⟩, x, hx, rfl⟩
    · rintro ⟨⟨x, ⟨hx, hxt⟩, rfl⟩, hy⟩
      exact ⟨by rwa [hGH x hx], hy⟩

/-! ### Membership in the continuum -/

/-- The left limit segment lies in the continuum. -/
theorem mem_Xset_of_segI {y : E4} (h : y ∈ segI) : y ∈ Xset :=
  Or.inl (Or.inl (Or.inl (Or.inl h)))

/-- The right limit segment lies in the continuum. -/
theorem mem_Xset_of_segI' {y : E4} (h : y ∈ segI') : y ∈ Xset :=
  Or.inl (Or.inl (Or.inl (Or.inr h)))

/-- Each page of index in `W` lies in the continuum. -/
theorem mem_Xset_of_line {y : E4} {w : ℝ} (hw : w ∈ W) (h : y ∈ line w) : y ∈ Xset :=
  Or.inl (Or.inl (Or.inr (mem_iUnion₂.2 ⟨w, hw, h⟩)))

/-- Each bridge lies in the continuum. -/
theorem mem_Xset_of_bridge {y : E4} {k : ℕ} (h : y ∈ bridge k) : y ∈ Xset :=
  Or.inl (Or.inr (mem_iUnion.2 ⟨k, h⟩))

/-- The 5-od lies in the continuum. -/
theorem mem_Xset_of_fiveOd {y : E4} (h : y ∈ fiveOd) : y ∈ Xset := Or.inr h

/-! ### The page indices -/

/-- The value of `acc` at `2m + 2`. -/
theorem acc_succ_even (m : ℕ) : acc (2 * m + 2) = 1 + 1 / ((m : ℝ) + 1 + 1) := by
  rw [show 2 * m + 2 = 2 * (m + 1) by ring, acc_even]; push_cast; ring

private theorem W_cases {w : ℝ} (hw : w ∈ W) : 1 ≤ w ∨ w ≤ -1 := by
  rcases hw with rfl | rfl | ⟨k, rfl⟩
  · left; rfl
  · right; rfl
  · obtain ⟨m, rfl | rfl⟩ := Nat.even_or_odd' k
    · left; rw [acc_even]; have : 0 < 1 / ((m : ℝ) + 1) := by positivity
      linarith
    · right; rw [acc_odd]; have : 0 < 1 / ((m : ℝ) + 1) := by positivity
      linarith

private theorem ne_zero_of_mem_W {w : ℝ} (hw : w ∈ W) : w ≠ 0 := by
  rcases W_cases hw with h | h <;> intro h0 <;> linarith

/-- The shift of the page indices: `sh 1 = -1`, `sh (-1) = 1`, `sh (acc k) = acc (k + 1)`. -/
noncomputable def sh (w : ℝ) : ℝ := if 0 < w then -w else 2 + 1 / w

private theorem continuousOn_sh : ContinuousOn sh {w | w ≠ 0} := by
  intro w hw
  refine ContinuousAt.continuousWithinAt ?_
  rcases lt_or_gt_of_ne (show w ≠ 0 from hw) with h | h
  · have he : (fun v : ℝ ↦ 2 + 1 / v) =ᶠ[𝓝 w] sh := by
      filter_upwards [Iio_mem_nhds h] with v hv
      simp [sh, not_lt.2 (le_of_lt (show v < 0 from hv))]
    exact (continuousAt_const.add (continuousAt_const.div continuousAt_id h.ne)).congr he
  · have he : (fun v : ℝ ↦ -v) =ᶠ[𝓝 w] sh := by
      filter_upwards [Ioi_mem_nhds h] with v hv
      simp [sh, show (0 : ℝ) < v from hv]
    exact continuousAt_id.neg.congr he

/-- The shift sends the page `1` to the page `-1`. -/
theorem sh_one : sh 1 = -1 := by simp [sh]

/-- The shift sends the page `-1` to the page `1`. -/
theorem sh_neg_one : sh (-1) = 1 := by norm_num [sh]

/-- The shift sends the page `2` to the page `-2`. -/
theorem sh_two : sh 2 = -2 := by norm_num [sh]

/-- The shift moves the accordion pages one step: `sh (acc k) = acc (k + 1)`. -/
theorem sh_acc (k : ℕ) : sh (acc k) = acc (k + 1) := by
  obtain ⟨m, rfl | rfl⟩ := Nat.even_or_odd' k
  · have hp : 0 < 1 + 1 / ((m : ℝ) + 1) := by positivity
    rw [acc_even, acc_odd, sh, ite_eq_left hp]; ring
  · have hn : ¬ (0 < -1 - 1 / ((m : ℝ) + 1)) := by
      have : 0 < 1 / ((m : ℝ) + 1) := by positivity
      linarith
    rw [acc_odd, show 2 * m + 1 + 1 = 2 * m + 2 by ring, acc_succ_even, sh, ite_eq_right hn]
    have h1 : (m : ℝ) + 1 ≠ 0 := by positivity
    have h2 : (m : ℝ) + 1 + 1 ≠ 0 := by positivity
    have h3 : -1 - 1 / ((m : ℝ) + 1) ≠ 0 := by
      have : 0 < 1 / ((m : ℝ) + 1) := by positivity
      linarith
    have h5 : ((m : ℝ) + 2) ≠ 0 := by positivity
    have e : -1 - 1 / ((m : ℝ) + 1) = -(((m : ℝ) + 2) / ((m : ℝ) + 1)) := by
      field_simp; ring
    rw [e, div_neg, one_div_div]
    field_simp
    ring

private theorem sh_mem_W {w : ℝ} (hw : w ∈ W) : sh w ∈ W := by
  rcases hw with rfl | rfl | ⟨k, rfl⟩
  · rw [sh_one]; exact Or.inr (Or.inl rfl)
  · rw [sh_neg_one]; exact Or.inl rfl
  · rw [sh_acc]; exact Or.inr (Or.inr ⟨k + 1, rfl⟩)

private theorem sh_ne {w : ℝ} (hw : w ∈ W) : sh w ≠ w := by
  rcases W_cases hw with h | h
  · rw [sh, ite_eq_left (by linarith)]; intro h'; linarith
  · rw [sh, ite_eq_right (by linarith)]
    have : -1 ≤ 1 / w := by
      rw [le_div_iff_of_neg (by linarith)]; linarith
    intro h'; linarith

/-! ### The stretching of the parameter -/

/-- The parameter map: the identity on `s ≤ 0`, `3 s` on `[0, 1]` and `s + 2` on `s ≥ 1`. -/
noncomputable def fS (s : ℝ) : ℝ := if s ≤ 0 then s else if s ≤ 1 then 3 * s else s + 2

/-- The clamp of `a` to `[1, 3/2]`. -/
noncomputable def clampM (a : ℝ) : ℝ := max 1 (min a (3 / 2))

/-- The parameter `s` of the page point over `a`, for `a ∈ [1, 3/2]` (clamped outside). -/
noncomputable def sM (a : ℝ) : ℝ := (clampM a - 1) / (2 - clampM a)

/-- The clamp of `a` to `[3/2, 2]`. -/
noncomputable def clampN (a : ℝ) : ℝ := min (max a (3 / 2)) 2

/-- The first coordinate of the stretching `f` read on the first coordinate of the pages. -/
noncomputable def fhat1 (a : ℝ) : ℝ :=
  min a 1 + (alpha (3 * sM a) - 1) + ((8 - 3 * clampN a) / (5 - 2 * clampN a) - 7 / 4)

/-- The correction of the height on the stretched part of the pages. -/
noncomputable def hcorr (a : ℝ) : ℝ := Real.cos (π * sM a) - Real.cos (π * (3 * sM a))

/-- The map of the parameter space induced by the self-map. -/
noncomputable def phi (x : (ℝ × ℝ) × ℝ) : (ℝ × ℝ) × ℝ :=
  ((2 - fhat1 x.1.1, x.1.2 + hcorr x.1.1), sh x.2)

/-- The self-map on the pages and the limit segments. -/
noncomputable def G1 (y : E4) : E4 := Fmap (phi ((y.1, y.2.1), y.2.2.1 / psi y.1))

private theorem continuous_clampM : Continuous clampM := by unfold clampM; fun_prop

private theorem clampM_le (a : ℝ) : clampM a ≤ 3 / 2 := max_le (by norm_num) (min_le_right _ _)

private theorem continuous_sM : Continuous sM :=
  (continuous_clampM.sub continuous_const).div (continuous_const.sub continuous_clampM)
    fun a ↦ by linarith [clampM_le a]

private theorem continuous_fhat1 : Continuous fhat1 := by
  have hN : Continuous clampN := by unfold clampN; fun_prop
  have hd : ∀ a, 5 - 2 * clampN a ≠ 0 := fun a ↦ by
    have : clampN a ≤ 2 := min_le_right _ _
    linarith
  unfold fhat1
  refine ((continuous_id.min continuous_const).add
    ((continuous_alpha.comp (continuous_const.mul continuous_sM)).sub continuous_const)).add
    (((continuous_const.sub (continuous_const.mul hN)).div
      (continuous_const.sub (continuous_const.mul hN)) hd).sub continuous_const)

private theorem continuous_hcorr : Continuous hcorr := by
  have := continuous_sM
  unfold hcorr; fun_prop

/-- `alpha 0 = 1`. -/
theorem alpha_zero : alpha 0 = 1 := by simp [alpha]

private theorem alpha_three : alpha 3 = 7 / 4 := by norm_num [alpha]

private theorem cos_three_pi : Real.cos (π * 3) = -1 := by
  rw [show π * 3 = π + 2 * π by ring, Real.cos_add_two_pi, Real.cos_pi]

private theorem fhat1_zero : fhat1 0 = 0 := by
  norm_num [fhat1, sM, clampM, clampN, alpha_zero]

private theorem fhat1_two : fhat1 2 = 2 := by
  norm_num [fhat1, sM, clampM, clampN, alpha_three]

private theorem hcorr_zero : hcorr 0 = 0 := by norm_num [hcorr, sM, clampM]

private theorem hcorr_two : hcorr 2 = 0 := by
  norm_num [hcorr, sM, clampM, cos_three_pi]

private theorem Fmap_of_psi_eq_zero {a b v : ℝ} (h : psi a = 0) :
    Fmap ((a, b), v) = (a, b, 0, 0) := by
  simp [Fmap, h]

/-- The first coordinate of the stretching on the pages. -/
theorem fhat1_alpha (s : ℝ) : fhat1 (alpha s) = alpha (fS s) := by
  rcases le_or_gt s 0 with hs | hs
  · have ha : alpha s ≤ 1 := by
      rw [alpha_of_nonpos hs, div_le_one (by linarith)]; linarith
    have hM : clampM (alpha s) = 1 := by
      simp [clampM, ha, show alpha s ≤ 3 / 2 by linarith]
    have hN : clampN (alpha s) = 3 / 2 := by
      simp [clampN, show alpha s ≤ 3 / 2 by linarith]; norm_num
    simp [fhat1, sM, hM, hN, fS, hs, ha, alpha_zero]
    norm_num
  rcases le_or_gt s 1 with hs1 | hs1
  · have h1 : 1 ≤ alpha s := by
      rw [alpha_of_nonneg hs.le]
      have : 1 / (1 + s) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
      linarith
    have h2 : alpha s ≤ 3 / 2 := by
      rw [alpha_of_nonneg hs.le]
      have : 1 / 2 ≤ 1 / (1 + s) := one_div_le_one_div_of_le (by linarith) (by linarith)
      linarith
    have hM : clampM (alpha s) = alpha s := by simp [clampM, h1, h2]
    have hN : clampN (alpha s) = 3 / 2 := by simp [clampN, h2]; norm_num
    have hs' : sM (alpha s) = s := by
      rw [sM, hM, alpha_of_nonneg hs.le]
      have : (1 + s) ≠ 0 := by linarith
      field_simp; ring
    rw [fhat1, hs', hN, min_eq_right h1, fS, ite_eq_right (not_le.2 hs), ite_eq_left hs1]
    norm_num
  · have h2 : 3 / 2 ≤ alpha s := by
      rw [alpha_of_nonneg hs.le]
      have : 1 / (1 + s) ≤ 1 / 2 := one_div_le_one_div_of_le (by norm_num) (by linarith)
      linarith
    have h3 : alpha s ≤ 2 := (alpha_lt_two s).le
    have hM : clampM (alpha s) = 3 / 2 := by norm_num [clampM, h2]
    have hN : clampN (alpha s) = alpha s := by simp [clampN, h2, h3]
    have hs' : sM (alpha s) = 1 := by rw [sM, hM]; norm_num
    rw [fhat1, hs', hN, min_eq_right (show (1 : ℝ) ≤ alpha s by linarith), fS,
      ite_eq_right (not_le.2 hs),
      ite_eq_right (not_le.2 hs1), mul_one, alpha_three, alpha_of_nonneg hs.le,
      alpha_of_nonneg (by linarith : (0 : ℝ) ≤ s + 2)]
    have : (1 + s) ≠ 0 := by linarith
    have : (1 + (s + 2)) ≠ 0 := by linarith
    have : (3 + s) ≠ 0 := by linarith
    have : 5 - 2 * (2 - 1 / (1 + s)) ≠ 0 := by
      have : 0 < 1 / (1 + s) := one_div_pos.2 (by linarith)
      linarith
    have hu : (8 - 3 * (2 - 1 / (1 + s))) / (5 - 2 * (2 - 1 / (1 + s))) =
        2 - 1 / (1 + (s + 2)) := by
      rw [div_eq_iff this]
      field_simp
      ring
    rw [hu]; ring

/-- The height on the image page. -/
theorem height_alpha (s : ℝ) :
    -Real.cos (π * s) + hcorr (alpha s) = -Real.cos (π * -fS s) := by
  rcases le_or_gt s 0 with hs | hs
  · have ha : alpha s ≤ 1 := by
      rw [alpha_of_nonpos hs, div_le_one (by linarith)]; linarith
    have hM : clampM (alpha s) = 1 := by
      simp [clampM, ha, show alpha s ≤ 3 / 2 by linarith]
    simp [hcorr, sM, hM, fS, hs]
  rcases le_or_gt s 1 with hs1 | hs1
  · have h1 : 1 ≤ alpha s := by
      rw [alpha_of_nonneg hs.le]
      have : 1 / (1 + s) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
      linarith
    have h2 : alpha s ≤ 3 / 2 := by
      rw [alpha_of_nonneg hs.le]
      have : 1 / 2 ≤ 1 / (1 + s) := one_div_le_one_div_of_le (by linarith) (by linarith)
      linarith
    have hM : clampM (alpha s) = alpha s := by simp [clampM, h1, h2]
    have hs' : sM (alpha s) = s := by
      rw [sM, hM, alpha_of_nonneg hs.le]
      have : (1 + s) ≠ 0 := by linarith
      field_simp; ring
    rw [hcorr, hs', fS, ite_eq_right (not_le.2 hs), ite_eq_left hs1, mul_neg, Real.cos_neg]
    ring
  · have h2 : 3 / 2 ≤ alpha s := by
      rw [alpha_of_nonneg hs.le]
      have : 1 / (1 + s) ≤ 1 / 2 := one_div_le_one_div_of_le (by norm_num) (by linarith)
      linarith
    have hM : clampM (alpha s) = 3 / 2 := by norm_num [clampM, h2]
    have hs' : sM (alpha s) = 1 := by rw [sM, hM]; norm_num
    rw [hcorr, hs', fS, ite_eq_right (not_le.2 hs), ite_eq_right (not_le.2 hs1), mul_neg,
      Real.cos_neg,
      mul_one, mul_one, cos_three_pi, Real.cos_pi, show π * (s + 2) = π * s + 2 * π by ring,
      Real.cos_add_two_pi]
    ring

/-- On the pages, the self-map moves the point of parameter `s` on page `w` to the point of
parameter `-f s` on page `sh w`. -/
theorem G1_pt (s w : ℝ) : G1 (pt s w) = pt (-fS s) (sh w) := by
  have hψ := (psi_alpha_pos s).ne'
  have h1 : 2 - fhat1 (alpha s) = alpha (-fS s) := by rw [fhat1_alpha, alpha_neg]
  simp only [G1, pt, phi, Fmap]
  rw [mul_div_cancel_left₀ _ hψ, h1, height_alpha]

/-- The self-map sends the left limit segment to the right one. -/
theorem G1_left (b : ℝ) : G1 ((0 : ℝ), b, (0 : ℝ), (0 : ℝ)) = ((2 : ℝ), b, (0 : ℝ), (0 : ℝ)) := by
  simp only [G1, phi, fhat1_zero, hcorr_zero]
  rw [Fmap_of_psi_eq_zero (by norm_num [psi])]
  norm_num

/-- The self-map sends the right limit segment to the left one. -/
theorem G1_right (b : ℝ) : G1 ((2 : ℝ), b, (0 : ℝ), (0 : ℝ)) = ((0 : ℝ), b, (0 : ℝ), (0 : ℝ)) := by
  simp only [G1, phi, fhat1_two, hcorr_two]
  rw [Fmap_of_psi_eq_zero (by norm_num [psi])]
  norm_num

/-- The pages and the limit segments, as a compact subset of `ℝ⁴`. -/
noncomputable def pieceF : Set E4 := Fmap '' Kset

/-- The union of the pages and the limit segments is closed in `ℝ⁴`. -/
theorem isClosed_pieceF : IsClosed pieceF :=
  (isCompact_Kset.image continuous_Fmap).isClosed

/-- `G1` is continuous on the pages and the limit segments. -/
theorem continuousOn_G1 : ContinuousOn G1 pieceF := by
  refine continuousOn_image_of_isCompact isCompact_Kset isCompact_Kset.isClosed continuous_Fmap
    (H := Fmap ∘ phi) ?_ ?_
  · refine continuous_Fmap.comp_continuousOn ?_
    refine ContinuousOn.prodMk (Continuous.continuousOn ?_) ?_
    · exact (continuous_const.sub
        (continuous_fhat1.comp (continuous_fst.comp continuous_fst))).prodMk
        ((continuous_snd.comp continuous_fst).add (continuous_hcorr.comp
          (continuous_fst.comp continuous_fst)))
    · exact continuousOn_sh.comp continuous_snd.continuousOn
        fun x hx ↦ ne_zero_of_mem_W hx.2
  · rintro ⟨⟨a, b⟩, w⟩ ⟨⟨ha, -, -⟩, -⟩
    simp only [Function.comp_apply, G1, Fmap]
    rcases eq_or_lt_of_le ha.1 with h0 | h0
    · subst h0
      simp only [phi, fhat1_zero, psi]
      norm_num
    rcases eq_or_lt_of_le ha.2 with h2 | h2
    · subst h2
      simp only [phi, fhat1_two, psi]
      norm_num
    rw [mul_div_cancel_left₀ _ (psi_pos ⟨h0, h2⟩).ne']

/-- `G1` maps the pages and the limit segments into the continuum, without fixed points. -/
theorem G1_mem_ne {y : E4} (hy : y ∈ pieceF) : G1 y ∈ Xset ∧ G1 y ≠ y := by
  rw [pieceF, Fmap_image_Kset] at hy
  rcases hy with (⟨b, hb, rfl⟩ | ⟨b, hb, rfl⟩) | hy
  · rw [G1_left]
    exact ⟨mem_Xset_of_segI' ⟨b, hb, rfl⟩, by simp⟩
  · rw [G1_right]
    exact ⟨mem_Xset_of_segI ⟨b, hb, rfl⟩, by simp⟩
  · obtain ⟨w, hw, s, rfl⟩ := mem_iUnion₂.1 hy
    simp only
    rw [G1_pt]
    refine ⟨mem_Xset_of_line (sh_mem_W hw) ⟨_, rfl⟩, fun h ↦ sh_ne hw ?_⟩
    simp only [pt, Prod.mk.injEq] at h
    obtain ⟨h1, -, h3, -⟩ := h
    rw [h1] at h3
    exact mul_left_cancel₀ (psi_alpha_pos s).ne' h3

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Fpf
