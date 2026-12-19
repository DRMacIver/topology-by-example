/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Theorems.TinyBundle045

/-!
# Euclidean embeddings on finite domains

A Euclidean embedding of the target gives an embedding of the pointwise
function space when the domain is finite, regardless of the domain topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace Y]

/-- A finite power of a subspace of Euclidean space embeds in Euclidean space. -/
theorem EuclideanEmbeddable.finite_power (hx : Finite X) (hy : EuclideanEmbeddable Y) :
    EuclideanEmbeddable (X → Y) := by
  obtain ⟨ι, hi, f, hf⟩ := hy.out
  obtain ⟨n, ⟨e⟩⟩ := Finite.exists_equiv_fin (X × ι)
  let h : (X → ι → ℝ) ≃ₜ (Fin n → ℝ) :=
    _root_.Homeomorph.piCurry.symm.trans (_root_.Homeomorph.piCongrLeft (Y := fun _ ↦ ℝ) e)
  exact ⟨Fin n, inferInstance, _, h.isEmbedding.comp (IsEmbedding.piMap fun _ : X ↦ hf)⟩

/-- A finite domain and a Euclidean target give a Euclidean embedding of the
pointwise function space. -/
theorem PointwiseFunctionSpace.euclideanEmbeddable [TopologicalSpace X]
    (hx : Finite X) (hy : EuclideanEmbeddable Y) :
    EuclideanEmbeddable (PointwiseFunctionSpace X Y) :=
  EuclideanEmbeddable.of_embedding isEmbedding_toFun (.finite_power hx hy)

end TopologyByExample
