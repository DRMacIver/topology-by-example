/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Lifting

/-!
# Endomorphisms from lifts of self-maps

For a quotient covering with simply connected, locally path connected
total space, lift the composite of a self-map with the projection.
Comparing its translates at one point defines a deck-group endomorphism,
and uniqueness of lifting gives equivariance everywhere.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes

open Topology

/-- Every endomorphism is either the constant identity-element map or an
inner automorphism. -/
def TrivialOrInner (G : Type*) [Group G] : Prop :=
  ∀ φ : G →* G, φ = 1 ∨ ∃ u, ∀ z, φ z = u * z * u⁻¹

namespace TrivialOrInner

variable {G H : Type*} [Group G] [Group H]

theorem transport (h : TrivialOrInner G) (e : G ≃* H) : TrivialOrInner H := by
  intro φ
  let ψ := e.symm.toMonoidHom.comp (φ.comp e.toMonoidHom)
  have he (z : H) : e (ψ (e.symm z)) = φ z := by simp [ψ]
  rcases h ψ with hψ | ⟨u, hu⟩
  · refine .inl (MonoidHom.ext fun z ↦ ?_)
    rw [← he, hψ, MonoidHom.one_apply, map_one, MonoidHom.one_apply]
  refine .inr ⟨e u, fun z ↦ ?_⟩
  rw [← he, hu, map_mul, map_mul, e.apply_symm_apply, map_inv]

end TrivialOrInner

variable {E X G : Type*} [TopologicalSpace E] [TopologicalSpace X]
  [Group G] [MulAction G E] {p : E → X} (hp : IsQuotientCoveringMap p G)
  [SimplyConnectedSpace E] [LocallyPathConnectedSpace E]

include hp

/-- The lift of a self-map transforms by an endomorphism of the deck group. -/
theorem lift_with_endomorphism (f : C(X, X)) :
    ∃ (A : C(E, E)) (ρ : G →* G), (∀ x, p (A x) = f (p x)) ∧
      ∀ (g : G) x, A (g • x) = ρ g • A x := by
  have := hp.toContinuousConstSMul
  have := hp.isCancelSMul
  obtain ⟨x⟩ := (inferInstance : Nonempty E)
  obtain ⟨y, hy⟩ := hp.surjective (f (p x))
  let F : C(E, X) := ⟨f ∘ p, f.continuous.comp hp.continuous⟩
  obtain ⟨A, ⟨-, h⟩, -⟩ := hp.isCoveringMap.existsUnique_continuousMap_lifts F x y hy
  have ha (z : E) : p (A z) = f (p z) := congrFun h z
  have hs (g : G) : ∃ u : G, u • A x = A (g • x) := by
    apply hp.apply_eq_iff_mem_orbit.mp
    rw [ha, ha, hp.map_smul]
  choose ρ hρ using hs
  have he (g : G) (z : E) : A (g • z) = ρ g • A z := by
    refine congrFun (hp.isCoveringMap.eq_of_comp_eq
      (A.continuous.comp (continuous_const_smul g))
      ((continuous_const_smul (ρ g)).comp A.continuous) ?_ x (hρ g).symm) z
    funext w
    change p (A (g • w)) = p (ρ g • A w)
    rw [hp.map_smul, ha, ha, hp.map_smul]
  refine ⟨A, ⟨⟨ρ, ?_⟩, ?_⟩, ha, he⟩
  · apply IsCancelSMul.right_cancel _ _ (A x)
    rw [hρ, one_smul, one_smul]
  intro g u
  change ρ (g * u) = ρ g * ρ u
  apply IsCancelSMul.right_cancel _ _ (A x)
  rw [hρ, mul_smul, mul_smul, hρ u, he]

end TopologyByExample.CWComplexes
