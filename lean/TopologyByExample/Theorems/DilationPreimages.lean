/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShrinkingPreimages
public import Mathlib.Topology.Instances.Real.Lemmas
import TopologyByExample.Theorems.IntervalOscillation
import Mathlib.Topology.MetricSpace.Pseudo.Constructions
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.FieldSimp

/-!
# Oscillation under a dilation with shrinking inverse images

A map acts on a family of curves by multiplying the parameter
and changing the label. If connected inverse images of small balls
shrink, the oscillation on each fixed interval tends uniformly to
zero on rescaling towards the origin.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Filter Function

namespace TopologyByExample

variable {X Y : Type*} {G : Y → Y} {F : ℝ → X → Y} {p : X → X} {S : Set X} {d : ℝ}

/-- Iterate a dilation equation, allowing the map to permute or
identify the labels of curves. -/
theorem iterate_dilation (hp : MapsTo p S S) (hd : 0 < d)
    (he : ∀ t > 0, ∀ x ∈ S, G (F t x) = F (d * t) (p x))
    (n : ℕ) {t : ℝ} (ht : 0 < t) {x : X} (hx : x ∈ S) :
    G^[n] (F t x) = F (d ^ n * t) (p^[n] x) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [iterate_succ_apply', ih, he _ (mul_pos (pow_pos hd _) ht) _ (hp.iterate n hx),
      iterate_succ_apply', pow_succ', mul_assoc]

variable [PseudoMetricSpace Y] {K : Set Y} {r a b : ℝ}

/-- Oscillation on rescaled intervals tends to zero uniformly over
the compact space of labels. -/
theorem ShrinkingPreimagesOn.eventually_dist_rescaled [PseudoMetricSpace X]
    (h : ShrinkingPreimagesOn G K r) (hr : 0 < r) (hs : IsCompact S) (hp : MapsTo p S S)
    (hd : 0 < d) (ha : 0 < a)
    (hc : ContinuousOn (fun z : ℝ × X ↦ F z.1 z.2) (Ioi 0 ×ˢ S))
    (hm : ∀ t ∈ Icc a b, ∀ x ∈ S, F t x ∈ K)
    (he : ∀ t > 0, ∀ x ∈ S, G (F t x) = F (d * t) (p x))
    {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n : ℕ in atTop, ∀ x ∈ S, ∀ t ∈ Icc a b,
      dist (F (b / d ^ n) x) (F (t / d ^ n) x) < ε := by
  have hsub : Icc a b ×ˢ S ⊆ Ioi 0 ×ˢ S :=
    fun _ hz ↦ ⟨ha.trans_le hz.1.1, hz.2⟩
  obtain ⟨δ, hδ, hmod⟩ := Metric.uniformContinuousOn_iff.mp
    ((isCompact_Icc.prod hs).uniformContinuousOn_of_continuous (hc.mono hsub)) r hr
  refine eventually_dist_end_of_short_steps (fun n t ↦ F (t / d ^ n)) (half_pos hδ)
    (fun η hη ↦ ?_) hε
  filter_upwards [h η hη] with n hn s hs' t ht hst x hx
  have hd' := pow_pos hd n
  have hs₀ := ha.trans_le hs'.1
  have hf : ContinuousOn (fun u ↦ F (u / d ^ n) x) (Icc s t) :=
    hc.comp (f := fun u ↦ (u / d ^ n, x))
      ((continuous_id.div_const _).prodMk continuous_const).continuousOn fun _ hu ↦
        ⟨div_pos (hs₀.trans_le hu.1) hd', hx⟩
  have hxp := hp.iterate n hx
  refine hn _ (hm s hs' _ hxp) _ (isPreconnected_Icc.image _ hf) ?_
    _ (mem_image_of_mem _ (left_mem_Icc.mpr ht.1)) _ (mem_image_of_mem _ (right_mem_Icc.mpr ht.1))
  rintro _ ⟨u, hu, rfl⟩
  rw [mem_ball, iterate_dilation hp hd he n (div_pos (hs₀.trans_le hu.1) hd') hx,
    mul_div_cancel₀ _ hd'.ne']
  refine hmod (u, p^[n] x) ⟨⟨hs'.1.trans hu.1, hu.2.trans ht.2⟩, hxp⟩
    (s, p^[n] x) ⟨hs', hxp⟩ ?_
  rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg, Real.dist_eq,
    abs_of_nonneg (sub_nonneg.mpr hu.1)]
  exact ((sub_le_sub_right hu.2 s).trans hst).trans_lt (half_lt_self hδ)

end TopologyByExample
