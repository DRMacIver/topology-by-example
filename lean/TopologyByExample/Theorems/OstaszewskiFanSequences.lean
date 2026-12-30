/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OstaszewskiFan
public import TopologyByExample.Theorems.ExtensionTransfers
import TopologyByExample.Theorems.SequentialProduct
import TopologyByExample.Theorems.SparseTwin009

/-!
# Sequence properties of the compact fan

Use the quotient map in one direction and the closed copy on the
outer endpoints and the apex in the other.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OstaszewskiFan

open OnePoint
open scoped unitInterval

variable {X : Type*} [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X]

/-- Passing from the compactified base to the compact fan preserves
and reflects sequentiality. -/
theorem sequential_iff : SequentialSpace (Fan X) ↔ SequentialSpace (OnePoint X) := by
  constructor
  · intro h
    exact PointExtension.sequential_closed endpoints
  · intro h
    have : SequentialSpace (OnePoint X × I) := sequential_prod_locallyCompact_right
    exact quotient_fold.sequentialSpace

/-- The analogous statement for sequential compactness. -/
theorem seqCompact_iff : SeqCompactSpace (Fan X) ↔ SeqCompactSpace (OnePoint X) := by
  constructor
  · intro h
    exact endpoints.seqCompactSpace
  · intro h
    have he := IsSeqCompact.image (continuous_fold (X := X)).seqContinuous
      SeqCompactSpace.isSeqCompact_univ
    rw [image_univ, range_eq_univ.mpr fold_surjective] at he
    exact ⟨he⟩

/-- A radial compact fan has radial compactified base. -/
theorem radial [RadialSpace (Fan X)] : RadialSpace (OnePoint X) :=
  PointExtension.radial endpoints.isEmbedding

end TopologyByExample.OstaszewskiFan
