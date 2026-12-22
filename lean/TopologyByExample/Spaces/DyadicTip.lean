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
import TopologyByExample.Theorems.LocalHomotopy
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

namespace TopologyByExample.StepDyadic

theorem nontrivial : Nontrivial Space :=
  not_subsingleton_iff_nontrivial.mp fun _ ↦
    infinite CWComplexes.subsingleton_finitelyGeneratedHomology

open LocalHomotopy in
theorem locallyConnected : LocallyConnectedSpace Space := by
  have := local_of_one (one_of_simple (simple_of_local localContractible))
  infer_instance

end TopologyByExample.StepDyadic

namespace TopologyByExample.DyadicTip

/-- Adjoin a cocountable point to the quotient of finite step functions. -/
abbrev Space := CountableTip.Space StepDyadic.Space

attribute [local instance] StepDyadic.metrizable StepDyadic.secondCountable
  StepDyadic.homogeneous StepDyadic.pathConnected StepDyadic.countableDimensional
  StepDyadic.aspherical StepDyadic.trivialFirst StepDyadic.torsionFreeHomology
  StepDyadic.finitelyGeneratedFundamentalGroup StepDyadic.torsionFreeFundamentalGroup
  StepDyadic.nontrivial StepDyadic.locallyConnected

theorem t1 : T1Space Space := inferInstance

theorem connected : PreconnectedSpace Space :=
  connected_of_countable_remainder CountableTip.old_embedding CountableTip.tip
    CountableTip.compl_range_old fun _ ho ↦ (CountableTip.isOpen_iff.mp ho).2

theorem locallyConnected : LocallyConnectedSpace Space := CountableTip.locallyConnected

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
