/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.Solutions.TbeOp1487.Witness

/-!
# TBE-OP-1487: an infinite Hausdorff group all of whose closed subgroups are connected

We prove `ArhangelskiiTkachenkoGroups1.At144InfiniteGroupAllClosedSubgroupsConnected`, Open
Problem 1.4.4 of Arhangel'skii and Tkachenko: there is an infinite Hausdorff topological group
all of whose closed subgroups are connected. The witness is abelian, so the same group proves
the abelian variant (TBE-OP-1911, `TopologyByExample.OpenProblems.Solutions.TbeOp1911`).

## The witness

The group is `ℝ` with a coarser Hausdorff group topology, given by a group norm `normN`. Every
nonzero cyclic subgroup is dense in it, and it is connected, so every closed subgroup is `{0}`
or the whole group. The norm is `normN y = lim D n y`, where
`D n y = 2⁻ⁿ ∑ⱼ ‖y c n j‖` averages the distance from `y c` to the nearest integer over `2 ⁿ`
rationally independent atoms `c n j`; each atom of stage `n` splits into two nearby atoms of
stage `n + 1` (`TbeOp1487.Construction`). The averages converge because the atoms move little
between stages; the limit is positive away from `0` because the two children of an atom are a
definite distance apart (`TbeOp1487.Norm`). For density of `ℤ t` (`TbeOp1487.Density`) one
discards a single atom of stage `n`, after which `1` and the numbers `t c n j` are rationally
independent; Kronecker's theorem and compactness give a bound `K n` valid for all `t` in a
compact range (`TbeOp1487.Core`), and the scale of stage `n + 1` is chosen after `K n`.

## Sources and attribution

S. N. Hudson, *On the topology and geometry of arcwise connected, finite-dimensional groups*,
Pacific J. Math. 82 (1979), 429–450, Example 1 (read), states that `ℝⁿ` carries a topology
making it an arcwise connected, finite-dimensional topological group whose only closed subgroups
are `{0}` and `ℝⁿ`; his construction gives a metric group topology. For `n = 1` he credits
J. Nienhuys (Fund. Math. 73 (1971), 167–169) and S. Rolewicz (Colloq. Math. 13 (1964), 27–28),
whose papers could not be obtained and were not read. The result is attributed to them via
Hudson. The construction and every proof in these files are our own argument and do not follow
Hudson's printed argument: the norm is an average over atoms, so that a single atom can be
discarded, rather than a supremum over coordinates. We do not know how the argument relates to
the constructions of Nienhuys and Rolewicz. It has not been checked by a human. It is not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1487

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-- **TBE-OP-1487.** There is an infinite Hausdorff topological group all of whose closed
subgroups are connected. -/
theorem proved : At144InfiniteGroupAllClosedSubgroupsConnected :=
  ⟨Multiplicative Witness, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, closedSubgroups_connected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1487
