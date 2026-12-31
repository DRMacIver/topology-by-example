/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.VerticalRead

/-!
# The orientation class of a surface fibre

Two potentials for the same cycle differ by a constant. Applied
to the boundary of a chamber chain this identifies the top cycles
with the multiples of the signed sum of chambers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted.Surface

attribute [local instance] vertexAction edgeAction

variable {t : Signature} {L : Surface t}

theorem Potential.difference {z : L.F₁} {p q : t.W → ℤ}
    (hp : L.Potential z p) (hq : L.Potential z q) (w : t.W) :
    p w - q w = p 1 - q 1 := by
  induction w using t.matrix.toCoxeterSystem.simple_induction_right with
  | one => rfl
  | mul_simple_right w i ih =>
    have h := (hp w i).trans (hq w i).symm
    change p (w * t.s i) - q (w * t.s i) = _
    omega

variable (L)

theorem sign_invariant (k : L.K) (w : t.W) : sign (k • w) = sign w :=
  sign_translate k.val w

/-- The sum of chambers with signs given by parity. -/
def Ω : L.F₂ := (of_invariant sign L.sign_invariant).choose

theorem orientation_read (w) : atCell L.K w L.Ω = sign w :=
  (of_invariant sign L.sign_invariant).choose_spec w

theorem orientation_eq (i : Orbits L.K t.W) : L.Ω i = sign i.out := by
  have h := L.orientation_read i.out
  change L.Ω (orbitOf L.K i.out) = _ at h
  rw [show orbitOf L.K i.out = i from Quotient.out_eq _] at h
  exact h

theorem closed : L.sides L.Ω = 0 := by
  apply atCell_ext
  intro e
  induction e using edge_cases with
  | h d i =>
    rw [sides_read, map_zero, orientation_read, orientation_read, sign_step, add_neg_cancel]

theorem orientation_fixed (g) : L.a₂ g L.Ω = L.Ω := by
  apply atCell_ext
  intro w
  rw [a₂, read_act, orientation_read, orientation_read]
  exact sign_translate g⁻¹ _

/-- The orientation inclusion from the trivial module. -/
def top : ℤ →ₗ[ℤ] L.F₂ := (LinearMap.id : ℤ →ₗ[ℤ] ℤ).smulRight L.Ω

theorem top_apply (m : ℤ) : L.top m = m • L.Ω := rfl

theorem top_equivariant : Equivariant 1 L.a₂ L.top := by
  intro g m
  change m • L.Ω = L.a₂ g (m • L.Ω)
  rw [map_smul, orientation_fixed]

theorem sides_top (m : ℤ) : L.sides (L.top m) = 0 := by rw [top_apply, map_smul, closed, smul_zero]

theorem top_cycle (z) (h : L.sides z = 0) : ∃ m, L.top m = z := by
  have hp : L.Potential (L.sides z) (fun _ ↦ 0) := by
    intro w i
    simp only [h, map_zero, mul_zero, sub_self]
  refine ⟨sign (1 : t.W) * atCell L.K 1 z, atCell_ext (fun w ↦ ?_)⟩
  have he := (L.sides_potential z).difference hp w
  simp only [sub_zero] at he
  rw [top_apply, map_smul, orientation_read, ← he, smul_eq_mul, mul_comm, ← mul_assoc,
    sign_square, one_mul]

end TopologyByExample.TriangleGroups.Dual.Twisted.Surface
