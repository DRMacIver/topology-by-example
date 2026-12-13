/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.ManyChainsTop.Basic
public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# TBE-OP-5131: a countable well-filtered Scott $T_0$ space that is not core-compact

The statement asks for a countable well-filtered $T_0$ space carrying the Scott topology of its
specialisation order that is not core-compact. The answer is yes: take the poset
`ManyChainsTop := Option (ℕ × ℕ)` consisting of countably many disjoint ascending chains
`{m} × ℕ` below a common top element `top`, equipped with its Scott topology (upward-closed sets
that, when containing `top`, meet every chain). Every compact set meets only finitely many chains,
so for any open neighbourhood `U` of `top` and compact `K₀`, `K₀ \ U` is finite, yielding
well-filteredness; yet no open neighbourhood `V` of `top` is way-below `univ`, refuting
core-compactness. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5131

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5131: `ManyChainsTop` is a countable well-filtered Scott $T_0$ space that is not
core-compact. -/
theorem proved :
    NonHausdorffDomainTheoryRowMUA4x013WellFilteredAndScottAndNotCoreCompactAH99D4CB :=
  ⟨ManyChainsTop, inferInstance,
    ManyChainsTop.not_coreCompactSpace,
    inferInstance,
    ManyChainsTop.scottTopologySpace,
    inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5131
