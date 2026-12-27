/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Connected
public import TopologyByExample.Spaces.CubeBeta.Size
public import TopologyByExample.Theorems.CompactOpenBases
public import TopologyByExample.Theorems.K2Patch
public import TopologyByExample.Theorems.QuasiSoberProduct
public import TopologyByExample.Theorems.QuasiSoberCompactOpenBasis
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.LeafBundle020
public import TopologyByExample.Theorems.BouquetClassical
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.FiniteFactorDimension
public import TopologyByExample.Theorems.NormalDimension
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CollectionwisePairs
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Operators.GapTransfers

/-!
# Covering and dimension properties of the product

The finite factor gives straightforward coherence and Baire transfers.
A compact open basis and quasi-sobriety give compact generation using
the patch topology. The first factor is ultraconnected, so the finite
factor also bounds covering dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function Cardinal

namespace TopologyByExample.CubeBeta

variable {K L : Type} [TopologicalSpace K] (D : Diagram K L)
  {M : Type} [TopologicalSpace M] [Finite M]

theorem marked_lc : LocallyConnectedSpace (OpenExtension (Space D) × M) := by
  have := OpenExtension.locallyConnectedSpace_iff.mpr
    (inferInstance : LocallyConnectedSpace (Space D))
  have : BSpace M := bSpace_of_alexandrovDiscrete
  have : CSpace M := cSpace_of_bSpace
  have : LocallyConnectedSpace M := SatF.locallyConnectedSpace_of_cSpace
  exact inferInstance

theorem marked_baire : BaireSpace (OpenExtension (Space D) × M) := by
  have := OpenExtension.baireSpace_iff.mpr (inferInstance : BaireSpace (Space D))
  exact baireSpace_prod_of_finite_right

omit [Finite M] in
theorem marked_collectionwise (h : ¬HasClosedPoint M) :
    CollectionwiseHausdorffSpace (OpenExtension (Space D) × M) :=
  .of_noClosedPoint (fun he ↦ h (GapTransfers.hasClosedPoint_prod_iff.mp he).2)

theorem marked_cozero [ConnectedSpace M] :
    CozeroComplementedSpace (OpenExtension (Space D) × M) := by
  have : StronglyConnectedSpace M := stronglyConnectedSpace_of_preconnectedSpace_of_countable
  have : BasicallyDisconnectedSpace (OpenExtension (Space D) × M) :=
    stronglyConnected_basicallyDisconnected
  exact basicallyDisconnected_cozeroComplemented

theorem marked_small_dimension : FiniteDimensionalSpace (OpenExtension (Space D) × M) := by
  have : DimAtMostOneSpace (OpenExtension (Space D)) := PolishSpaces.dimAtMostOne_of_ultraconnected
  exact finiteDimensionalSpace_prod_of_finite_right
    PolishSpaces.dimAtMostOne_finiteDimensional inferInstance

variable [Nonempty L] [CompactSpace K]

omit [Nonempty L] in
theorem marked_countable_dimension :
    CountableDimensionalSpace (OpenExtension (Space D) × M) := by
  have := OpenExtension.countableDimensional_iff.mpr (countable_dimensional D)
  have : CountableDimensionalSpace M := countableDimensionalSpace_of_countable
  exact PolishSpaces.prod_countableDimensional

omit [CompactSpace K] in
theorem marked_quasi : QuasiSober (OpenExtension (Space D) × M) := by
  have := OpenExtension.soberSpace_iff.mpr (sober_of_quasiSober (X := Space D))
  have : LocallyFiniteSpace M := LocallyFiniteSpace.of_finite
  have : QuasiSober M := LocallyFiniteSpace.quasiSober
  exact quasiSober_prod

omit [Nonempty L] in
theorem marked_coherent : CoherentSpace (OpenExtension (Space D) × M) := by
  have : WellFilteredSpace (Space D) := SatF.wellFilteredSpace_of_quasiSober
  have : CoherentSpace (Space D) := CoherentSpace.of_prespectral
  exact coherentSpace_prod_of_finite_right

theorem marked_generated : CompactlyGeneratedSpace (OpenExtension (Space D) × M) := by
  have := marked_coherent D (M := M)
  have := marked_quasi D (M := M)
  have : WellFilteredSpace (OpenExtension (Space D) × M) :=
    SatF.wellFilteredSpace_of_quasiSober
  have : CoreCompactSpace (OpenExtension (Space D) × M) :=
    coreCompactSpace_of_locallyCompactSpace
  exact compactlyGenerated_of_coreCompact_wellFiltered_coherent

end TopologyByExample.CubeBeta
