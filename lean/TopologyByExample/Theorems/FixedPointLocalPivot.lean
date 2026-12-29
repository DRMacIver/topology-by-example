/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointGermCompression
public import TopologyByExample.Theorems.FixedPointAlexander
public import TopologyByExample.Theorems.FixedPointIsotopyChart
import Mathlib.Tactic.NormNum

/-!
# An isolated fixed point with a locally realisable germ

Halve the radii in a half-sized coordinate box and taper the
compression to the identity on the boundary of the unit box.
The Alexander trick gives a supported isotopy to this map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {E X : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]
  [MetricSpace X]

open BrownMonotone in
omit [ProperSpace E] in
private theorem halve_radii :
    ∃ g : E ≃ₜ E, (∀ x, x ∉ ball 0 1 → g x = x) ∧ g 0 = 0 ∧
      ∀ x ∈ closedBall 0 (1 / 2), g x = x → x = 0 := by
  have hb : (0 : ℝ) < 1 / 2 := by norm_num
  have hb' : (1 / 2 : ℝ) < 1 := by norm_num
  have hc : (0 : ℝ) < 1 / 4 := by norm_num
  have hc' : (1 / 4 : ℝ) < 1 := by norm_num
  let g := radialBend (E := E) 0 (1 / 2) (1 / 4) 1 le_rfl hb hb' hc hc'
  refine ⟨g, fun x hx ↦ radialBend_eq_of_le_norm _ _ _ _ le_rfl hb hb' hc hc'
    (not_lt.mp fun h ↦ hx (mem_ball_zero_iff.mpr h)), radialMap_zero _, fun x hx hfix ↦ ?_⟩
  have heq : ‖g x‖ = 1 / 2 * ‖x‖ := by
    change ‖radialMap _ x‖ = _
    rw [norm_radialMap _ (bendOrderIso_apply_le _ _ _ _ hb hb' hc hc' le_rfl)]
    unfold bendOrderIso
    rw [joinOrderIso_apply_ge _ _ _ _ (norm_nonneg _),
      joinOrderIso_apply_le _ _ _ _ ((mem_closedBall_zero_iff.mp hx).trans hb'.le),
      joinOrderIso_apply_le _ _ _ _ (mem_closedBall_zero_iff.mp hx), affineOrderIso_apply]
    norm_num
  rw [hfix] at heq
  exact by_contra fun h ↦ heq.symm.not_lt
    (mul_lt_of_lt_one_left (norm_pos_iff.mpr h) hb')

/-- Inside a unit chart box choose an isotopy whose endpoint has
just one fixed point in the closed half-sized box and can be
realised near that point with arbitrarily small support. -/
theorem pivot_in_chart [TietzeExtension.{0, 0} E] {e : E → X} (he : IsOpenEmbedding e) :
    ∃ H ∈ Isotopy.supportedIn (e '' ball 0 1), H.map 1 (e 0) = e 0 ∧
      CanLocalize (H.map 1) (e 0) ∧
      ∀ x ∈ e '' closedBall 0 (1 / 2), H.map 1 x = x → x = e 0 := by
  obtain ⟨g, hg, h₀, hfix⟩ := halve_radii (E := E)
  obtain ⟨C, hc, h₁⟩ := Isotopy.alexander one_pos hg
  obtain ⟨H, heq, hout⟩ := extend_chart_isotopy he C hc
  have hf : H.map 1 (e 0) = e 0 := by rw [heq, h₁, h₀]
  refine ⟨H, hout, hf, CanLocalize.of_chart_compact he (mem_range_self 0) hf
    ((isCompact_closedBall 0 1).image he.continuous) (image_subset_range ..)
    (fun x hx ↦ hout _ _ fun h ↦ hx (image_mono ball_subset_closedBall h)), ?_⟩
  rintro _ ⟨x, hx, rfl⟩ h
  rw [heq, h₁] at h
  exact congrArg e (hfix x hx (he.injective h))

end TopologyByExample.FixedPointIndex
