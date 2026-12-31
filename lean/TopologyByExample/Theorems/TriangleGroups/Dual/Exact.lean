/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Boundary
public import TopologyByExample.Theorems.TriangleGroups.Dual.Primitives

/-!
# Exactness of the single triangle complex

Modulo the image of the edge boundary all vertices agree. Modulo
the image of the triangle boundary the tautological function on
edges admits a primitive. Together these yield a contraction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual

variable {t : Signature}

/-- A chosen vertex. -/
def origin (t : Signature) : Vertex t := vertex (1 : t.W) 0

theorem fill_vertex (a : Vertex t) :
    atom a - atom (origin t) ∈ LinearMap.range (d₁ t) := by
  let q := (LinearMap.range (d₁ t)).mkQ
  let f (w : t.W) (i : Fin 3) := q (atom (vertex w i))
  have sides (w : t.W) (i : Fin 3) : f w (i + 2) = f w (i + 1) := by
    apply sub_eq_zero.mp
    change q _ - q _ = _
    rw [← map_sub, ← d₁_edge]
    exact (Submodule.Quotient.mk_eq_zero _).mpr ⟨_, rfl⟩
  have within (w : t.W) (i : Fin 3) : f w i = f w 0 := by
    fin_cases i
    · rfl
    · exact sides w 2
    · exact (sides w 1).symm
  have same (w : t.W) : f w 0 = f 1 0 := by
    induction w using t.matrix.toCoxeterSystem.simple_induction_right with
    | one => rfl
    | mul_simple_right w i ih =>
      change f (w * t.s i) 0 = _
      rw [← within (w * t.s i) (i + 1), ← ih, ← within w (i + 1)]
      exact congrArg (fun v ↦ q (atom v))
        (vertex_step w _ _ ((by decide : ∀ i : Fin 3, i + 1 ≠ i) i))
  apply (Submodule.Quotient.mk_eq_zero _).mp
  change q _ = _
  rw [map_sub]
  refine sub_eq_zero.mpr ?_
  induction a using vertex_cases with
  | h d i => exact (within d.val i).trans (same d.val)

theorem fill_edge (z : Ch (Edge t)) (h : d₁ t z = 0) :
    z ∈ LinearMap.range (d₂ t) := by
  let q := (LinearMap.range (d₂ t)).mkQ
  have key (w : t.W) :
      q (atom (edge w 0)) + q (atom (edge w 1)) + q (atom (edge w 2)) = 0 := by
    rw [← map_add, ← map_add, ← d₂_atom]
    exact (Submodule.Quotient.mk_eq_zero _).mpr ⟨_, rfl⟩
  obtain ⟨f, hf⟩ := primitive (fun e ↦ q (atom e)) key
  have eq : (lin f).comp (d₁ t) = q := by
    apply on_atoms
    intro e
    induction e using edge_cases with
    | h d i =>
      rw [LinearMap.comp_apply, d₁_edge, map_sub, lin_atom, lin_atom]
      exact hf d.val i
  apply (Submodule.Quotient.mk_eq_zero _).mp
  change q z = _
  rw [← eq, LinearMap.comp_apply, h, map_zero]

/-- An integral contraction to the chosen vertex. No equivariance
of this contraction is required. -/
structure Contraction (t : Signature) where
  /-- Paths from the origin. -/
  path : Ch (Vertex t) →ₗ[ℤ] Ch (Edge t)
  /-- Fillers of the circuits closed up by the chosen paths. -/
  fill : Ch (Edge t) →ₗ[ℤ] Ch t.W
  /-- Endpoints. -/
  endpoints : ∀ x, d₁ t (path x) = x - aug _ x • atom (origin t)
  /-- Edges. -/
  sides : ∀ y, d₂ t (fill y) = y - path (d₁ t y)
  /-- Top degree. -/
  face : ∀ z, fill (d₂ t z) = z

theorem contraction (t : Signature) [Infinite t.W] : Nonempty (Contraction t) := by
  choose p hp using fun a : Vertex t ↦ fill_vertex a
  let path := lin p
  have bound (z) : d₁ t (path z) = z - aug _ z • atom (origin t) := by
    induction z using chain_induction with
    | zero => simp
    | add x y hx hy =>
      rw [map_add, map_add, hx, hy, map_add, add_smul, add_sub_add_comm]
    | term s k =>
      simp only [path, map_smul, lin_atom, hp, aug_atom, smul_sub, smul_eq_mul, mul_one]
  have lift (e : Edge t) : atom e - path (d₁ t (atom e)) ∈ LinearMap.range (d₂ t) := by
    apply fill_edge
    rw [map_sub, bound, aug_d₁, zero_smul, sub_zero, sub_self]
  choose l hl using lift
  let fill := lin l
  have edgeBound (y) : d₂ t (fill y) = y - path (d₁ t y) := by
    induction y using chain_induction with
    | zero => simp
    | add x y hx hy =>
      rw [map_add, map_add, hx, hy, map_add, map_add, add_sub_add_comm]
    | term s k => simp only [fill, map_smul, lin_atom, hl, smul_sub]
  refine ⟨⟨path, fill, bound, edgeBound, fun z ↦ d₂_injective ?_⟩⟩
  rw [edgeBound, d₁_d₂, map_zero, sub_zero]

end TopologyByExample.TriangleGroups.Dual
