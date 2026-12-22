/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CopyAcyclic
public import TopologyByExample.Theorems.MarkedSingularChains

/-!
# Descending fillings of marked chains to integral homology

The projection forgetting path markings kills exactly the relations
identifying translates. A filling modulo these relations therefore
projects to an ordinary singular filling.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Copies

open CWComplexes CWComplexes.CyclicChains

universe u

/-- A path connected aspherical space is acyclic if positive-degree cycles
in every free resolution of its fundamental group bound modulo translations. -/
theorem acyclic {G X : Type u} [Group G] [TopologicalSpace X] [PathConnectedSpace X]
    [AsphericalSpace X] (x : X) (e : G ≃* FundamentalGroup X x)
    (fill : ∀ (A : ℕ → Type u) [∀ n, MulAction G (A n)] [∀ n, IsCancelSMul G (A n)]
      (d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ)),
      (∀ n z, d n (d (n + 1) z) = 0) →
      (∀ n (g : G) z, d n (translate g z) = translate g (d n z)) →
      (∀ z, z ∈ LinearMap.range (d 0) ↔ augmentation (A 0) z = 0) →
      (∀ n z, d n z = 0 → z ∈ LinearMap.range (d (n + 1))) →
      ∀ n, Fills A d (⊤ : Subgroup G) n) : AcyclicSpace X := by
  apply AveragedCones.of_marked_chains x e
  intro A _ _ d dd de h0 hp π onto orb proj
  have ker (n) (z : A n →₀ ℤ) : project (π n) z = 0 ↔ z ∈ rels (⊤ : Subgroup G) (A n) :=
    project_eq_zero_iff (π n) (onto n) (fun a b ↦ by simpa using orb n a b) z
  refine ⟨inferInstance, ?_⟩
  rintro (_ | n) hn
  · exact (Nat.not_succ_le_zero _ hn).elim
  refine ⟨fun a b ↦ sub_eq_zero.mp ?_⟩
  let E := singularHomologySuccEquivConcrete ℤ X n
  apply E.injective
  obtain ⟨w, hw⟩ := (concreteBSucc ℤ X n).mkQ_surjective (E (a - b))
  rw [map_zero, ← hw, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
  obtain ⟨z, hz⟩ := project_surjective _ (onto (n + 1)) w.val
  have hc : d n z ∈ rels (⊤ : Subgroup G) (A n) := by
    rw [← ker, ← proj, hz]
    exact w.property
  obtain ⟨v, hv⟩ := fill A d dd de h0 hp n z hc
  have he := (ker _ _).mpr hv
  rw [map_sub, hz, ← proj, sub_eq_zero] at he
  exact ⟨project (π (n + 2)) v, Subtype.ext he.symm⟩

/-- A path connected aspherical space whose fundamental group has commuting
copies is integrally acyclic. -/
theorem acyclic_of_hasCopies {G X : Type u} [Group G] [TopologicalSpace X]
    [PathConnectedSpace X] [AsphericalSpace X] (x : X) (e : G ≃* FundamentalGroup X x)
    (hc : HasCopies G) : AcyclicSpace X := by
  apply acyclic x e
  intro A _ _ d dd de h0 hp
  exact fills A d dd de h0 hp hc

end TopologyByExample.Copies
