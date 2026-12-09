/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.CantorExample
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

/-!
# A Hausdorff topological group with caliber `ℵ₁` need not be `ℝ`-factorizable

Arhangel'skii and Tkachenko asked (*Topological Groups and Related Structures*, 2008, Open
Problem 8.1.4) whether every Hausdorff topological group for which `ℵ₁` is a caliber is
`ℝ`-factorizable. The answer is no; we disprove
`ArhangelskiiTkachenkoGroups2.CaliberAlephOneGroupRFactorizable`.

A separable space has caliber `ℵ₁` (among uncountably many nonempty open sets, uncountably many
meet the same point of a countable dense set), so every separable Hausdorff group that is not
`ℝ`-factorizable is a counterexample. The first such group, the free topological group of the
Sorgenfrey line, is due to E. Reznichenko and O. Sipacheva (Topology Appl. 160 (2013)). The witness
formalized here is the group `B(CantorLeft) × B(CantorRight)` of `CantorExample.lean`, a variant of
the separable group `G₂ × H₂` of Reznichenko's 2023 paper (Theorem 5(2)).

## References

* E. Reznichenko, *The product of Lindelöf groups and R-factorizability*, arXiv:2303.06369 (v4,
  2023), Theorem 5 and Propositions 2–4.
* E. Reznichenko, O. Sipacheva, *The free topological group on the Sorgenfrey line is not
  R-factorizable*, Topology Appl. 160 (2013), 1184–1187.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1134

/-- Some Hausdorff topological group with caliber `ℵ₁` is not `ℝ`-factorizable. -/
theorem disproved : ¬ CaliberAlephOneGroupRFactorizable := fun h =>
  FreeBoolean.not_isRFactorizableGroup_cantorGroup
    (h _ FreeBoolean.cantorGroup_isTopologicalGroup FreeBoolean.cantorGroup_t2Space
      (hasCaliber_omegaOne_of_separableSpace _))

end TopologyByExample.OpenProblems.Solutions.TbeOp1134
