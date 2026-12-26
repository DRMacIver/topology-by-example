/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetitionBoxes

/-!
# Connectedness in orbit repetition spaces

Any neighbourhood sees the entire factor in one coordinate. Conversely
the connected neighbourhoods of a connected factor yield connected boxes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

variable {X : Type*} [TopologicalSpace X]

/-- Some projection maps a given neighbourhood onto the whole factor. -/
theorem exists_image_univ {W : Set (Space X)} {x : Space X} (hw : W ∈ 𝓝 x) :
    ∃ i, project i '' W = univ := by
  obtain ⟨i, hi⟩ := exists_line x hw
  exact ⟨i, eq_univ_of_forall fun a ↦ ⟨_, hi a, project_line x i a⟩⟩

variable [Nonempty (Space X)]

/-- Connectedness is preserved and reflected. -/
theorem connected_iff : PreconnectedSpace (Space X) ↔ PreconnectedSpace X := by
  constructor
  · intro h
    exact preconnectedSpace_iff_univ.mpr ((surjective_project (X := X) 0).range_eq ▸
      isPreconnected_range (continuous_project 0))
  intro h
  rw [preconnectedSpace_iff_univ, ← box_univ]
  exact box_preconnected fun _ ↦ isPreconnected_univ

/-- Local connectedness of the repetition space forces global connectedness
and local connectedness of the factor. Together they suffice. -/
theorem locallyConnected_iff :
    LocallyConnectedSpace (Space X) ↔ PreconnectedSpace X ∧ LocallyConnectedSpace X := by
  constructor
  · intro h
    obtain ⟨x⟩ := ‹Nonempty (Space X)›
    obtain ⟨V, hv, hc, _⟩ :=
      locallyConnectedSpace_iff_connected_subsets.mp h x univ univ_mem
    obtain ⟨i, hi⟩ := exists_image_univ hv
    refine ⟨preconnectedSpace_iff_univ.mpr ?_, locallyConnected_of h⟩
    exact hi ▸ hc.image _ (continuous_project i).continuousOn
  rintro ⟨h, hl⟩
  refine locallyConnectedSpace_iff_connected_subsets.mpr fun x W hw ↦ ?_
  obtain ⟨s, hs, hc, hsw⟩ := exists_box IsPreconnected
    (locallyConnectedSpace_iff_connected_subsets.mp hl) isPreconnected_univ hw
  exact ⟨box s, hs, box_preconnected hc, hsw⟩

end TopologyByExample.OrbitRepetition
