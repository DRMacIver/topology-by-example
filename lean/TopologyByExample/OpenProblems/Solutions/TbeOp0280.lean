/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.Final

/-!
# TBE-OP-0280: `OCA` implies that every autohomeomorphism of `ℕ*` is trivial

We prove `PearlTopologyProceedings2.OxfordMoore2OcaImpliesAllBetaNatRemainderAutohomeosTrivial`,
the question (Moore, Problem 2 of the Oxford 2000 problem list) whether Todorčević's Open Coloring
Axiom alone makes every autohomeomorphism of `ℕ*` trivial. The positive answer is due to
B. De Bondt, I. Farah and A. Vignati, *Trivial isomorphisms between reduced products*,
arXiv:2307.06731 (an arXiv preprint). This file only applies the formalization in
`TopologyByExample.OpenProblems.Solutions.OcaTrivial.Final`; see that file for which parts
follow the paper and which arguments are our own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0280

open TopologyByExample.OpenProblems

/-- **TBE-OP-0280** holds: under `OCA`, every autohomeomorphism of `ℕ*` is trivial
(De Bondt–Farah–Vignati). -/
theorem proved :
    PearlTopologyProceedings2.OxfordMoore2OcaImpliesAllBetaNatRemainderAutohomeosTrivial :=
  fun hO h => OcaTrivial.trivial_of_ocat hO h

end TopologyByExample.OpenProblems.Solutions.TbeOp0280
