/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Actions
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.QuotientGroup.Basic

/-!
# Averaging a lattice map over a finite quotient

The sum of all conjugates is equivariant. On every invariant
subgroup where the map was already equivariant, the sum
multiplies the original values by the order of the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

variable {G A B : Type} [Group G] [AddCommGroup A] [AddCommGroup B]

/-- Descend an action killing a normal subgroup. -/
def via (K : Subgroup G) [K.Normal] (a : Rep G A)
    (h : ∀ k ∈ K, ∀ x, a k x = x) : Rep (G ⧸ K) A :=
  QuotientGroup.lift K a fun k hk ↦ MonoidHom.mem_ker.mpr (LinearMap.ext (h k hk))

theorem via_apply (K : Subgroup G) [K.Normal] (a : Rep G A) (h) (g : G) :
    via K a h (QuotientGroup.mk g) = a g := rfl

variable [Fintype G] (a : Rep G A) (b : Rep G B) (f : A →ₗ[ℤ] B)

/-- Sum all conjugates, over the integers. -/
def average : A →ₗ[ℤ] B := ∑ g : G, (b g⁻¹).comp (f.comp (a g))

theorem average_apply (x : A) : average a b f x = ∑ g : G, b g⁻¹ (f (a g x)) := by
  rw [average, LinearMap.sum_apply]
  rfl

theorem average_equivariant : Equivariant a b (average a b f) := by
  intro g x
  rw [average_apply, average_apply, map_sum]
  refine Eq.trans ?_ (Equiv.sum_comp (Equiv.mulRight g)
    (fun u : G ↦ b g (b u⁻¹ (f (a u x)))))
  apply Finset.sum_congr rfl
  intro u _
  change _ = b g (b (u * g)⁻¹ (f (a (u * g) x)))
  rw [act_mul a, mul_inv_rev, act_mul b, act_inv']

theorem average_on (x : A) (hx : ∀ g, f (a g x) = b g (f x)) :
    average a b f x = (Nat.card G : ℤ) • f x := by
  rw [average_apply]
  simp only [hx, act_inv, Finset.sum_const, Finset.card_univ,
    Nat.card_eq_fintype_card, Nat.cast_smul_eq_nsmul]

end TopologyByExample.TriangleGroups.Dual.Twisted
