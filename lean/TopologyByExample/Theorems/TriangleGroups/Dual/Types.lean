/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrbitLefschetz.Projection
public import TopologyByExample.Theorems.TriangleGroups.Dual.Translation

/-!
# Cell orbits under the full even subgroup

The types of vertices and edges classify their respective orbits.
Chambers have two orbits, distinguished by parity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual

open OrbitLefschetz

variable (t : Signature)

/-- The action of all even words on vertices. -/
@[instance_reducible] def vertexAction : MulAction t.D (Vertex t) where
  smul := tr₀
  one_smul := tr₀_one
  mul_smul := tr₀_mul

/-- The action of all even words on edges. -/
@[instance_reducible] def edgeAction : MulAction t.D (Edge t) where
  smul := tr₁
  one_smul := tr₁_one
  mul_smul := tr₁_mul

attribute [local instance] vertexAction edgeAction

/-- Label vertex orbits by their types. -/
def vertexTypes : Projection t.D (Vertex t) (Fin 3) where
  label := Vertex.index
  lift i := vertex (1 : t.D).val i
  section_eq _ := rfl
  orbit x y := by
    constructor
    · induction x using vertex_cases with
      | h d i =>
        induction y using vertex_cases with
        | h e j =>
          change i = j → _
          rintro rfl
          refine ⟨d * e⁻¹, ?_⟩
          change tr₀ _ _ = _
          rw [tr₀_vertex, ← Subgroup.coe_mul, inv_mul_cancel_right]
    · rintro ⟨g, rfl⟩
      rfl

/-- Label edge orbits by their types. -/
def edgeTypes : Projection t.D (Edge t) (Fin 3) where
  label := Edge.index
  lift i := edge (1 : t.D).val i
  section_eq _ := rfl
  orbit x y := by
    constructor
    · induction x using edge_cases with
      | h d i =>
        induction y using edge_cases with
        | h e j =>
          change i = j → _
          rintro rfl
          refine ⟨d * e⁻¹, ?_⟩
          change tr₁ _ _ = _
          rw [tr₁_edge, ← Subgroup.coe_mul, inv_mul_cancel_right]
    · rintro ⟨g, rfl⟩
      rfl

/-- Label chamber orbits by parity. -/
def chamberTypes : Projection t.D t.W Bool where
  label x := decide (t.parity x = 1)
  lift b := if b then 1 else t.s 0
  section_eq b := by cases b <;> simp
  orbit x y := by
    constructor
    · intro h
      have e : t.parity x = t.parity y := by
        rcases Int.units_eq_one_or (t.parity x) with hx | hx <;>
          rcases Int.units_eq_one_or (t.parity y) with hy | hy <;> simp_all
      exact ⟨⟨x * y⁻¹, by rw [MonoidHom.mem_ker, map_mul, map_inv, e, mul_inv_cancel]⟩,
        inv_mul_cancel_right x y⟩
    · rintro ⟨g, rfl⟩
      change decide (t.parity (g.val * y) = 1) = _
      rw [map_mul, parity_even, one_mul]

end TopologyByExample.TriangleGroups.Dual
