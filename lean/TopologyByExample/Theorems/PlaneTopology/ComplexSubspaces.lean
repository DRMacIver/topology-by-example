/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle045
public import TopologyByExample.Theorems.EuclideanCharts
public import Mathlib.Analysis.Complex.Basic

/-!
# Complex subspaces as real spaces

The real and imaginary projections give Euclidean embeddings of
arbitrary subspaces. Open subspaces are two-dimensional manifolds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- The complex plane is Euclidean in real coordinates. -/
theorem EuclideanEmbeddable.complex : EuclideanEmbeddable ℂ :=
  of_embedding Complex.equivRealProdCLM.toHomeomorph.isEmbedding (prod real real)

/-- Any subspace of the complex plane embeds in Euclidean space. -/
theorem EuclideanEmbeddable.complex_subspace {K : Set ℂ} : EuclideanEmbeddable K :=
  of_embedding IsEmbedding.subtypeVal complex

/-- Open regions of the complex plane are manifolds without boundary,
whether or not they are connected. -/
theorem LocalModels.manifold_of_isOpen_complex {D : Set ℂ} (ho : IsOpen D) :
    LocalModels.Manifold false D :=
  manifold_of_isOpenEmbedding ho.isOpenEmbedding_subtypeVal
    ((manifold_iff Complex.equivRealProdCLM.toHomeomorph).mpr (manifold plane))

end TopologyByExample
