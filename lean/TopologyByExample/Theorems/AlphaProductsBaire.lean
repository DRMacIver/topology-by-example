/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.Subspaces.Dense
public import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# Baire powers of spaces with dense isolated points

This applies to the countable power of a matrix space with incompatible
diagonals, even though its square already fails sequentiality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.DenseIsolatedPoints

/-- Countable powers contain a dense completely metrizable subspace. -/
theorem baire_power {X : Type*} [TopologicalSpace X] {I : Type*} [Countable I]
    (h : DenseIsolatedPoints X) : BaireSpace (I → X) := by
  let D := {x : X | IsOpen ({x} : Set X)}
  have : DiscreteTopology D := discreteTopology_iff_isOpen_singleton.mpr fun x ↦ by
    rw [← preimage_image_eq {x} Subtype.val_injective, image_singleton]
    exact (show IsOpen ({x.val} : Set X) from x.property).preimage continuous_subtypeVal
  let f (_ : I) (x : D) : X := x
  refine Subspaces.baire_of_dense (IsEmbedding.piMap (f := f) fun _ ↦ IsEmbedding.subtypeVal)
    (DenseRange.piMap fun _ ↦ ?_)
  change Dense ((range Subtype.val) : Set X)
  rw [Subtype.range_val]
  exact h

end TopologyByExample.DenseIsolatedPoints
