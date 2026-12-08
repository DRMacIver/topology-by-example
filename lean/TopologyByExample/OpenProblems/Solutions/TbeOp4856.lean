/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.Kulesza.Metrizable
public import TopologyByExample.OpenProblems.Solutions.Kulesza.NotClopenSeparated
public import TopologyByExample.OpenProblems.Solutions.Kulesza.Orderable

/-!
# TBE-OP-4856: a metrizable zero-dimensional space need not be linearly orderable

We disprove `SharpnessMetrizableZdLinearlyOrderable`. The counterexample is Kulesza's space, a
subspace of the countable power of `ω₁`: it is metrizable and has a clopen base, but two of its
disjoint closed sets are separated by no clopen set. Every linearly ordered space with a clopen
base separates any two disjoint closed sets by a clopen set (Herrlich's lemma), so Kulesza's space
carries no linear order inducing its topology. See the files in
`TopologyByExample.OpenProblems.Solutions.Kulesza`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4856

open TopologyByExample.OpenProblems.Solutions.Kulesza

/-- **TBE-OP-4856** fails: Kulesza's space is metrizable and zero-dimensional but not linearly
orderable. -/
theorem disproved :
    ¬ TopologyByExample.OpenProblems.FrontierMined.SharpnessMetrizableZdLinearlyOrderable := by
  intro h
  obtain ⟨o, ho⟩ := h KuleszaSpace metrizableSpace zeroDimensionalSpace
  exact not_clopenSeparated
    (@clopenSeparated_of_orderTopology KuleszaSpace _ o ho zeroDimensionalSpace)

end TopologyByExample.OpenProblems.Solutions.TbeOp4856
