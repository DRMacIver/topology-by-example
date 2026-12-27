/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakMoreCubes
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Mixed weak powers of path connected groups have infinite dimension

Apply the closed-subspace theorem to each of the finite cubes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

variable {I G : Type} [One G] [TopologicalSpace G] [T2Space G] {L : Set I}
  [Infinite I] [Nontrivial G] [PathConnectedSpace G]

theorem not_finite_dimensional : ¬FiniteDimensionalSpace (Mixed G L) := by
  rintro ⟨n, hn⟩
  obtain ⟨f, hf⟩ := closed_cubes (G := G) (L := L) (n + 1)
  exact PolishSpaces.not_coveringDimLe_fin_unitInterval n
    (PolishSpaces.coveringDimLe_of_isClosedEmbedding hf hn)

theorem not_dimension_one : ¬DimAtMostOneSpace (Mixed G L) :=
  fun h ↦ not_finite_dimensional (G := G) (L := L) ⟨1, h.out⟩

end TopologyByExample.WeakProduct.Switch
