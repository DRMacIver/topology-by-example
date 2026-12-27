/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformPaths.Geometry
public import TopologyByExample.Spaces.UniformPaths.Family

/-!
# A compact covering family

Follow a spoke backwards from the common endpoint, then follow any one of
the turns starting at its vertex. The preceding compact-family argument applies
to this two-piece family even though the space has no local connectedness assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.UniformPaths

open scoped OnePoint unitInterval

/-- The spiral with its parallel turns and labelled spokes is uniformly pathwise connected. -/
theorem cover : UniformCover X := by
  let f : (Slot × K) × I → X := fun x => spoke x.1.1 (σ x.2)
  let g : (Slot × K) × I → X := fun x => turn x.1.1.val.1 x.1.2 x.2
  have hf : Continuous f :=
    continuous_spoke.comp
      (show Continuous fun x : (Slot × K) × I => (x.1.1, σ x.2) by fun_prop)
  have hg : Continuous g :=
    continuous_turn.comp
      (show Continuous fun x : (Slot × K) × I => ((x.1.1.val.1, x.1.2), x.2) by fun_prop)
  have e : ∀ p, f (p, 1) = g (p, 0) := by simp [f, g, spoke_zero, turn_zero]
  apply uniformCover_of_compact (continuous_glue hf hg e) _ hub
  · intro p
    simp [f, spoke_one]
  intro x
  rcases cases_X x with ⟨i, k, t, rfl⟩ | ⟨p, t, rfl⟩
  · obtain ⟨p, rfl⟩ := slot_surjective i
    obtain ⟨s, hs⟩ := glue_right f g e (p, k) t
    exact ⟨((p, k), s), hs⟩
  · obtain ⟨s, hs⟩ := glue_left f g (p, ∞) (σ t)
    exact ⟨((p, ∞), s), by simpa [f] using hs⟩

instance : PathConnectedSpace X := cover.pathConnectedSpace

end TopologyByExample.UniformPaths
