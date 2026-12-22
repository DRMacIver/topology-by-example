/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.OrbitIntersections
public import TopologyByExample.Theorems.QuotientFiniteDimension
public import TopologyByExample.Theorems.QuotientPointProperties
import all TopologyByExample.Theorems.NetworkMultiplicity
import TopologyByExample.Theorems.TinyBundle031

/-!
# Counting distinguishable points by orbits on the Kolmogorov quotient

The quotient map is open and intertwines each homeomorphism with its descent.
Thus both a finite orbit cover and openness of the orbits pass to the quotient.
The quotient gains precisely the separation needed to apply the orbit bounds
of Evgenii Pavlov and David R. MacIver in OrbitIntersections. We use
David R. MacIver's descent and quotient lemmas from QuotientPointProperties,
QuotientFiniteDimension and QuotientCardinality.

This file was written by Codex (OpenAI GPT-6) working under the direction of
Evgenii Pavlov.
-/

public section

open Set Topology
open Cardinal hiding univ mk

namespace TopologyByExample.QuotientOrbitBounds

open SeparationQuotient hiding lift

universe u

variable {X : Type u} [TopologicalSpace X]

variable [CountablePiCharacter X]

/-- Count the quotient using either pair separation or finite tuple separation. -/
theorem quotient_bound (hd : Cardinals.density X ≤ 𝔠)
    (ho : FinitelyManyOrbitsSpace X ∨ OpenOrbitsSpace X)
    (hs : R1Space X ∨ R0Space X ∧ FiniteDimensionalSpace X) : #(SeparationQuotient X) ≤ 𝔠 := by
  have hp :=
    KolmogorovQuotient.countablePiCharacter_iff.mpr (inferInstance : CountablePiCharacter X)
  have hd' := (Cardinals.density_le_of_continuous_surjective continuous_mk surjective_mk).trans hd
  rcases hs with h | ⟨h, hdim⟩
  · rcases ho with hf | hop
    · have := KolmogorovQuotient.finitelyManyOrbitsSpace hf
      exact OrbitIntersections.hausdorff_finite hd'
    · have := KolmogorovQuotient.openOrbitsSpace hop
      exact OrbitIntersections.hausdorff_open hd'
  have : T1Space (SeparationQuotient X) := t1Space_iff.mpr h
  have : FiniteDimensionalSpace (SeparationQuotient X) :=
    KolmogorovQuotient.finiteDimensional_iff.mpr hdim
  rcases ho with hf | hop
  · have := KolmogorovQuotient.finitelyManyOrbitsSpace hf
    exact OrbitIntersections.dimension_finite hd'
  · have := KolmogorovQuotient.openOrbitsSpace hop
    exact OrbitIntersections.dimension_open hd'

