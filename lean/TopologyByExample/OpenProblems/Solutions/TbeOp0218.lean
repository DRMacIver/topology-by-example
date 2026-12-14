/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.DefinitionBridges
public import TopologyByExample.Spaces.RudinTree

/-!
# A monotonically normal space which is not acyclically monotonically normal

Roscoe asked whether every monotonically normal space is acyclically monotonically normal
(TBE-OP-0218; van Mill and Reed, *Open Problems in Topology* (1990), Ch. 14, Problem 5). The
answer is negative: Rudin's cyclic monotonically normal space `TopologyByExample.RudinTree`
(M. E. Rudin, *A cyclic monotonically normal space which is not `K₀`*, Proc. Amer. Math. Soc.
119 (1993), 303-307) is monotonically normal and every monotone neighbourhood operator on it has
a cycle of three points. The space and both facts are in `TopologyByExample.Spaces.RudinTree`;
this file applies them to the catalogue statement. No novelty is claimed.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0218

/-- **TBE-OP-0218** (Roscoe's acyclic monotone normality problem) has a negative answer: Rudin's
space is monotonically normal and not acyclically monotonically normal. -/
theorem not_roscoeAcyclicMonotoneNormality :
    ¬ GeneralAndOrdered.RoscoeAcyclicMonotoneNormality := fun h =>
  RudinTree.not_acyclicallyMonotonicallyNormal
    (h RudinTree (isMonotonicallyNormal_iff_monotonicallyNormalSpace.2 inferInstance))

end TopologyByExample.OpenProblems.Solutions.TbeOp0218
