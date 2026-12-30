/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoherentWeakBases
public import TopologyByExample.Theorems.QuotientPointProperties
public import TopologyByExample.Theorems.NetworkMultiplicity
public import TopologyByExample.Theorems.FilteredCoincidences
public import TopologyByExample.Theorems.QuotientCoherence
public import TopologyByExample.Theorems.VectorQuotient
import all TopologyByExample.Theorems.FiberBounds
import all TopologyByExample.Theorems.InseparableActions
import all TopologyByExample.Theorems.NetworkMultiplicity

/-!
# Weak bases on the Kolmogorov quotient

Small indistinguishability classes let weak bases descend. The quotient
then gives α₁ and, in the Fréchet–Urysohn case, first countability in the
original space. The bound on simultaneous limits is only needed downstairs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace SeparationQuotient

namespace TopologyByExample.KolmogorovQuotient

open RadialMore

variable {X : Type*} [TopologicalSpace X]

/-- Finite classes allow weak bases to pass to the Kolmogorov quotient. -/
theorem weak_of_finite [Weak X] (hf : ∀ x : X, {y | Inseparable y x}.Finite) :
    Weak (SeparationQuotient X) := by
  apply Weak.quotient_finite isQuotientMap_mk
  intro z
  obtain ⟨x, rfl⟩ := surjective_mk z
  exact (hf x).subset fun _ h ↦ mk_eq_mk.mp h

/-- A countable homeomorphism group forces finite fibres. -/
theorem weak_countable_group [Weak X] [CountableHomeomorphismGroup X] :
    Weak (SeparationQuotient X) :=
  weak_of_finite fun x ↦ finite_coe_iff.mp (HomeoGroups.finite_fiber (𝓝 x))

/-- An abelian homeomorphism group forces finite fibres. -/
theorem weak_abelian [Weak X] [AbelianHomeomorphismGroup X] :
    Weak (SeparationQuotient X) :=
  weak_of_finite fun x ↦ finite_coe_iff.mp (HomeoGroups.finite_fiber_abelian (𝓝 x))

/-- A torsion homeomorphism group forces finite fibres. -/
theorem weak_torsion [Weak X] [TorsionHomeomorphismGroup X] :
    Weak (SeparationQuotient X) :=
  weak_of_finite fun x ↦ finite_coe_iff.mp (HomeoGroups.finite_fiber_torsion (𝓝 x))

/-- Three homeomorphism group conditions for the finite-fibre transfer. -/
theorem weak_finite_clauses :
    (Weak X → CountableHomeomorphismGroup X → Weak (SeparationQuotient X)) ∧
    (Weak X → AbelianHomeomorphismGroup X → Weak (SeparationQuotient X)) ∧
    (Weak X → TorsionHomeomorphismGroup X → Weak (SeparationQuotient X)) :=
  ⟨fun _ _ ↦ weak_countable_group, fun _ _ ↦ weak_abelian, fun _ _ ↦ weak_torsion⟩

/-- Coherence and well-filteredness give unique sequential limits after
taking the Kolmogorov quotient of an R₀ space. -/
theorem bounded_of_filtered [R0Space X] [CoherentSpace X] [WellFilteredSpace X] :
    WeakLimits.Bounded (SeparationQuotient X) := by
  have := SeparationQuotient.t1Space_iff.mpr (inferInstance : R0Space X)
  have := coherentSpace_iff.mpr (inferInstance : CoherentSpace X)
  have := wellFilteredSpace_iff.mpr (inferInstance : WellFilteredSpace X)
  have : CompactTests.KTwoHausdorff (SeparationQuotient X) :=
    kTwoHausdorff_of_t1_coherent_wellFiltered
  have : UniqueSequentialLimitsSpace (SeparationQuotient X) := CompactTests.k2h_us
  exact WeakLimits.bounded_of_unique

/-- The finite-dimensional bound is also available in the quotient. -/
theorem bounded_of_dimension [R0Space X] [FiniteDimensionalSpace X] :
    WeakLimits.Bounded (SeparationQuotient X) := by
  have := SeparationQuotient.t1Space_iff.mpr (inferInstance : R0Space X)
  have := finiteDimensional_iff.mpr (inferInstance : FiniteDimensionalSpace X)
  exact WeakLimits.bounded_of_dimension

section Dispersion

