/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
import TopologyByExample.Operators.GapTransfers
import TopologyByExample.Operators.Product
import TopologyByExample.Spaces.CocountableCopies
import TopologyByExample.Spaces.HigmanRealization
import TopologyByExample.Spaces.RealUpperFaces
import TopologyByExample.Spaces.TinyBundle004
import TopologyByExample.Spaces.WideBranchTree
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.FewerThanContinuum
import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.LeafBundle018
import TopologyByExample.Theorems.LiphamSigmaCompact
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.ProductPaths
import TopologyByExample.Theorems.SparseTwin014
import TopologyByExample.Theorems.TinyBundle009
import TopologyByExample.Theorems.TinyBundle017
import TopologyByExample.Theorems.TinyBundle039
import TopologyByExample.Theorems.TriageBatch7Theorems

/-!
# Products and cocountable copies witnessing four existence statements

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ProductAndCopyWitnesses

open FrontierMined

/-- TBE-OP-9971. The indiscrete factor raises the size to the continuum while the
branch tree forces the weight to be larger. -/
theorem noetherianTree : Curated100Frontier9971 := by
  refine ⟨WideBranchTree.Space × WithTopology ℝ ⊤, inferInstance, ?_,
    noetherianSpace_prod_iff.mpr ⟨WideBranchTree.noetherian, indiscrete_noetherianSpace⟩,
    fun h ↦ WideBranchTree.not_weight (CompactHausdorff.weightAtMostContinuum_prod_iff.mp h).1⟩
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id,
    Cardinal.mk_congr (WithTopology.equiv ℝ ⊤), Cardinal.mk_real]
  exact Cardinal.mul_eq_right Cardinal.aleph0_le_continuum WideBranchTree.cardinality
    (Cardinal.mk_ne_zero _)

/-- TBE-OP-11394. A real coordinate supplies injective paths, and the singleton
faces at height zero form an uncountable closed discrete subspace. -/
theorem upperFaces : RankedTriple0600 := by
  have := UpperSetFinsetReal.alexandrovDiscrete
  have := UpperSetFinsetReal.contractibleSpace
  have : HasClosedPoint ℝ := hasClosedPoint_of_t1Space
  have : InjectivelyPathConnectedSpace ℝ := injectivelyPathConnectedSpace_of_real_vector_space
  exact ⟨UpperSetFinsetReal.Space × ℝ, inferInstance, coreCompactSpace_of_locallyCompactSpace,
    not_countableExtent_of_exists_closed_discrete_continuum_le
      (GapTransfers.closedDiscreteContinuum_prod_left UpperSetFinsetReal.closedDiscreteContinuum),
    ProductPaths.injective⟩

/-- TBE-OP-11401. The infinite torsion-free Higman group prevents semilocal
simple connectivity of the cocountable copies, while first homology still vanishes. -/
theorem higmanCopies : RankedTriple0620 :=
  ⟨CocountableCopies HigmanRealization.Space, inferInstance,
    fun h ↦ HigmanRealization.infinite (CocountableCopies.semi_iff.mp h).1,
    CocountableCopies.torsionFreeFundamental_iff.mpr HigmanRealization.torsionFree,
    CocountableCopies.trivialFirst_iff.mpr HigmanRealization.trivialFirst⟩

/-- TBE-OP-11542. The double arrow times the rationals is strongly two-homogeneous.
Its uncountability obstructs CDH and its nonmetrizability excludes a group structure. -/
theorem doubleArrowRationals : HomeomorphismObstructionRowMUA11542 := by
  have : HomogeneousSpace ℚ :=
    ⟨fun x y ↦ ⟨Homeomorph.addRight (y - x), by simp⟩⟩
  have := DoubleArrow.homogeneous
  have : HomogeneousSpace (DoubleArrow × ℚ) := PolishSpaces.prod_homogeneous
  have : TotallySeparatedSpace ℚ := totallySeparatedSpace_of_countable
  have := homogeneous_not_weaklyLocallyCompact_nowhereLocallyCompact
    Rationals.not_weaklyLocallyCompactSpace
  have : NowhereLocallyCompactSpace (DoubleArrow × ℚ) :=
    PolishSpaces.prod_nowhereLocallyCompact_of_right
  refine ⟨DoubleArrow × ℚ, inferInstance, inferInstance, stronglyTwoHomogeneous_of_totallySeparated,
    ?_, ?_, not_preconnectedSpace_of_nontrivial⟩
  · intro h
    have : SigmaCompactSpace ℚ := sigmaCompactSpace_of_countable
    have : Countable (DoubleArrow × ℚ) := LiphamSigmaCompact.countable
    exact DoubleArrow.not_countable (countable_prod_iff.mp this).1
  · intro h
    have : MetrizableSpace (DoubleArrow × ℚ) := firstCountable_t0_admitsGroup_metrizable
    exact DoubleArrow.not_metrizableSpace (metrizableSpace_prod_iff.mp this).1

end TopologyByExample.OpenProblems.Resolved.ProductAndCopyWitnesses
