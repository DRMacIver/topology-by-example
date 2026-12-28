/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JoinedGolomb
public import TopologyByExample.Spaces.ColumnLimit
public import TopologyByExample.Spaces.RefinedLimitLevel
public import TopologyByExample.Spaces.BernsteinDouble
public import TopologyByExample.Spaces.SparseTwin018
public import TopologyByExample.Spaces.RealProjectivePlane
import TopologyByExample.Theorems.Subspaces.Traces
import TopologyByExample.Theorems.RegularDiagonalCriteria
import TopologyByExample.Theorems.RegularDiagonalSums
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import Mathlib.Tactic.TypeStar

/-!
# Counterexamples in one superconnected space of countable closed pseudocharacter

An odd layer of the joined Golomb spaces contains a disjoint sum.
Its summands supply obstructions to various countability properties.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.JoinedGolomb

open ArithProgSpace GolombSpace

/-- These five spaces label the Golomb sheets. -/
abbrev Labels :=
  (ColumnLimit.Space ⊕ RefinedLimitLevel.Space ⊕ BernsteinDouble.Space) ⊕
    HawaiianEarring ⊕ RealProjectivePlane

/-- The Golomb space with five kinds of labels. -/
abbrev Example := Space Labels

/-- The odd layers have countable closed pseudocharacter. -/
theorem labels_closedPseudocharacter : CountableClosedPseudocharacter Labels := by
  have := ColumnLimit.submetrizable
  have := RefinedLimitLevel.submetrizable
  have := BernsteinDouble.t2Space
  have := BernsteinDouble.secondCountableTopology
  have := RealProjectivePlane.metrizableSpace
  refine CountableClosedPseudocharacter.sum_iff.mpr ⟨?_, ?_⟩
  · refine CountableClosedPseudocharacter.sum_iff.mpr
      ⟨RegularGDeltaDiagonal.of_submetrizable.closedPoints, ?_⟩
    exact CountableClosedPseudocharacter.sum_iff.mpr
      ⟨RegularGDeltaDiagonal.of_submetrizable.closedPoints,
        CountableClosedPseudocharacter.of_firstCountable⟩
  exact CountableClosedPseudocharacter.sum_iff.mpr
    ⟨CountableClosedPseudocharacter.of_firstCountable,
      CountableClosedPseudocharacter.of_firstCountable⟩

/-- Countably many closed neighbourhoods isolate each point. -/
theorem example_closedPseudocharacter : CountableClosedPseudocharacter Example :=
  closedPseudocharacter labels_closedPseudocharacter

/-- The layer over one is a closed copy of the label space. -/
theorem closedEmbedding_labels : IsClosedEmbedding (layer one : Labels → Example) :=
  closedEmbedding

private theorem closedEmbedding_column :
    IsClosedEmbedding (fun x : ColumnLimit.Space ↦
      (layer one (Sum.inl (Sum.inl x)) : Example)) :=
  closedEmbedding_labels.comp (IsClosedEmbedding.inl.comp IsClosedEmbedding.inl)

private theorem closedEmbedding_refined :
    IsClosedEmbedding (fun x : RefinedLimitLevel.Space ↦
      (layer one (Sum.inl (Sum.inr (Sum.inl x))) : Example)) :=
  closedEmbedding_labels.comp
    (IsClosedEmbedding.inl.comp (IsClosedEmbedding.inr.comp IsClosedEmbedding.inl))

private theorem closedEmbedding_double :
    IsClosedEmbedding (fun x : BernsteinDouble.Space ↦
      (layer one (Sum.inl (Sum.inr (Sum.inr x))) : Example)) :=
  closedEmbedding_labels.comp
    (IsClosedEmbedding.inl.comp (IsClosedEmbedding.inr.comp IsClosedEmbedding.inr))

/-- The Bernstein double is an obstruction to a small diagonal. -/
theorem not_smallDiagonal : ¬ SmallDiagonal Example :=
  fun h ↦ BernsteinDouble.not_smallDiagonal
    (SmallDiagonal.of_injective closedEmbedding_double.continuous
      closedEmbedding_double.injective h)

/-- Countable tightness fails on the Cantor column limit. -/
theorem not_countablyTight : ¬ CountablyTightSpace Example :=
  fun _ ↦ ColumnLimit.not_countablyTight
    (CompactHausdorff.countablyTight_of_isEmbedding closedEmbedding_column.isEmbedding)

/-- Countable metacompactness fails on a closed summand of the layer. -/
theorem not_countablyMetacompact : ¬ CountablyMetacompactSpace Example :=
  fun _ ↦ ColumnLimit.not_countablyMetacompact closedEmbedding_column.countablyMetacompactSpace

/-- Countable π-character would pass first to the space of labels and then to
the open summand carrying the Cantor column limit. -/
theorem not_countablePiCharacter : ¬ CountablePiCharacter Example := by
  intro h
  have : CountablePiCharacter Labels := piCharacter
  exact ColumnLimit.not_countablePiCharacter
    (Subspaces.piCharacter_open (X := Labels) (IsOpenEmbedding.inl.comp IsOpenEmbedding.inl))

/-- The refined limit level already fails α₄. -/
theorem not_alphaFour : ¬ Alpha.Space .four Example :=
  fun _ ↦ RefinedLimitLevel.not_alphaFour (Alpha.of_embedding closedEmbedding_refined.isEmbedding)

/-- A closed subspace fails the D-space property. -/
theorem not_dSpace : ¬ VanDouwenDSpace Example :=
  fun h ↦ RefinedLimitLevel.not_dSpace (h.of_closedEmbedding closedEmbedding_refined)

end TopologyByExample.JoinedGolomb
