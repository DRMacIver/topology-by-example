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

/-!
# Rationalising a free integral homology group

In any positive degree a free basis of integral singular homology
gives a rational basis indexed by the same set. An infinite basis
therefore rules out the finiteness condition in the definition of
vanishing Euler characteristic.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

open CWComplexes

variable {Y ι : Type*} [TopologicalSpace Y] (n : ℕ)

/-- Rational homology has a basis with the same indices as integral homology. -/
theorem rational_basis (e : SingularHomology ℤ Y (n + 1) ≃ₗ[ℤ] (ι →₀ ℤ)) :
    Nonempty (Module.Basis ι ℚ (SingularHomology ℚ Y (n + 1))) := by
  let b : Module.Basis ι ℤ (ι →₀ ℤ) := Finsupp.basisSingleOne
  let c := b.map (e.symm.trans (singularHomologySuccEquivConcrete ℤ Y n))
  have := localization Y n
  let d := c.ofIsLocalizedModule ℚ (Submonoid.pos ℤ) (castHomology Y n)
  exact ⟨d.map (singularHomologySuccEquivConcrete ℚ Y n).symm⟩

theorem not_euler [Infinite ι] (e : SingularHomology ℤ Y (n + 1) ≃ₗ[ℤ] (ι →₀ ℤ)) :
    ¬EulerCharacteristicZeroSpace Y := by
  intro he
  obtain ⟨_, _, hf, _⟩ := he.out
  have := hf (n + 1)
  obtain ⟨b⟩ := rational_basis n e
  have : Finite ι := b.linearIndependent.finite
  exact _root_.not_finite ι

/-- A free basis of integral homology in a positive degree gives a rational basis with the
same indices. If it is infinite, the Euler characteristic does not vanish. -/
theorem rational_basis_and_not_euler (e : SingularHomology ℤ Y (n + 1) ≃ₗ[ℤ] (ι →₀ ℤ)) :
    Nonempty (Module.Basis ι ℚ (SingularHomology ℚ Y (n + 1))) ∧
      (Infinite ι → ¬EulerCharacteristicZeroSpace Y) :=
  ⟨rational_basis n e, fun _ ↦ not_euler n e⟩

end TopologyByExample.HalfLineBridges
