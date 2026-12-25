/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# The two forms of the covering dimension bound

The catalogue bounds covering dimension by open refinements, the library by open shrinkings.
The two bounds are equivalent. We also record the transfer of the catalogue's bound to closed
subspaces and the lower bound for the square.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.DimBasic

universe u v

/-- The catalogue's covering dimension bound agrees with the library's. -/
theorem coveringDimLe_iff {X : Type u} [TopologicalSpace X] {n : ℕ} :
    OpenProblems.CoveringDimLe n X ↔ TopologyByExample.CoveringDimLe X n := by
  classical
  constructor
  · intro h m U hU hc
    obtain ⟨k, V, hV, hVc, ho⟩ := h m U hU hc
    choose hVo f hf using hV
    refine ⟨fun i ↦ ⋃ j, ⋃ _ : f j = i, V j, fun i ↦ ?_, fun i ↦ ?_, ?_, fun x ↦ ?_⟩
    · exact isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ hVo j
    · refine iUnion_subset fun j ↦ iUnion_subset fun hj ↦ ?_
      exact hj ▸ hf j
    · refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨j, hj⟩ := mem_iUnion.1 (hVc ▸ mem_univ x)
      exact mem_iUnion.2 ⟨f j, mem_iUnion.2 ⟨j, mem_iUnion.2 ⟨rfl, hj⟩⟩⟩
    · refine le_trans ?_ (ho x)
      refine le_trans (ncard_le_ncard (t := f '' {j | x ∈ V j}) ?_ (toFinite _))
        (ncard_image_le (toFinite _))
      intro i hi
      obtain ⟨j, hj⟩ := mem_iUnion.1 hi
      obtain ⟨hji, hx⟩ := mem_iUnion.1 hj
      exact ⟨j, hx, hji⟩
  · intro h m U hU hc
    obtain ⟨V, hV, hVU, hVc, ho⟩ := h m U hU hc
    exact ⟨m, V, fun j ↦ ⟨hV j, j, hVU j⟩, hVc, ho⟩

/-- The covering dimension bound passes to closed embedded subspaces. -/
theorem coveringDimLe_of_isClosedEmbedding {X : Type u} {Y : Type v} [TopologicalSpace X]
    [TopologicalSpace Y] {n : ℕ} {f : Y → X} (hf : IsClosedEmbedding f)
    (h : OpenProblems.CoveringDimLe n X) : OpenProblems.CoveringDimLe n Y :=
  coveringDimLe_iff.2 (PolishSpaces.coveringDimLe_of_isClosedEmbedding hf (coveringDimLe_iff.1 h))

/-- A Hausdorff space into which the square `[0, 1]²` injects continuously has covering
dimension at least two. -/
theorem not_coveringDimLe_one_of_square {X : Type u} [TopologicalSpace X] [T2Space X]
    {f : (Fin 2 → unitInterval) → X} (hc : Continuous f) (hi : Function.Injective f) :
    ¬ OpenProblems.CoveringDimLe 1 X := fun h ↦
  PolishSpaces.not_coveringDimLe_fin_unitInterval 1
    (coveringDimLe_iff.1 (coveringDimLe_of_isClosedEmbedding (hc.isClosedEmbedding hi) h))

end TopologyByExample.OpenProblems.Resolved.DimBasic
