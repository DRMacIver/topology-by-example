/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.OpenProblems.Solutions.ScottBool.Bridge
public import TopologyByExample.OpenProblems.Solutions.ScottBridge
public import TopologyByExample.OpenProblems.Solutions.TbeOp0427
public import TopologyByExample.OpenProblems.Solutions.TbeOp1852.Bridge

/-!
# TBE-OP-4897: a well-filtered non-sober Scott space

We prove `FrontierMined.NonHausdorffFrontierWellFilteredNonSoberScott`: there is a `T₀`,
well-filtered space carrying the Scott topology of its specialisation order that is not sober.

Well-filtered dcpos whose Scott topology is not sober were first given by Kou (2001; not read);
a countable one is X. Jia, *Meet-continuity and locally compact sober dcpos*, PhD thesis,
University of Birmingham, 2018, Example 2.6.1 with Claims 2.6.2 and 2.6.4 (read). Here we use
instead the witness of `TbeOp0427`, the `ω₁` variant of Johnstone's dcpo with its Scott topology,
and transfer its properties to the catalogue's class-based formulation: the Scott topology of a
poset is a `T₀` Scott space of its specialisation order (`ScottBridge.t0Space`,
`ScottBridge.scottTopologySpace`), and the catalogue's well-filteredness and sobriety predicates
agree with the library classes (`TbeOp1852.isWellFilteredSpace_iff_wellFilteredSpace`,
`ScottBool.isSoberSpace_iff_soberSpace`).

Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4897

open TbeOp0427 TbeOp0427.UncountableJohnstone

attribute [local instance] scottTopology

/-- **TBE-OP-4897** holds: the `ω₁` variant of Johnstone's dcpo with its Scott topology is a
`T₀`, well-filtered, non-sober Scott space. -/
theorem proved : FrontierMined.NonHausdorffFrontierWellFilteredNonSoberScott :=
  ⟨UncountableJohnstone, scottTopology,
    ScottBridge.scottTopologySpace isScottTopology_scottTopology,
    fun hs ↦ not_isSoberSpace (ScottBool.isSoberSpace_iff_soberSpace.2 hs),
    ScottBridge.t0Space isScottTopology_scottTopology,
    TbeOp1852.isWellFilteredSpace_iff_wellFilteredSpace.1 isWellFilteredSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4897
