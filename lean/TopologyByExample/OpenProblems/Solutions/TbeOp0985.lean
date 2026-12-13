/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0382
public import TopologyByExample.Axioms.Independence.CH

/-!
# The conditional remote point assertion and the continuum hypothesis

The countable disjoint sum of compact label spaces constructed for TBE-OP-0382
refutes the conclusion of Dow's conditional question even under CH.
As a material implication the assertion is equivalent to
the negation of CH. The two models supplied by the library disagree on the
negated CH sentence. The link with the topological implication is proved in the
ambient set universe.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0985

open PearlTopologyProceedings1

/-- Independence certificate for the material implication in TBE-OP-0985. -/
def independent :
    Forcing.IndependentOfZFC PearlNewClassicDowChOpenCccHasRemotePoints :=
  Forcing.chIndependentOfZFC.neg.congr TbeOp0382.dow_conditional_iff_not_ch.symm

end TopologyByExample.OpenProblems.Solutions.TbeOp0985
