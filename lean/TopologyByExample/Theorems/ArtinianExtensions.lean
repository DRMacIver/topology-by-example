/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianConstructions
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Spaces.LeafBundle013
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Artinian spaces under finite extensions

In each case the space is the union of a copy of the original space and
the image of a finite discrete space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ArtinianSpace

variable {X : Type*} [TopologicalSpace X]

/-- An open extension preserves and reflects the Artinian property. -/
theorem openExtension_iff : ArtinianSpace (OpenExtension X) ↔ ArtinianSpace X :=
  add_point_iff OpenExtension.isEmbedding_some.isInducing OpenExtension.point
    (OpenExtension.rec (Or.inl rfl) fun x ↦ Or.inr (mem_range_self x))

/-- A closed extension preserves and reflects the Artinian property. -/
theorem closedExtension_iff : ArtinianSpace (ClosedExtension X) ↔ ArtinianSpace X :=
  add_point_iff ClosedExtension.isEmbedding_some.isInducing ClosedExtension.point
    (ClosedExtension.rec (Or.inl rfl) fun x ↦ Or.inr (mem_range_self x))

/-- The one-point compactification preserves and reflects the Artinian property. -/
theorem onePoint_iff : ArtinianSpace (OnePoint X) ↔ ArtinianSpace X :=
  add_point_iff OnePoint.isOpenEmbedding_coe.isInducing OnePoint.infty
    (OnePoint.rec (Or.inl rfl) fun x ↦ Or.inr (mem_range_self x))

/-- Adding two poles preserves and reflects the Artinian property. -/
theorem twoPoleExtension_iff : ArtinianSpace (TwoPoleExtension X) ↔ ArtinianSpace X := by
  refine ⟨fun _ ↦ of_isInducing TwoPoleExtension.openEmbedding.isInducing, fun _ ↦ ?_⟩
  have : ArtinianSpace Bool := iff_wellQuasiOrdered.mpr (Finite.wellQuasiOrdered _)
  refine of_cover TwoPoleExtension.openEmbedding.continuous
    (continuous_of_discreteTopology (f := TwoPoleExtension.pole)) ?_
  rintro (x | b)
  · exact Or.inl (mem_range_self _)
  exact Or.inr (mem_range_self _)

end TopologyByExample.ArtinianSpace
