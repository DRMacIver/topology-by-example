/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleRay.Coherent
public import TopologyByExample.Spaces.DoubleRay.Covers
public import TopologyByExample.Spaces.DoubleRay.Dimension
public import TopologyByExample.Spaces.DoubleRay.Group
public import TopologyByExample.Spaces.DoubleRay.Homotopy
public import TopologyByExample.Spaces.DoubleRay.Local
public import TopologyByExample.Spaces.DoubleRay.Separation
public import TopologyByExample.Spaces.DoubleRay.Sober
public import TopologyByExample.Spaces.FibreChain.Examples
public import TopologyByExample.Spaces.Sheets.Base
import TopologyByExample.Spaces.Sheets.Covers
import TopologyByExample.Spaces.Sheets.Group
import TopologyByExample.Spaces.Sheets.Limits
import TopologyByExample.Spaces.Sheets.Separation
import TopologyByExample.Theorems.CollectionwisePairs
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Two wings over a hedgehog with labelled sheets

The hedgehog has no compact neighbourhood at the common endpoint of
its spines. Adding labelled sheets and then attaching two wings leaves
this obstruction in a closed subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Cardinal Topology TopologicalSpace Filter

namespace TopologyByExample.DoubleRay

open FibreChain

/-- Two wings and a closed base, each the space of labelled sheets
over the countable metric hedgehog. -/
abbrev Bristles := Space (Link.refl (Sheets.Space hedgehog))

namespace Bristles

/-- The base has cardinality at most the continuum by second countability and T₀. -/
theorem size : #Bristles ≤ 𝔠 := by
  have := Sheets.secondCountable hedgehog
  have := Sheets.t0 hedgehog
  have h : #(Sheets.Space hedgehog) ≤ 𝔠 :=
    CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum
  exact DoubleRay.size h h

/-- A contraction of the hedgehog lifts through both constructions. -/
theorem contractible : ContractibleSpace Bristles := by
  have := (Sheets.equiv hedgehog).contractibleSpace_iff.mpr hedgehog_contracts
  exact DoubleRay.contractible _

/-- Weak local compactness would descend to the closed base and then
through the open projection to the original hedgehog. -/
theorem not_weak : ¬WeaklyLocallyCompactSpace Bristles := by
  intro h
  have := (base_emb (q := Link.refl (Sheets.Space hedgehog))).weaklyLocallyCompactSpace
  exact hedgehog_not_weak (Sheets.weaklyLocallyCompact hedgehog)

/-- The decomposition into zero-dimensional subsets lifts to all three copies. -/
theorem countableDimensional : CountableDimensionalSpace Bristles :=
  DoubleRay.countableDimensional (Sheets.countableDimensional hedgehog)
    (Sheets.countableDimensional hedgehog)

/-- The finite covering dimension bound increases by at most one. -/
theorem finiteDimensional : FiniteDimensionalSpace Bristles :=
  DoubleRay.finiteDimensional (Sheets.finiteDimensional hedgehog)

/-- The homeomorphism group has continuous compact-open operations. -/
theorem compactOpen : CompactOpenHomeoGroup Bristles := by
  have := Sheets.t0 hedgehog
  have := Sheets.compactOpen hedgehog
  exact DoubleRay.compactOpen

/-- Every point has a countable neighbourhood base. -/
theorem firstCountable : FirstCountableTopology Bristles := by
  have := Sheets.secondCountable hedgehog
  exact DoubleRay.firstCountable

/-- Connected open neighbourhoods lift to the bands and wings. -/
theorem locallyConnected : LocallyConnectedSpace Bristles := by
  have := Sheets.locallyConnected hedgehog
  exact DoubleRay.locallyConnected

/-- Intersections of compact saturated sets are compact. -/
theorem coherent : CoherentSpace Bristles := by
  have := Sheets.coherent hedgehog
  exact DoubleRay.coherent

/-- Irreducible closed sets have generic points. -/
theorem quasiSober : QuasiSober Bristles := by
  have := Sheets.quasiSober hedgehog
  exact DoubleRay.quasiSober

/-- Absence of a focal point lets us choose proper regular open sets on each copy. -/
theorem semiregular : SemiregularSpace Bristles := by
  have := Sheets.semiregular hedgehog
  exact DoubleRay.semiregular_refl _ (Sheets.noFocal hedgehog)

/-- Each continuous real function is constant. -/
theorem strong : StronglyConnectedSpace Bristles := DoubleRay.strong _

/-- Both wings lack isolated points. -/
theorem noIsolated : ¬HasIsolatedPoint Bristles :=
  DoubleRay.noIsolated_of_wing _ (Sheets.noIsolated hedgehog)

private theorem sheet_extent :
    ∀ s : Set (Sheets.Space hedgehog), ¬s.Countable → ∃ x, AccPt x (𝓟 s) := by
  have := Sheets.secondCountable hedgehog
  exact countableExtent_iff.mpr fun _ hc hd ↦ hc.isLindelof.countable_of_isDiscrete hd

/-- All closed discrete subsets lie in the second countable base. -/
theorem extent : ∀ s : Set Bristles, ¬s.Countable → ∃ x, AccPt x (𝓟 s) :=
  DoubleRay.extent_iff.mpr sheet_extent

/-- Normality on the base expands its countable closed discrete sets.
The disjoint open sets lift to disjoint bands. -/
theorem collectionwiseHausdorff : CollectionwiseHausdorffSpace Bristles := by
  have := Sheets.normal hedgehog
  have : PseudonormalSpace (Sheets.Space hedgehog) := PseudonormalSpace.of_normal
  exact DoubleRay.collectionwiseHausdorff_of_base _
    (CollectionwiseHausdorffSpace.of_pseudonormal sheet_extent)

/-- Two cover members suffice for a dense union. -/
theorem weaklyLindelof : WeaklyLindelofSpace Bristles := DoubleRay.weaklyLindelof

/-- A point-finite refinement on the base extends by bands and the two caps. -/
theorem metacompact : MetacompactSpace Bristles := by
  have := Sheets.paracompact hedgehog
  exact DoubleRay.metacompact

/-- The Baire property passes from the hedgehog to each open wing. -/
theorem baire : BaireSpace Bristles := by
  have := (Sheets.baire_iff hedgehog).mpr hedgehog_baire
  exact DoubleRay.baire

end Bristles

end TopologyByExample.DoubleRay
