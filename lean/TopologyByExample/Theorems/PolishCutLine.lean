/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CdhPairs
public import TopologyByExample.Theorems.HomogeneousOrder
public import TopologyByExample.Theorems.HomogeneousLine
public import TopologyByExample.Theorems.HomogeneousBaire
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.SeparableCdhOrbits

/-!
# Homogeneous Polish spaces with cut points and ordered pairs in CDH spaces

The two sides of each cut give a coarser order topology. A transitive
family of homeomorphisms respects both topologies, so the continuous
bijection to the real line is open.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A homogeneous Polish space with a cut point is homeomorphic to the real line. -/
theorem Characterisations.homogeneous_polish_cutPoint [HomogeneousSpace X]
    (hp : SeparableSpace X ∧ IsCompletelyMetrizableSpace X)
    [hc : HasCutPoint X] : Nonempty (X ≃ₜ ℝ) := by
  have := hp.1
  have := hp.2
  let _ := upgradeIsCompletelyMetrizable X
  obtain ⟨p, hp⟩ := hc.exists_point
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp fun _ ↦
    hp (Set.Subsingleton.isPreconnected Set.subsingleton_of_subsingleton)
  obtain ⟨o, ho, hs⟩ := HomogeneousOrder.exists_order hc.exists_point
  obtain ⟨f, hf, he⟩ := HomogeneousOrder.exists_line hs
  exact ⟨f.toHomeomorphOfContinuousOpen hf
    (isOpenMap_of_homogeneous_bijective f hf f.bijective he)⟩

/-- A connected Polish countable dense homogeneous space is strongly 2-homogeneous. -/
theorem PolishSpaces.connected_polish_cdh_stronglyTwoHomogeneous
    [IsCompletelyMetrizableSpace X] [SeparableSpace X] [PreconnectedSpace X]
    [CountableDenseHomogeneousSpace X] : StronglyTwoHomogeneousSpace X := by
  by_cases h : CutPointSpace X
  · have : HasCutPoint X := CutPointSpace.hasCutPoint
    have : HomogeneousSpace X := SeparableCdhOrbits.homogeneousSpace
    obtain ⟨e⟩ := Characterisations.homogeneous_polish_cutPoint
      (X := X) ⟨inferInstance, inferInstance⟩
    exact (Homeomorph.stronglyTwoHomogeneousSpace_iff e).mpr HomeoGroups.real_stronglyTwoHomogeneous
  exact PolishSpaces.connected_separable_cdh_stronglyTwoHomogeneous h

end TopologyByExample
