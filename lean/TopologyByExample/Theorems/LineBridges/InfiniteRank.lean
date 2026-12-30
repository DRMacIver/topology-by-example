/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexProperties
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
import all TopologyByExample.Theorems.HomologyLocalization
import Mathlib.RingTheory.Localization.Module
import Mathlib.Tactic.TypeStar

/-!
# An Euler obstruction from independent integral homology classes

Pass independent integral classes to rational coefficients by
localization. No freeness hypothesis is needed on the whole
integral homology group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

open CWComplexes

/-- A finite rational Betti number bounds the size of an independent
family of integral homology classes in the same positive degree. -/
theorem finite_index {X ι : Type*} [TopologicalSpace X] (n : ℕ)
    [Module.Finite ℚ (SingularHomology ℚ X (n + 1))]
    {v : ι → SingularHomology ℤ X (n + 1)} (h : LinearIndependent ℤ v) : Finite ι := by
  let e := singularHomologySuccEquivConcrete ℤ X n
  have hi := h.map' e.toLinearMap (LinearMap.ker_eq_bot.mpr e.injective)
  have := localization X n
  have := Module.Finite.equiv (singularHomologySuccEquivConcrete ℚ X n)
  exact (hi.of_isLocalizedModule ℚ (Submonoid.pos ℤ) (castHomology X n)).finite

/-- An infinite free direct summand forces infinite rank over the rationals. -/
theorem infinite_factor {X M ι : Type*} [TopologicalSpace X] [AddCommGroup M] [Infinite ι]
    (n : ℕ) (e : SingularHomology ℤ X (n + 1) ≃ₗ[ℤ] (M × (ι →₀ ℤ))) :
    ¬ EulerCharacteristicZeroSpace X := by
  intro h
  obtain ⟨_, _, hf, _⟩ := h.out
  have := hf (n + 1)
  let f := e.symm.toLinearMap.comp (LinearMap.inr ℤ M (ι →₀ ℤ))
  have hi : Injective f := e.symm.injective.comp fun _ _ he ↦ congrArg Prod.snd he
  let b : Module.Basis ι ℤ (ι →₀ ℤ) := Finsupp.basisSingleOne
  have : Finite ι := finite_index n (b.linearIndependent.map' f (LinearMap.ker_eq_bot.mpr hi))
  exact _root_.not_finite ι

end TopologyByExample.LineBridges
