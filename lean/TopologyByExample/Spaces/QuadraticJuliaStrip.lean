/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.RealJuliaStripCutLocus
public import TopologyByExample.Theorems.ComplexDynamics.RealJuliaStripPaths
public import TopologyByExample.Theorems.ComplexDynamics.RealJuliaStripDynamics
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.ThinEmbeddings
public import TopologyByExample.Theorems.CylinderDispersion
public import TopologyByExample.Theorems.RealVectorSubspaces
import Mathlib.Analysis.Complex.Basic

/-!
# The real Julia strip over the interval from minus three to minus two

The compact planar graph is contractible but fails local
connectedness away from its last fibre. We also distinguish the
two kinds of points obstructing connectedness and path connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample

/-- The real graph of bounded orbits over the interval from
minus three to minus two. -/
abbrev QuadraticJuliaStrip := ↥(realJuliaStrip 1)

namespace QuadraticJuliaStrip

/-- The point at height zero with dynamical coordinate zero. -/
noncomputable def centre : QuadraticJuliaStrip :=
  ⟨(-2, 0), (RealJuliaStrip.mem_at_neg_two one_pos _).mpr (by norm_num)⟩

/-- The strip contains its centre. -/
theorem nonempty : Nonempty QuadraticJuliaStrip := ⟨centre⟩

/-- The quotient presentation gives compactness. -/
theorem compactSpace : CompactSpace QuadraticJuliaStrip :=
  RealJuliaStrip.compactSpace one_pos

/-- Sliding the labels to the base contracts the strip up to its
contractible interval edge. -/
theorem contractibleSpace : ContractibleSpace QuadraticJuliaStrip :=
  RealJuliaStrip.contractibleSpace one_pos

/-- Every continuous self-map has a fixed point. -/
theorem fixedPointProperty : FixedPointProperty QuadraticJuliaStrip :=
  RealJuliaStrip.fixedPointProperty one_pos

/-- No point at the Cantor end has a connected neighbourhood basis. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace QuadraticJuliaStrip := by
  let p := RealJuliaStrip.coordinates one_pos (1, fun _ ↦ false)
  intro h
  have e := (RealJuliaStrip.hasConnectedBasisAt_iff one_pos p).mp
    (locallyConnectedSpace_iff_hasConnectedBasisAt.mp h p)
  change (-2 : ℝ) - 1 * (1 : I).val = -2 at e
  norm_num at e

/-- The strip has a cut point at its centre. -/
theorem hasCutPoint : HasCutPoint QuadraticJuliaStrip := by
  have := contractibleSpace
  exact ⟨⟨centre, (RealJuliaStrip.not_isPreconnected_compl_iff one_pos _).mpr
    ⟨0, Complex.ofReal_zero⟩⟩⟩

/-- Deleting a point of the top edge leaves a path connected space. -/
theorem not_cutPointSpace : ¬CutPointSpace QuadraticJuliaStrip := by
  let p := RealJuliaStrip.coordinates one_pos (1, fun _ ↦ false)
  intro h
  apply h.cut p
  apply IsConnected.isPreconnected
  apply IsPathConnected.isConnected
  rw [RealJuliaStrip.isPathConnected_compl_iff one_pos]
  change (-2 : ℝ) - 1 * (1 : I).val = -2 - 1
  simp

/-- A continuous Euclidean embedding is supplied by the two real
coordinates. -/
theorem euclideanEmbeddable : EuclideanEmbeddable QuadraticJuliaStrip :=
  EuclideanEmbeddable.subspace_of_finiteDimensional

/-- An empty open locally connected locus forces the plane
embedding to have empty interior. -/
theorem dimAtMostOneSpace : DimAtMostOneSpace QuadraticJuliaStrip := by
  have := compactSpace
  exact dimAtMostOneSpace_of_embedding_of_empty_connected_locus
    (Complex.equivRealProdCLM.toHomeomorph.symm.isEmbedding.comp IsEmbedding.subtypeVal)
    (RealJuliaStrip.openLocallyConnectedLocus_eq_empty one_pos)

/-- The uncountable system of disjoint subintervals rules out
every countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet QuadraticJuliaStrip :=
  (RealJuliaStrip.isMappingCylinder one_pos).not_hasCountableDispersionSet_cube

end QuadraticJuliaStrip

end TopologyByExample
