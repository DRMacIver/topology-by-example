/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticHomotopy
public import TopologyByExample.Spaces.HawaiianWildPoint
public import TopologyByExample.Spaces.MengerWildPoints

/-!
# Distinguishing Julia sets from the Hawaiian earring and the Menger curve

A quadratic Julia set and the Hawaiian earring can never be
homotopy equivalent. The set of points with arbitrarily small
circles would have to be a singleton. For the Menger curve, even
a homotopy domination by a Julia set would contradict nonplanarity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Topology
open scoped ContinuousMap

namespace TopologyByExample

attribute [local instance] dimAtMostOneSpace_juliaSet

/-- A space of dimension at most one with just one point having
arbitrarily small circles cannot have the homotopy type of a Julia set. -/
theorem not_homotopyEquiv_juliaSet_of_unique_circleAccumulation {X : Type*}
    [TopologicalSpace X] [NormalSpace X] [T2Space X] [DimAtMostOneSpace X]
    (hn : (circleAccumulation X).Nonempty) (hs : (circleAccumulation X).Subsingleton)
    (c : ℂ) : ¬Nonempty (juliaSet c ≃ₕ X) := by
  rintro ⟨e⟩
  let u := circleAccumulationHomeomorph e
  obtain ⟨x, hx⟩ := hn
  let y := u.symm ⟨x, hx⟩
  have h : circleAccumulation (juliaSet c) = univ :=
    circleAccumulation_juliaSet_eq_univ ⟨y, y.property⟩
  have sub : (circleAccumulation (juliaSet c)).Subsingleton := by
    intro a ha b hb
    exact congrArg Subtype.val (u.injective
      (show u ⟨a, ha⟩ = u ⟨b, hb⟩ from Subtype.ext (hs (u _).property (u _).property)))
  rw [h] at sub
  have := nontrivial_coe_sort.mpr (nontrivial_juliaSet c)
  exact nontrivial_univ.not_subsingleton sub

/-- No quadratic Julia set has the homotopy type of the Hawaiian earring. -/
theorem not_homotopyEquiv_juliaSet_hawaiianEarring (c : ℂ) :
    ¬Nonempty (juliaSet c ≃ₕ HawaiianEarring) := by
  have := HawaiianEarring.dimAtMostOneSpace
  apply not_homotopyEquiv_juliaSet_of_unique_circleAccumulation _ _ c
  · rw [HawaiianEarring.circleAccumulation_eq]
    exact singleton_nonempty _
  · rw [HawaiianEarring.circleAccumulation_eq]
    exact subsingleton_singleton

/-- A quadratic Julia set cannot homotopy dominate the Menger curve. -/
theorem not_homotopic_id_mengerCurve_juliaSet {c : ℂ} (f : C(MengerCurve, juliaSet c))
    (g : C(juliaSet c, MengerCurve)) : ¬ (g.comp f).Homotopic (ContinuousMap.id MengerCurve) :=
  MengerCurve.not_homotopic_id_of_planar (Complex.equivRealProdCLM ∘ Subtype.val)
    (Complex.equivRealProdCLM.continuous.comp continuous_subtypeVal)
    (Complex.equivRealProdCLM.injective.comp Subtype.val_injective) f g

end TopologyByExample
