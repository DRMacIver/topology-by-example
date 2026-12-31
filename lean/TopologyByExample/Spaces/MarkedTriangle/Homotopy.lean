/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.ChainMap

/-!
# A left inverse on top-dimensional homology

Extend the inverse vertex permutation to a chain map. The
composite and the identity coincide on vertices. Fill their
difference on edges and use injectivity of the boundary on
chambers to finish the equivariant homotopy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual

attribute [local instance] act₀ act₁ act₂

variable {t : Signature} [Infinite t.W] {D : Subgroup t.D} {a : D ≃* D}

theorem SurfaceMap.left_inverse (F : SurfaceMap a) :
    ∃ (G : SurfaceMap a.symm) (S : Ch (Edge t) →ₗ[ℤ] Ch t.W),
      (∀ (g : D) z, S (shift g z) = shift g (S z)) ∧
        ∀ z, G.chambers (F.chambers z) - z = S (d₂ t z) := by
  have := edge_free D
  obtain ⟨G, hG⟩ := SurfaceMap.extend (a := a.symm) F.vertices.symm fun g x ↦ by
    apply F.vertices.injective
    rw [F.vertices.apply_symm_apply, F.equiv₀, a.apply_symm_apply, F.vertices.apply_symm_apply]
  have inv : (push G.vertices).comp (push F.vertices) = LinearMap.id := by
    apply on_atoms
    intro x
    rw [LinearMap.comp_apply, push_atom, push_atom, hG, Equiv.symm_apply_apply,
      LinearMap.id_apply]
  let E := G.edges.comp F.edges - LinearMap.id
  have eq : Twists (MulEquiv.refl D) E := by
    intro g z
    simp only [E, LinearMap.sub_apply, LinearMap.comp_apply, LinearMap.id_apply,
      MulEquiv.refl_apply, map_sub]
    rw [F.equiv₁ g z, G.equiv₁, a.symm_apply_apply]
  obtain ⟨S, hs, he⟩ := lift_free (MulEquiv.refl D) (d₂ t) shift_d₂ E eq fun u ↦ by
    apply fill_edge
    rw [show E (atom u) = G.edges (F.edges (atom u)) - atom u from rfl, map_sub, G.sides,
      F.sides, ← LinearMap.comp_apply, inv, LinearMap.id_apply, sub_self]
  refine ⟨G, S, hs, fun z ↦ d₂_injective ?_⟩
  rw [map_sub, G.faces, F.faces, he]
  rfl

end TopologyByExample.TriangleGroups.Dual
