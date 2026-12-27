/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexProperties
import all TopologyByExample.Theorems.HomologyLocalization
import Mathlib.RingTheory.Localization.Module

/-!
# Injecting families into rational homology

Two integral classes have the same rational image exactly when
some positive multiples, with the same multiplier, agree. This gives a
way to transfer lower bounds on cardinality without requiring all
of the integral group to be torsion-free.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function

namespace TopologyByExample

open CWComplexes

variable {X : Type*} [TopologicalSpace X] {n : ℕ}

/-- Clearing denominators characterises equality of the images of integral
classes in positive-degree rational homology. -/
theorem exists_rationalization_homology (X : Type*) [TopologicalSpace X] (n : ℕ) :
    ∃ f : SingularHomology ℤ X (n + 1) →ₗ[ℤ] SingularHomology ℚ X (n + 1),
      ∀ a b, f a = f b ↔ ∃ k : ℕ, k ≠ 0 ∧ k • a = k • b := by
  let i := singularHomologySuccEquivConcrete ℤ X n
  let j := singularHomologySuccEquivConcrete ℚ X n
  have := localization X n
  refine ⟨(j.symm.toLinearMap.restrictScalars ℤ).comp
    ((castHomology X n).comp i.toLinearMap), fun a b ↦ ?_⟩
  change j.symm (castHomology X n (i a)) = j.symm (castHomology X n (i b)) ↔ _
  rw [j.symm.injective.eq_iff, IsLocalizedModule.eq_iff_exists (Submonoid.pos ℤ)]
  constructor
  · rintro ⟨k, hk⟩
    have hp : 0 < (k : ℤ) := k.property
    refine ⟨(k : ℤ).toNat, by omega, i.injective ?_⟩
    rw [Submonoid.smul_def, Submonoid.smul_def] at hk
    rw [map_nsmul, map_nsmul, ← natCast_zsmul, ← natCast_zsmul,
      Int.toNat_of_nonneg hp.le]
    exact hk
  · rintro ⟨k, hk, he⟩
    refine ⟨⟨k, show (0 : ℤ) < k by omega⟩, ?_⟩
    simpa only [Submonoid.smul_def, natCast_zsmul, map_nsmul] using congrArg i he

/-- Integer homology classes separated even after multiplication by any
positive integer index a family of distinct rational homology classes. -/
theorem exists_injection_rationalHomology_of_nsmul {A : Type*}
    (u : A → SingularHomology ℤ X (n + 1))
    (h : ∀ k : ℕ, k ≠ 0 → Injective (fun a ↦ k • u a)) :
    ∃ v : A → SingularHomology ℚ X (n + 1), Injective v := by
  obtain ⟨f, hf⟩ := exists_rationalization_homology X n
  refine ⟨f ∘ u, fun a b hab ↦ ?_⟩
  obtain ⟨k, hk, he⟩ := (hf (u a) (u b)).mp hab
  exact h k hk he

end TopologyByExample
