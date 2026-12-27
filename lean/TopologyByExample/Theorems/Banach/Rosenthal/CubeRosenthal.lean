/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rosenthal.CantorRosenthal
public import TopologyByExample.Theorems.Banach.Homeomorphisms.CubeAction

/-!
# Rosenthal triviality of the homeomorphism group of the Hilbert cube

A nontrivial strongly continuous representation would be faithful by
topological simplicity. Restricting it to a copy of the function and
homeomorphism group of Cantor space contradicts the forced triviality
of its constant translations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace

namespace TopologyByExample.Banach

open scoped Semidirect

attribute [local instance] homeomorphTopology

open HomeomorphismGroup

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Every strongly continuous isometric linear representation of the
homeomorphism group of the Hilbert cube on a Rosenthal space is trivial. -/
theorem HomeomorphismGroup.trivial_of_rosenthal (π : StrongLinearAction (Cube ≃ₜ Cube) E)
    (hE : IsRosenthal E) (g : Cube ≃ₜ Cube) (v : E) : π.act g v = v := by
  by_contra hne
  have hi := injective_of_nontrivial (π := fun k x ↦ π.act k x) π.one_act
    π.mul_act π.continuous_act hne
  have := CantorColour.polishSpace_motion
  have := CantorColour.isTopologicalGroup_motion
  obtain ⟨f, hf⟩ := exists_isEmbedding_homeomorph_hilbertCube CantorColour.Motion
  apply CantorColour.translate_one_ne
  apply hf.injective
  rw [map_one]
  refine hi (funext fun w ↦ ?_)
  exact (CantorColour.act_const (π.comp f hf.continuous) w hE 1).trans (π.one_act w).symm

end TopologyByExample.Banach
