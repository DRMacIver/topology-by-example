/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Homology.Product

/-!
# No first homology class is reversed by every sign

The two projections detect degree one. Each projection omits a
direction, so it kills such a class.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Module

namespace TopologyByExample.PolygonCover.Core

open CubeManifold (Iso)

private theorem orthogonal {U W : Set V} (h : U ⊆ T) (k : W ⊆ T) (d : Disjoint U W)
    (z : H W 1) : projectH h 1 (insertH k 1 z) = 0 := by
  rw [projectH, insertH, ← CubeManifold.hm_comp,
    CubeManifold.cut_comp_incl_const h k d, CubeManifold.hm_const _ le_rfl]

private theorem detect : Function.Injective ((projectH (S := A) Set.subset_union_left 1).prod
    (projectH (S := B) Set.subset_union_right 1)) := by
  have := finite_of_finrank_eq_succ one
  have := finite_of_finrank_eq_succ circle_one
  have := graph_count.finite 1
  apply (LinearMap.injective_iff_surjective_of_finrank_eq_finrank _).mpr
  · rintro ⟨u, v⟩
    refine ⟨insertH Set.subset_union_left 1 u + insertH Set.subset_union_right 1 v, ?_⟩
    rw [LinearMap.prod_apply, Function.prod, map_add, map_add, project_insert, project_insert,
      orthogonal _ _ disjoint, orthogonal _ _ disjoint.symm, add_zero, zero_add]
  · rw [finrank_prod, circle_one, graph_one, one]

theorem degree_one {W : Set V} (h : T ⊆ W) : Subsingleton (Iso graph T W 1) := by
  have zero (z : Iso graph T W 1) : z.val = 0 := by
    apply detect
    rw [LinearMap.prod_apply, map_zero]
    exact Prod.ext (project_kills _ h (i := 5) (by decide) (by decide) z.property)
      (project_kills _ h (i := 0) (by decide) (by decide) z.property)
  exact ⟨fun u v ↦ Subtype.ext ((zero u).trans (zero v).symm)⟩

end TopologyByExample.PolygonCover.Core
