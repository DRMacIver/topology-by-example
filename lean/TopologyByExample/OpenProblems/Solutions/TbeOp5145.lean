/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.WellFilteredKC
public import TopologyByExample.OpenProblems.FrontierMined.Domains

/-!
# TBE-OP-5145: no first-countable well-filtered coherent $T_1$ space fails to be KC

The statement asks for a first-countable $T_1$ space that is well-filtered and coherent but not a
KC-space. No such space exists. If a compact set $K$ were not closed, first countability would give
a sequence $u_n$ in $K$ converging to a point $x$ outside $K$; by $T_1$ each point other than $x$
occurs only finitely often in the sequence. Each tail $\{u_n : n \ge N\}$ is the intersection of $K$
with the compact set formed by the tail and its limit, hence compact by coherence (all sets are
saturated in a $T_1$ space). These tails form a filtered family of compact saturated sets with empty
intersection, so well-filteredness would make one of them empty, which is absurd. A short argument;
not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5145

open TopologyByExample TopologyByExample.OpenProblems
open Set Filter Topology

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5145: every first-countable well-filtered coherent $T_1$ space is a KC-space, so the row
is empty. -/
theorem disproved :
    ¬NonHausdorffDomainTheoryRowMUA5x027T1AndNotKcSpaceAndWellFilteredAndCoherHE40CF9 :=
  fun ⟨_, _, _, _, hkc, _, _, _⟩ ↦ hkc kcSpace_of_t1_wellFiltered_coherent_firstCountable

end TopologyByExample.OpenProblems.Solutions.TbeOp5145
