/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Algebra.Group.Subgroup
import Mathlib.Tactic.TypeStar

/-!
# A connected non-group times a totally disconnected space is not a group

If `X` is preconnected and `Z` is totally disconnected, the connected component of a point
`(x, z)` of `X × Z` is `X × {z}`. When `X × Z` carries a topological group structure, the
connected component of the identity is a subgroup, which with the subspace topology is a
topological group homeomorphic to `X`. So `X` admits a topological group structure whenever
`X × Z` does (`admitsTopologicalGroupStructure_of_prod_left`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

variable {X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z]

/-- If `X × Z` admits a topological group structure, `X` is preconnected and `Z` is totally
disconnected, then `X` admits a topological group structure. -/
theorem admitsTopologicalGroupStructure_of_prod_left [PreconnectedSpace X]
    [TotallyDisconnectedSpace Z] (h : AdmitsTopologicalGroupStructure (X × Z)) :
    AdmitsTopologicalGroupStructure X := by
  obtain ⟨_, _⟩ := h.out
  set H := Subgroup.connectedComponentOfOne (X × Z)
  set z₀ : Z := (1 : X × Z).2
  have hH : ∀ x : X, (x, z₀) ∈ H := fun x ↦ by
    change (x, z₀) ∈ connectedComponent (1 : X × Z)
    rw [show (1 : X × Z) = ((1 : X × Z).1, z₀) from rfl, connectedComponent_prod,
      PreconnectedSpace.connectedComponent_eq_univ, connectedComponent_eq_singleton z₀]
    exact ⟨mem_univ x, rfl⟩
  have hH' : ∀ p ∈ H, p.2 = z₀ := fun p hp ↦ by
    change p ∈ connectedComponent (1 : X × Z) at hp
    rw [show (1 : X × Z) = ((1 : X × Z).1, z₀) from rfl, connectedComponent_prod,
      connectedComponent_eq_singleton z₀] at hp
    exact hp.2
  let e : X ≃ₜ H :=
    { toFun := fun x ↦ ⟨(x, z₀), hH x⟩
      invFun := fun p ↦ p.val.1
      left_inv := fun _ ↦ rfl
      right_inv := fun p ↦ Subtype.ext (Prod.ext rfl (hH' p.val p.property).symm)
      continuous_toFun := (continuous_id.prodMk continuous_const).subtype_mk _
      continuous_invFun := continuous_fst.comp continuous_subtypeVal }
  exact (Homeomorph.admitsTopologicalGroupStructure_iff e).2 ⟨inferInstance, inferInstance⟩

/-- The same with the factors exchanged. -/
theorem admitsTopologicalGroupStructure_of_prod_right [PreconnectedSpace Z]
    [TotallyDisconnectedSpace X] (h : AdmitsTopologicalGroupStructure (X × Z)) :
    AdmitsTopologicalGroupStructure Z :=
  admitsTopologicalGroupStructure_of_prod_left (X := Z) (Z := X)
    ((Homeomorph.admitsTopologicalGroupStructure_iff (Homeomorph.prodComm X Z)).1 h)

/-- Transfer clauses: if `X × Z` admits a topological group structure, so does a preconnected
factor whose other factor is totally disconnected. -/
theorem product_connected_nongroup :
    (PreconnectedSpace X → TotallyDisconnectedSpace Z →
        AdmitsTopologicalGroupStructure (X × Z) → AdmitsTopologicalGroupStructure X) ∧
      (PreconnectedSpace Z → TotallyDisconnectedSpace X →
        AdmitsTopologicalGroupStructure (X × Z) → AdmitsTopologicalGroupStructure Z) :=
  ⟨fun _ _ h ↦ admitsTopologicalGroupStructure_of_prod_left h,
    fun _ _ h ↦ admitsTopologicalGroupStructure_of_prod_right h⟩

end TopologyByExample
