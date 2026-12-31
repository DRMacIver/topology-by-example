/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Crossing

/-!
# Descent of crossed homomorphisms

Suppose the centralizer of each element of the kernel induces
the whole coefficient action. Then a crossed homomorphism takes
kernel elements to fixed vectors. In the absence of fixed vectors
it factors through the quotient group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

variable {H G A : Type} [Group H] [Group G] [AddCommGroup A]

/-- No nonzero fixed vector. -/
def NoFixed (a : Rep G A) : Prop := ∀ x, (∀ g, a g x = x) → x = 0

/-- Every invariant linear map vanishes. -/
def NoCoinvariants (a : Rep G A) : Prop :=
  ∀ {B : Type} [AddCommGroup B] (f : A →ₗ[ℤ] B), (∀ g x, f (a g x) = f x) → ∀ x, f x = 0

/-- Every action is represented in each kernel centralizer. -/
def Independent (p : H →* G) (a : Rep G A) : Prop :=
  ∀ k, p k = 1 → ∀ g, ∃ u, Commute u k ∧ a (p u) = a g

variable {a : Rep G A} {p : H →* G}

theorem NoCoinvariants.pre (ha : NoCoinvariants a) (hp : Function.Surjective p) :
    NoCoinvariants (a.comp p) := by
  intro B _ f h x
  refine ha f (fun g y ↦ ?_) x
  obtain ⟨k, rfl⟩ := hp g
  exact h k y

theorem Independent.reduced (hi : Independent p a) (m : ℤ) :
    Independent p (Twisted.reduced a m) := by
  intro k hk g
  obtain ⟨u, hu, he⟩ := hi k hk g
  refine ⟨u, hu, LinearMap.ext fun x ↦ ?_⟩
  obtain ⟨x, rfl⟩ := (multiples A m).mkQ_surjective x
  exact congrArg (reduce A m) (DFunLike.congr_fun he x)

theorem Crossed.factor {c : H → A} (hc : Crossed (a.comp p) c)
    (hp : Function.Surjective p) (hi : Independent p a) (ha : NoFixed a) :
    ∃ f, Crossed a f ∧ ∀ g, c g = f (p g) := by
  have zero (k) (hk : p k = 1) : c k = 0 := by
    apply ha
    intro g
    obtain ⟨u, hu, he⟩ := hi k hk g
    have e := congrArg c hu.eq
    rw [hc, hc, MonoidHom.comp_apply, MonoidHom.comp_apply, hk, act_one, he,
      add_comm (c k)] at e
    exact add_left_cancel e
  have same (x y) (he : p x = p y) : c x = c y := by
    have hz := zero (y⁻¹ * x) (by rw [map_mul, map_inv, he, inv_mul_cancel])
    have e := hc y (y⁻¹ * x)
    rw [mul_inv_cancel_left, hz, map_zero, add_zero] at e
    exact e
  choose s hs using hp
  refine ⟨c ∘ s, ?_, fun g ↦ same _ _ (hs _).symm⟩
  intro x y
  have e := same (s (x * y)) (s x * s y) (by rw [hs, map_mul, hs, hs])
  rw [hc, MonoidHom.comp_apply, hs] at e
  exact e

end TopologyByExample.TriangleGroups.Dual.Twisted
