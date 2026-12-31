/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.FreeLift
public import TopologyByExample.Theorems.TriangleGroups.Dual.OrbitTrace
public import TopologyByExample.Theorems.TriangleGroups.Dual.Exact

/-!
# Extending an equivariant vertex map to the triangle complex

Oriented edges and chambers are free orbits under every subgroup
of even words. Extend the map by filling their boundaries.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual

attribute [local instance] act₀ act₁ act₂

variable {t : Signature} {D : Subgroup t.D}

theorem edge_free (D : Subgroup t.D) : IsCancelSMul D (Edge t) := by
  rw [isCancelSMul_iff_eq_one_of_smul_eq]
  intro g e h
  have he : g.val * e.pos = e.pos := congrArg Edge.pos h
  exact Subtype.ext (mul_right_cancel (he.trans (one_mul _).symm))

theorem chamber_free (D : Subgroup t.D) : IsCancelSMul D t.W := by
  rw [isCancelSMul_iff_eq_one_of_smul_eq]
  intro g w h
  have he : g.val.val * w = w := h
  exact Subtype.ext (Subtype.ext (mul_right_cancel (he.trans (one_mul _).symm)))

theorem shift_d₁ (g : D) (z : Ch (Edge t)) : d₁ t (shift g z) = shift g (d₁ t z) :=
  tr_d₁ g.val z

theorem shift_d₂ (g : D) (z : Ch t.W) : d₂ t (shift g z) = shift g (d₂ t z) :=
  tr_d₂ g.val z

/-- A twisted equivariant chain map, bijective on vertices. -/
structure SurfaceMap (a : D ≃* D) where
  /-- Underlying vertex permutation. -/
  vertices : Vertex t ≃ Vertex t
  /-- Action on edges. -/
  edges : Module.End ℤ (Ch (Edge t))
  /-- Action on chambers. -/
  chambers : Module.End ℤ (Ch t.W)
  /-- Equivariance on vertices. -/
  equiv₀ : ∀ (g : D) x, vertices (g • x) = a g • vertices x
  /-- Equivariance on edges. -/
  equiv₁ : Twists a edges
  /-- Equivariance on chambers. -/
  equiv₂ : Twists a chambers
  /-- Boundary compatibility on edges. -/
  sides : ∀ z, d₁ t (edges z) = push vertices (d₁ t z)
  /-- Boundary compatibility on chambers. -/
  faces : ∀ z, d₂ t (chambers z) = edges (d₂ t z)

variable {a : D ≃* D}

theorem SurfaceMap.extend [Infinite t.W] (u : Vertex t ≃ Vertex t)
    (h : ∀ (g : D) x, u (g • x) = a g • u x) : ∃ F : SurfaceMap a, F.vertices = u := by
  have := chamber_free D
  have := edge_free D
  have eq : Twists a (push u) := twists_atoms (by
    intro g x
    rw [push_atom, push_atom, h, shift_atom])
  have p : Twists a ((push u).comp (d₁ t)) := by
    intro g z
    rw [LinearMap.comp_apply, shift_d₁, eq, LinearMap.comp_apply]
  obtain ⟨C⟩ := contraction t
  have lift (e : Edge t) : (push u).comp (d₁ t) (atom e) ∈ LinearMap.range (d₁ t) := by
    refine ⟨C.path ((push u).comp (d₁ t) (atom e)), (C.endpoints _).trans ?_⟩
    induction e using edge_cases with
    | h d i =>
      simp only [LinearMap.comp_apply, d₁_edge, map_sub, push_atom, aug_atom, sub_self,
        zero_smul, sub_zero]
  obtain ⟨E, he, be⟩ := lift_free a (d₁ t) shift_d₁ _ p lift
  have q : Twists a (E.comp (d₂ t)) := by
    intro g z
    rw [LinearMap.comp_apply, shift_d₂, he, LinearMap.comp_apply]
  obtain ⟨F, hf, bf⟩ := lift_free a (d₂ t) shift_d₂ _ q fun w ↦ by
    apply fill_edge
    rw [LinearMap.comp_apply, be, LinearMap.comp_apply, d₁_d₂, map_zero]
  exact ⟨⟨u, E, F, h, he, hf, be, bf⟩, rfl⟩

end TopologyByExample.TriangleGroups.Dual
