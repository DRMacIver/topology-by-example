/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# The Martin's axiom premise for Borel γ-sets

Failure of the σ-centred restriction of Martin's axiom excludes the premise
of the proposed implication.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.BorelGammaPremise

open SetTheory

/-- TBE-OP-2623 holds if even the σ-centred restriction fails. -/
theorem implication (h : ¬ MartinsAxiomSigmaCentredFull) :
    SelectionAndReals.MAImpliesBorelGammaSetOfRealsOfCardC := by
  intro hma
  exact (h (martinsAxiomSigmaCentred_of_martinsAxiom hma)).elim

end TopologyByExample.OpenProblems.Resolved.BorelGammaPremise
