/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DensePrivateLeaves
public import TopologyByExample.Spaces.LuzinHeights
public import TopologyByExample.Theorems.CountableTypeGdelta
public import TopologyByExample.Operators.LindelofPrivate

/-!
# Isolated leaves on joined copies of the real line

A countable dense set in the height quotient supplies the parents of the
isolated points. The resulting connected space is locally compact, first
countable, separable and pseudonormal. Its closed copy of the original
Ψ-space prevents collectionwise Hausdorffness and its height map witnesses
failure of pseudocompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.HeightLeaves

/-- A countable dense set of parents. -/
noncomputable def parents : Set LuzinHeights.Space := range (denseSeq LuzinHeights.Space)

theorem dense_parents : Dense parents := denseRange_denseSeq LuzinHeights.Space

/-- One new isolated point over each member of the dense set. -/
abbrev Space := DensePrivateLeaves.Space parents

theorem denseIsolatedPoints : DenseIsolatedPoints Space :=
  DensePrivateLeaves.denseIsolatedPoints dense_parents

instance : SeparableSpace Space :=
  DensePrivateLeaves.separable (countable_range _) dense_parents

/-- Countable type lifts along the proper projection to the height quotient. -/
theorem countableType : CountableTypeSpace Space := by
  have : CechCompleteSpace LuzinHeights.Space := CechCompleteSpace.of_weaklyLocallyCompact
  exact CountableTypeSpace.of_cechComplete.preimage (PrivateExtension.proper_proj.comp
    (DensePrivateLeaves.closed_carrier parents).isClosedEmbedding_subtypeVal.isProperMap)

theorem not_collectionwiseHausdorff : ¬ CollectionwiseHausdorffSpace Space :=
  DensePrivateLeaves.not_collectionwiseHausdorff _ LuzinHeights.not_collectionwiseHausdorff

theorem not_pseudocompact : ¬ PseudocompactSpace Space :=
  DensePrivateLeaves.not_pseudocompact _ LuzinHeights.not_pseudocompact

end TopologyByExample.HeightLeaves
