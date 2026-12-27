/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaSupports

/-!
# Lifting dense subsets of projections

For countably many subsets of a Σ-product, choose countably many
points of each whose projections are dense in the projected sets.
All lifts together enlarge the chosen sector by only countably many
coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

variable {A X J : Type*} [TopologicalSpace X] [SecondCountableTopology X] {b : A → X}

/-- A countable enlargement accommodates dense lifts from each given set. -/
theorem lifts [Countable J] (D : J → Set (sigmaSet b)) (C : Set A) (hc : C.Countable) :
    ∃ E : Set A, E.Countable ∧ C ⊆ E ∧
      ∀ j, read C '' D j ⊆ closure (read C '' (D j ∩ sector b E)) := by
  have := hc.to_subtype
  choose U hu hsub hd using fun j ↦ exists_countable_dense_subset (read C '' D j)
  have hl (j : J) (u : U j) : ∃ y ∈ D j, read C y = u.val := hsub j u.property
  choose f hf he using hl
  have hc' (j) : (range (f j)).Countable := by
    have := (hu j).to_subtype
    exact countable_range _
  obtain ⟨E, hE, hs⟩ := countable_support (countable_iUnion hc')
  refine ⟨C ∪ E, hc.union hE, subset_union_left, fun j ↦ (hd j).trans (closure_mono ?_)⟩
  intro u h
  exact ⟨f j ⟨u, h⟩, ⟨hf j _, sector_mono subset_union_right
    (hs (mem_iUnion.mpr ⟨j, mem_range_self _⟩))⟩, he j _⟩

end TopologyByExample.HomogeneousSigma
