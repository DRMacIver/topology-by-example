/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformPaths.Obstruction
public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua

/-!
# Bellamy's question on uniform paths and g-contractibility

The continuum made of parallel turns and labelled spokes gives the negative answer to
Houston Problem 64. The application below uses the precise path family and homotopy
conditions in the question.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions

/-- TBE-OP-2464. Uniform pathwise connectedness does not imply g-contractibility. -/
theorem bellamyUniformlyPathConnectedIsGContractible :
    ¬ HoustonAndNadlerContinua.BellamyUniformlyPathConnectedIsGContractible := by
  intro h
  obtain ⟨Y, m, hn, hc, hcon, hcov, hnot⟩ := UniformPaths.counterexample
  exact hnot (h Y ⟨⟨hn, hc, hcon, inferInstance⟩, inferInstance⟩ hcov)

end TopologyByExample.OpenProblems.Solutions
