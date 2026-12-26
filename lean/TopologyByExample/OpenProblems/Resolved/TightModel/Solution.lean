/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Conclusion
public import TopologyByExample.OpenProblems.Resolved.TightModel.Certificate

/-!
# The consistent negative side of TBE-OP-4913

A countable support iteration over the constructible model, followed by
a merging Souslin tree, supplies the principles in the partition proof.
The size bound on compact traces from Erdős–Rado avoids singular square.
The topology and model proofs can be imported separately.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.TightModel

open FrontierMined TopologyByExample.TightReflection

/-- Under the jointly realized principles every countably tight completely
normal compact Hausdorff space is hereditarily paracompact. -/
theorem op4913 : (TreeArithmetic ∧ P22 ∧ SmallPPI ∧ HigherDiamond) →
    ¬ CompactHausdorffFrontierCountablyTightT5NotHereditarilyParacompact :=
  TightIteration.op4913_of_arithmetic

/-- Simultaneous consistency of the hypotheses of `op4913`. -/
noncomputable def certificate :
    Forcing.ConsistentWithZFC (TreeArithmetic ∧ P22 ∧ SmallPPI ∧ HigherDiamond) :=
  iterationConsistent

end TopologyByExample.OpenProblems.Resolved.TightModel
