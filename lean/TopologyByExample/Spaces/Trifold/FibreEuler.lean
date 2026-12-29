/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Trifold.Model
public import TopologyByExample.Theorems.TriangleGroups.Dual.Extension.EulerCounts
public import TopologyByExample.Spaces.MarkedTriangle.SecondTrace
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases

/-!
# Negative Euler number of the fibre

The three vertex types of the last plane have stabilizer orders
three, seven and thirteen. This gives a negative alternating count
after quotienting by the rigid label kernel.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Trifold

open Signature TriangleGroups.Dual Dual.Extension Dual.Product
open MulAction

attribute [local instance] vertexAction edgeAction act₀ act₁ act₂

/-- The alternating-group cover associated to the last coordinate. -/
def lastLabel : OrbitCover K second.D Letters.G where
  inc := K.subtype
  label := μ.codRestrict Letters.G fun x ↦
    range_label ▸ (show μ x ∈ μ.range from ⟨x, rfl⟩)
  onto := by
    intro a
    obtain ⟨x, hx⟩ := (show a.val ∈ μ.range by rw [range_label]; exact a.property)
    exact ⟨x, Subtype.ext hx⟩
  kernel x := by
    constructor
    · intro h
      exact ⟨⟨x, congrArg (fun a : Letters.G ↦ a.val) h⟩, rfl⟩
    · rintro ⟨k, rfl⟩
      exact Subtype.ext k.property

theorem fibre_vertices :
    273 * (Nat.card (labels₀ K).I : ℤ) = (Nat.card Letters.G : ℤ) * 151 := by
  have := Marked.vertex_free K K_corner
  have := finite₀ K
  let w : Fin 3 → ℤ := ![91, 39, 21]
  change 273 * (Nat.card (Orbits K (Vertex second)) : ℤ) = _
  rw [← trace_card, lastLabel.identity_trace (vertexTypes second) (fun _ _ ↦ rfl) 273 w
    (fun i ↦ by rw [Marked.second_stab]; fin_cases i <;> decide +kernel)]
  rw [Fin.sum_univ_three]
  rfl

theorem fibre_edges :
    (Nat.card (labels₁ K).I : ℤ) = (Nat.card Letters.G : ℤ) * 3 := by
  have := edge_free K
  have := finite₁ K
  have : IsCancelSMul second.D (Edge second) := by
    apply isCancelSMul_iff_eq_one_of_smul_eq.mpr
    intro g e he
    exact mul_right_cancel ((show g * e.pos = e.pos from congrArg Edge.pos he).trans
      (one_mul _).symm)
  have h := lastLabel.identity_trace (edgeTypes second) (fun _ _ ↦ rfl)
    1 (fun _ ↦ 1) (fun _ ↦ by rw [free_stab, Nat.cast_one, one_mul])
  rw [trace_card] at h
  change (Nat.card (Orbits K (Edge second)) : ℤ) = _
  simpa using h

theorem fibre_chambers :
    (Nat.card (labels₂ K).I : ℤ) = (Nat.card Letters.G : ℤ) * 2 := by
  have := chamber_free K
  have := finite₂ K
  have : IsCancelSMul second.D second.W := by
    apply isCancelSMul_iff_eq_one_of_smul_eq.mpr
    intro g e he
    exact Subtype.ext (mul_right_cancel
      ((show g.val * e = e from he).trans (one_mul _).symm))
  have h := lastLabel.identity_trace (chamberTypes second) (fun _ _ ↦ rfl)
    1 (fun _ ↦ 1) (fun _ ↦ by rw [free_stab, Nat.cast_one, one_mul])
  rw [trace_card] at h
  change (Nat.card (Orbits K second.W) : ℤ) = _
  simpa using h

theorem fibre_euler :
    273 * ((Nat.card (labels₀ K).I : ℚ) - Nat.card (labels₁ K).I + Nat.card (labels₂ K).I) =
      (Nat.card Letters.G : ℚ) * (-122) := by
  have h : 273 * ((Nat.card (labels₀ K).I : ℤ) - Nat.card (labels₁ K).I +
      Nat.card (labels₂ K).I) = (Nat.card Letters.G : ℤ) * (-122) := by
    rw [mul_add, mul_sub, fibre_vertices, fibre_edges, fibre_chambers]
    ring
  exact_mod_cast h

end TopologyByExample.TriangleGroups.Trifold
