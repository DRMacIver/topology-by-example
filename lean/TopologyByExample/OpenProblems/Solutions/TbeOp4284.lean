/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.WdsNotDs.Normal
public import TopologyByExample.OpenProblems.Solutions.WdsNotDs.NotDS

/-!
# TBE-OP-4284: a normal space weakly determined by a selection need not be determined by one

We disprove `HrusakMartinezRuizNormalWdsImpliesDs`: must every normal space that is weakly
determined by a selection (wDS: its topology is the selection topology `τ_f` of some weak
selection `f`) be determined by a continuous weak selection (DS)? The notions are those of
Hrušák and Martínez-Ruiz, *Spaces determined by selections*, Topology Appl. 157 (2010),
Definition 3.2, where the authors say they asked this question in an earlier version of the paper;
the catalogue takes it from Gutev's chapter of *Recent Progress in General Topology III* (2014),
Section 4.

The counterexample is the space `Pt` of `WdsNotDs`: a point `p`, the finite binary strings
(isolated), and a copy `K` of the Cantor set, with the selection topology of an explicit weak
selection `psi`. So `Pt` is wDS by definition (`WdsNotDs.isWdsSpace`). It is regular, since its
clopen sets form a base, and Lindelöf, since it is a countable set together with the compact set
`K`; hence it is normal (`WdsNotDs.normalSpace`). It is not DS
(`WdsNotDs.not_isDsSpace_of_isCompact`): if a continuous weak selection `φ` generated the topology,
compactness of `K` and continuity of `φ` would make all the `φ`-rays through `p` centred in `K`
contain one fixed neighbourhood of `p`, so that `p` would have a countable neighbourhood base; but
the neighbourhoods of `p` omit the prefixes of arbitrary finitely many branches, and a diagonal
choice of a branch rules out a countable base.

The construction and the argument were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra)
asked for help on this problem, and checked by the agents and by Lean. They are not taken from a
published source. The 2010 paper records a negative answer through its Example 3.6; this
formalization uses a different example. Definition 3.2 and Example 3.6 of the 2010 paper were read;
Gutev's chapter was not available and was not read. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4284

open TopologyByExample.OpenProblems.RecentProgress3Part2
open TopologyByExample.OpenProblems.Solutions.WdsNotDs

/-- **TBE-OP-4284** fails: there is a normal space weakly determined by a selection that is not
determined by any continuous weak selection. -/
theorem disproved : ¬ HrusakMartinezRuizNormalWdsImpliesDs := fun h =>
  not_isDsSpace_of_isCompact isCompact_K (h Pt normalSpace isWdsSpace)

end TopologyByExample.OpenProblems.Solutions.TbeOp4284
