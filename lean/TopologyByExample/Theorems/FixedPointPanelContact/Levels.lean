/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcAvoidance.Plateau
import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.Lemmas

/-!
# Moving a compact nowhere dense set off another on the line

First choose finitely many levels about which the first set can
be compressed. A single small translation carries these levels
off the second set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.PanelContact

open ArcAvoidance Metric

/-- An arbitrarily small increasing homeomorphism of the line can
move one compact nowhere dense set off another. -/
theorem move_levels {K T : Set ℝ} (hk : IsCompact K) (hK : interior K = ∅)
    (ht : IsClosed T) (hT : interior T = ∅) {ε : ℝ} (hε : 0 < ε) :
    ∃ h : ℝ ≃o ℝ, (∀ s, dist (h s) s < ε) ∧ Disjoint (h '' K) T := by
  obtain ⟨F, hf, hc⟩ := compress_levels hk hK (half_pos hε)
  have hd : Dense Tᶜ := by rw [dense_iff_closure_eq, closure_compl, hT, compl_empty]
  let U (t : ℝ) := (Homeomorph.addLeft t) ⁻¹' Tᶜ
  have ho (t) (_ : t ∈ F) : IsOpen (U t) :=
    ht.isOpen_compl.preimage (Homeomorph.addLeft t).continuous
  have hw := dense_biInter_of_isOpen ho hf.countable fun t _ ↦
    hd.preimage (Homeomorph.addLeft t).isOpenMap
  obtain ⟨d, hδ, hw'⟩ := Metric.dense_iff.mp hw 0 _ (half_pos hε)
  let v := Homeomorph.addRight d
  have hs : v '' F ⊆ Tᶜ := image_subset_iff.mpr fun t ht ↦ mem_iInter₂.mp hw' t ht
  obtain ⟨δ, hδ', hsub⟩ := (hf.image v).isCompact.exists_cthickening_subset_open
    ht.isOpen_compl hs
  obtain ⟨h, hh, hnear⟩ := hc δ hδ'
  refine ⟨h.trans (OrderIso.addRight d), fun s ↦ ?_, disjoint_left.mpr ?_⟩
  · change dist (h s + d) s < ε
    have h₁ : dist (h s + d) (h s) < ε / 2 := by
      simpa only [Real.dist_eq, add_sub_cancel_left, sub_zero] using (mem_ball.mp hδ)
    exact (dist_triangle _ (h s) _).trans_lt
      ((add_lt_add h₁ (hh s)).trans_eq (add_halves _))
  rintro _ ⟨s, hs', rfl⟩
  obtain ⟨t, ht', hst⟩ := hnear s hs'
  apply hsub
  apply mem_cthickening_of_dist_le _ _ _ _ (mem_image_of_mem v ht')
  change dist (h s + d) (t + d) ≤ δ
  rw [Real.dist_eq, add_sub_add_right_eq_sub]
  simpa only [Real.dist_eq] using hst.le

end TopologyByExample.FixedPointIndex.PanelContact
