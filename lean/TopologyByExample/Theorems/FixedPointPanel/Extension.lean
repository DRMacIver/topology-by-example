/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPanel.Bend
import TopologyByExample.Theorems.TorusTrick.Extension
import TopologyByExample.Theorems.TorusTrick.Compactification
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A supported extension along a straight segment

The change of coordinates in the torus lift bends each tail into
a family of stationary parallel lines. Radial compactification then
localises the extension without changing either tail.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Panel

open TorusTrick Real

private theorem bend_axis {a b s : ℝ} (hb : 0 ≤ b) (hs : |s| ≤ a) :
    bend a b (axis s) = axis s :=
  bend_core hs (show |(0 : ℝ)| ≤ b by simpa using hb)

private theorem bend_near {a b d s : ℝ} {x : E} (hs : |s| ≤ d)
    (hx : dist x (axis s) < min (a - d) b) :
    ‖x‖ ≤ a ∧ bend a b x = x := by
  have ha : ‖x‖ ≤ a := by
    have ht := dist_triangle x (axis s) 0
    rw [dist_zero_right, dist_zero_right, norm_axis] at ht
    linarith [(lt_min_iff.mp hx).1]
  have hy : |x 1| ≤ b := by
    have h := (dist_le_pi_dist x (axis s) 1).trans_lt (lt_min_iff.mp hx).2
    change dist (x 1) (0 : ℝ) < b at h
    simpa only [dist_zero_right, Real.norm_eq_abs] using h.le
  exact ⟨ha, bend_core ((norm_le_pi_norm x 0).trans ha) hy⟩

private theorem extend_line {a b c d : ℝ} (hd : 0 < d) (hda : d < a)
    (hb : 0 < b) (hc : a < c) {H : E ≃ₜ E}
    (hH : ∀ x, dist (H x) x < min (a - d) b)
    (hf : ∀ x : E, d ≤ |x 0| → |x 0| ≤ a + b → x 2 = 0 → H x = x) :
    ∃ G : E ≃ₜ E, (∀ x, c ≤ ‖x‖ → G x = x) ∧
      (∀ s : ℝ, |s| ≤ d → G (axis s) = H (axis s)) ∧
      ∀ s : ℝ, d ≤ |s| → G (axis s) = axis s := by
  let D := bend a b
  let F := (D.trans H).trans D.symm
  have hF (x : E) : dist (F x) x ≤ 7 * min (a - d) b := by
    calc
      _ = dist (D.symm (H (D x))) (D.symm (D x)) := by rw [D.symm_apply_apply]; rfl
      _ ≤ _ := (bend_inv_dist a b (H (D x)) (D x)).trans
        (mul_le_mul_of_nonneg_left (hH _).le (by norm_num))
  have hfix (s : ℝ) (hs : d ≤ |s|) : F (axis s) = axis s := by
    have hline : d ≤ |D (axis s) 0| ∧ |D (axis s) 0| ≤ a + b := by
      rcases le_total |s| a with h | h
      · rw [show D (axis s) = axis s from bend_axis hb.le h]
        exact ⟨hs, h.trans (le_add_of_nonneg_right hb.le)⟩
      have ht := bend_tail (hd.trans hda).le hb.le h
      exact ⟨hda.le.trans ht.1, ht.2⟩
    change D.symm (H (D (axis s))) = _
    rw [hf _ hline.1 hline.2 rfl, D.symm_apply_apply]
  obtain ⟨G, hG, he, hr⟩ := compactify (hd.trans hda) hc F hF
  refine ⟨G, hG, fun s hs ↦ ?_, fun s hs ↦ hr _ fun t ht ↦ ?_⟩
  · obtain ⟨hx, hy⟩ := bend_near hs (hH (axis s))
    have heq : F (axis s) = H (axis s) := by
      change D.symm (H (D (axis s))) = _
      rw [show D (axis s) = axis s from bend_axis hb.le (hs.trans hda.le)]
      exact D.symm_apply_eq.mpr hy.symm
    exact (he _ ((norm_axis s).le.trans (hs.trans hda.le)) (heq.symm ▸ hx)).trans heq
  rw [smul_axis]
  apply hfix
  rw [abs_mul, abs_of_pos (zero_lt_one.trans_le ht)]
  exact hs.trans (le_mul_of_one_le_left (abs_nonneg _) ht)


/-- A partial homeomorphism close to the identity and fixed in two
slabs admits an ambient extension along the axis. The extension is
supported in the radius-`c` cube and fixes both infinite end rays. -/
theorem extension :
    ∃ R : ℝ, π < R ∧ ∀ d c : ℝ, 0 < d → d < c → c < π / 8 →
      ∃ δ : ℝ, 0 < δ ∧ ∀ h : OpenPartialHomeomorph E E,
        (∀ x, ‖x‖ < R → x ∈ h.source ∧ dist (h x) x < δ) →
        (∀ x : E, ‖x‖ < R → d ≤ |x 0| → |x 0| ≤ π / 8 → h x = x) →
        ∃ G : E ≃ₜ E, (∀ x, c ≤ ‖x‖ → G x = x) ∧
          (∀ s : ℝ, |s| ≤ π / 8 → G (axis s) = h (axis s)) ∧
          ∀ s : ℝ, d ≤ |s| → G (axis s) = axis s := by
  obtain ⟨R, hR, hL⟩ := lift_lines
  refine ⟨R, hR, fun d c hd hdc hc ↦ ?_⟩
  obtain ⟨a, hda, hac⟩ := exists_between hdc
  let b := π / 8 - a
  have hb : 0 < b := sub_pos.mpr (hac.trans hc)
  have hab : a + b = π / 8 := add_sub_cancel _ _
  obtain ⟨δ, hδ, hl⟩ := hL _ (lt_min (sub_pos.mpr hda) hb)
  refine ⟨δ, hδ, fun h hh hw ↦ ?_⟩
  obtain ⟨H, hH, he, hr⟩ := hl h hh
  have hf (x : E) (hx : d ≤ |x 0|) (hy : |x 0| ≤ a + b) (hz : x 2 = 0) :
      H x = x := by
    rw [hab] at hy
    apply hr x hy hz
    intro y hny hxy
    exact hw y hny (hxy.symm ▸ hx) (hxy.symm ▸ hy)
  obtain ⟨G, hG, hg, htail⟩ := extend_line hd hda hb hac hH hf
  refine ⟨G, hG, fun s hs ↦ ?_, htail⟩
  have hn := (norm_axis s).le.trans hs
  rcases le_total |s| d with hsd | hsd
  · exact (hg s hsd).trans (he _ hn)
  exact (htail s hsd).trans (hw _ (hn.trans_lt (by linarith [pi_pos])) hsd hs).symm

assert_standard_axioms extension

end TopologyByExample.FixedPointIndex.Panel
