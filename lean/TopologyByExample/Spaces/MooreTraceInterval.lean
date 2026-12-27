/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceStandard
public import TopologyByExample.Spaces.MooreTraceFirst
public import TopologyByExample.Spaces.MooreTraceCover
public import TopologyByExample.Spaces.MooreTraceLocal
public import TopologyByExample.Spaces.MooreTraceClosedSets
public import TopologyByExample.Spaces.MooreTraceIntegers
public import TopologyByExample.Spaces.MooreTraceConsequences
public import Mathlib.Topology.UnitInterval

/-!
# A compact integer extension of the unit interval

This gives a compact metrizable extension with a connected nontrivial
remainder and a dense discrete set of isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces

open Cardinal TopologicalSpace Cardinals Topology

theorem interval_weight : weight unitInterval ≤ ℵ₁ :=
  (weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_lt_aleph_one.le

/-- An integer extension with the unit interval as remainder. -/
def intervalExtension := standard interval_weight

theorem interval_moore : Develop.Moore unitInterval :=
  ⟨⟨inferInstance, inferInstance⟩, Develop.metric⟩

theorem Data.not_second {X : Type} [TopologicalSpace X] (M : Data X)
    (h : ¬ SecondCountableTopology X) : ¬ SecondCountableTopology M.Space :=
  mt M.second_iff.mp h

theorem Data.not_metrizable {X : Type} [TopologicalSpace X] (M : Data X)
    (h : ¬ SecondCountableTopology X) : ¬ MetrizableSpace M.Space := by
  intro hm
  let := metrizableSpaceMetric M.Space
  exact M.not_second h inferInstance

end TopologyByExample.MooreTraces
