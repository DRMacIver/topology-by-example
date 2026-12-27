/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HalfSolenoid.Embedded

/-!
# Indecomposability and the homeomorphism invariant separating the two orbits

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.HalfSolenoid

open Set Filter Topology TopologicalSpace
open scoped unitInterval
open Function

theorem indecomposable : IndecomposableSpace Space := by
  intro A B ha hp hb hq he
  have hu : proj '' A ∪ proj '' B = univ := by
    rw [← image_union, he, image_univ, proj_onto.range_eq]
  exact (DyadicSolenoid.indecomposable _ _ (ha.image continuous_proj)
    (hp.image _ continuous_proj.continuousOn) (hb.image continuous_proj)
    (hq.image _ continuous_proj.continuousOn) hu).imp (full ha hp) (full hb hq)

theorem off_seam (e : Space ≃ₜ Space) {x : Space} (hx : charAt 0 (proj x) ≠ 1) :
    charAt 0 (proj (e x)) ≠ 1 := by
  obtain ⟨p, rfl⟩ := collapse_onto x
  let _ := isCompact_iff_compactSpace.mp (ArcFibres.compact_level (ht p))
  let _ := isConnected_iff_connectedSpace.mp (ArcFibres.level_connected (ht p))
  let _ := (ArcFibres.level_nontrivial (ht p)).coe_sort
  exact excludes_seam (ArcFibres.level_nested (ht p))
    (e.continuous.comp (continuous_collapse.comp (insert_continuous (compatible p))))
    (e.injective.comp (fibre_inj (compatible p) hx)) ⟨point p, rfl⟩

theorem seam_iff_homeomorph (e : Space ≃ₜ Space) (x : Space) :
    charAt 0 (proj (e x)) = 1 ↔ charAt 0 (proj x) = 1 := by
  exact ⟨fun h ↦ Classical.byContradiction fun hx ↦ off_seam e hx h,
    fun h ↦ Classical.byContradiction fun hx ↦ off_seam e.symm hx (by rwa [e.symm_apply_apply])⟩

theorem both_types : (∃ x, charAt 0 (proj x) = 1) ∧ (∃ y, charAt 0 (proj y) ≠ 1) := by
  have hs := (char_onto 0).comp proj_onto
  obtain ⟨y, hy⟩ := hs (Circle.exp Real.pi)
  exact ⟨hs 1, y, hy.trans_ne Circle.exp_pi_ne_one⟩

end TopologyByExample.HalfSolenoid
