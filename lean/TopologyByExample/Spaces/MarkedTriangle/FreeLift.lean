/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.OrbitSums

/-!
# Equivariant lifts on free generators

When a basis carries a free group action, lifts on representatives
extend uniquely to a linear map equivariant up to a prescribed twist.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual

variable {G S T U : Type} [Group G] [MulAction G S] [MulAction G T] [MulAction G U]

/-- Translation of a chain by the action on its basis. -/
def shift (g : G) : Module.End ℤ (Ch S) := push (g • ·)

@[simp] theorem shift_atom (g : G) (x : S) : shift g (atom x) = atom (g • x) := push_atom _ _

theorem shift_mul (g h : G) (x : Ch S) : shift (g * h) x = shift g (shift h x) := by
  have e : shift (S := S) (g * h) = (shift g).comp (shift h) := by
    apply on_atoms
    simp only [LinearMap.comp_apply, shift_atom, mul_smul, implies_true]
  exact DFunLike.congr_fun e x

/-- Equivariance of a linear map up to a twist. -/
def Twists (a : G ≃* G) (F : Ch S →ₗ[ℤ] Ch T) : Prop :=
  ∀ g x, F (shift g x) = shift (a g) (F x)

theorem twists_atoms {a : G ≃* G} {F : Ch S →ₗ[ℤ] Ch T}
    (h : ∀ (g : G) (x : S), F (atom (g • x)) = shift (a g) (F (atom x))) : Twists a F := by
  intro g
  have he : F.comp (shift g) = (shift (a g)).comp F := by
    apply on_atoms
    intro x
    rw [LinearMap.comp_apply, LinearMap.comp_apply, shift_atom, h]
  exact fun x ↦ DFunLike.congr_fun he x

theorem lift_free [IsCancelSMul G S] (a : G ≃* G) (q : Ch T →ₗ[ℤ] Ch U)
    (hq : ∀ (g : G) z, q (shift g z) = shift g (q z))
    (p : Ch S →ₗ[ℤ] Ch U) (hp : Twists a p)
    (h : ∀ x : S, p (atom x) ∈ LinearMap.range q) :
    ∃ f : Ch S →ₗ[ℤ] Ch T, Twists a f ∧ ∀ z, q (f z) = p z := by
  choose b hb using h
  choose r hr using fun x : S ↦ (orbitOf_eq G x (orbitOf G x).out).mp (Quotient.out_eq _).symm
  let f := lin fun x ↦ shift (a (r x)) (b (orbitOf G x).out)
  refine ⟨f, twists_atoms ?_, ?_⟩
  · intro g x
    have he : orbitOf G (g • x) = orbitOf G x := (orbitOf_eq G _ _).mpr ⟨g, rfl⟩
    have hm : r (g • x) = g * r x := by
      apply orbit_injective G (orbitOf G x).out
      have hx := hr (g • x)
      rw [he] at hx
      simp only [hx, mul_smul, hr]
    simp only [f, lin_atom, he, hm, map_mul, shift_mul]
  have eq : q.comp f = p := by
    apply on_atoms
    intro x
    unfold f
    rw [LinearMap.comp_apply, lin_atom, hq, hb, ← hp, shift_atom, hr]
  exact fun z ↦ DFunLike.congr_fun eq z

end TopologyByExample.TriangleGroups.Dual
