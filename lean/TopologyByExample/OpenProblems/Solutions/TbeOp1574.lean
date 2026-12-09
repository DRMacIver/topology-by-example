/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.ReznichenkoExample
public import TopologyByExample.OpenProblems.RecentProgress2

/-!
# The product of two `ℝ`-factorizable groups need not be `ℝ`-factorizable

Tkachenko asked (Recent Progress in General Topology II, ch. 19, Problem 4.23(b)) whether the
product of two `ℝ`-factorizable Hausdorff topological groups is `ℝ`-factorizable. E. Reznichenko
answered it negatively in 2023; we disprove
`RecentProgress2.TkachenkoProductTwoRFactorizableGroupsRFactorizable`. His groups
`G₂ = B(L(A])` and `H₂ = B(R[B))` (`ReznichenkoExample.lean`) are Lindelöf, hence
`ℝ`-factorizable by Tkachenko's theorem, and their product is not `ℝ`-factorizable.
O. Sipacheva (arXiv:2303.08878) independently found another non-`ℝ`-factorizable product of
`ℝ`-factorizable groups, which is not formalized here.

## References

* E. Reznichenko, *The product of Lindelöf groups and R-factorizability*, arXiv:2303.06369 (v4,
  2023), Theorem 5.
* O. Okunev, K. Tamano, *Lindelöf powers and products of function spaces*, Proc. Amer. Math. Soc.
  124 (1996), 2905–2916.
* P. M. Gartside, E. A. Reznichenko, O. V. Sipacheva, *Mal'tsev and retral spaces*, Topology Appl.
  80 (1997), 115–129.
* A. Arhangel'skii, M. Tkachenko, *Topological Groups and Related Structures*, Atlantis Press,
  2008, Theorem 8.1.6.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.RecentProgress2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1574

/-- The product of two `ℝ`-factorizable Hausdorff topological groups need not be
`ℝ`-factorizable. -/
theorem disproved : ¬ TkachenkoProductTwoRFactorizableGroupsRFactorizable := by
  intro h
  obtain ⟨G, H, _, _, _, _, hG, hG2, -, -, hGR, hH, hH2, -, -, hHR, hGH, -⟩ :=
    FreeBoolean.exists_reznichenko_groups
  exact hGH (h G H hG hG2 hGR hH hH2 hHR)

end TopologyByExample.OpenProblems.Solutions.TbeOp1574
