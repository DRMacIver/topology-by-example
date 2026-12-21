/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.OpenProblems.Resolved.FrontierMinedPolish
import TopologyByExample.Theorems.Consolidated.CompleteErdos
import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesZeroDimChar

/-!
# Countable dense homogeneity in dimension one

The disjoint sum of complete Erdős space and Baire space inherits countable dense
homogeneity from its summands. The existence of a clopen neighbourhood basis
distinguishes points in the two summands.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.ErdosBaireSum

open PolishSpaces Solutions

/-- The disjoint sum suggested in TBE-OP-11626 has the required properties. -/
public theorem op11626 : FrontierMined.PolishObstructionRowMUA11626 := by
  have : CountableDenseHomogeneousSpace CompleteErdos :=
    (Homeomorph.countableDenseHomogeneousSpace_iff ErdosCoding.homeomorph).mpr
      BooleanErdosModel.countableDenseHomogeneousSpace
  have : CountableDenseHomogeneousSpace (ℕ → ℕ) := baireSpace_countableDenseHomogeneous
  exact ⟨CompleteErdos ⊕ (ℕ → ℕ), inferInstance, inferInstance, inferInstance, inferInstance,
    fun h ↦ CompleteErdos.not_zeroDimensionalSpace (zeroDimensionalSpace_sum_iff.mp h).1,
    sum_nowhereLocallyCompact_iff.mpr ⟨completeErdos_nowhereLocallyCompact,
      piNat_nowhereLocallyCompact (not_compactSpace_iff.mpr inferInstance)⟩,
    fun _ ↦ CompleteErdos.not_zeroDimensionalSpace
      (SumSweep.zeroDimensional_of_homogeneous_sum (Y := ℕ → ℕ)),
    sum_countableDenseHomogeneous, sum_dimAtMostOne_iff.mpr
      ⟨completeErdos_dimAtMostOne, zeroDimensional_lindelof_dimAtMostOne⟩⟩

end TopologyByExample.OpenProblems.Resolved.ErdosBaireSum
