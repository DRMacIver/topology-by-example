/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AsphericalMaps.Lift
public import TopologyByExample.Theorems.CWTorsion
import all TopologyByExample.Theorems.CWTorus
import Mathlib.Algebra.Group.Equiv.Opposite

/-!
# Self-maps when all endomorphisms are trivial or inner

A trivial endomorphism makes the lift constant on the fibres, so the
map downstairs factors through the contractible cover. An inner
endomorphism allows the choice of an equivariant lift. The homotopy
comparison theorem for regular coverings then applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.TrivialOrInner

open Function Topology

variable {G : Type*} [Group G]

section Cover

variable {E X : Type*} [TopologicalSpace X] [TopologicalSpace E] [MulAction G E]
  [ContractibleSpace E] {p : E → X} (hp : IsQuotientCoveringMap p G)

include hp

private theorem constant (f : C(X, X)) (A : C(E, E))
    (ha : ∀ x, p (A x) = f (p x)) (he : ∀ (g : G) x, A (g • x) = A x) :
    f.Nullhomotopic := by
  let P : C(E, X) := ⟨p, hp.continuous⟩
  have hP : IsQuotientMap P := hp.toIsQuotientMap
  have hf : FactorsThrough A P := by
    intro x y hxy
    obtain ⟨g, rfl⟩ := hp.apply_eq_iff_mem_orbit.mp hxy
    exact he g y
  let B := hP.lift A hf
  have h : f = P.comp B := by
    refine ContinuousMap.ext fun x ↦ ?_
    obtain ⟨z, rfl⟩ := hp.surjective x
    have hb : B (p z) = A z := DFunLike.congr_fun (hP.lift_comp A hf) z
    exact (ha z).symm.trans (congrArg p hb.symm)
  rw [h]
  exact ((id_nullhomotopic E).comp_left B).comp_right P

variable [CompactSpace X] [T2Space X] [LocallyPathConnectedSpace E]

/-- A trivial or inner endomorphism on the deck group determines the
homotopy class of the map downstairs. -/
theorem quotient (h : TrivialOrInner G) (f : C(X, X)) :
    f.Nullhomotopic ∨ f.Homotopic (ContinuousMap.id X) := by
  have := hp.toContinuousConstSMul
  have : SimplyConnectedSpace E := contractible_simplyConnected
  obtain ⟨A, ρ, ha, he⟩ := lift_with_endomorphism hp f
  rcases h ρ with rfl | ⟨u, hu⟩
  · exact .inl (constant hp f A ha (fun g x ↦ by rw [he, MonoidHom.one_apply, one_smul]))
  let B : C(E, E) := ⟨fun z ↦ u⁻¹ • A z, A.continuous.const_smul u⁻¹⟩
  refine .inr (CoverComparison.homotopic hp B f ?_ ?_)
  · intro g z
    change u⁻¹ • A (g • z) = g • u⁻¹ • A z
    rw [he, hu, mul_smul, mul_smul, inv_smul_smul]
  intro z
  change f (p z) = p (u⁻¹ • A z)
  rw [hp.map_smul, ha]

end Cover

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [CWComplexSpace X]
  [PathConnectedSpace X] [AsphericalSpace X]

/-- On a connected compact aspherical CW complex, if every endomorphism
of the fundamental group is trivial or inner, each self-map is homotopic
to a constant or to the identity. -/
theorem selfMap (h : TrivialOrInner G) (x : X) (e : G ≃* FundamentalGroup X x)
    (f : C(X, X)) : f.Nullhomotopic ∨ f.Homotopic (ContinuousMap.id X) := by
  have := CWComplexSpace.t2 (X := X)
  have := cw_locallyPathConnected (X := X)
  have hp := PathCover.quotientCover (x := x) cw_compact_semilocallySimple
  have := regularCover_cw hp
  have := cw_locallyPathConnected (X := PathCover x)
  have := contractible_pathCover x
  exact quotient hp (h.transport (e.trans (MulEquiv.inv' _))) f

end TopologyByExample.CWComplexes.TrivialOrInner
