/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.RealJuliaStripBase
public import TopologyByExample.Theorems.CylinderFixedPoints
import TopologyByExample.Theorems.SparseTwin007
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Topology.Algebra.Module.LocallyConvex

/-!
# Topology of the real Julia graph at the interval parameter

The strip is contractible, has the fixed point property, and
has connected neighbourhood bases exactly along its interval
edge. The locus of such points has empty interior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.RealJuliaStrip

variable {L : ℝ}

/-- Each strip is compact as an image of the product cylinder. -/
theorem compactSpace (hL : 0 < L) : CompactSpace (realJuliaStrip L) :=
  (surjective_coordinates hL).compactSpace (continuous_coordinates hL)

/-- Sliding to the interval makes the entire strip contractible. -/
theorem contractibleSpace (hL : 0 < L) : ContractibleSpace (realJuliaStrip L) := by
  rw [(isMappingCylinder hL).contractibleSpace_iff, ← (baseHomeomorph hL).contractibleSpace_iff]
  exact (convex_Icc _ _).contractibleSpace ⟨0, by norm_num⟩

/-- All the strips have the fixed point property. -/
theorem fixedPointProperty (hL : 0 < L) : FixedPointProperty (realJuliaStrip L) := by
  rw [(isMappingCylinder hL).fixedPointProperty_iff,
    ← Homeomorph.fixedPointProperty_iff (baseHomeomorph hL)]
  refine ⟨fun f hf ↦ ?_⟩
  let a : Icc (-2 : ℝ) 2 := ⟨-2, by norm_num⟩
  let b : Icc (-2 : ℝ) 2 := ⟨2, by norm_num⟩
  have : PreconnectedSpace (Icc (-2 : ℝ) 2) := Subtype.preconnectedSpace isPreconnected_Icc
  exact intermediate_value_univ₂ (a := b) (b := a) hf continuous_id
    (f b).property.2 (f a).property.1

/-- The interval edge is locally connected in its subspace topology. -/
theorem locallyConnectedSpace_base (hL : 0 < L) :
    LocallyConnectedSpace (cylinderBase (coordinates hL)) := by
  have : LocallyPathConnectedSpace (Icc (-2 : ℝ) 2) :=
    (convex_Icc _ _).locallyPathConnectedSpace
  exact (baseHomeomorph hL).symm.isOpenEmbedding.locallyConnectedSpace

/-- A point has a connected neighbourhood basis exactly at the
parameter minus two. -/
theorem hasConnectedBasisAt_iff (hL : 0 < L) (p : realJuliaStrip L) :
    HasConnectedBasisAt p ↔ p.val.1 = -2 := by
  have : PerfectSpace (ℕ → Bool) := perfectSpace_pi_of_infinite
  have := locallyConnectedSpace_base hL
  exact ((isMappingCylinder hL).hasConnectedBasisAt_iff p).trans (mem_cylinderBase hL p)

/-- No nonempty open part of the strip is locally connected. -/
theorem openLocallyConnectedLocus_eq_empty (hL : 0 < L) :
    openLocallyConnectedLocus (realJuliaStrip L) = ∅ := by
  have he : {p : realJuliaStrip L | HasConnectedBasisAt p} = cylinderBase (coordinates hL) :=
    Set.ext fun p ↦ (hasConnectedBasisAt_iff hL p).trans (mem_cylinderBase hL p).symm
  rw [openLocallyConnectedLocus, he, (isMappingCylinder hL).interior_cylinderBase]

end TopologyByExample.RealJuliaStrip
