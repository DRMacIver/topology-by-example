/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AsphericalMaps.Equivariance
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Factoring self-maps up to homotopy

A map with inner endomorphism of the covering group is homotopic to
the identity. If the endomorphism agrees with its precomposition by
the endomorphism for another map, the original map is homotopic to
the corresponding composite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.CoverComparison

variable {X E G : Type*} [TopologicalSpace X] [TopologicalSpace E]
  [Group G] [MulAction G E] {p : E → X} [CompactSpace X] [T2Space X]
  [ContractibleSpace E] [LocallyPathConnectedSpace E]

/-- An inner endomorphism or factorization dichotomy for maps of the
covering group yields a corresponding homotopy dichotomy downstairs. -/
theorem selfMap (hp : IsQuotientCoveringMap p G)
    (k : C(X, X)) (A : C(E, E)) (r : G → G)
    (hk : ∀ x, p (A x) = k (p x)) (hr : ∀ (g : G) x, A (g • x) = r g • A x)
    (h : ∀ φ : G →* G, (∃ u, ∀ g, φ g = u * g * u⁻¹) ∨ ∀ g, φ (r g) = φ g)
    (f : C(X, X)) :
    f.Homotopic (ContinuousMap.id X) ∨ f.Homotopic (f.comp k) := by
  have := hp.toContinuousConstSMul
  have : SimplyConnectedSpace E := contractible_simplyConnected
  obtain ⟨B, φ, hf, hb⟩ := lift_with_endomorphism hp f
  rcases h φ with ⟨u, hu⟩ | he
  · let a : C(E, E) := ⟨fun z ↦ u⁻¹ • B z, B.continuous.const_smul u⁻¹⟩
    refine .inl (homotopic_of_lifts hp hp (MonoidHom.id G) f _ a (ContinuousMap.id E)
      ?_ (fun _ _ ↦ rfl) ?_ (fun _ ↦ rfl))
    · intro g z
      change u⁻¹ • B (g • z) = g • u⁻¹ • B z
      rw [hb, hu, mul_smul, mul_smul, inv_smul_smul]
    intro z
    change p (u⁻¹ • B z) = _
    rw [hp.map_smul, hf]
  refine .inr (homotopic_of_lifts hp hp φ f _ B (B.comp A) hb ?_ hf ?_)
  · intro g z
    rw [ContinuousMap.comp_apply, hr, hb, he, ContinuousMap.comp_apply]
  intro z
  rw [ContinuousMap.comp_apply, hf, hk, ContinuousMap.comp_apply]

assert_standard_axioms selfMap

end TopologyByExample.CWComplexes.CoverComparison
