/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.ScottBool.Real

/-!
# The Scott space of the regular open algebra of the real line is not sober

Problem TBE-OP-1416 (Xu and Zhao, *Some open problems on well-filtered spaces and sober spaces*,
Topology Appl. 301 (2021), Question 3.6, attributed there to Erné) asks whether the Scott space
of the complete Boolean algebra of regular open subsets of `ℝ` is sober. Xi, Shen and Zhao
(*The complete Boolean algebra of regular open subsets in the real line is not sober*,
arXiv:2608.00408, preprint, Theorem 3.10) answered no.

The regular open algebra `C` is isomorphic to `B × B` for a complete Boolean algebra `B` with
their countable vanishing-base property (`ScottBool.Real`; we take for `B` the regular open
sets inside `(-∞, 0)`, which differs from their route, see that file). In `B × B` the pairs of
disjoint elements form an irreducible Scott-closed set with no greatest element
(`ScottBool.Basic`, their Theorem 3.3, Proposition 3.4, Theorem 3.5 and Proposition 3.6).

## Main result

* `disproved`: the statement of the problem is false.

The arXiv version (v1) of the paper of Xi, Shen and Zhao and the statement of Question 3.6 in the
arXiv version of Xu and Zhao's paper were read directly in writing these files.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1416

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.ScottBool

/-- **TBE-OP-1416** is false: the Scott topology of the regular open algebra of `ℝ` is not
sober. -/
theorem disproved : ¬ SpmAndArxivSurveys.XuZhaoRegularOpenRealAlgebraSoberScott := fun h ↦
  not_isSoberSpace_of_orderIso hasCountableVanishingBase_iic
    (RegOpen.subtypeOrderIso.trans regOpenRealOrderIso) isScottTopology_scottTop
    (h _ isScottTopology_scottTop)

end TopologyByExample.OpenProblems.Solutions.TbeOp1416
