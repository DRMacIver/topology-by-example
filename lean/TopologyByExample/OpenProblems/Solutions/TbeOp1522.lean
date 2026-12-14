/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1141

/-!
# TBE-OP-1522: a normal non-Lindelöf `ℝ`-factorizable group of countable extent in ZFC

Arhangel'skii and Tkachenko, *Topological Groups and Related Structures* (2008), Open Problem
8.1.5, p. 526, asks whether there exists in ZFC a (normal) `ℝ`-factorizable topological group of
countable extent which fails to be Lindelöf; this is the normal version (TBE-OP-1141 is the other).
The formalized statement follows the printed wording, which was checked against the book.

For the question as printed the answer is yes, and it is elementary. The witness of TBE-OP-1141,
the countably supported elements of `{0, 1}^ℝ`, is also normal: two disjoint closed subsets have
disjoint closures in the compact group `{0, 1}^ℝ`
(`SigmaProduct.disjoint_closure_of_isClosed`). The Remark printed after the problem cites a
normal, countably compact, hereditarily separable, non-compact group constructed by Hajnal and
Juhász under CH; the printed question does not ask for hereditary separability.

The example and the argument were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
open TopologyByExample.SigmaProduct
open TopologyByExample.OpenProblems.Solutions.TbeOp1141
  (Two not_countable_real isRFactorizableGroup topExtent_le)

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1522

/-- **TBE-OP-1522.** There is, in ZFC, a normal `ℝ`-factorizable Hausdorff topological group of
countable extent that is not Lindelöf: the countably supported elements of `{0, 1}^ℝ`. -/
theorem proved : NormalRFactorizableCountableExtentNonLindelofZFC :=
  ⟨sigmaProduct ℝ Two, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    isRFactorizableGroup, topExtent_le, not_lindelofSpace not_countable_real⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1522
