/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedDEF
public import TopologyByExample.Theorems.PolishSpacesAtlasV3

/-!
# TBE-OP-5604: the Erdős norm-graph extension is countable-dimensional

We prove `FrontierMined.PartialMatchErdosNormExtensionHasCountableDimensional`. The space is the
norm graph of dyadic complete Erdős space with one extra point adjoined. Removing the extra point
leaves a copy of dyadic complete Erdős space, which has small inductive dimension at most `1`, so
it is the union of two zero-dimensional subspaces; adjoining one point to a separable metric space
of this kind again gives a union of two zero-dimensional subspaces. Hence the space has covering
dimension at most `1`, and a second-countable regular space of covering dimension at most `1` is
countable-dimensional. A short argument from the library's dimension theory; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5604

open TopologyByExample TopologyByExample.OpenProblems Set Topology TopologicalSpace
open ErdosNormExtension

/-- TBE-OP-5604 holds: the Erdős norm-graph extension is countable-dimensional. -/
theorem proved : FrontierMined.PartialMatchErdosNormExtensionHasCountableDimensional := by
  unfold FrontierMined.PartialMatchErdosNormExtensionHasCountableDimensional
  have hemb : IsEmbedding ofErdos := by
    exact isEmbedding_embed.codRestrict carrier (fun x ↦ Or.inl ⟨x, rfl⟩)
  have hE : HasSmallInductiveDimensionLE CompleteErdosSpace 1 :=
    CompleteErdosSpace.isometry_inclusion.isEmbedding.isInducing.hasSmallInductiveDimensionLT
      ErdosSpace.smallInductiveDimensionLE_one
  let Y := {z : ErdosNormExtension // z ≠ point}
  have hmem : ∀ z : Y, z.val ∈ range ofErdos := fun z ↦
    (eq_point_or_mem_range z.val).resolve_left z.property
  let g : Y → range ofErdos := fun z ↦ ⟨z.val, hmem z⟩
  have hg : IsInducing g :=
    (IsInducing.of_comp_iff IsInducing.subtypeVal).mp
      (IsInducing.subtypeVal (t := {z | z ≠ point}))
  have hY : HasSmallInductiveDimensionLE Y 1 :=
    (hemb.toHomeomorph.symm.isInducing.comp hg).hasSmallInductiveDimensionLE hE
  let _ := metrizableSpaceMetric ErdosNormExtension
  obtain ⟨T₁, T₂, hcov, h1, h2⟩ :=
    PolishSpaces.exists_two_zeroDimensional_cover_insert_point point
      (PolishSpaces.exists_two_zeroDimensional_cover_of_ind_le_one (X := Y))
  have := PolishSpaces.dimAtMostOne_of_union_two_zeroDimensional T₁ T₂ hcov
  exact PolishSpaces.dimAtMostOne_secondCountable_regular_countableDimensional

end TopologyByExample.OpenProblems.Solutions.TbeOp5604
