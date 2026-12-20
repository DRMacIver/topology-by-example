/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Star
public import TopologyByExample.Slices.Dispersion.Block
import TopologyByExample.Spaces.StarPiBase
import TopologyByExample.Theorems.CWNormal
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.SizeThreeGapResolutions
import TopologyByExample.Theorems.TinyBundle057

/-!
# A dispersion-positive building block failing α₁

The countable weak star carries its CW topology, so it is paracompact and Hausdorff.
The countable cover by compact spokes makes it Lindelöf, and the rational points on
the spokes give separability. The CW-star contraction and fixed-point argument apply
directly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.PilotStar

/-- The countable star is a regular Lindelöf space and hence strongly paracompact. -/
theorem stronglyParacompact : StronglyParacompactSpace CountableStar := by
  have : CWComplexSpace CountableStar := CWStar.cwComplexSpace
  have : ParacompactSpace CountableStar := CWComplexes.cw_paracompact
  have := sigmaCompactSpace
  exact SatV1.stronglyParacompactSpace_of_regular_lindelof

/-- A regular separable space has a basis of size at most the continuum. -/
theorem weightAtMostContinuum : WeightAtMostContinuum CountableStar := by
  have : CWComplexSpace CountableStar := CWStar.cwComplexSpace
  have : ParacompactSpace CountableStar := CWComplexes.cw_paracompact
  have := CWStar.separableSpace_countableStar
  exact CompactHausdorff.separable_regular_weightAtMostContinuum

/-- The countable weak star fails only α₁ among the five variable signs. -/
theorem block : Pilot.Block CountableStar False True True True True :=
  ⟨iff_false_intro not_alpha, iff_true_intro baireSpace, countableDimensionalSpace,
    iff_true_intro CWStar.countablePiWeight,
    SizeThreeGapResolutions.countableStar_hasCountableDispersionSet,
    iff_true_intro stronglyParacompact, iff_true_intro subparacompact,
    weightAtMostContinuum, CWStar.contractibleSpace, CWStar.fixedPointProperty,
    CWStar.center, isClosed_singleton⟩

/-- A building block for the negative α₁ coordinate. -/
theorem available : Pilot.Available False True True True True :=
  ⟨CountableStar, inferInstance, block⟩

end TopologyByExample.PilotStar
