/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.VolterraSpaces
import Mathlib.Tactic.TypeStar

/-!
# A nonisolated Gδ point in a uniform cone

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.UniformCone

/-- The apex over a nonempty space witnesses failure of the almost P property. -/
theorem not_almostP {X : Type*} [TopologicalSpace X] [Nonempty X] :
    ¬ AlmostPSpace (UniformCone X) := by
  have h : IsGδ ({apex} : Set (UniformCone X)) := by
    have he : ({apex} : Set (UniformCone X)) = height ⁻¹' {0} := by
      ext z
      cases z with
      | none => exact iff_of_true rfl rfl
      | some p => exact iff_of_false (of_ne_apex p) (ne_of_gt p.2.property.1)
    rw [he]
    exact isClosed_singleton.isGδ.preimage continuous_height
  intro hp
  obtain ⟨z, hz⟩ := hp _ h (singleton_nonempty _)
  have he : z = apex := interior_subset hz
  subst z
  obtain ⟨ε, hε, hs⟩ := ((isOpen_iff _).mp isOpen_interior).2 hz
  let t : ConeHeight := ⟨min (ε / 2) 1, lt_min (half_pos hε) zero_lt_one, min_le_right _ _⟩
  obtain ⟨x⟩ := ‹Nonempty X›
  exact of_ne_apex (x, t) (interior_subset
    (hs (x, t) (lt_of_le_of_lt (min_le_left _ _) (half_lt_self hε))))

end TopologyByExample.UniformCone
