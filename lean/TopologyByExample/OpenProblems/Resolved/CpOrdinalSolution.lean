/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpOrdinalNegative
public import TopologyByExample.OpenProblems.Resolved.CpOrdinalRadial

/-!
# A negative answer to Tkachuk, volume 2, Problem 4.3.9

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Resolved.CpOrdinalSteps

/-- On the space of countable ordinals, the rational step functions are
uniformly dense and pseudoradial while the full pointwise space is not. -/
public theorem op3207 : ¬ TkachukCpOpenProblems.CpUniformlyDensePseudoradialImpliesPseudoradial :=
  fun h ↦ not_pseudoradial (h OmegaOne Y inferInstance uniform radial)

end TopologyByExample.OpenProblems.Resolved.CpOrdinalSteps
