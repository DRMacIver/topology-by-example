/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle045
public import TopologyByExample.Theorems.EuclideanCharts
public import Mathlib.Analysis.Normed.Module.FiniteDimension
import all TopologyByExample.Theorems.EuclideanCharts

/-!
# Subspaces of finite-dimensional normed spaces

Real coordinates yield Euclidean embeddings of arbitrary
subspaces and manifold charts on all open subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

/-- Subspaces of finite-dimensional real normed spaces embed in
Euclidean space. -/
theorem EuclideanEmbeddable.subspace_of_finiteDimensional {S : Set E} :
    EuclideanEmbeddable S :=
  ⟨Fin (Module.finrank ℝ E), inferInstance, _,
    (Module.finBasis ℝ E).equivFunL.toHomeomorph.isEmbedding.comp IsEmbedding.subtypeVal⟩

/-- An open subspace of a finite-dimensional real normed space is
a manifold without boundary. -/
theorem LocalModels.manifold_of_isOpen_normed {S : Set E} (ho : IsOpen S) :
    LocalModels.Manifold false S := by
  let e := (Module.finBasis ℝ E).equivFunL.toHomeomorph
  have := e.isEmbedding.secondCountableTopology
  exact manifold_of_isOpenEmbedding ho.isOpenEmbedding_subtypeVal
    (manifold ⟨Module.finrank ℝ E, fun x ↦ (self x).change e⟩)

end TopologyByExample
