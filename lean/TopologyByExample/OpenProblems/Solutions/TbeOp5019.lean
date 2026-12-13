/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Homeomorphisms
public import TopologyByExample.OpenProblems.Solutions.PairedChains

/-!
# TBE-OP-5019: a $T_0$ space whose homeomorphism group is uncountable and abelian

We prove
`HomeomorphismGroupsRowMUA2x006NotCountableHomeomorphismGroupAndAbelianHomHD788B1`
(in `FrontierMined`). The witness is the space of paired chains of
`Solutions/PairedChains.lean`: for each `n`, two copies of the chain with `n + 1` points, with
the upper-set topology. It is $T_0$; every homeomorphism maps each point to itself or to the
corresponding point of the twin chain, so every homeomorphism is an involution and any two commute;
and swapping the twin chains over an arbitrary set of lengths gives uncountably many
homeomorphisms. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5019

open TopologyByExample TopologyByExample.OpenProblems FrontierMined Solutions.PairedChains

/-- TBE-OP-5019 holds: the space of paired chains is a $T_0$ space whose homeomorphism group is
uncountable and abelian. -/
theorem proved :
    HomeomorphismGroupsRowMUA2x006NotCountableHomeomorphismGroupAndAbelianHomHD788B1 :=
  ⟨Space, inferInstance, abelian, not_countable, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5019
