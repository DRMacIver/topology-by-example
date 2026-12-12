/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Group operations on powers and fixed-point-free translations

Products carry coordinatewise operations. For a single translation to be a homeomorphism
one only needs continuous addition, since the inverse is translation by a fixed element.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

/-- A compatible group structure induces one on every power. -/
theorem admitsTopologicalGroupStructure_power {ι X : Type*} [TopologicalSpace X]
    (h : AdmitsTopologicalGroupStructure X) : AdmitsTopologicalGroupStructure (ι → X) := by
  obtain ⟨g, hg⟩ := h.out
  exact ⟨⟨inferInstance, inferInstance⟩⟩

/-- Boolean cubes carry the coordinatewise group operation. -/
theorem boolPower_admitsTopologicalGroupStructure {ι : Type*} :
    AdmitsTopologicalGroupStructure (ι → Bool) :=
  admitsTopologicalGroupStructure_power PolishSpaces.bool_admitsTopologicalGroupStructure

/-- Powers of the discrete naturals carry compatible group structures. -/
theorem natPower_admitsTopologicalGroupStructure {ι : Type*} :
    AdmitsTopologicalGroupStructure (ι → ℕ) :=
  admitsTopologicalGroupStructure_power PolishSpaces.nat_admitsTopologicalGroupStructure

/-- The Sorgenfrey line admits a fixed-point-free translation. -/
theorem SorgenfreyLine.not_homeomorphismFixedPointProperty :
    ¬ HomeomorphismFixedPointProperty SorgenfreyLine := by
  intro h
  obtain ⟨a, ha⟩ := exists_ne (0 : SorgenfreyLine)
  obtain ⟨x, hx⟩ := h.out (Homeomorph.addLeft a)
  exact ha (add_right_cancel ((show a + x = x from hx).trans (zero_add x).symm))

end TopologyByExample
