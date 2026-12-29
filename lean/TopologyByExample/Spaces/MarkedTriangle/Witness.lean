/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Conditions
public import TopologyByExample.Spaces.MarkedTriangle.Euler
public import TopologyByExample.Spaces.MarkedTriangle.Fixed

/-!
# A marked cover of the triangle fibre product

The cover has torsion-free homology and positive Euler characteristic.
Every homeomorphism has a fixed point, while infinite first homology
allows a continuous self-map without fixed points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.TriangleGroups.Marked

open CWComplexes

theorem nontrivial : Nontrivial Space := by
  rw [← not_subsingleton_iff_nontrivial]
  intro h
  obtain ⟨x⟩ := nonempty
  exact not_fpp ⟨fun f _ ↦ ⟨x, Subsingleton.elim (f x) x⟩⟩

/-- The universal covering is the product of two hyperbolic planes. -/
theorem universal : IsQuotientCoveringMap project Gamma ∧
    ContractibleSpace PairedPlanes.Cover ∧ Nonempty (PairedPlanes.Cover ≃ₜ (Fin 4 → ℝ)) :=
  ⟨covering, PairedPlanes.contractible, ⟨PairedPlanes.coordinates⟩⟩

/-- The covering that forgets the marked sheet. -/
theorem marking : IsCoveringMap forget ∧
    ∀ x, Nonempty (↥(forget ⁻¹' {x}) ≃ Fin 221) := ⟨forget_covering, degree⟩

theorem infinite : ¬FiniteFundamentalGroupSpace Space := by
  intro h
  have := pathConnected
  obtain ⟨x⟩ := nonempty
  have := h.out x
  have : Finite Gamma := Finite.of_injective _ (fundamentalGroup x).injective
  have := infinite_first_homology
  have := Finite.of_surjective _ (period_onto x (fundamentalGroup x))
  exact not_finite (Multiplicative (SingularHomology ℤ Space 1))

theorem not_rational : ¬RationallyAcyclicSpace Space := by
  intro h
  have := euler.unique HasEulerOver.of_acyclic
  omega

theorem witness :
    CWComplexSpace Space ∧ ConnectedSpace Space ∧ CompactSpace Space ∧
    HomogeneousSpace Space ∧ AsphericalSpace Space ∧ ¬TrivialFirstHomologySpace Space ∧
    TorsionFreeHomologySpace Space ∧ ¬EulerCharacteristicZeroSpace Space ∧
    ¬FixedPointProperty Space ∧ HomeomorphismFixedPointProperty Space :=
  ⟨cw, connected, compact, homogeneous, aspherical, not_trivial_first,
    torsionFree, not_eulerZero, not_fpp, homeomorphism_fixed⟩

assert_standard_axioms nontrivial
assert_standard_axioms universal
assert_standard_axioms marking
assert_standard_axioms infinite
assert_standard_axioms not_rational
assert_standard_axioms witness

end TopologyByExample.TriangleGroups.Marked