variable [Weak X] [HasCountableDispersionSet X] [R0Space X]

/-- A countable dispersion set bounds the fibres by ℵ₀ and descends.
In the coherent case the resulting countable set controls extra limits. -/
theorem csStar_dispersion (h : FiniteDimensionalSpace X ∨ CoherentSpace X) :
    Alpha.CountableCsStar (SeparationQuotient X) := by
  have := SeparationQuotient.t1Space_iff.mpr (inferInstance : R0Space X)
  have hf (z : SeparationQuotient X) : (mk ⁻¹' {z}).Countable := by
    obtain ⟨x, rfl⟩ := surjective_mk z
    exact (NetworkMultiplicity.dispersion x).mono fun _ h ↦ mk_eq_mk.mp h
  rcases h with h | h
  · exact Weak.csStar_bounded isQuotientMap_mk hf bounded_of_dimension
  have := coherentSpace_iff.mpr h
  have : HasCountableDispersionSet (SeparationQuotient X) := hasCountableDispersionSet_of
  exact Weak.csStar_coherent isQuotientMap_mk hf

variable [Alpha.Space .four X]

/-- Under either hypothesis the quotient recovers a countable weak base. -/
theorem weak_dispersion (h : FiniteDimensionalSpace X ∨ CoherentSpace X) :
    Weak (SeparationQuotient X) := by
  have := SeparationQuotient.t1Space_iff.mpr (inferInstance : R0Space X)
  have := alphaFour_iff.mpr (inferInstance : Alpha.Space .four X)
  have : SequentialSpace X := RadialMore.sequential
  have := sequentialSpace_iff.mpr (inferInstance : SequentialSpace X)
  exact (csStar_dispersion h).weak

/-- The countable dispersion set and α₄ give α₁. -/
theorem alpha_dispersion (h : FiniteDimensionalSpace X ∨ CoherentSpace X) :
    Alpha.Space .one X := by
  have := alphaFour_iff.mpr (inferInstance : Alpha.Space .four X)
  exact alphaOne_iff.mp (csStar_dispersion h).alphaOne

/-- First countability under the countable-fibre hypothesis. -/
theorem first_dispersion [FrechetUrysohnSpace X]
    (h : FiniteDimensionalSpace X ∨ CoherentSpace X) : FirstCountableTopology X := by
  have := SeparationQuotient.t1Space_iff.mpr (inferInstance : R0Space X)
  have := frechetUrysohnSpace_iff.mpr (inferInstance : FrechetUrysohnSpace X)
  have := alphaFour_iff.mpr (inferInstance : Alpha.Space .four X)
  exact firstCountableTopology_iff.mp (csStar_dispersion h).first

end Dispersion

/-- Two ways of applying the countable-fibre transfer. -/
theorem weak_dispersion_clauses :
    (Weak X → HasCountableDispersionSet X → Alpha.Space .four X → R0Space X →
      FiniteDimensionalSpace X → Weak (SeparationQuotient X)) ∧
    (Weak X → HasCountableDispersionSet X → Alpha.Space .four X → R0Space X →
      CoherentSpace X → Weak (SeparationQuotient X)) :=
  ⟨fun _ _ _ _ h ↦ weak_dispersion (.inl h), fun _ _ _ _ h ↦ weak_dispersion (.inr h)⟩

/-- Lift the α₁ conclusion of the weak base test. -/
theorem alpha_of_weak [R0Space X] (hb : WeakLimits.Bounded (SeparationQuotient X))
    (hw : Weak (SeparationQuotient X)) : Alpha.Space .one X := by
  have := SeparationQuotient.t1Space_iff.mpr (inferInstance : R0Space X)
  exact alphaOne_iff.mp hb.alpha

/-- Lift first countability once the quotient admits a weak base. -/
theorem first_of_weak [R0Space X] [FrechetUrysohnSpace X]
    (hb : WeakLimits.Bounded (SeparationQuotient X)) (hw : Weak (SeparationQuotient X)) :
    FirstCountableTopology X := by
  have := SeparationQuotient.t1Space_iff.mpr (inferInstance : R0Space X)
  have := frechetUrysohnSpace_iff.mpr (inferInstance : FrechetUrysohnSpace X)
  exact firstCountableTopology_iff.mp hb.first

end TopologyByExample.KolmogorovQuotient
