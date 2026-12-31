/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.SiteCochain

/-!
# An edge cochain measuring rotation

Give each even chamber at the marked site its angle. Record the
angle on the edge entering the vertex and its negative on the
edge leaving it. Translation changes this cochain by the angle
of the translating element times a coboundary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Marked

open Signature TriangleGroups.Dual

attribute [local instance] act₀ act₁ act₂

open Classical in
/-- The angle on the selected orbit of even chambers, zero elsewhere. -/
def sector (d : first.D) : ZMod 55 := if h : d ∈ P then angle ⟨d, h⟩ else 0

open Classical in
theorem sector_shift (g : P) (d : first.D) :
    sector (g.val * d) = sector d + (if d ∈ P then angle g else 0) := by
  by_cases h : d ∈ P
  · rw [sector, sector, dite_eq_left (P.mul_mem g.property h), dite_eq_left h,
      ite_eq_left h]
    exact (angle_mul g ⟨d, h⟩).trans (add_comm _ _)
  have hn : g.val * d ∉ P := fun e ↦ h (by
    simpa only [inv_mul_cancel_left] using P.mul_mem (P.inv_mem g.property) e)
  rw [sector, sector, dite_eq_right hn, dite_eq_right h, ite_eq_right h, add_zero]

/-- The angular weight on an edge. -/
def weight (e : Edge first) : ZMod 55 :=
  if e.index = 0 then sector e.pos else if e.index = 1 then -sector e.pos else 0

theorem weight_shift (g : P) (e : Edge first) :
    weight (g • e) = weight e + angle g * lin indicator (d₁ first (atom e)) := by
  classical
  induction e using edge_cases with
  | h d i =>
    change weight (tr₁ g.val (edge d.val i)) = _
    rw [d₁_edge, map_sub, lin_atom, lin_atom, indicator_site, indicator_site, edge_even]
    change weight ⟨i, g.val * d⟩ = _
    rcases ((by decide : ∀ i : Fin 3, i = 0 ∨ i = 1 ∨ i = 2) i) with rfl | rfl | rfl
    · by_cases h : d ∈ P <;> simp [weight, sector_shift, h]
    · by_cases h : d ∈ P <;> simp [weight, sector_shift, h, add_comm]
    · simp [weight]

theorem cochain_shift (g : P) (z : Ch (Edge first)) :
    lin weight (shift g z) = lin weight z + angle g * lin indicator (d₁ first z) := by
  induction z using chain_induction with
  | zero => simp
  | add z w hz hw =>
    simp only [map_add, hz, hw, mul_add]
    exact add_add_add_comm _ _ _ _
  | term e k =>
    rw [map_smul, map_smul, map_smul, map_smul, map_smul, shift_atom, lin_atom, lin_atom,
      weight_shift, smul_add, mul_smul_comm]

end TopologyByExample.TriangleGroups.Marked
