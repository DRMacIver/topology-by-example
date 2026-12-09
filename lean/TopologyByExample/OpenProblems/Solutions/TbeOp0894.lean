/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.CantorExample
public import TopologyByExample.OpenProblems.RecentProgress2

/-!
# Not every separable Hausdorff topological group is `ℝ`-factorizable

Tkachenko asked (Recent Progress in General Topology II, ch. 19, after Theorem 4.32(b)) whether
every separable Hausdorff topological group is `ℝ`-factorizable. The answer is no; we disprove
`RecentProgress2.TkachenkoSeparableGroupRFactorizable`.

The question was first answered by E. Reznichenko and O. Sipacheva (Topology Appl. 160 (2013)),
who showed that the free topological group of the Sorgenfrey line is not `ℝ`-factorizable. The
witness formalized here is different: it is the group `B(CantorLeft) × B(CantorRight)` of
`CantorExample.lean`, a variant of the separable group `G₂ × H₂` of Reznichenko's 2023 paper
(Theorem 5(2)), with the Cantor set in place of the real line.

## References

* E. Reznichenko, *The product of Lindelöf groups and R-factorizability*, arXiv:2303.06369 (v4,
  2023), Theorem 5 and Propositions 2–4.
* E. Reznichenko, O. Sipacheva, *The free topological group on the Sorgenfrey line is not
  R-factorizable*, Topology Appl. 160 (2013), 1184–1187.
* P. M. Gartside, E. A. Reznichenko, O. V. Sipacheva, *Mal'tsev and retral spaces*, Topology Appl.
  80 (1997), 115–129.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.RecentProgress2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0894

/-- Some separable Hausdorff topological group is not `ℝ`-factorizable. -/
theorem disproved : ¬ TkachenkoSeparableGroupRFactorizable := fun h =>
  FreeBoolean.not_isRFactorizableGroup_cantorGroup
    (h _ FreeBoolean.cantorGroup_isTopologicalGroup FreeBoolean.cantorGroup_t2Space
      FreeBoolean.cantorGroup_separableSpace)

end TopologyByExample.OpenProblems.Solutions.TbeOp0894
