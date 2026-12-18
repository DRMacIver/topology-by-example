/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFanRigid
import all TopologyByExample.Theorems.ProjectionFanRigid
import all TopologyByExample.Spaces.RigidDendrite

/-!
# An omitted endpoint of the rigid dendrite

The opposite endpoint of the root edge is the only point with first
coordinate one. As the radial contraction never increases a coordinate,
it preserves the complement of this point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.IndependentProjection.Missing

open RigidDendriteConstruction RigidDendrite

/-- The endpoint at the far end of the root edge. -/
def endpoint : RigidDendrite := tip0

theorem endpoint_ne : endpoint ≠ root := tip0_ne_root

private theorem before_endpoint {x : RigidDendrite} (hx : x ≠ endpoint) : coord x 0 < 1 := by
  refine lt_of_le_of_ne ((coord_le_len x 0).trans_eq edgeLen_zero) fun h ↦
    hx (ext_coord fun d ↦ ?_)
  by_cases hd : d = 0
  · subst d
    rw [h, endpoint, tip0, coord_edgePoint_self]
  rw [endpoint, tip0, coord_edgePoint_notMem _ _ _ _ (by simp [ancestors, hd])]
  by_contra hn
  have hp : 0 < coord x d := lt_of_le_of_ne (coord_nonneg x d) (Ne.symm hn)
  obtain ⟨c, hc, hc0, hpc⟩ := exists_child_of_strictAncestors
    (Finset.mem_erase.2 ⟨Ne.symm hd, zero_mem_ancestors d⟩)
  have ha := coord_parent_of_pos x hc0 (coord_pos_of_ancestor x hc hp)
  have ht := attach_lt_parent hc0
  rw [hpc, h] at ha
  rw [hpc, edgeLen_zero] at ht
  exact ht.ne ha.symm

theorem radial_preserves (t : I) :
    MapsTo (fun y ↦ Fan.radial (t, y)) {endpoint}ᶜ {endpoint}ᶜ := by
  intro x hx he
  have h : coord (Fan.radial (t, x)) 0 < 1 :=
    (coord_geodesic_le _ x 0).trans_lt (before_endpoint hx)
  change Fan.radial (t, x) = endpoint at he
  rw [he, endpoint, tip0, coord_edgePoint_self] at h
  exact h.false

theorem path_complement : IsPathConnected ({endpoint}ᶜ : Set RigidDendrite) := by
  refine ⟨root, endpoint_ne.symm, fun x hx ↦ ?_⟩
  let p : Path root x :=
    ⟨⟨fun t ↦ Fan.radial (t, x), Fan.radial.continuous.comp
      (continuous_id.prodMk continuous_const)⟩, Fan.radial.map_zero_left x,
      Fan.radial.map_one_left x⟩
  exact ⟨p, fun t ↦ radial_preserves t hx⟩

end TopologyByExample.IndependentProjection.Missing
