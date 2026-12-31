/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedTorus.Coinvariants
public import TopologyByExample.Theorems.SingularHomologyHurewicz

/-!
# Vanishing of first homology of the torus bundle

Every abelian image kills the translations by the permutation calculation
and the base group by the degree-one Hurewicz isomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwistedTorus

open SemidirectProduct

/-- Vanishing of first homology passes to the split extension when the
two specified monodromies are present. -/
theorem trivial_first_of_deck {X Y Γ : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [Group Γ]
    [PathConnectedSpace X] [PathConnectedSpace Y] [TrivialFirstHomologySpace Y]
    (x : X) (y : Y) (ρ : Γ →* Equiv.Perm (Fin 7)) (φ : Γ ≃* FundamentalGroup Y y)
    (e : Deck ρ ≃* FundamentalGroup X x) (a t : Γ)
    (ha : ∀ i, ρ a i = i + 1) (ht : ρ t 0 = 0 ∧ ρ t 1 = 2) :
    TrivialFirstHomologySpace X := by
  have : Subsingleton (SingularHomology ℤ Y 1) := TrivialFirstHomologySpace.out
  have : Subsingleton (Multiplicative (SingularHomology ℤ Y 1)) :=
    Equiv.subsingleton Multiplicative.toAdd
  have : Subsingleton (Group.Abelianization (FundamentalGroup Y y)) :=
    (hurewiczH1 y).toEquiv.subsingleton
  let F := Group.Abelianization.of.comp e.toMonoidHom
  have hΓ (g : Γ) : F (inr g) = 1 := by
    obtain ⟨h, rfl⟩ := φ.symm.surjective g
    change ((F.comp inr).comp φ.symm.toMonoidHom) h = 1
    rw [← Group.Abelianization.lift_apply_of, Subsingleton.elim (Group.Abelianization.of h) 1,
      map_one]
  have h (g : Deck ρ) : F g = 1 := by
    rw [← inl_left_mul_inr_right g, map_mul, hΓ, mul_one]
    exact shift_vanish ρ F a t ha ht g.left.toAdd
  have : Subsingleton (Group.Abelianization (FundamentalGroup X x)) := by
    have hh (z : Group.Abelianization (FundamentalGroup X x)) : z = 1 := by
      obtain ⟨g, rfl⟩ := Group.Abelianization.surjective_of _ z
      obtain ⟨k, rfl⟩ := e.surjective g
      exact h k
    exact ⟨fun z w ↦ (hh z).trans (hh w).symm⟩
  have : Subsingleton (Multiplicative (SingularHomology ℤ X 1)) :=
    (hurewiczH1 x).symm.toEquiv.subsingleton
  exact ⟨Equiv.subsingleton Multiplicative.ofAdd⟩

end TopologyByExample.TwistedTorus
