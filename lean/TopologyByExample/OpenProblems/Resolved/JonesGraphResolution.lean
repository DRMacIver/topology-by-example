/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphOrientation
public import TopologyByExample.OpenProblems.RecentProgress3Part1

/-!
# A connected separable metrizable CDH space without strong two-homogeneity

Under CH the oriented Jones graph gives the requested example.
The construction uses CH to keep every matching stage countable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.JonesGraphs

open Cardinal RecentProgress3Part1

/-- TBE-OP-2655, the consistency of the existence side. -/
theorem op2655 (h : continuum.{0} = ℵ₁) :
    SeparableMetrizableConnectedCdhNotStronglyTwoHomogeneous := by
  obtain ⟨A, hc, ho⟩ := JonesGraph.exists_increasing h
  exact ⟨A.graph, inferInstance, inferInstance, inferInstance, inferInstance,
    ⟨inferInstance, hc.out⟩, fun h' ↦ ho.not_two ⟨h'⟩⟩

end TopologyByExample.OpenProblems.Resolved.JonesGraphs
