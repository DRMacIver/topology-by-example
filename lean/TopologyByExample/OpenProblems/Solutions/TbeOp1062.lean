/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.ScottBool.Real

/-!
# A complete Boolean algebra whose Scott space is not sober

Problem TBE-OP-1062 (Xu and Zhao, *Some open problems on well-filtered spaces and sober spaces*,
Topology Appl. 301 (2021), Question 3.7) asks whether there is a complete Boolean algebra whose
Scott space is not sober. Xi, Shen and Zhao (*The complete Boolean algebra of regular open subsets
in the real line is not sober*, arXiv:2608.00408, preprint) answered yes: the regular open
algebra of `ℝ` is one (their Theorem 3.10), and so is its square (their Theorem 3.7).

The witness here is the regular open algebra of `ℝ`
(`TopologyByExample.OpenProblems.Solutions.ScottBool.Real`).

## Main result

* `proved`: the statement of the problem.

The arXiv version (v1) of the paper of Xi, Shen and Zhao and the statement of Question 3.7 in the
arXiv version of Xu and Zhao's paper were read directly in writing these files.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1062

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.ScottBool

/-- **TBE-OP-1062** holds: the regular open algebra of `ℝ` is a complete Boolean algebra whose
Scott topology is not sober. -/
theorem proved : SpmAndArxivSurveys.XuZhaoCompleteBooleanAlgebraNonSoberScott :=
  ⟨RegOpen ℝ, inferInstance, scottTop _, isCompleteBooleanLattice_regOpenReal,
    isScottTopology_scottTop, not_isSoberSpace_regOpenReal isScottTopology_scottTop⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1062
