/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.LiphamConeSums
import Mathlib.Tactic.TypeStar

/-!
# The cone blow-up with fibre the double arrow square

## Main results

The facts used about the fibre are in `Spaces/LiphamFibres.lean`: for `0 < x < 1` no open set of
the double arrow square containing `((x, 1), (x, 1))` is metrizable
(`DoubleArrow.prod_not_metrizableSpace_of_mem`), and the square is neither second countable nor
perfectly normal.

* `LiphamConeDoubleArrow.DoubleArrowSquareCone`: the cone blow-up of the planar Lipham space with
  fibre the double arrow square, row `111101100011?100000`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace LiphamConeDoubleArrow

open MetricZFC LiphamDoubled LiphamCone LiphamConeSums DoubleArrow

/-- The midpoint of the unit interval. -/
def half : unitInterval := ⟨1 / 2, by norm_num, by norm_num⟩

theorem half_pos : 0 < half := show (0 : ℝ) < 1 / 2 by norm_num

theorem half_lt_one : half < 1 := show (1 / 2 : ℝ) < 1 by norm_num

attribute [local instance] planar_infinite
  LiphamMultiplied.planarPoint_neBot

/-- The cone blow-up of the planar space with fibre the double arrow square. -/
abbrev DoubleArrowSquareCone := ConeBlowUp Planar planarPoint (DoubleArrow × DoubleArrow)

namespace DoubleArrowSquareCone

theorem nontrivial : Nontrivial DoubleArrowSquareCone := inferInstance

theorem t1Space : T1Space DoubleArrowSquareCone := inferInstance

theorem biconnectedSpace : BiconnectedSpace DoubleArrowSquareCone := biconnectedSpace'

theorem not_hasDispersionPoint : ¬HasDispersionPoint DoubleArrowSquareCone :=
  ConeBlowUp.not_hasDispersionPoint planar_isPreconnected_compl_pair

theorem t2Space : T2Space DoubleArrowSquareCone := inferInstance

theorem regularSpace : RegularSpace DoubleArrowSquareCone := inferInstance

theorem completelyRegularSpace : CompletelyRegularSpace DoubleArrowSquareCone := inferInstance

theorem normalSpace : NormalSpace DoubleArrowSquareCone := inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace DoubleArrowSquareCone :=
  ConeBlowUp.not_perfectlyNormalSpace_of_not DoubleArrow.prod_not_perfectlyNormalSpace

theorem firstCountableTopology : FirstCountableTopology DoubleArrowSquareCone :=
  ConeBlowUp.firstCountableTopology

theorem separableSpace : SeparableSpace DoubleArrowSquareCone := ConeBlowUp.separableSpace

theorem not_secondCountableTopology : ¬SecondCountableTopology DoubleArrowSquareCone :=
  ConeBlowUp.not_secondCountableTopology_of_not DoubleArrow.prod_not_secondCountableTopology

theorem not_metrizableSpace : ¬MetrizableSpace DoubleArrowSquareCone := fun _ ↦
  not_perfectlyNormalSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace DoubleArrowSquareCone :=
  fun _ ↦ not_metrizableSpace inferInstance

theorem lindelofSpace : LindelofSpace DoubleArrowSquareCone := ConeBlowUp.lindelofSpace

theorem paracompactSpace : ParacompactSpace DoubleArrowSquareCone :=
  have := lindelofSpace
  inferInstance

theorem hasCountableDispersionSet : HasCountableDispersionSet DoubleArrowSquareCone :=
  ConeBlowUp.hasCountableDispersionSet planarCore_countable planarPoint_notMem
    planar_coreIntersection

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace DoubleArrowSquareCone :=
  ConeBlowUp.not_sigmaCompactSpace

theorem not_compactSpace : ¬CompactSpace DoubleArrowSquareCone := ConeBlowUp.not_compactSpace

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace DoubleArrowSquareCone :=
  have := biconnectedSpace
  ConeBlowUp.not_locallyConnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace DoubleArrowSquareCone :=
  ConeBlowUp.not_homogeneousSpace (d := (upper half half_lt_one, upper half half_lt_one))
    (DoubleArrow.prod_not_metrizableSpace_of_mem half_pos half_lt_one)

theorem not_countableDenseHomogeneousSpace :
    ¬CountableDenseHomogeneousSpace DoubleArrowSquareCone :=
  ConeBlowUp.not_countableDenseHomogeneousSpace
    (d := (upper half half_lt_one, upper half half_lt_one))
    (DoubleArrow.prod_not_metrizableSpace_of_mem half_pos half_lt_one)

end DoubleArrowSquareCone

end LiphamConeDoubleArrow

end TopologyByExample