omit [CountablePiCharacter X] in
/-- A copy of βℕ would give too many distinguishable points. -/
theorem exclude_beta (hq : #(SeparationQuotient X) ≤ 𝔠) : ¬ContainsBetaNat X := by
  rintro ⟨i, hi⟩
  have hinj : Function.Injective (SeparationQuotient.mk ∘ i) :=
    fun _ _ he ↦ (hi.isInducing.inseparable_iff.mp (mk_eq_mk.mp he)).eq
  have hs : #(Ultrafilter ℕ) ≤ 𝔠 :=
    lift_le_continuum.mp ((lift_mk_le'.mpr ⟨⟨_, hinj⟩⟩).trans (lift_le_continuum.mpr hq))
  rw [UltrafilterCardinalities.stoneCech] at hs
  exact (Cardinal.cantor 𝔠).not_ge hs

section r1_finite

variable [R1Space X] [FinitelyManyOrbitsSpace X]

private theorem r1_finite_bound (hd : Cardinals.density X ≤ 𝔠) : #(SeparationQuotient X) ≤ 𝔠 :=
  quotient_bound hd (.inl inferInstance) (.inl inferInstance)

/-- A Hausdorff subspace injects into the quotient. -/
theorem r1_finite_no_beta (hd : Cardinals.density X ≤ 𝔠) : ¬ContainsBetaNat X :=
  exclude_beta (r1_finite_bound hd)

/-- A torsion group forces finite fibres. -/
theorem r1_finite_torsion [TorsionHomeomorphismGroup X] (hd : Cardinals.density X ≤ 𝔠)
    : CardinalityAtMostContinuum X :=
  QuotientCardinality.lift_bound aleph0_le_continuum (r1_finite_bound hd)
    NetworkMultiplicity.torsion

/-- An abelian group forces fibres of size at most two. -/
theorem r1_finite_abelian [AbelianHomeomorphismGroup X] (hd : Cardinals.density X ≤ 𝔠)
    : CardinalityAtMostContinuum X :=
  QuotientCardinality.lift_bound aleph0_le_continuum (r1_finite_bound hd)
    NetworkMultiplicity.abelian

/-- The complement of a dispersion set meets each fibre at most once. -/
theorem r1_finite_dispersion [HasCountableDispersionSet X] (hd : Cardinals.density X ≤ 𝔠)
    : CardinalityAtMostContinuum X :=
  QuotientCardinality.lift_bound aleph0_le_continuum (r1_finite_bound hd)
    NetworkMultiplicity.dispersion

/-- An infinite fibre would contain a nontrivial convergent sequence. -/
theorem r1_finite_sequence (hd : Cardinals.density X ≤ 𝔠)
    (hs : ¬HasNontrivialConvergentSequence X) : CardinalityAtMostContinuum X :=
  QuotientCardinality.lift_bound aleph0_le_continuum (r1_finite_bound hd)
    (NetworkMultiplicity.sequence hs)

end r1_finite

section r1_open

variable [R1Space X] [OpenOrbitsSpace X]

private theorem r1_open_bound (hd : Cardinals.density X ≤ 𝔠) : #(SeparationQuotient X) ≤ 𝔠 :=
  quotient_bound hd (.inr inferInstance) (.inl inferInstance)

/-- A Hausdorff subspace injects into the quotient. -/
theorem r1_open_no_beta (hd : Cardinals.density X ≤ 𝔠) : ¬ContainsBetaNat X :=
  exclude_beta (r1_open_bound hd)

/-- A torsion group forces finite fibres. -/
theorem r1_open_torsion [TorsionHomeomorphismGroup X] (hd : Cardinals.density X ≤ 𝔠)
    : CardinalityAtMostContinuum X :=
  QuotientCardinality.lift_bound aleph0_le_continuum (r1_open_bound hd)
    NetworkMultiplicity.torsion

/-- An abelian group forces fibres of size at most two. -/
theorem r1_open_abelian [AbelianHomeomorphismGroup X] (hd : Cardinals.density X ≤ 𝔠)
    : CardinalityAtMostContinuum X :=
  QuotientCardinality.lift_bound aleph0_le_continuum (r1_open_bound hd)
    NetworkMultiplicity.abelian

/-- The complement of a dispersion set meets each fibre at most once. -/
theorem r1_open_dispersion [HasCountableDispersionSet X] (hd : Cardinals.density X ≤ 𝔠)
    : CardinalityAtMostContinuum X :=
  QuotientCardinality.lift_bound aleph0_le_continuum (r1_open_bound hd)
    NetworkMultiplicity.dispersion

/-- An infinite fibre would contain a nontrivial convergent sequence. -/
theorem r1_open_sequence (hd : Cardinals.density X ≤ 𝔠)
    (hs : ¬HasNontrivialConvergentSequence X) : CardinalityAtMostContinuum X :=
  QuotientCardinality.lift_bound aleph0_le_continuum (r1_open_bound hd)
    (NetworkMultiplicity.sequence hs)

end r1_open

section dim_finite

variable [R0Space X] [FiniteDimensionalSpace X] [FinitelyManyOrbitsSpace X]

private theorem dim_finite_bound (hd : Cardinals.density X ≤ 𝔠) : #(SeparationQuotient X) ≤ 𝔠 :=
  quotient_bound hd (.inl inferInstance) (.inr ⟨inferInstance, inferInstance⟩)

/-- A Hausdorff subspace injects into the quotient. -/
theorem dim_finite_no_beta (hd : Cardinals.density X ≤ 𝔠) : ¬ContainsBetaNat X :=
  exclude_beta (dim_finite_bound hd)

/-- A torsion group forces finite fibres. -/
theorem dim_finite_torsion [TorsionHomeomorphismGroup X] (hd : Cardinals.density X ≤ 𝔠)
    : CardinalityAtMostContinuum X :=
  QuotientCardinality.lift_bound aleph0_le_continuum (dim_finite_bound hd)
    NetworkMultiplicity.torsion

/-- An abelian group forces fibres of size at most two. -/
theorem dim_finite_abelian [AbelianHomeomorphismGroup X] (hd : Cardinals.density X ≤ 𝔠)
    : CardinalityAtMostContinuum X :=
  QuotientCardinality.lift_bound aleph0_le_continuum (dim_finite_bound hd)
    NetworkMultiplicity.abelian

/-- The complement of a dispersion set meets each fibre at most once. -/
theorem dim_finite_dispersion [HasCountableDispersionSet X] (hd : Cardinals.density X ≤ 𝔠)
    : CardinalityAtMostContinuum X :=
  QuotientCardinality.lift_bound aleph0_le_continuum (dim_finite_bound hd)
    NetworkMultiplicity.dispersion

/-- An infinite fibre would contain a nontrivial convergent sequence. -/
theorem dim_finite_sequence (hd : Cardinals.density X ≤ 𝔠)
    (hs : ¬HasNontrivialConvergentSequence X) : CardinalityAtMostContinuum X :=
  QuotientCardinality.lift_bound aleph0_le_continuum (dim_finite_bound hd)
    (NetworkMultiplicity.sequence hs)

end dim_finite

section dim_open

variable [R0Space X] [FiniteDimensionalSpace X] [OpenOrbitsSpace X]

private theorem dim_open_bound (hd : Cardinals.density X ≤ 𝔠) : #(SeparationQuotient X) ≤ 𝔠 :=
  quotient_bound hd (.inr inferInstance) (.inr ⟨inferInstance, inferInstance⟩)

/-- A Hausdorff subspace injects into the quotient. -/
theorem dim_open_no_beta (hd : Cardinals.density X ≤ 𝔠) : ¬ContainsBetaNat X :=
  exclude_beta (dim_open_bound hd)

/-- A torsion group forces finite fibres. -/
theorem dim_open_torsion [TorsionHomeomorphismGroup X] (hd : Cardinals.density X ≤ 𝔠)
    : CardinalityAtMostContinuum X :=
  QuotientCardinality.lift_bound aleph0_le_continuum (dim_open_bound hd)
    NetworkMultiplicity.torsion

/-- An abelian group forces fibres of size at most two. -/
theorem dim_open_abelian [AbelianHomeomorphismGroup X] (hd : Cardinals.density X ≤ 𝔠)
    : CardinalityAtMostContinuum X :=
  QuotientCardinality.lift_bound aleph0_le_continuum (dim_open_bound hd)
    NetworkMultiplicity.abelian

/-- The complement of a dispersion set meets each fibre at most once. -/
theorem dim_open_dispersion [HasCountableDispersionSet X] (hd : Cardinals.density X ≤ 𝔠)
    : CardinalityAtMostContinuum X :=
  QuotientCardinality.lift_bound aleph0_le_continuum (dim_open_bound hd)
    NetworkMultiplicity.dispersion

/-- An infinite fibre would contain a nontrivial convergent sequence. -/
theorem dim_open_sequence (hd : Cardinals.density X ≤ 𝔠)
    (hs : ¬HasNontrivialConvergentSequence X) : CardinalityAtMostContinuum X :=
  QuotientCardinality.lift_bound aleph0_le_continuum (dim_open_bound hd)
    (NetworkMultiplicity.sequence hs)

end dim_open

end TopologyByExample.QuotientOrbitBounds
