/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Remainder
public import TopologyByExample.Spaces.InjectiveGroup.StageChange
import Mathlib.Tactic.Linarith

/-!
# Uniform continuity of adaptive rounding

Near binary inputs we use the direct accuracy bound. Elsewhere the
fractionality is bounded below, giving a uniform estimate on the combined
probability of changes in the horizontal tests.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

noncomputable section
namespace Cylinder

variable {B : Base}

theorem near (f g : Cylinder B) :
    dist f.rounded g.rounded ≤ 22 * f.amount + 12 * dist f g := by
  change dist f.rounded.indicator g.rounded.indicator ≤ _
  have h := dist_triangle4 f.rounded.indicator f g g.rounded.indicator
  rw [dist_comm _ f] at h
  have hg := g.amount_change f
  rw [dist_comm] at hg
  linarith only [h, f.rounding_bound, g.rounding_bound, hg]

theorem away (f g : Cylinder B) {r : ℝ} (hr : 0 < r)
    (hf : r ≤ f.amount ^ 2) (hg : r ≤ g.amount ^ 2) {t : ℝ} (ht : 0 < t) :
    dist f.rounded g.rounded ≤
      (2 * r⁻¹) * t + (1 + r⁻¹ * t⁻¹ + 2 * r⁻¹ * r⁻¹) * dist f g := by
  have hf' : f.amount ≠ 0 := fun h ↦ by rw [h] at hf; linarith
  have hg' : g.amount ≠ 0 := fun h ↦ by rw [h] at hg; linarith
  have hp := le_max_left f.length g.length
  have hq := le_max_right f.length g.length
  exact ((f.stage_change g hp hq hf' hg').trans
    (add_le_add_right (f.sum_prob_change g hp hq hr hf hg ht) _)).trans_eq (by ring)

theorem uc_rounded : UniformContinuous (rounded (B := B)) := by
  refine Metric.uniformContinuous_iff.mpr fun ε hε ↦ ?_
  let θ := ε / 64
  let r := θ ^ 2
  have hθ : 0 < θ := by unfold θ; positivity
  have hr : 0 < r := sq_pos_of_pos hθ
  obtain ⟨t, ht, ht'⟩ := exists_pos_mul_lt (half_pos hε) (2 * r⁻¹)
  let C := 1 + r⁻¹ * t⁻¹ + 2 * r⁻¹ * r⁻¹
  have hc : 0 < C := by unfold C; positivity
  obtain ⟨δ, hδ, hδ'⟩ := exists_pos_mul_lt (half_pos hε) C
  refine ⟨min θ δ, lt_min hθ hδ, fun f g h ↦ ?_⟩
  rw [lt_min_iff] at h
  rcases lt_or_ge f.amount θ with hf | hf
  · apply (near f g).trans_lt
    unfold θ at *
    linarith only [hf, h.1, hε]
  rcases lt_or_ge g.amount θ with hg | hg
  · rw [dist_comm]
    apply (near g f).trans_lt
    rw [dist_comm g f]
    unfold θ at *
    linarith only [hg, h.1, hε]
  have hf' := pow_le_pow_left₀ hθ.le hf 2
  have hg' := pow_le_pow_left₀ hθ.le hg 2
  exact (f.away g hr hf' hg' ht).trans_lt ((add_lt_add ht'
    ((mul_lt_mul_of_pos_left h.2 hc).trans hδ')).trans_eq (add_halves ε))

end Cylinder
end
end TopologyByExample.InjectiveGroup
