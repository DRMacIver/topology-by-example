/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Character
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Potentials
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Lattice

/-!
# Periods of edge cycles

The change of a potential under a covering translation is
constant. Its value is independent of the chosen potential,
and boundaries have period zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted.Surface

attribute [local instance] vertexAction edgeAction

variable {t : Signature} (L : Surface t)

/-- An arbitrary integral potential for each cycle. -/
def primitive (z : L.Z) : t.W → ℤ := (L.potential _ (L.ends_inc z)).choose

theorem primitive_spec (z) : L.Potential (L.inc z) (L.primitive z) :=
  (L.potential _ (L.ends_inc z)).choose_spec

theorem increment (z) {p} (hp : L.Potential (L.inc z) p) (k : L.K) (w : t.W) :
    L.primitive z k.val.val - L.primitive z 1 = p (k.val.val * w) - p w := by
  have h := (hp.shift k).difference hp w
  rw [mul_one] at h
  have e := (L.primitive_spec z).difference hp k.val.val
  omega

/-- The period homomorphism on integral cycles. -/
def change : L.Z →ₗ[ℤ] (L.K → ℤ) where
  toFun z k := L.primitive z k.val.val - L.primitive z 1
  map_add' x y := by
    funext k
    have hp : L.Potential (L.inc (x + y))
        (fun w ↦ L.primitive x w + L.primitive y w) := by
      rw [map_add]
      exact (L.primitive_spec x).add (L.primitive_spec y)
    exact (L.increment _ hp k 1).trans (by
      dsimp
      rw [mul_one, add_sub_add_comm])
  map_smul' m x := by
    funext k
    have hp : L.Potential (L.inc (m • x)) (fun w ↦ m * L.primitive x w) := by
      rw [map_smul]
      exact (L.primitive_spec x).scale m
    exact (L.increment _ hp k 1).trans (by
      dsimp
      rw [mul_one, ← mul_sub])

theorem change_bound (x) : L.change (L.bound x) = 0 := by
  funext k
  have h := L.increment (L.bound x) (L.sides_potential x) k 1
  have e : atCell L.K (k.val.val * (1 : t.W)) x = atCell L.K (1 : t.W) x :=
    atCell_smul k (1 : t.W) x
  rw [mul_one] at e
  rw [mul_one, sign_even, show sign (1 : t.W) = 1 from sign_even (1 : t.D), e, sub_self] at h
  exact h

/-- The induced periods of first homology classes. -/
def period : L.V →ₗ[ℤ] (L.K → ℤ) :=
  (LinearMap.range L.bound).liftQ L.change fun _ ⟨x, hx⟩ ↦ by
    rw [← hx]
    exact L.change_bound x

theorem period_apply (z) {p} (hp : L.Potential (L.inc z) p) (k : L.K) (w : t.W) :
    L.period (L.π z) k = p (k.val.val * w) - p w := L.increment z hp k w

theorem period_mul (v) (k l : L.K) : L.period v (k * l) = L.period v k + L.period v l := by
  obtain ⟨z, rfl⟩ := L.onto v
  have h := L.primitive_spec z
  rw [L.period_apply _ h _ 1, L.period_apply _ h k l.val.val, L.period_apply _ h l 1,
    mul_one, mul_one, Subgroup.coe_mul, Subgroup.coe_mul]
  omega

theorem period_action (g : t.D) (v) (k : L.K) :
    L.period (L.action g v) k = L.period v (conjugate L.K g⁻¹ k) := by
  obtain ⟨z, rfl⟩ := L.onto v
  have hp := L.primitive_spec z
  have hg : L.Potential (L.inc (L.zAct g z))
      (fun w ↦ L.primitive z (g⁻¹.val * w)) := by
    rw [L.inc_equivariant]
    exact hp.translate g
  rw [← L.π_equivariant, L.period_apply _ hg k 1, L.period_apply _ hp _ g⁻¹.val]
  simp [conjugate, mul_assoc]

end TopologyByExample.TriangleGroups.Dual.Twisted.Surface
