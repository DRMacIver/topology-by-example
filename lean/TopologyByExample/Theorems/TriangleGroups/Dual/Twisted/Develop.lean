/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Crossing
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Orb
import Mathlib.Tactic.Abel

/-!
# Lifting functions with an affine transformation law

A constant translation defect gives a crossed homomorphism.
Once that homomorphism has been lifted, choose a value on each
orbit representative and propagate by the lifted action.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

variable {G S A B : Type} [Group G] [MulAction G S] [AddCommGroup A] [AddCommGroup B]

/-- Affine transformation law with a given translation part. -/
def Transforms (a : Rep G A) (c : G → A) (F : S → A) : Prop :=
  ∀ g x, F (g • x) = c g + a g (F x)

theorem defect (a : Rep G A) (F : S → A) (s : S)
    (h : ∀ g x, F (g • x) - a g (F x) = F (g • s) - a g (F s)) :
    ∃ c, Crossed a c ∧ Transforms a c F := by
  let c (g : G) := F (g • s) - a g (F s)
  have hc : Transforms a c F := fun g x ↦ sub_eq_iff_eq_add.mp (h g x)
  refine ⟨c, ?_, hc⟩
  intro g k
  have he := hc (g * k) s
  rw [mul_smul, hc, hc, map_add, act_mul, ← add_assoc] at he
  exact (add_right_cancel he).symm

variable {a : Rep G A} {b : Rep G B} {c : G → A} {d : G → B} {F : S → A}

theorem Transforms.lift [IsCancelSMul G S] (h : Transforms a c F)
    {p : B →ₗ[ℤ] A} (hp : Function.Surjective p) (he : Equivariant b a p)
    (hd : Crossed b d) (hc : ∀ g, p (d g) = c g) :
    ∃ H : S → B, Transforms b d H ∧ ∀ x, p (H x) = F x := by
  choose f hf using fun i : Orbits G S ↦ hp (F i.out)
  let H (x : S) := d (transport G x) + b (transport G x) (f (orbitOf G x))
  refine ⟨H, ?_, ?_⟩
  · intro g x
    unfold H
    rw [transport_smul, orbit_smul, hd, act_mul, map_add, add_assoc]
  intro x
  unfold H
  rw [map_add, hc, he, hf, ← h, transport_apply]

theorem Transforms.linear (h : Transforms a c F) (g : G) (z : Ch S) :
    lin F (push (g • ·) z) = aug _ z • c g + a g (lin F z) := by
  induction z using chain_induction with
  | zero => simp
  | add x y hx hy =>
    rw [map_add, map_add, hx, hy, map_add, add_smul, map_add, map_add]
    abel
  | term s k =>
    rw [map_smul, map_smul, map_smul, map_smul, map_smul, push_atom, lin_atom, lin_atom,
      aug_atom, h, smul_add, smul_eq_mul, mul_one]

end TopologyByExample.TriangleGroups.Dual.Twisted
