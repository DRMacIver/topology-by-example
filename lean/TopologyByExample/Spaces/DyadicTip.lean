/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.StepDyadic
public import TopologyByExample.Spaces.StepTip
public import TopologyByExample.Theorems.TipGroup
public import TopologyByExample.Theorems.TipRational
import TopologyByExample.Theorems.CompactDispersionRemainder
import TopologyByExample.Theorems.CWComplexExclusionsBase

/-!
# The dyadic step model with a cocountable point

The step quotient is uncountable since it is metrizable, connected
and has nonzero second homology. Adjoining a cocountable point thus
preserves connectedness but increases the Euler characteristic by one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.DyadicTip

/-- Adjoin a cocountable point to the quotient of finite step functions. -/
abbrev Space := CountableTip.Space StepDyadic.Space

attribute [local instance] StepDyadic.metrizable StepDyadic.secondCountable
  StepDyadic.homogeneous StepDyadic.pathConnected StepDyadic.countableDimensional
  StepDyadic.aspherical StepDyadic.trivialFirst StepDyadic.torsionFreeHomology
  StepDyadic.finitelyGeneratedFundamentalGroup StepDyadic.torsionFreeFundamentalGroup

theorem t1 : T1Space Space := inferInstance

theorem connected : PreconnectedSpace Space := by
  refine (CountableTip.dense_old ?_).preconnectedSpace CountableTip.old_embedding.continuous
  intro hc
  let _ := TopologicalSpace.metrizableSpaceMetric StepDyadic.Space
  have : Subsingleton StepDyadic.Space := by
    constructor
    intro x y
    have he : dist x x = dist x y :=
      (countable_range (dist x)).isTotallyDisconnected _ subset_rfl
        (isPreconnected_range (continuous_const.dist continuous_id))
        (mem_range_self x) (mem_range_self y)
    exact dist_eq_zero.mp (he.symm.trans (dist_self x))
  exact StepDyadic.infinite CWComplexes.subsingleton_finitelyGeneratedHomology

theorem dimension : DimAtMostOneSpace Space := CountableTip.dimension

theorem countableDimensional : CountableDimensionalSpace Space := CountableTip.countableDimensional

theorem metacompact : MetacompactSpace Space := CountableTip.metacompact

theorem orbits : FinitelyManyOrbitsSpace Space := CountableTip.finitelyManyOrbits

theorem aspherical : AsphericalSpace Space := CountableTip.aspherical

theorem finitelyGeneratedFundamentalGroup : FinitelyGeneratedFundamentalGroupSpace Space :=
  CountableTip.fgFundamentalGroup

theorem torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace Space :=
  CountableTip.torsionFreeFundamentalGroup

theorem trivialFirst : TrivialFirstHomologySpace Space := CountableTip.trivialFirst

theorem torsionFreeHomology : TorsionFreeHomologySpace Space := CountableTip.torsionFreeHomology

theorem infinite : ¬ FinitelyGeneratedHomologySpace Space :=
  CountableTip.not_fgHomology StepDyadic.infinite

theorem finiteRational : IndependentProjection.FiniteRationalHomology Space :=
  IndependentProjection.exists_hasEuler_iff.mp
    ⟨3, CountableTip.euler (DyadicLabels.euler StepDyadic.fundamentalGroup)⟩

end TopologyByExample.DyadicTip
