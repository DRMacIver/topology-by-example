/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.Spaces.PseudoArcNotPseudoContractible

/-!
# The pseudo-arc is not pseudo-contractible

TBE-OP-0498, a consequence of Sobolewski’s characterization of pseudo-contractible
chainable continua. The proof, adapting the obstruction of Illanes, *Pseudo-homotopies
of the pseudo-arc*, Theorem 3, is `PseudoArcConstruction.not_pseudoContractible`; it
needs only that the parameter space be compact and connected.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0498

open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

/-- The pseudo-arc of the catalogue admits no pseudo-contraction. -/
theorem proved : KuperbergPseudoArcNotPseudoContractible := by
  rintro ⟨C, _, a, b, x₀, F, ⟨⟨_, _, _, _⟩, _⟩, hF, ha, hb⟩
  exact PseudoArcConstruction.not_pseudoContractible ⟨C, _, a, b, x₀, F, inferInstance,
    inferInstance, hF, ha, hb⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0498
