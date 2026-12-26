/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetitionOpenOrbits
public import TopologyByExample.Spaces.OrbitRepetitionPolish
import Mathlib.Topology.Baire.CompleteMetrizable
import TopologyByExample.Theorems.Consolidated.UniformlyPathConnected

/-!
# A category dichotomy for compact metrizable factors

For a compact metrizable factor the orbits are continuous images of a
Polish space, hence have the property of Baire. The repetition space
is Polish precisely when the orbits are open, and meagre otherwise.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

open OpenProblems.Solutions.UniformlyPathConnected

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X]

/-- Evaluate a pair of continuous mutually inverse maps at the given point. -/
theorem measurable_orbit (x : X) : BaireMeasurableSet (orbit ⁻¹' {orbit x}) := by
  let := metrizableSpaceMetric X
  let f (g : HomeoPairs X) := g.val.1 x
  have hc : Continuous f :=
    continuous_homeoPairs_act.comp (continuous_id.prodMk continuous_const)
  have he : orbit ⁻¹' {orbit x} = range f := by
    ext y
    constructor
    · intro hy
      obtain ⟨e, h⟩ := orbit_eq_iff.mp (show orbit x = orbit y from Eq.symm hy)
      exact ⟨HomeoPairs.ofHomeomorph e, h⟩
    rintro ⟨g, rfl⟩
    exact (orbit_eq_iff.mpr ⟨g.toHomeomorph, rfl⟩).symm
  rw [he]
  exact baireMeasurableSet_range hc

/-- A compact metrizable factor with a nonopen orbit has some meagre orbit. -/
theorem hasMeagreOrbit_iff : HasMeagreOrbit X ↔ ¬ OpenOrbitsSpace X := by
  let := metrizableSpaceMetric X
  rw [openOrbits_iff_no_meagre_orbit (measurable_orbit (X := X)), not_not]

variable [Nonempty (Space X)]

/-- The repetition space has the Baire property as a space exactly when the
orbits of the compact metrizable factor are open. -/
theorem baire_iff : BaireSpace (Space X) ↔ OpenOrbitsSpace X := by
  constructor
  · intro h
    by_contra hn
    exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty
      (meagre (hasMeagreOrbit_iff.mpr hn))
  intro h
  let := metrizableSpaceMetric X
  have := (nonempty_iff.mp ‹Nonempty (Space X)›).2
  have := completelyMetrizable h
  infer_instance

/-- The Baire side of this dichotomy is always Polish. -/
theorem polish_iff : PolishSpace (Space X) ↔ OpenOrbitsSpace X := by
  constructor
  · intro h
    exact baire_iff.mp inferInstance
  intro h
  let := metrizableSpaceMetric X
  have := (nonempty_iff.mp ‹Nonempty (Space X)›).2
  exact polish h

/-- The other side of the dichotomy is meagre. -/
theorem meagre_iff : IsMeagre (univ : Set (Space X)) ↔ ¬ OpenOrbitsSpace X := by
  constructor
  · intro hm ho
    have := baire_iff.mpr ho
    exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty hm
  exact fun hn ↦ meagre (hasMeagreOrbit_iff.mpr hn)

end TopologyByExample.OrbitRepetition
