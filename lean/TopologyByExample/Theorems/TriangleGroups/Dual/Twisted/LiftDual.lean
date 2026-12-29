/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Specialize
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Lifting dual crossed homomorphisms to torsion-free targets

Adjoin a free summand to the universal group of parameters to
make its evaluation onto. A crossed homomorphism on a larger
group with independent actions descends before this construction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

/-- A surjective map of abelian groups with torsion-free domain. -/
structure TorsionFreeCover (B : Type) [AddCommGroup B] where
  /-- The larger group of values. -/
  T : Type
  /-- Addition on values. -/
  [add : AddCommGroup T]
  /-- Torsion-freeness of the enlarged group. -/
  [torsionFree : Module.IsTorsionFree ℤ T]
  /-- Projection to the original coefficients. -/
  send : T →ₗ[ℤ] B
  /-- Every value lifts. -/
  onto : Function.Surjective send

attribute [instance] TorsionFreeCover.add TorsionFreeCover.torsionFree

variable {G A B Q : Type} [Group G] [AddCommGroup A] [AddCommGroup B] [AddCommGroup Q]

/-- Every dual crossed homomorphism lifts to a torsion-free target. -/
def LiftsDual (a : Rep G A) : Prop :=
  ∀ (B : Type) [AddCommGroup B] (f : G → A →ₗ[ℤ] B), Crossed (contra a B) f →
    ∃ (D : TorsionFreeCover B) (c : G → A →ₗ[ℤ] D.T),
      Crossed (contra a D.T) c ∧ ∀ g, post A D.send (c g) = f g

/-- Adjoin a free summand on all elements of the target. -/
def enlarge [Module.IsTorsionFree ℤ Q] (p : Q →ₗ[ℤ] B) : TorsionFreeCover B where
  T := Q × Ch B
  send := p.coprod (lin id)
  onto x := ⟨(0, atom x), by rw [LinearMap.coprod_apply]; simp⟩

variable {t : Signature} {a : Rep t.D A} [Module.IsTorsionFree ℤ A]

theorem Conditions.lifts_dual (h : Conditions a) : LiftsDual a := by
  intro B _ f hf
  have := parameters_torsionFree a h
  obtain ⟨p, c, hc, he⟩ := factor_through_parameters h hf
  let D := enlarge p
  let i : Parameters a →ₗ[ℤ] D.T := LinearMap.inl ℤ _ _
  have hi (x) : D.send (i x) = p x := by
    change p x + lin id (0 : Ch B) = p x
    rw [map_zero, add_zero]
  refine ⟨D, post A i ∘ c, hc.post (post_equivariant a i), ?_⟩
  intro g
  apply LinearMap.ext
  intro x
  rw [Function.comp_apply, post_apply, post_apply, hi]
  exact DFunLike.congr_fun (he g) x

theorem Conditions.lifts_dual_pre {p : G →* t.D} (h : Conditions a)
    (hp : Function.Surjective p) (hi : Independent p a) : LiftsDual (a.comp p) := by
  intro B _ f hf
  have he : Crossed ((contra a B).comp p) f := by
    intro g k
    rw [hf, MonoidHom.comp_apply]
    apply congrArg (f g + ·)
    apply LinearMap.ext
    intro x
    rw [contra_apply, contra_apply, MonoidHom.comp_apply, map_inv p]
  obtain ⟨b, hb, heq⟩ := he.factor hp (hi.contra B) (NoCoinvariants.contra h.coinvariants B)
  obtain ⟨D, c, hc, hv⟩ := h.lifts_dual B b hb
  refine ⟨D, c ∘ p, ?_, fun g ↦ (hv _).trans (heq g).symm⟩
  intro g k
  rw [Function.comp_apply, map_mul, hc]
  apply congrArg (c (p g) + ·)
  apply LinearMap.ext
  intro x
  rw [contra_apply, contra_apply, MonoidHom.comp_apply, map_inv p]
  rfl

assert_standard_axioms Conditions.lifts_dual_pre

end TopologyByExample.TriangleGroups.Dual.Twisted
