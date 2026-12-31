/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AbelianOrbitCozero
public import Mathlib.Topology.Algebra.ConstMulAction
import all TopologyByExample.Theorems.AbelianOrbitCozero
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Compact factors of real-valued functions

Given a real-valued function on a connected pseudocompact Lindelöf space,
its translates together define a compact Hausdorff factor. For an abelian
periodic homeomorphism group with finitely many orbits, the factor carries
an action of the same group with every orbit dense.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.HomeoGroups.AbelianOrbit

variable {X : Type*} [TopologicalSpace X]

/-- A nonconstant continuous function gives a nontrivial compact Hausdorff
factor on which every orbit is dense. -/
theorem nontrivial_factor [LindelofSpace X] [PseudocompactSpace X] [PreconnectedSpace X]
    [AbelianHomeomorphismGroup X] [TorsionHomeomorphismGroup X] [FinitelyManyOrbitsSpace X]
    (f : C(X, ℝ)) {x y : X} (hne : f x ≠ f y) :
    ∃ K : Set ((X ≃ₜ X) → ℝ), IsCompact K ∧ IsPreconnected K ∧ Nontrivial K ∧
      ∃ _ : MulAction (X ≃ₜ X) K, ContinuousConstSMul (X ≃ₜ X) K ∧
        (∃ S : Set K, S.Finite ∧ ∀ z, ∃ w ∈ S, ∃ g : X ≃ₜ X, g • w = z) ∧
        ∀ z : K, Dense (range fun g : X ≃ₜ X ↦ g • z) := by
  let p (a : X) (g : X ≃ₜ X) := f (g a)
  let K := range p
  let q := rangeFactorization p
  have hp : Continuous p := continuous_pi fun g ↦ f.continuous.comp g.continuous
  have hq : Continuous q := hp.rangeFactorization
  have hs : Function.Surjective q := rangeFactorization_surjective
  have hne' : q x ≠ q y := fun he ↦ hne (congrArg (fun v : K ↦ v.val 1) he)
  have act (g : X ≃ₜ X) (v : K) : (fun h ↦ v.val (h * g)) ∈ K := by
    obtain ⟨a, rfl⟩ := hs v
    exact ⟨g a, rfl⟩
  let : MulAction (X ≃ₜ X) K :=
    { smul := fun g v ↦ ⟨_, act g v⟩
      one_smul := fun v ↦ Subtype.ext (funext fun g ↦ congrArg v.val (mul_one g))
      mul_smul := fun g h v ↦ Subtype.ext (funext fun k ↦
        congrArg v.val (mul_assoc k g h).symm) }
  have equiv (a : X) (g : X ≃ₜ X) : q (g a) = g • q a := rfl
  refine ⟨K, compact_range f, isPreconnected_range hp, ⟨q x, q y, hne'⟩,
    inferInstance, ⟨fun g ↦ ?_⟩, ?_, ?_⟩
  · exact (continuous_pi fun k ↦
      (continuous_apply (k * g)).comp continuous_subtypeVal).subtype_mk (act g)
  · obtain ⟨S, hf, hS⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
      (inferInstance : FinitelyManyOrbitsSpace X)
    refine ⟨q '' S, hf.image q, fun z ↦ ?_⟩
    obtain ⟨a, rfl⟩ := hs z
    obtain ⟨b, hb, g, rfl⟩ := hS a
    exact ⟨q b, mem_image_of_mem q hb, g, (equiv b g).symm⟩
  intro z
  obtain ⟨a, rfl⟩ := hs z
  refine dense_iff_inter_open.mpr fun U ho ⟨w, hw⟩ ↦ ?_
  obtain ⟨b, rfl⟩ := hs w
  obtain ⟨r, hr, h₀, h₁⟩ := CompletelyRegularSpace.completely_regular (q b)
    Uᶜ ho.isClosed_compl (not_not.mpr hw)
  let u : C(X, ℝ) := ⟨fun t ↦ (r (q t) : ℝ) - 1,
    (continuous_subtypeVal.comp (hr.comp hq)).sub continuous_const⟩
  obtain ⟨g, hg⟩ := meets_cozero u (a := b) (by simp [u, h₀]) a
  refine ⟨q (g a), ?_, ⟨g, (equiv a g).symm⟩⟩
  by_contra hn
  have he : r (q (g a)) = 1 := h₁ hn
  exact hg (by simp [u, he])

end TopologyByExample.HomeoGroups.AbelianOrbit
