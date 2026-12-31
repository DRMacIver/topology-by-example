/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Types
public import TopologyByExample.Spaces.MarkedTriangle.Labels
public import TopologyByExample.Spaces.MarkedTriangle.Sites
public import TopologyByExample.Spaces.MarkedTriangle.ChainMap
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The Euler characteristic of the second surface

There are three types of vertices with stabilizer orders three,
seven and thirteen. Each of the three edge types and two chamber
types has trivial stabilizer. Clearing denominators by 273 gives
minus 122 times the order of the label group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open MulAction Subgroup

namespace TopologyByExample.TriangleGroups.Marked

open Signature TriangleGroups.Dual

attribute [local instance] vertexAction edgeAction act₀ act₁ act₂

theorem second_stab (i : Fin 3) :
    Nat.card (stabilizer second.D ((vertexTypes second).lift i)) = second.n i := by
  have he : stabilizer second.D ((vertexTypes second).lift i) = zpowers (second.rot i) := by
    apply SetLike.ext
    intro g
    change tr₀ g (vertex (1 : second.D).val i) = vertex (1 : second.D).val i ↔ _
    rw [fixed_vertex, inv_one, one_mul, mul_one]
  rw [he, Nat.card_zpowers, Letters.second_realizes.exact_order]

theorem second_vertex :
    273 * traceOrbit J (S := Vertex second) LinearMap.id = (Nat.card Letters.G : ℤ) * 151 := by
  have := vertex_free J J_corner
  have := finite₀ J
  let w : Fin 3 → ℤ := ![91, 39, 21]
  rw [secondCover.identity_trace (vertexTypes second) (fun _ _ ↦ rfl) 273 w (fun i ↦ by
    rw [second_stab]
    fin_cases i <;> decide +kernel)]
  rw [Fin.sum_univ_three]
  rfl

theorem second_edge :
    traceOrbit J (S := Edge second) LinearMap.id = (Nat.card Letters.G : ℤ) * 3 := by
  have := edge_free J
  have := finite₁ J
  have h : IsCancelSMul second.D (Edge second) := by
    apply isCancelSMul_iff_eq_one_of_smul_eq.mpr
    intro g e he
    exact mul_right_cancel ((show g * e.pos = e.pos from congrArg Edge.pos he).trans
      (one_mul _).symm)
  have hw := secondCover.identity_trace (edgeTypes second) (fun _ _ ↦ rfl)
    1 (fun _ ↦ 1) (fun _ ↦ by rw [free_stab, Nat.cast_one, one_mul])
  simpa using hw

theorem second_chamber :
    traceOrbit J (S := second.W) LinearMap.id = (Nat.card Letters.G : ℤ) * 2 := by
  have := chamber_free J
  have := finite₂ J
  have h : IsCancelSMul second.D second.W := by
    apply isCancelSMul_iff_eq_one_of_smul_eq.mpr
    intro g e he
    exact Subtype.ext (mul_right_cancel
      ((show g.val * e = e from he).trans (one_mul _).symm))
  have hw := secondCover.identity_trace (chamberTypes second) (fun _ _ ↦ rfl)
    1 (fun _ ↦ 1) (fun _ ↦ by rw [free_stab, Nat.cast_one, one_mul])
  simpa using hw

theorem second_trace :
    273 * surfaceTrace J LinearMap.id LinearMap.id LinearMap.id =
      (Nat.card Letters.G : ℤ) * (-122) := by
  unfold surfaceTrace
  rw [mul_add, mul_sub, second_vertex, second_edge, second_chamber]
  ring

assert_standard_axioms second_trace

end TopologyByExample.TriangleGroups.Marked
