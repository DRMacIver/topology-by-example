/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.EdgeCochain

/-!
# Evaluating the angular cochain on chamber boundaries

The two contributions cancel in every even chamber. At an odd
chamber incident to the chosen orbit they differ by one, since
the two adjacent even chambers differ by the last turn.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Marked

open Signature TriangleGroups.Dual

attribute [local instance] act₀ act₁ act₂

open Classical in
theorem sector_right (d : first.D) :
    sector (d * first.rot 2) = sector d + if d ∈ P then 1 else 0 := by
  have hc : first.rot 2 ∈ P := generator.property
  by_cases h : d ∈ P
  · rw [sector, sector, dite_eq_left (P.mul_mem h hc), dite_eq_left h, ite_eq_left h]
    exact (angle_mul ⟨d, h⟩ generator).trans (by rw [angle_generator])
  have hn : d * first.rot 2 ∉ P := fun e ↦ h (by
    simpa only [mul_inv_cancel_right] using P.mul_mem e (P.inv_mem hc))
  rw [sector, sector, dite_eq_right hn, dite_eq_right h, ite_eq_right h, add_zero]

private theorem even_value (d : first.D) :
    lin weight (d₂ first (atom d.val)) = -(coeff P (atom d.val) (first.s 0) : ZMod 55) := by
  classical
  have ne : orbitOf P d.val ≠ orbitOf P (first.s 0) := by
    intro h
    obtain ⟨g, hg⟩ := (orbitOf_eq P _ _).mp h
    change g.val.val * first.s 0 = d.val at hg
    have e := congrArg first.parity hg
    simp [parity_even] at e
  simp [d₂_atom, weight, coeff, descend, atom_apply, ne]

private theorem odd_value (d : first.D) :
    lin weight (d₂ first (atom (d.val * first.s 0))) =
      -(coeff P (atom (d.val * first.s 0)) (first.s 0) : ZMod 55) := by
  classical
  have h : orbitOf P (d.val * first.s 0) = orbitOf P (first.s 0) ↔ d ∈ P := by
    rw [orbitOf_eq]
    constructor
    · rintro ⟨g, hg⟩
      have e : g.val = d := Subtype.ext (mul_right_cancel hg)
      exact e ▸ g.property
    exact fun hd ↦ ⟨⟨_, hd⟩, rfl⟩
  have e : edge (d.val * first.s 0) 1 = edge (d * first.rot 2).val 1 := by
    rw [← edge_step (d.val * first.s 0) 1, Subgroup.coe_mul, mul_assoc]
    rfl
  rw [d₂_atom, map_add, map_add, lin_atom, lin_atom, lin_atom, edge_step, e, edge_even,
    edge_even, coeff, descend, push_atom, atom_apply]
  change sector d + -sector (d * first.rot 2) + 0 = _
  by_cases hd : d ∈ P <;> simp [sector_right, h, hd]

theorem boundary_value (z : Ch first.W) :
    lin weight (d₂ first z) = -(coeff P z (first.s 0) : ZMod 55) := by
  induction z using chain_induction with
  | zero => simp [coeff]
  | add x y hx hy =>
    rw [map_add, map_add, hx, hy]
    simp only [coeff, map_add, Finsupp.add_apply, Int.cast_add, neg_add]
  | term w k =>
    have h : lin weight (d₂ first (atom w)) = -(coeff P (atom w) (first.s 0) : ZMod 55) := by
      rcases pos_cases w 0 with he | he
      · exact he ▸ even_value (pos w 0)
      · simpa only [he, Signature.cancel'] using odd_value (pos w 0)
    rw [map_smul, map_smul, h]
    simp only [coeff, map_smul, Finsupp.smul_apply, smul_eq_mul, Int.cast_mul, zsmul_eq_mul,
      mul_neg]

end TopologyByExample.TriangleGroups.Marked
