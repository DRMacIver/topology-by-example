/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCover
import TopologyByExample.Theorems.PairAffine
import TopologyByExample.Theorems.PairChart
import TopologyByExample.Theorems.PairLocal
import Mathlib.Topology.Homotopy.Lifting

/-!
# Sections of the ordered pair covering over countable sets

The saturation of a closed set of ordered pairs is the union of the set
and its swapped copy. Each countable set of unordered pairs lies in an
open contractible chart, where the inclusion lifts with any prescribed
ordering at one point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.HilbertPairs

/-- The two possible orderings give a countable fibre. -/
theorem project_countable (x : Space) : (project ⁻¹' {x}).Countable := by
  obtain ⟨p, rfl⟩ := quotient_covering.surjective x
  exact ((countable_singleton (opposite p)).insert p).mono fun _ h ↦ project_eq_iff.mp h

/-- The image of a closed set of ordered pairs is closed. -/
theorem project_closed : IsClosedMap project := by
  intro A hA
  have he : project ⁻¹' (project '' A) = A ∪ opposite ⁻¹' A := by
    ext p
    constructor
    · rintro ⟨q, hq, he⟩
      rcases project_eq_iff.mp he with rfl | rfl
      · exact .inl hq
      · exact .inr hq
    · rintro (hp | hp)
      · exact mem_image_of_mem _ hp
      · exact ⟨opposite p, hp, project_eq_iff.mpr (.inr rfl)⟩
  rw [← quotient_covering.isClosed_preimage, he]
  exact hA.union (hA.preimage continuous_opposite)

/-- A countable collection of pairs admits a section on an open neighbourhood
which also takes a prescribed value in one designated fibre. -/
theorem project_sections (e : Total) :
    ∀ D : Set Space, D.Countable → ∃ T : Set Space, IsOpen T ∧ D ⊆ T ∧
      ∃ ho : project e ∈ T, ∃ s : C(T, Total), s ⟨project e, ho⟩ = e ∧
        ∀ t, project (s t) = t.val := by
  intro D hc
  obtain ⟨f, ha, hs⟩ := exists_affine _ (hc.insert (project e))
  obtain ⟨T, hT, hsub, hcon⟩ :=
    chart_of_affine _ (insert_nonempty _ _) f ha hs
  have : LocallyPathConnectedSpace Space := LocalHomotopy.local_of_one
    (LocalHomotopy.one_of_simple (LocalHomotopy.simple_of_local localContractible))
  have : LocallyPathConnectedSpace T := hT.locallyPathConnectedSpace
  have ho : project e ∈ T := hsub (mem_insert _ _)
  let j : C(T, Space) := ⟨Subtype.val, continuous_subtypeVal⟩
  obtain ⟨s, ⟨he, hsec⟩, _⟩ := quotient_covering.isCoveringMap.existsUnique_continuousMap_lifts
    j ⟨project e, ho⟩ e rfl
  exact ⟨T, hT, (subset_insert _ _).trans hsub, ho, s, he, fun t ↦ congrFun hsec t⟩

end TopologyByExample.HilbertPairs
