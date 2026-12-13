/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.WedgeAndTailProperties
public import TopologyByExample.Spaces.RadialMetric
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.Separation

/-!
# TBE-OP-5275: a connected, 1st-ctbl, non-metrizable, non-path-connected, T₆, non-sep, T₀ space

We prove the row using `ClosedPointWedge RadialMetric SplitIntervalPseudoArc.Space`. Both summands
are `T₀`, first countable, perfectly normal, and connected; `RadialMetric` has a closed discrete
subset of cardinality at least continuum (hence is not Lindelöf, and being metrizable is not
separable), while `SplitIntervalPseudoArc.Space` is neither metrizable nor path connected. A short
argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5275

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.Solutions.Sweep30E2Wedges

/-- TBE-OP-5275 holds: `ClosedPointWedge RadialMetric SplitIntervalPseudoArc.Space` witnesses the
row. -/
theorem proved :
    OtherPropertiesRowMUA7x153T0AndPerfectlyNormalAndConnectedAndNotPathConneHA42841 := by
  have : HasClosedPoint RadialMetric := hasClosedPoint_of_t1Space
  have : HasClosedPoint SplitIntervalPseudoArc.Space := hasClosedPoint_of_t1Space
  have : FirstCountableTopology SplitIntervalPseudoArc.Space :=
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
  have hNotLin : ¬LindelofSpace RadialMetric := fun _ ↦ by
    obtain ⟨s, hsc, hsd, hcard⟩ := RadialMetric.exists_closed_discrete_continuum_le
    have hct : s.Countable := hsc.isLindelof.countable_of_isDiscrete hsd
    exact Cardinal.aleph0_lt_continuum.not_ge (hcard.trans (Cardinal.mk_le_aleph0_iff.2 hct))
  have hNotSep : ¬TopologicalSpace.SeparableSpace RadialMetric := fun _ ↦ by
    have : SecondCountableTopology RadialMetric :=
      UniformSpace.secondCountable_of_separable RadialMetric
    exact hNotLin inferInstance
  have hNotPC : ¬PathPreconnectedSpace SplitIntervalPseudoArc.Space := fun _ ↦
    not_subsingleton SplitIntervalPseudoArc.Space TotallyPathDisconnectedSpace.subsingleton
  have := SplitIntervalPseudoArc.not_metrizableSpace
  refine ⟨ClosedPointWedge RadialMetric SplitIntervalPseudoArc.Space, inferInstance, ?_⟩
  sweep30WedgeTac

end TopologyByExample.OpenProblems.Solutions.TbeOp5275
