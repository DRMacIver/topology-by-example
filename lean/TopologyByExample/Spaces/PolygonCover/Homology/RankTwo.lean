/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Homology.Collapse

/-!
# The dimension left after projecting onto the three tori

Each torus contributes a line in degree two and the three projections
are jointly surjective. This leaves at most two dimensions for the
classes reversed by every sign.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Module

namespace TopologyByExample.PolygonCover.Core

open CubeManifold (Iso Square)

private abbrev P : Set V := A ∪ {5, 7}
private abbrev Q : Set V := A ∪ {5, 10}
private abbrev R : Set V := A ∪ {7, 10}

private theorem hp : P ⊆ T := Set.subset_def.mpr (by decide +kernel)
private theorem hq : Q ⊆ T := Set.subset_def.mpr (by decide +kernel)
private theorem hr : R ⊆ T := Set.subset_def.mpr (by decide +kernel)

private theorem dimP : finrank ℚ (H P 2) = 1 :=
  (show Square graph 0 2 5 7 by constructor <;> decide +kernel).homology_two

private theorem dimQ : finrank ℚ (H Q 2) = 1 :=
  (show Square graph 0 2 5 10 by constructor <;> decide +kernel).homology_two

private theorem dimR : finrank ℚ (H R 2) = 1 :=
  (show Square graph 0 2 7 10 by constructor <;> decide +kernel).homology_two

private def triple : H T 2 →ₗ[ℚ] H P 2 × H Q 2 × H R 2 :=
  (projectH hp 2).prod ((projectH hq 2).prod (projectH hr 2))

private theorem triple_onto : Function.Surjective triple := by
  have pq : P ∩ Q = A ∪ {5} := Set.ext (by decide +kernel)
  have pr : P ∩ R = A ∪ {7} := Set.ext (by decide +kernel)
  have qr : Q ∩ R = A ∪ {10} := Set.ext (by decide +kernel)
  rintro ⟨x, y, z⟩
  refine ⟨insertH hp 2 x + insertH hq 2 y + insertH hr 2 z, ?_⟩
  simp only [triple, LinearMap.prod_apply, Function.prod, map_add, project_insert,
    project_other hp hq (by decide) pq, project_other hp hr (by decide) pr,
    project_other hq hp (by decide) ((Set.inter_comm _ _).trans pq),
    project_other hq hr (by decide) qr,
    project_other hr hp (by decide) ((Set.inter_comm _ _).trans pr),
    project_other hr hq (by decide) ((Set.inter_comm _ _).trans qr), Prod.mk_add_mk, add_zero,
    zero_add]

private theorem triple_kernel : finrank ℚ (LinearMap.ker triple) = 2 := by
  have := finite_of_finrank_eq_succ two
  have := finite_of_finrank_eq_succ dimP
  have := finite_of_finrank_eq_succ dimQ
  have := finite_of_finrank_eq_succ dimR
  have e := triple.finrank_range_add_finrank_ker
  rw [LinearMap.range_eq_top.mpr triple_onto, finrank_top, finrank_prod, finrank_prod,
    dimP, dimQ, dimR, two] at e
  omega

theorem degree_two {W : Set V} (h : T ⊆ W) : finrank ℚ (Iso graph T W 2) ≤ 2 := by
  have := finite_of_finrank_eq_succ two
  refine (Submodule.finrank_mono (t := LinearMap.ker triple) ?_).trans_eq triple_kernel
  intro x hx
  exact Prod.ext (project_kills hp h (i := 10) (by decide) (by decide) hx)
    (Prod.ext (project_kills hq h (i := 7) (by decide) (by decide) hx)
      (project_kills hr h (i := 5) (by decide) (by decide) hx))

end TopologyByExample.PolygonCover.Core
