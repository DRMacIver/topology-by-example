/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EarringTorus.Equiv
public import TopologyByExample.Theorems.CWComplexExclusions
import Mathlib.Analysis.SpecialFunctions.Sigmoid
import TopologyByExample.Spaces.CWManifoldBase
import TopologyByExample.Theorems.CWCompactTheorems
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.LeafBundle025

/-!
# Attaching the earring torus to a compact CW complex

A compact subspace of the product of the complex with Euclidean space embeds
as a closed subspace of a compact CW complex. The homotopy equivalence also
preserves finite generation of the fundamental groups.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Topology TopologicalSpace unitInterval

namespace TopologyByExample.EarringTorus

open CWComplexes

variable {K : Type} [TopologicalSpace K] {x : K} (a : Path x x)
  [CompactSpace K] [hK : CWComplexSpace K]

/-- The pinched earring on a compact complex has finite covering dimension. -/
theorem finiteDimensional : FiniteDimensionalSpace (Space a) := by
  have := hK.t2
  have := CWManifolds.unitInterval_cwComplexSpace
  have : CWComplexSpace (I × I) := prod_cwComplex_of_locallyCompact_left
  have : CWComplexSpace ((I × I) × I × I) := prod_cwComplex_of_locallyCompact_left
  have : CWComplexSpace (I × (I × I) × I × I) := prod_cwComplex_of_locallyCompact_left
  have : CWComplexSpace (K × I × (I × I) × I × I) := prod_cwComplex_of_locallyCompact_left
  have : FiniteDimensionalSpace (K × I × (I × I) × I × I) := cw_compact_finiteDimensional
  have s := isEmbedding_sigmoid
  have d := s.prodMap s
  have e := ((IsEmbedding.id (X := K)).prodMap (s.prodMap (d.prodMap d))).comp
    (IsEmbedding.subtypeVal (p := fun z ↦ z ∈ Set.range (draw a)))
  exact PolishSpaces.finiteDimensionalSpace_of_isClosedEmbedding
    (e.continuous.isClosedEmbedding e.injective)

/-- The ambient product is metrizable. -/
theorem metrizable : MetrizableSpace (Space a) := by
  have : MetrizableSpace K := cw_compact_metrizable
  infer_instance

/-- Local connectedness passes through the quotient parametrisation. -/
theorem locallyConnected : LocallyConnectedSpace (Space a) := by
  have := hK.t2
  have : LocallyPathConnectedSpace K := cw_locallyPathConnected
  have := CWManifolds.unitInterval_cwComplexSpace
  have : LocallyPathConnectedSpace I := cw_locallyPathConnected
  exact (quotient_glue a).isCoinducing.locallyConnectedSpace

/-- The attachment preserves semilocal contractibility of the complex. -/
theorem semiContractible : LocalHomotopy.SemiContractible (Space a) := by
  have := hK.t2
  exact semi a (LocalHomotopy.semi_of_weak
    (LocalHomotopy.weak_of_local Local.localContractible))

/-- Fundamental groups remain finitely generated after attachment. -/
theorem fg : FinitelyGeneratedFundamentalGroupSpace (Space a) := by
  have := hK.t2
  refine ⟨fun y ↦ ?_⟩
  have := cw_compact_finitelyGeneratedFundamentalGroup.out (equiv a y)
  let φ := (homotopyEquivFundamentalGroupMulEquiv (equiv a) y).symm
  exact Group.fg_of_surjective (f := φ.toMonoidHom) φ.surjective

end TopologyByExample.EarringTorus
